// Independent checks for zen4_life_max.hpp. No flags are required beyond C++17.
#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#ifdef _WIN32
#include <windows.h>
#else
#include <sys/mman.h>
#include <unistd.h>
#endif
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <cstring>
#include <algorithm>
#include <vector>
#include <random>
#include "zen4_life_max.hpp"
namespace zl=zen4_life_max;
using B=zl::byte;
using Bytes=std::vector<B>;
int tests=0,boards=0,states=0,guards=0;
[[noreturn]] static void error(const char* why,int w,int h,int k){
    std::fprintf(stderr,"%s, width=%d height=%d index=%d\n",why,w,h,k);std::abort();
}
static void check(bool ok,const char* msg="failure",int w=0,int h=0,int k=0){
    if(!ok)error(msg,w,h,k);
    ++tests;
}
static void same(const B* out,const Bytes& ref,int w,int h){
    if(std::memcmp(out,ref.data(),ref.size())!=0){
        for(std::size_t k=0;k<ref.size();++k)if(out[k]!=ref[k])error("board differs",w,h,int(k));
    }
    boards++;
}
static void set(B*p,int w,int h,int x,int y){
    x=(x+w)%w; y=(y+h)%h;
    p[y*(w/8)+x/8]|=B(1u<<(x&7));
}
// Unpack into one byte per cell. The one-cell halo copies opposite edges.
// No bit-sliced adders or Boolean look-up tables are used in this oracle.
static void reference(const B*in,B*out,int w,int h){
    int stride=w+2; Bytes b(stride*(h+2));
    for(int y=0;y<h;y++){
        B*r=b.data()+stride*(y+1)+1;
        for(int x=0;x<w;x++)r[x]=(in[(w/8)*y+x/8]>>(x&7))&1;
        r[-1]=r[w-1];r[w]=r[0];
    }
    std::memcpy(b.data(),b.data()+h*stride,stride);
    std::memcpy(b.data()+(h+1)*stride,b.data()+stride,stride);
    std::memset(out,0,(w/8)*h);
    for(int y=0;y<h;y++){
        for(int x=0;x<w;x++){
            const B* r=b.data()+stride*(y+1)+x+1;
            int n=r[-stride-1]+r[-stride]+r[-stride+1]+r[-1]+r[1]+r[stride-1]+r[stride]+r[stride+1];
            out[(w/8)*y+x/8]|=B((n==3 || (n==2 && *r))<<(x&7));
        }
    }
}
static void exhaustive(){
    // 512 disjoint neighborhoods, repeated across all x mod 8 offsets
    // and the three possible vertical seams. Shift the assignment so every
    // mask is also tested at x=0 or x=4095.
    constexpr int w=4096,h=5,n=(w/8)*h;
    Bytes a(n),b(n),out(n);
    for(int i=0;i<512;++i)for(int x : {0,w-1}){
        int y=(i%2)?0:h-1;
        std::fill(a.begin(),a.end(),0);
        for(int j=0;j<9;j++)if(i>>j&1)set(a.data(),w,h,x+j%3-1,y+j/3-1);
        int k=__builtin_popcount(unsigned(i)&~16u);
        bool alive=(k==3)||(k==2&&(i&16));
        reference(a.data(),b.data(),w,h);
        check(bool(b[y*(w/8)+x/8]&(1u<<(x&7)))==alive,"oracle mismatch",w,h,i);
        check(zl::step(a.data(),out.data(),h));same(out.data(),b,w,h);
        zl::detail::kernel<w,4,2>(a.data(),out.data(),h);same(out.data(),b,w,h);
        zl::detail::kernel<w,2,3>(a.data(),out.data(),h);same(out.data(),b,w,h);
        states++;
    }
    for(int y:{0,2,h-1})for(int d=0;d<8;d++){
        std::fill(a.begin(),a.end(),0);
        for(int i=0;i<512;i++)for(int j=0;j<9;j++)
            if(i>>j&1)set(a.data(),w,h,8*i+d+j%3-1,y+j/3-1);
        reference(a.data(),b.data(),w,h);
        check(zl::step(a.data(),out.data(),h));same(out.data(),b,w,h);
    }
}
struct Guard {
    std::size_t page,inner,total;B* raw;
    explicit Guard(std::size_t n){
#ifdef _WIN32
        SYSTEM_INFO si;GetSystemInfo(&si);page=si.dwPageSize;
#else
        page=std::size_t(sysconf(_SC_PAGESIZE));
#endif
        inner=((n+page-1)/page)*page;total=inner+2*page;
#ifdef _WIN32
        raw=(B*)VirtualAlloc(nullptr,total,MEM_RESERVE,PAGE_NOACCESS);
        check(raw && VirtualAlloc(raw+page,inner,MEM_COMMIT,PAGE_READWRITE)!=nullptr,"VirtualAlloc");
#else
        raw=(B*)mmap(nullptr,total,PROT_NONE,MAP_ANONYMOUS|MAP_PRIVATE,-1,0);
        check(raw!=MAP_FAILED && mprotect(raw+page,inner,PROT_READ|PROT_WRITE)==0,"mmap");
#endif
    }
    Guard(const Guard&)=delete;
    ~Guard(){
#ifdef _WIN32
        VirtualFree(raw,0,MEM_RELEASE);
#else
        munmap(raw,total);
#endif
    }
};
template<int W> static void edges(std::mt19937& rng){
    for(int h:{3,4,5,6,7,11,16,17,29,32,63,128,511,512,513}){
        int n=W/8*h;
        Bytes src(n),ref(n),ref2(n);
        for(auto& x:src)x=B(rng());
        reference(src.data(),ref.data(),W,h);reference(ref.data(),ref2.data(),W,h);
        Guard A(n+128),Bbuf(n+128);
        for(int offset:{-1,0,1,7,31,32,47,63,64}){
            B* p=A.raw+A.page+(offset<0?A.inner-n:offset);
            B* q=Bbuf.raw+Bbuf.page+(offset<0?Bbuf.inner-n:offset);
            std::memset(A.raw+A.page,0xa5,A.inner);std::memset(Bbuf.raw+Bbuf.page,0x3a,Bbuf.inner);
            std::memcpy(p,src.data(),n);
            check(zl::step<W>(p,q,h),"unavailable",W,h);
            same(q,ref,W,h);same(p,src,W,h);
            check(zl::step<W>(q,p,h));same(p,ref2,W,h);same(q,ref,W,h);
            for(auto* z:{&A,&Bbuf}){
                auto lo=z->raw+z->page;auto end=lo+z->inner;
                auto begin=z==&A?p:q; B val=z==&A?0xa5:0x3a;
                auto correct=[val](B v){return v==val;};
                check(std::all_of(lo,begin,correct)&&std::all_of(begin+n,end,correct),"sentinel changed",W,h);
            }
            guards++;
        }
    }
}
static void generations(){
    constexpr int w=4096,h=512,n=w/8*h;
    Bytes src(n),p(n),q(n),a(n),b(n);
    std::mt19937 rng(0x834567u);
    for(int t=0;t<8;t++){
        std::fill(src.begin(),src.end(),0);
        if(t==1)std::fill(src.begin(),src.end(),255);
        if(t==2)for(int y=0;y<h;y++)std::memset(src.data()+y*(w/8),y%2?85:170,w/8);
        if(t==3){for(auto xy: {std::pair<int,int>{1,0},{2,1},{0,2},{1,2},{2,2}})set(src.data(),w,h,xy.first-2,xy.second-2);}
        if(t==4){set(src.data(),w,h,-1,0);set(src.data(),w,h,0,0);set(src.data(),w,h,1,0);}
        if(t>=5)for(auto& x:src){x=B(rng());if(t==6)x&=B(rng());if(t==7)x|=B(rng());}
        a=src;p=src;
        for(int g=0;g<=33;++g){
            if(g){
                reference(a.data(),b.data(),w,h);std::swap(a,b);
                check(zl::step(p.data(),q.data()));std::swap(p,q);same(p.data(),a,w,h);
            }
            if(g==0||g==1||g==2||g==5||g==31||g==32||g==33){
                Bytes x=src,y(n,0xae);
                B* result=zl::evolve(x.data(),y.data(),g);
                check(result==((g&1)?y.data():x.data()),"wrong parity",w,h,g);same(result,a,w,h);
            }
        }
    }
    check(!zl::step(nullptr,p.data()));check(!zl::step(p.data(),p.data()));
    check(!zl::step(p.data(),q.data(),2));check(!zl::evolve(p.data(),p.data()+1,0));
    check(!zl::evolve(p.data()+1,p.data(),2));check(!zl::evolve(p.data(),nullptr,1));
    Bytes joined(2*n);std::memcpy(joined.data(),src.data(),n);
    check(zl::step(joined.data(),joined.data()+n));reference(src.data(),a.data(),w,h);
    same(joined.data()+n,a,w,h);
}
static void tiles(){
    if(!zl::supports_tiles()){std::puts("Tile instructions unavailable. Direct path only.");return;}
    constexpr int w=4096,h=512,n=w/8*h;
    Bytes a(n),b(n),c(n),p(n),q(n),r(n);
    std::mt19937 gen(1234567);
    for(auto& x:a)x=B(gen());
    zl::detail::convert<false>(a.data(),b.data());
    std::fill(c.begin(),c.end(),0);
    // Independent bit-by-bit check of all 2^21 tile positions.
    for(int y=0;y<h;y++)for(int x=0;x<w;x++) {
        int t=4096*(y%64)+64*(x%64)+8*(y/64)+x/512;
        c[t]|=B(((a[512*y+x/8]>>(x%8))&1)<<((x/64)%8));
    }
    same(b.data(),c,w,h);
    zl::detail::convert<true>(c.data(),q.data());same(q.data(),a,w,h);
    for(int dx:{0,1,63,31})for(int dy:{0,1,63,27}){
        std::fill(p.begin(),p.end(),0);
        // One independent mask in each of the 64*8 tiles.
        for(int i=0;i<512;i++)for(int j=0;j<9;j++)
            if(i>>j&1)set(p.data(),w,h,64*(i%64)+dx+j%3-1,64*(i/64)+dy+j/3-1);
        reference(p.data(),r.data(),w,h);
        check(zl::tiled(p.data(),q.data(),1)==q.data());same(q.data(),r,w,h);
    }
    for(int kind=0;kind<3;kind++){
        if(kind==1){
            std::fill(a.begin(),a.end(),0);
            for(auto xy:{std::pair<int,int>{1,0},{2,1},{0,2},{1,2},{2,2}})
                set(a.data(),w,h,xy.first-2,xy.second-2);
        }
        if(kind==2)for(auto& x:a)x=B(gen())&B(gen());
        r=a;
        for(int g=0;g<=130;++g){
            if(g){reference(r.data(),b.data(),w,h);r.swap(b);}
            if(g>3&&g!=15&&g!=16&&g!=31&&g!=32&&g!=33&&g!=63&&g!=64&&g!=65&&g!=127&&g!=128&&g!=130)continue;
            for(int mode=0;mode<3;mode++){
                p=a;q.assign(n,0x69);
                B* result=mode==0?zl::direct(p.data(),q.data(),g):mode==1?zl::tiled(p.data(),q.data(),g):zl::evolve(p.data(),q.data(),g);
                check(result==((g&1)?q.data():p.data()),"wrong final buffer",w,h,g);
                same(result,r,w,h);
            }
        }
    }
    for(int d:{-1,0,1,7,31,32,63,64,511,512,2048}){
        Guard a1(n+4096),b1(n+4096);B* x=a1.raw+a1.page+(d<0?4096:d);B* y=b1.raw+b1.page+(d<0?4096:0);
        std::memcpy(x,a.data(),n);
        check(zl::tiled(x,y,130)==x);same(x,r,w,h);
        check(!zl::tiled(x,x+1,7));check(!zl::tiled(y+1,y,8));check(!zl::tiled(nullptr,y,1));
    }
    std::puts("PASS. All tile positions, 16 x 512 seam masks, exact 0..130-generation checkpoints and tile guards.");
}
template<int W> static void wide_checks() {
    std::mt19937 rng(241243+W);
    for(int h:{3,4,5,6,7,11,12,13,14,15,16,17,31,65}){
        int n=(W/8)*h;
        Bytes src(n),ref(n),b(n);
        for(auto& x:src)x=B(rng());
        ref=src;
        Guard A(n+128),Bbuf(n+128);
        for(int g=0;g<=13;g++){
            if(g){reference(ref.data(),b.data(),W,h);b.swap(ref);}
            if(g==10||g==11)continue;
            for(int offset:{-1,0,1,63}){
                B* in=A.raw+A.page+(offset<0?A.inner-n:offset);
                B* out=Bbuf.raw+Bbuf.page+(offset<0?Bbuf.inner-n:(offset?64-offset:0));
                std::memset(A.raw+A.page,0x53,A.inner);std::memset(Bbuf.raw+Bbuf.page,0x81,Bbuf.inner);
                std::memcpy(in,src.data(),n);
                B* result=zl::evolve<W>(in,out,g,h);
                check(result==((g&1)?out:in),"wrong wide parity",W,h,g);
                same(result,ref,W,h);
                if(g<2)same(in,src,W,h);
                for(auto* z:{&A,&Bbuf}){
                    auto lo=z->raw+z->page;auto begin=z==&A?in:out;
                    B val=z==&A?0x53:0x81;
                    auto ok=[val](B v){return v==val;};
                    check(std::all_of(lo,begin,ok)&&std::all_of(begin+n,lo+z->inner,ok),"wide sentinels",W,h,g);
                }
                guards++;
            }
        }
    }
}
int main(){
    if(!zl::supported()){std::puts("unsupported CPU/OS");return 2;}
    exhaustive();
    std::mt19937 rng(1912);
    edges<512>(rng);edges<1024>(rng);edges<1536>(rng);edges<2048>(rng);
    edges<2560>(rng);edges<4096>(rng);edges<4608>(rng);edges<8192>(rng);
    generations();tiles();
    wide_checks<8192>();wide_checks<8704>();wide_checks<16384>();wide_checks<32768>();
    std::printf("PASS. 512 masks on both x edges (%d), %d guarded cases, %d board checks, %d other checks.\n",states,guards,boards,tests);
}

// Windows x86-64. Exercise each public API with its input ending exactly at
// the end of an owned readable page. The next page in our reservation is not
// committed. Test both starts and ends, and every tail at least twice.
#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <new>
#include <initializer_list>
#include <cstdio>
#include <cstdlib>
#include "zen4_kernels.hpp"
using namespace z4guide;
static unsigned long long count=0;
static void test(bool ok){
    if(!ok){std::fprintf(stderr,"Incorrect result at test %llu\n",count);std::exit(3);}
    count++;
}
int main(){
    SYSTEM_INFO si;GetSystemInfo(&si);
    size_t page=si.dwPageSize;
    auto* region=static_cast<B*>(VirtualAlloc(nullptr,4*page,MEM_RESERVE,PAGE_NOACCESS));
    if(!region || page<4096 || !VirtualAlloc(region+page,2*page,MEM_COMMIT,PAGE_READWRITE))return 2;
    B* mid=region+page;
    const auto maxn=2*page;
    for(int end=0;end<=1;end++){
        auto* p=new(mid) B[maxn];
        for(size_t i=0;i<maxn;i++)p[i]=B((i*i+i/17+37)%256);
        for(size_t n=0;n<=2304;n++){
            const auto* b=p+(end?maxn-n:0);
            U sum=0,delta=0;
            for(size_t i=0;i<n;i++){
                sum+=b[i];
                if(i>=512)delta+=std::abs(int(b[i])-int(b[i-512]));
            }
            for(auto w:{width::ymm,width::zmm})test(sum_bytes(b,n,w)==sum);
            test(sad512(b,n,false)==delta);test(sad512(b,n,true)==delta);
        }
        auto* q=new(mid) U[maxn/8];
        for(size_t i=0;i<maxn/8;i++)q[i]=0x635c3ba6955483bdULL*i;
        for(size_t n=0;n<=maxn/8;n++){
            U s=0;auto* x=q+(end?maxn/8-n:0);
            for(size_t i=0;i<n;i++)s+=__builtin_popcountll(x[i]);
            test(count_bits(x,n)==s);
        }
        auto* fp=new(mid) double[maxn/8];
        for(size_t i=0;i<maxn/8;i++)fp[i]=double(int(i%205)-102);
        for(size_t n=0;n<=maxn/8;n++){
            double s=0;auto* x=fp+(end?maxn/8-n:0);
            for(size_t i=0;i<n;i++)s+=x[i]*x[i];
            for(auto w:{width::ymm,width::zmm})test(sum_squares(x,n,w)==s);
        }
    }
    VirtualFree(region,0,MEM_RELEASE);
    std::printf("%llu boundary checks passed. Page size %zu B.\n",count,page);
}

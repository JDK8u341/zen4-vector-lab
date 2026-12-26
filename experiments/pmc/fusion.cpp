// Windows guard-page tests and timing of the two-output example.
#define NOMINMAX
#include <windows.h>
#include "zen4_sum_sample.hpp"
#include <cstdio>
#include <cstdlib>
#include <cinttypes>
#include <algorithm>
#include <random>
#include <vector>
using namespace zen4_stream;
using bytes_t=zen4_stream::byte;
using fp=totals(*)(const bytes_t*,size_t) noexcept;
static volatile u64 check1,check2;
static long long tick(){LARGE_INTEGER q;QueryPerformanceCounter(&q);return q.QuadPart;}
static size_t checks=0;
static void test(const bytes_t*p,size_t n){
    auto x=scalar(p,n);
    if(!(x==direct(p,n))||!(x==shifted(p,n))||!(x==fused256(p,n))||!(x==fused512(p,n))){std::fprintf(stderr,"check failed %zu\n",n);std::exit(8);}
    ++checks;
}
static int verify(){
    constexpr size_t bytes=4*4096;
    auto buf=(bytes_t*)VirtualAlloc(nullptr,bytes+8192,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!buf)return 7;
    DWORD old=0;
    if(!VirtualProtect(buf,4096,PAGE_NOACCESS,&old)||!VirtualProtect(buf+bytes+4096,4096,PAGE_NOACCESS,&old))return 7;
    auto p=buf+4096;std::mt19937 rng(144);
    test(nullptr,0);
    for(int mode=0;mode<4;mode++){
        for(size_t i=0;i<bytes;i++)p[i]=mode==0?0:mode==1?255:mode==2?((i/64)^i)&255:rng()&255;
        if(!VirtualProtect(p,bytes,PAGE_READONLY,&old))return 7;
        for(size_t n=0;n<=2304;n++){
            test(p+bytes-n,n);
            test(p,n);
        }
        for(size_t n=2305;n<=bytes;n+=29)test(p+bytes-n,n);
        for(size_t i=0;i<64;i++){test(p+i,4097+i);test(p+i,bytes-64);}
        test(p,bytes);
        if(!VirtualProtect(p,bytes,PAGE_READWRITE,&old))return 7;
    }
    VirtualFree(buf,0,MEM_RELEASE);
    std::printf("guarded tests=%zu SIMD=%d direct shifted fused256 fused512 correct\n",checks,(int)supported());
    return 0;
}
struct job {int kib,offset,rep;};
int main(int argc,char**argv){
    if(argc==1)return verify();
    if(argc!=3||!supported()||!supported_ymm())return 3;
    int cpu=std::atoi(argv[1]);int reps=std::atoi(argv[2]);if(reps<1||reps>128)return 1;
    if(cpu<0||cpu>15||!SetThreadAffinityMask(GetCurrentThread(),1ull<<cpu))return 4;
    if(!SetThreadPriority(GetCurrentThread(),THREAD_PRIORITY_ABOVE_NORMAL))return 5;
    LARGE_INTEGER f;QueryPerformanceFrequency(&f);
    constexpr size_t bytes=65ull<<20;
    auto buf=(bytes_t*)VirtualAlloc(nullptr,bytes,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!buf)return 6;
    for(size_t i=0;i<bytes/8;i++)((u64*)buf)[i]=i*0x9e3779b97f4a7c15ull^(i>>7);
    std::mt19937 rng(1046+cpu);
    std::vector<job> tasks;
    for(int r=0;r<reps;r++)for(int k:{8,256,1024,2048,4096,8192,16384,65536})for(int d:{0,1,32})tasks.push_back({k,d,r});
    std::shuffle(tasks.begin(),tasks.end(),rng);
    std::puts("cpu,kib,offset,rep,seq,mode,passes,GBs,ns,dense,sparse");
    fp volatile call[4]={direct,shifted,fused256,fused512};
    auto t0=tick();while(tick()-t0<f.QuadPart/7)check1=call[0](buf,(4096u<<10)+512).dense;
    const int order[4]={0,1,3,2};
    for(auto j:tasks){
        size_t n=(size_t)j.kib*1024;
        auto p=buf+64*((13*j.rep+cpu)%64)+j.offset;
        int passes=std::max(1,int((96ull<<20)/n));
        totals expected=call[0](p,n+512);
        for(int z=0;z<8;z++){
            int mode=(order[z<4?z:7-z]+j.rep+cpu/2)%4;
            auto warm=call[mode](p,n+512);
            u64 a=0,b=0;
            auto t=tick();
            for(int h=0;h<passes;h++){auto x=call[mode](p,n+512);a+=x.dense;b+=x.sparse;}
            auto end=tick();
            double ns=(end-t)*1.e9/f.QuadPart;
            check1=a;check2=b;
            if(!(warm==expected)||a!=expected.dense*passes||b!=expected.sparse*passes)return 11;
            std::printf("%d,%d,%d,%d,%d,%d,%d,%.8f,%.1f,%" PRIu64 ",%" PRIu64 "\n",
                cpu,j.kib,j.offset,j.rep,z,mode,passes,passes*n/ns,ns,a,b);
        }
    }
    VirtualFree(buf,0,MEM_RELEASE);
    return 0;
}

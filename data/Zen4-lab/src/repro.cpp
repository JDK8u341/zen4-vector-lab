// Ryzen 7 8745H demonstration. x86-64 GCC/Clang on Windows or Linux.
// g++ -O3 -std=c++17 repro.cpp -o repro.exe
// repro.exe [logical CPU]      Linux: ./repro [logical CPU]
// Only local, disjoint, 64-byte-aligned data. Single thread. No admin needed.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#if defined(_WIN32)
#define WIN32_LEAN_AND_MEAN
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#else
#include <sched.h>
#endif
#include <cpuid.h>
using U=unsigned char;
using Fn=void(*)(const U*,U*,size_t);
constexpr size_t bytes=2048,slots=128;
alignas(4096) static U src[4096],dest[slots][4096];
#define COPY(name,step,body) \
__attribute__((noinline,target("avx2,avx512f"),aligned(64))) \
static void name(const U* s,U* d,size_t passes){ \
    size_t i; \
    __asm__ volatile( \
        "1: xor %k[i],%k[i]\n\t" \
        ".p2align 6\n\t" \
        "2:\n\t" body \
        "add $" #step ",%[i]\n\t" \
        "cmp $2048,%[i]\n\t" \
        "jne 2b\n\t" \
        "dec %[passes]\n\t" \
        "jne 1b\n\t" \
        "vzeroupper\n\t" \
        :[i]"=&r"(i),[passes]"+&r"(passes):[s]"r"(s),[d]"r"(d):"ymm0","ymm1","cc","memory"); \
}
COPY(ymm,32,"vmovdqa (%[s],%[i]),%%ymm0\n\t"
            "vmovdqa %%ymm0,(%[d],%[i])\n\t")
COPY(zmm,64,"vmovdqa64 (%[s],%[i]),%%zmm0\n\t"
            "vmovdqa64 %%zmm0,(%[d],%[i])\n\t")
COPY(mixed,64,"vmovdqa (%[s],%[i]),%%ymm0\n\t"
              "vmovdqa 32(%[s],%[i]),%%ymm1\n\t"
              "vinserti64x4 $1,%%ymm1,%%zmm0,%%zmm0\n\t"
              "vmovdqa64 %%zmm0,(%[d],%[i])\n\t")
#undef COPY
static bool supported(){
    unsigned a,b,c,d;if(__get_cpuid_max(0,nullptr)<7)return false;
    __cpuid_count(1,0,a,b,c,d);if(!(c&(1u<<27)))return false;
    __asm__ volatile("xgetbv":"=a"(a),"=d"(d):"c"(0));
    if((a&0xe6)!=0xe6)return false;
    __cpuid_count(7,0,a,b,c,d);
    return (b&(1u<<5)) && (b&(1u<<16));
}
static bool pin(int cpu){
#ifdef _WIN32
    return cpu>=0 && cpu<64 && SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu);
#else
    if(cpu<0||cpu>=CPU_SETSIZE)return false;
    cpu_set_t cpus;CPU_ZERO(&cpus);CPU_SET(cpu,&cpus);
    return sched_setaffinity(0,sizeof(cpus),&cpus)==0;
#endif
}
static double measure(Fn fn,int page,int delta,int mib){
    const size_t passes=mib*1024*1024/bytes;
    auto* s=src+1024;auto* d=dest[page]+1024+delta;
    std::memset(d,0,bytes);fn(s,d,passes/16);
    __asm__ volatile("mfence":::"memory");
    auto a=std::chrono::steady_clock::now();
    fn(s,d,passes);
    __asm__ volatile("mfence":::"memory");
    auto b=std::chrono::steady_clock::now();
    if(std::memcmp(s,d,bytes)){std::fprintf(stderr,"Incorrect result\n");std::exit(3);}
    return bytes*passes/std::chrono::duration<double>(b-a).count()/1e9;
}
int main(int argc,char**argv){
    if(!supported()){std::puts("Requires AVX2, AVX-512F and OS support");return 1;}
    if(argc>1&&!pin(std::atoi(argv[1]))){std::puts("CPU affinity failed");return 2;}
    std::mt19937 rng(8745);
    for(auto&v:src)v=U(rng());
    std::memset(dest,127,sizeof(dest));
    int slow=-1,normal=-1,count=0;
    // Pilot is used only to find an example, never for the reported medians.
    for(int i=0;i<int(slots);i++){
        int bad=0,good=0;
        for(int r=0;r<5;r++){
            double y=measure(ymm,i,64,4),x=measure(zmm,i,64,4),z=measure(zmm,i,0,4);
            if(z/y>0.75 && z/y<1.35){
                bad+=x/y<0.25;
                good+=x/y>0.8 && x/y<1.25;
            }
        }
        if(bad>=3){count++;if(slow<0)slow=i;}
        if(good>=3 && normal<0)normal=i;
    }
    std::printf("Pilot: %d/%d candidates below 0.25x at +64 (specific to this allocation)\n",count,int(slots));
    if(slow<0)std::puts("No severe case in this allocation. This is a valid outcome.");
    for(int page:{slow,normal})if(page>=0){
        std::printf("%s slot %d; 24 NEW rounds; single-stream GB/s, paired ratios\n",page==slow?"slow":"control",page);
        std::puts("delta     256->256   512->512   256+256->512     Z/Y    mix/Y");
        for(int d:{-64,0,64,128,192,512,1024}){
            double raw[5][24]{};
            Fn fn[3]={ymm,zmm,mixed};
            std::array<int,3> order{0,1,2};
            for(int r=0;r<24;r++){
                if(!(r&1))std::shuffle(order.begin(),order.end(),rng);
                else std::reverse(order.begin(),order.end());
                for(int j:order)raw[j][r]=measure(fn[j],page,d,16);
                for(int j=1;j<=2;j++)raw[2+j][r]=raw[j][r]/raw[0][r];
            }
            std::printf("%+5d",d);
            for(int j=0;j<5;j++){
                std::sort(raw[j],raw[j]+24);
                auto v=(raw[j][11]+raw[j][12])*0.5;
                std::printf(j<2?" %10.2f":(j==2?" %14.2f":" %7.3f"),v);
            }
            std::puts("");
        }
    }
}

// Single thread, Windows x86-64, GCC/Clang. No global -mavx512* or -march=native.
// g++ -O3 -std=c++17 -mtune=znver4 -mxsave -fno-unroll-loops offset.cpp -o offset.exe
// offset.exe CPU even_rounds seed csv_path [sweep|large|copy|pages|all]
// Separate arrays, never overlapping. Offsets are relative to a (64 MiB + 64 KiB) gap.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <immintrin.h>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>
#include <cpuid.h>

using U = unsigned char;
constexpr size_t KiB=1024, MiB=KiB*KiB;
using Fn=void(*)(const U*,U*,size_t,size_t);
#define TARGET __attribute__((noinline, aligned(64),target("avx2,avx512f,avx512bw,avx512vl,avx512bitalg")))
#define ARGS const U* __restrict src, U* __restrict dst, size_t n, size_t reps
#define BARRIER() __asm__ volatile("" ::: "memory")

// Four vector operations per iteration, in increasing or decreasing address order.
// The copy variant is a control: same addresses, no POPCNT.
#define PAIR(NAME,V,OP) \
extern "C" TARGET void NAME##_forward(ARGS) { \
    const auto* in=(const V*)src; auto* out=(V*)dst; \
    for(size_t r=0;r<reps;r++){ \
        for(size_t i=0;i<n/sizeof(V);i+=4){ \
            out[i+0]=OP(in[i+0]); out[i+1]=OP(in[i+1]); \
            out[i+2]=OP(in[i+2]); out[i+3]=OP(in[i+3]); \
        } \
        BARRIER(); \
    } \
} \
extern "C" TARGET void NAME##_backward(ARGS) { \
    const auto* in=(const V*)src; auto* out=(V*)dst; \
    for(size_t r=0;r<reps;r++){ \
        for(size_t i=n/sizeof(V);i!=0;i-=4){ \
            out[i-1]=OP(in[i-1]); out[i-2]=OP(in[i-2]); \
            out[i-3]=OP(in[i-3]); out[i-4]=OP(in[i-4]); \
        } \
        BARRIER(); \
    } \
}
PAIR(pop_ymm,__m256i,_mm256_popcnt_epi8)
PAIR(pop_zmm,__m512i,_mm512_popcnt_epi8)
// An empty inline assembly constraint keeps the copy as explicit vector moves.
static __attribute__((always_inline,target("avx2"))) inline __m256i keep_y(__m256i x){
    __asm__ volatile("" : "+v"(x)); return x;
}
static __attribute__((always_inline,target("avx512f"))) inline __m512i keep_z(__m512i x){
    __asm__ volatile("" : "+v"(x)); return x;
}
PAIR(copy_ymm,__m256i,keep_y)
PAIR(copy_zmm,__m512i,keep_z)

static Fn ops[2][2][2]={
    {{pop_ymm_forward,pop_zmm_forward},{pop_ymm_backward,pop_zmm_backward}},
    {{copy_ymm_forward,copy_zmm_forward},{copy_ymm_backward,copy_zmm_backward}}
};
struct Task { size_t n; int delta,back,copy,first; };
static long long now(){LARGE_INTEGER q;QueryPerformanceCounter(&q);return q.QuadPart;}
static bool detect(){
    unsigned a,b,c,d;
    __cpuid_count(1,0,a,b,c,d);
    if(!(c&(1u<<27)) || (_xgetbv(0)&0xe6)!=0xe6) return false;
    __cpuid_count(7,0,a,b,c,d);
    const unsigned mask=(1u<<5)|(1u<<16)|(1u<<30)|(1u<<31);
    return (b&mask)==mask && (c&(1u<<12));
}
static bool verify(const U* src,U* dst){
    constexpr size_t n=256*KiB;
    for(int copy=0;copy<2;copy++){
        for(auto& direction:ops[copy]) for(auto fn:direction) {
            memset(dst-64,0xa5,n+128);
            fn(src,dst,n,2);
            for(size_t j=0;j<n;j++){
                unsigned val=src[j],s=0;
                for(int k=0;k<8;k++) s+=(val>>k)&1;
                if(dst[j]!=(copy?val:s))return false;
            }
            for(int j=0;j<64;j++)
                if(dst[j-64]!=0xa5 || dst[n+j]!=0xa5)return false;
        }
    }
    return true;
}
int main(int argc,char**argv){
    if(argc!=5 && argc!=6){
        fprintf(stderr,"offset.exe CPU even_rounds seed csv_path [sweep|large|copy|pages|all]\n");
        return 1;
    }
    const int cpu=atoi(argv[1]), rounds=atoi(argv[2]), seed=atoi(argv[3]);
    const char* mode=argc==6?argv[5]:"all";
    bool all=!strcmp(mode,"all"), small=all||!strcmp(mode,"sweep"),
         large=all||!strcmp(mode,"large"), control=all||!strcmp(mode,"copy"), pages=!strcmp(mode,"pages");
    if(cpu<0||cpu>63||rounds<2||rounds%2||(!small&&!large&&!control&&!pages)||!detect())return 2;
    if(!SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu))return 3;
    LARGE_INTEGER f;QueryPerformanceFrequency(&f);
    SYSTEM_INFO si;GetSystemInfo(&si);
    if(si.dwPageSize!=4096)return 4;
    auto* base=(U*)VirtualAlloc(nullptr,128*MiB+128*KiB,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!base)return 5;
    auto* src=base; auto* dest=base+64*MiB+64*KiB;
    std::mt19937 data(0x512256), random(seed);
    for(size_t i=0;i<64*MiB;i+=4){
        uint32_t x=data();memcpy(src+i,&x,4);
    }
    memset(dest,0,64*MiB+64*KiB);
    if(!verify(src,dest+192)){fprintf(stderr,"verification failed\n");return 6;}
    std::vector<Task> tasks;
    auto add=[&](size_t n,int delta,int copy){
        for(int b=0;b<2;b++)tasks.push_back({n,delta,b,copy,int(random()&1)});
    };
    if(small)for(size_t n:{8*KiB,256*KiB})
        for(int d=-8192;d<=8192;d+=64)add(n,d,0);
    if(control)for(size_t n:{8*KiB,256*KiB})
        for(int page:{-4096,0,4096})
            for(int d:{-1024,-512,-256,-192,-128,-64,0,64,128,192,256,512,1024})
                add(n,page+d,1);
    // Additional probe. Sweep page number at fixed low offsets in the direction of travel.
    // Only small arrays here. The highest output address stays well below base + 70 MiB.
    if(pages)for(size_t n:{8*KiB,256*KiB}){
        for(int page=0;page<=1024;page++){
            if(page>32 && page!=48 && (page & (page-1))) continue;
            for(int d:{0,64,128,192,2048})
                for(int b=0;b<2;b++)
                    tasks.push_back({n,4096*page+(b?-d:d),b,0,int(random()&1)});
        }
    }
    if(large)for(int d:{0,64,192,1024,2048,3904,4032,4096,4160,4288})add(64*MiB,d,0);
    FILE* file=fopen(argv[4],"wb");
    if(!file)return 7;
    puts(__VERSION__);
    printf("Verified, CPU %lu, %llu tasks, %d rounds, OS page %lu bytes, counter %lld Hz\n",
        GetCurrentProcessorNumber(),(unsigned long long)tasks.size(),rounds,si.dwPageSize,f.QuadPart);
    fflush(stdout);
    fprintf(file,"seed,cpu,round,operation,array_KiB,direction,delta_B,first_bits,passes,ymm_ticks,zmm_ticks,qpc_hz\n");
    const auto start=now();
    while(now()-start<f.QuadPart/5)pop_zmm_forward(src,dest,8192,1024);
    for(int round=0;round<rounds;round++){
        std::shuffle(tasks.begin(),tasks.end(),random);
        for(const auto& t:tasks){
            auto* dst=dest+t.delta;
            const size_t reps=(t.n==256*KiB?32:64)*MiB/t.n;
            const int first=t.first^(round&1);
            long long elapsed[2]{};
            for(int k=0;k<2;k++){
                int v=k^first;
                auto fn=ops[t.copy][t.back][v];
                fn(src,dst,t.n,std::max<size_t>(1,reps/16));
                BARRIER();
                auto before=now();
                fn(src,dst,t.n,reps);
                auto after=now();
                BARRIER();
                elapsed[v]=after-before;
            }
            fprintf(file,"%d,%d,%d,%s,%llu,%s,%d,%d,%llu,%lld,%lld,%lld\n",
                seed,cpu,round+1,t.copy?"copy":"pop",(unsigned long long)(t.n/KiB),
                t.back?"backward":"forward",t.delta,first?512:256,
                (unsigned long long)reps,elapsed[0],elapsed[1],f.QuadPart);
        }
        fflush(file);
    }
    printf("Time %.2f s\n",double(now()-start)/f.QuadPart);
    fclose(file); VirtualFree(base,0,MEM_RELEASE);
    return 0;
}

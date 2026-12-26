// Reproducible B3/S23 benchmark. C++17 for Windows x64 and Linux x86-64.
#ifndef NOMINMAX
#define NOMINMAX
#endif
#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#else
#include <sched.h>
#include <time.h>
#include <unistd.h>
#include <sys/mman.h>
#endif
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <cstring>
#include <cstdlib>
#include <array>
#include <vector>
#include <random>
#include <cmath>
#include <string>
#include <limits>
#include "zen4_life_max.hpp"
#include "base/life_step.hpp"
#ifndef ZL_EXEC_NAME
#define ZL_EXEC_NAME "Zen4-Life-Max"
#endif
using B=std::uint8_t;
using I=std::int64_t;
using U=std::uint64_t;
namespace zl=zen4_life_max;
constexpr int W=4096,H=512,bytes=W/8*H,spacing=(16<<20)+65536;
constexpr double cells=double(W)*H;
static I freq;
static I clockq(){
#ifdef _WIN32
    LARGE_INTEGER t;QueryPerformanceCounter(&t);return t.QuadPart;
#else
    timespec t{};clock_gettime(CLOCK_MONOTONIC_RAW,&t);return I(t.tv_sec)*1000000000+t.tv_nsec;
#endif
}
static bool init(int cpu){
#ifdef _WIN32
    LARGE_INTEGER q;QueryPerformanceFrequency(&q);freq=q.QuadPart;
    return cpu>=0 && cpu<64 && SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu)!=0;
#else
    freq=1000000000;
    if(cpu<0||cpu>=CPU_SETSIZE)return false;
    cpu_set_t set;CPU_ZERO(&set);CPU_SET(cpu,&set);
    return !sched_setaffinity(0,sizeof(set),&set);
#endif
}
struct Pool{
    B* base;
    static constexpr int size=spacing+bytes+8192;
    Pool(){
#ifdef _WIN32
        base=(B*)VirtualAlloc(nullptr,size,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
#else
        base=(B*)mmap(nullptr,size,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
        if(base==MAP_FAILED)base=nullptr;
#endif
        if(!base){std::fputs("allocation failed\n",stderr);std::exit(5);}
    }
    ~Pool(){
#ifdef _WIN32
        VirtualFree(base,0,MEM_RELEASE);
#else
        munmap(base,size);
#endif
    }
};
using Loop=B*(*)(B*,B*,int);
using Step=void(*)(const B*,B*,std::size_t,std::size_t);
static Step volatile baseline=zenlife::Rule<zenlife::Zmm,true>::step;
// Keep dimensions dynamic just as in the original multi-size driver.
__attribute__((noinline)) static B* original(B* p,B*q,int n){
    Step f=baseline;
    for(int i=0;i<n;i++){f(p,q,W,H);std::swap(p,q);}
    return p;
}
__attribute__((noinline)) static B* fast(B* p,B*q,int n){return zl::evolve<W>(p,q,n,H);}
static const char* which[]={"old","fast"};
static Loop const engines[]={original,fast};
static double speed(I dt,int n){return cells*n*double(freq)/(1.e9*dt);}
static U digest(const B*p){
    U x=14695981039346656037ull;
    for(int i=0;i<bytes;i++)x=(x^p[i])*1099511628211ull;
    return x;
}
static void fill(B*p,unsigned seed){
    std::mt19937 data(seed);
    for(int j=0;j<bytes;j+=4){std::uint32_t x=data();std::memcpy(p+j,&x,4);}
}
struct Meter{
    std::array<long long,3> t{};
    static Meter get(){
        Meter m;
#ifdef _WIN32
        FILETIME t[3];
        if(GetSystemTimes(&t[0],&t[1],&t[2]))for(int i=0;i<3;i++)m.t[i]=(I(t[i].dwHighDateTime)<<32)+t[i].dwLowDateTime;
#endif
        return m;
    }
    double since(const Meter& x)const{
        I total=t[1]+t[2]-x.t[1]-x.t[2];
        return total>0?100.-100.*(t[0]-x.t[0])/total:-1.;
    }
};
static double quantile(std::vector<double> a,double p=.5){
    std::sort(a.begin(),a.end());double k=p*(a.size()-1);
    auto j=std::size_t(k);return a[j]+(a[std::size_t(std::ceil(k))]-a[j])*(k-j);
}
static void help(){
    std::puts("Zen4-Life-Max  |  4096 x 512 B3/S23 torus, one CPU thread\n"
        "Usage: Zen4-Life-Max [logical_cpu [rounds [generations [seed [new.csv [offset]]]]]]\n"
        "Defaults: CPU 4, 24 rounds, 32 generations, seed 34629, no file, all offsets.\n"
        "Each round tests both engines with every selected offset (0,64,512,2048 bytes).\n"
        "Use a new CSV name, or - for no file. Set offset=0 for a long single-layout run.\n"
        "The timer includes all generations and the final store fence. Input is reset\n"
        "before each timing. Every result is compared byte by byte. No settings changed.");
}
static long parse(const char* z,long lo,long hi){
    char* end=nullptr;long v=std::strtol(z,&end,0);
    if(!z[0]||*end||v<lo||v>hi){help();std::exit(2);}return v;
}
#ifndef LIFE_ONLY_HELPERS
int main(int argc,char** argv){
    if(argc>7||(argc>1 && (argv[1][0]=='-'||argv[1][0]=='/'))){help();return argc>7?2:0;}
    if(!zl::supported()||!zenlife::supported()){
        std::puts("Need OS-enabled AVX-512F/BW/VL/VBMI2/BITALG for both engines.");return 1;
    }
    int cpu=argc>1?int(parse(argv[1],0,63)):4;
    int rounds=argc>2?int(parse(argv[2],1,100000)):24;
    int n=argc>3?int(parse(argv[3],1,10000000)):32;
    unsigned seed=argc>4?unsigned(parse(argv[4],0,2147483646)):0x8745;
    if(!init(cpu)){std::puts("CPU affinity failed. Select an available logical CPU.");return 3;}
    std::vector<int> offsets={0,64,512,2048};
    if(argc>6)offsets={int(parse(argv[6],0,4095))};
    FILE* f=nullptr;
    if(argc>5&&std::strcmp(argv[5],"-")!=0){
        f=std::fopen(argv[5],"wbx");if(!f){std::fprintf(stderr,"Cannot create fresh file %s\n",argv[5]);return 4;}
        std::fprintf(f,"cpu,seed,round,width,height,delta,generations,position,variant,ticks,qpc_hz,gcell_s,digest,load_pct\n");
    }
    std::printf("Path: %s (conversion included where applicable)\n",(n>=zl::detail::tile_after && zl::supports_tiles())?"64x64 tiles":"direct rows");
    Pool pool;
    std::vector<B> src(bytes),expect(bytes);fill(src.data(),seed);
    std::mt19937 plan(seed^0x3654ba7u);
    std::printf("%s  |  4096 x 512 torus, 1 thread on CPU %d, %d generations, seed %u\n",
        ZL_EXEC_NAME,cpu,n,seed);
    std::fflush(stdout);
    std::vector<double> vals[2],ratios;
    I total[2]={};int wins=0,over=0;
    // Warm up on exactly the same single thread. No initialization is timed.
    B* a=pool.base;B* bb=a+spacing;
    std::memcpy(a,src.data(),bytes);
    for(int j=0;j<6;j++){original(a,bb,64);fast(a,bb,64);}
    auto load0=Meter::get();
    const int coin=int(plan()&1);
    for(int r=0;r<rounds;r++){
        std::shuffle(offsets.begin(),offsets.end(),plan);
        for(auto d:offsets){
            int first=(coin+r+(d/64)%3)&1;
            B* b=bb+d; I elapsed[2]; double load[2];U sig=0;
            for(int pos=0;pos<2;pos++){
                int k=first^pos;
                auto run=engines[k];
                std::memcpy(a,src.data(),bytes);run(a,b,2);std::memcpy(a,src.data(),bytes);
                auto pre=Meter::get(); _mm_mfence();
                I t0=clockq();
                B* out=run(a,b,n);
                _mm_mfence();
                I dt=clockq()-t0;
                if(dt<=0 || out!=((n&1)?b:a))return 6;
                elapsed[k]=dt;load[k]=Meter::get().since(pre);
                if(!pos){std::memcpy(expect.data(),out,bytes);sig=digest(out);}
                else if(std::memcmp(expect.data(),out,bytes)){
                    std::fprintf(stderr,"Board mismatch, offset=%d, round=%d\n",d,r);return 7;
                }
            }
            for(int pos=0;pos<2;pos++){
                int k=first^pos;double rate=speed(elapsed[k],n);
                total[k]+=elapsed[k];vals[k].push_back(rate);
                if(f)std::fprintf(f,"%d,%u,%d,%d,%d,%d,%d,%d,%s,%lld,%lld,%.8f,%016llx,%.2f\n",
                    cpu,seed,r,W,H,d,n,pos,which[k],(long long)elapsed[k],(long long)freq,rate,(unsigned long long)sig,load[k]);
            }
            wins+=elapsed[1]<elapsed[0];over+=speed(elapsed[1],n)>200.;
            ratios.push_back(double(elapsed[0])/elapsed[1]);
            if(n>=65536)std::printf("round %d, offset %d | old %.2f, fast %.2f Gcell/s, wall %.3fs + %.3fs, equal\n",
                r,d,speed(elapsed[0],n),speed(elapsed[1],n),double(elapsed[0])/freq,double(elapsed[1])/freq);
        }
        if(f)std::fflush(f);
        std::fflush(stdout);
    }
    if(f&&std::fclose(f))return 8;
    std::printf("System busy over run %.1f%% (negative means unavailable)\n",Meter::get().since(load0));
    auto count=ratios.size();
    for(int k=0;k<2;k++)std::printf("%-4s  median %7.2f  IQR %.2f..%.2f  aggregate %.2f Gcell/s\n",
        which[k],quantile(vals[k]),quantile(vals[k],.25),quantile(vals[k],.75),speed(total[k],n)*count);
    std::printf("paired median %.4fx | faster %d/%zu | >200: %d/%zu | full boards match\n",
        quantile(ratios),wins,count,over,count);
    return 0;
}
#endif

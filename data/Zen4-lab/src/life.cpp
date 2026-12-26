// x86-64 Windows. Build: g++ -std=c++17 -O3 -mtune=znver4 life.cpp -o life.exe
// Usage: life.exe cpu seed rounds output.csv (rounds must be a multiple of six)
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <algorithm>
#include <array>
#include <random>
#include <vector>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include "life_step.hpp"
using namespace zenlife;
using Step=void(*)(const B*,B*,size_t,size_t);
struct Variant{const char* name;Step fn;};
static const Variant variants[]={
    {"rows_y",Rule<Ymm,false>::step},{"rows_z",Rule<Zmm,false>::step},{"rows_mix",Rule<Split,false>::step},
    {"cols_y",Rule<Ymm,true>::step},{"cols_z",Rule<Zmm,true>::step},{"cols_mix",Rule<Split,true>::step}};
static long long clockq(){LARGE_INTEGER t; QueryPerformanceCounter(&t);return t.QuadPart;}
static void scalar(const B*p,B*q,int w,int h){
    std::memset(q,0,w/8*h);
    for(int y=0;y<h;y++) for(int x=0;x<w;x++){
        int s=0,center=0;
        for(int dy=-1;dy<=1;dy++)for(int dx=-1;dx<=1;dx++){
            int k=((y+h+dy)%h)*w+(x+w+dx)%w;
            int alive=(p[k/8]>>(k%8))&1;
            if(dx||dy)s+=alive;else center=alive;
        }
        if(s==3 || (center && s==2))q[(y*w+x)/8]|=1u<<(x%8);
    }
}
static void verify(){
    std::mt19937 r(512);
    int checks=0;
    for(auto wh:std::array<std::pair<int,int>,5>{{{512,3},{512,17},{1024,11},{1536,23},{4096,19}}}){
        int w=wh.first,h=wh.second,n=w/8*h;
        std::vector<B> in(n),ref(n),out(n+128);
        for(auto&v:in)v=B(r());
        for(int g=0;g<12;g++){
            scalar(in.data(),ref.data(),w,h);
            for(auto v:variants){
                std::fill(out.begin(),out.end(),0xad);
                v.fn(in.data(),out.data()+64,w,h);
                if(std::memcmp(out.data()+64,ref.data(),n)){
                    std::fprintf(stderr,"Wrong: %s at %dx%d step %d\n",v.name,w,h,g);std::exit(3);
                }
                for(int i=0;i<64;i++) if(out[i]!=0xad || out[i+64+n]!=0xad)std::exit(4);
                checks++;
            }
            std::swap(in,ref);
        }
    }
    std::printf("Scalar cross-checks: %d\n",checks);
}
struct Task{int w,h,generations,delta;std::array<int,6> indices;};
static void run(Step f,B*p,B*q,const Task& t,int count){
    for(int j=0;j<count;j++){f(p,q,t.w,t.h);std::swap(p,q);}
}
int main(int argc,char**argv){
    if(argc!=5 || !supported())return 1;
    int cpu=std::atoi(argv[1]),seed=std::atoi(argv[2]),rounds=std::atoi(argv[3]);
    if(cpu<0 || cpu>=64 || !SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu) || rounds<=0 || rounds%6)return 2;
    verify();
    std::vector<Task> cases;
    for(int d:{0,64,512,2048}){
        for(Task t:std::array<Task,4>{{{1024,64,512,d,{}},{4096,512,32,d,{}},{8192,4096,4,d,{}},{16384,8192,2,d,{}}}}){
            t.indices={0,1,2,3,4,5};cases.push_back(t);
        }
    }
    const size_t cap=16ull<<20;
    B* pool=(B*)VirtualAlloc(nullptr,4*cap+131072,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!pool)return 5;
    B* init=pool+2*cap+131072;
    B* expected=init+cap;
    std::mt19937 rng(seed),data(0x8745);
    for(size_t j=0;j<cap;j+=4){uint32_t bits=data();std::memcpy(init+j,&bits,4);}
    LARGE_INTEGER hz;QueryPerformanceFrequency(&hz);
    FILE* file=std::fopen(argv[4],"wb");if(!file)return 6;
    std::fprintf(file,"cpu,seed,round,width,height,bytes,delta,generations,variant,position,ticks,qpc_hz\n");
    auto begin=clockq();
    for(int r=0;r<rounds;r++){
        std::shuffle(cases.begin(),cases.end(),rng);
        for(auto& t:cases){
            size_t n=size_t(t.w)*t.h/8;
            B *a=pool, *b=a+cap+65536+t.delta;
            if(r%6==0)std::shuffle(t.indices.begin(),t.indices.end(),rng);
            for(int pos=0;pos<6;pos++){
                auto v=variants[t.indices[(pos+r)%6]];
                std::memcpy(a,init,n);
                run(v.fn,a,b,t,2);
                std::memcpy(a,init,n);_mm_mfence();
                auto t0=clockq();
                run(v.fn,a,b,t,t.generations);_mm_mfence();
                auto ticks=clockq()-t0;
                // The final board is in a after an even number of generations.
                if(pos==0)std::memcpy(expected,a,n);
                else if(std::memcmp(expected,a,n)){std::fprintf(stderr,"Results disagree\n");return 7;}
                std::fprintf(file,"%d,%d,%d,%d,%d,%llu,%d,%d,%s,%d,%lld,%lld\n",cpu,seed,r+1,t.w,t.h,
                    (unsigned long long)n,t.delta,t.generations,v.name,pos+1,ticks,hz.QuadPart);
            }
        }
        std::fflush(file);
    }
    std::printf("Full boards verified: %llu timings, %.2f s\n",
        (unsigned long long)(cases.size()*rounds*6),double(clockq()-begin)/hz.QuadPart);
    std::fclose(file);VirtualFree(pool,0,MEM_RELEASE);return 0;
}

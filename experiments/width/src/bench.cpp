// Windows x86-64 harness. The timed code is in loops.S (run generate.py first).
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <immintrin.h>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <random>
#include <cpuid.h>

using B=unsigned char;
using Fn=void(*)(const B*,B*,size_t,size_t);
#define ITEM(name,op) extern "C" void name(const B*, B*, size_t, size_t);
#include "list.inc"
#undef ITEM
struct Kernel {const char* name; const char* op; Fn fn;};
#define ITEM(name,op) {#name,#op,name},
#ifdef TEST_APP
#include "app.hpp"
#endif
static const Kernel kernels[]={
#ifdef TEST_APP
    ITEM(app_dirz,pop) ITEM(app_diry,pop)
    ITEM(app_y,pop) ITEM(app_z,pop) ITEM(app_mix,pop) ITEM(app_rev,pop) ITEM(app_nt,pop)
    ITEM(sum_y,pop) ITEM(sum_z,pop) ITEM(sum_mix,pop) ITEM(sum_rev,pop) ITEM(sum_nt,pop)
#endif
#include "list.inc"
};
#undef ITEM
using namespace std;
constexpr size_t K=1024,M=K*K;
static long long now(){LARGE_INTEGER stamp;QueryPerformanceCounter(&stamp);return stamp.QuadPart;}
static long long cycles(){ULONG64 c=0;QueryThreadCycleTime(GetCurrentThread(),&c);return c;}
static bool cpuok(){
    unsigned a,b,c,d; __cpuid_count(1,0,a,b,c,d);
    if(!(c&(1u<<27)) || (_xgetbv(0)&0xe6)!=0xe6)return false;
    __cpuid_count(7,0,a,b,c,d);
    const unsigned mask=(1u<<5)|(1u<<16)|(1u<<30)|(1u<<31);
    printf("CPU %lu, CPUID.7 EBX=%08x ECX=%08x\n",GetCurrentProcessorNumber(),b,c);
    return (b&mask)==mask && (c&(1u<<12));
}
static B pc(B a){B s=0;for(int i=0;i<8;i++)s+=(a>>i)&1;return s;}
static B expected(const string&op, B val){
    if(op=="copy")return val;
    if(op=="pop")return pc(val);
    if(op=="constant")return 0x5a;
    if(op=="read")return 0xcc;
    fprintf(stderr,"Unhandled opcode %s\n",op.c_str()); exit(5);
}
static void verify(){
    alignas(64) B in[32768],out[32768+128];
    mt19937 rd(0x257);
    for(auto&v:in)v=B(rd());
    for(const auto& k:kernels){
        const string op(k.op);
        int first=0,width=0;
        const bool partial=sscanf(k.op,"line%dx%d",&first,&width)==2;
        for(int n:{1024,2048,8192,32768}){
            memset(out,0xcc,sizeof(out));
            k.fn(in,out+64,n,3);
            _mm_mfence();
            for(int i=0;i<n;i++){
                auto ref=partial?B((i>=first&&i<first+width)?0x5a:0xcc):expected(op,in[i]);
                if(out[i+64]!=ref){
                    fprintf(stderr,"Check failed: %s n=%d i=%d observed=%u reference=%u\n",k.name,n,i,out[i+64],ref);exit(6);
                }
            }
            for(int i=0;i<64;i++)if(out[i]!=0xcc || out[64+n+i]!=0xcc){
                fprintf(stderr,"Bounds check failed: %s\n",k.name);exit(7);
            }
        }
    }
    printf("Verified %u kernels\n",unsigned(sizeof(kernels)/sizeof(Kernel)));
}
struct Group {
    string tag;
    size_t bytes,start,gap,reps;
    vector<const Kernel*> list;
};
static void fail(const string&msg){cerr<<msg<<endl;exit(10);}
static const Kernel* findk(const string&name){
    for(auto&k:kernels)if(name==k.name)return &k;
    fail("Unknown kernel "+name);return nullptr;
}
// A separate pilot labels a few layouts, then holds them fixed while running
// an independent test. The main experiment never reuses pilot timings.
// "slow" and "neutral" describe only the +64 B reference case.
static void select_pairs(vector<Group>& groups,B*pool,int seed,const string&output){
    const size_t gap0=64*M+64*K;
    FILE* survey=fopen((output+".screen").c_str(),"wb");
    if(!survey)fail("Cannot write pilot");
    fprintf(survey,"seed,candidate,source,basegap,rep,yticks,zticks,zero_ticks\n");
    auto timing=[&](Fn fn,B* s,B*d){
        fn(s,d,2048,128); _mm_mfence();
        auto a=now();fn(s,d,2048,2048);_mm_mfence();return now()-a;
    };
    size_t sx=0,sy=0,nx=0,ny=0;
    int slow=0,neutral=0,total=0;
    // Keep the first eligible pair, not the most extreme one.
    for(int i=0;i<256;i++){
        const size_t src=i<128?0:4096*(i-128);
        const size_t gap=gap0+(i<128?4096*i:0);
        auto a=pool+src+1024,b=a+gap;
        int red=0,green=0;
        for(int r=0;r<5;r++){
            auto y=timing(y_copy,a,b+64), z=timing(z_copy,a,b+64), ref=timing(z_copy,a,b);
            fprintf(survey,"%d,%d,%llu,%llu,%d,%lld,%lld,%lld\n",seed,i,
                (unsigned long long)src,(unsigned long long)gap,r+1,y,z,ref);
            double f=double(y)/z,g=double(y)/ref;
            if(f<0.25 && g>0.75 && g<1.35)red++;
            if(f>0.80 && f<1.25 && g>0.75 && g<1.35)green++;
        }
        if(red>=3 && slow++==0){sx=src;sy=gap;}
        if(green>=3 && neutral++==0){nx=src;ny=gap;}
        total++;
        if(total>=128 && slow && neutral)break;
    }
    fclose(survey);
    printf("Pilot: %d candidates, %d slow, %d neutral\n",total,slow,neutral);
    vector<Group> cases;
    for(const auto& spec:groups){
        if(spec.tag.rfind("select_",0)!=0){cases.push_back(spec);continue;}
        for(int j=0;j<2;j++){
            if(!(j?neutral:slow))continue;
            Group g=spec;
            g.tag=string(j?"neutral_":"slow_")+g.tag.substr(7);
            g.start+=(j?nx:sx);g.gap+=((j?ny:sy)-gap0);
            cases.push_back(g);
        }
    }
    if(cases.empty())fail("No classifiable layouts");
    groups.swap(cases);
}
int main(int argc,char**argv){
    if(argc!=6){fprintf(stderr,"bench.exe plan.txt file.csv cpu seed rounds\n"); return 1;}
    int cpu=atoi(argv[3]),seed=atoi(argv[4]),rounds=atoi(argv[5]);
    if(cpu<0 || cpu>63 || rounds<=0 || rounds>500 || rounds%2 || !SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu))return 2;
    if(!cpuok())return 3;
    LARGE_INTEGER h;QueryPerformanceFrequency(&h);
    ifstream plan(argv[1]);string line;
    vector<Group> groups;
    size_t space=0;
    bool pilot=false;
    while(getline(plan,line)){
        if(line.empty()||line[0]=='#')continue;
        istringstream ss(line); Group g;
        string kernel; size_t work;
        if(!(ss>>g.tag>>g.bytes>>g.start>>g.gap>>work))fail("Malformed plan row: "+line);
        if(g.bytes==0 || g.bytes%1024 || g.gap<g.bytes ||
           g.bytes>96*M || g.start>128*M || g.gap>192*M || work<g.bytes || work>2ull*1024*M || work%g.bytes)fail("Invalid size/alignment: "+line);
        if(g.tag.rfind("select_",0)==0){pilot=true;space=max(space,g.start+g.gap+g.bytes+2*M);}
        g.reps=work/g.bytes;
        while(ss>>kernel){
            if((g.start%64 || g.gap%64) && kernel.rfind("unal_",0)!=0 && kernel.rfind("app_",0)!=0)
                fail("Unaligned plan requires unal_* or app_* functions");
            g.list.push_back(findk(kernel));
        }
        if(g.list.empty())fail("No kernel in plan row: "+line);
        space=max(space,g.start+g.gap+g.bytes);
        groups.push_back(g);
    }
    if(groups.empty())fail("Empty plan");
    verify();
#ifdef TEST_APP
    test_api();
#endif
    if(space>192*M)fail("Excessive memory request");
    space=(space+65535)&~size_t(65535);
    auto* pool=(B*)VirtualAlloc(nullptr,space,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!pool)fail("VirtualAlloc failed");
    mt19937 data(0x512256u), rng(seed);
    for(size_t i=0;i<space;i+=4){uint32_t val=data();memcpy(pool+i,&val,4);}
    // Different groups may overlap outside a timed call. Each individual pair
    // always has disjoint input and output. All instructions are data independent.
    FILE* f=fopen(argv[2],"wb");if(!f)fail("Cannot write CSV");
    fprintf(f,"cpu,seed,round,tag,bytes,start,gap,passes,position,kernel,ticks,qpc_hz,thread_cycles\n");
    printf("Plan %s, %u groups; %u KiB committed; QPC=%lld Hz, %d rounds, seed %d\n",
        argv[1],unsigned(groups.size()),unsigned(space/K),h.QuadPart,rounds,seed);
    fflush(stdout);
    auto t0=now();
    while(now()-t0<h.QuadPart/5)y_copy(pool,pool+(space/2),8192,1024);
    if(pilot)select_pairs(groups,pool,seed,argv[2]);
    fflush(stdout);
    size_t samples=0;
    for(int round=0;round<rounds;round++){
        shuffle(groups.begin(),groups.end(),rng);
        for(auto&g:groups){
            if(!(round&1))shuffle(g.list.begin(),g.list.end(),rng);
            else reverse(g.list.begin(),g.list.end());
            B* src=pool+g.start;
            B* dst=src+g.gap;
            int pos=0;
            for(const auto* k:g.list){
                k->fn(src,dst,g.bytes,max<size_t>(1,g.reps/16));
                _mm_mfence();
                const auto c0=cycles();
                const auto a=now();
                k->fn(src,dst,g.bytes,g.reps);
                _mm_mfence();
                const auto b=now();
                const auto c1=cycles();
                if(b<=a)fail("Timer error");
                fprintf(f,"%d,%d,%d,%s,%llu,%llu,%llu,%llu,%d,%s,%lld,%lld,%lld\n",
                    cpu,seed,round+1,g.tag.c_str(),(unsigned long long)g.bytes,(unsigned long long)g.start,
                    (unsigned long long)g.gap,(unsigned long long)g.reps,++pos,k->name,b-a,h.QuadPart,c1-c0);
                samples++;
            }
        }
        fflush(f);
    }
    printf("%llu samples, %.2f s wall time\n",(unsigned long long)samples,double(now()-t0)/h.QuadPart);
    fclose(f);VirtualFree(pool,0,MEM_RELEASE);return 0;
}

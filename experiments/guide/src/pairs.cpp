// Matched ABBA / BAAB blocks for Windows x86-64. Build after running kern.py.
// Each call traverses exactly n input bytes. Extra reads are never counted.
// No Win32 settings are modified outside this benchmark's own thread.
#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <psapi.h>
#include <immintrin.h>
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <string>
#include <sstream>
#include <vector>
#include <random>
#include <set>
#include <cpuid.h>
using namespace std;
using U=uint64_t; using B=unsigned char;
using F=U(*)(const B*,const B*,size_t,size_t);
#define FN(name,op) extern "C" U name(const B*,const B*,size_t,size_t);
#include "functions.inc"
#undef FN
struct Method {string name,op;F f;};
#ifdef GUIDE_API
#include "wrappers.hpp"
#endif
#ifdef AUTO_API
#define AUTO(fn,op) extern "C" U fn(const B*,const B*,size_t,size_t);
#include "auto_entries.inc"
#undef AUTO
#endif
const Method methods[]={
#ifdef AUTO_API
#define AUTO(fn,op) {#fn,#op,fn},
#include "auto_entries.inc"
#undef AUTO
#endif
#ifdef GUIDE_API
    {"api_bits","pop64",api_bits},{"api_sqy","squares",api_sqy},{"api_sqz","squares",api_sqz},
    {"api_carry_reuse","sad",api_carry_reuse},{"api_carry_plain","sad",api_carry_plain},
#if defined(AFTER_API)
    {"api_after_sqz","squares",api_after_sqz},
#endif
#endif
#define FN(name,op) {#name,#op,::name},
#include "functions.inc"
#undef FN
};
constexpr U Ki=1024, Mi=Ki*Ki, Pad=512*Ki;
static void require(bool ok,const string& what){
    if(!ok){fprintf(stderr,"Check failed: %s\n",what.c_str());exit(2);}
}
static const Method* lookup(string s){
    for(const auto& m:methods)if(s==m.name)return &m;
    require(false,s);return nullptr;
}
static long long now(){LARGE_INTEGER v;QueryPerformanceCounter(&v);return v.QuadPart;}
static U tc(){ULONG64 v=0;QueryThreadCycleTime(GetCurrentThread(),&v);return v;}
static DWORD faults(){
    PROCESS_MEMORY_COUNTERS pc{};
    if(!GetProcessMemoryInfo(GetCurrentProcess(),&pc,sizeof(pc)))return 0;
    return pc.PageFaultCount;
}
static bool cpuok(){
    unsigned a,b,c,d;
    __cpuid_count(1,0,a,b,c,d);
    if(!(c&(1u<<12)) || !(c&(1u<<27)) || (_xgetbv(0)&0xe6)!=0xe6)return false;
    __cpuid_count(7,0,a,b,c,d);
    return (c&(1u<<12)) && (c&(1u<<14)) && (c&(1u<<11)) && (c&(1u<<1)) && (b&(1u<<5))&&(b&(1u<<16))&&(b&(1u<<30))&&(b&(1u<<31));
}
struct Choice{const Method* m; int extra,step;};
struct Pair{string tag;size_t n;array<Choice,2> sides;bool first;U expected[2];};
static volatile U observed;
static U reference(const B* p,size_t n,const string&op,int delta=0){
    if(op=="read")return n;
    U result=0;
    if(op=="rotated"){for(size_t i=0;i<n;i++)result+=(p+delta)[i];return result;}
    if(op=="sad"){for(size_t i=0;i<n;i++)result+=abs(int(p[i])-int((p+delta)[i]));return result;}
    if(op=="bytesum"){for(size_t i=0;i<n;i++)result+=p[i];return result;}
    if(op=="squares"){
        double sum=0;
        for(size_t i=0;i<n;i+=8){double val;memcpy(&val,p+i,8);sum+=val*val;}
        return U(sum);
    }
    if(op=="pop64"){
        for(size_t i=0;i<n;i+=8){U val;memcpy(&val,p+i,8);result+=__builtin_popcountll(val);}
        return result;
    }
    for(size_t i=0;i<n;i+=8){
        U q;memcpy(&q,p+i,8);
        if(op=="xor64")result^=q;
        else if(op=="add64")result+=q;
        else require(false,op);
    }
    return result;
}
static void verify(const B* p){
    alignas(64) double fptest[9216];
    for(int i=0;i<9216;i++)fptest[i]=double(i%33-16);
    for(auto n:{4096u,65536u}){
        for(auto& m:methods){
            const auto* data=m.op=="squares"?reinterpret_cast<const B*>(fptest+512):p;
            for(int delta:{-4096,0,64,512,4096}){
                if(m.name.find("carry")!=string::npos && delta!=512)continue;
                U target=reference(data,n,m.op,delta);
                U v=m.f(data,data+delta,n,256);
                require(v==target,m.name+" incorrect reduction");
            }
        }
    }
}
int main(int argc,char**argv){
    if(argc<6 || argc>9){
        puts("pairs.exe plan.txt out.csv cpu seed blocks [minMiB=32] [start_lines=0] [prime=0]");return 1;}
    int cpu=atoi(argv[3]),seed=atoi(argv[4]),blocks=atoi(argv[5]);
    int minMB=argc>6?atoi(argv[6]):32;
    int start=argc>7?atoi(argv[7]):0;
    int prime=argc>8?atoi(argv[8]):0;
    require(prime>=0 && prime<=16,"prime");
    require(cpu>=0 && cpu<64 && SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu),"pin");
    require(blocks>0 && blocks<=256 && !(blocks%2) && minMB>0 && minMB<=256 && start>=0 && start<1024,"config");
    require(cpuok(),"AVX-512F/BW/VL/BITALG/VPOPCNTDQ/VNNI/VBMI, FMA, AVX2 and OS support");
    LARGE_INTEGER hz;QueryPerformanceFrequency(&hz);
    vector<Pair> jobs;
    ifstream f(argv[1]);string line;
    mt19937 rng(seed);
    size_t extent=0;set<string> ids;
    while(getline(f,line)){
        if(line.empty()||line[0]=='#')continue;
        Pair q{};size_t kib;string aa,bb;
        istringstream stream(line);
        require(bool(stream>>q.tag>>kib>>aa>>q.sides[0].extra>>q.sides[0].step>>bb>>q.sides[1].extra>>q.sides[1].step),line);
        require(ids.insert(q.tag).second && kib>=4 && kib<=128*1024 && kib%4==0,"id or size");
        q.n=kib*Ki;q.sides[0].m=lookup(aa);q.sides[1].m=lookup(bb);
        for(auto& s:q.sides){
            if(s.m->name.find("segment_")==0)require((q.n&(q.n-1))==0 && s.step>=0 && s.step<256 && q.n>=(256U<<(s.step&15)),"segment parameters");
            if(s.m->name.find("walk_")==0)require((q.n&(q.n-1))==0 && s.step%2==1,"walk power-of-two size, odd step");
            require(s.extra>=-int(Pad/2) && s.extra<=int(Pad/2) && s.step>=0 && s.step<=256,"probe span");
        }
        q.first=(rng()&1)!=0;
        jobs.push_back(q);extent=max(extent,q.n);
    }
    require(!jobs.empty(),"empty plan");
    auto pool=(B*)VirtualAlloc(nullptr,extent+2*Pad,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    require(pool!=nullptr,"buffer");
    // Fixed seed for the data; independent from the randomization of timing order.
    bool usefp=false;
    for(auto& q:jobs)usefp|=q.sides[0].m->op=="squares";
    mt19937_64 init(8745512);
    for(size_t i=0;i<extent+2*Pad;i+=8){auto v=init();if(usefp){double x=double(int(v%33)-16);memcpy(pool+i,&x,8);}else memcpy(pool+i,&v,8);}
    const B* input=pool+Pad+64*start;
    for(auto& q:jobs)if(q.sides[0].m->op=="rotated"){
        require(!usefp && q.sides[0].extra>=0 && q.sides[1].extra>=0 && q.sides[0].extra<=64 && q.sides[1].extra<=64,"rotation span");
        memcpy(pool+Pad+64*start+q.n,input,64);
    }
    verify(input);
    vector<pair<pair<size_t,string>,U>> answers;
    for(auto& q:jobs){
        auto op=q.sides[0].m->op;
        require(op==q.sides[1].m->op && ((op=="squares")==usefp),"mixed operation");
        for(int side=0;side<2;side++){
            int delta=(op=="sad"||op=="rotated")?q.sides[side].extra:0;
            if(q.sides[side].m->name.find("carry")!=string::npos)require(delta==512,"fixed lag");
            pair<size_t,string> key={q.n,op+":"+to_string(delta)};
            auto it=find_if(answers.begin(),answers.end(),[&](const auto& r){return r.first==key;});
            if(it==answers.end()){
                q.expected[side]=reference(input,q.n,op,delta);answers.push_back({key,q.expected[side]});
            }else q.expected[side]=it->second;
        }
    }
    for(auto& q:jobs)if(q.sides[0].m->op=="rotated")require(q.expected[0]==q.expected[1],"same multiset");
    FILE* file=fopen(argv[2],"wb");require(file!=nullptr,"open CSV");
    fprintf(file,"cpu,seed,start_lines,block,tag,bytes,passes,sequence,index,side,fn,extra,step,ticks,hz,thread_cycles,fault_delta,elapsed_ticks\n");
    const long long t0=now();
    while(now()-t0<hz.QuadPart/6)observed=z(input,input,extent,256);
    printf("CPU %d. %u kernels verified. %llu KiB; %u contrasts x %d blocks. QPC %lld.\n",cpu,unsigned(size(methods)),(unsigned long long)(extent/Ki),unsigned(jobs.size()),blocks,hz.QuadPart);
    fflush(stdout);
    int total=0;
    for(int rep=0;rep<blocks;++rep){
        shuffle(jobs.begin(),jobs.end(),rng);
        for(auto& q:jobs){
            if(!(rep&1))q.first=(rng()&1)!=0;
            else q.first=!q.first;
            int a=q.first?1:0;
            int seq[4]={a,1-a,1-a,a};
            struct Value{long long ticks,elapsed;U cycles;};
            Value sample[4];
            const size_t repeat=max<size_t>(1,(Mi*minMB+q.n-1)/q.n);
            const auto faults0=faults();
            for(int j=0;j<4;++j){
                const Choice& c=q.sides[seq[j]];
                const auto fn=c.m->f;
                const B* p=input+c.extra;
                for(int k=0;k<prime;k++)observed=fn(input,p,q.n,c.step);
                _mm_mfence();
                const auto c0=tc();
                const auto t=now();
                U answer=0;
                for(size_t i=0;i<repeat;++i)answer+=fn(input,p,q.n,c.step);
                _mm_mfence();
                auto end=now();auto cost=tc()-c0;
                observed=answer;
                require(answer==q.expected[seq[j]]*repeat,"full-size answer: "+c.m->name);
                sample[j]={end-t,end-t0,cost};
            }
            const auto faultdelta=faults()-faults0;
            require(GetCurrentProcessorNumber()==DWORD(cpu),"migration");
            for(int j=0;j<4;++j){
                const auto& c=q.sides[seq[j]];
                const auto& v=sample[j];require(v.ticks>0,"timer");
                fprintf(file,"%d,%d,%d,%d,%s,%llu,%llu,%s,%d,%c,%s,%d,%d,%lld,%lld,%llu,%lu,%lld\n",
                        cpu,seed,start,rep+1,q.tag.c_str(),(unsigned long long)q.n,(unsigned long long)repeat,
                        a?"BAAB":"ABBA",j+1,'A'+seq[j],c.m->name.c_str(),c.extra,c.step,v.ticks,
                        hz.QuadPart,(unsigned long long)v.cycles,faultdelta,v.elapsed);
                ++total;
            }
        }
        fflush(file);
    }
    fclose(file);VirtualFree(pool,0,MEM_RELEASE);
    printf("%d times, %.2f seconds\n",total,(now()-t0)/double(hz.QuadPart));
}

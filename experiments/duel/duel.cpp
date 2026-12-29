#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <cstdio>
#include <cstring>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <random>
#include <cstdint>
#include <immintrin.h>
using B=std::uint8_t;
constexpr int bytes=262144;
using U=std::uint64_t;
static U tick(){LARGE_INTEGER x;QueryPerformanceCounter(&x);return x.QuadPart;}
struct Stamp{
    U total,idle,t;
    static U u(FILETIME f){return (U(f.dwHighDateTime)<<32)+f.dwLowDateTime;}
    static Stamp read(){
        FILETIME a{},b{},c{},d{},e{},f{},g{};
        GetSystemTimes(&a,&b,&c);GetThreadTimes(GetCurrentThread(),&d,&e,&f,&g);
        return {u(b)+u(c),u(a),u(f)+u(g)};
    }
};
static U hash8(const B*p){
    U v=14695981039346656037ull;
    for(int i=0;i<bytes;i++)v=(v^p[i])*1099511628211ull;
    return v;
}
static void fill(B*p,unsigned seed){
    std::mt19937 r(seed);
    for(int i=0;i<bytes;i+=4){auto v=std::uint32_t(r());std::memcpy(p+i,&v,4);}
}
// Slow, independent B3/S23 definition for full-board tests.
static void oracle(const B* p,B*q){
    auto get=[&](int x,int y){return (p[512*(y&511)+((x&4095)>>3)]>>(x&7))&1;};
    memset(q,0,bytes);
    for(int y=0;y<512;y++)for(int x=0;x<4096;x++){
        int n=0;
        for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)if(i||j)n+=get(x+i,y+j);
        if(n==3||(n==2&&get(x,y)))q[512*y+x/8]|=B(1<<(x&7));
    }
}
extern "C" {
bool available();
B* ymm(B*,B*,int); B* ymm19(B*,B*,int); B* ymm27(B*,B*,int);
B* zmm(B*,B*,int); B* zmm19(B*,B*,int); B* zmm27(B*,B*,int);
}
using Fn=B*(*)(B*,B*,int);
Fn const funcs[][2]={{ymm,zmm},{ymm19,zmm19},{ymm27,zmm27},{ymm19,zmm27}};
void need(bool ok,const char *s){if(!ok){fprintf(stderr,"ERROR %s\n",s);exit(1);}}
struct Case {int mode,n;};
int main(int argc,char**argv){
    if(argc!=6){puts("duel CPU short|long|chain|control|check seed phase offset");return 1;}
    const int cpu=atoi(argv[1]),phase=atoi(argv[4]),off=atoi(argv[5]);
    unsigned seed=strtoul(argv[3],nullptr,10);
    const char* tag=argv[2];
    bool chain=!strcmp(tag,"chain");
    need(available(),"AVX512 required");
    need(cpu>=0 && cpu<64 && off>=0 && off<4096 && (phase==0||phase==1),"args");
    need(SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu)!=0,"affinity");
    LARGE_INTEGER hz;QueryPerformanceFrequency(&hz);
    B*p=(B*)VirtualAlloc(nullptr,(17<<20),MEM_COMMIT|MEM_RESERVE,PAGE_READWRITE);
    need(p,"allocation");
    B*q=p+(16<<20)+65536+off;
    std::vector<B> src(bytes),ref(bytes),tmp(bytes);
    fill(src.data(),seed);
    if(!strcmp(tag,"check")){
        oracle(src.data(),ref.data());
        for(int n=1;n<=4;n++){
            if(n>1){oracle(ref.data(),tmp.data());ref.swap(tmp);}
            for(auto &pair:funcs)for(auto f:pair){
                memcpy(p,src.data(),bytes);
                B*out=f(p,q,n);
                need(out==((n&1)?q:p)&&!memcmp(out,ref.data(),bytes),"oracle");
            }
        }
        puts("4 modes, full scalar check generations 1..4 OK");return 0;
    }
    std::vector<Case> plan;
    int rounds=1;
    if(chain){plan={{0,100000}};rounds=50;}
    else if(!strcmp(tag,"long"))plan={{0,1048576}};
    else if(!strcmp(tag,"short")){
        plan={{0,1},{0,8},{0,32},{0,63},{0,64},{0,257},{0,4096},{0,65536}};
        rounds=20;
    }
    else if(!strcmp(tag,"control")){
        for(int a:{1,2,3})for(int n:{32,64,4096,16384})plan.push_back({a,n});
        rounds=12;
    }else return 2;
    std::mt19937 rng(seed^0xabc131);
    for(int j=0;j<8;j++){
        memcpy(p,src.data(),bytes);funcs[0][j%2](p,q,2048);
    }
    puts("test,cpu,seed,offset,mode,n,block,pos,first,bits,ticks,hz,gcell_s,digest,busy_pct,thread_s");
    for(int round=0;round<rounds;round++){
        std::shuffle(plan.begin(),plan.end(),rng);
        for(auto c:plan){
            int n=c.n;
            if(n==65536 && round>=2)continue;
            int a=(round+phase)&1;
            if(!chain)fill(src.data(),seed+101*round);
            for(int i=0;i<4;i++){
                const int b=a^(i==1||i==2);
                auto f=funcs[c.mode][b];
                memcpy(p,src.data(),bytes);
                f(p,q,std::min(n,128));
                memcpy(p,src.data(),bytes);
                auto s0=Stamp::read();_mm_mfence();U t0=tick();
                B* out=f(p,q,n);
                _mm_mfence();U dt=tick()-t0;
                auto s1=Stamp::read();need(out==((n&1)?q:p)&&dt,"result");
                if(!(chain?i&1:i))memcpy(ref.data(),out,bytes);
                else need(!memcmp(out,ref.data(),bytes),"board mismatch");
                if(chain && (i&1))memcpy(src.data(),ref.data(),bytes);
                U h=hash8(out);
                if(chain && round==49 && i>=2 && seed==20261226)need(h==0x02a61f1b6a1c8b57ull,"10M mismatch");
                if(n==1048576&&seed==5162389)need(h==0xa632d04bc96e2e53ull,"1M mismatch");
                if(n==1048576&&seed==5162390)need(h==0x1e4ab8b4b354bb6bull,"1M mismatch");
                printf("%s,%d,%u,%d,%d,%d,%d,%d,%d,%d,%llu,%lld,%.9f,%016llx,%.3f,%.7f\n",tag,cpu,
                    seed,off,c.mode,n,round,i,256*(1+a),256*(1+b),(unsigned long long)dt,(long long)hz.QuadPart,
                    2097152.*n*hz.QuadPart/(1e9*dt),(unsigned long long)h,s1.total>s0.total?100.-100.*(s1.idle-s0.idle)/(s1.total-s0.total):-1.,(s1.t-s0.t)*1e-7);
                fflush(stdout);
            }
        }
    }
    VirtualFree(p,0,MEM_RELEASE);
}

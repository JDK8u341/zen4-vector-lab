// Four engines, full format restoration, balanced order, byte-for-byte check.
#define LIFE_ONLY_HELPERS
#include "bench.cpp"
#define ZEN4_LIFE_COMPARE_SIX
#include "zen4_life_max.hpp"
namespace mx=zen4_life_max;
__attribute__((noinline)) static B* plain(B* p,B* q,int n){return mx::direct<W>(p,q,n,H);}
__attribute__((noinline)) static B* tiles(B* p,B* q,int n){return mx::tiled(p,q,n);}
int main(int argc,char**argv) {
    if(argc!=6 || !mx::supports_tiles() || !zenlife::supported())return 1;
    int cpu=int(parse(argv[1],0,63)),rounds=int(parse(argv[2],4,10000)),g=int(parse(argv[3],1,10000000));
    unsigned seed=unsigned(parse(argv[4],1,2147483646));
    if(rounds%4 || !init(cpu))return 2;
    FILE* f=std::fopen(argv[5],"wbx");if(!f)return 3;
    std::fprintf(f,"cpu,seed,round,delta,generations,position,variant,ticks,hz,rate,digest\n");
    Pool pool;
    std::vector<B> src(bytes),expected(bytes);
    fill(src.data(),seed);
    Loop const fn[]={original,fast,plain,tiles};
    const char* const names[]={"old","v1","direct","tiled"};
    std::mt19937 rng(seed+cpu);
    B* p=pool.base;
    std::array<int,4> ds={0,64,512,2048},idx={0,1,2,3},seq={0,1,2,3};
    constexpr int order[4][4]={{0,1,3,2},{1,2,0,3},{2,3,1,0},{3,0,2,1}};
    std::memcpy(p,src.data(),bytes);
    for(int j=0;j<3;j++)for(auto run:fn)if(!run(p,p+spacing,64))return 4;
    for(int r=0;r<rounds;r++){
        if(r%4==0){std::shuffle(idx.begin(),idx.end(),rng);std::shuffle(seq.begin(),seq.end(),rng);}
        std::shuffle(ds.begin(),ds.end(),rng);
        for(int d:ds){
            B* q=p+spacing+d;
            U sig=0;
            for(int i=0;i<4;i++){
                int k=idx[order[seq[r%4]][i]];
                auto run=fn[k];
                std::memcpy(p,src.data(),bytes);
                if(!run(p,q,2))return 4;
                std::memcpy(p,src.data(),bytes);
                _mm_mfence();I t=clockq();
                B* out=run(p,q,g);
                _mm_mfence();I dt=clockq()-t;
                if(dt<=0 || out!=((g&1)?q:p))return 5;
                if(!i){std::memcpy(expected.data(),out,bytes);sig=digest(out);}
                else if(std::memcmp(expected.data(),out,bytes))return 6;
                std::fprintf(f,"%d,%u,%d,%d,%d,%d,%s,%lld,%lld,%.8f,%016llx\n",cpu,seed,r,d,g,i,names[k],
                    (long long)dt,(long long)freq,speed(dt,g),(unsigned long long)sig);
            }
        }
    }
    std::printf("OK CPU %d, %d generations, %d full boards\n",cpu,g,rounds*16);
    return std::fclose(f)!=0;
}

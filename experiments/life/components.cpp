// A separate experiment to check how much each change matters.
#define LIFE_ONLY_HELPERS
#include "bench.cpp"
#include "components_generated.hpp"
namespace az=ablation_life;
using Legacy=zenlife::Rule<zenlife::Zmm,true>;
template<int J>
static __attribute__((always_inline,target("avx2,avx512f,avx512bw,avx512vl,avx512vbmi2,avx512bitalg"))) inline void vert(
        const B* n,const B* m,const B* s,B* dst){
    auto l=Legacy::read(n,m,s,64*((J+7)%8));
    auto c=Legacy::read(n,m,s,64*J);
    auto r=Legacy::read(n,m,s,64*((J+1)%8));
    _mm512_storeu_si512(dst+64*J,Legacy::update(l,c,r));
}
__attribute__((noinline,aligned(64),target("avx2,avx512f,avx512bw,avx512vl,avx512vbmi2,avx512bitalg")))
static void specialized(const B* __restrict p,B* __restrict q,int h){
    for(int y=0;y<h;y++){
        const B* n=p+(y?y-1:h-1)*512;
        const B* m=p+y*512;
        const B* s=p+(y==h-1?0:y+1)*512;
        B* z=q+y*512;
        vert<0>(n,m,s,z);vert<1>(n,m,s,z);vert<2>(n,m,s,z);vert<3>(n,m,s,z);
        vert<4>(n,m,s,z);vert<5>(n,m,s,z);vert<6>(n,m,s,z);vert<7>(n,m,s,z);
    }
}
template<void (*F)(const B*,B*,int)> static B* call(B*p,B*q,int n){
    for(int j=0;j<n;j++){F(p,q,H);std::swap(p,q);}return p;
}
struct Variant{const char* title;Loop fn;};
constexpr int K=az::detail::lanes,U1=az::detail::unroll;
static Variant list[]={
    {"old",original},{"fixed",call<specialized>},
    {"roll4",call<az::detail::kernel<W,K,2,U1>>},
    {"parallel3",call<az::detail::kernel<W,K,3,U1>>},
    {"release",fast},
    {"wide",call<az::detail::kernel<W,8,az::detail::rule,1>>}
};
int main(int argc,char**argv){
    if(argc!=4||!zl::supported()||!zenlife::supported())return 1;
    int cpu=int(parse(argv[1],0,63));unsigned seed=unsigned(parse(argv[2],1,2147483646));
    if(!init(cpu))return 2;
    FILE*f=std::fopen(argv[3],"wbx");if(!f)return 3;
    std::fprintf(f,"cpu,seed,round,delta,position,name,ticks,hz,rate,digest\n");
    Pool pool;B* p=pool.base;
    std::vector<B> in(bytes),want(bytes);fill(in.data(),seed);
    std::memcpy(p,in.data(),bytes);
    B* ref=original(p,p+spacing,32);
    std::memcpy(want.data(),ref,bytes);
    auto sig=digest(want.data());std::mt19937 rng(seed+cpu);
    std::array<int,4> ds={0,64,512,2048};
    std::array<int,6> seq={0,1,2,3,4,5};
    for(int r=0;r<24;r++){
        if(r%6==0)std::shuffle(seq.begin(),seq.end(),rng);
        std::shuffle(ds.begin(),ds.end(),rng);
        for(int d:ds)for(int j=0;j<6;j++){
            auto v=list[seq[(r+j)%6]];
            B* q=p+spacing+d;
            std::memcpy(p,in.data(),bytes);v.fn(p,q,2);
            std::memcpy(p,in.data(),bytes);_mm_mfence();auto t=clockq();
            B* a=v.fn(p,q,32);_mm_mfence();auto dt=clockq()-t;
            if(a!=p||std::memcmp(p,want.data(),bytes)!=0)return 4;
            std::fprintf(f,"%d,%u,%d,%d,%d,%s,%lld,%lld,%.8f,%016llx\n",cpu,seed,r,d,j,v.title,(long long)dt,(long long)freq,speed(dt,32),(unsigned long long)sig);
        }
    }
    std::printf("Verified 576 full boards, CPU %d.\n",cpu);
    return std::fclose(f)!=0;
}

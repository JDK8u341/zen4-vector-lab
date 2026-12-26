#include "zen4_bytes.hpp"
#include <array>
using Job=zen4::mode;
static volatile unsigned long long checksum=0;
// Separate consumer. Reduce byte counts just written to memory, reading them all.
__attribute__((target("avx2"),noinline)) static unsigned long long sum_all(const B* p,size_t n){
    __m256i sum=_mm256_setzero_si256();
    for(size_t i=0;i<n;i+=32){
        auto x=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+i));
        sum=_mm256_add_epi64(sum,_mm256_sad_epu8(x,_mm256_setzero_si256()));
    }
    alignas(32) unsigned long long lanes[4];
    _mm256_store_si256((__m256i*)lanes,sum);
    return lanes[0]+lanes[1]+lanes[2]+lanes[3];
}
#define APP(name,variant,consume) \
extern "C" __attribute__((noinline,aligned(64))) \
void name(const B* p,B* q,size_t n,size_t passes){ \
    while(passes--){ \
        zen4::count_bytes(p,q,n,Job::variant); \
        __asm__ volatile("" ::: "memory"); \
        if constexpr(consume)checksum=sum_all(q,n); \
    } \
}
APP(app_y,ymm,false)
APP(app_z,zmm,false)
APP(app_mix,split_load,false)
APP(app_rev,reverse_zmm,false)
APP(app_nt,stream,false)
APP(sum_y,ymm,true)
APP(sum_z,zmm,true)
APP(sum_mix,split_load,true)
APP(sum_rev,reverse_zmm,true)
APP(sum_nt,stream,true)
APP(app_dirz,directional_zmm,false)
APP(app_diry,directional_ymm,false)
#undef APP
static void test_api(){
    if(!zen4::available())std::abort();
    std::mt19937 rng(2145);
    alignas(64) std::array<B,4608> input,ref,output;
    for(auto&v:input)v=B(rng());
    auto scalar=[](B v){B z=0;for(int b=0;b<8;b++)z+=(v>>b)&1;return z;};
    int cases=0;
    for(int idx=0;idx<=1152;idx++){
        const size_t n=idx<=1024?idx:idx-1025+4032;
        for(size_t mis=0;mis<64;mis+=3){
            size_t a=64+mis,b=64+(mis*7+idx)%64;
            ref.fill(0x5a);
            for(size_t j=0;j<n;j++)ref[b+j]=scalar(input[a+j]);
            for(auto m:{Job::ymm,Job::zmm,Job::split_load,Job::reverse_zmm,Job::stream,Job::directional_zmm,Job::directional_ymm}){
                output.fill(0x5a);
                zen4::count_bytes(input.data()+a,output.data()+b,n,m);
                if(ref!=output){std::fprintf(stderr,"Mismatch length %zu\n",n);std::abort();}
                cases++;
            }
            if(mis==0 || mis==33){
                ref=input;
                for(size_t j=0;j<n;j++)ref[a+j]=scalar(input[a+j]);
                for(auto m:{Job::ymm,Job::zmm,Job::split_load,Job::reverse_zmm,Job::stream,Job::directional_zmm,Job::directional_ymm}){
                    output=input;
                    zen4::count_bytes(output.data()+a,output.data()+a,n,m);
                    if(ref!=output)std::abort();
                    cases++;
                }
            }
        }
    }
    for(auto f:{sum_y,sum_z,sum_mix,sum_rev,sum_nt}){
        f(input.data(),output.data(),4096,3);
        unsigned long long expected=0;for(int i=0;i<4096;i++)expected+=scalar(input[i]);
        if(checksum!=expected)std::abort();
    }
    std::printf("API verified for %d cases, including in-place, unaligned and short tails\n",cases);
}

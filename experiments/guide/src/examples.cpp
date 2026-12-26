// g++ -O3 -std=c++17 examples.cpp -o examples.exe
// clang++ -O3 -std=c++17 examples.cpp -o examples.exe
#include "zen4_kernels.hpp"
#include <algorithm>
#include <vector>
#include <random>
#include <cmath>
#include <cstdio>
#include <cstdlib>
using namespace z4guide;
static void check(bool ok,const char* name,size_t n,int offset){
    if(!ok){std::fprintf(stderr,"Incorrect %s, n=%llu, offset=%d\n",name,(unsigned long long)n,offset);std::exit(1);}
}
int main(){
    double v[]={3.,4.};
    U u[]={15,16};
    std::printf("Zen 4 sample ISA supported: %s\n",supported()?"yes":"no, using scalar code");
    std::printf("sum of squares = %.1f, set bits = %llu\n",sum_squares(v,2),(unsigned long long)count_bits(u,2));
    std::mt19937_64 rng(1234);
    std::vector<U> words(9216);
    std::vector<B> image(words.size());
    std::vector<double> data(words.size()),fractional(words.size());
    for(size_t i=0;i<words.size();i++){
        words[i]=rng();
        image[i]=B(rng());
        data[i]=int(rng()%129)-64;
        fractional[i]=(int(rng()%125829)-62914)/123.456;
    }
    size_t checks=0;
    for(size_t n=0;n<=8192;n++){
        if(n>1600 && n%61!=0 && (n&511)>5 && (n&511)<506)continue;
        for(int off=0;off<8;off++){
            const auto* a=data.data()+off;
            const auto* b=words.data()+off;
            const auto* c=image.data()+((off*13+n)%64);
            const auto* d=fractional.data()+off;
            U bit=0,sad=0,byte_sum=0;double sq=0;long double hi=0;
            for(size_t i=0;i<n;i++){
                sq+=a[i]*a[i];
                hi+=static_cast<long double>(d[i])*d[i];
                byte_sum+=c[i];
                bit+=__builtin_popcountll(b[i]);
                if(i>=512)sad+=unsigned(std::abs(int(c[i])-int(c[i-512])));
            }
            check(count_bits(b,n)==bit,"population count",n,off);checks++;
            for(auto w:{width::ymm,width::zmm}){
                check(sum_bytes(c,n,w)==byte_sum,"unsigned byte sum",n,off);checks++;
                check(sum_squares(a,n,w)==sq,"integer-valued squares",n,off);checks++;
                check(std::abs(sum_squares(d,n,w)-hi)<=1e-12L*std::max(hi,1.0L),"general squares",n,off);checks++;
            }
            for(bool reuse:{false,true}){
                check(sad512(c,n,reuse)==sad,"SAD",n,off);checks++;
            }
        }
    }
    std::printf("%llu checks passed, including odd lengths and offsets.\n",(unsigned long long)checks);
}

// Lightweight cross-platform executable for a standalone copy of zen4_sum_sample.hpp.
#include "zen4_sum_sample.hpp"
#include <vector>
#include <cassert>
#include <cstdio>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
int main(){
    using namespace zen4_stream;
    unsigned state=491947;
    std::vector<std::uint8_t> mem(2*1024*1024+64);
    for(auto &x:mem){state^=state<<13;state^=state>>17;state^=state<<5;x=state;}
    size_t tests=0;
    auto compare=[&](const std::uint8_t* p,size_t length){
       std::uint64_t s0=0,s1=0;
       for(size_t i=512;i<length;i++){
            s0+=p[i-512];
            if(i%64==0)s1+=p[i];
       }
       for(auto fn : {scalar,direct,shifted,fused256,fused512}){
           const auto r=fn(p,length);
           if(r.dense!=s0||r.sparse!=s1){
               std::fprintf(stderr,"mismatch %zu %zu\n",length,tests);std::exit(2);
           }
       }
       tests++;
    };
    compare(nullptr,0);
    for(size_t i=0;i<64;i++){
        for(size_t n=0;n<2420;n++) compare(mem.data()+i,n);
        for(size_t n=4096;n<=mem.size()-64;n*=2)compare(mem.data()+i,n-i);
    }
    std::printf("AVX2=%d AVX512=%d checks=%zu all outputs match\n",supported_ymm(),supported(),tests);
}

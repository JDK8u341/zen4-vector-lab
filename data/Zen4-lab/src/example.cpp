#include "zen4_bytes.hpp"
#include "life_step.hpp"
#include <array>
#include <algorithm>
#include <vector>
#include <cstdio>
int main(){
    std::vector<zen4::byte> src(8917,0x3e),dst(src.size());
    zen4::count_bytes(src.data(),dst.data(),src.size(),zen4::mode::directional_zmm);
    if(!std::all_of(dst.begin(),dst.end(),[](auto x){return x==5;}))return 1;
    std::puts("Byte counts correct");
    if(zenlife::supported()){
        constexpr int width=1024, height=64;
        std::vector<zen4::byte> in(width/8*height),out(in.size());
        // A three-cell oscillator crosses the end of a row.
        in[width/8-1]=128;in[0]=3;
        zenlife::Rule<zenlife::Zmm,true>::step(in.data(),out.data(),width,height);
        if(out[0]!=1 || out[width/8]!=1 || out[(height-1)*width/8]!=1)return 2;
        std::puts("Toroidal step correct");
    }
}

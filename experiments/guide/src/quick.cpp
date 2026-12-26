// GCC or Clang C++17 on x86-64. Use the default target, without global AVX options.
// g++ -std=c++17 -O3 src/quick.cpp -o quick.exe
#include "zen4_kernels.hpp"
#include "zen4_bytes.hpp"
#include "life_step.hpp"
#include <array>
#include <cstdio>
#include <cstdint>
#include <cstddef>
#include <algorithm>
#include <cstdlib>
static void require(bool ok){if(!ok){std::fputs("Check failed\n",stderr);std::exit(1);}}
int main(){
    std::array<std::uint8_t,4099> p{},output{};
    std::array<std::uint64_t,257> u{};
    std::array<double,259> x{};
    for(std::size_t i=0;i<p.size();++i)p[i]=(29*i+i/17)&255;
    u.fill(0x00FF00FF00FF00FFULL);
    x.fill(3.0);
    using z4guide::width;
    const auto sum=z4guide::sum_bytes(p.data(),p.size());
    const auto bits=z4guide::count_bits(u.data(),u.size());
    const double sy=z4guide::sum_squares(x.data(),x.size(),width::ymm);
    const double sz=z4guide::sum_squares(x.data(),x.size(),width::zmm);
    const auto sad=z4guide::sad512(p.data(),p.size(),true);
    std::uint64_t ref=0,ref_sad=0;
    for(std::size_t i=0;i<p.size();++i){
        ref+=p[i];
        if(i>=512)ref_sad+=std::abs(int(p[i])-int(p[i-512]));
    }
    require(ref==sum && bits==u.size()*32 && sy==sz && sy==x.size()*9 && sad==ref_sad);
    std::printf("sum %llu, total bits %llu, squares %.0f, SAD %llu\n",
        (unsigned long long)sum,(unsigned long long)bits,sy,(unsigned long long)sad);
    for(auto mode:{zen4::mode::ymm,zen4::mode::directional_zmm,zen4::mode::stream}){
        zen4::count_bytes(p.data(),output.data(),p.size(),mode);
        for(std::size_t i=0;i<p.size();++i)require(output[i]==__builtin_popcount(p[i]));
    }
    if(zenlife::supported()){
        constexpr std::size_t wCells=1024,hCells=5,stride=wCells/8;
        std::array<zenlife::B,stride*hCells> a{},b{},expect{};
        // A horizontal blinker crossing the left/right seam becomes vertical.
        a[stride*2+stride-1]=128;
        a[stride*2]=3;
        expect[stride]=expect[2*stride]=expect[3*stride]=1;
        zenlife::Rule<zenlife::Zmm,true>::step(a.data(),b.data(),wCells,hCells);
        require(b==expect);
        zenlife::Rule<zenlife::Ymm,true>::step(b.data(),expect.data(),wCells,hCells);
        require(a==expect);
        std::puts("Two toroidal Life steps agree.");
    }
    std::puts("All applicable examples passed.");
}

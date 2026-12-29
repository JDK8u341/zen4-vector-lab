#include "zen4_life_max.hpp"
using namespace zen4_life_max;
extern "C" bool available(){return supports_tiles();}
extern "C" byte* zmm(byte*p,byte*q,int n){return evolve<4096>(p,q,n,512);}
template<int K,int U> static byte* forced(byte*p,byte*q,int n){
    detail::convert<false>(p,q);
    for(int i=0;i<n;i++){detail::tile_step<K,U>(q,p);std::swap(p,q);}
    detail::convert<true>(q,p);
    return p;
}
extern "C" byte* zmm19(byte*p,byte*q,int n){return forced<1,9>(p,q,n);}
extern "C" byte* zmm27(byte*p,byte*q,int n){return forced<2,7>(p,q,n);}

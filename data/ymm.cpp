#include "zen4_life256.hpp"
using namespace life256;
extern "C" B* ymm(B*p,B*q,int n){return evolve(p,q,n);}
extern "C" B* ymm27(B*p,B*q,int n){return run<detail::sweep<2,7,0>>(p,q,n);}
extern "C" B* ymm19(B*p,B*q,int n){return run<detail::sweep<1,9,0>>(p,q,n);}

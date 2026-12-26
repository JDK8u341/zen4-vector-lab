// Compiled at the normal target. sum256 itself only requires AVX2.
#include "zen4_kernels.hpp"
using namespace z4guide;
#define JOIN1(a,b) a##b
#define JOIN(a,b) JOIN1(a,b)
#define WRAP(a,b) extern "C" __attribute__((noinline,aligned(64))) U JOIN(ID,a)(const B* x,const B*,size_t n,size_t){return sum_bytes(x,n,width::b);}
WRAP(_sumy,ymm)
WRAP(_sumz,zmm)

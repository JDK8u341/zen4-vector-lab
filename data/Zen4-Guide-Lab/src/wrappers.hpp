// Adapters for benchmarking the same C++ header shipped with the guide.
#include "zen4_before.hpp"
#define DEF_WRAP(name,call) extern "C" __attribute__((noinline,aligned(64))) U name(const B* p,const B*,size_t n,size_t){return U(call);}
DEF_WRAP(api_bits,z4guide::count_bits(reinterpret_cast<const U*>(p),n/8))
DEF_WRAP(api_sqy,z4guide::sum_squares(reinterpret_cast<const double*>(p),n/8,z4guide::width::ymm))
DEF_WRAP(api_sqz,z4guide::sum_squares(reinterpret_cast<const double*>(p),n/8,z4guide::width::zmm))
DEF_WRAP(api_carry_reuse,z4guide::sad512(p,n+512,true))
DEF_WRAP(api_carry_plain,z4guide::sad512(p,n+512,false))
#if defined(AFTER_API)
#define z4guide z4after
#include "zen4_kernels.hpp"
#undef z4guide
DEF_WRAP(api_after_sqz,z4after::sum_squares(reinterpret_cast<const double*>(p),n/8,z4after::width::zmm))
#endif
#undef DEF_WRAP

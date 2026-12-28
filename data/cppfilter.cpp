// SPDX-License-Identifier: Apache-2.0
#include "zen4_filter.hpp"
using namespace zen4_filter;
using B=unsigned char;
#define WRAP(sym,mode) \
extern "C" __attribute__((noinline,ms_abi)) uint64_t sym(const B* a,const B* ob,size_t n,size_t bound){ \
    return less_than<method::mode>(reinterpret_cast<const uint32_t*>(a),n/4,uint32_t(bound), \
           reinterpret_cast<uint32_t*>(const_cast<B*>(ob))); }
WRAP(cfzdm,direct)
WRAP(cfzde,pext)
WRAP(cfzdz,bzhi)
WRAP(cfzdt,blocks)
extern "C" __attribute__((noinline,ms_abi)) uint64_t orig20(const B* a,const B*,size_t n,size_t){
    __m512i x=_mm512_setzero_si512();
    for(size_t i=0;i<n;i+=64)x=_mm512_xor_si512(x,_mm512_loadu_si512(a+i));
    return _mm_cvtsi128_si64(_mm512_castsi512_si128(x));
}

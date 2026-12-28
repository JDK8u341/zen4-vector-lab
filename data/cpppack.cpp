// SPDX-License-Identifier: Apache-2.0
#include "zen4_fields.hpp"
using namespace zen4_fields;
using B=unsigned char;
#define WRAP(sym,feat,mode) \
extern "C" __attribute__((noinline,ms_abi)) uint64_t sym(const B* a,const B* ob,size_t n,size_t pos){ \
    B* out=const_cast<B*>(ob); \
    pack<feature::feat,count::mode>(reinterpret_cast<const uint32_t*>(a), \
                         reinterpret_cast<uint32_t*>(out),n/256,uint32_t(pos)); \
    uint64_t last=0;__builtin_memcpy(&last,out+n/4-8,8);return last; }
WRAP(cpzpr,popcount,shared)
WRAP(cpzpv,popcount,broadcast)
WRAP(cpzpi,popcount,fixed_1_7_13_19)
WRAP(cpztr,top6,shared)
WRAP(cpztv,top6,broadcast)
WRAP(cpzti,top6,fixed_1_7_13_19)
extern "C" __attribute__((noinline,ms_abi)) uint64_t orig20(const B* a,const B*,size_t n,size_t){
    __m512i x=_mm512_setzero_si512();
    for(size_t i=0;i<n;i+=64)x=_mm512_xor_si512(x,_mm512_loadu_si512(a+i));
    return _mm_cvtsi128_si64(_mm512_castsi512_si128(x));
}

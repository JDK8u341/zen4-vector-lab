// SPDX-License-Identifier: Apache-2.0
#include <stdint.h>
#include <stddef.h>
#include <immintrin.h>
using U=uint32_t;
using Y=__m256i;
using B=unsigned char;
#define WRAP(name) extern "C" __attribute__((noinline,ms_abi)) uint64_t name(const B* a,const B* ob,size_t len,size_t cutoff)
#define PTR const U* x=(const U*)a;U* dst=(U*)ob;const size_t n=len/4;const U lim=(U)cutoff
#ifdef LEGACY
// Compiled without AVX-512. Compare the same unsigned words and preserve the suffix.
struct table {
    alignas(32) int index[256][8]={};
    alignas(32) int prefix[9][8]={};
    constexpr table() {
        for(unsigned bits=0;bits<256;bits++) {
            int k=0;
            for(int lane=0;lane<8;lane++)if((bits>>lane)&1)index[bits][k++]=lane;
        }
        for(int c=0;c<=8;c++)for(int lane=0;lane<c;lane++)prefix[c][lane]=-1;
    }
};
static constexpr table lut{};
WRAP(selif){
    PTR;size_t k=0;
    for(size_t i=0;i<n;i++)if(x[i]<lim)dst[k++]=x[i];
    return k;
}
WRAP(selav){
    PTR;
    const Y sign=_mm256_set1_epi32(int(0x80000000u));
    const Y limit=_mm256_xor_si256(_mm256_set1_epi32(int(lim)),sign);
    size_t used=0,i=0;
    for(;n-i>=8;i+=8) {
        const Y v=_mm256_loadu_si256((const Y*)(x+i));
        const Y keep=_mm256_cmpgt_epi32(limit,_mm256_xor_si256(v,sign));
        const unsigned mask=_mm256_movemask_ps(_mm256_castsi256_ps(keep));
        const unsigned c=_mm_popcnt_u32(mask);
        const Y idx=_mm256_load_si256((const Y*)lut.index[mask]);
        const Y packed=_mm256_permutevar8x32_epi32(v,idx);
        const Y active=_mm256_load_si256((const Y*)lut.prefix[c]);
        _mm256_maskstore_epi32((int*)(dst+used),active,packed);
        used+=c;
    }
    for(;i<n;i++)if(x[i]<lim)dst[used++]=x[i];
    return used;
}
#else
#include "zen4_select.hpp"
#include "zen4_filter.hpp"
WRAP(selhw){PTR;return zen4_filter::less_than<zen4_filter::method::direct>(x,n,lim,dst);}
WRAP(selop){PTR;return zen4_select::less_than(x,n,lim,dst);}
WRAP(selbr){PTR;return zen4_filter::less_than<zen4_filter::method::blocks>(x,n,lim,dst);}
WRAP(orig20){
    (void)cutoff;(void)ob;
    __m512i x=_mm512_setzero_si512();
    for(size_t i=0;i<len;i+=64)x=_mm512_xor_si512(x,_mm512_loadu_si512(a+i));
    return _mm_cvtsi128_si64(_mm512_castsi512_si128(x));
}
#endif

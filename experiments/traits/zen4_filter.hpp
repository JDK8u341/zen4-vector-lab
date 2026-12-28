// SPDX-License-Identifier: Apache-2.0
#pragma once
#include <immintrin.h>
#include <stdint.h>
#include <stddef.h>

namespace zen4_filter {
// Stable filter on unsigned 32-bit integers, keeping x < bound.
// Requires AVX-512F, BMI2 and POPCNT. Use -mavx512f -mbmi2 -mpopcnt.
// Provide storage for n elements. Buffers can be disjoint or exactly in-place.
// Output after the returned prefix is unchanged. No padding is required.
enum class method { direct, pext, bzhi, blocks, merge, merge_bzhi };

template<method M = method::pext>
inline size_t less_than(const uint32_t* in,size_t n,uint32_t bound,uint32_t* out) {
    const __m512i lim=_mm512_set1_epi32(static_cast<int>(bound));
    size_t i=0,used=0;
    for(;n-i>=16;i+=16) {
        const __m512i x=_mm512_loadu_si512(in+i);
        const __mmask16 k=_mm512_cmplt_epu32_mask(x,lim);
        if constexpr(M==method::blocks) {
            if(!k)continue;
            if(k==0xffff) {
                _mm512_storeu_si512(out+used,x);
                used+=16;
                continue;
            }
        }
        const unsigned count=_mm_popcnt_u32(k);
        if constexpr(M==method::direct) {
            _mm512_mask_compressstoreu_epi32(out+used,k,x);
        }else{
            // Extracting k's own set bits produces count consecutive low 1s.
            const __mmask16 prefix=(M==method::bzhi || M==method::merge_bzhi)
                ? _bzhi_u32(~0u,count) : _pext_u32(k,k);
            // The high lanes never reach memory. Merging from x can make the
            // source register a natural destination for the compiler.
            const __m512i packed=(M==method::merge || M==method::merge_bzhi)
                ? _mm512_mask_compress_epi32(x,k,x) : _mm512_maskz_compress_epi32(k,x);
            _mm512_mask_storeu_epi32(out+used,prefix,packed);
        }
        used+=count;
    }
    for(;i<n;++i) {
        const uint32_t x=in[i];
        if(x<bound)out[used++]=x;
    }
    return used;
}
}

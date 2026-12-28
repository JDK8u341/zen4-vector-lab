// SPDX-License-Identifier: Apache-2.0
#pragma once
#include <immintrin.h>
#include <stdint.h>
#include <stddef.h>

// Input is tiles of 4 columns x 16 unsigned words, in column-major order.
// Output has 16 words per tile. For every lane, OR the four shifted features.
// The caller provides disjoint buffers and a CPU supporting AVX-512F and,
// for bit counts, AVX-512VPOPCNTDQ. Unaligned pointers are fine.
// Positions are packed into an unsigned word (one byte per column, low first).
// Positions >=32 drop that column. Use 0..26 and disjoint fields for lossless packing.
namespace zen4_fields {
enum class feature { popcount, top6 };
enum class count { shared, broadcast, fixed_1_7_13_19 };

template<feature F> static inline __m512i get(__m512i x) {
    if constexpr (F==feature::popcount) return _mm512_popcnt_epi32(x);
    return _mm512_srli_epi32(x,26);
}
template<count C,int Col> static inline __m512i place(__m512i x, uint32_t positions) {
    unsigned s=(positions>>(8*Col))&255;
    if constexpr (C==count::shared) return _mm512_sll_epi32(x,_mm_cvtsi32_si128(int(s)));
    if constexpr (C==count::broadcast) return _mm512_sllv_epi32(x,_mm512_set1_epi32(int(s)));
    return _mm512_slli_epi32(x,1+6*Col);
}
template<feature F,count C> static inline void pack(const uint32_t* __restrict in,
                 uint32_t* __restrict out, size_t tiles, uint32_t positions) {
    for(size_t i=0;i<tiles;++i) {
        const uint32_t* p=in+64*i;
        const __m512i a=place<C,0>(get<F>(_mm512_loadu_si512(p)),positions);
        const __m512i b=place<C,1>(get<F>(_mm512_loadu_si512(p+16)),positions);
        const __m512i c=place<C,2>(get<F>(_mm512_loadu_si512(p+32)),positions);
        const __m512i d=place<C,3>(get<F>(_mm512_loadu_si512(p+48)),positions);
        const __m512i abc=_mm512_ternarylogic_epi32(a,b,c,0xfe);
        _mm512_storeu_si512(out+16*i,_mm512_or_si512(abc,d));
    }
}
}

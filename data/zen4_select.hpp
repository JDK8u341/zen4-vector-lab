// SPDX-License-Identifier: Apache-2.0
#pragma once
#include <immintrin.h>
#include <stdint.h>
#include <stddef.h>

// Stable, exact-prefix compaction. Compile this translation unit with
// -mavx512f -mavx512bw -mavx512vbmi2 -mbmi2 -mpopcnt -std=c++17.
// The caller checks support before dispatch. Byte and word forms require VBMI2.
// For arbitrary predicates use append<T> with bit i selecting lane i.
// Storage must fit every result. Unused elements are never written.
namespace zen4_select {
template<class T> static inline unsigned append(T* dst,__m512i values,uint64_t mask) {
    static_assert(sizeof(T)==1||sizeof(T)==2||sizeof(T)==4||sizeof(T)==8);
    constexpr unsigned lanes=64/sizeof(T);
    if constexpr(lanes<64)mask&=(uint64_t(1)<<lanes)-1;
    // Merge from values. Lanes beyond the compacted prefix do not reach memory.
    if constexpr(sizeof(T)==1) {
        const auto packed=_mm512_mask_compress_epi8(values,__mmask64(mask),values);
        _mm512_mask_storeu_epi8(dst,__mmask64(_pext_u64(mask,mask)),packed);
    }else if constexpr(sizeof(T)==2) {
        const __mmask32 k=__mmask32(mask);
        const auto packed=_mm512_mask_compress_epi16(values,k,values);
        _mm512_mask_storeu_epi16(dst,_pext_u32(k,k),packed);
    }else if constexpr(sizeof(T)==4) {
        const __mmask16 k=__mmask16(mask);
        const auto packed=_mm512_mask_compress_epi32(values,k,values);
        _mm512_mask_storeu_epi32(dst,__mmask16(_pext_u32(k,k)),packed);
    }else {
        const __mmask8 k=__mmask8(mask);
        const auto packed=_mm512_mask_compress_epi64(values,k,values);
        _mm512_mask_storeu_epi64(dst,__mmask8(_pext_u32(k,k)),packed);
    }
    return unsigned(_mm_popcnt_u64(mask));
}

// T is uint8_t, uint16_t, uint32_t or uint64_t. Give out room for n items.
// in and out may be the same pointer, otherwise keep them disjoint.
// The scalar tail handles arbitrary n without reading past the last element.
template<class T> inline size_t less_than(const T* in,size_t n,T bound,T* out) {
    static_assert(T(-1)>T(0) && T(1)/T(2)==T(0),"unsigned integers only");
    static_assert(sizeof(T)==1||sizeof(T)==2||sizeof(T)==4||sizeof(T)==8);
    constexpr unsigned lanes=64/sizeof(T);
    __m512i limit;
    if constexpr(sizeof(T)==1)limit=_mm512_set1_epi8(static_cast<char>(bound));
    if constexpr(sizeof(T)==2)limit=_mm512_set1_epi16(static_cast<short>(bound));
    if constexpr(sizeof(T)==4)limit=_mm512_set1_epi32(static_cast<int>(bound));
    if constexpr(sizeof(T)==8)limit=_mm512_set1_epi64(static_cast<long long>(bound));
    size_t read=0,used=0;
    for(;n-read>=lanes;read+=lanes){
        const auto x=_mm512_loadu_si512(in+read);
        uint64_t mask;
        if constexpr(sizeof(T)==1)mask=_mm512_cmplt_epu8_mask(x,limit);
        if constexpr(sizeof(T)==2)mask=_mm512_cmplt_epu16_mask(x,limit);
        if constexpr(sizeof(T)==4)mask=_mm512_cmplt_epu32_mask(x,limit);
        if constexpr(sizeof(T)==8)mask=_mm512_cmplt_epu64_mask(x,limit);
        used+=append(out+used,x,mask);
    }
    for(;read<n;read++){
        T x=in[read];
        if(x<bound)out[used++]=x;
    }
    return used;
}
}

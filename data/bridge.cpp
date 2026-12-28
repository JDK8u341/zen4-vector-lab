// SPDX-License-Identifier: Apache-2.0
#include "fair.cpp"
#ifndef LEGACY
#include "zen4_avx2.hpp"
// Same AVX2 shuffle table and high-bit predicate. Only the end of the algorithm
// changes from a vector sign mask to a low-bit k mask for the final store.
WRAP(selnk){
    PTR;
    const Y sign=_mm256_set1_epi32(int(0x80000000u));
    const Y limit=_mm256_xor_si256(_mm256_set1_epi32(int(lim)),sign);
    size_t used=0,i=0;
    for(;n-i>=8;i+=8){
        const Y v=_mm256_loadu_si256((const Y*)(x+i));
        const Y keep=_mm256_cmpgt_epi32(limit,_mm256_xor_si256(v,sign));
        const unsigned mask=_mm256_movemask_ps(_mm256_castsi256_ps(keep));
        const unsigned c=_mm_popcnt_u32(mask);
        const Y idx=_mm256_load_si256((const Y*)zen4_avx2::lut.index[mask]);
        const Y packed=_mm256_permutevar8x32_epi32(v,idx);
        _mm256_mask_storeu_epi32(dst+used,__mmask8(_bzhi_u32(255u,c)),packed);
        used+=c;
    }
    for(;i<n;i++)if(x[i]<lim)dst[used++]=x[i];
    return used;
}
#endif

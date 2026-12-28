#include "real.cpp"
#ifdef LEGACY
#include "zen4_avx2.hpp"
WRAP(selto){PTR;return zen4_avx2::less_than<zen4_avx2::policy::allow_overwrite>(x,n,lim,dst);}
WRAP(selts){PTR;return zen4_avx2::less_than<zen4_avx2::policy::count_first>(x,n,lim,dst);}
WRAP(selbu){PTR;return zen4_avx2::less_than(x,n,lim,dst);}
WRAP(selso){
    PTR;size_t k=0;
    for(size_t i=0;i<n;i++){const U v=x[i];dst[k]=v;k+=v<lim;}
    return k;
}
#else
WRAP(selvl){
    PTR;size_t k=0,i=0;
    const Y limit=_mm256_set1_epi32(int(lim));
    for(;n-i>=8;i+=8){
        const Y v=_mm256_loadu_si256((const Y*)(x+i));
        const __mmask8 mask=_mm256_cmplt_epu32_mask(v,limit);
        const Y packed=_mm256_mask_compress_epi32(v,mask,v);
        _mm256_mask_storeu_epi32(dst+k,__mmask8(_pext_u32(mask,mask)),packed);
        k+=_mm_popcnt_u32(mask);
    }
    for(;i<n;i++){const auto v=x[i];if(v<lim)dst[k++]=v;}
    return k;
}
#endif

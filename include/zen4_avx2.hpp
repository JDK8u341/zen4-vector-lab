// SPDX-License-Identifier: Apache-2.0
#pragma once
#include <stdint.h>
#include <stddef.h>
#include <immintrin.h>

namespace zen4_avx2 {
// C++17. Requires AVX2 + POPCNT. Table controls stable compaction of eight lanes.
struct table {
    alignas(32) int index[256][8]={};
    alignas(32) int prefix[9][8]={};
    constexpr table(){
        for(unsigned bits=0;bits<256;bits++){
            int k=0;
            for(int i=0;i<8;i++)if((bits>>i)&1)index[bits][k++]=i;
        }
        for(int c=0;c<=8;c++)for(int i=0;i<c;i++)prefix[c][i]=-1;
    }
};
inline constexpr table lut{};
enum class policy { suffix, count_first, allow_overwrite };
static inline unsigned selected(__m256i v,__m256i bound){
    const __m256i high=_mm256_set1_epi32(int(0x80000000u));
    return _mm256_movemask_ps(_mm256_castsi256_ps(_mm256_cmpgt_epi32(bound,_mm256_xor_si256(v,high))));
}
// Disjoint or in-place. Give out room for n uint32_t. The default preserves
// everything after the returned prefix. Only allow_overwrite may change it.
template<policy P=policy::suffix>
inline size_t less_than(const uint32_t* x,size_t n,uint32_t cutoff,uint32_t* dst){
    using Y=__m256i;
    const Y bound=_mm256_set1_epi32(int(cutoff^0x80000000u));
    const size_t end=n&~size_t(7);
    size_t split=end;
    size_t left=0;
    if constexpr(P==policy::suffix){
        // Cover at least eight future results before allowing full stores.
        while(split && left<8){
            split-=8;
            left+=_mm_popcnt_u32(selected(_mm256_loadu_si256((const Y*)(x+split)),bound));
        }
    }
    if constexpr(P==policy::count_first){
        for(size_t i=0;i<end;i+=8)
            left+=_mm_popcnt_u32(selected(_mm256_loadu_si256((const Y*)(x+i)),bound));
    }
    size_t used=0,i=0;
    for(;i<split;i+=8){
        const Y x8=_mm256_loadu_si256((const Y*)(x+i));
        const unsigned k=selected(x8,bound);
        const unsigned count=_mm_popcnt_u32(k);
        const Y index=_mm256_load_si256((const Y*)lut.index[k]);
        const Y packed=_mm256_permutevar8x32_epi32(x8,index);
        if constexpr(P==policy::count_first){
            if(used+8<=left)_mm256_storeu_si256((Y*)(dst+used),packed);
            else if(count)_mm256_maskstore_epi32((int*)(dst+used),_mm256_load_si256((const Y*)lut.prefix[count]),packed);
        }else _mm256_storeu_si256((Y*)(dst+used),packed);
        used+=count;
    }
    // The remaining full vectors contribute at most fifteen results in suffix mode.
    for(;i<end;i+=8){
        const Y x8=_mm256_loadu_si256((const Y*)(x+i));
        const unsigned k=selected(x8,bound);
        if(!k)continue;
        const unsigned count=_mm_popcnt_u32(k);
        const Y packed=_mm256_permutevar8x32_epi32(x8,_mm256_load_si256((const Y*)lut.index[k]));
        _mm256_maskstore_epi32((int*)(dst+used),_mm256_load_si256((const Y*)lut.prefix[count]),packed);
        used+=count;
    }
    for(;i<n;i++){const auto a=x[i];if(a<cutoff)dst[used++]=a;}
    return used;
}
}

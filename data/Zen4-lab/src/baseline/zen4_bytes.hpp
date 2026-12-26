// C++17, x86-64, GCC or Clang (GNU inline asm). No global AVX flags required.
//   zen4::count_bytes(src, dst, n);
//   zen4::count_bytes(src, dst, n, zen4::mode::stream);  // large cold output
// Each output byte is the number of set bits in the corresponding input byte.
// Input/output must be disjoint or identical. Partial overlap is not supported.
#pragma once
#include <cstddef>
#include <cstdint>
#include <immintrin.h>
#include <cpuid.h>

namespace zen4 {
using byte = std::uint8_t;
enum class mode { ymm, zmm, split_load, stream, reverse_zmm, directional_zmm, directional_ymm };

inline bool available() {
    static const bool ok=[](){
        unsigned a,b,c,d;
        if(__get_cpuid_max(0,nullptr)<7)return false;
        __cpuid_count(1,0,a,b,c,d);
        if(!(c&(1u<<27)))return false;
        unsigned lo,hi;
        __asm__ volatile("xgetbv" : "=a"(lo),"=d"(hi) : "c"(0));
        if((lo&0xe6)!=0xe6)return false;
        __cpuid_count(7,0,a,b,c,d);
        constexpr unsigned mask=(1u<<5)|(1u<<16)|(1u<<30)|(1u<<31);
        return (b&mask)==mask && ((c>>12)&1)!=0;
    }();
    return ok;
}
namespace detail {
#define Z4_ISA __attribute__((target("avx2,avx512f,avx512vl,avx512bw,avx512bitalg")))
inline void scalar(const byte* p,byte* q,std::size_t n){
    for(std::size_t i=0;i<n;i++)q[i]=byte(__builtin_popcount(unsigned(p[i])));
}
Z4_ISA inline __m256i read32(const byte* p){
    return _mm256_loadu_si256(reinterpret_cast<const __m256i*>(p));
}
// Keep reads separate after optimization, even with Clang. The empty assembly
// consumes both YMM registers. It has no runtime instructions or memory clobber.
Z4_ISA inline __m512i split64(const byte* p){
    __m256i lo=read32(p), hi=read32(p+32);
    __asm__("" : "+v"(lo),"+v"(hi));
    return _mm512_inserti64x4(_mm512_castsi256_si512(lo),hi,1);
}
template<mode m>
Z4_ISA inline void block(const byte* p,byte* q){
    if constexpr(m==mode::ymm || m==mode::stream){
        const auto lo=_mm256_popcnt_epi8(read32(p));
        const auto hi=_mm256_popcnt_epi8(read32(p+32));
        if constexpr(m==mode::stream){
            _mm256_stream_si256(reinterpret_cast<__m256i*>(q),lo);
            _mm256_stream_si256(reinterpret_cast<__m256i*>(q+32),hi);
        }else{
            _mm256_storeu_si256(reinterpret_cast<__m256i*>(q),lo);
            _mm256_storeu_si256(reinterpret_cast<__m256i*>(q+32),hi);
        }
    }else{
        auto v=(m==mode::split_load)?split64(p):_mm512_loadu_si512(p);
        _mm512_storeu_si512(q,_mm512_popcnt_epi8(v));
    }
}
Z4_ISA inline void backward32(const byte* p,byte* q,std::size_t n){
    while(n>=32){
        n-=32;
        _mm256_storeu_si256(reinterpret_cast<__m256i*>(q+n),_mm256_popcnt_epi8(read32(p+n)));
    }
    scalar(p,q,n);
}
template<mode m>
Z4_ISA inline void apply(const byte* p,byte* q,std::size_t n){
    if constexpr(m==mode::stream){
        if(p==q || n<128){apply<mode::ymm>(p,q,n);return;}
        // Normal stores up to the first complete cache line. Stream full lines only.
        auto head=(std::uintptr_t(0)-reinterpret_cast<std::uintptr_t>(q))&63;
        scalar(p,q,head); p+=head;q+=head;n-=head;
    }
    if constexpr(m==mode::reverse_zmm){
        while(n>=64){n-=64;block<m>(p+n,q+n);}
    }else{
        while(n>=256){
            block<m>(p,q);block<m>(p+64,q+64);
            block<m>(p+128,q+128);block<m>(p+192,q+192);
            p+=256;q+=256;n-=256;
        }
        while(n>=64){block<m>(p,q);p+=64;q+=64;n-=64;}
    }
    if constexpr(m==mode::stream)_mm_mfence();
    if(n>=32){
        _mm256_storeu_si256(reinterpret_cast<__m256i*>(q),_mm256_popcnt_epi8(read32(p)));
        p+=32;q+=32;n-=32;
    }
    scalar(p,q,n);
}
#undef Z4_ISA
} // detail
inline void count_bytes(const byte* p,byte* q,std::size_t n,mode m=mode::ymm){
    if(!n)return;
    if(!available()){detail::scalar(p,q,n);return;}
    // A performance heuristic only. Neither direction permits partial overlap.
    // Keep stores behind the next loads in page-offset order when possible.
    if(m==mode::directional_zmm || m==mode::directional_ymm){
        const auto d=(reinterpret_cast<std::uintptr_t>(q)-reinterpret_cast<std::uintptr_t>(p))&4095;
        const bool backward=d>0 && d<2048;
        if(m==mode::directional_ymm){
            if(backward)return detail::backward32(p,q,n);
            return detail::apply<mode::ymm>(p,q,n);
        }
        if(backward)return detail::apply<mode::reverse_zmm>(p,q,n);
        return detail::apply<mode::zmm>(p,q,n);
    }
    switch(m){
        case mode::ymm: return detail::apply<mode::ymm>(p,q,n);
        case mode::zmm: return detail::apply<mode::zmm>(p,q,n);
        case mode::split_load: return detail::apply<mode::split_load>(p,q,n);
        case mode::stream: return detail::apply<mode::stream>(p,q,n);
        case mode::reverse_zmm: return detail::apply<mode::reverse_zmm>(p,q,n);
        default: return detail::scalar(p,q,n);
    }
}
} // zen4

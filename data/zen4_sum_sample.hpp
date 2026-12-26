// C++17, GCC or Clang, x86-64. Compile without global AVX-512 flags for
// the portable fallback. Caller owns a readable array of exactly 'size' bytes.
// For n=max(size-512,0), return sum(p[0:n]) and sum(p[512:size:64]).
// Both results are modulo 2^64. The second sequence starts at p+512.
// Two versions call the SAME vector loop with different secondary pointers.
#pragma once
#include <immintrin.h>
#include <cstddef>
#include <cstdint>
namespace zen4_stream {
using std::size_t;
using byte=std::uint8_t;
using u64=std::uint64_t;
struct totals {u64 dense,sparse;};
inline bool operator==(totals a,totals b) noexcept {
    return a.dense==b.dense && a.sparse==b.sparse;
}
inline totals scalar(const byte* p,size_t size) noexcept {
    totals out{};
    if(size<=512)return out;
    const size_t n=size-512;
    for(size_t i=0;i<n;++i)out.dense+=p[i];
    for(size_t i=0;i<n;i+=64)out.sparse+=p[512+i];
    return out;
}
inline bool supported() noexcept {
#if !defined(Z4_SUM_SCALAR_ONLY) && defined(__x86_64__) && (defined(__GNUC__) || defined(__clang__))
    static const bool ok=[](){
        unsigned a,b,c,d;
        __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(0),"c"(0));
        if(a<7)return false;
        __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(1),"c"(0));
        if((c&0x18000000u)!=0x18000000u)return false;
        __asm__ volatile("xgetbv":"=a"(a),"=d"(d):"c"(0));
        if((a&0xe6)!=0xe6)return false;
        __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(7),"c"(0));
        constexpr unsigned need=(1u<<5)|(1u<<16)|(1u<<30);
        return (b&need)==need;
    }();
    return ok;
#else
    return false;
#endif
}
namespace detail {
#if !defined(Z4_SUM_SCALAR_ONLY) && defined(__x86_64__) && (defined(__GNUC__) || defined(__clang__))
#if defined(__GNUC__) && !defined(__clang__)
#define Z4_BODY __attribute__((target("avx512f,avx512bw"),noinline,noclone))
#else
#define Z4_BODY __attribute__((target("avx512f,avx512bw"),noinline))
#endif
Z4_BODY inline totals body(const byte* p,const byte* q,size_t n) noexcept {
    __m512i zero=_mm512_setzero_si512();
    __m512i a=zero,b=zero,c=zero,d=zero;
    u64 v=0;
    // The caller ensures n is a multiple of 256. No aligned-load assumption.
    for(size_t i=0;i<n;i+=256){
        v+=q[i];
        a=_mm512_add_epi64(a,_mm512_sad_epu8(_mm512_loadu_si512(p+i),zero));
        v+=q[i+64];
        b=_mm512_add_epi64(b,_mm512_sad_epu8(_mm512_loadu_si512(p+i+64),zero));
        v+=q[i+128];
        c=_mm512_add_epi64(c,_mm512_sad_epu8(_mm512_loadu_si512(p+i+128),zero));
        v+=q[i+192];
        d=_mm512_add_epi64(d,_mm512_sad_epu8(_mm512_loadu_si512(p+i+192),zero));
    }
    alignas(64) u64 partial[8];
    _mm512_store_si512(partial,_mm512_add_epi64(_mm512_add_epi64(a,b),_mm512_add_epi64(c,d)));
    u64 sum=0;
    for(auto x:partial)sum+=x;
    return {sum,v};
}
#undef Z4_BODY
#endif
template<bool shift> inline totals compute(const byte* p,size_t size) noexcept {
    if(size<=512)return {};
#if !defined(Z4_SUM_SCALAR_ONLY) && defined(__x86_64__) && (defined(__GNUC__) || defined(__clang__))
    size_t n=size-512;
    if(n>=512&&supported()){
        size_t stop=n&~size_t(255);
        totals out=body(p,shift?p:p+512,stop);
        for(size_t i=stop;i<n;++i)out.dense+=p[i];
        if constexpr(shift){
            // body sampled [0,stop) at spacing 64. Drop the first eight
            // and append [stop,size) with the same phase.
            for(size_t j=0;j<512;j+=64)out.sparse-=p[j];
            for(size_t j=0;j<size-stop;j+=64)out.sparse+=p[stop+j];
        }else{
            for(size_t j=stop;j<n;j+=64)out.sparse+=p[512+j];
        }
        return out;
    }
#endif
    return scalar(p,size);
}
}
inline totals direct(const byte* p,size_t size) noexcept {return detail::compute<false>(p,size);}
inline totals shifted(const byte* p,size_t size) noexcept {return detail::compute<true>(p,size);}
} // namespace zen4_stream

// Independent single-vector-load versions: sample the first byte from the
// register already used to sum the corresponding block. As in shifted(), the
// sparse result is corrected at the two ends, outside the hot loop.
namespace zen4_stream {
inline bool supported_ymm() noexcept {
#if !defined(Z4_SUM_SCALAR_ONLY) && defined(__x86_64__) && (defined(__GNUC__) || defined(__clang__))
    static const bool ok=[](){
        unsigned a,b,c,d;
        __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(0),"c"(0));
        if(a<7)return false;
        __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(1),"c"(0));
        if((c&0x18000000u)!=0x18000000u)return false;
        __asm__ volatile("xgetbv":"=a"(a),"=d"(d):"c"(0));
        if((a&6)!=6)return false;
        __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(7),"c"(0));
        return (b&(1u<<5))!=0;
    }();
    return ok;
#else
    return false;
#endif
}
namespace detail {
#if !defined(Z4_SUM_SCALAR_ONLY) && defined(__x86_64__) && (defined(__GNUC__) || defined(__clang__))
__attribute__((target("avx512f,avx512bw"),noinline))
inline totals fuse512body(const byte* p,size_t n) noexcept {
    const __m512i zero=_mm512_setzero_si512();
    const __m512i mask=_mm512_set_epi64(0,0,0,0,0,0,0,255);
    __m512i a=zero,b=zero,c=zero,d=zero,ac=zero,bd=zero;
    for(size_t i=0;i<n;i+=256){
        const auto x=_mm512_loadu_si512(p+i);
        const auto y=_mm512_loadu_si512(p+i+64);
        const auto z=_mm512_loadu_si512(p+i+128);
        const auto w=_mm512_loadu_si512(p+i+192);
        a=_mm512_add_epi64(a,_mm512_sad_epu8(x,zero));
        b=_mm512_add_epi64(b,_mm512_sad_epu8(y,zero));
        c=_mm512_add_epi64(c,_mm512_sad_epu8(z,zero));
        d=_mm512_add_epi64(d,_mm512_sad_epu8(w,zero));
        ac=_mm512_add_epi64(ac,_mm512_add_epi64(_mm512_and_si512(x,mask),_mm512_and_si512(z,mask)));
        bd=_mm512_add_epi64(bd,_mm512_add_epi64(_mm512_and_si512(y,mask),_mm512_and_si512(w,mask)));
    }
    alignas(64) u64 u[8],v[8];
    _mm512_store_si512(u,_mm512_add_epi64(_mm512_add_epi64(a,b),_mm512_add_epi64(c,d)));
    _mm512_store_si512(v,_mm512_add_epi64(ac,bd));
    u64 sum=0;
    for(auto q:u)sum+=q;
    return {sum,v[0]};
}
__attribute__((target("avx2"),noinline))
inline totals fuse256body(const byte* p,size_t n) noexcept {
    const __m256i zero=_mm256_setzero_si256();
    const __m256i mask=_mm256_set_epi64x(0,0,0,255);
    __m256i a=zero,b=zero,c=zero,d=zero,ac=zero,bd=zero;
    for(size_t i=0;i<n;i+=128){
        const auto x=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+i));
        const auto y=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+i+32));
        const auto z=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+i+64));
        const auto w=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+i+96));
        a=_mm256_add_epi64(a,_mm256_sad_epu8(x,zero));
        b=_mm256_add_epi64(b,_mm256_sad_epu8(y,zero));
        c=_mm256_add_epi64(c,_mm256_sad_epu8(z,zero));
        d=_mm256_add_epi64(d,_mm256_sad_epu8(w,zero));
        ac=_mm256_add_epi64(ac,_mm256_and_si256(x,mask));
        bd=_mm256_add_epi64(bd,_mm256_and_si256(z,mask));
    }
    alignas(32) u64 u[4],v[4];
    _mm256_store_si256(reinterpret_cast<__m256i*>(u),_mm256_add_epi64(_mm256_add_epi64(a,b),_mm256_add_epi64(c,d)));
    _mm256_store_si256(reinterpret_cast<__m256i*>(v),_mm256_add_epi64(ac,bd));
    u64 sum=0;
    for(auto q:u)sum+=q;
    return {sum,v[0]};
}
#endif
template<bool wide> inline totals reuse(const byte* p,size_t size) noexcept {
    if(size<=512)return {};
#if !defined(Z4_SUM_SCALAR_ONLY) && defined(__x86_64__) && (defined(__GNUC__) || defined(__clang__))
    const size_t n=size-512;
    if(n>=512&&(wide?supported():supported_ymm())){
        const size_t stop=n&~size_t(255);
        totals out;
        if constexpr(wide)out=fuse512body(p,stop);
        else out=fuse256body(p,stop);
        for(size_t i=stop;i<n;++i)out.dense+=p[i];
        for(size_t j=0;j<512;j+=64)out.sparse-=p[j];
        for(size_t j=0;j<size-stop;j+=64)out.sparse+=p[stop+j];
        return out;
    }
#endif
    return scalar(p,size);
}
}
inline totals fused256(const byte* p,size_t size) noexcept {return detail::reuse<false>(p,size);}
inline totals fused512(const byte* p,size_t size) noexcept {return detail::reuse<true>(p,size);}
} // namespace zen4_stream

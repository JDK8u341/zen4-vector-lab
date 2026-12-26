// Standalone C++17 examples for GCC/Clang on x86-64. No global -mavx* needed.
// The AVX-512 paths use a common CPU/OS check. The AVX2 byte sum has its own check.
// All pointers are read-only. Exactly n elements must be readable.
// No padding requirement. Use a normal baseline target for the scalar fallback.
#pragma once
#include <cstdint>
#include <cstddef>
#include <immintrin.h>
namespace z4guide {
using std::size_t;
using U=std::uint64_t;
using B=std::uint8_t;
namespace detail {
inline void query(unsigned leaf,unsigned& a,unsigned& b,unsigned& c,unsigned& d){
    __asm__ volatile("cpuid" : "=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(leaf),"c"(0));
}
inline bool cpu256(){
    unsigned a,b,c,d;
    query(0,a,b,c,d);
    if(a<7)return false;
    query(1,a,b,c,d);
    if(!(c&(1u<<27)) || !(c&(1u<<28)))return false;
    __asm__ volatile("xgetbv":"=a"(a),"=d"(d):"c"(0));
    if((a&6)!=6)return false;
    query(7,a,b,c,d);
    return (b&(1u<<5))!=0;
}
inline bool cpu(){
    unsigned a,b,c,d;
    query(0,a,b,c,d);
    if(a<7)return false;
    query(1,a,b,c,d);
    if(!(c&(1u<<27)) || !(c&(1u<<28)) || !(c&(1u<<12)) || !(c&(1u<<23)))return false;
    __asm__ volatile("xgetbv":"=a"(a),"=d"(d):"c"(0));
    if((a&0xe6)!=0xe6)return false;
    query(7,a,b,c,d);
    constexpr unsigned required=(1u<<5)|(1u<<16)|(1u<<30)|(1u<<31);
    return (b&required)==required && (c&(1u<<14))!=0;
}
inline U distance(B x,B y){return x>y?U(x-y):U(y-x);}
#define Z4_FN __attribute__((target("avx2,fma,avx512f,avx512vl,avx512bw,avx512vpopcntdq")))
#if defined(__clang__)
#define Z4_UNROLL _Pragma("clang loop unroll(full)")
#else
#define Z4_UNROLL _Pragma("GCC unroll 8")
#endif
Z4_FN inline double sq512(const double*p,size_t n){
    __m512d s[4]={};
#if defined(__clang__)
    // Leave the fixed four-accumulator work unrolled. Prevent a second
    // expansion of the outer loop (see fixfp and replay in the guide).
#pragma clang loop unroll(disable)
#endif
    while(n>=32){
        Z4_UNROLL
        for(int j=0;j<4;j++){
            auto v=_mm512_loadu_pd(p+j*8);
            s[j]=_mm512_fmadd_pd(v,v,s[j]);
        }
        p+=32;n-=32;
    }
    auto v=_mm512_add_pd(_mm512_add_pd(s[0],s[2]),_mm512_add_pd(s[1],s[3]));
    alignas(64) double lane[8];_mm512_store_pd(lane,v);
    double out=0;
    for(double x:lane)out+=x;
    for(size_t i=0;i<n;i++)out+=p[i]*p[i];
    return out;
}
Z4_FN inline double sq256(const double*p,size_t n){
    __m256d s[8]={};
    while(n>=32){
        Z4_UNROLL
        for(int j=0;j<8;j++){
            auto v=_mm256_loadu_pd(p+4*j);
            s[j]=_mm256_fmadd_pd(v,v,s[j]);
        }
        p+=32;n-=32;
    }
    const auto a=_mm256_add_pd(_mm256_add_pd(s[0],s[4]),_mm256_add_pd(s[2],s[6]));
    const auto b=_mm256_add_pd(_mm256_add_pd(s[1],s[5]),_mm256_add_pd(s[3],s[7]));
    alignas(32) double lane[4];_mm256_store_pd(lane,_mm256_add_pd(a,b));
    double out=0;
    for(double x:lane)out+=x;
    for(size_t i=0;i<n;i++)out+=p[i]*p[i];
    return out;
}
Z4_FN inline U bits256(const U*p,size_t n){
    __m256i s[4]={};
    while(n>=16){
        Z4_UNROLL
        for(int j=0;j<4;j++){
            const auto v=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+4*j));
            s[j]=_mm256_add_epi64(s[j],_mm256_popcnt_epi64(v));
        }
        p+=16;n-=16;
    }
    alignas(32) U r[4];
    _mm256_store_si256(reinterpret_cast<__m256i*>(r),_mm256_add_epi64(
        _mm256_add_epi64(s[0],s[2]),_mm256_add_epi64(s[1],s[3])));
    U out=r[0]+r[1]+r[2]+r[3];
    for(size_t i=0;i<n;i++)out+=__builtin_popcountll(p[i]);
    return out;
}
// p is an array of total = comparisons + 512 bytes. Carry the last 512
// bytes in 8 ZMM registers, so the next iteration can reuse those values.
template<bool reuse>
Z4_FN inline U sad(const B*p,size_t comparisons){
    __m512i old[8],acc[4]={};
    if constexpr(reuse){
        Z4_UNROLL
        for(int j=0;j<8;j++)old[j]=_mm512_loadu_si512(p+64*j);
    }
    while(comparisons>=512){
        Z4_UNROLL
        for(int j=0;j<8;j++){
            __m512i a;
            if constexpr(reuse)a=old[j];
            else a=_mm512_loadu_si512(p+64*j);
            const auto b=_mm512_loadu_si512(p+512+64*j);
            acc[j%4]=_mm512_add_epi64(acc[j%4],_mm512_sad_epu8(a,b));
            if constexpr(reuse)old[j]=b;
        }
        p+=512;comparisons-=512;
    }
    const auto total=_mm512_add_epi64(_mm512_add_epi64(acc[0],acc[2]),_mm512_add_epi64(acc[1],acc[3]));
    alignas(64) U lanes[8];_mm512_store_si512(lanes,total);
    U sum=0;for(U x:lanes)sum+=x;
    for(size_t i=0;i<comparisons;i++)sum+=distance(p[i],p[i+512]);
    return sum;
}
// Sum of unsigned bytes via absolute differences from zero.
// Every group of eight bytes produces one partial sum no larger than 2040.
// Add in 64-bit lanes for the full traversal, then reduce once.
__attribute__((target("avx2"))) inline U sum256(const B*p,size_t n){
    __m256i acc[4]={};
    const auto zero=_mm256_setzero_si256();
#if defined(__clang__)
#pragma clang loop unroll(disable)
#endif
    while(n>=128){
        Z4_UNROLL
        for(int i=0;i<4;i++){
            auto x=_mm256_loadu_si256(reinterpret_cast<const __m256i*>(p+32*i));
            acc[i]=_mm256_add_epi64(acc[i],_mm256_sad_epu8(x,zero));
        }
        p+=128;n-=128;
    }
    alignas(32) U v[4];
    _mm256_store_si256(reinterpret_cast<__m256i*>(v),_mm256_add_epi64(
        _mm256_add_epi64(acc[0],acc[2]),_mm256_add_epi64(acc[1],acc[3])));
    U s=0;for(U x:v)s+=x;
    for(size_t i=0;i<n;i++)s+=p[i];
    return s;
}
Z4_FN inline U sum512(const B*p,size_t n){
    __m512i acc[4]={};
    const auto zero=_mm512_setzero_si512();
#if defined(__clang__)
#pragma clang loop unroll(disable)
#endif
    while(n>=256){
        Z4_UNROLL
        for(int i=0;i<4;i++){
            auto x=_mm512_loadu_si512(p+64*i);
            acc[i]=_mm512_add_epi64(acc[i],_mm512_sad_epu8(x,zero));
        }
        p+=256;n-=256;
    }
    alignas(64) U v[8];
    _mm512_store_si512(v,_mm512_add_epi64(
        _mm512_add_epi64(acc[0],acc[2]),_mm512_add_epi64(acc[1],acc[3])));
    U s=0;for(U x:v)s+=x;
    for(size_t i=0;i<n;i++)s+=p[i];
    return s;
}
#undef Z4_FN
#undef Z4_UNROLL
} // detail
#if defined(Z4GUIDE_TEST_SCALAR)
inline bool supported(){return false;}
inline bool has_avx2(){return false;}
#else
inline bool supported(){static const bool result=detail::cpu();return result;}
inline bool has_avx2(){static const bool result=detail::cpu256();return result;}
#endif
enum class width{ymm,zmm};
// n counts unsigned bytes. Integer reductions in this file are modulo 2^64.
// width is a preference. The default sum_bytes path needs only AVX2.
inline U sum_bytes(const B* p,size_t n,width w=width::ymm){
    if(w==width::zmm && n>=256 && supported())return detail::sum512(p,n);
    if(n>=128 && has_avx2())return detail::sum256(p,n);
    U s=0;for(size_t i=0;i<n;i++)s+=p[i];
    return s;
}
// n counts doubles. FMA and reassociation may change rounding vs a serial loop.
inline double sum_squares(const double* p,size_t n,width w=width::zmm){
    if(supported() && n>=32)return w==width::zmm?detail::sq512(p,n):detail::sq256(p,n);
    double out=0;for(size_t i=0;i<n;i++)out+=p[i]*p[i];
    return out;
}
// n counts uint64_t words. This is the total number of one bits, not per byte.
inline U count_bits(const U* p,size_t n){
    if(supported() && n>=16)return detail::bits256(p,n);
    U out=0;for(size_t i=0;i<n;i++)out+=__builtin_popcountll(p[i]);
    return out;
}
// n counts bytes including the final 512. Computes sum |p[i]-p[i+512]|
// over exactly max(n-512,0) pairs. Read-only. A scalar tail handles any length.
inline U sad512(const B*p,size_t n,bool reuse=true){
    if(n<=512)return 0;
    const size_t pairs=n-512;
    if(supported() && pairs>=512)return reuse?detail::sad<true>(p,pairs):detail::sad<false>(p,pairs);
    U out=0;for(size_t i=0;i<pairs;i++)out+=detail::distance(p[i],p[i+512]);
    return out;
}
} // z4guide

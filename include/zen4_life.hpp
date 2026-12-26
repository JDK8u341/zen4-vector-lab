// Conway Life B3/S23, x86-64 C++17, GCC or Clang. No tables or allocations.
// Rows stored consecutively, x=0 in bit 0 of the first byte. Both axes wrap.
// Each buffer contains Width/8 * height bytes, no padding. Disjoint buffers.
// Width is a positive multiple of 512, height >= 3. 64-byte alignment helps.
// step<Width>(in, out, height) leaves in intact. evolve consumes both buffers.
// Check supported() before use. The public entry points also check for you.
#pragma once
#include <immintrin.h>
#include <cstddef>
#include <cstdint>
#include <utility>
#if !defined(__x86_64__) || (!defined(__GNUC__) && !defined(__clang__))
#error "zen4_life.hpp needs a GCC-compatible x86-64 compiler"
#endif

namespace zen4_life {
using byte = std::uint8_t;
inline bool supported() noexcept {
    static const bool ok = [](){
        unsigned a,b,c,d;
        auto cpuid = [&](unsigned leaf){
            __asm__ volatile("cpuid" : "=a"(a),"=b"(b),"=c"(c),"=d"(d) : "a"(leaf),"c"(0));
        };
        cpuid(0); if (a < 7) return false;
        cpuid(1); if (!(c & (1u<<27)) || !(c & (1u<<28))) return false;
        unsigned lo,hi;
        __asm__ volatile("xgetbv" : "=a"(lo),"=d"(hi) : "c"(0));
        if ((lo & 0xe6u) != 0xe6u) return false;
        cpuid(7);
        constexpr unsigned mask=(1u<<5)|(1u<<16)|(1u<<30)|(1u<<31);
        return (b&mask)==mask && (c&(1u<<6))!=0;
    }();
    return ok;
}
namespace detail {
#define Z4L_TARGET __attribute__((target("avx2,avx512f,avx512bw,avx512vl,avx512vbmi2")))
#define Z4L_INLINE static inline Z4L_TARGET __attribute__((always_inline))
#define Z4L_T(a,b,c,t) _mm512_ternarylogic_epi32(a,b,c,t)
using V = __m512i;
struct Sum { V lo,hi; };
struct Line { V lo,hi,center; };
Z4L_INLINE Sum add3(V a,V b,V c) {
    return {Z4L_T(a,b,c,0x96),Z4L_T(a,b,c,0xe8)};
}
// A line represents three horizontal cells at every bit position.
template<int J,int Blocks>
Z4L_INLINE Line read_line(const byte* p) {
    V x = _mm512_loadu_si512(p+64*J);
    V prev = _mm512_loadu_si512(p+64*(J==0 ? Blocks-1 : J-1));
    V next = _mm512_loadu_si512(p+64*(J+1==Blocks ? 0 : J+1));
    V l = _mm512_shldi_epi64(x,_mm512_alignr_epi64(x,prev,7),1);
    V r = _mm512_shrdi_epi64(x,_mm512_alignr_epi64(next,x,1),1);
    Sum s = add3(l,x,r);
    return {s.lo,s.hi,x};
}
// l.lo + 2*(l.hi + h.lo) + 4*h.hi counts the whole 3x3, including center.
// Keep total==3 or (total==4 and center). These LUTs are valid on the
// 30 reachable states. A 512-neighborhood exhaustive test is in the lab.
template<int Rule>
Z4L_INLINE V decide(Line top,Line mid,Line bottom) {
    Sum l=add3(top.lo,mid.lo,bottom.lo);
    Sum h=add3(top.hi,mid.hi,bottom.hi);
    if constexpr(Rule==0) {
        V t=Z4L_T(l.hi,l.lo,h.hi,0x16);
        t=Z4L_T(t,h.lo,h.hi,0x61);
        return Z4L_T(t,l.lo,mid.center,0xe0);
    } else {
        V t=Z4L_T(l.hi,h.lo,h.hi,0x16);
        t=Z4L_T(t,l.lo,h.hi,0x9e);
        return Z4L_T(t,l.lo,mid.center,0x0e);
    }
}
template<int J,int Blocks,int Rule>
Z4L_INLINE void advance(const byte* r,byte* dst,Line& a,Line& b) {
    Line c=read_line<J,Blocks>(r);
    _mm512_storeu_si512(dst+64*J,decide<Rule>(a,b,c));
    a=b; b=c;
}
// Each strip retains the previous two horizontal sums in registers.
// Only the entering row is summed, including the wrap from last to first.
template<int X,int Blocks,int Rule,int U,int... J>
Z4L_INLINE void strip(const byte* __restrict p,byte* __restrict q,int h,
                      std::integer_sequence<int,J...>) {
    constexpr std::ptrdiff_t s=64*Blocks;
    Line a[]={read_line<X+J,Blocks>(p+(h-1)*s)...};
    Line b[]={read_line<X+J,Blocks>(p)...};
    int y=0;
    #pragma GCC unroll 1
    for(;y<=h-1-U;y+=U) {
        #pragma GCC unroll 8
        for(int d=0;d<U;++d) {
            (advance<X+J,Blocks,Rule>(p+(y+d+1)*s,q+(y+d)*s,a[J],b[J]),...);
        }
    }
    for(;y<h-1;++y) {
        (advance<X+J,Blocks,Rule>(p+(y+1)*s,q+y*s,a[J],b[J]),...);
    }
    (advance<X+J,Blocks,Rule>(p,q+y*s,a[J],b[J]),...);
}
template<int Blocks,int K,int Rule,int U,int X=0>
Z4L_INLINE void all(const byte* p,byte* q,int h) {
    constexpr int count = (X+K <= Blocks) ? K : Blocks-X;
    strip<X,Blocks,Rule,U>(p,q,h,std::make_integer_sequence<int,count>());
    if constexpr(X+K<Blocks) all<Blocks,K,Rule,U,X+K>(p,q,h);
}
#if defined(__clang__)
inline constexpr int lanes=4, rule=0, unroll=1;
#else
inline constexpr int lanes=2, rule=1, unroll=3;
#endif
template<int Width,int K=lanes,int Rule=rule,int U=unroll>
Z4L_TARGET __attribute__((noinline,aligned(64))) inline void kernel(
        const byte* __restrict p,byte* __restrict q,int height) {
    static_assert(Width>0 && Width%512==0,"width must be a positive multiple of 512");
    all<Width/512,K,Rule,U>(p,q,height);
}
template<int Width> inline bool usable(const byte* p,const byte* q,int height) noexcept {
    static_assert(Width>0 && Width%512==0,"width must be a positive multiple of 512");
    if(!p || !q || height<3 || !supported())return false;
    const auto a=reinterpret_cast<std::uintptr_t>(p);
    const auto b=reinterpret_cast<std::uintptr_t>(q);
    return (a<b ? b-a : a-b) >= std::size_t(Width/8)*std::size_t(height);
}
#undef Z4L_INLINE
#undef Z4L_TARGET
#undef Z4L_T
} // detail

template<int Width=4096>
inline bool step(const byte* src,byte* dst,int height=512) noexcept {
    if(!detail::usable<Width>(src,dst,height))return false;
    detail::kernel<Width>(src,dst,height);
    return true;
}
// Returns p after an even number of generations, q after an odd number,
// or nullptr for unsupported hardware or invalid pointers/height.
template<int Width=4096>
inline byte* evolve(byte* p,byte* q,std::size_t generations,int height=512) noexcept {
    if(!detail::usable<Width>(p,q,height))return nullptr;
    for(std::size_t g=0;g<generations;++g) {
        detail::kernel<Width>(p,q,height);
        std::swap(p,q);
    }
    return p;
}
} // zen4_life

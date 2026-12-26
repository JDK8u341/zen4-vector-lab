// Conway Life B3/S23, x86-64 C++17, GCC or Clang. No runtime tables or heap allocations.
// Rows stored consecutively, x=0 in bit 0 of the first byte. Both axes wrap.
// Each buffer contains Width/8 * height bytes, no padding. Disjoint buffers.
// Width is a positive multiple of 512, height >= 3. 64-byte alignment helps.
// step<Width>(in, out, height) leaves in intact. evolve consumes both buffers.
// Check supported() before use. The public entry points also check for you.
// For W=4096, H=512, evolve() can transpose the board for long batches.
// Widths >= 8192 stream rows, fusing up to four generations per sweep.
// The resulting board is always restored to the caller's original format.
#pragma once
#include <immintrin.h>
#include <cstddef>
#include <cstdint>
#include <utility>
#if !defined(__x86_64__) || (!defined(__GNUC__) && !defined(__clang__))
#error "zen4_life_max.hpp needs a GCC-compatible x86-64 compiler"
#endif

namespace zen4_life_max {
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
inline bool supports_tiles() noexcept {
    static const bool ok=[](){
        if(!supported())return false;
        unsigned a,b,c,d;
        __asm__ volatile("cpuid" : "=a"(a),"=b"(b),"=c"(c),"=d"(d) : "a"(7),"c"(0));
        constexpr unsigned mask=(1u<<1)|(1u<<8); // AVX512_VBMI and GFNI
        return (c&mask)==mask;
    }();
    return ok;
}
namespace detail {
#define Z4LM_TARGET __attribute__((target("avx2,avx512f,avx512bw,avx512vl,avx512vbmi2")))
#define Z4LM_INLINE static inline Z4LM_TARGET __attribute__((always_inline))
#define Z4LM_T(a,b,c,t) _mm512_ternarylogic_epi32(a,b,c,t)
using V = __m512i;
struct Sum { V lo,hi; };
struct Line { V lo,hi,center; };
Z4LM_INLINE Sum add3(V a,V b,V c) {
    return {Z4LM_T(a,b,c,0x96),Z4LM_T(a,b,c,0xe8)};
}
// A line represents three horizontal cells at every bit position.
template<int J,int Blocks>
Z4LM_INLINE Line read_line(const byte* p) {
    V x = _mm512_loadu_si512(p+64*J);
    V prev = _mm512_loadu_si512(p+64*(J==0 ? Blocks-1 : J-1));
    V next = _mm512_loadu_si512(p+64*(J+1==Blocks ? 0 : J+1));
    V l = _mm512_shldi_epi64(x,_mm512_alignr_epi64(x,prev,7),1);
    V r = _mm512_shrdi_epi64(x,_mm512_alignr_epi64(next,x,1),1);
    Sum s = add3(l,x,r);
    return {s.lo,s.hi,x};
}
// Combine 3 two-bit population counts and the original center bit.
// p = parity of the three low bits, u = they are not all equal.
// q = exactly one high bit, r = majority of the two outer high bits and p.
// j = (u & q) | (!u & !q & !r).  Output = j & (center | p).
// The center belongs to the middle count. This restriction is essential.
// See test_logic.py for a direct check of every 3x3 input.
Z4LM_INLINE V decide(Line top,Line mid,Line bottom) {
    V p=Z4LM_T(top.lo,mid.lo,bottom.lo,0x96);
    V u=Z4LM_T(top.lo,mid.lo,bottom.lo,0x7e);
    V q=Z4LM_T(top.hi,mid.hi,bottom.hi,0x16);
    V r=Z4LM_T(top.hi,bottom.hi,p,0xe8);
    V j=Z4LM_T(u,q,r,0xc1);
    return Z4LM_T(mid.center,p,j,0xa8);
}
// With GCC 15 on our test machine the earlier 7-LUT form was slightly
// faster for ordinary row storage. The tiled path always uses six LUTs.
Z4LM_INLINE V decide_direct(Line top,Line mid,Line bottom) {
#if defined(__clang__) || defined(ZEN4_LIFE_COMPARE_SIX)
    return decide(top,mid,bottom);
#else
    Sum l=add3(top.lo,mid.lo,bottom.lo);
    Sum h=add3(top.hi,mid.hi,bottom.hi);
    V t=Z4LM_T(l.hi,h.lo,h.hi,0x16);
    t=Z4LM_T(t,l.lo,h.hi,0x9e);
    return Z4LM_T(t,l.lo,mid.center,0x0e);
#endif
}
template<int J,int Blocks>
Z4LM_INLINE void advance(const byte* r,byte* dst,Line& a,Line& b) {
    Line c=read_line<J,Blocks>(r);
    _mm512_storeu_si512(dst+64*J,decide_direct(a,b,c));
    a=b; b=c;
}
// Each strip retains the previous two horizontal sums in registers.
// Only the entering row is summed, including the wrap from last to first.
template<int X,int Blocks,int U,int... J>
Z4LM_INLINE void strip(const byte* __restrict p,byte* __restrict q,int h,
                      std::integer_sequence<int,J...>) {
    constexpr std::ptrdiff_t s=64*Blocks;
    Line a[]={read_line<X+J,Blocks>(p+(h-1)*s)...};
    Line b[]={read_line<X+J,Blocks>(p)...};
    int y=0;
    #pragma GCC unroll 1
    for(;y<=h-1-U;y+=U) {
        #pragma GCC unroll 8
        for(int d=0;d<U;++d) {
            (advance<X+J,Blocks>(p+(y+d+1)*s,q+(y+d)*s,a[J],b[J]),...);
        }
    }
    for(;y<h-1;++y) {
        (advance<X+J,Blocks>(p+(y+1)*s,q+y*s,a[J],b[J]),...);
    }
    (advance<X+J,Blocks>(p,q+y*s,a[J],b[J]),...);
}
template<int Blocks,int K,int U,int X=0>
Z4LM_INLINE void all(const byte* p,byte* q,int h) {
    constexpr int count = (X+K <= Blocks) ? K : Blocks-X;
    strip<X,Blocks,U>(p,q,h,std::make_integer_sequence<int,count>());
    if constexpr(X+K<Blocks) all<Blocks,K,U,X+K>(p,q,h);
}
#if defined(__clang__)
inline constexpr int lanes=4, unroll=2, tile_after=64;
#else
inline constexpr int lanes=2, unroll=3, tile_after=32;
#endif
template<int Width,int K=lanes,int U=unroll>
Z4LM_TARGET __attribute__((noinline,aligned(64))) inline void kernel(
        const byte* __restrict p,byte* __restrict q,int height) {
    static_assert(Width>0 && Width%512==0,"width must be a positive multiple of 512");
    all<Width/512,K,U>(p,q,height);
}
template<int Width> inline bool usable(const byte* p,const byte* q,int height) noexcept {
    static_assert(Width>0 && Width%512==0,"width must be a positive multiple of 512");
    if(!p || !q || height<3 || !supported())return false;
    const auto a=reinterpret_cast<std::uintptr_t>(p);
    const auto b=reinterpret_cast<std::uintptr_t>(q);
    return (a<b ? b-a : a-b) >= std::size_t(Width/8)*std::size_t(height);
}

// Tiled coordinates (x,y), 0..63 on both axes. Bit j of lane k represents
// physical cell (x+64*j,y+64*k). A 64x64 array of ZMMs covers the full board.
// Within the tile, each neighbor is just another vector. The two seam types
// require a 64-bit rotate or a single lane permutation, respectively.
#define Z4LM_CVT __attribute__((target("avx2,avx512f,avx512bw,avx512vl,avx512vbmi,avx512vbmi2,gfni")))
#define Z4LM_CVTI static inline Z4LM_CVT __attribute__((always_inline))
Z4LM_CVTI V transpose_bits(V v) {
    const V reverse=_mm512_set4_epi64(0x08090a0b0c0d0e0fULL,0x0001020304050607ULL,
                                     0x08090a0b0c0d0e0fULL,0x0001020304050607ULL);
    return _mm512_gf2p8affine_epi64_epi8(_mm512_set1_epi64(0x8040201008040201ULL),
                                         _mm512_shuffle_epi8(v,reverse),0);
}
Z4LM_CVTI V transpose_bytes(V v) {
    const V index=_mm512_set_epi64(0x3f372f271f170f07,0x3e362e261e160e06,
                                   0x3d352d251d150d05,0x3c342c241c140c04,
                                   0x3b332b231b130b03,0x3a322a221a120a02,
                                   0x3931292119110901,0x3830282018100800);
    return _mm512_permutexvar_epi8(index,v);
}
Z4LM_CVTI void transpose_lanes(V (&a)[8]){
    V b[8],c[8];
    #pragma GCC unroll 4
    for(int k=0;k<8;k+=2){
        b[k]=_mm512_unpacklo_epi64(a[k],a[k+1]);
        b[k+1]=_mm512_unpackhi_epi64(a[k],a[k+1]);
    }
    #pragma GCC unroll 2
    for(int t=0;t<8;t+=4){
        #pragma GCC unroll 2
        for(int j=0;j<2;j++){
            c[t+j]=_mm512_shuffle_i64x2(b[t+j],b[t+j+2],0x88);
            c[t+j+2]=_mm512_shuffle_i64x2(b[t+j],b[t+j+2],0xdd);
        }
    }
    #pragma GCC unroll 4
    for(int j=0;j<4;j++){
        a[j]=_mm512_shuffle_i64x2(c[j],c[j+4],0x88);
        a[j+4]=_mm512_shuffle_i64x2(c[j],c[j+4],0xdd);
    }
}
template<bool Inverse>
Z4LM_CVT __attribute__((noinline)) inline void convert(
        const byte* __restrict p, byte* __restrict q){
    alignas(64) V a[8][8];
    for(int y=0;y<64;++y){
        for(int k=0;k<8;k++){
            V x[8];
            #pragma GCC unroll 8
            for(int j=0;j<8;j++){
                V t=_mm512_loadu_si512(p+512*(Inverse?8*y+k:y+64*k)+64*j);
                if constexpr(!Inverse)x[j]=transpose_bits(transpose_bytes(t));
                else x[j]=t;
            }
            transpose_lanes(x);
            #pragma GCC unroll 8
            for(int j=0;j<8;j++)a[j][k]=transpose_bytes(x[j]);
        }
        for(int j=0;j<8;j++){
            transpose_lanes(a[j]);
            #pragma GCC unroll 8
            for(int k=0;k<8;k++){
                V v=a[j][k];
                if constexpr(Inverse)v=transpose_bytes(transpose_bits(v));
                _mm512_storeu_si512(q+512*(Inverse?y+64*j:8*y+j)+64*k,v);
            }
        }
    }
}
#undef Z4LM_CVTI
#undef Z4LM_CVT
template<int K,int Edge,int I>
Z4LM_INLINE V load_cell(const byte* row,int x) {
    constexpr bool first=(Edge==-1 && I==0),last=(Edge==1 && I==K+1);
    constexpr int offset=(I-1+(first?64:last?-64:0))*4096;
    V v=_mm512_loadu_si512(row+(offset+64*x));
    if constexpr(first)return _mm512_alignr_epi64(v,v,7);
    if constexpr(last)return _mm512_alignr_epi64(v,v,1);
    return v;
}
template<int Rotate> Z4LM_INLINE V shift(V u){
    if constexpr(Rotate<0)return _mm512_rol_epi64(u,1);
    if constexpr(Rotate>0)return _mm512_ror_epi64(u,1);
    return u;
}
template<int K,int Edge,int I,int Rotate>
Z4LM_INLINE Line enter(const byte* row,int x){
    V a=load_cell<K,Edge,I>(row,x),b=load_cell<K,Edge,I+1>(row,x);
    V c=load_cell<K,Edge,I+2>(row,x);
    Sum s=add3(a,b,c);
    return {shift<Rotate>(s.lo),shift<Rotate>(s.hi),b};
}
template<int K,int Edge,int I,int Rotate>
Z4LM_INLINE void next(const byte* row,byte* dst,int j,Line& a,Line& b) {
    Line c=enter<K,Edge,I,Rotate>(row,Rotate==0?j+1:0);
    _mm512_storeu_si512(dst+(I*64+j)*64,decide(a,b,c));
    a=b; b=c;
}
template<int K,int Edge,int U,int... I>
Z4LM_INLINE void lines(const byte* __restrict row,byte* __restrict dst,
                      std::integer_sequence<int,I...>){
    static_assert(63%U==0,"choose an unroll factor that divides 63");
    Line a[]={enter<K,Edge,I,-1>(row,63)...};
    Line b[]={enter<K,Edge,I,0>(row,0)...};
    #pragma GCC unroll 1
    for(int j=0;j<63;j+=U) {
        #pragma GCC unroll 8
        for(int d=0;d<U;++d)(next<K,Edge,I,0>(row,dst,j+d,a[I],b[I]),...);
    }
    (next<K,Edge,I,1>(row,dst,63,a[I],b[I]),...);
}
template<int K=2,int U=7>
Z4LM_TARGET __attribute__((noinline,aligned(64))) inline void tile_step(
        const byte* __restrict src,byte* __restrict dst) {
    static_assert(62%K==0,"choose a group size that divides 62");
    lines<1,-1,3>(src,dst,std::integer_sequence<int,0>());
    for(int y=1;y<63;y+=K)
        lines<K,0,U>(src+4096*y,dst+4096*y,std::make_integer_sequence<int,K>());
    lines<1,1,3>(src+4096*63,dst+4096*63,std::integer_sequence<int,0>());
}

// For wide bitmaps use sequential row access instead of revisiting the
// entire height for each vector strip. The two count planes shift together.
Z4LM_INLINE V from_left(V a,V b) {
    return _mm512_shldi_epi64(b,_mm512_alignr_epi64(b,a,7),1);
}
Z4LM_INLINE V from_right(V a,V b) {
    return _mm512_shrdi_epi64(a,_mm512_alignr_epi64(b,a,1),1);
}
Z4LM_INLINE Line column(const byte* a,const byte* b,const byte* c,int j) {
    V y=_mm512_loadu_si512(b+64*j);
    Sum s=add3(_mm512_loadu_si512(a+64*j),y,_mm512_loadu_si512(c+64*j));
    return {s.lo,s.hi,y};
}
Z4LM_INLINE V emit(Line a,Line b,Line c) {
    return decide({from_left(a.lo,b.lo),from_left(a.hi,b.hi),b.center},b,
                  {from_right(b.lo,c.lo),from_right(b.hi,c.hi),b.center});
}
template<int Width>
Z4LM_TARGET __attribute__((noinline,aligned(64))) inline void wide_row(
        const byte* a,const byte* b,const byte* c,byte* __restrict out) {
    constexpr int blocks=Width/512;
    Line prev=column(a,b,c,blocks-1),first=column(a,b,c,0),cur=first;
    #pragma GCC unroll 8
    for(int j=0;j<blocks-1;++j) {
        Line next=column(a,b,c,j+1);
        _mm512_storeu_si512(out+64*j,emit(prev,cur,next));
        prev=cur;cur=next;
    }
    _mm512_storeu_si512(out+64*(blocks-1),emit(prev,cur,first));
}
template<int Width>
inline void wide_step(const byte* p,byte* q,int h) {
    constexpr std::ptrdiff_t stride=Width/8;
    const byte *a=p+(h-1)*stride,*b=p;
    for(int y=1;y<h;y++) {
        const byte* c=b+stride;
        wide_row<Width>(a,b,c,q);
        a=b;b=c;q+=stride;
    }
    wide_row<Width>(a,b,p,q);
}
// Two generations per sweep. Save rows h-1 and 0 of generation one.
// Rotate three more rows of generation one through the rest of q.
// Write each generation-two row to p after its last source read.
template<int Width>
inline void wide_pair(byte* p,byte* q,int h) {
    constexpr std::ptrdiff_t stride=Width/8;
    byte* end=p+(h-1)*stride;
    byte *last=q,*first=q+stride,*ring=first+stride;
    wide_row<Width>(end-stride,end,p,last);
    wide_row<Width>(end,p,p+stride,first);
    byte *a=last,*b=first,*c=ring;
    for(int y=1;y<h-1;y++) {
        byte* d=p+(y-1)*stride;
        wide_row<Width>(d,d+stride,d+2*stride,c);
        wide_row<Width>(a,b,c,d);
        a=b;b=c;c+=stride;
        if(c==ring+3*stride)c=ring;
    }
    wide_row<Width>(a,b,last,end-stride);
    wide_row<Width>(b,last,first,end);
}
// Four generations in a single pass. Each stage's three-row ring cycles
// in the same order. Save four original rows before the final in-place
// writes, so the bottom edge sees the unmodified top edge. The six extra
// feed rows are halo work only and do not increase the useful cell count.
template<int Width>
inline void wide_four(byte* p,byte* q,int h) {
    constexpr std::ptrdiff_t s=Width/8;
    byte *r=q,*t=r+3*s,*u=t+3*s,*saved=u+3*s;
    __builtin_memcpy(saved,p,4*s);
    const byte *a=p+(h-4)*s,*b=a+s;
    int k=0;
    for(std::ptrdiff_t i=-2;i<std::ptrdiff_t(h)+4;++i) {
        const byte* c=(i<0)?p+(h+i)*s:(i<h?p+i*s:saved+(i-h)*s);
        const int x=(k+1)%3,z=(k+2)%3;
        wide_row<Width>(a,b,c,r+k*s);
        if(i>=0)wide_row<Width>(r+x*s,r+z*s,r+k*s,t+k*s);
        if(i>=2)wide_row<Width>(t+x*s,t+z*s,t+k*s,u+k*s);
        if(i>=4)wide_row<Width>(u+x*s,u+z*s,u+k*s,p+(i-4)*s);
        a=b;b=c;k=x;
    }
}
#undef Z4LM_INLINE
#undef Z4LM_TARGET
#undef Z4LM_T
} // detail

template<int Width=4096>
inline bool step(const byte* src,byte* dst,int height=512) noexcept {
    if(!detail::usable<Width>(src,dst,height))return false;
    if constexpr(Width>=8192)detail::wide_step<Width>(src,dst,height);
    else detail::kernel<Width>(src,dst,height);
    return true;
}
template<int Width=4096>
inline byte* direct(byte* p,byte* q,std::size_t generations,int height=512) noexcept {
    if(!detail::usable<Width>(p,q,height))return nullptr;
    if constexpr(Width>=8192) {
        if(height>=13)while(generations>=4) {
            detail::wide_four<Width>(p,q,height);
            generations-=4;
        }
        if(height>=5)while(generations>=2) {
            detail::wide_pair<Width>(p,q,height);
            generations-=2;
        }
    }
    for(std::size_t g=0;g<generations;++g) {
        if constexpr(Width>=8192)detail::wide_step<Width>(p,q,height);
        else detail::kernel<Width>(p,q,height);
        std::swap(p,q);
    }
    return p;
}
// Only for 4096 x 512. Both buffers are scratch. Only the returned board is
// in ordinary row order. Entry and exit use the other buffer, no extra heap.
inline byte* tiled(byte* p,byte* q,std::size_t generations) noexcept {
    if(!supports_tiles() || !detail::usable<4096>(p,q,512))return nullptr;
    if(!generations)return p;
    detail::convert<false>(p,q);
    for(std::size_t g=0;g<generations;++g) {
        detail::tile_step(q,p);
        std::swap(p,q);
    }
    detail::convert<true>(q,p);
    return p;
}
// Returns p after an even number of generations, q after an odd number,
// or nullptr for unsupported hardware or invalid pointers/height.
template<int Width=4096>
inline byte* evolve(byte* p,byte* q,std::size_t generations,int height=512) noexcept {
    if constexpr(Width==4096)
        if(height==512 && generations>=detail::tile_after && supports_tiles())
            return tiled(p,q,generations);
    return direct<Width>(p,q,generations,height);
}
} // zen4_life_max

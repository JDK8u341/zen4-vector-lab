// Conway B3/S23 on a packed 4096 x 512 torus. x=0 is bit 0 of byte 0.
// Compile with AVX2, AVX-512F/VL/BW/VBMI, GFNI, -mprefer-vector-width=256.
// Both buffers are scratch, each must have 262144 bytes. No padding needed.
#pragma once
#include <immintrin.h>
#include <cstdint>
#include <utility>
#include <cstddef>
namespace life256 {
using B=std::uint8_t;
inline constexpr int bytes=262144;
inline bool supported(){
    unsigned a,b,c,d;
    __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(1),"c"(0));
    if((c&0x18000000)!=0x18000000)return false;
    __asm__ volatile("xgetbv":"=a"(a),"=d"(d):"c"(0));
    if((a&0xe6)!=0xe6)return false;
    __asm__ volatile("cpuid":"=a"(a),"=b"(b),"=c"(c),"=d"(d):"a"(7),"c"(0));
    return (b&0xc0010020u)==0xc0010020u && (c&0x102)==0x102;
}
namespace detail {
#define L256 static inline __attribute__((always_inline))
#define L256_K inline __attribute__((noinline,aligned(64)))
using V=__m256i;
L256 V rd(const B*p){return _mm256_loadu_si256((const V*)p);}
L256 void wr(B*p,V x){_mm256_storeu_si256((V*)p,x);}
L256 void lanes(V *x){
    V a=_mm256_unpacklo_epi64(x[0],x[1]),b=_mm256_unpackhi_epi64(x[0],x[1]);
    V c=_mm256_unpacklo_epi64(x[2],x[3]),d=_mm256_unpackhi_epi64(x[2],x[3]);
    x[0]=_mm256_permute2x128_si256(a,c,0x20);x[1]=_mm256_permute2x128_si256(b,d,0x20);
    x[2]=_mm256_permute2x128_si256(a,c,0x31);x[3]=_mm256_permute2x128_si256(b,d,0x31);
}
template<int N> L256 void swap_axis(V *v){
    alignas(32) B low[32],high[32];
    #pragma GCC unroll 32
    for(int i=0;i<32;i++){low[i]=(i&~N)+((i&N)?32:0);high[i]=low[i]+N;}
    V l=rd(low),h=rd(high);
    #pragma GCC unroll 8
    for(int j=0;j<8;j++)if(!(j&N)){
        V a=v[j],b=v[j+N];
        v[j]=_mm256_permutex2var_epi8(a,l,b);
        v[j+N]=_mm256_permutex2var_epi8(a,h,b);
    }
}
L256 void tr8(V *v){swap_axis<1>(v);swap_axis<2>(v);swap_axis<4>(v);}
L256 V bits(V a){
    V r=_mm256_set_epi64x(0x08090a0b0c0d0e0f,0x0001020304050607,
                          0x08090a0b0c0d0e0f,0x0001020304050607);
    return _mm256_gf2p8affine_epi64_epi8(_mm256_set1_epi64x(0x8040201008040201ULL),_mm256_shuffle_epi8(a,r),0);
}
// Tile (x,y), bit j of lane k = physical cell (x+64*j,y+128*k).
// Transpose four independent 64x64 bit matrices. tr8 interchanges the
// vector and byte indices, bits exchanges bit and byte within a lane.
template<bool Inv> L256_K void convert(const B* __restrict src,B* __restrict dst){
    alignas(64) V tmp[64];
    for(int y=0;y<128;y++){
        for(int i=0;i<8;i++){
            V a[8];
            #pragma GCC unroll 2
            for(int j=0;j<8;j+=4){
                #pragma GCC unroll 4
                for(int k=0;k<4;k++)a[j+k]=rd(src+(Inv ? 2048*y+32*(8*i+j+k) : 512*(y+128*k)+8*(8*i+j)));
                if constexpr(!Inv)lanes(a+j);
            }
            tr8(a);
            #pragma GCC unroll 8
            for(int j=0;j<8;j++)tmp[8*j+i]=bits(a[j]);
        }
        for(int i=0;i<8;i++){
            V *v=tmp+8*i;
            tr8(v);
            #pragma GCC unroll 2
            for(int j=0;j<8;j+=4){
                if constexpr(Inv)lanes(v+j);
                #pragma GCC unroll 4
                for(int k=0;k<4;k++)wr(dst+(Inv ? 512*(y+128*k)+8*(8*i+j) : 2048*y+32*(8*i+j+k)),v[j+k]);
            }
        }
    }
}
struct Line {V l,h,m;};
#define LT _mm256_ternarylogic_epi32
template<int S> L256 Line sum(V a,V b,V c){
    V l=LT(a,b,c,0x96);
    V h=LT(a,b,c,0xe8);
    if constexpr(S==1)h=LT(c,b,l,0xd4);
    static_assert(S==0||S==1);
    return {l,h,b};
}
// Six LUTs per output after the 3-cell column has been counted.
L256 V decide(Line a,Line b,Line c){
    V p=LT(a.l,b.l,c.l,0x96),u=LT(a.l,b.l,c.l,0x7e);
    V q=LT(a.h,b.h,c.h,0x16),r=LT(a.h,c.h,p,0xe8);
    V j=LT(u,q,r,0xc1);
    return LT(b.m,p,j,0xa8);
}
#undef LT
template<int Edge,int I,int K> L256 V at(const B* row,int x){
    if constexpr(Edge==-1 && I==-1){
        V v=rd(row+127*2048+32*x);
        return _mm256_permutex_epi64(v,0x93);
    }else if constexpr(Edge==1 && I==K){
        V v=rd(row-(128-K)*2048+32*x);
        return _mm256_permutex_epi64(v,0x39);
    }else return rd(row+2048*I+32*x);
}
template<int E,int I,int K,int R,int S> L256 Line enter(const B* row,int x){
    Line c=sum<S>(at<E,I-1,K>(row,x),at<E,I,K>(row,x),at<E,I+1,K>(row,x));
    if constexpr(R<0){c.l=_mm256_rol_epi64(c.l,1);c.h=_mm256_rol_epi64(c.h,1);}
    if constexpr(R>0){c.l=_mm256_ror_epi64(c.l,1);c.h=_mm256_ror_epi64(c.h,1);}
    return c;
}
template<int E,int I,int K,int R,int S> L256 void step(const B* p,B* q,int x,Line& a,Line& b){
    Line c=enter<E,I,K,R,S>(p,R?0:x+1);
    wr(q+I*2048+32*x,decide(a,b,c));
    a=b;b=c;
}
template<int E,int K,int U,int S,int... I>
L256 void stripe(const B* __restrict p,B* __restrict q,std::integer_sequence<int,I...>){
    Line a[]={enter<E,I,K,-1,S>(p,63)...};
    Line b[]={enter<E,I,K,0,S>(p,0)...};
    static_assert(63%U==0);
    #pragma GCC unroll 1
    for(int x=0;x<63;x+=U){
        #pragma GCC unroll 21
        for(int d=0;d<U;d++)(step<E,I,K,0,S>(p,q,x+d,a[I],b[I]),...);
    }
    (step<E,I,K,1,S>(p,q,63,a[I],b[I]),...);
}
template<int K,int U,int S=0>
L256_K void sweep(const B* __restrict p,B* __restrict q){
    static_assert(126%K==0);
    stripe<-1,1,3,0>(p,q,std::make_integer_sequence<int,1>());
    for(int y=1;y<127;y+=K)
        stripe<0,K,U,S>(p+2048*y,q+2048*y,std::make_integer_sequence<int,K>());
    stripe<1,1,3,0>(p+2048*127,q+2048*127,std::make_integer_sequence<int,1>());
}
#undef L256_K
#undef L256
} // detail
using Kernel=void(*)(const B*,B*);
template<Kernel fn> inline B* run(B* a,B* b,int n){
    if(n<=0)return a;
    detail::convert<false>(a,b);
    for(int i=0;i<n;i++){fn(b,a);std::swap(a,b);}
    detail::convert<true>(b,a);
    return a;
}
// Call from an ISA-aware program. Returns a for even n, b for odd n.
// The caller's ordinary packed row layout is restored before returning.
inline B* evolve(B*a,B*b,int n){
    auto x=reinterpret_cast<std::uintptr_t>(a),y=reinterpret_cast<std::uintptr_t>(b);
    if(!a||!b||n<0||(x<y?y-x:x-y)<bytes||!supported())return nullptr;
    return run<detail::sweep<1,9,0>>(a,b,n);
}
} // life256

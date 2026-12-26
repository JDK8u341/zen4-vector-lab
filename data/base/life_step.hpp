// Conway's B3/S23. Packed bits, fully toroidal boundary conditions.
// x increases from low to high bit. Use separate input and output buffers.
// width is a positive multiple of 512 cells, height >= 3. No row padding.
// All buffer sizes are width/8 * height in bytes. Call supported() first.
#pragma once
#include "zen4_bytes.hpp"

namespace zenlife {
using B=zen4::byte;
inline bool supported(){
    if(!zen4::available())return false;
    unsigned a,b,c,d;zen4::detail::query(7,a,b,c,d);
    return (c&(1u<<6))!=0; // AVX512_VBMI2
}
#define ZL_ATTR __attribute__((target("avx2,avx512f,avx512bw,avx512vl,avx512vbmi2,avx512bitalg")))
#define ZL_INLINE static inline ZL_ATTR __attribute__((always_inline))
struct Ymm {
    using V=__m256i;
    ZL_INLINE V load(const B* p){return zen4::detail::read32(p);}
    ZL_INLINE void put(B* p,V x){_mm256_storeu_si256((V*)p,x);}
    template<int lut> ZL_INLINE V logic(V x,V y,V z){return _mm256_ternarylogic_epi32(x,y,z,lut);}
    ZL_INLINE V land(V a,V b){return _mm256_and_si256(a,b);}
    ZL_INLINE V left(V prev,V v){return _mm256_shldi_epi64(v,_mm256_alignr_epi64(v,prev,3),1);}
    ZL_INLINE V right(V v,V next){return _mm256_shrdi_epi64(v,_mm256_alignr_epi64(next,v,1),1);}
};
struct Zmm {
    using V=__m512i;
    ZL_INLINE V load(const B* p){return _mm512_loadu_si512(p);}
    ZL_INLINE void put(B* p,V x){_mm512_storeu_si512(p,x);}
    template<int lut> ZL_INLINE V logic(V x,V y,V z){return _mm512_ternarylogic_epi32(x,y,z,lut);}
    ZL_INLINE V land(V a,V b){return _mm512_and_si512(a,b);}
    ZL_INLINE V left(V prev,V v){return _mm512_shldi_epi64(v,_mm512_alignr_epi64(v,prev,7),1);}
    ZL_INLINE V right(V v,V next){return _mm512_shrdi_epi64(v,_mm512_alignr_epi64(next,v,1),1);}
};
struct Split:Zmm {
    ZL_INLINE V load(const B* p){return zen4::detail::split64(p);}
};
template<class T,bool Columns> struct Rule {
    using V=typename T::V;
    struct Pair{V low,high;};
    struct Triple{V a,b,c;};
    // Two bit planes encode a count from zero to three.
    ZL_INLINE Pair sum(V a,V b,V c){
        return {T::template logic<0x96>(a,b,c),T::template logic<0xe8>(a,b,c)};
    }
    ZL_INLINE Triple read(const B* north,const B* row,const B* south,std::size_t j){
        V a=T::load(north+j),b=T::load(row+j),c=T::load(south+j);
        if constexpr(Columns){
            Pair count=sum(a,b,c);
            return {count.low,count.high,b};
        }else return {a,b,c};
    }
    ZL_INLINE V update(Triple l,Triple m,Triple r){
        Pair a,b,c;V center;
        if constexpr(Columns){
            // Shift two column-sum planes instead of all three rows.
            a={T::left(l.a,m.a),T::left(l.b,m.b)};
            b={m.a,m.b};
            c={T::right(m.a,r.a),T::right(m.b,r.b)};
            center=m.c;
        }else{
            a=sum(T::left(l.a,m.a),m.a,T::right(m.a,r.a));
            b=sum(T::left(l.b,m.b),m.b,T::right(m.b,r.b));
            c=sum(T::left(l.c,m.c),m.c,T::right(m.c,r.c));
            center=m.b;
        }
        Pair lo=sum(a.low,b.low,c.low),hi=sum(a.high,b.high,c.high);
        // The total includes the center. Next = total==3 || (center && total==4).
        // total = lo.low + 2*(hi.low + lo.high + 2*hi.high).
        V one=T::template logic<0x14>(hi.low,lo.high,hi.high);
        V two=T::template logic<0x42>(hi.low,lo.high,hi.high);
        return T::template logic<0xca>(lo.low,one,T::land(center,two));
    }
    ZL_ATTR __attribute__((noinline,aligned(64))) static void step(const B* __restrict p,B* __restrict q,
                                                std::size_t width,std::size_t height){
        const std::size_t stride=width/8, v=sizeof(V);
        for(std::size_t y=0;y<height;y++){
            const B *north=p+(y?y-1:height-1)*stride, *row=p+y*stride;
            const B *south=p+(y+1==height?0:y+1)*stride;
            auto prev=read(north,row,south,stride-v);
            auto cur=read(north,row,south,0);
            for(std::size_t j=0;j<stride;j+=v){
                auto next=read(north,row,south,j+v==stride?0:j+v);
                T::put(q+y*stride+j,update(prev,cur,next));
                prev=cur;cur=next;
            }
        }
    }
};
#undef ZL_ATTR
#undef ZL_INLINE
} // zenlife

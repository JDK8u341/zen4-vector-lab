#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <immintrin.h>
#include <cstdint>
#include <cstring>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <algorithm>
#include "stage.hpp"
#include "zen4_life_max.hpp"
#include "golx/rules/rule_compiler.hpp"

using u64=uint64_t;
using u32=uint32_t;
using u8=uint8_t;
static void check(bool x,const char* what){
    if(!x){std::fprintf(stderr,"FAIL %s\n",what);std::exit(2);}
}
static void pin(int cpu){
    check(SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu)!=0,"affinity");
}
static double now(){LARGE_INTEGER t,hz;QueryPerformanceFrequency(&hz);QueryPerformanceCounter(&t);return double(t.QuadPart)/hz.QuadPart;}
static std::mt19937_64 rng(8745);
struct alignas(64) Batch{u64 w[64*8];};
static void scalar(const Batch& b,Batch& out) {
    out={};
    for(int l=0;l<8;l++)for(int y=0;y<64;y++)for(int x=0;x<64;x++){
        int n=0;
        for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++){
            if((i||j)&&unsigned(x+i)<64&&unsigned(y+j)<64)
                n+=int((b.w[(y+j)*8+l]>>(x+i))&1);
        }
        if(n==3||(n==2&&((b.w[y*8+l]>>x)&1)))out.w[y*8+l]|=1ULL<<x;
    }
}
static void batch_test(){
    golx::CompiledRule rule(golx::parse_rule("B3/S23"));
    Batch a{},b,c,d,e;
    alignas(64) u64 pool[1100];
    for(int k=0;k<512;k++)for(int i=0;i<9;i++)
        if((k>>i)&1) a.w[(3+8*((k/8)%8)+i/3)*8+k/64]|=1ULL<<(3+8*(k%8)+i%3);
    for(int g=0;g<=257;g++){
        if(g==1)for(auto& v:a.w)v=rng();
        scalar(a,b);
        gol::b3s23_step_8x64_avx512(a.w,c.w);
        six::b3s23_step_8x64_avx512(a.w,d.w);
        rule.step_8x64_avx512(a.w,e.w);
        check(!memcmp(&b,&c,sizeof b),"Stage A original");
        check(!memcmp(&b,&d,sizeof b),"Stage A six");
        check(!memcmp(&b,&e,sizeof b),"CompiledRule");
        for(int off:{0,1,-1,9,-9,512,-512}){
            u64* in=pool+17+std::max(0,-off);
            memcpy(in,a.w,sizeof a);
            rule.step_8x64_avx512(in,in+off);
            check(!memcmp(&b,in+off,sizeof b),"overlap/unaligned");
        }
        a=b;
    }
}
constexpr int X=4096,Y=512,R=X/32,T=Y/32,N=R*Y;
struct alignas(4096) Field{u32 v[N];};
static Field input,fa,fb,expect;
static u64 halo(const u32* row,int x,int l,int r){
    return (row[l*32]>>31)|(u64(row[x*32])<<1)|(u64(row[r*32]&1)<<33);
}
// Dense periodic adapter for the original FixedKernels::tile32.
// Two buffers only. Count both conversions and all neighbor/halo work.
static u32* tiles(u32* a,u32* b,int steps){
    for(int y=0;y<Y;y++)for(int x=0;x<R;x++)
        b[((y/32)*R+x)*32+(y%32)]=a[y*R+x];
    auto step=golx::detail::life_avx512.tile32;
    for(int g=0;g<steps;g++){
        for(int y=0;y<T;y++){
            auto row=b+y*R*32;
            auto top=b+((y+T-1)%T)*R*32+31;
            auto bot=b+((y+1)%T)*R*32;
            for(int x=0;x<R;x++){
                const int l=(x+R-1)%R,r=(x+1)%R;
                step(row+l*32,row+x*32,row+r*32,halo(top,x,l,r),halo(bot,x,l,r),a+(y*R+x)*32);
            }
        }
        std::swap(a,b);
    }
    for(int y=0;y<Y;y++)for(int x=0;x<R;x++)
        a[y*R+x]=b[((y/32)*R+x)*32+(y%32)];
    return a;
}
static void torus_scalar(){
    expect={};
    auto get=[](int x,int y){x=(x+X)%X;y=(y+Y)%Y;return int((input.v[y*R+x/32]>>(x%32))&1);};
    for(int y=0;y<Y;y++)for(int x=0;x<X;x++){
        int n=0;
        for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)if(i||j)n+=get(x+i,y+j);
        if(n==3||(n==2&&get(x,y)))expect.v[y*R+x/32]|=u32(1)<<(x%32);
    }
}
static double fieldrun(int mode,int gens,bool save){
    fa=input;
    double t=now();
    const void* p=mode==0?(void*)tiles(fa.v,fb.v,gens):
       (void*)zen4_life_max::evolve<X>((u8*)fa.v,(u8*)fb.v,gens,Y);
    _mm_mfence();
    double dt=now()-t;
    check(p!=nullptr,"evolve");
    if(save)memcpy(expect.v,p,sizeof expect);
    else check(!memcmp(expect.v,p,sizeof expect),"full torus");
    return double(X)*Y*gens*1e-9/dt;
}
static void torus_test(){
    for(auto& v:input.v)v=u32(rng());
    torus_scalar();
    fieldrun(0,1,false);fieldrun(1,1,false);
    for(int gen:{2,3,31,32,33,63,64,65,256}){
        fieldrun(0,gen,true);fieldrun(1,gen,false);
    }
}
static void bench(int cpu){
    pin(cpu);
    Batch a,b,base,ref;
    constexpr int steps=16384;
    using Fn=void(*)(const u64*,u64*);
    Fn functions[]={gol::b3s23_step_8x64_avx512,six::b3s23_step_8x64_avx512};
    for(int k=-4;k<48;k++){
        for(auto& v:base.w)v=rng();
        double s[2];
        for(int pos=0;pos<2;pos++){
            int m=(pos+k+4)&1;
            auto fn=functions[m];
            a=base;
            double t=now();
            for(int i=0;i<steps;i+=2){fn(a.w,b.w);fn(b.w,a.w);}
            _mm_mfence();
            s[m]=double(steps)*32768*1e-9/(now()-t);
            if(pos==0)ref=a;else check(!memcmp(&ref,&a,sizeof a),"final batch");
        }
        if(k>=0)std::printf("stage,%d,%d,%d,%d,%.6f,%.6f\n",cpu,k,k%2,steps,s[0],s[1]);
    }
    for(int k=-2;k<16;k++)for(int gens:{32,256}){
        for(auto& v:input.v)v=u32(rng());
        double s[2];
        for(int pos=0;pos<2;pos++){
            int m=(pos+k+2)&1;
            s[m]=fieldrun(m,gens,pos==0);
        }
        if(k>=0)std::printf("torus,%d,%d,%d,%d,%.6f,%.6f\n",cpu,k,k%2,gens,s[0],s[1]);
    }
    std::fflush(stdout);
}
int main(int argc,char**){
    check(zen4_life_max::supports_tiles(),"requires Zen 4 features");
    pin(4);batch_test();torus_test();
    std::fprintf(stderr,"OK scalar, 512 neighborhoods, 257 steps, overlapping/unaligned, torus\n");
    if(argc==1){
        std::puts("test,cpu,block,first,gens,original,challenger");
        for(int cpu:{4,8,12})bench(cpu);
    }
}

// Windows x64. Build with GCC or Clang, without -march=native or global AVX flags.
// g++ -O3 -mtune=znver4 -mxsave -fno-unroll-loops -std=c++17 duel.cpp -o duel.exe
// duel.exe [logical CPU] [rounds, multiple of 6] [csv path] [scale]
// Each row in the CSV is a timed sample. Ratios use same-round pairs.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <immintrin.h>
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>
#include <cpuid.h>

using byte_t = unsigned char;
using kernel = void (*)(const byte_t*, byte_t*, size_t, size_t);
constexpr size_t KiB=1024, MiB=1024*KiB;
#define TARGET2 __attribute__((noinline, aligned(64), target("avx2")))
#define TARGET5 __attribute__((noinline, aligned(64), target("avx2,avx512f,avx512bw,avx512vl,avx512bitalg,avx512vbmi")))
#define BARRIER() __asm__ volatile("" ::: "memory")
#define PARAMS const byte_t* __restrict src, byte_t* __restrict dst, size_t n, size_t reps

// All 3 loops load one byte and store one byte per cell. Four vectors per step.
#define LOOKUP(j) do { \
    const __m256i x = _mm256_load_si256(in+i+j); \
    const __m256i lo = _mm256_and_si256(x, mask); \
    const __m256i hi = _mm256_and_si256(_mm256_srli_epi16(x,4),mask); \
    _mm256_store_si256(out+i+j,_mm256_add_epi8(_mm256_shuffle_epi8(lut,lo), \
                                               _mm256_shuffle_epi8(lut,hi))); \
} while (0)
extern "C" TARGET2 void lookup_avx2(PARAMS) {
    const auto* in = (const __m256i*)src;
    auto* out = (__m256i*)dst;
    const __m256i mask = _mm256_set1_epi8(15);
    const __m256i lut = _mm256_broadcastsi128_si256(
        _mm_setr_epi8(0,1,1,2,1,2,2,3,1,2,2,3,2,3,3,4));
    for(size_t r=0;r<reps;r++){
        for(size_t i=0;i<n/32;i+=4) {
            LOOKUP(0); LOOKUP(1); LOOKUP(2); LOOKUP(3);
        }
        BARRIER(); // preserve every pass, even when input is unchanged
    }
}
#undef LOOKUP
#define POP_BYTES(NAME,V,P) \
extern "C" TARGET5 void NAME(PARAMS) { \
    const auto* in = (const V*)src; auto* out = (V*)dst; \
    for(size_t r=0;r<reps;r++){ \
        for(size_t i=0;i<n/sizeof(V);i+=4) { \
            out[i+0] = P##_popcnt_epi8(in[i+0]); \
            out[i+1] = P##_popcnt_epi8(in[i+1]); \
            out[i+2] = P##_popcnt_epi8(in[i+2]); \
            out[i+3] = P##_popcnt_epi8(in[i+3]); \
        } \
        BARRIER(); \
    } \
}
POP_BYTES(pop_ymm,__m256i,_mm256)
POP_BYTES(pop_zmm,__m512i,_mm512)

// B3/S23 with 8 pre-aligned neighbour bitplanes and a current-state plane.
// Each bit is an independent cell. No spatial shifts or boundary handling.
// c0,c1,c2 and extra are the four carries worth 2 each. Exactly one
// carry is needed, and the low bit or current state must be set.
#define LIFE(NAME,V,P,VWIDTH) \
extern "C" TARGET5 void NAME(PARAMS) { \
    const auto* x = (const V*)src; auto* out = (V*)dst; \
    const size_t pitch=(n+64)/sizeof(V); \
    for(size_t r=0;r<reps;r++){ \
        for(size_t i=0;i<n/sizeof(V);i++) { \
            const V a=x[i], b=x[i+pitch], c=x[i+2*pitch]; \
            const V d=x[i+3*pitch], e=x[i+4*pitch], f=x[i+5*pitch]; \
            const V g=x[i+6*pitch], h=x[i+7*pitch], center=x[i+8*pitch]; \
            const V s0=P##_ternarylogic_epi32(a,b,c,0x96); \
            const V c0=P##_ternarylogic_epi32(a,b,c,0xe8); \
            const V s1=P##_ternarylogic_epi32(d,e,f,0x96); \
            const V c1=P##_ternarylogic_epi32(d,e,f,0xe8); \
            const V s2=P##_xor_si##VWIDTH(g,h); \
            const V c2=P##_and_si##VWIDTH(g,h); \
            const V low=P##_ternarylogic_epi32(s0,s1,s2,0x96); \
            const V extra=P##_ternarylogic_epi32(s0,s1,s2,0xe8); \
            const V top=P##_ternarylogic_epi32(c0,c1,c2,0xe8); \
            const V mid=P##_xor_si##VWIDTH(P##_ternarylogic_epi32(c0,c1,c2,0x96),extra); \
            out[i]=P##_and_si##VWIDTH(P##_andnot_si##VWIDTH(top,mid),P##_or_si##VWIDTH(low,center)); \
        } \
        BARRIER(); \
    } \
}
LIFE(life_ymm,__m256i,_mm256,256)
LIFE(life_zmm,__m512i,_mm512,512)

// Isolate register throughput using 12 independent chains, 4 instructions per
// chain per iteration. The 32-entry byte table is repeated in both ZMM halves.
// No memory operands in the timed inner loops. Byte count here means work,
// not bus traffic. VPOPCNTB converges to 0/1 but every instruction executes.
alignas(64) static byte_t table32[64];
#define CHAIN(OP) OP(0) OP(1) OP(2) OP(3) OP(4) OP(5) OP(6) OP(7) OP(8) OP(9) OP(10) OP(11)
#define PC(j) "vpopcntb %" #j ", %" #j "\n\t"
#define PB(j) "vpermb %12, %" #j ", %" #j "\n\t"
#define REG_KERNEL(NAME,V,OP) \
extern "C" TARGET5 void NAME(PARAMS) { \
    const auto* x = (const V*)src; auto* out = (V*)dst; \
    V a=x[0],b=x[1],c=x[2],d=x[3],e=x[4],f=x[5]; \
    V g=x[6],h=x[7],i=x[8],j=x[9],k=x[10],l=x[11]; \
    const V tab=*(const V*)table32; \
    for(size_t r=0;r<reps;r++) { \
        __asm__ volatile(CHAIN(OP) CHAIN(OP) CHAIN(OP) CHAIN(OP) \
            : "+v"(a),"+v"(b),"+v"(c),"+v"(d),"+v"(e),"+v"(f), \
              "+v"(g),"+v"(h),"+v"(i),"+v"(j),"+v"(k),"+v"(l) : "v"(tab)); \
    } \
    out[0]=a; out[1]=b; out[2]=c; out[3]=d; out[4]=e; out[5]=f; \
    out[6]=g; out[7]=h; out[8]=i; out[9]=j; out[10]=k; out[11]=l; \
    (void)n; \
}
REG_KERNEL(reg_pop_ymm,__m256i,PC)
REG_KERNEL(reg_pop_zmm,__m512i,PC)
REG_KERNEL(reg_perm_ymm,__m256i,PB)
REG_KERNEL(reg_perm_zmm,__m512i,PB)

enum Task { POP, BITS, REGPOP, REGPERM };
struct Test {
    Task task;
    const char* name;
    size_t n, target;
    kernel fn[3]; // YMM, ZMM, optional AVX2
    size_t offset=0; // extra bytes beyond the 64 MiB src-to-dst distance
    int count() const { return fn[2] ? 3 : 2; }
    size_t step(int v) const { return task>=REGPOP ? 48u*(v==0?32:64) : n; }
    size_t outsize(int v) const { return task>=REGPOP ? step(v)/4 : n; }
};
static const Test cases[]={
    {POP,"byte_8KiB",8*KiB,384*MiB,{pop_ymm,pop_zmm,lookup_avx2},0},
    {POP,"byte_8KiB+64",8*KiB,384*MiB,{pop_ymm,pop_zmm,lookup_avx2},64},
    {POP,"byte_8KiB+192",8*KiB,384*MiB,{pop_ymm,pop_zmm,lookup_avx2},192},
    {POP,"byte_8KiB+2048",8*KiB,384*MiB,{pop_ymm,pop_zmm,lookup_avx2},2048},
    {POP,"byte_256KiB",256*KiB,192*MiB,{pop_ymm,pop_zmm,lookup_avx2},0},
    {POP,"byte_256KiB+64",256*KiB,192*MiB,{pop_ymm,pop_zmm,lookup_avx2},64},
    {POP,"byte_256KiB+192",256*KiB,192*MiB,{pop_ymm,pop_zmm,lookup_avx2},192},
    {POP,"byte_256KiB+2048",256*KiB,192*MiB,{pop_ymm,pop_zmm,lookup_avx2},2048},
    {POP,"byte_4MiB",4*MiB,96*MiB,{pop_ymm,pop_zmm,lookup_avx2}},
    {POP,"byte_64MiB",64*MiB,64*MiB,{pop_ymm,pop_zmm,lookup_avx2}},
    {BITS,"life_bits",2*KiB,48*MiB,{life_ymm,life_zmm,nullptr}},
    {REGPOP,"reg_pop",0,1536*MiB,{reg_pop_ymm,reg_pop_zmm,nullptr}},
    {REGPERM,"reg_perm32",0,768*MiB,{reg_perm_ymm,reg_perm_zmm,nullptr}}
};
static byte_t *src,*dst;
static double freq;
static long long now() {
    LARGE_INTEGER v; QueryPerformanceCounter(&v); return v.QuadPart;
}
static int pc8(unsigned x) {
    int s=0;
    for(int b=0;b<8;b++) s+=(x>>b)&1;
    return s;
}
static byte_t rule(const byte_t* p, size_t stride) {
    int z=0;
    for(int b=0;b<8;b++){
        int sum=0;
        for(int k=0;k<8;k++) sum+=(p[k*stride]>>b)&1;
        bool live=(p[8*stride]>>b)&1;
        z|=(sum==3 || (sum==2 && live))<<b;
    }
    return (byte_t)z;
}
static bool verify(const Test& t) {
    for(int v=0;v<t.count();v++){
        size_t len=t.outsize(v);
        memset(dst,0x55,len+64);
        size_t nr=t.task>=REGPOP ? 3 : 1;
        t.fn[v](src,dst,t.n,nr);
        for(size_t i=0;i<len;i++){
            byte_t exp=src[i];
            if(t.task==POP) exp=pc8(exp);
            else if(t.task==BITS) exp=rule(src+i,t.n+64);
            else for(size_t q=0;q<nr*4;q++)
                exp=(t.task==REGPOP) ? pc8(exp) : table32[exp&31];
            if(exp!=dst[i]){
                fprintf(stderr,"Mismatch %s variant %d at %llu: got %u expected %u\n",
                    t.name,v,(unsigned long long)i,(unsigned)dst[i],(unsigned)exp);
                return false;
            }
        }
        for(size_t i=len;i<len+64;i++) if(dst[i]!=0x55) return false;
    }
    return true;
}
static double quant(std::vector<double> x,double p=.5) {
    std::sort(x.begin(),x.end());
    const double f=(x.size()-1)*p;
    const size_t i=size_t(f);
    return x[i]+(f-i)*(x[std::min(i+1,x.size()-1)]-x[i]);
}

static const char* names[]={"YMM","ZMM","AVX2"};
struct Results {
    std::vector<double> speed[3],ratio,baseline;
    std::array<int,6> order={0,1,2,3,4,5};
};
// Run one paired round at a time. Interleave test cases to avoid confounding
// array sizes and page offsets with slow changes in background CPU activity.
static void runround(const Test& t,Results& s,int cpu,int r,int scale,FILE* csv,std::mt19937& rng) {
    const int count=t.count();
    const int orders[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,1,0},{2,0,1}};
    if(r%6==0) std::shuffle(s.order.begin(),s.order.end(),rng);
    int choice=s.order[r%6];
    for(int k=0;k<count;k++){
        int v=count==3 ? orders[choice][k] : ((choice+k)&1);
        const size_t reps=t.target*scale/t.step(v), bytes=t.step(v)*reps;
        t.fn[v](src,dst,t.n,std::max<size_t>(1,reps/32));
        BARRIER();
        long long begin=now();
        t.fn[v](src,dst,t.n,reps);
        long long end=now();
        BARRIER();
        double sec=double(end-begin)/freq;
        double gs=(bytes*(t.task==BITS ? 8.0 : 1.0))/sec/1e9;
        s.speed[v].push_back(gs);
        fprintf(csv,"%d,%s,%d,%d,%s,%llu,%llu,%llu,%llu,%.9f,%.7f\n",
            cpu,t.name,r+1,k+1,names[v],(unsigned long long)t.n,
            (unsigned long long)t.offset,(unsigned long long)reps,
            (unsigned long long)bytes,sec,gs);
    }
    s.ratio.push_back(s.speed[1].back()/s.speed[0].back());
    if(count==3) s.baseline.push_back(s.speed[1].back()/s.speed[2].back());
}
static void report(const Test& t,const Results& s){
    int won=0;
    for(double x:s.ratio) won+=(x>1);
    printf("%-17s YMM=%8.2f ZMM=%8.2f   Z/Y=%.4f  IQR=[%.4f,%.4f]  wins=%2d/%d",
        t.name,quant(s.speed[0]),quant(s.speed[1]),quant(s.ratio),quant(s.ratio,.25),
        quant(s.ratio,.75),won,int(s.ratio.size()));
    if(t.count()==3) printf("   AVX2=%7.2f Z/A=%.3f",quant(s.speed[2]),quant(s.baseline));
    puts(""); fflush(stdout);
}
int main(int argc,char** argv) {
    int cpu=argc>1?atoi(argv[1]):4;
    int rounds=argc>2?atoi(argv[2]):30;
    int scale=argc>4?atoi(argv[4]):1;
    if(cpu<0 || cpu>=64 || rounds<6 || rounds%6 || scale<1 || scale>32){
        fprintf(stderr,"Usage: duel.exe [cpu 0..63] [rounds multiple of 6] [csv path] [scale 1..32]\n");
        return 1;
    }
    unsigned a,b,c,d; __cpuid_count(1,0,a,b,c,d);
    if(!(c&(1u<<27)) || (_xgetbv(0)&0xe6)!=0xe6) {
        fprintf(stderr,"Missing AVX-512 OS support\n"); return 1;
    }
    __cpuid_count(7,0,a,b,c,d);
    constexpr unsigned needB=(1u<<5)|(1u<<16)|(1u<<30)|(1u<<31), needC=(1u<<1)|(1u<<12);
    if((b&needB)!=needB || (c&needC)!=needC) {
        fprintf(stderr,"Need AVX2, AVX512F/BW/VL/BITALG/VBMI\n"); return 1;
    }
    if(!SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu)) {
        fprintf(stderr,"Cannot pin thread to CPU %d\n",cpu); return 1;
    }
    LARGE_INTEGER q; QueryPerformanceFrequency(&q); freq=double(q.QuadPart);
    printf("Compiler %s, CPU %lu, CPUID.7 EBX=%08x ECX=%08x, QPC %.0f Hz\n",
        __VERSION__,GetCurrentProcessorNumber(),b,c,freq);
    // Both arrays are 64-byte aligned. Vary only the relative page offset.
    auto* base=(byte_t*)VirtualAlloc(nullptr,128*MiB+4096,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!base) return 1;
    src=base; dst=base+64*MiB;
    std::mt19937 rand32(0x512256);
    for(size_t i=0;i<64*MiB;i+=4){
        uint32_t val=rand32(); memcpy(src+i,&val,4);
    }
    for(int j=0;j<64;j++) table32[j]=(5*j+3)&31;
    for(int j=0;j<256;j++) src[j]=byte_t(j);
    for(const Test& t: cases){
        dst=base+64*MiB+t.offset;
        if(!verify(t)) return 2;
    }
    // Also check all 512 neighbourhoods for both bit-sliced variants.
    for(const Test& t: cases) if(t.task==BITS){
        for(int j=0;j<512;j++)
            for(int k=0;k<9;k++) src[k*(t.n+64)+j]=(j&(1<<k))?255:0;
        if(!verify(t)) return 2;
    }
    // Restore deterministic random data for measurement.
    rand32.seed(0x512256);
    for(size_t i=0;i<64*MiB;i+=4){
        uint32_t val=rand32(); memcpy(src+i,&val,4);
    }
    FILE* f=fopen(argc>3?argv[3]:"samples.csv","wb");
    if(!f){perror("open CSV"); return 1;}
    fprintf(f,"cpu,test,round,position,variant,bytes_per_plane_or_array,offset_bytes,passes,processed_bytes,seconds,giga_units_per_s\n");
    puts("Correctness passed. Gcells/s for byte and life tests, GByte-ops/s for register tests.");
    fflush(stdout);
    auto begin=now();
    while((now()-begin)/freq<0.25) pop_zmm(src,dst,8*KiB,1024);
    constexpr int N=int(sizeof(cases)/sizeof(cases[0]));
    Results results[N];
    std::mt19937 rng(0x8745);
    std::array<int,N> sequence;
    for(int i=0;i<N;i++) sequence[i]=i;
    for(int r=0;r<rounds;r++){
        std::shuffle(sequence.begin(),sequence.end(),rng);
        for(int i:sequence){
            dst=base+64*MiB+cases[i].offset;
            runround(cases[i],results[i],cpu,r,scale,f,rng);
        }
        fflush(f);
    }
    for(int i=0;i<N;i++) report(cases[i],results[i]);
    fclose(f); VirtualFree(base,0,MEM_RELEASE);
    return 0;
}

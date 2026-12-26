// Within-process controls using exclusively anonymous buffers owned by this test.
// No addresses are logged. Map views are used one at a time, with warmup.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <immintrin.h>
#include <algorithm>
#include <array>
#include <vector>
#include <random>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cpuid.h>
using B=unsigned char;
using Fn=void(*)(const B*,B*,size_t,size_t);
extern "C" void y_copy(const B*,B*,size_t,size_t);
extern "C" void z_copy(const B*,B*,size_t,size_t);
extern "C" void tiny_zz(const B*,B*,size_t,size_t);
constexpr size_t P=4096,N=128,space=(N+16)*P;
static long long now(){LARGE_INTEGER q;QueryPerformanceCounter(&q);return q.QuadPart;}
static void check(bool ok){if(!ok){fprintf(stderr,"API or consistency check failed (%lu)\n",GetLastError());exit(1);}}
static void touch(B*base,const std::vector<int>& order,int value){
    for(auto i:order)memset(base+i*P,value,P);
    _mm_mfence();
}
int main(int argc,char**argv){
    if(argc!=4)return 2;
    int cpu=atoi(argv[1]),seed=atoi(argv[2]);
    if(cpu<0||cpu>63)return 3;
    check(SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu)!=0);
    unsigned a,b,c,d;__cpuid_count(1,0,a,b,c,d);
    check((c&(1u<<27)) && (_xgetbv(0)&0xe6)==0xe6);
    __cpuid_count(7,0,a,b,c,d);check((b&(1u<<16))&&(b&(1u<<5)));
    LARGE_INTEGER hz;QueryPerformanceFrequency(&hz);
    SYSTEM_INFO si;GetSystemInfo(&si);check(si.dwPageSize==P);
    auto*f=fopen(argv[3],"wb");check(f!=nullptr);
    fprintf(f,"cpu,seed,experiment,stage,sample,round,y64_ticks,z64_ticks,z0_ticks,fixed0_ticks,qpc_hz\n");
    std::mt19937 rng(seed);
    std::vector<int> asc;for(int i=0;i<int(N);i++)asc.push_back(i);
    auto rnd=asc;std::shuffle(rnd.begin(),rnd.end(),rng);
    auto* source=(B*)VirtualAlloc(nullptr,65536,MEM_COMMIT|MEM_RESERVE,PAGE_READWRITE);
    check(source!=nullptr);
    for(int i=0;i<65536;i++)source[i]=B(rng());
    auto* src=source+1024;
    size_t work=4*1024*1024;
    const Fn kernels[4]={y_copy,z_copy,z_copy,tiny_zz};
    auto profile=[&](const char* exp,const char* stage,B*dest){
        auto ids=asc;
        for(int round=1;round<=6;round++){
            std::shuffle(ids.begin(),ids.end(),rng);
            for(int i:ids){
                long long t[4]={};
                std::array<int,4> which{0,1,2,3};
                std::shuffle(which.begin(),which.end(),rng);
                for(int j:which){
                    auto* dst=dest+i*P+1024+(j<2?64:0);
                    auto fn=kernels[j];
                    fn(src,dst,2048,256);_mm_mfence();
                    auto before=now();fn(src,dst,2048,work/2048);_mm_mfence();
                    t[j]=now()-before;
                    check(t[j]>0);
                    if(j<3)check(!memcmp(dst,src,2048));
                    else check(dst[0]==0x5a && dst[63]==0x5a);
                }
                fprintf(f,"%d,%d,%s,%s,%d,%d,%lld,%lld,%lld,%lld,%lld\n",
                    cpu,seed,exp,stage,i,round,t[0],t[1],t[2],t[3],hz.QuadPart);
            }
        }
        fflush(f);
    };
    // One backing allocation at three independent mapped addresses. Source stays put.
    HANDLE mapping=CreateFileMappingW(INVALID_HANDLE_VALUE,nullptr,PAGE_READWRITE,0,DWORD(space),nullptr);
    check(mapping!=nullptr);
    B* views[3];
    for(auto&v:views){
        v=(B*)MapViewOfFile(mapping,FILE_MAP_READ|FILE_MAP_WRITE,0,0,space);
        check(v!=nullptr);
    }
    touch(views[0],asc,137);
    for(int i=0;i<int(N);i++)check(views[1][i*P]==137 && views[2][i*P]==137);
    auto t0=now();
    while(now()-t0<hz.QuadPart/5)y_copy(src,views[0],2048,2048);
    profile("shared","A",views[0]);
    profile("shared","repeat",views[0]);
    profile("shared","B",views[1]);
    profile("shared","C",views[2]);
    profile("shared","again",views[0]);
    for(auto v:views)check(UnmapViewOfFile(v)!=0);
    check(CloseHandle(mapping)!=0);
    // Fixed virtual addresses. Only the storage of our own destination is renewed.
    B* dst=(B*)VirtualAlloc(nullptr,space,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    check(dst!=nullptr);
    touch(dst,asc,137);
    profile("private","original",dst);
    profile("private","repeat",dst);
    touch(dst,rnd,231);
    profile("private","rewrite",dst);
    for(int trial=0;trial<3;trial++){
        check(VirtualFree(dst,space,MEM_DECOMMIT)!=0);
        check(VirtualAlloc(dst,space,MEM_COMMIT,PAGE_READWRITE)==dst);
        std::shuffle(rnd.begin(),rnd.end(),rng);
        touch(dst,rnd,137);
        profile("private",trial==0?"renew1":(trial==1?"renew2":"renew3"),dst);
    }
    check(VirtualFree(dst,0,MEM_RELEASE)!=0);
    check(VirtualFree(source,0,MEM_RELEASE)!=0);
    fclose(f);
    printf("Layout run %d verified, %u destination slots, 11 stages, %.2f s\n",seed,unsigned(N),double(now()-t0)/hz.QuadPart);
    return 0;
}

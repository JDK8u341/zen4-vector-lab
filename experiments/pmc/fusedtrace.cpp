// Capture the same high-level example in time-marked uProf windows.
#define main full_checks
#include "fusion.cpp"
#undef main
static double freq;
static __attribute__((noinline)) void marker(unsigned ms){
    u64 x=UINT64_C(132456798345);
    long long t=tick();
    do{
        asm volatile("mov $2048,%%r11d\n\t"
        ".p2align 6\n\t"
        "1:\n\t.rept 32\n\t"
        "imul $3,%0,%0\n\t"
        ".endr\n\tdec %%r11d\n\tjnz 1b\n\t":"+r"(x)::"r11","cc");
    }while(1e3*(tick()-t)<ms*freq);
    check2=x;
}

#include <cstring>
int main(int argc,char**argv){
    if(argc!=4||!supported())return 2;
    int cpu=std::atoi(argv[1]);
    if(cpu<0||cpu>15||!SetThreadAffinityMask(GetCurrentThread(),1ull<<cpu))return 4;
    if(!SetThreadPriority(GetCurrentThread(),THREAD_PRIORITY_ABOVE_NORMAL))return 5;
    LARGE_INTEGER f;QueryPerformanceFrequency(&f);freq=f.QuadPart;
    const auto maxKib=std::atoi(argv[2]);if(maxKib<4096||maxKib>65536)return 2;
    size_t bytes=(maxKib+1024ull)*1024;
    auto buf=(bytes_t*)VirtualAlloc(nullptr,bytes,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!buf)return 6;
    for(size_t i=0;i<bytes/8;i++)((u64*)buf)[i]=i*0x9e3779b97f4a7c15ull^(i>>7);
    FILE* plan=std::fopen(argv[3],"r");if(!plan)return 7;
    fp volatile call[4]={direct,shifted,fused256,fused512};
    std::puts("PHASE,j,label,cpu,line,kib,fn,d,mark,begin,end,passes,sum,pc");
    auto epoch=tick();
    const double to_ms=1.e3/freq;
    char name[80],label[112];int line,d,ms,kib,z,j=0;
    while((z=std::fscanf(plan,"%111s%d%d%79s%d%d",label,&kib,&line,name,&d,&ms))==6){
        if(kib>maxKib||kib<4096||line<0||line>128||d<0||d>63||ms<90||ms>1500)return 8;
        auto p=buf+line*64+d;
        size_t n=(size_t)kib*1024+512;
        const auto mode=name[strlen(name)-1]-'0';
        if(mode<0||mode>3)return 9;
        auto gold=call[0](p,n);
        if(!(call[mode](p,n)==gold))return 10;
        auto pc=mode==2?reinterpret_cast<uintptr_t>(&detail::fuse256body):
                mode==3?reinterpret_cast<uintptr_t>(&detail::fuse512body):reinterpret_cast<uintptr_t>(&detail::body);
        auto t0=tick();marker(j?56:80);
        check1=call[mode](p,n).dense;
        u64 a=0,b=0,calls=0;long long qt[4096];u64 qc[4096];int cnt=0;
        auto t1=tick(),next=t1,t2=t1;
        do{
            auto x=call[mode](p,n);
            a+=x.dense;b+=x.sparse;
            ++calls;t2=tick();
            if(t2>=next&&cnt<4096){qt[cnt]=t2;qc[cnt++]=calls;next=t2+(long long)(freq*.00050);}
        }while((t2-t1)*to_ms<ms);
        check1=a;check2=b;
        if(a!=calls*gold.dense||b!=calls*gold.sparse)return 11;
        std::printf("PHASE,%d,%s,%d,%d,%d,%s,%d,%.5f,%.5f,%.5f,%" PRIu64 ",%" PRIu64 ",%llu\n",
            j,label,cpu,line,kib,name,d,(t0-epoch)*to_ms,(t1-epoch)*to_ms,(t2-epoch)*to_ms,calls,gold.dense+gold.sparse,
            (unsigned long long)pc);
        std::printf("PROGRESS,%d",j++);
        for(int h=0;h<cnt;h++)std::printf(",%.3f:%" PRIu64,(qt[h]-epoch)*to_ms,qc[h]);
        std::putchar('\n');std::fflush(stdout);
    }
    auto done=tick();marker(70);
    std::printf("END,%.5f,%.5f\n",(done-epoch)*to_ms,(tick()-epoch)*to_ms);
    return j>0&&z==EOF?0:12;
}

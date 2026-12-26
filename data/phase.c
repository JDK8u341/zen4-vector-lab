// Native uProfPcm time series. A low IPC arithmetic marker separates steady plateaux.
#define main measure_single_main
#include "measure.c"
#undef main
static __attribute__((noinline)) void marker(unsigned ms){
    U x=UINT64_C(132456798345);
    U t=tick();
    do{
        asm volatile("mov $2048,%%r11d\n\t"
        ".p2align 6\n\t"
        "1:\n\t.rept 32\n\t"
        "imul $3,%0,%0\n\t"
        ".endr\n\tdec %%r11d\n\tjnz 1b\n\t":"+r"(x)::"r11","cc");
    }while(1e3*(tick()-t)<ms*freq);
    guard=x;
}
#ifdef SIBLING
int phase_worker_main(int argc,char** argv){
#else
int main(int argc,char** argv){
#endif
    if(argc!=4){fprintf(stderr,"phase CPU MAX_KiB plan\n");return 1;}
    __builtin_cpu_init();
    if(!__builtin_cpu_supports("avx512f")||!__builtin_cpu_supports("avx512bw"))return 2;
    int cpu=atoi(argv[1]);
    pin(cpu);
#ifdef _WIN32
    // Scope scheduling preference to this one short-lived worker; never real time.
    if(!SetThreadPriority(GetCurrentThread(),THREAD_PRIORITY_ABOVE_NORMAL))return 8;
#endif
    allocbuf(atoi(argv[2]));
    FILE* f=fopen(argv[3],"r");if(!f)return 9;
    char name[80],label[120]; int line,d,ms,kib,z,j=0;
    puts("PHASE,j,label,cpu,line,kib,fn,d,mark,begin,end,passes,sum,pc");
    U epoch=tick();
    double ticks2ms=1.e3/freq;
    while((z=fscanf(f,"%119s%d%d%79s%d%d",label,&kib,&line,name,&d,&ms))==6){
        if(kib<=0||(size_t)kib*1024>limit||(d < -PADDING/2 || d > DISTMAX)||line<0||line>=8192||ms<90||ms>2000)return 7;
        const B* p=base+line*64;
        size_t n=kib*1024u;
        kernel fn=PICK(name,n);
        const int soft=!strncmp(name,"pf",2);
        const B* second=p+(soft?512:d);
        size_t arg4=soft?(size_t)(p+d):4095;
        int batch=(8u*MB+n-1)/n;
        U calls=0,sum=0;
        U t0=tick();
        marker(j?56:80);
        guard=fn(p,second,n,arg4);
        U qt[4096],qc[4096]; unsigned cnt=0;
        U t1=tick(),t2,next=t1;
        do{
            for(int h=0;h<batch;h++)sum+=fn(p,second,n,arg4);
            calls+=batch;t2=tick();
            if(t2>=next && cnt<4096){qt[cnt]=t2;qc[cnt++]=calls;next=t2+(U)(freq*0.00050);}
        }while((t2-t1)*ticks2ms<ms);
        guard=sum;
        printf("PHASE,%d,%s,%d,%d,%d,%s,%d,%.5f,%.5f,%.5f,%"PRIu64",%"PRIu64",%llu\n",
            j++,label,cpu,line,kib,name,d,(t0-epoch)*ticks2ms,(t1-epoch)*ticks2ms,(t2-epoch)*ticks2ms,calls,sum,
            (unsigned long long)(uintptr_t)fn);
        printf("PROGRESS,%d",j-1);
        for(unsigned h=0;h<cnt;h++)printf(",%.3f:%"PRIu64,(qt[h]-epoch)*ticks2ms,qc[h]);
        putchar('\n');
        fflush(stdout);
    }
    U done=tick();marker(70);
    printf("END,%.5f,%.5f\n",(done-epoch)*ticks2ms,(tick()-epoch)*ticks2ms);
    return z==EOF&&j>0?0:3;
}

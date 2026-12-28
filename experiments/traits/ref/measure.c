// Timed reads, optional Linux self-only counters, or a single long uProf target.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <math.h>
#include <stdlib.h>
#include <inttypes.h>
#include <string.h>
#include <errno.h>
#include <x86intrin.h>
#ifdef _WIN32
#include <windows.h>
static double freq;
static uint64_t tick(void){LARGE_INTEGER x;QueryPerformanceCounter(&x);return x.QuadPart;}
static void pin(int c){
    LARGE_INTEGER x; QueryPerformanceFrequency(&x);freq=x.QuadPart;
    if(c<0||c>62||!SetThreadAffinityMask(GetCurrentThread(),1ull<<c)){fprintf(stderr,"Affinity failed\n");exit(6);}
}
#else
#include <sys/mman.h>
#include <sched.h>
#include <time.h>
#include <linux/perf_event.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
static double freq=1.e9;
static uint64_t tick(void){struct timespec x;clock_gettime(CLOCK_MONOTONIC_RAW,&x);return x.tv_sec*1000000000ull+x.tv_nsec;}
static void pin(int c){
    if(c<0||c>=CPU_SETSIZE)exit(6);
    cpu_set_t set;CPU_ZERO(&set);CPU_SET(c,&set);
    if(sched_setaffinity(0,sizeof(set),&set)){perror("affinity");exit(6);}
}
#endif
typedef uint64_t U;
typedef uint8_t B;
typedef U (__attribute__((ms_abi)) *kernel)(const B*,const B*,size_t,size_t);
#define K(s) extern U __attribute__((ms_abi)) s(const B*, const B*, size_t, size_t);
#include "loops.inc"
#undef K
static struct {const char* name;kernel fn;} tab[]={
#define K(s) {#s,s},
#include "loops.inc"
#undef K
{0,0}};
static kernel lookup(const char* n){
    for(int i=0;tab[i].name;i++)if(!strcmp(n,tab[i].name))return tab[i].fn;
    fprintf(stderr,"No kernel %s\n",n);exit(1);
}
enum { MB=1048576, PADDING=1024*1024, MAXK=128*1024, NG=6 };
static B* base;
static size_t limit;
static void allocbuf(int kib){
    if(kib<=0||kib>MAXK)exit(7);
    size_t bytes=(size_t)kib*1024+4*PADDING;
#ifdef EXTRA_SEGMENTS
    bytes+=5*MB;
#endif
    limit=(size_t)kib*1024;
#ifdef _WIN32
    base=VirtualAlloc(0,bytes,MEM_COMMIT|MEM_RESERVE,PAGE_READWRITE);
#else
    base=mmap(NULL,bytes,PROT_READ|PROT_WRITE,MAP_ANONYMOUS|MAP_PRIVATE,-1,0);
    if(base==MAP_FAILED)base=0;
    if(base && madvise(base,bytes,MADV_NOHUGEPAGE))perror("MADV_NOHUGEPAGE");
#endif
    if(!base)exit(7);
    for(size_t i=0;i<bytes/8;i++)((U*)base)[i]=((i*0x9e3779b97f4a7c15ull)^(i>>8));
    base+=PADDING;
}
typedef struct{U nr,enabled,running,counts[NG];} counts;
static int countN;
static U codes[NG];
static void counter_set(const char* v){
    countN=0;
    if(!strcmp(v,"-"))return;
    while(*v){
        char* end=0;U code=strtoull(v,&end,16);
        if(end==v||countN>=NG)exit(8);
        codes[countN++]=code;
        if(!*end)break;
        if(*end!=',')exit(8);
        v=end+1;
    }
}
#ifdef _WIN32
static void prepare(void){ if(countN)exit(9); }
static void start(void){}
static void stop(counts* c){ (void)c; }
static void cleanup(void){}
#else
static int fd[NG];
static counts before;
static void prepare(void){
    for(int j=0;j<countN;j++){
        struct perf_event_attr a={0};
        a.type=PERF_TYPE_RAW; a.size=sizeof a; a.config=codes[j];
        a.disabled=(j==0); a.pinned=(j==0);
        a.exclude_kernel=1; a.exclude_hv=1;
        a.read_format=PERF_FORMAT_GROUP|PERF_FORMAT_TOTAL_TIME_ENABLED|PERF_FORMAT_TOTAL_TIME_RUNNING;
        fd[j]=syscall(SYS_perf_event_open,&a,0,-1,j?fd[0]:-1,PERF_FLAG_FD_CLOEXEC);
        if(fd[j]<0){fprintf(stderr,"open group %d event %"PRIx64" ",j,codes[j]);perror("open");exit(9);}
    }
}
static void getcounts(counts* c){
    int len=(3+countN)*sizeof(U);
    int n=read(fd[0],c,len);
    if(n!=len||c->nr!=(U)countN){fprintf(stderr,"group read %d/%d ",n,len);perror("read");exit(9);}
}
static void start(void){
    if(countN){
        getcounts(&before);
        if(ioctl(fd[0],PERF_EVENT_IOC_ENABLE,PERF_IOC_FLAG_GROUP)){perror("enable");exit(9);}
    }
}
static void stop(counts* c){
    if(countN){
        if(ioctl(fd[0],PERF_EVENT_IOC_DISABLE,PERF_IOC_FLAG_GROUP)){perror("disable");exit(9);}
        getcounts(c);
        c->enabled-=before.enabled;c->running-=before.running;
        for(int j=0;j<countN;j++)c->counts[j]-=before.counts[j];
        if(!c->running||c->enabled!=c->running){fprintf(stderr,"counter time mismatch %"PRIu64"/%"PRIu64"\n",c->running,c->enabled);exit(10);}
    }
}
static void cleanup(void){for(int j=0;j<countN;j++)close(fd[j]);}
#endif
#ifdef EXTRA_SEGMENTS
#include "segment.h"
#define DISTMAX (5*MB)
#define PICK(nm,n) segmented(nm,n)
#else
#define DISTMAX (PADDING/2)
#define PICK(nm,n) lookup(nm)
#endif
static volatile U guard;
static void run(const char* label,int cpu,int seq,int side,int kib,int line,const char* name,int delta,const char* group,unsigned mib){
    size_t n=(size_t)kib*1024;
    if(!kib||n>limit||line<0||line>=8192||(delta < -PADDING/2 || delta > DISTMAX)||!mib||mib>1024*1024)exit(7);
    kernel fn=PICK(name,n);
    const B* p=base+(size_t)line*64;
    size_t passes=((size_t)mib*MB+n-1)/n;
    const int soft=!strncmp(name,"pf",2);
    const B* second=p+(soft?512:delta);
    size_t arg4=soft?(size_t)(p+delta):4095;
    counts c={0};
    guard=fn(p,second,n,arg4);
    U sum=0;
    U t0=tick();
    start();
    for(size_t k=0;k<passes;k++)sum+=fn(p,second,n,arg4);
    stop(&c);
    U t1=tick();
    guard=sum;
    double ns=(t1-t0)*1.e9/freq;
    printf("%s,%d,%d,%d,%d,%d,%s,%d,%s,%zu,%.1f,%.7f,%"PRIu64",%"PRIu64",%"PRIu64",%llu",
        label,cpu,seq,side,kib,line,name,delta,group,passes,ns,n*passes/ns,sum,c.enabled,c.running,(unsigned long long)(uintptr_t)fn);
    for(int i=0;i<NG;i++)printf(",%"PRIu64,c.counts[i]);
    putchar('\n');
}
int main(int argc,char** argv){
    if(argc<4){fprintf(stderr,"measure CPU MAX_KiB [plan | burn NAME DELTA MiB LINE]\n");return 1;}
    __builtin_cpu_init();
    if(!__builtin_cpu_supports("avx512f")||!__builtin_cpu_supports("avx512bw"))return 3;
    int cpu=atoi(argv[1]),kib=atoi(argv[2]);
    pin(cpu);allocbuf(kib);
    puts("label,cpu,seq,side,kib,line,fn,delta,group,passes,ns,GBs,sum,enabled,running,pc,c0,c1,c2,c3,c4,c5");
    if(!strcmp(argv[3],"burn")){
        if(argc!=8)return 2;
        run("burn",cpu,0,0,kib,atoi(argv[7]),argv[4],atoi(argv[5]),"external",atoi(argv[6]));return 0;
    }
    FILE* f=fopen(argv[3],"r");if(!f){perror("plan");return 1;}
    char label[100],a[64],b[64],group[32],ev[192];
    int d,e,k,line,flip,n,rows=0;
    unsigned mib;
    U t=tick();while((tick()-t)/freq<0.125){guard=orig20(base,base+512,(limit<4*MB?limit:4*MB),4095);}
    while((n=fscanf(f,"%99s%d%d%63s%d%63s%d%31s%191s%u%d",label,&k,&line,a,&d,b,&e,group,ev,&mib,&flip))==11){
        counter_set(ev);prepare();
        for(int j=0;j<4;j++){
            int side=(j==1||j==2)^(flip&1);
            run(label,cpu,j,side,k,line,side?b:a,side?e:d,group,mib);
        }
        cleanup();if(!(++rows%64))fflush(stdout);
    }
    fclose(f);return n==EOF&&rows>0?0:5;
}

// WSL2 / Linux. Read four *self-only*, pinned, user-mode event counters.
// Only use PMC indices explicitly assigned by perf to this very thread.
// Never request direct MSR programming or system-wide events.
#define main other_main
#include "measure.c"
#undef main
typedef struct {unsigned x,y,z,ld;} sample;
typedef struct {unsigned idx[4],seq[4];} window;
static volatile struct perf_event_mmap_page *page[4];
static void beginperf(const char* config){
    counter_set(config);prepare();
    for(int i=0;i<4;i++){
        void* p=mmap(NULL,4096,PROT_READ,MAP_SHARED,fd[i],0);
        if(p==MAP_FAILED){perror("mmap");exit(4);}page[i]=p;
    }
    start();
}
static void closeperf(void){
    counts v={0};stop(&v);
    for(int i=0;i<4;i++)munmap((void*)page[i],4096);
    cleanup();
}
static inline window current(void){
    window w;
    for(int i=0;i<4;i++){
        volatile struct perf_event_mmap_page *p=page[i];unsigned q,index;
        do{
            q=p->lock;__asm__ volatile("":::"memory");
            if(!p->cap_user_rdpmc || p->pmc_width<32){fprintf(stderr,"no per-thread user RDPMC permission\n");exit(6);}
            index=p->index;__asm__ volatile("":::"memory");
        }while((q&1)||q!=p->lock);
        if(!index){fprintf(stderr,"counter temporarily inactive\n");exit(7);}
        w.seq[i]=q;w.idx[i]=index-1;
    }
    return w;
}
static inline unsigned stale(const window* w){
    __asm__ volatile("":::"memory");
    return page[0]->lock!=w->seq[0]||page[1]->lock!=w->seq[1]||page[2]->lock!=w->seq[2]||page[3]->lock!=w->seq[3];
}
#define PRE(out,id) "mov %" #id ",%%ecx\n\trdpmc\n\tmov %%eax,%" #out "\n\tneg %" #out "\n\t"
#define POST(out,id) "mov %" #id ",%%ecx\n\trdpmc\n\tadd %%eax,%" #out "\n\t"
// Counter deltas are modulo 2^32 for this tiny interval; all operands are
// registers. Regular mode has one data load and no stack access inside the window.
static inline __attribute__((always_inline)) sample single(const B* addr,const window* w){
    sample a;
#ifdef PRIMED_CONTROL
    __asm__ volatile("movq (%0),%%rax\n\tlfence"::"r"(addr):"rax","memory");
#endif
    __asm__ volatile(
        "lfence\n\t" PRE(0,4) PRE(1,5) PRE(2,6) PRE(3,7)
        "lfence\n\t"
#if defined(EMPTY_CONTROL)
        "leaq (%8),%%rax\n\t"
#elif defined(TWO_CONTROL)
        "movq (%8),%%rax\n\tmovq (%8),%%rdx\n\t"
#else
        "movq (%8),%%rax\n\t"
#endif
        "lfence\n\t"
        POST(3,7) POST(2,6) POST(1,5) POST(0,4) "lfence\n\t"
        :"=&r"(a.x),"=&r"(a.y),"=&r"(a.z),"=&r"(a.ld)
        :"r"(w->idx[0]),"r"(w->idx[1]),"r"(w->idx[2]),"r"(w->idx[3]),"r"(addr)
        :"rax","rcx","rdx","cc","memory");
    return a;
}
static unsigned rng=9;
static unsigned roll(void){rng^=rng<<13;rng^=rng>>17;rng^=rng<<5;return rng;}
static void shuffle(int* order,int n){
    for(int i=0;i<n;i++)order[i]=i;
    for(int i=n-1;i>0;i--){int j=roll()%(i+1),x=order[j];order[j]=order[i];order[i]=x;}
}
static int calibrate(int cpu){
    enum{N=65536};
    int sizes[]={8,256,4096,65536};
    for(int s=0;s<4;s++){
        int lines=sizes[s]*16;
        int* perm=malloc(lines*sizeof(int));if(!perm)return 8;
        shuffle(perm,lines);
        // Random order over a precisely bounded, prefaulted working set.
        for(int i=0;i<2*lines;i++)guard=*(const U*)(base+perm[i%lines]*64);
        unsigned valid=0,chg=0,extra=0;
        U x=0,y=0,z=0,ld=0;
        for(int i=0;i<N;i++){
            const B* dest=base+perm[i%lines]*64;
            window w=current();
            sample a=single(dest,&w);
            if(stale(&w)){chg++;continue;}
            x+=a.x;y+=a.y;z+=a.z;ld+=a.ld;
            if(a.ld!=1)extra++;
            valid++;
        }
        printf("%d,%d,%u,%u,%u,%.6f,%.6f,%.6f,%.6f\n",cpu,sizes[s],valid,chg,extra,x/(double)valid,y/(double)valid,z/(double)valid,ld/(double)valid);
        free(perm);
    }
    return 0;
}
typedef struct {const char *name; int d; kernel fn;} target;
static target types[]={
    {"direct",512,orig20},{"linked",512,orig21},{"reversed0",512,reverse20},{"reversed1",512,reverse21},
    {"stub0",512,steady20},{"stub1",512,steady21},{"near",511,orig20},
    {"Z0132",512,permZ0132},{"B0312",512,permB0312},{"ordinary",512,plain},
    {"vector",0,vector},{"T0",512,t020},{"T1",512,t120}
};
typedef struct {sample a;unsigned char invalid,opt,g,end;} hit;
static int profile(int cpu,int reps,int warm,int kib){
    #ifdef DENSE_GAP
    int gaps[168];for(int k=0;k<168;k++)gaps[k]=k-8;
    #else
    int gaps[]={-12,-8,-4,-1,0,1,2,3,4,5,6,7,8,9,10,11,12,14,16,18,20,24,28,32,36,40,44,48,52,56,60,64,68,72,76,80,84,88,92,96,100,104,108,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,140,144,148,152,156,160,176,192,208,224,240};
    #endif
    enum {G=sizeof(gaps)/sizeof(gaps[0]),T=sizeof(types)/sizeof(types[0]),M=G*T,S=128};
    int order[M];
    size_t n=1024*kib;
    int pitch=19+2*(roll()%42),b=roll()%S;
    hit* res=calloc((size_t)reps*M,sizeof(*res));if(!res)return 8;
    size_t j=0;
    U t=tick();while((tick()-t)/freq<0.12)guard=vector(base,base,8*MB,0);
    for(int rep=0;rep<reps;rep++){
        shuffle(order,M);
        if(warm)guard=vector(base,base,8*MB,0);
        for(int i=0;i<M;i++){
            unsigned s=order[i]/G,g=order[i]%G;
            target z=types[s]; b=(b+pitch)&(S-1);
            B* p=base+b*65536+64*(roll()%64);
            const B* x=p+n+(z.d/64+gaps[g])*64;
            window w=current();
            z.fn(p,p+z.d,n,4095);
            // The PMU page generation must remain stable for the entire trial.
            sample a=single(x,&w);
            unsigned changed=stale(&w);
            res[j++]=(hit){a,changed,s,g,((uintptr_t)(p+n)>>6)&63};
        }
    }
    puts("cpu,kib,rep,kernel,gap,endline,stale,x,y,z,ld");
    for(size_t i=0;i<j;i++){
        hit a=res[i];
        printf("%d,%d,%zu,%s,%d,%d,%d,%u,%u,%u,%u\n",cpu,kib,i/M,types[a.opt].name,gaps[a.g],a.end,a.invalid,a.a.x,a.a.y,a.a.z,a.a.ld);
    }
    free(res);return 0;
}
int main(int argc,char**argv){
    if(argc!=7){fprintf(stderr,"one cpu mode reps(0=calibrate) prewarm kib seed\n");return 1;}
    int cpu=atoi(argv[1]),mode=atoi(argv[2]),reps=atoi(argv[3]),warm=atoi(argv[4]),kib=atoi(argv[5]);
    if(kib<4||kib>40||mode<0||mode>4||reps<0||reps>1024)return 1;
    rng=(unsigned)atoi(argv[6])+1;
    __builtin_cpu_init();if(!__builtin_cpu_supports("avx512f"))return 2;
    pin(cpu);allocbuf(reps?8192:65536);
    beginperf(mode==0?"143,243,843,129":mode==1?"6064,864,143,129":mode==2?"144,244,844,129":mode==3?"143,243,843,6064":"129,243,843,143");
    if(!reps)puts("cpu,kib,valid,changed,ld_not_one,x,y,z,ld");
    int rc=!reps?calibrate(cpu):profile(cpu,reps,warm,kib);
    closeperf();
    return rc;
}

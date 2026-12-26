// A single timed eight-byte read of our own aligned array just beyond an identical read-only scan.
// No flush operations. Each block is visited once per complete lap; successive reads are
// spaced by at least 64 KiB. Only the selected word is timed, never any unrelated address.
#define main simple_main
#include "measure.c"
#undef main
typedef struct {const char *s; int d; kernel f;} target;
static target options[]={
    {"direct",512,orig20},{"linked",512,orig21},{"reversed0",512,reverse20},{"reversed1",512,reverse21},
    {"stub0",512,steady20},{"stub1",512,steady21},{"near",511,orig20},
    {"Z0132",512,permZ0132},{"B0312",512,permB0312},{"ordinary",512,plain},
    {"vector",0,vector},{"T0",512,t020},{"T1",512,t120}
};
static uint32_t state=1234567u;
static unsigned roll(void){state^=state<<13;state^=state>>17;state^=state<<5;return state;}
static void shuffle(int* v,int n){
    for(int i=0;i<n;i++)v[i]=i;
    for(int i=n-1;i>0;i--){int j=roll()%(i+1);int x=v[j];v[j]=v[i];v[i]=x;}
}
static inline U timing(const B* x, unsigned* changed){
    unsigned u0,u1; U a,b,y;
    _mm_lfence(); a=__rdtscp(&u0);_mm_lfence();
    asm volatile("movq (%1),%0":"=r"(y):"r"(x):"memory");
    _mm_lfence(); b=__rdtscp(&u1);_mm_lfence();
    *changed=(u0!=u1);guard=y;
    return b-a;
}
typedef struct {unsigned ticks,changed; int8_t opt;short gap;unsigned char lap;} observation;
int main(int argc,char** argv){
    if(argc!=6){fprintf(stderr,"ahead cpu reps lengthKiB randomSeed prewarm\n");return 1;}
    __builtin_cpu_init();
    if(!__builtin_cpu_supports("avx512f"))return 2;
    int cpu=atoi(argv[1]),reps=atoi(argv[2]),kib=atoi(argv[3]);state=(unsigned)atoi(argv[4])+1;
    if(kib<4||kib>44||reps<1||reps>2048)return 3;
    pin(cpu);
#ifdef _WIN32
    if(!SetThreadPriority(GetCurrentThread(),THREAD_PRIORITY_ABOVE_NORMAL))return 8;
#endif
    allocbuf(8192);
    enum {N=sizeof(options)/sizeof(options[0]),S=128,Blk=65536};
    const int warm=atoi(argv[5]);
    int gaps[]={-16,-8,-4,-1,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,20,24,28,32,36,40,44,48,52,56,60,64,68,72,76,80,84,88,92,96,100,104,108,112,116,120,124,128,132,136,140,144,148,152,156,160,176,192,208,224,240};
    enum {G=sizeof(gaps)/sizeof(gaps[0]),M=N*G};
    int order[M];
    observation* results=calloc((size_t)reps*M,sizeof(*results));if(!results)return 4;
    size_t n=1024*kib;
    U t=tick();while((tick()-t)/freq<0.13)guard=vector(base,base,8*MB,0);
    size_t count=0;
    int pitch=19+2*(roll()%42),b=roll()%S;
    for(int rep=0;rep<reps;rep++){
        if(warm){
            // Re-establish a recent copy of all gaps across the 8-MiB ring.
            guard=vector(base,base,8*MB,0);
        }
        shuffle(order,M);
        for(int j=0;j<M;j++){
            int s=order[j]/G,gap=gaps[order[j]%G];
            target z=options[s];
            b=(b+pitch)&(S-1);
            // Randomize the endpoint within a page. A fixed start-per-block
            // is kept inside one trial; previous data are at least ~4 MiB behind
            // when the 32 KiB training lengths are used.
            B* p=base+b*Blk+64*(roll()%64);
            const B* x=p+n+(z.d/64+gap)*64;
            unsigned changed=0;
            z.f(p,p+z.d,n,4095);
            U ticks=timing(x,&changed);
            results[count++]=(observation){(unsigned)ticks,changed,(int8_t)s,(short)gap,(unsigned char)(((uintptr_t)(p+n)>>6)&63)};
        }
    }
    puts("cpu,kib,rep,kernel,gap,endline,tsc,migrated");
    for(size_t i=0;i<count;i++){
        observation x=results[i];printf("%d,%d,%zu,%s,%d,%d,%u,%u\n",cpu,kib,i/M,options[x.opt].s,x.gap,x.lap,x.ticks,x.changed);
    }
    free(results);
    return 0;
}

// Hold-out test. No timer around the training loop. Every suffix runs the same
// 32 aligned vector loads at the SAME instruction addresses. The TSC envelope is
// identical for every prefix. Includes warm and distant controls.
#define main follow_base_main
#include "measure.c"
#undef main
static unsigned seed=1;
static unsigned roll(void){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
static void shuffle(int* v,int n){
    for(int i=0;i<n;i++)v[i]=i;
    for(int i=n-1;i>0;i--){int j=roll()%(i+1);int x=v[j];v[j]=v[i];v[i]=x;}
}
static __attribute__((noinline)) U common_tail(const B* x,unsigned* mismatch){
    unsigned p,q;
    __asm__ volatile(""::"r"(x):"memory");
    _mm_lfence();U a=__rdtscp(&p);_mm_lfence();
    __asm__ volatile(
        ".set pos,0\n\t.rept 32\n\tvmovdqa64 pos(%0),%%zmm0\n\t.set pos,pos+64\n\t.endr\n\t"
        ::"r"(x):"zmm0","memory");
    _mm_lfence();U b=__rdtscp(&q);_mm_lfence();
    __asm__ volatile("vzeroupper":::"memory");
    *mismatch=p!=q;
    return b-a;
}
typedef struct {unsigned cycles; unsigned char s,g,e,m;} result;
int main(int argc,char**argv){
    if(argc!=6)return 1;
    int cpu=atoi(argv[1]),reps=atoi(argv[2]),warm=atoi(argv[3]),kib=atoi(argv[4]);
    if(reps<1||reps>4096||kib<4||kib>40)return 1;
    seed=atoi(argv[5])+1;
    __builtin_cpu_init();if(!__builtin_cpu_supports("avx512f"))return 2;
    pin(cpu);
#ifdef _WIN32
    if(!SetThreadPriority(GetCurrentThread(),THREAD_PRIORITY_ABOVE_NORMAL))return 8;
#endif
    allocbuf(8192);
    static const struct {const char* name;kernel fn;} items[]={
        {"direct",orig20},{"linked",orig21},{"reversed0",reverse20},{"reversed1",reverse21},
        {"stub0",steady20},{"stub1",steady21},{"Z0132",permZ0132},{"B0312",permB0312},
        {"T0",t020},{"T1",t120}};
    const int gaps[]={-48,0,16,32,48,64,80,96,112,128,160,192};
    enum {K=sizeof(items)/sizeof(items[0]),G=sizeof(gaps)/sizeof(gaps[0]),M=G*K};
    size_t n=1024*kib;
    int order[M];size_t j=0;
    int step=19+(roll()%42)*2,slot=roll()&127;
    result* z=calloc((size_t)M*reps,sizeof(*z));if(!z)return 3;
    U t=tick();while((tick()-t)/freq<.12)guard=vector(base,base,8*MB,0);
    for(int r=0;r<reps;r++){
        shuffle(order,M);
        if(warm)guard=vector(base,base,8*MB,0);
        for(int i=0;i<M;i++){
            int g=order[i]%G,k=order[i]/G;
            unsigned m;
            slot=(slot+step)&127;
            B* p=base+slot*65536+(roll()%64)*64;
            const B* x=p+n+512+64*gaps[g];
            items[k].fn(p,p+512,n,4095);
            U c=common_tail(x,&m);
            z[j++]=(result){(unsigned)c,k,g,((uintptr_t)(p+n)>>6)&63,m};
        }
    }
    puts("cpu,kib,warm,rep,kernel,gap,endline,tsc,migrated");
    for(size_t i=0;i<j;i++)printf("%d,%d,%d,%zu,%s,%d,%d,%u,%d\n",cpu,kib,warm,i/M,items[z[i].s].name,gaps[z[i].g],z[i].e,z[i].cycles,z[i].m);
    free(z);
    return 0;
}

// uProfPcm steady-state counter probe. All measured passes advance the entire board.
#define LIFE_ONLY_HELPERS
#include "bench_max.cpp"
static volatile U guard;
static __attribute__((noinline)) void marker(unsigned ms){
    U x=132456798345ULL;I t=clockq();
    do{
        asm volatile("mov $2048,%%r11d\n\t"
        ".p2align 6\n\t"
        "1:\n\t.rept 32\n\t"
        "imul $3,%0,%0\n\t"
        ".endr\n\tdec %%r11d\n\tjnz 1b\n\t":"+r"(x)::"r11","cc");
    }while(1e3*(clockq()-t)<ms*freq);
    guard=x;
}
int main(int argc,char**argv){
    if(argc!=5||!zl::supports_tiles()||!zenlife::supported())return 2;
    int cpu=int(parse(argv[1],0,63)),rounds=int(parse(argv[2],1,30)),flip=int(parse(argv[3],0,1));
    const int batch=int(parse(argv[4],32,256));
    if(batch!=32 && batch!=256)return 3;
    if(!init(cpu))return 3;
    Pool pool;B* p=pool.base;
    std::vector<B> src(bytes);fill(src.data(),0x8745);
    I epoch=clockq(),m,b,e;
    const double toMS=1.e3/freq;
    for(int i=0;i<rounds*4;i++){
        int r=i/4,whichSide=(i%4==1||i%4==2)^(r%2)^flip;
        auto run=engines[whichSide];
        static const int ds[]={0,64,512,2048};
        int d=ds[r%4];B*q=p+spacing+d;
        std::memcpy(p,src.data(),bytes);run(p,q,batch);
        m=clockq();
        marker(i?70:100);
        I tick[4096],n[4096];
        int saved=0;I count=0;
        b=clockq();I next=b;
        do {
            if(!run(p,q,batch))return 4;
            count+=batch;
            e=clockq();
            if(e>=next && saved<4096){
                tick[saved]=e;n[saved++]=count;
                next=e+(freq/2400);
            }
        }while((e-b)*toMS<186.);
        guard=digest(p);
        std::printf("P,%d,%d,%d,%s,%.5f,%.5f,%.5f,%lld\n",i,r,d,which[whichSide],(m-epoch)*toMS,
            (b-epoch)*toMS,(e-epoch)*toMS,(long long)count);
        std::printf("Q,%d",i);
        for(int j=0;j<saved;j++)std::printf(",%.4f:%lld",(tick[j]-epoch)*toMS,(long long)n[j]);
        std::putchar('\n');std::fflush(stdout);
    }
    m=clockq();marker(88);
    std::printf("E,%.5f,%.5f\n",(m-epoch)*toMS,(clockq()-epoch)*toMS);
}

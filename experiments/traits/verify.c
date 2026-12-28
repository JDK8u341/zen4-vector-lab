// Exhaustive build-time checks for generated variants. GCC x86-64 Win64 calling convention.
#define main tester_main
#include "measure.c"
#undef main
#include <assert.h>
#define BAD(msg) do {fprintf(stderr,"%s: %s line %d\n",fn,msg,__LINE__);exit(2);}while(0)
static U state=789931313434u;
static __attribute__((unused)) U next_u64(void){state^=state<<13;state^=state>>7;state^=state<<17;return state;}
#ifdef CHECK_PACK
static unsigned feature(unsigned x,char f){return f=='p'?__builtin_popcount(x):x>>26;}
static void pack_test(const char* fn,kernel f,unsigned* a,int n,unsigned* b,unsigned off){
    memset((B*)b-128,0xac,n/4+256);
    U x=f((B*)a,(B*)b,n,off);
    U last;memcpy(&last,(B*)b+n/4-8,8);
    if(x!=last)BAD("return value");
    for(int j=0;j<n/16;j++){
        unsigned want=0;
        for(int col=0;col<4;col++){
            unsigned v=a[64*(j/16)+16*col+j%16];
            unsigned k=(off>>(8*col))&255;
            if(k<32)want|=feature(v,fn[3])<<k;
        }
        if(b[j]!=want)BAD("incorrect field");
    }
    for(int i=0;i<128;i++)if(((B*)b)[n/4+i]!=0xac||((B*)b)[-1-i]!=0xac)BAD("out of range write");
}
#endif
int main(void){
    __builtin_cpu_init();
    if(!__builtin_cpu_supports("avx512f"))return 3;
    allocbuf(96);int kernels=0,checks=0;
    for(int i=1;tab[i].name;i++){
        const char* fn=tab[i].name;
        kernel f=tab[i].fn;
#ifdef CHECK_PACK
        static const unsigned offsets[]={0x130d0701u,0x120c0600u,0x1a140e08u,0x080e141au,0xff402120u,0x1f17110au};
        for(int p=0;p<6;p++){
            int n=1024*(1+3*p);
            U* a=(U*)(base+p*64);U* b=(U*)(base+64*1024+128+p*64);
            for(int j=0;j<n/8;j++)a[j]=p==0?0:p==1?~0ull:(j%11==0)?(1ull<<(j%64)):next_u64();
            B copy[16384];memcpy(copy,a,n);
            for(int k=0;k<(fn[4]=='i'?1:6);k++){
                pack_test(fn,f,(unsigned*)a,n,(unsigned*)b,offsets[k]);checks++;
            }
            if(memcmp(a,copy,n))BAD("input write");
        }
        kernels++;
#elif defined(CHECK_RECORD)
        for(int p=0;p<7;p++){
            int len=3072*(1+p*3);
            B* a=base+64*p;
            U* v=(U*)a;
            for(int j=0;j<len/8;j++)v[j]=p==0?~0ull:p==1?0:next_u64();
            U want=0;
            for(int j=0;j<len/8;j+=24){
                for(int h=0;h<8;h++)want+=v[j+h];
                if(fn[2]=='m')want+=a[j*8+128];
                else for(int h=16;h<24;h++)want+=v[j+h];
            }
            U got=f(a,a+128+192*(fn[3]-'0'),len,4095);
            if(got!=want)BAD("record sum");
            checks++;
        }
        kernels++;
#elif defined(CHECK_FILTER) || defined(CHECK_EXACT) || defined(CHECK_SCHEDULE) || defined(CHECK_BREAKS)
        for(int s=0;s<4;s++){
          int len=65536;mask_fill(base,len,"urbg"[s]);
          uint32_t* x=(uint32_t*)base;
          uint32_t* y=(uint32_t*)(base+limit+4096);
          for(int d=0;d<=256;d++){
            memset(y-16,0xff,len+128);
            unsigned lim=mask_threshold(d);
            U got=f(base,(B*)y,len,lim);
            unsigned m=0;
            for(int j=0;j<len/4;j++) if(x[j]<lim){
                if(y[m]!=x[j])BAD("incorrect selected element or order");
                ++m;
            }
            if(got!=m||m!=64u*d)BAD("count");
            if(y[-1]!=~0u||y[len/4]!=~0u)BAD("out of buffer");
            if(fn[4]!='o') for(int j=m;j<len/4;j++)if(y[j]!=~0u)BAD("wrote past compact prefix");
            checks++;
          }
        }
        kernels++;
#elif defined(CHECK_FIXEDMASK)
        {
            uint32_t* x=(uint32_t*)base;
            uint32_t* y=(uint32_t*)(base+limit+4096);
            for(unsigned j=0;j<16;j++)x[j]=j+100;
            for(unsigned d=0;d<=65535;d++){
                for(unsigned j=0;j<80;j++)y[j]=~0u;
                // Four independent input vectors, the same mask on each.
                U got=f(base,(B*)y,256,d);
                unsigned m=0;
                for(unsigned j=0;j<64;j++)if(d&(1u<<(j%16))){
                    if(y[m++]!=x[j])BAD("pack order");
                }
                if(m!=got)BAD("count");
                for(unsigned j=m;j<80;j++)if(y[j]!=~0u)BAD("tail");
                checks++;
            }
            kernels++;
        }
#elif defined(CHECK_WIDE) || defined(CHECK_NARROW)
        {
            unsigned w=1u<<fieldid(fn[2]),n=8192;
            const B* x=base+fieldid(fn[2])*limit;
            B* y=base+4*limit+4096;
            for(unsigned d=0;d<256;d++){
                memset(y-64,0xA5,n+128);
                U got=f(x,y,n,widevalue(d));
                unsigned m=0;
                for(unsigned j=0;j<n;j+=w)if(x[j]<d){
                    if(memcmp(y+m,x+j,w))BAD("order");
                    m+=w;
                }
                if(m!=w*got)BAD("count");
                for(unsigned j=fn[4]=='o'?n:m;j<n+64;j++)if(y[j]!=0xa5)BAD("tail");
                if(y[-1]!=0xa5)BAD("start");
                checks++;
            }
            kernels++;
        }
#elif defined(CHECK_EXPAND)
        {
            unsigned w=1u<<fieldid(fn[2]),n=8192;
            const B* x=base+fieldid(fn[2])*limit;
            B* y=base+5*limit+8192;
            const B* dense=y-4096-n;
            for(unsigned d=0;d<256;d++){
                memset(y-64,0xA5,n+128);
                U got=f(x,y,n,widevalue(d));unsigned m=0;
                U zero=0;
                for(unsigned j=0;j<n;j+=w){
                    if(x[j]<d){
                        if(memcmp(y+j,dense+m,w))BAD("expanded value");
                        m+=w;
                    }else if(memcmp(y+j,&zero,w))BAD("expanded gap");
                }
                if(m!=w*got)BAD("count");
                if(y[-1]!=0xa5||y[n]!=0xa5)BAD("bounds");
                checks++;
            }
            kernels++;
        }
#elif defined(CHECK_MASKMOVE)
        {
            int span=fn[3]=='y'?32:16;int elem=(fn[2]=='d'||fn[2]=='s')?4:8;
            int n=span/elem,len=1024;
            for(int s=0;s<4;s++)for(int m=0;m<(1<<n);m++){
                B* x=base+(int[]){0,4,28,60}[s];
                B* y=x+limit+4096;
                memset(y-128,0xa5,len+256);
                if(f(x,y,len,m)!=(U)len)BAD("span");
                for(int j=0;j<len;j++){
                    int on=m&(1<<((j%span)/elem));B want=0xa5;
                    if(fn[4]=='s'){if(on)want=x[64+j%span];}
                    else if(j<4*span)want=on?x[len-4*span+j]:0;
                    if(y[j]!=want)BAD("vector mask result");
                }
                if(y[-1]!=0xa5||y[len]!=0xa5)BAD("bounds");
                checks++;
            }
            kernels++;
        }
#elif defined(CHECK_MIX)
        if(!strstr(fn,"_seq"))continue;
        char n[100];strcpy(n,fn);strcpy(strstr(n,"_seq"),"_mix");
        kernel g=lookup(n);
        for(int q=0;q<6;q++){
            int len=128*(q==5?32768:(q*q+1));
            B a[1280],b[1280];
            for(int j=0;j<160;j++)((U*)base)[j]=next_u64();
            memset(a,0xaa,sizeof(a));memset(b,0xcc,sizeof(b));
            U x=f(base,base,len,(size_t)a),y=g(base,base,len,(size_t)b);
            if(x!=y||memcmp(a,b,sizeof(a)))BAD("mixed vs sequential register dump");
            checks++;
        }
        kernels+=2;
#endif
    }
    printf("checked %d kernels, %d input cases\n",kernels,checks);
    return !kernels;
}

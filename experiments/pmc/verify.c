// Independent scalar checks against all SAD, block-reference and dual-checksum loops.
#define main single_main
#include "measure.c"
#undef main
static unsigned rand32(void){static unsigned x=0xa53267d1u;x^=x<<13;x^=x>>17;x^=x<<5;return x;}
static U diff(B a,B b){return a>b?a-b:b-a;}
int main(){
    __builtin_cpu_init();
    if(!__builtin_cpu_supports("avx512f")||!__builtin_cpu_supports("avx512bw"))return 3;
    allocbuf(4096);unsigned done=0,ntest=0;
    for(int trial=0;trial<11;trial++){
        size_t n=(trial==10?4*MB:(trial+1)*256);
        B* p=base+64*(rand32()%64);
        for(int t=-2048;t<(int)n+2048;t++)p[t]=(trial==0?0:trial==1?255:trial==2?t&1:trial==3?t/64:(int)(rand32()&255));
        const int offsets[]={-1024,-1,0,1,63,256,448,511,512,513,576,1024};
        for(int h=0;h<12;h++){
            int d=offsets[h];const B* q=p+d;
            U sad=0,ref=0,sum=0;
            for(size_t i=0;i<n;i++){
                sad+=diff(p[i],q[i]);
                ref+=diff(p[i],q[i&~(size_t)63]);
                sum+=p[i];if(i%64==0)sum+=q[i];
            }
            for(int j=0;tab[j].name;j++){
                const char* s=tab[j].name;U expect;
                if(!strncmp(s,"sad",3)){if(!strcmp(s,"sadcarry")&&d!=512)continue;expect=sad;}
                else if(!strncmp(s,"refbyte",7))expect=ref;
                else if(!strncmp(s,"sumprobe",8))expect=sum;
                else continue;
                U got=tab[j].fn(p,q,n,4095);
                if(got!=expect){fprintf(stderr,"Mismatch %s n=%zu d=%d read=%"PRIu64" expected=%"PRIu64"\n",s,n,d,got,expect);return 2;}
                done++;
            }
        }
    }
    for(int j=0;tab[j].name;j++){
        const char*s=tab[j].name;
        if(!strncmp(s,"sad",3)||!strncmp(s,"refbyte",7)||!strncmp(s,"sumprobe",8))continue;
        U val=tab[j].fn(base,base+512,4096,(size_t)(base+256));if(val!=4096)return 8;
        ntest++;
    }
    printf("scalar checks %u passed. read-only smoke tests %u passed.\n",done,ntest);
}

#define main measure_m
#include "measure.c"
#undef main
#define K(s) extern U __attribute__((ms_abi)) s(const B*,const B*,size_t,size_t);
#include "chain.inc"
#undef K
static struct {const char *name;kernel fn;} trials[]={
#define K(s) {#s,s},
#include "chain.inc"
#undef K
};
int main(int argc,char** argv){
    if(argc!=2)return 2;
    int cpu=atoi(argv[1]);pin(cpu);allocbuf(1024);
    counter_set("c0,76,c1,c2");
    prepare();
    puts("label,cpu,seq,side,kib,line,fn,delta,group,passes,ns,GBs,sum,enabled,running,pc,c0,c1,c2,c3,c4,c5");
    for(int i=0;i<17;i++){
        for(int j=0;j<8;j++){
            int k=(5*j+3*i)%8;
            tab[0].name=trials[k].name;tab[0].fn=trials[k].fn;
            run("single",cpu,i,0,1024,0,tab[0].name,512,"chain",32);
        }
    }
    cleanup();
}

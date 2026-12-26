#define main measure_single_main
#include "measure.c"
#undef main
#include <dlfcn.h>
static kernel resolve(const char* name,void** handle){
    char path[112];
    if(strspn(name,"abcdefghijklmnopqrstuvwxyz0123456789")!=strlen(name))exit(42);
    snprintf(path,sizeof path,"./place/%s.so",name);
    *handle=dlopen(path,RTLD_LOCAL|RTLD_NOW);
    if(!*handle){fprintf(stderr,"load: %s\n",dlerror());exit(43);}
    kernel fn=(kernel)dlsym(*handle,"target");
    if(!fn)exit(44);
    return fn;
}
int main(int argc,char** argv){
    if(argc!=3)return 1;
    __builtin_cpu_init();
    if(!__builtin_cpu_supports("avx512f"))return 3;
    int cpu=atoi(argv[1]);pin(cpu);allocbuf(4096);
    FILE* f=fopen(argv[2],"r");if(!f)return 4;
    char label[100],a[64],b[64],group[32],ev[192];
    int d,e,k,line,flip,z;unsigned mib;
    puts("label,cpu,seq,side,kib,line,fn,delta,group,passes,ns,GBs,sum,enabled,running,pc,c0,c1,c2,c3,c4,c5");
    U now=tick();
    while(tick()-now<0.125*freq)guard=orig20(base,base+512,4096*1024,4095);
    while((z=fscanf(f,"%99s%d%d%63s%d%63s%d%31s%191s%u%d",label,&k,&line,a,&d,b,&e,group,ev,&mib,&flip))==11){
        if(k!=4096||line<0||line>63||d<0||d>4096||e<0||e>4096)return 7;
        counter_set(ev);prepare();
        for(int j=0;j<4;j++){
            int side=(j==1||j==2)^(flip&1);
            void* h;
            const char* entry=side?b:a;
            kernel fn=resolve(entry,&h);
            tab[0].name=entry;tab[0].fn=fn;
            const B* p=base+line*64;
            for(int warm=0;warm<5;warm++)guard=fn(p,p+(side?e:d),k*1024,4095);
            run(label,cpu,j,side,k,line,entry,side?e:d,group,mib);
            tab[0].fn=NULL;tab[0].name="";
            if(dlclose(h))return 13;
        }
        cleanup();
    }
    return z==EOF?0:1;
}

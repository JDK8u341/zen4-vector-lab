#include "zen4_filter.hpp"
#include <stdio.h>
#include <string.h>
using namespace zen4_filter;
static unsigned seed=12345321;
static unsigned gen(){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
static int test(method m,size_t size,int off,uint32_t lim,bool inplace){
    alignas(64) uint32_t src[256],dst[256],ref[256],orig[256];
    for(int i=0;i<256;i++){
        src[i]=(i%17==2?0u:i%13==5?~0u:i%11==7?lim:gen());
        dst[i]=gen();
    }
    uint32_t* base=inplace?src:dst;
    size_t out0=inplace?off:16-off;
    memcpy(ref,base,sizeof(ref));memcpy(orig,src,sizeof(src));
    size_t expect=0;
    for(size_t i=0;i<size;i++)if(src[i+off]<lim)ref[out0+expect++]=src[i+off];
    size_t got=0;
    switch(m){
        case method::direct:got=less_than<method::direct>(src+off,size,lim,base+out0);break;
        case method::pext:got=less_than<method::pext>(src+off,size,lim,base+out0);break;
        case method::bzhi:got=less_than<method::bzhi>(src+off,size,lim,base+out0);break;
        case method::merge:got=less_than<method::merge>(src+off,size,lim,base+out0);break;
        case method::merge_bzhi:got=less_than<method::merge_bzhi>(src+off,size,lim,base+out0);break;
        case method::blocks:got=less_than<method::blocks>(src+off,size,lim,base+out0);break;
    }
    return got==expect && !memcmp(ref,base,sizeof(ref)) && (inplace||!memcmp(src,orig,sizeof(src)));
}
int main(){
    unsigned long n=0;
    for(int i=0;i<6;i++)for(int a=0;a<16;a++)for(size_t l=0;l<194;l++){
        uint32_t limits[]={0,1,0x7fffffffu,0x80000000u,0x80000001u,0xffffffffu,gen()};
        for(uint32_t t:limits)for(int alias=0;alias<2;alias++){
            if(!test(method(i),l,a,t,alias)){
                printf("m=%d a=%d n=%zu t=%u inplace=%d FAILED\n",i,a,l,t,alias);return 1;
            }
            n++;
        }
    }
    printf("validated %lu C++ filter cases\n",n);return 0;
}

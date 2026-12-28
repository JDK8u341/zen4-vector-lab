// Record processor-reported geometry, avoiding host names and machine identifiers.
#include <cpuid.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
int main(void){
    unsigned m=__get_cpuid_max(0x80000000,0),a,b,c,d;
    char s[49]={0};
    if(m<0x80000004)return 3;
    for(int i=0;i<3;i++){
        unsigned t[4];
        __cpuid(0x80000002+i,t[0],t[1],t[2],t[3]);memcpy(s+16*i,t,16);
    }
    __cpuid(1,a,b,c,d);
    unsigned f=a>>8&15,k=a>>4&15;
    if(f==6||f==15)k+=((a>>16)&15)*16;
    if(f==15)f+=a>>20&255;
    printf("brand=%s\nfamily=0x%x model=0x%x stepping=%u\nhypervisor=%u\n",s,f,k,a&15,c>>31);
    __cpuid_count(7,0,a,b,c,d);
    printf("BMI2=%u AVX2=%u AVX512F=%u BW=%u VL=%u VBMI=%u VBMI2=%u VNNI=%u BITALG=%u VPOPCNTDQ=%u\n",
        b>>8&1,b>>5&1,b>>16&1,b>>30&1,b>>31,c>>1&1,c>>6&1,c>>11&1,c>>12&1,c>>14&1);
    if(m>=0x8000001d)for(unsigned i=0;i<16;i++){
        __cpuid_count(0x8000001d,i,a,b,c,d);
        unsigned t=a&31;
        if(!t)break;
        unsigned ways=1+(b>>22),sets=c+1,line=1+(b&0xfff),part=1+((b>>12)&0x3ff);
        printf("L%u%s line=%u ways=%u sets=%u partitions=%u bytes=%u\n",(a>>5)&7,t==1?"D":t==2?"I":"U",line,ways,sets,part,ways*sets*line*part);
    }
    return 0;
}

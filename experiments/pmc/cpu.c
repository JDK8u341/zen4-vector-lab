#include <cpuid.h>
#include <stdio.h>
int main(void) {
  unsigned a,b,c,d;
  unsigned levels[]={1,0x80000000,0x80000001,0x8000001b,0x80000022};
  for(int i=0;i<5;i++){
    __cpuid_count(levels[i],0,a,b,c,d);
    printf("%08x eax=%08x ebx=%08x ecx=%08x edx=%08x\n",levels[i],a,b,c,d);
    if(i==2)printf("IBS %u, perfctr_core %u\n",(c>>10)&1u,(c>>23)&1u);
  }
}

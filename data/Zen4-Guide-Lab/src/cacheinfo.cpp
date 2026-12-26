// Local hardware summary. No system identifiers collected.
#include <cpuid.h>
#include <cstdio>
#include <cstdint>
#include <cstring>
#include <immintrin.h>
int main(){
    unsigned a,b,c,d;
    const auto maxlevel=__get_cpuid_max(0x80000000,nullptr);
    if(maxlevel<0x8000001d)return 1;
    char label[49]{};
    for(int i=0;i<3;i++){
        unsigned v[4];__cpuid_count(0x80000002+i,0,v[0],v[1],v[2],v[3]);
        std::memcpy(label+16*i,v,16);
    }
    std::printf("%s\n",label);
    __cpuid_count(1,0,a,b,c,d);
    std::printf("CPUID.1 EAX=%08x OSXSAVE=%u FMA=%u\n",a,(c>>27)&1,(c>>12)&1);
    if(c&(1u<<27))std::printf("XCR0 %llx\n",(unsigned long long)_xgetbv(0));
    __cpuid_count(7,0,a,b,c,d);
    std::printf("CPUID.7 EBX=%08x ECX=%08x EDX=%08x\n",b,c,d);
    std::printf("AVX2=%d F=%d BW=%d VL=%d BITALG=%d VBMI=%d VBMI2=%d VPOPCNTDQ=%d\n",
        (b>>5)&1,(b>>16)&1,(b>>30)&1,b>>31,(c>>12)&1,(c>>1)&1,(c>>6)&1,(c>>14)&1);
    for(int i=0;i<12;i++){
        __cpuid_count(0x8000001d,i,a,b,c,d);
        auto type=a&31,level=(a>>5)&7;
        if(!type)break;
        unsigned ways=(b>>22)+1,parts=((b>>12)&1023)+1,line=(b&4095)+1,sets=c+1;
        std::printf("L%u %-7s  %u KiB, %u B lines, %u ways, %u sets, %u partitions\n",
            level,type==1?"Data":type==2?"Inst":"Unified",ways*parts*line*sets/1024,line,ways,sets,parts);
    }
}

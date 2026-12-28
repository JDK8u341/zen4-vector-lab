#include "zen4_avx2.hpp"
#include <stdio.h>
#include <string.h>
using namespace zen4_avx2;
using U=uint32_t;
static U state=781755;
static U draw(){state^=state<<13;state^=state>>17;state^=state<<5;return state;}
template<policy P> int suite(){
    alignas(64) U src[352],dst[352],ori[352],ref[352];
    unsigned cases=0;
    for(unsigned n=0;n<=284;n++)for(unsigned off=0;off<8;off++)for(int ali=0;ali<2;ali++){
        U thresholds[]={0,1,0x10000u,0x10000000u,0x80000000u,0xff000000u,0xffffffffu,draw()};
        for(U t:thresholds){
            for(int j=0;j<352;j++){
                src[j]=j%19==0?0:j%23==1?t:j%31==2?~0u:draw();dst[j]=draw();
            }
            U* base=ali?src:dst;unsigned k=ali?off:12-off;
            memcpy(ori,src,sizeof src);memcpy(ref,base,sizeof src);
            size_t m=0;
            for(unsigned i=0;i<n;i++)if(ori[off+i]<t)ref[k+m++]=ori[off+i];
            const size_t got=less_than<P>(src+off,n,t,base+k);
            if(got!=m||memcmp(ref,base,(k+m)*sizeof(U))||(!ali&&memcmp(ori,src,sizeof src)))return 1;
            unsigned after=P==policy::allow_overwrite?k+n:k+(unsigned)m;
            if(memcmp(base+after,ref+after,(352-after)*sizeof(U)))return 2;
            cases++;
        }
    }
    printf("passed %u AVX2 cases in mode %d\n",cases,int(P));return 0;
}
int main(){return suite<policy::suffix>()||suite<policy::count_first>()||suite<policy::allow_overwrite>();}

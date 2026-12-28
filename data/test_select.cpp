// SPDX-License-Identifier: Apache-2.0
#include "zen4_select.hpp"
#include <stdio.h>
#include <string.h>
static uint64_t state=367291;
static uint64_t draw(){state^=state<<13;state^=state>>7;state^=state<<17;return state;}
template<class T> static bool check(size_t n,int a,T limit,bool inplace) {
    alignas(64) T x[384],y[384],orig[384],ref[384];
    for(int i=0;i<384;i++){
        x[i]=(i%7==0?0:i%11==0?T(-1):i%13==0?limit:T(draw()));y[i]=T(draw());
    }
    T* base=inplace?x:y;
    int b=inplace?a:64-a;
    memcpy(orig,x,sizeof x);memcpy(ref,base,sizeof x);
    size_t valid=0;
    for(size_t i=0;i<n;i++)if(x[a+i]<limit)ref[b+valid++]=x[a+i];
    size_t got=zen4_select::less_than(x+a,n,limit,base+b);
    return got==valid&&!memcmp(ref,base,sizeof x)&&(inplace||!memcmp(x,orig,sizeof x));
}
template<class T> static int suite(){
    unsigned tests=0;
    T high=T(T(1)<<(8*sizeof(T)-1));
    for(int a=0;a<int(64/sizeof(T));a++)for(unsigned n=0;n<=261;n++){
        T limits[]={0,1,T(high-1),high,T(high+1),T(-1),T(draw())};
        for(auto t:limits)for(unsigned mode=0;mode<2;mode++){
            if(!check(n,a,t,mode)) {
                printf("FAIL word_bytes=%zu n=%u offset=%d mode=%u\n",sizeof(T),n,a,mode);return 1;
            }
            tests++;
        }
    }
    printf("passed %u tests for %zu-bit integers\n",tests,8*sizeof(T));
    return 0;
}
int main(){
    return suite<uint8_t>()||suite<uint16_t>()||suite<uint32_t>()||suite<uint64_t>();
}

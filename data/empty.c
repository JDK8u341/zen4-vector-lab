// Compute nonempty/full vector fractions directly from the same deterministic inputs.
#include <stdlib.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
typedef uint8_t B;
#include "filter_data.h"
int main(void){
    size_t cap=4096u*1024;
    uint32_t* words=malloc(cap);
    if(!words)return 1;
    puts("kind,kib,lanes,rank,nonempty,full");
    unsigned sizes[]={16,256,4096};
    for(int sh=0;sh<4;sh++){
        char kind="urbg"[sh];
        mask_fill((B*)words,cap,kind);
        for(int si=0;si<3;si++)for(unsigned width=8;width<=16;width*=2){
            unsigned n=sizes[si]*256;
            unsigned lo[256]={0},hi[256]={0};
            for(unsigned i=0;i<n;i+=width){
                unsigned a=255,b=0;
                for(unsigned j=0;j<width;j++){
                    unsigned v=words[i+j]>>24;a=v<a?v:a;b=v>b?v:b;
                }
                lo[a]++;hi[b]++;
            }
            unsigned ne=0,full=0;
            for(unsigned d=0;d<=256;d++){
                if(d){ne+=lo[d-1];full+=hi[d-1];}
                printf("%c,%u,%u,%u,%.10f,%.10f\n",kind,sizes[si],width,d,ne*1.0/(n/width),full*1.0/(n/width));
            }
        }
    }
    free(words);return 0;
}

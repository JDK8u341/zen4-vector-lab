// All four orders have the same multiset per 4096 input words.
// The top byte is a rank, every rank occurs 16 times. Low bits identify the word.
static uint32_t mask_next(uint32_t* s){
    uint32_t x=*s;x^=x<<13;x^=x>>17;x^=x<<5;return *s=x;
}
static void mask_swap(uint32_t* x,uint32_t* y){uint32_t u=*x;*x=*y;*y=u;}
static void mask_fill(B* p,size_t n,char kind){
    uint32_t state=781829;
#ifdef OTHER_SEEDS
    const char* seed=getenv("ZEN4_SEED");
    if(seed && *seed)state=(uint32_t)strtoul(seed,NULL,10);
#endif
    if(n%(4096*4)||!strchr("urbg",kind))exit(12);
    uint32_t* a=(uint32_t*)p;
    for(size_t i=0;i<n/4;i+=4096){
        uint32_t* y=a+i;
        for(unsigned j=0;j<4096;j++){
            unsigned pos=kind=='u' ? (j%256)*16+j/256 : j;
            y[pos]=((j/16)<<24)|((unsigned)(i+j)&0x7fffffu);
        }
        if(kind=='r'){
            for(unsigned j=4095;j>0;j--)mask_swap(&y[j],&y[mask_next(&state)%(j+1)]);
        }else if(kind=='b'){
            for(unsigned j=255;j>0;j--){
                unsigned a0=mask_next(&state)%(j+1);
                for(unsigned k=0;k<16;k++)mask_swap(&y[16*j+k],&y[16*a0+k]);
            }
        }else if(kind=='u'){
            // One value in each of the 16 rank bands in each 512-bit block.
            for(unsigned j=0;j<4096;j+=16)for(unsigned k=15;k>0;k--)
                mask_swap(&y[j+k],&y[j+mask_next(&state)%(k+1)]);
        }
    }
}
static uint32_t mask_threshold(unsigned d){return d>=256?~0u:d<<24;}

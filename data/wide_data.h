// Each group of 256 keys is a permutation, identical across scalar types.
static unsigned fieldid(char c){return c=='b'?0:c=='w'?1:c=='d'?2:3;}
static U widevalue(unsigned r) {return r*UINT64_C(0x0101010101010101);}
static void widefill(B* p,size_t n){
    if(n%2048)exit(17);
    for(int k=0;k<4;k++){
        unsigned stride=1u<<k;
        uint32_t state=12458273;
        for(size_t off=0;off<n;off+=256*stride){
            unsigned tmp[256];
            for(unsigned i=0;i<256;i++)tmp[i]=i;
            for(unsigned i=255;i>0;i--){
                state^=state<<13;state^=state>>17;state^=state<<5;
                unsigned j=state%(i+1),x=tmp[i];tmp[i]=tmp[j];tmp[j]=x;
            }
            for(unsigned j=0;j<256;j++)memset(p+k*n+off+j*stride,(int)tmp[j],stride);
        }
    }
}

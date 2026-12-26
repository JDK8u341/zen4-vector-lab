// Additional address controls. The segment stride only changes the order of
// independent calls. The 256-byte inner loop itself is the archived loop.
static size_t span,inc;
static U __attribute__((ms_abi,noinline)) seg0(const B* p,const B* q,size_t n,size_t flag){
    U total=0;size_t off=0;do {
        total+=orig20(p+off,q+off,span,flag);off=(off+inc)&(n-1);
    }while(off);return total;
}
static U __attribute__((ms_abi,noinline)) seg1(const B* p,const B* q,size_t n,size_t flag){
    U total=0;size_t off=0;do {
        total+=orig21(p+off,q+off,span,flag);off=(off+inc)&(n-1);
    }while(off);return total;
}
static kernel segmented(const char* name,size_t n){
    if(strncmp(name,"seg",3))return lookup(name);
    int lg,s,b;
    if(sscanf(name,"seg%dx%db%d",&lg,&s,&b)!=3||lg<8||lg>22||s<1||s>63||!(s&1)||(b!=0&&b!=1))exit(31);
    span=(size_t)1<<lg;
    if(span>n||(n&(n-1)))exit(32);
    inc=span*s;
    return b?seg1:seg0;
}

// Controlled pressure on a single additional logical CPU. Windows only.
// This never changes system policies or other processes' priorities.
#define SIBLING 1
#include "phase.c"
#undef SIBLING
static volatile LONG reallyStop,ready;
static unsigned neighbor,mode;
static B* other;
static U crumb;
static DWORD WINAPI noise(LPVOID v){
    (void)v;
    if(!SetThreadAffinityMask(GetCurrentThread(),1ull<<neighbor)){
        InterlockedExchange(&ready,-1); return 1;
    }
    U x=33;
    InterlockedExchange(&ready,1);
    while(!reallyStop){
        if(mode==1){
            asm volatile("mov $4096,%%r11d\n\t"
                 ".p2align 6\n1:\n\t.rept 8\n\timul $3,%0,%0\n\t.endr\n\tdec %%r11d\n\tjnz 1b\n\t":"+r"(x)::"r11","cc");
        }else x+=vector(other,other,mode==2?256*1024:4*MB,0);
    }
    crumb=x;return 0;
}
int main(int argc,char** argv){
    if(argc!=6)return 11;
    neighbor=(unsigned)atoi(argv[4]);mode=(unsigned)atoi(argv[5]);
    if(neighbor>15||mode>3||neighbor==(unsigned)atoi(argv[1]))return 12;
    if(!mode)return phase_worker_main(4,argv);
    __builtin_cpu_init();if(!__builtin_cpu_supports("avx512f"))return 3;
    other=VirtualAlloc(NULL,4*MB,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(!other)return 14;
    for(size_t k=0;k<4*MB;k+=64)other[k]=(B)k;
    HANDLE h=CreateThread(NULL,0,noise,NULL,0,NULL);if(!h)return 15;
    while(!ready)SwitchToThread();
    if(ready<0)return 16;
    printf("WORKER,%u,%u\n",neighbor,mode);
    int code=phase_worker_main(4,argv);
    InterlockedExchange(&reallyStop,1);WaitForSingleObject(h,INFINITE);CloseHandle(h);
    VirtualFree(other,0,MEM_RELEASE);
    return code;
}

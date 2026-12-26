// Ask the Linux perf API whether the caller may read its own active events via
// its read-only perf mmap page. Do not issue RDPMC if the kernel says no.
#define main bench_main
#include "measure.c"
#undef main
int main(void) {
    pin(4);counter_set("c0,143,243,843,6064,864");prepare();
    struct perf_event_mmap_page* p[6];
    for(int i=0;i<6;i++){
        p[i]=mmap(NULL,4096,PROT_READ,MAP_SHARED,fd[i],0);
        if(p[i]==MAP_FAILED){perror("mmap");return 1;}
    }
    start();
    int ok=1;
    for(int i=0;i<6;i++){
        printf("event=%"PRIx64" cap_user_rdpmc=%d index=%u width=%u\n",codes[i],(int)p[i]->cap_user_rdpmc,p[i]->index,p[i]->pmc_width);
        if(!p[i]->cap_user_rdpmc||!p[i]->index)ok=0;
    }
    if(ok){
        for(int i=0;i<3;i++){
            unsigned idx=p[0]->index;
            if(!idx||!p[0]->cap_user_rdpmc)break;
            _mm_lfence();
            U begin=__rdpmc(idx-1);
            _mm_lfence();
            asm volatile("mov $1000,%%r10d\n 1:\n .rept 14\n add $1,%%r11\n .endr\n sub $1,%%r10d\n jnz 1b":::"r10","r11","cc","memory");
            _mm_lfence();U end=__rdpmc(idx-1);_mm_lfence();
            printf("instruction delta %"PRIu64"\n",end-begin);
        }
    }
    counts c={0};stop(&c);
    for(int i=0;i<6;i++)munmap(p[i],4096);cleanup();
}

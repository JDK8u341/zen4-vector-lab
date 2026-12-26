// Self-only, unprivileged performance-counter check. Linux and WSL2.
#define _GNU_SOURCE
#include <linux/perf_event.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <sched.h>
#include <errno.h>
#include <string.h>
#include <cpuid.h>
typedef unsigned long long U;
static void bench(unsigned n) {
    asm volatile(".p2align 6\n1:\n.rept 14\n add $1,%%r10\n.endr\n sub $1,%0\n jnz 1b":"+r"(n)::"r10","cc","memory");
}
static void probe(const char* name, unsigned type,U config) {
    struct perf_event_attr attr={0};
    attr.type=type;attr.config=config;attr.size=sizeof(attr);attr.disabled=1;
    attr.exclude_kernel=1;attr.exclude_hv=1;attr.read_format=PERF_FORMAT_TOTAL_TIME_ENABLED|PERF_FORMAT_TOTAL_TIME_RUNNING;
    int fd=syscall(SYS_perf_event_open,&attr,0,-1,-1,PERF_FLAG_FD_CLOEXEC);
    if(fd<0){printf("%s open errno=%d %s\n",name,errno,strerror(errno));return;}
    for(int i=1;i<=4;i*=2){
        U v[3]={};
        if(ioctl(fd,PERF_EVENT_IOC_RESET,0)||ioctl(fd,PERF_EVENT_IOC_ENABLE,0)){perror("enable");break;}
        bench(i*1000000);
        ioctl(fd,PERF_EVENT_IOC_DISABLE,0);
        if(read(fd,v,sizeof v)!=sizeof v){perror("read");break;}
        printf("%s iters=%d value=%llu perIter=%.6f enabled=%llu running=%llu\n",name,i*1000000,v[0],v[0]/(i*1.e6),v[1],v[2]);
    }
    close(fd);
}
int main(){
    cpu_set_t set;CPU_ZERO(&set);CPU_SET(4,&set);
    if(sched_setaffinity(0,sizeof set,&set))perror("affinity");
    unsigned a,b,c,d;
    __cpuid_count(0x80000001,0,a,b,c,d);printf("extended ECX=%08x\n",c);
    __cpuid_count(0x80000022,0,a,b,c,d);printf("PMC CPUID 80000022=%x:%x:%x:%x\n",a,b,c,d);
    __cpuid_count(7,0,a,b,c,d);printf("AVX512F=%d\n",(b>>16)&1);
    probe("instructions",PERF_TYPE_HARDWARE,PERF_COUNT_HW_INSTRUCTIONS);
    probe("cycles",PERF_TYPE_HARDWARE,PERF_COUNT_HW_CPU_CYCLES);
    probe("branches",PERF_TYPE_HARDWARE,PERF_COUNT_HW_BRANCH_INSTRUCTIONS);
    probe("cache-misses",PERF_TYPE_HARDWARE,PERF_COUNT_HW_CACHE_MISSES);
    probe("raw_retired",PERF_TYPE_RAW,0xc0);
    probe("task-clock",PERF_TYPE_SOFTWARE,PERF_COUNT_SW_TASK_CLOCK);
    return 0;
}

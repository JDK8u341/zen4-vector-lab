#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <algorithm>
#include "golx/engines/soup_engine.hpp"
namespace golx {
decltype(run_soup_search) run_soup_six;
decltype(run_soup_search) run_soup_meter;
}
namespace measured { extern uint64_t ns[4],calls[4],active,tiles; }
static void check(bool ok){if(!ok){std::fprintf(stderr,"paired validation failed\n");std::exit(3);}}
static void check_results(const golx::SoupResult& a,const golx::SoupResult& b){
    check(a.soups_completed==b.soups_completed && a.seed==b.seed && a.total_objects==b.total_objects &&
        a.stage_a_stabilized==b.stage_a_stabilized && a.stage_b_promoted==b.stage_b_promoted &&
        a.sample_indices==b.sample_indices && a.sample_censuses==b.sample_censuses && a.census==b.census);
}
int main(){
    using namespace golx;
    using namespace measured;
    const auto rule=parse_rule("B3/S23");
    const CompiledRule compiled(rule);
    SoupConfig config;config.threads=1;
    std::puts("test,cpu,block,seed,pos,code,soups,seconds,thread_ticks,objects,a_ns,b_ns,four_ns,finish_ns,a_pairs,b_runs,four_calls,finish_calls,active_pairs,tiles");
    for(int cpu:{4,8,12}){
        check(SetThreadAffinityMask(GetCurrentThread(),DWORD_PTR(1)<<cpu)!=0);
        config.soups=256;config.sample_count=100;
        for(int i=-2;i<24;i++){
            const int seed=(i+24)%12;
            config.seed="zen4pair_"+std::to_string(seed)+"_";
            SoupResult ref;
            for(int j=0;j<4;j++){
                int m=(j==1||j==2)^((seed+i/12+2)&1);
                const auto fn=m?run_soup_six:run_soup_search;
                ULONG64 c0,c1;
                check(QueryThreadCycleTime(GetCurrentThread(),&c0)!=0);
                auto res=fn(config,rule,compiled);
                check(QueryThreadCycleTime(GetCurrentThread(),&c1)!=0);
                if(!j)ref=res;else check_results(ref,res);
                if(i>=0)std::printf("pair,%d,%d,%d,%d,%d,256,%.9f,%llu,%llu,0,0,0,0,0,0,0,0,0,0\n",cpu,i,seed,j,m,res.elapsed_sec,(unsigned long long)(c1-c0),(unsigned long long)res.total_objects);
            }
        }
        config.soups=config.sample_count=1024;
        for(int i=0;i<6;i++){
            config.seed="zen4duel_0"+std::to_string(i)+"_";
            auto ref=run_soup_search(config,rule,compiled);
            std::fill(ns,ns+4,0);std::fill(calls,calls+4,0);active=tiles=0;
            auto res=run_soup_meter(config,rule,compiled);
            check_results(ref,res);
            // 1024 soups in four chunks. Each chunk also drains the stage B pool once.
            if(!calls[0] || calls[1]!=res.stage_b_promoted+4 || !calls[2] || !calls[3]){
                std::fprintf(stderr,"counts %llu %llu %llu %llu promoted %llu\n",calls[0],calls[1],calls[2],calls[3],res.stage_b_promoted);
                check(false);
            }
            std::printf("profile,%d,%d,%d,0,0,1024,%.9f,0,%llu",cpu,i,i,res.elapsed_sec,(unsigned long long)res.total_objects);
            for(auto v:ns)std::printf(",%llu",(unsigned long long)v);
            for(auto v:calls)std::printf(",%llu",(unsigned long long)v);
            std::printf(",%llu,%llu\n",(unsigned long long)active,(unsigned long long)tiles);
        }
        std::fflush(stdout);
    }
}

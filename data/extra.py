from port import *
def meter():
    a=soup.read_text(encoding='utf-8')
    pre="""// Separate instrumented build. Single thread only.
#include <chrono>
#include <cstdint>
namespace measured {
using C=std::chrono::steady_clock;
uint64_t ns[4],calls[4],active,tiles;
struct Clock {
    int slot;
    C::time_point start;
    explicit Clock(int i):slot(i),start(C::now()){}
    ~Clock(){ns[slot]+=std::chrono::duration_cast<std::chrono::nanoseconds>(C::now()-start).count(); ++calls[slot];}
};
}
"""
    for old,x in [
        ('                    b3s23_step_8x64_avx512(cur, p3);','                    measured::active+=__builtin_popcount(active_mask);\n                    measured::Clock timer_a(0);'),
        ('    void run_stage_b_grid24() {','        measured::Clock timer_b(1);'),
        ('    void step4_grid24_avx512(FastSparseGrid24& g) {','        measured::tiles+=g.active_tiles.size();\n        measured::Clock timer_four(2);'),
        ('    void finish_stage_b_grid24(FastSparseGrid24& g, bool already_extracted = false) {','        measured::Clock timer_finish(3);')]:
        assert a.count(old)==1,old
        a=a.replace(old,(x+'\n'+old) if 'cur, p3' in old else (old+'\n'+x))
    Path('meter.cpp').write_bytes((pre+a).encode())
def extra(cc):
    out=Path(cc)
    for name,opts in [('soup_engine_p',['-Drun_soup_search=run_soup_six']),('meter',['-Drun_soup_search=run_soup_meter']),('rows_avx512',[])]:
        compile(cc,Path(name+'.cpp'),out/(name+'_x.obj'),opts)
        print(cc,name,flush=True)
    link(cc,'rows.exe',{rule:out/'rows_avx512_x.obj'})
    link(cc,'duel_rows.exe',{src/'cli/main.cpp':out/'duel.obj',rule:out/'rows_avx512_x.obj'})
    sp.run([out/'duel_rows.exe','test'],check=True)
def more(cc):
    out=Path(cc)
    compile(cc,Path('paired.cpp'),out/'paired.obj')
    runtime=[] if cc=='gcc' else [Path(sp.check_output(['clang++','-print-resource-dir'],text=True).strip())/'lib/windows/clang_rt.builtins-x86_64.lib']
    run([tool[cc],*[obj(cc,p)for p in sources() if p.name!='main.cpp'],out/'soup_engine_p_x.obj',out/'meter_x.obj',out/'paired.obj',*runtime,'-o',out/'paired.exe'])
if __name__=='__main__':
    prepare();generate();meter()
    if 'pair' not in sys.argv:
        with cf.ThreadPoolExecutor(max_workers=2)as pool:list(pool.map(extra,['clang','gcc']))
    if 'build' not in sys.argv:
        for cc in ('clang','gcc'):more(cc)
        for cc in ('clang','gcc'):
            with open('paired_'+cc+'.csv','w')as f:sp.run([Path(cc)/'paired.exe'],stdout=f,check=True)

"""Windows x64. Run in an isolated directory containing upstream at the pinned revision."""
from pathlib import Path
import subprocess as sp,sys,os,shutil,re,concurrent.futures as cf
pin="bd6344feb268264ce9bf8090512e958d4580bb93"
up=Path('upstream')
src=up/'src'
soup=src/'engines/soup_engine.cpp'
rule=src/'rules/rule_kernels_avx512.cpp'
tool={'gcc':'g++','clang':'clang++'}
def run(cmd):
    r=sp.run([str(i) for i in cmd],capture_output=True,text=True,errors='replace')
    if r.returncode:
        print(cmd,r.stdout[-700:],r.stderr[:1300],flush=True)
        r.check_returncode()
def compile(cc,s,o,extra=()):
    flags=['-std=c++20','-O3','-DNDEBUG','-Iupstream/include','-Iupstream/src/engines','-Iupstream/src/rules','-D_CRT_SECURE_NO_WARNINGS']
    if 'avx512' in s.name: flags+=['-mavx512f','-mavx512bw','-mavx512dq','-mavx512vl','-mbmi2']
    if 'avx2' in s.name: flags+=['-mavx2','-mbmi2']
    run([tool[cc],*flags,*extra,'-c',s,'-o',o])
def obj(cc,p):
    if cc=='gcc':
        return Path('gcc/CMakeFiles')/('golx.dir' if p.stem=='main' else 'golx_lib.dir')/p.relative_to(up).with_suffix('.cpp.obj')
    return Path(cc)/(p.stem+'.obj')
def sources():
    z=(up/'CMakeLists.txt').read_text()
    return [src/p for p in re.findall(r'src/([\w/]+\.cpp)',z.split('set(GOLX_CANDIDATE_SOURCES')[1].split(')')[0])]+[src/'cli/main.cpp']
def link(cc,out,repl):
    runtime=[] if cc=='gcc' else [Path(sp.check_output(['clang++','-print-resource-dir'],text=True).strip())/'lib/windows/clang_rt.builtins-x86_64.lib']
    run([tool[cc],*[repl.get(p,obj(cc,p)) for p in sources()],*runtime,'-o',Path(cc)/out])
def build_clang():
    cc='clang';Path(cc).mkdir(exist_ok=True)
    def task(p):
        if obj(cc,p).exists():return
        compile(cc,p,obj(cc,p));print('compiled',p,flush=True)
    with cf.ThreadPoolExecutor(max_workers=3) as pool:list(pool.map(task,sources()))
    link(cc,'golx.exe',{})
def prepare():
    if not up.exists():sp.run(['git','clone','https://github.com/JDK8u341/gol-search.git',str(up)],check=True);sp.run(['git','-C',str(up),'checkout','--detach',pin],check=True)
    if sp.check_output(['git','-C',str(up),'rev-parse','HEAD'],text=True).strip()!=pin:raise SystemExit('Unexpected revision, use a clean directory')
    run(['git','-C',str(up),'diff','--exit-code','HEAD','--','src','include','CMakeLists.txt'])
def gcc():
    run(['cmake','-S','upstream','-B','gcc','-G','MinGW Makefiles','-DCMAKE_BUILD_TYPE=Release','-DGOLX_ENABLE_CUDA=OFF','-DGOLX_ENABLE_JIT=OFF'])
    run(['cmake','--build','gcc','--target','golx','--parallel','4'])
if __name__=='__main__':
    prepare()
    if 'gcc'in sys.argv:gcc()
    if 'clang'in sys.argv:build_clang()

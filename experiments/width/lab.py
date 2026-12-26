"""Driver for the Zen 4 investigation. Python 3.10+, standard library only.
Each command uses its own new subdirectory of runs/. Never edits the archive.
"""
from pathlib import Path
import argparse, csv, os, hashlib, shutil, subprocess, sys, tempfile
ROOT=Path(__file__).resolve().parent
SRC=ROOT/'src'
RAW=ROOT/'raw'
RESULTS=ROOT/'results'
OPTIONS=['-std=c++17','-O3','-mtune=znver4','-mxsave','-fno-unroll-loops','-Wall','-Wextra','-D_CRT_SECURE_NO_WARNINGS']
EXTRAS=['prefetch','density','leadbyte','walk','padding']
def scratch(label):
    base=ROOT/'runs'
    base.mkdir(exist_ok=True)
    path=Path(tempfile.mkdtemp(prefix=label+'-',dir=base))
    print('New run:',path,flush=True)
    return path
def invoke(path,cmd,log=None):
    if log is None:print('>',*cmd,flush=True)
    subprocess.run(list(map(str,cmd)),cwd=path,check=True,stdout=log,stderr=subprocess.STDOUT if log else None)
def py(path,script,*args):
    invoke(path,[sys.executable,'-B',script+'.py',*args])
def load_jobs():
    with (RESULTS/'inventory.csv').open()as f:return list(csv.DictReader(f))
def copycode(dest):
    shutil.copytree(SRC,dest,dirs_exist_ok=True)
def compiler(c):
    result=shutil.which('g++' if c=='gcc' else 'clang++')
    if not result:raise SystemExit(f'{c} toolchain not found in PATH')
    return result
def build_simple(path,c,src):
    invoke(path,[compiler(c),'-std=c++17','-O3','-Wall','-Wextra',src+'.cpp','-o',src+'-'+c+'.exe'])
    return path/(src+'-'+c+'.exe')
def demo(cpu,c):
    p=scratch('demo')
    copycode(p)
    ex=build_simple(p,c,'example')
    invoke(p,[ex])
    rep=build_simple(p,c,'repro')
    invoke(p,[rep]+([cpu] if cpu is not None else []))
def build(path,requested,do_check):
    copycode(path)
    recipes={}
    def make(target,c,sources):
        out=path/(target+'.exe')
        invoke(path,[compiler(c),*OPTIONS,*sources,'-o',out])
        recipes[target]=out
    ordinary=[j for j in requested if j['experiment'] not in EXTRAS+['life','direction','application','layout']]
    standard=bool(ordinary or any(j['experiment'] in ('application','layout','direction') for j in requested))
    if standard:
        py(path,'generate')
        py(path,'plans')
        if ordinary:make('bench','gcc',['bench.cpp','loops.S'])
        if any(j['experiment']=='layout' for j in requested):make('layout','gcc',['layout.cpp','loops.S'])
    for c in ('gcc','clang'):
        names={j['experiment'] for j in requested if j['compiler']==c}
        if 'life' in names:make('life-'+c,c,['life.cpp'])
        if names.intersection(('direction','application')):
            make('app-'+c,c,['-DTEST_APP','bench.cpp','loops.S'])
            # The earlier version used an unrolled forward pass and simple
            # reverse loops. Preserve that variant for the first direction scan.
            legacy=path/'baseline'
            for name in ['bench.cpp','list.inc']:shutil.copyfile(path/name,legacy/name)
            make('baseline-'+c,c,['-DTEST_APP','baseline/bench.cpp','loops.S'])
    for name in EXTRAS:
        if any(j['experiment']==name for j in requested):
            py(path,name)
            make(name,'gcc',['bench.cpp','loops.S'])
    if do_check:
        # Lightweight smoke tests. Run the embedded kernel/API checks from each
        # compiled harness with a two-round, 8 KiB plan. The real runs use
        # their own complete plans. The 64 MiB read orders are verified at generation.
        for c in ('gcc','clang'):
            invoke(path,[build_simple(path,c,'example')])
            build_simple(path,c,'repro')
        (path/'check.txt').write_text('check 8192 0 8192 1048576 y_copy z_copy\n',encoding='ascii')
        for name,exe in recipes.items():
            if name=='layout' or name.startswith('life-'):continue
            invoke(path,[exe,'check.txt','check-'+name+'.csv',str(do_check-1),'1','2'])
    return recipes
def measure(path,jobs,cpu=None,checkonly=False):
    if os.name!='nt':raise SystemExit('Full harness requires Windows x86-64. Use analyze anywhere.')
    recipes=build(path,jobs,((cpu if cpu is not None else 0)+1) if checkonly else 0)
    if checkonly:return
    for job in jobs:
        name,c=job['experiment'],job['compiler']
        seed,n,thread=job['seed'],job['rounds'],job['cpu'] if cpu is None else str(cpu)
        out=name+'-'+seed+'.csv'
        if name=='layout':args=[recipes[name],thread,seed,out]
        elif name=='life':args=[recipes['life-'+c],thread,seed,n,out]
        else:
            key=name if name in EXTRAS else 'bench'
            if name in ('application','direction'):
                key=('baseline-' if int(seed)<151 else 'app-')+c
            args=[recipes[key],name+'.txt',out,thread,seed,n]
        invoke(path,args)
        with (path/out).open()as f:total=sum(1 for _ in f)-1
        if total!=int(job['data_rows']):
            print(f'{out}: {total} data rows, archived run had {job["data_rows"]}. A pilot class may be absent.')
    print('New samples in',path)
def check_manifest():
    count=0
    for row in (ROOT/'SHA256SUMS.txt').read_text(encoding='ascii').splitlines():
        h,name=row.split('  ',1)
        file=ROOT/name
        if not file.is_file() or hashlib.sha256(file.read_bytes()).hexdigest()!=h:
            raise SystemExit('File missing or changed: '+name)
        count+=1
    print('Files verified:',count)
def analyze(folder):
    p=scratch('analysis')
    folder=Path(folder).resolve() if folder else RAW
    for j in load_jobs():
        name=j['experiment']+'-'+j['seed']+'.csv'
        for src in [folder/name]+([folder/(name+'.screen')] if int(j['pilot']) else []):
            if not src.exists():raise SystemExit('Full run required, missing '+str(src))
            # Copies protect both measured files and the archive from edits.
            shutil.copyfile(src,p/src.name)
    jobs=['inventory','aggregate','holdout','contrast','views','within_analysis','streams','app_stats','life_stats',
          'natural','align_stats','direction_stats 141','direction_stats 151','prefetch_stats','density_stats',
          'leadbyte_stats','walk_stats','padding_stats','checks']
    for task in jobs:
        script,*args=task.split()
        print(task,flush=True)
        with (p/(task.replace(' ','-')+'.log')).open('w',encoding='utf-8')as f:
            env=os.environ.copy();env['PYTHONIOENCODING']='utf-8'
            result=subprocess.run([sys.executable,'-B',str(SRC/(script+'.py')),*args],cwd=p,env=env,stdout=f,stderr=subprocess.STDOUT)
        if result.returncode:
            raise SystemExit('Analysis failed. See '+str(p/(task.replace(' ','-')+'.log'))+'. Check for absent pilot groups.')
    print((p/'checks.log').read_text(encoding='utf-8'))
    print((p/'contrast.log').read_text(encoding='utf-8'))
    if folder==RAW:
        print('Additional replay on CPU 8',flush=True)
        invoke(p,[sys.executable,'-B',SRC/'contrast.py',ROOT/'samples'/'cpu8'/'holdout-51.csv'])
        diff=[]
        for f in sorted(RESULTS.iterdir()):
            if f.suffix not in ('.csv','.json'):continue
            if not (p/f.name).is_file() or f.read_bytes()!=(p/f.name).read_bytes():diff.append(f.name)
        if diff:print('Byte-level differences (may be float formatting, row order or Python version):',diff)
        else:print('All recomputed CSV/JSON summaries match the archive byte for byte.')
    print('Outputs in',p)
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',nargs='?',default='demo',choices=['verify','demo','analyze','build','run'])
    parser.add_argument('selection',nargs='?',help='run: all, experiment name or numeric seed. analyze: folder of full fresh run')
    parser.add_argument('--cpu',type=int,default=None,help='Override the logical CPU id for this process only')
    parser.add_argument('--compiler',choices=['gcc','clang'],default='gcc',help='demo only')
    a=parser.parse_args()
    if a.cpu is not None and not 0<=a.cpu<64:parser.error('Choose a logical CPU from 0 through 63')
    if a.action=='verify':check_manifest()
    elif a.action=='analyze':analyze(a.selection)
    elif a.action=='demo':demo(a.cpu,a.compiler)
    else:
        jobs=load_jobs()
        if a.action=='run' and a.selection!='all':
            jobs=[j for j in jobs if a.selection in (j['experiment'],j['seed'])]
            if not jobs:parser.error('run needs a valid experiment name, seed or all. See results/inventory.csv')
        measure(scratch(a.action),jobs,a.cpu,a.action=='build')
if __name__=='__main__':main()

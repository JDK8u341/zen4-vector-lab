"""Command line interface for the Zen 4 measurement archive (Python 3.10+)."""
import argparse,os,csv,hashlib,shutil,tempfile,subprocess as sp,sys,zipfile
from pathlib import Path
root=Path(__file__).resolve().parent
source=root/'src'
sys.dont_write_bytecode=True
sys.path.insert(0,str(source))
def sha(file):
    h=hashlib.sha256()
    with open(file,'rb')as f:
        for block in iter(lambda:f.read(1048576),b''):h.update(block)
    return h.hexdigest()
def verify():
    n=0
    for line in (root/'SHA256SUMS').read_text(encoding='utf-8').splitlines():
        want,rel=line.split('  ',1)
        target=root/rel
        if not target.is_file() or sha(target)!=want:raise SystemExit('File changed or missing: '+rel)
        n+=1
    with zipfile.ZipFile(root/'previous/Zen4-lab.zip')as z:
        if z.testzip() is not None:raise SystemExit('Damaged historical archive')
    print('Verified',n,'files and the historical archive.')
def workspace(label,copy=True):
    out=root/'runs';out.mkdir(exist_ok=True)
    d=Path(tempfile.mkdtemp(prefix=label+'-',dir=out))
    print('New working directory:',d,flush=True)
    if copy:
        for f in source.iterdir():
            if f.is_file():shutil.copyfile(f,d/f.name)
    os.chdir(d)
    return d
def run(*args):
    # No shell command strings, and no global machine-state changes.
    print('+',' '.join(map(str,args)),flush=True)
    sp.run([str(x)for x in args],check=True)
def analyze():
    import study
    verify()
    d=workspace('reanalysis',False)
    study.inventory(root/'raw',root/'plans',d/'inventory.csv')
    study.analyze(root/'raw',d/'inventory.csv',d/'results',root/'previous/Zen4-lab.zip')
    files=[Path('inventory.csv')]+[Path('results')/p.name for p in (root/'results').glob('*.csv')]
    changed=[str(p)for p in files if sha(root/p)!=sha(d/p)]
    if changed:raise SystemExit('Differences: '+str(changed))
    print('All',len(files),'inventories and summaries reproduce byte for byte.')
def build(what='plain',compiler='gcc'):
    run(sys.executable,'kern.py')
    run(sys.executable,'plans.py')
    if what in ('autoint','autofp'):
        run(sys.executable,'autobuild.py')
        return './auto.exe'
    if what in ('bytesg','bytesc'):
        run(sys.executable,'sum_build.py',what[-1])
        return './byte'+what[-1]+'.exe'
    feature=[]
    if what in ('nativefp','nativeint','fixfp','steadyfp'):
        feature=['-DGUIDE_API']
        if what in ('fixfp','steadyfp'):feature.append('-DAFTER_API')
    cc='clang++' if compiler=='clang' else 'g++'
    run(cc,'-O3','-std=c++17','-mxsave','-mtune=znver4','-D_CRT_SECURE_NO_WARNINGS',
        *feature,'pairs.cpp','read.S','-o','pairs.exe','-lpsapi')
    return './pairs.exe'
def capture(exe,plan,file,meta):
    run(exe,plan,file,*[meta[k]for k in ('cpu','seed','blocks','minMiB','start_lines','prime')])
def demo(cpu):
    import stats_pair as st
    workspace('demo')
    exe=build()
    chosen={
        'confirm':['k65536_null','k65536_same','k65536_late','k65536_ymm','k65536_mixed','k4096_same','k4096_edge','k65536_edge'],
        'equal':['k4096_extra_d512_f2_l0','k4096_extra_d511_f2_l0','k4096_extra_d512_f2_l1'],
        'orderonly':['k65536_seq'],
        'alignment':['k8_d1_Z','k8_d32_Y']}
    rows=[]
    for name,tags in chosen.items():
        chosen_rows=[name+'_'+l for l in Path(name+'.txt').read_text().splitlines() if l and l.split()[0]in tags]
        assert len(chosen_rows)==len(tags)
        rows+=chosen_rows
    Path('demo.txt').write_text('\n'.join(rows)+'\n',encoding='ascii')
    capture(exe,'demo.txt','demo-8745.csv',dict(cpu=cpu,seed=8745,blocks=12,minMiB=32,start_lines=0,prime=1))
    data=st.get('demo');st.write('demo',data);st.show('demo',data)
def repeat(plan,seed,cpu,all_runs):
    import stats_pair as st
    with open(root/'inventory.csv',newline='')as f:
        chosen=[r for r in csv.DictReader(f)if r['plan']==plan and (seed is None or int(r['seed'])==seed)]
    if not chosen:raise SystemExit('Unknown plan or seed. See inventory.csv.')
    if not all_runs:chosen=chosen[:1]
    for compiler in sorted({r['compiler']for r in chosen}):
        workspace(plan+'-'+compiler)
        exe=build(plan,compiler)
        if (root/'plans'/(plan+'.txt')).read_bytes()!=Path(plan+'.txt').read_bytes():raise SystemExit('Plan mismatch')
        for r in chosen:
            if r['compiler']!=compiler:continue
            if cpu is not None:r['cpu']=cpu
            capture(exe,plan+'.txt',plan+'-'+r['seed']+'.csv',r)
        data=st.get(plan);st.write(plan,data)
        print('Result:',Path.cwd()/(plan+'-results.csv'))
def main():
    p=argparse.ArgumentParser(description=__doc__)
    s=p.add_subparsers(dest='action',required=True)
    for k in ('verify','analyze','audit','list'):s.add_parser(k)
    t=s.add_parser('test');t.add_argument('compilers',nargs='*')
    d=s.add_parser('demo');d.add_argument('--cpu',type=int,default=4)
    r=s.add_parser('run')
    r.add_argument('name');r.add_argument('--seed',type=int);r.add_argument('--cpu',type=int)
    r.add_argument('--all',action='store_true',help='repeat every recorded start for one plan')
    a=p.parse_args()
    if a.action=='verify':return verify()
    if a.action=='analyze':return analyze()
    if a.action=='list':return print((root/'inventory.csv').read_text())
    if a.action=='audit':
        import audit
        workspace('audit')
        return print(audit.check(str(root/'evidence/loop-evidence.asm'),str(root/'evidence/clang-evidence.asm')))
    if os.name!='nt':raise SystemExit('Building this benchmark requires Windows x64. Analysis does not.')
    if a.action=='test':
        workspace('test')
        return run(sys.executable,'test_api.py',*a.compilers)
    if a.action=='demo':return demo(a.cpu)
    return repeat(a.name,a.seed,a.cpu,a.all)
if __name__=='__main__':main()

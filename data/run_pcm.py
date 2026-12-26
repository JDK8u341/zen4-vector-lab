"""Summarize sanitized AMD uProfPcm exports. Acquisition is explicit and optional."""
import sys,csv,os,statistics as st,subprocess as sp
from pathlib import Path
from counters import save,analyze
def collect(out):
    pcm=Path(os.environ.get('UPROF_PCM',r'C:\Program Files\AMD\AMDuProf\bin\AMDuProfPcm.exe'))
    if not pcm.exists():sys.exit('AMD uProfPcm unavailable. For analysis use python run_pcm.py')
    binary=Path('art/profile_max.exe').resolve()
    binary.parent.mkdir(exist_ok=True)
    sp.run(['clang++','-std=c++17','-O3','-mtune=znver4','-fno-unroll-loops',
            '-D_CRT_SECURE_NO_WARNINGS','profile_max.cpp','-o',str(binary)],check=True)
    out.mkdir(exist_ok=True,parents=True)
    config=Path('pmc/check.ini').resolve()
    for cc,cpu in enumerate((4,8,12)):
        for batch in ([32,256]if cc%2==0 else [256,32]):
            label=f'max{batch}_{cpu:02d}'
            logfile=out/(label+'.log')
            folder=(out/label).resolve()
            if (out/(label+'.counts')).exists() and (out/(label+'.marks')).exists():continue
            args=[str(pcm),'--config','core='+str(config),'-u','1','-c','core='+str(cpu),'-x',str(cpu),
                '-I','16','-T','-O',str(folder),'--',str(binary),str(cpu),'8',str((cc+(batch==32))%2),str(batch)]
            with logfile.open('xb') as f,logfile.with_suffix('.stderr').open('xb')as er:
                sp.run(args,stdout=f,stderr=er,check=True)
            save(logfile)
            print('captured',label,flush=True)
def write(path,rows):
    with path.open('w',encoding='utf-8',newline='')as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
def summarize(root=Path('pmc'),export=True):
    allph=[];overview=[]
    for label,prefix,expected in [('v1','check',24.),('direct','max32_',20.),('tiled','max256_',15.)]:
        fs=[root/(prefix+str(c).zfill(2)+'.marks') for c in (4,8,12)]
        rs=[z for f in fs for z in analyze(f,expected_fast=expected)]
        assert len(rs)==96
        for v in rs:
            assert v['windows']>0 and v['generations']>0 and v['cyc']>0
            allph.append(dict(benchmark=label,**v))
        stats={}
        for name in ('old','fast'):
            rec=[v for v in rs if v['name']==name]
            assert len(rec)==48
            stats.update({name+'_'+k:st.median(x[k] for x in rec)for k in ('ins','cyc','ld','br','ipc','ops','gcell_s')})
        pairs=[];strict=[]
        for i in range(0,len(rs),4):
            z=rs[i:i+4]
            assert ''.join(v['name'][0]for v in z)in ('offo','foof')
            assert len({(v['session'],v['round'],v['delta'])for v in z})==1
            def avg(n):return st.mean(v['cyc']for v in z if v['name']==n)
            pairs.append(avg('old')/avg('fast'))
            if all(v['passed'] for v in z):strict.append(pairs[-1])
        row=dict(benchmark=label,blocks=len(pairs),ratio=st.median(pairs),strict_n=len(strict),
                strict_ratio=st.median(strict)if strict else 0.,**stats)
        overview.append(row)
        print(label,'all',len(pairs),round(row['ratio'],4),'strict',len(strict),round(row['strict_ratio'],4),
            {k:round(v,3)for k,v in stats.items()if not k.endswith(('ops','gcell_s'))})
    if export:
        write(root/'count_summary.csv',overview)
        write(root/'all_phases.csv',allph)
    return overview
if __name__=='__main__':
    root=Path(sys.argv[2]if len(sys.argv)>2 else 'pmc')
    if 'collect' in sys.argv:
        if len(sys.argv)!=3:sys.exit('python run_pcm.py collect new-directory')
        collect(root)
        # Reuse the original V1 markers only for cross-checking the V1 row.
        if root!=Path('pmc'):
            import shutil
            for p in [*Path('pmc').glob('check*.counts'),*Path('pmc').glob('check*.marks')]:
                if not (root/p.name).exists():shutil.copyfile(p,root/p.name)
    summarize(root)

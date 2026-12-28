"""Offline recomputation. Never overwrite the captured evidence or start a benchmark."""
from pathlib import Path
import os,shutil,sys,csv,math,itertools,hashlib
def verify():
    files=Path('MANIFEST.sha256').read_text(encoding='ascii').splitlines()
    for line in files:
        h,p=line.split('  ',1)
        if hashlib.sha256(Path(p).read_bytes()).hexdigest()!=h:raise SystemExit('checksum mismatch '+p)
    print(len(files),'files OK',flush=True)
def derive():
    import checks,return8,cadence,blend,fetch,pack,cpp,capacity,record,filter,exact,fixedmask,wide,narrow,expand,cppselect,merge,real,fair,bridge,breaks,schedule,dest,isolate,opmodel,pmcread,windows,maskmove,phasegrid,empties
    from pair import summary
    checks.audit()
    checks.clusters()
    return8.analyze()
    for name in ('cadence','step'):cadence.report(name,'wsl')
    blend.report('wsl');summary('forms');isolate.report();summary('duration','bare')
    for plat in ('wsl','win'):
        print('Rebuilding',plat,flush=True)
        for mod in [fetch,pack,capacity,record,filter,exact,fixedmask,wide,narrow,expand,breaks,schedule,dest,maskmove]:
            mod.report(plat)
        for tool in ('gcc','clang'):
            for mod in [cpp,cppselect,merge,real,fair,bridge,phasegrid]:mod.report(tool,plat)
        summary('duration',plat)
    empties.report();opmodel.fit()
    for exp in ('stride','stride2','wide','pack','breaks'):
        pmcread.report(exp);windows.report(exp)
def equal(a,b):
    if a==b:return True
    try:return math.isclose(float(a),float(b),rel_tol=1e-9,abs_tol=1e-9)
    except (TypeError,ValueError):return False
def compare(src):
    n=0
    for p in Path('result').glob('*.csv'):
        if p.name=='occupancy.csv':continue
        with p.open(newline='',encoding='utf8')as f,(src/p.name).open(newline='',encoding='utf8')as g:
            for j,(a,b) in enumerate(itertools.zip_longest(csv.DictReader(f),csv.DictReader(g))):
                if a is None or b is None or a.keys()!=b.keys() or not all(equal(a[k],b[k])for k in a):
                    raise ValueError((p.name,j+2))
        n+=1
    print('Recomputed and verified',n,'CSV tables.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run with assertions enabled')
    here=Path(__file__).resolve().parent;os.chdir(here)
    if Path('MANIFEST.sha256').exists():verify()
    if '--check-only' in sys.argv:sys.exit()
    dst=Path(sys.argv[1] if len(sys.argv)>1 else 'rebuilt').resolve()
    dst.mkdir(parents=True,exist_ok=False)
    for d in ['ref','raw']:shutil.copytree(d,dst/d,ignore=shutil.ignore_patterns('__pycache__'))
    (dst/'result').mkdir()
    # Generated independently by empty.c from the deterministic input generator.
    shutil.copyfile('result/occupancy.csv',dst/'result/occupancy.csv')
    os.chdir(dst);derive();compare(here/'result')

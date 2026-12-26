"""Check package integrity, original function hashes, PMU and distribution invariants.
Run before rebuilding tables. --data checks invariants even if regenerated CSVs
have a different floating-point representation or newline convention.
"""
from pathlib import Path
import hashlib,json,sys,csv,re,os,math
from statistics import median
from audit import extract,raw,delta
from tabulate import read,groups
from events import names
root=Path(__file__).resolve().parent
def check(cond,message):
    if not cond:raise ValueError(message)
def digest(path):
    h=hashlib.sha256()
    with path.open('rb')as f:
        for block in iter(lambda:f.read(1024**2),b''):h.update(block)
    return h.hexdigest()
def sums(manifest):
    lines=manifest.read_text(encoding='utf-8').splitlines()
    for l in lines:
        v,k=l.split('  ',1)
        path=(root/k).resolve()
        check(path.is_relative_to(root) and path.is_file(),k)
        check(digest(path)==v,'hash mismatch '+k)
    print('Verified',len(lines),'files against',manifest.name)
def verify():
    data=extract('archive/original.asm')
    au=json.loads(Path('audit.json').read_text())
    check(len(au)==563 and sum('single_bit_at'in q for q in au.values())==78,'audit')
    for layer,n in [(0,'orig'),(1,'alt')]:
        for j in range(4):
            for i in range(2):
                b=raw(data[f'equal_extra_{layer}_{j}_{i}'])
                check(hashlib.sha256(b).hexdigest()==au[n+str(j)+str(i)]['sha256'],'mismatched archived loop')
    a,b=[raw(data['equal_extra_0_2_'+s])for s in ['0','1']]
    check(delta(a,b)==[(100,68,69)]and len(a)==149,'bit')
    for s,x in [('0',a),('1',b)]:
        t=extract(f'place/orig2{s}.asm')
        check(raw(t['target'])==x,'ELF function')
    sessions=read('results/sessions.csv')
    n=0
    for r in sessions:
        f=Path('native')/(r['session']+'.counts')
        g=r['group']
        with f.open(newline='')as z:
            q=csv.reader(z);check(next(q)==['t',*names(g)],str(f))
            rows=[list(map(int,t))for t in q]
        check(len(rows)==r['windows'],str(f))
        if g.startswith('balance'):
            check(all(v[3]==sum(v[4:])for v in rows),'event partition')
        n+=len(rows)
    v=read('native/pairs.csv')
    check(len(v)*4==sum(s['segments']for s in sessions),'sessions')
    v=[x for x in v if x['test']=='main']
    good=[x for x in v if x['ok']]
    for sample,count,wins,y in [(v,164,160,1.23891523618),(good,79,79,1.25117740133)]:
        check(len(sample)==count and sum(x['rate']>1 for x in sample)==wins,'main count')
        check(abs(median(x['rate']for x in sample)-y)<1e-6,'main rate')
    files=sorted(Path('place').glob('same_*.csv'))
    x=[read(f)for f in files]
    check(len(files)==6 and all(len({r['pc']for r in z})==1 for z in x) and sum(map(len,x))==2688,'same virtual PC')
    w=[q for q in read('results/holdout.csv')if q['kind']=='new']
    check(len(w)==480 and sum(q['rate15']==q['pred']for q in w)==467 and all(q['L2']==q['burst']==q['pred']for q in w),'holdout')
    win=read('dense/cells.csv')
    check(sum(v['count']for v in win)==3354546 and sum(v['stale']for v in win)==78,'counter windows')
    for os in ('win','guest'):
        check(sum(x['n']for x in read('suffix-'+os+'/suffix.csv'))==2211840,'suffix')
    check(len(read('fusion-blocks.csv'))==4608,'fused')
    check(len(read('transfer-blocks.csv'))==3456,'transfer')
    for folder in ['place','self','windows']:
        for p in Path(folder).glob('*_*.plan'):
            with p.with_suffix('.csv').open() as fp:
                runs=csv.DictReader(fp);nr=0
                for r in runs:
                    if folder!='windows':
                        check(int(r['running'])>0 and r['enabled']==r['running'],str(p))
                    nr+=1
            check(nr==len(p.read_text().splitlines())*4,'length mismatch '+str(p))
    eff=read('results/effects.csv')
    check(sum(r['pairs']for r in eff if r['source']=='uProf')==sum(s['segments']for s in sessions)//4,'uProf count')
    print('Verified',len(sessions),'uProf sessions,',n,'intervals;',len(eff),'summary rows')
    print('Verified the one-bit change, fixed addresses within each process, thresholds, suffix windows and nonmultiplexed groups.')
if __name__=='__main__':
    os.chdir(root)
    if '--data' not in sys.argv:
        sums(Path('SHA256SUMS.txt'))
        if Path('RAW-SHA256SUMS.txt').exists():sums(Path('RAW-SHA256SUMS.txt'))
    verify()

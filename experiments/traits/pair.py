"""Run interleaved ABBA/BAAB self-only PMU comparisons. Windows uses elapsed time."""
from pathlib import Path
import subprocess as sp, sys, os, csv, gzip, io, random, json, re, math, time
from collections import defaultdict
from statistics import median as M
from ref.events import codes,names
W=os.name=='nt'
XT='.exe' if W else ''
PLAT='win' if W else 'wsl'
for x in ('bin','raw','result'):Path(x).mkdir(exist_ok=True)
def cmd(*args):
    return sp.run([str(x)for x in args],check=True)
def load(p):
    with (gzip.open(p,'rt') if str(p).endswith('.gz') else open(p,'r',encoding='utf-8-sig',newline='')) as f:
        yield from csv.DictReader(f)
def save(p,rows):
    rows=list(rows)
    keys=list(dict.fromkeys(k for r in rows for k in r))
    with open(p,'w',newline='',encoding='utf-8')as f:
        out=csv.DictWriter(f,keys)
        out.writeheader();out.writerows(rows)
def compile_(name='ref',extra=(),symbols=None,patch=None,flags=()):
    code=Path('ref/measure.c').read_text()
    assert code.count('base+(size_t)line*64;')==1
    code=code.replace('base+(size_t)line*64;','base+line;')
    if patch:code=patch(code)
    root=Path('bin')/(name+'_src')
    root.mkdir(exist_ok=True)
    pro=root/'measure.c'
    (root/'loops.inc').write_bytes((''.join('K('+x+')\n' for x in symbols).encode() if symbols else Path('ref/loops.inc').read_bytes()))
    pro.write_bytes(code.encode())
    target=Path('bin')/(name+XT)
    cmd('gcc','-std=gnu11','-O3','-Wall','-Wextra','-mtune=generic','-Iref',*flags,pro,*(extra or ('ref/loops.S',)),'-o',target)
    return target
def plan(exe,nm,orders,cpu,force=False):
    # Each tuple consists of label, KiB, start offset (bytes), A, dA, B, dB,
    # event group, MiB processed per measured leg and starting side.
    dst=Path('raw')/(nm+'.csv.gz')
    if dst.exists() and not force:raise RuntimeError(dst)
    sz=max(x[1]for x in orders)
    buf=[]
    for lab,k,p,a,d,b,e,g,mib,f in orders:
        ev=','.join('%x'%q for q in codes(g)) if not W else '-'
        buf.append(f'{lab} {k} {p} {a} {d} {b} {e} {g} {ev} {mib} {f}\n')
    t=Path('bin')/(nm+'.plan')
    t.write_bytes(''.join(buf).encode())
    raw=sp.check_output([str(exe),str(cpu),str(sz),str(t)])
    if len(raw.splitlines())!=len(orders)*4+1:raise ValueError(nm)
    dst.write_bytes(gzip.compress(raw,compresslevel=3,mtime=0))
    return dst
def run(exe,name,design,nrep=6,cpus=(4,10,0,8,2,6),seed=87694,force=False):
    t=time.perf_counter()
    for i,cpu in enumerate(cpus):
        orders=[]
        rng=random.Random(seed+329*i)
        for j in range(nrep):
            batch=list(design(i,j,cpu,rng))
            assert len({a[0]for a in batch})==len(batch)
            blocks=[(f'{a[0]}:{i}:{j}',*a[1:],(i+j+k)%2)for k,a in enumerate(batch)]
            rng.shuffle(blocks)
            orders.extend(blocks)
        plan(exe,f'{name}-{PLAT}-{i:02}',orders,cpu,force)
        print(name,PLAT,i,cpu,len(orders),'pairs',round(time.perf_counter()-t,2),'s',flush=True)
def readpairs(name,platform='wsl',path='raw'):
    paths=sorted(Path(path).glob(name+'-'+platform+'-??.csv.gz'))
    if not paths:raise RuntimeError((name,platform))
    for p in paths:
        rows=iter(load(p))
        for base in rows:
            seq=[base]+[next(rows) for _ in range(3)]
            a,b=([x for x in seq if int(x['side'])==s]for s in range(2))
            assert all(len(v)==2 and v[0]['fn']==v[1]['fn']for v in (a,b))
            assert [int(x['seq']) for x in seq]==list(range(4))
            assert ''.join(x['side'] for x in seq) in ('0110','1001')
            assert all(r['label']==base['label'] and int(r['enabled'])==int(r['running'])for r in seq)
            tag,i,j=base['label'].rsplit(':',2)
            u=dict(tag=tag,run=int(i),rep=int(j),first=int(base['side']),cpu=int(base['cpu']),pos=int(base['line']),kib=int(base['kib']),A=a[0]['fn'],B=b[0]['fn'],dA=int(a[0]['delta']),dB=int(b[0]['delta']),group=base['group'])
            lines=int(base['kib'])*16*int(base['passes'])
            for k,v in [('A',a),('B',b)]:
                u[k+'GBs']=math.sqrt(math.prod(64*lines/float(x['ns']) for x in v))
                if platform=='wsl':
                    assert all(int(x['running'])>0 for x in v)
                    for counter,h in enumerate(names(base['group'])):
                        vals=[int(x[f'c{counter}'])/lines for x in v]
                        u[k+h]=math.sqrt(math.prod(vals)) if h=='cyc' else sum(vals)/2
            u['speed']=u['BGBs']/u['AGBs']
            if platform=='wsl':u['rate']=u['Acyc']/u['Bcyc']
            yield u
def grouped(rows,*fields):
    g=defaultdict(list)
    for r in rows:g[tuple(r[k]for k in fields)].append(r)
    return g
def med(rows,key):
    return M(float(x[key]) for x in rows)
def summary(name,platform='wsl'):
    out=[]
    for (tag,),a in sorted(grouped(readpairs(name,platform),'tag').items()):
        v={k:a[0][k]for k in ('tag','A','B','dA','dB','kib','group')}
        v['n']=len(a)
        for k in a[0]:
            if k not in v and k not in ('run','rep','pos','first','cpu'):
                v[k]=med(a,k)
        for k in ['rate','speed']:
            if k in v:
                v[k+'win']=sum(r[k]>1 for r in a)
                for b in (0,1):
                    w=[r for r in a if r['first']==b]
                    if w:v[k+str(b)]=med(w,k)
        out.append(v)
    save('result/'+name+'-'+platform+'.csv',out)
    return out

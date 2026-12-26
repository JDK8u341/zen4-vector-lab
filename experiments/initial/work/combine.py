import csv, statistics as st, math, pathlib, collections as co
from pathlib import Path
med=st.median
work=Path('work')
files=['gcc-full','clang-full','clang-2','gcc-2','gcc-3','clang-3']
compilers=['GCC 15.2.0','Clang 22.1.8']
def comp(f):
    return compilers[0] if f.startswith('gcc') else compilers[1]
def run(f):
    return f.split('-')[1].replace('full','1')
res=[]
pts=co.defaultdict(list)
tests=['reg_pop','reg_perm32','byte_8KiB','byte_8KiB+64','byte_8KiB+192','byte_8KiB+2048','byte_256KiB','byte_256KiB+64','byte_256KiB+192','byte_256KiB+2048','byte_4MiB','byte_64MiB','life_bits']
def results(f):
    d=co.defaultdict(dict)
    tags=co.defaultdict(list)
    with (work/(f+'.csv')).open() as src:
        for r in csv.DictReader(src):
            test=r['test']
            ix=int(r['round'])
            assert int(r['cpu'])==4
            k=r['variant']
            assert k not in d[(test,ix)]
            approx=int(r['processed_bytes']) / float(r['seconds'])/1e9 * (8 if test=='life_bits' else 1)
            assert abs(approx-float(r['giga_units_per_s']))<1e-6
            d[(test,ix)][k]=float(r['giga_units_per_s'])
            tags[test].append(r)
            res.append(dict(compiler=comp(f),run=run(f),**r))
    print(f,len(d),len(tags))
    assert len(d)==36*13
    assert set(tests)==set(tags)
    for t in tests:
        seq=[d[t,i+1] for i in range(36)]
        cnt=len(seq[0])
        assert len(tags[t])==cnt*36
        assert cnt==(3 if t.startswith('byte') else 2)
        for k in seq[0]:
            assert all(sum(x['variant']==k and int(x['position'])==p+1 for x in tags[t])==36//cnt for p in range(cnt))
        assert len(set(x['processed_bytes'] for x in tags[t]))==1
        for x in seq:
            pts[comp(f),t].append([x['YMM'],x['ZMM'],x['ZMM']/x['YMM'],x.get('AVX2',math.nan),x['YMM']/x.get('AVX2',math.nan),x['ZMM']/x.get('AVX2',math.nan)])
for f in files: results(f)
def s(c,t):
    p=pts[c,t]
    vals=[med(z) for z in zip(*p)]
    r=[x[2] for x in p]
    b=[med(r[i:i+36]) for i in range(0,len(p),36)]
    q=st.quantiles(r,n=4,method='inclusive')
    return (*vals,q[0],q[2],sum(v>1 for v in r),b)
for c in compilers:
    print(c)
    for t in tests:
        y,z,r,a,ya,za,q1,q3,w,b=s(c,t)
        print(f'{t:18s} {y:7.2f} {z:7.2f}  Z/Y {r:.4f}  IQR {q1:.3f}..{q3:.3f}   wins {w:3}   runs',*(f'{x:.3f}' for x in b),end='')
        if t.startswith('byte'): print(f'  AVX2 {a:.2f}  Y/A {ya:.3f}  Z/A {za:.3f}',end='')
        print()
assert len(res)==7776
with open('outputs/samples.csv','w',newline='') as fd:
    wt=csv.DictWriter(fd,fieldnames=list(res[0]))
    wt.writeheader()
    wt.writerows(res)
print(len(res),'sample records')


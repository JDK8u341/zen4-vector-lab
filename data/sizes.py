"""Paired full-board comparison at the four original sizes and an extra long row case."""
import csv,sys,statistics as st,subprocess as sp
from pathlib import Path
def tasks():
    for mode in [0,1]:
        for i,cpu in enumerate((4,8,12)):
            for cc in (['clang','gcc']if (i+mode)%2==0 else ['gcc','clang']):
                yield mode,cpu,cc,12,40512+i+mode*3
def run(root):
    root.mkdir(exist_ok=True,parents=True)
    for cc in ('clang','gcc'):
        sp.run(['clang++'if cc=='clang'else'g++','-std=c++17','-O3','-mtune=znver4','-fno-unroll-loops',
                '-D_CRT_SECURE_NO_WARNINGS','sizes.cpp','-o',f'sizes-{cc}.exe'],check=True)
    for mode,cpu,cc,n,seed in tasks():
        file=root/f'run-{cc}-{cpu}-{mode}.csv'
        if file.exists():continue
        sp.run([str(Path(f'sizes-{cc}.exe').resolve()),str(cpu),str(n),str(seed),str(mode),str(file)],check=True)
def summarize(root=Path('sizes'),save=False):
    d={};digests={}
    for mode,cpu,cc,n,seed in tasks():
        file=root/f'run-{cc}-{cpu}-{mode}.csv'
        cases=[(16384,8192,4)]if mode else [(1024,64,512),(4096,512,32),(8192,4096,4),(16384,8192,2)]
        rows=list(csv.DictReader(file.open()))
        assert len(rows)==n*len(cases)*8
        seen=set();balance={}
        for i in range(0,len(rows),2):
            a,b=rows[i:i+2]
            attrs=lambda z:tuple(int(z[x]) for x in ('w','h','g','delta','round','seed','cpu'))
            w,h,g,offset,r,s,c=key=attrs(a)
            assert key not in seen and attrs(b)==key and s==seed and c==cpu
            seen.add(key)
            assert (w,h,g)in cases and offset in (0,64,512,2048) and 0<=r<n
            assert {a['method'],b['method']}=={'0','-1'} and (a['position'],b['position'])==('0','1')
            z=balance.setdefault((w,h,g,offset),[]);z.append(a['method'])
            rates={}
            for rec in (a,b):
                rate=w*h*g*int(rec['hz'])/1e9/int(rec['ticks'])
                assert abs(rate-float(rec['rate']))<1e-6
                assert rec['digest']==digests.setdefault((w,h,g),rec['digest'])
                rates[rec['method']]=rate
            d.setdefault((cc,w,h,g),[]).append((rates['-1'],rates['0']))
        assert all(x.count('0')==x.count('-1')==n//2 for x in balance.values())
    result=[]
    for (cc,w,h,g),pairs in sorted(d.items()):
        a,b=zip(*pairs)
        out=dict(compiler=cc,w=w,h=h,g=g,n=len(pairs),old=st.median(a),fast=st.median(b),
                 ratio=st.median(y/x for x,y in pairs),aggregate_old=st.harmonic_mean(a),
                 aggregate_fast=st.harmonic_mean(b),wins=sum(y>x for x,y in pairs),over200=sum(y>200 for y in b))
        result.append(out)
        print(cc,w,h,g,len(pairs),'%.2f -> %.2f %+.1f%%'%(out['old'],out['fast'],100*out['ratio']-100),out['wins'],out['over200'])
    if save:
        with (root/'results.csv').open('w',newline='')as f:
            w=csv.DictWriter(f,fieldnames=list(result[0]));w.writeheader();w.writerows(result)
    return result
if __name__=='__main__':
    root=Path(sys.argv[1] if len(sys.argv)>1 else 'sizes')
    if 'run'in sys.argv:run(root)
    summarize(root,True)

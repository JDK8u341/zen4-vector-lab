"""Crossovers between the ordinary row layout and transposed bit tiles."""
from pathlib import Path
import csv,sys,subprocess as sp,statistics as st
def tasks():
    for j,g in enumerate([32,256,8,128,16,64,24,1025,1,48,96,4,4096]):
        for i in range(3):
            cpu=(4,8,12)[(i+j)%3]
            for cc in (['clang','gcc']if(i+j)%2 else ['gcc','clang']):
                yield cc,cpu,(24 if g<=64 else 12 if g<=256 else 4),g,913472+cpu
def build():
    for cc in ['clang','gcc']:
        sp.run(['clang++'if cc=='clang'else'g++','-O3','-std=c++17','-mtune=znver4','-fno-unroll-loops','-D_CRT_SECURE_NO_WARNINGS','race.cpp','-o','race-'+cc+'.exe'],check=True)
def collect(folder):
    folder.mkdir(exist_ok=True,parents=True)
    for cc,cpu,n,g,seed in tasks():
        p=folder/f'{cc}-{cpu}-{g}.csv'
        if p.exists():continue
        sp.run([str(Path('race-'+cc+'.exe').resolve()),str(cpu),str(n),str(g),str(seed),str(p)],check=True,stdout=sp.DEVNULL)
        if cpu==12:print('ran',cc,cpu,g,flush=True)
def analyze(folder,strict=True,save=True):
    datasets={};digests={}
    keys=['old','v1','direct','tiled']
    for cc,cpu,n,g,seed in tasks():
        path=folder/f'{cc}-{cpu}-{g}.csv'
        if not strict and not path.exists():continue
        a=list(csv.DictReader(path.open()))
        if not strict and len(a)!=n*16:continue
        assert len(a)==n*16
        seen=set()
        for i in range(0,len(a),4):
            block=a[i:i+4]
            t=int(block[0]['round']),int(block[0]['delta'])
            assert t not in seen and t[1]in (0,64,512,2048) and 0<=t[0]<n
            seen.add(t)
            row={}
            for j,s in enumerate(block):
                assert (int(s['cpu']),int(s['seed']),int(s['generations']),int(s['round']),int(s['delta']),int(s['position']))==(cpu,seed,g,*t,j)
                v=s['variant'];rate=4096*512*g/1e9*int(s['hz'])/int(s['ticks'])
                assert abs(rate-float(s['rate']))<1e-6
                assert s['digest']==digests.setdefault((seed,g),s['digest'])
                row[v]=rate
            assert set(row)==set(keys)
            datasets.setdefault((cc,g),[]).append(row)
        for position in range(4):
            for v in keys:
                assert sum(s['variant']==v and int(s['position'])==position for s in a)==n
    out=[]
    for (cc,g),z in sorted(datasets.items()):
        rec={'compiler':cc,'n':len(z),'generations':g}
        for k in keys:rec[k]=st.median(d[k]for d in z)
        for a,b in [('direct','v1'),('tiled','direct'),('tiled','v1')]:
            rec[a+'_vs_'+b]=st.median(d[a]/d[b] for d in z)
        rec['tiles_win']=sum(d['tiled']>d['direct'] for d in z)
        out.append(rec)
        print(cc,g,len(z),*(round(v,1) for v in list(rec.values())[3:7]),*(round((v-1)*100,1) for v in list(rec.values())[7:10]))
    if strict and save:
        with (folder/'crossovers.csv').open('w',newline='') as f:
            w=csv.DictWriter(f,fieldnames=list(out[0]));w.writeheader();w.writerows(out)
    return out
if __name__=='__main__':
    folder=Path(sys.argv[1]if len(sys.argv)>1 else 'cross')
    if 'run'in sys.argv:build();collect(folder)
    analyze(folder)

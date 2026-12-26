import csv,glob,sys,statistics as st,json,zipfile
from collections import defaultdict
from pathlib import Path
med=st.median
work=Path('work'); out=Path('outputs')
files=['off-gcc-1','off-clang-2','pages-gcc-3','pages-clang-4','all-gcc-5','all-clang-6']
sweep=defaultdict(list); pages=defaultdict(list)
count=0; rows=[]
for name in files:
    mode,compiler,seed=name.split('-')
    if mode=='off':mode='all'
    data=list(csv.DictReader((work/(name+'.csv')).open()))
    assert len(data)==12*(780 if mode=='pages' else 1204),(name,len(data))
    count+=len(data)
    keys=defaultdict(list)
    for r in data:
        vals=list(map(int,[r[k] for k in ['array_KiB','delta_B','passes','ymm_ticks','zmm_ticks','qpc_hz']]))
        n,d,rp,y,z,hz=vals
        assert y>0 and z>0 and hz==10000000 and d%64==0
        assert r['cpu']=='4' and r['seed']==seed
        op,di=r['operation'],r['direction'][0]
        key=compiler,op,n,di,d
        keys[key].append((int(r['round']),int(r['first_bits'])))
        qty=n*1024*rp*hz/1e9
        (pages if mode=='pages' else sweep)[key].append((y/z,qty/y,qty/z))
        rows.append(dict(compiler=compiler,mode=mode,**r))
    for k,l in keys.items():
        assert sorted(v[0] for v in l)==list(range(1,13))
        assert sum(v[1]==512 for v in l)==6
    print(name,len(data),len(keys))
def stat(v):return [round(med(i),5) for i in zip(*v)]
def get(c,op,n,di,d,ds=sweep):return stat(ds[c,op,n,di,d])
def value(*args):return get(*args)[0]
def show():
    print(count,'pairs')
    for c in ['gcc','clang']:
        for n in (8,256):
            for op in ['pop','copy']:
                print(c,n,op)
                for di in 'fb':
                    print(di,'/ -192 to +192 /',*[round(value(c,op,n,di,d),3) for d in range(-192,193,64)])
                for d in [64,128]:
                    print(d,get(c,op,n,'f',d),'4K steps',*[round(value(c,op,n,'f',d+q),3) for q in (-4096,0,4096)])
            print('pages at 0..5 +64',*[round(value(c,'pop',n,'f',4096*p+64,pages),3) for p in range(6)])
        for di in 'fb':
            print(c,'64 MiB',di,*[(k[-1],round(stat(sweep[k])[0],3)) for k in sorted(sweep) if k[:4]==(c,'pop',65536,di)])
            print('overall ',stat([v for k in sweep if k[:4]==(c,'pop',65536,di) for v in sweep[k]]))
    print('first',get('gcc','pop',8,'f',0),'last',get('gcc','pop',8,'f',64))
if __name__=='__main__':
    show()
    assert all(len(v)==24 for v in sweep.values()) and all(len(v)==12 for v in pages.values())
    with (work/'offset-raw.csv').open('w',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=list(rows[0]))
        writer.writeheader();writer.writerows(rows)
    with (work/'offset-medians.csv').open('w',newline='') as f:
        writer=csv.writer(f)
        writer.writerow(['mode','compiler','operation','array_KiB','direction','delta_B','pairs','median_ZMM_over_YMM','median_YMM_GB_s','median_ZMM_GB_s'])
        for mode,ds in [('all',sweep),('pages',pages)]:
            for k,v in sorted(ds.items()):
                writer.writerow([mode,*k[:3],{'f':'forward','b':'backward'}[k[3]],k[4],len(v),*stat(v)])
    chart={}
    for c in ['gcc','clang']:
        for n in [8,256]:
            for op in ['pop','copy']:
                chart[f'{c}-{n}-{op}']=[[d,*[round(value(c,op,n,di,d),4) for di in 'fb']] for d in sorted(k[4] for k in sweep if k[:4]==(c,op,n,'f'))]
    (work/'offset-data.json').write_text(json.dumps(chart,separators=(',',':')))
    print('chart max',max(max(item[1:]) for arr in chart.values() for item in arr if min(abs(item[0]-p)for p in (-4096,0,4096))<=1024))

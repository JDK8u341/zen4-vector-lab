"""Follow-up common suffix, specified in advance: 32 lines, 0 / 64 / 96 / 192,
-48 as a hot control; primary statistic is a per-run 10% trimmed mean including
the common timing cost. Also retain medians and other distances."""
from pathlib import Path
import os,sys,subprocess as sp,gzip,csv,statistics as st
from collections import defaultdict
from tabulate import write,read,groups,median
def collect():
    win=os.name=='nt'
    root=Path('suffix-win'if win else'suffix-guest');root.mkdir(exist_ok=True)
    for j,cpu in enumerate([4,10,12,8,14,6] if win else [2,8,4,10,6,0]):
        for warm,kib in [(j%2,32),(1-j%2,32),(0,8)]:
            path=root/f'follow-{cpu}-{warm}-{kib}.csv.gz'
            if path.exists():continue
            cmd=[str(Path('follow.exe'if win else 'follow').resolve()),str(cpu),'1024',str(warm),str(kib),str(j*1231+warm*488+kib+int(win))]
            z=sp.run(cmd,stdout=sp.PIPE,check=True)
            with gzip.open(path,'wb',compresslevel=3)as f:f.write(z.stdout)
            print(path,flush=True)
def evaluate(folder):
    rows=[];base=Path(folder)
    for f in base.glob('*.csv.gz'):
        a=defaultdict(list)
        with gzip.open(f,'rt',newline='') as inp:
            z=csv.reader(inp);next(z)
            for c,k,w,rep,tag,gap,end,tsc,mig in z:
                if int(mig):raise ValueError('unexpected migration')
                a[int(c),int(k),int(w),tag,int(gap)].append(int(tsc))
        for (cpu,kib,warm,fn,gap),v in a.items():
            v.sort();cut=len(v)//10
            assert len(v)==1024
            rows.append(dict(cpu=cpu,kib=kib,warm=warm,fn=fn,gap=gap,n=len(v),median=st.median(v),trim=st.mean(v[cut:-cut]),q10=v[cut],q90=v[-cut]))
    write(base/'suffix.csv',rows)
    print(folder,len(rows),sum(x['n']for x in rows))
    for (k,w),d in sorted(groups(rows,'kib warm').items()):
        print(k,w)
        for (gap,),z in sorted(groups(d,'gap').items()):
            if gap not in (-48,0,64,96,192):continue
            p=[]
            for (cpu,),v in groups(z,'cpu').items():
                r={x['fn']:x['trim']for x in v}
                p.append(dict(a=r['direct'],b=r['linked'],main=r['direct']/r['linked'],rev=r['reversed0']/r['reversed1'],neutral=r['stub0']/r['stub1']))
            print(gap,*[round(median(p,key),3)for key in ['a','b','main','rev','neutral']])
if __name__=='__main__':
    if sys.argv[1]=='collect':collect()
    else:evaluate(sys.argv[1])

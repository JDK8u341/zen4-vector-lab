"""Reduce the single-read tail experiments to TSC histograms without assuming a cache level."""
import csv,math,gzip,sys,collections,statistics as st
from pathlib import Path
from tabulate import read,write,groups,median
def scans(folder):
    rows=[]
    for f in sorted(Path(folder).glob('scan*.csv.gz')):
        warm=int(f.name.split('.')[0].split('-')[2])
        cells=collections.defaultdict(list)
        with gzip.open(f,'rt',newline='') as s:
            rdr=csv.reader(s);next(rdr)
            for c,k,r,fn,gap,end,tsc,mig in rdr:
                if int(mig):raise ValueError('unexpected migration')
                cells[int(c),int(k),fn,int(gap)].append(int(tsc))
        for (cpu,k,fn,g),ticks in cells.items():
            x=dict(cpu=cpu,kib=k,fn=fn,warm=warm,gap=g,count=len(ticks),med=st.median(ticks))
            for t in (76,114,152,190,228,304):
                x['p'+str(t)]=sum(v<=t for v in ticks)/len(ticks)
            rows.append(x)
    write(Path(folder)/'tail.csv',rows)
    return rows
def params(rows):
    out=[]
    for (cpu,fn,warm),b in groups(rows,'cpu fn warm').items():
        by={r['gap']:r for r in b}
        for name in ('p76','p114','p152','p190','p228','p304'):
            x=dict(cpu=cpu,fn=fn,warm=warm,cut=int(name[1:]))
            for label,lo,hi in [('seen',-8,0),('close',0,16),('ahead',16,64),('far',64,128),('tail',128,160),('remote',176,241)]:
                x[label]=st.mean(v[name] for k,v in by.items()if lo<=k<hi)
            # Integrated excess below cutoff in a fixed 0..160-line window.
            x['area']=4*sum((by[g][name]-x['remote']) for g in range(0,160,4))
            out.append(x)
    return out
if __name__=='__main__':
    folder=Path(sys.argv[1])
    a=scans(folder);p=params(a);write(folder/'areas.csv',p)
    print('total timed qword reads',sum(x['count']for x in a))
    for warm in (0,1):
        print('warm',warm)
        for (fn,),q in groups([r for r in p if r['cut']==152 and r['warm']==warm],'fn').items():
            print(fn,*[round(median(q,k),3) for k in ['seen','close','ahead','far','tail','remote','area']])

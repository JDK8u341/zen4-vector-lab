"""Summarize read-only counter windows, rejecting only perf generation changes.
Each cell below is a frequency over trials. No cache level is inferred from timing.
"""
import csv,collections,gzip,sys,statistics as st
from pathlib import Path
from tabulate import write,median,groups
def parse(folder):
    out=[]
    for f in sorted(Path(folder).glob('*.csv.gz')):
        kind,mode,cpu,warm,kib=f.name.split('.')[0].split('-')
        mode=int(mode)
        totals=collections.defaultdict(lambda:[0]*13)
        with gzip.open(f,'rt',newline='')as z:
            reader=csv.reader(z);next(reader)
            for a,b,rep,k,g,end,flag,x,y,j,w in reader:
                t=totals[k,int(g)]
                if flag!='0':t[1]+=1;continue
                x,y,j,w=map(int,(x,y,j,w))
                if mode==4:x,w=w,x
                t[0]+=1;t[2]+=(x>0);t[3]+=(y>0);t[4]+=(j>0)
                t[5]+=(x+y+j==0);t[6]+=(x+y+j>1)
                t[7]+=w;t[8]+=int(x==w)
                t[9]+=int(x==1 and y+j==0)
                t[10]+=int(w==4);t[11]+=int(w==5);t[12]+=int(w==6)
        for (fn,g),t in totals.items():
            n=t[0]
            if not n:raise ValueError('empty cell')
            v=dict(cpu=int(cpu),kind=kind,mode=mode,kib=int(kib),warm=int(warm),fn=fn,gap=g,count=n,stale=t[1])
            v.update(zip('localL2 localCCX memory none multi w agree exactlyL2 w4 w5 w6'.split(),(x/n for x in t[2:])))
            out.append(v)
    return out
def regions(a):
    out=[]
    for (cpu,kind,m,k,w,f),z in groups(a,'cpu kind mode kib warm fn').items():
        for lo,hi in [(-12,0),(0,16),(16,64),(64,96),(96,112),(112,120),(120,128),(128,136),(136,160),(160,241),(64,128),(0,241),(-12,241)]:
            seq=[v for v in z if lo<=v['gap']<hi]
            n=sum(v['count'] for v in seq)
            if not n:continue
            s=dict(cpu=cpu,kind=kind,mode=m,kib=k,warm=w,fn=f,lo=lo,hi=hi,count=n,stale=sum(q['stale']for q in seq))
            for key in 'localL2 localCCX memory none multi w agree exactlyL2 w4 w5 w6'.split():
                s[key]=sum(x[key]*x['count'] for x in seq)/n
            out.append(s)
    return out
if __name__=='__main__':
    for folder in sys.argv[1:]:
        a=parse(folder);b=regions(a);root=Path(folder)
        write(root/'cells.csv',a);write(root/'ranges.csv',b)
        print(folder,'n',sum(x['count']for x in a),'changed',sum(x['stale']for x in a))
        if folder=='control':
            for (kind,m),v in groups(a,'kind mode').items():
                n=sum(x['count']for x in v)
                print(kind,m,*[round(sum(x[key]*x['count']for x in v)/n,5)for key in ['w','localL2','localCCX','memory','none','multi','agree']])
        else:
            for (kind,m,w,k),z in groups([x for x in b if x['lo']==64 and x['hi']==128],'kind mode warm kib').items():
                print(kind,m,w,k,*[round(median([r for r in z if r['fn']==f],'localL2'),3)for f in ('direct','linked','reversed0','reversed1','stub0','stub1')])

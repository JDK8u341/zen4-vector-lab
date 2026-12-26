"""Read the balanced timing blocks. The main measure is speed(B) / speed(A).
Each block has two repetitions of each method. Use geometric means so a linear
time trend in log-elapsed-time cancels. Output pooled and per-process medians.
"""
import csv,sys,math,re
from statistics import median as med,quantiles
from pathlib import Path
from collections import defaultdict
from math import sqrt
def readfile(file):
    with open(file,newline='')as f:
        it=csv.DictReader(f)
        while True:
            first=next(it,None)
            if not first:return
            g=[first,*[next(it) for _ in range(3)]]
            assert [r['index'] for r in g]==list('1234') and ''.join(r['side'] for r in g)==first['sequence']
            for key in ['tag','seed','block','hz','cpu','bytes','passes','sequence','fault_delta']:
                assert len({r[key]for r in g})==1,(file,key)
            s=int(first['seed']);b=int(first['block'])
            payload=int(first['bytes'])*int(first['passes'])*int(first['hz'])/1e9
            a,c=[[int(r['ticks'])for r in g if r['side']==side]for side in 'AB']
            assert min(*a,*c)>0
            ref=sqrt(a[0]*a[1]);exp=sqrt(c[0]*c[1])
            seq=first['sequence']
            yield first['tag'],s,b,{'paired':ref/exp,'avg':sum(a)/sum(c),'A':payload/ref,'B':payload/exp,
                                      'faults':int(first['fault_delta']),'cpu':int(first['cpu']),'order':seq,
                                      'a12':a[0]/a[1],'b12':c[0]/c[1],'last':a[1]/c[1],'first':a[0]/c[0],
                                      'peak':max(*a,*c)/min(*a,*c),'start':int(first['start_lines'])}
def files(name,root=Path(".")):
    return sorted(f for f in Path(root).glob(name+'-*.csv')if re.fullmatch(name+r'-\d+\.csv',f.name))
def get(name,allowed=None,root=Path(".")):
    groups=defaultdict(dict)
    for file in files(name,root):
        if allowed and int(file.stem.split('-')[-1])not in allowed:continue
        for tag,s,b,row in readfile(file):
            assert (s,b) not in groups[tag]
            groups[tag][s,b]=row
    assert groups,name
    return groups
def summary(g):
    seeds=sorted({i for i,j in g})
    runs=[med(r['paired'] for (s,_),r in g.items() if s==seed)for seed in seeds]
    a=list(g.values())
    ratios=[r['paired']for r in a]
    q=quantiles(ratios,n=4,method='inclusive')
    md=lambda name:med(r[name]for r in a)
    ordered=[med(r['paired']for r in a if r['order']==o)for o in ['ABBA','BAAB']]
    steady=[r['paired'] for r in a if not r['faults']]
    return [len(a),md('A'),md('B'),med(ratios),q[0],q[2],sum(x>1 for x in ratios),len(runs),sum(r>1 for r in runs),min(runs),max(runs),md('avg'),*ordered,len(a)-len(steady),med(steady)if steady else '',md('first'),md('last'),*runs]
def write(name,g):
    ss=sorted({i for h in g.values()for i,j in h})
    with open(name+'-results.csv','w',newline='')as f:
        w=csv.writer(f)
        w.writerow('tag blocks A_GBs B_GBs B_over_A p25 p75 wins sessions winning_sessions min_session max_session sum_ratio ABBA BAAB fault_blocks excluding_faults first_pair last_pair'.split()+['s'+str(s)for s in ss])
        for tag,v in sorted(g.items()):
            vals=summary(v)
            assert len(vals)==18+len(ss)
            w.writerow([tag,*vals])
def show(name,g):
    print(name,'N    A    B    B/A    Q1   Q3   win / sessions min max | ABBA BAAB faults')
    def sortkey(k):
        m=re.match(r'([a-zA-Z_]+)(-?\d+)$',k)
        return (m[1],int(m[2]))if m else (k,0)
    for tag in sorted(g,key=sortkey):
        v=summary(g[tag])
        print(f'{tag:23}{v[0]:4} {v[1]:5.1f} {v[2]:5.1f}',*[f'{x:5.3f}'for x in v[3:6]],f'{v[6]:3}/{v[8]}',*[f'{x:5.3f}'for x in v[9:11]+v[12:14]],v[14])
if __name__=='__main__':
    name=sys.argv[1]
    gs=get(name,set(map(int,sys.argv[2:])))
    show(name,gs)
    if len(sys.argv)==2:write(name,gs)

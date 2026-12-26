import sys,csv,math,statistics as S,itertools as I
from pathlib import Path
from events import names
def groups(rows,key):
    d={}
    for r in rows: d.setdefault(tuple(r[k] for k in key.split()),[]).append(r)
    return d
def num(s):
    try:return int(s)
    except ValueError:
        try:return float(s)
        except ValueError:return s
def read(path):
    with open(path,newline='') as f:return [{k:num(v) for k,v in r.items()}for r in csv.DictReader(f) if all(v!=None for v in r.values())]
def write(path,rs):
    keys=list(dict.fromkeys(k for r in rs for k in r))
    with open(path,'w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=keys);w.writeheader();w.writerows(rs)
def ip(kernel):
    # Expected instructions per primary 64-byte line, loop only.
    n={'vector':7,'plain':11,'byteonly':7,'math':14}.get(kernel,14)
    try:
        from sizes import inst
        n=inst.get(kernel,n)
    except ImportError:pass
    return n/4.0
def process(root):
    out=[]
    for (i,),b in groups(read(Path(root)/'series.csv'),'id').items():
        r={k:v for k,v in b[0].items() if k not in 'j t dt ins cyc ev0 ev1 ev2 ev3'.split()}
        # Main estimate uses full sessions, no throughput-based selection.
        # For short-interval cross-checks skip startup/exit by 32 ms at either end.
        inner=[x for x in b if x['t']-x['dt']>=32 and b[-1]['t']-x['t']>=32 and x['dt']>0 and x['cyc']>0]
        l=r['lines']
        expected=ip(r['fn'])
        r['nwin']=len(inner)
        for prefix,arr in (('',b),('mid_',inner)):
            if not arr: continue
            v=[sum(x[k] for x in arr) for k in 'ins cyc ev0 ev1 ev2 ev3'.split()]
            if not v[1] or not v[0]:continue
            denom=l if not prefix else v[0]/expected
            for key,value in zip(names(r['group']),v):
                r[prefix+key]=value/denom
            r[prefix+'ipc']=v[0]/v[1]
            if 'mabSum' in names(r['group']):r[prefix+'MAB']=v[-1]/v[1]
        if 'ins' in r:
            r['mismatch']=100*(r['ins']/expected-1)
            r['GHzU']=r['cyc']*l/r['ns']
            out.append(r)
    return out
def median(b,k):return S.median(r[k] for r in b if k in r)
def overview(rs,prefix='',tag='bit'):
    z=[r for r in rs if r['tag']==tag]
    for (g,),b in sorted(groups(z,'group').items()):
        print(g.ljust(8),end=' ')
        for k in ['GBs','mismatch',prefix+'cyc']+[prefix+k for k in names(g)[2:]]+([prefix+'MAB'] if 'MAB' in b[0] else []):
            try:
                a,d=[median([x for x in b if x['side']==s],k)for s in (0,1)]
                print('%s=%.4g/%.4g'%(k.removeprefix('mid_'),a,d),end=' ')
            except S.StatisticsError:pass
        print()
if __name__=='__main__':
    folder=sys.argv[1]
    data=process(folder)
    print('runs',len(data))
    write(Path(folder)/'runs.csv',data)
    overview(data,*sys.argv[2:])

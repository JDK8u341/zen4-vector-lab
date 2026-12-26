from collections import defaultdict
from statistics import median as med,quantiles
from pathlib import Path
import csv,sys
K=1024;M=K*K;BASE=64*M+64*K
def read(name):
    result=defaultdict(dict)
    with open(str(name)+'.csv') as file:
        for r in csv.DictReader(file):
            cpu,seed,roundno,n,src,gap,passes,t,hz,tc=[int(r[k]) for k in 'cpu seed round bytes start gap passes ticks qpc_hz thread_cycles'.split()]
            key=(r['tag'],n,src,gap)
            case=(seed,roundno,r['kernel'])
            assert case not in result[key]
            result[key][case]=n*passes*hz/t/1e9
    return result
def many(*names):
    groups=defaultdict(dict)
    for name in names:
        result=read(name)
        for k,v in result.items():
            assert not set(groups[k]).intersection(v)
            groups[k].update(v)
    return groups
def speeds(g,k):
    return [v for (_,_,fn),v in g.items() if fn==k]
def rr(g,numer,denom):
    return [v/g[s,r,denom] for (s,r,fn),v in g.items() if fn==numer]
def speed(g,k):return med(speeds(g,k))
def ratio(g,numer,denom):return med(rr(g,numer,denom))
def print_basic(prefix,n=8*K):
    ds=many(*prefix)
    print(prefix,n)
    for which in ('speed','rel_to_0'):
        groups={(gap-BASE):v for (tag,length,start,gap),v in sorted(ds.items()) if length==n}
        fns=sorted(set(c[2] for c in groups[0]))
        print(which,' '.join(f'{d:7}' for d in groups))
        for kernel in fns:
            values=[speed(g,kernel) for g in groups.values()]
            base=speed(groups[0],kernel)
            print(f'{kernel:18}',*(f'{v:6.1f}' if which=='speed' else f'{v/base:6.2f}' for v in values))
        break
if __name__=='__main__':
    for n in (8*K,256*K):
        print_basic(sys.argv[1:] or ['basic-11','basic-12'],n)

def centered(gap):
    return (gap+2048)%4096-2048
def labels(name,tag='slow',na=2048):
    return {centered(gap):g for (t,n,src,gap),g in read(name).items() if t.startswith(tag+'_') and n==na}
def ptable(data,keys='',rel='y_copy',digits=2):
    if not data:return
    ds=sorted(data)
    if not keys:keys=sorted({k for s,r,k in data[ds[0]]})
    elif isinstance(keys,str):keys=keys.split()
    print(' '*19,*('%5d'%d for d in ds))
    for k in keys:
        a=[(ratio(data[d],k,rel) if rel else speed(data[d],k)) for d in ds]
        print('%-19s'%k,*(f'{v:5.{digits}f}' for v in a))

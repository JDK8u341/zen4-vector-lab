"""Recompute all rates from timer ticks. One observation is a matched run of both engines."""
from pathlib import Path
import csv,collections,statistics as st,math,re,sys
from validate import tests
def check(b,why):
    if not b:raise ValueError(why)
def write(p,rows):
    with open(p,'w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
def load(base=Path('acceptance'),kinds=('short','odd','long','million')):
    data=[]
    digests={}
    for kind in kinds:
      for cc,cpu,n,g,s,d in tests(kind):
        file=Path(base)/(f'{kind}-{cc}-{cpu}-{s}-{g}.csv')
        log=file.with_suffix('.txt').read_text()
        check('full boards match' in log,file)
        busy=float(re.search(r'System busy over run ([.\d-]+)%',log)[1])
        a=list(csv.DictReader(file.open()))
        ds=[0,64,512,2048] if d is None else [d]
        check(len(a)==n*len(ds)*2,file)
        seen=set()
        for i in range(0,len(a),2):
            pair=a[i:i+2]
            check([p['position']for p in pair]==['0','1'],file)
            check(sorted(p['variant']for p in pair)==['fast','old'],file)
            z=pair[0];t=(int(z['round']),int(z['delta']))
            check(t not in seen and 0<=t[0]<n and t[1]in ds,file)
            seen.add(t)
            rec=dict(kind=kind,cc=cc,cpu=cpu,seed=s,generations=g,round=t[0],delta=t[1],first=z['variant'],digest=z['digest'],busy=busy)
            for p in pair:
                check((int(p['round']),int(p['delta']))==t,file)
                check(tuple(int(p[k])for k in ['width','height','seed','cpu','generations'])==(4096,512,s,cpu,g),file)
                v=p['variant'];dt=int(p['ticks'])/int(p['qpc_hz'])
                rec[v]=4096*512*g/1e9/dt;rec[v+'_s']=dt
                check(abs(rec[v]-float(p['gcell_s']))<1e-6,file)
                check(p['digest']==digests.setdefault((s,g),p['digest']),('different final states',file))
            rec['ratio']=rec['fast']/rec['old']
            data.append(rec)
        if n%2==0:
            for d0 in ds:check(sum(x['variant']=='fast' and x['position']=='0' and int(x['delta'])==d0 for x in a)==n//2,file)
    return data
def sub(a,**what):
    return [x for x in a if all(x[k]==v for k,v in what.items())]
def med(a,k):return st.median(x[k]for x in a)
def agg(a,k):return sum(4096*512*x['generations']/1e9 for x in a)/sum(x[k+'_s']for x in a)
def brief(a):
    q=st.quantiles([v['fast']for v in a],n=4,method='inclusive')if len(a)>1 else [a[0]['fast']]*3
    return dict(samples=len(a),old=med(a,'old'),fast=q[1],q1=q[0],q3=q[2],ratio=med(a,'ratio'),aggregate_old=agg(a,'old'),aggregate_fast=agg(a,'fast'),
        wins=sum(z['ratio']>1 for z in a),over200=sum(z['fast']>200 for z in a),over300=sum(z['fast']>300 for z in a))
def rows(a):
    for k,cc in sorted({(x['kind'],x['cc'])for x in a}):
        g=sub(a,kind=k,cc=cc)
        for col in (['all','cpu','delta','first','seed']if k=='short'else ['all','cpu']if k=='long'else ['generations']):
            for v in (['all'] if col=='all' else sorted({x[col]for x in g})):
                w=g if col=='all' else sub(g,**{col:v})
                yield dict(test=k,compiler=cc,group=col,value=v,**brief(w))
if __name__=='__main__':
    base=Path(sys.argv[1])if len(sys.argv)>1 else Path('acceptance')
    kinds=sys.argv[2:] or ['short','odd','long','million']
    a=load(base,kinds);out=list(rows(a))
    write(base/'pairs.csv',a);write(base/'summary.csv',out)
    for v in out:
        if v['group']=='all' or v['test'] in ('million','ten'):
            print(v['test'],v['compiler'],v['samples'],*[f'{v[k]:.4f}'for k in ['old','fast','ratio','aggregate_fast']],v['over200'],v['wins'])
    print(len(a),'matched pairs, all elapsed times and digests verified')

"""Track fills while switching between throughput gains and losses."""
from cadence import make,tag
from machine import *
from ref.events import sets
sets['fill']='l2fillCCX l2fillMem allCCX allMem'
sets['pre']='l2burstL3 l2burstHit l2strL3 l2strHit'
sets['cost']='l2miss l2Rd mabSum lqFull'
sets['cnt']='ld all allL2 l2burstL3'
sets['pref']='pfL3 pfMem pfL2 hw'
# (stride in lines, lookahead, slot, main load).
cases=[(1,7,2,'z'),(1,8,2,'z'),(1,9,2,'z'),(2,8,2,'z'),(2,9,2,'z'),(2,19,2,'z'),
       (3,8,2,'z'),(3,9,2,'z'),(3,10,2,'z'),(3,8,0,'z'),(3,8,2,'b'),(4,9,2,'z')]
groups=['fill','cnt','pre','cost','pref']
sizes=[(528,24),(5040,48),(12288,48),(64512,64)]
def build():
    funcs={}
    for s,d,j,t in cases:
        for b in (0,1):funcs[tag(4,j,0,t,s)+str(b)]=make(4,j,0,t,b,s)
    exe=kernels('fetch',funcs)
    bitcheck(exe,[(x,x[:-1]+'1')for x in funcs if x.endswith('0')])
    return exe
def design(i,jj,cpu,rng):
    for s,d,j,t in cases:
        h=tag(4,j,0,t,s)
        for k,m in sizes:
            assert not(k*16)%(4*s)
            for g in groups if not W else ['cnt']:
                yield f'{t}_{j}_{s}_{d}_{k}_{g}',k,64*((23*i+13*jj+9)%64),h+'0',d*64,h+'1',d*64,g,m
def report(platform):
    v=summary('fetch',platform)
    out={}
    for r in v:
        label,g=r['tag'].rsplit('_',1)
        t,j,s,d,k=label.split('_')
        s=int(s)
        base=out.setdefault(label,dict(tag=label,t=t,j=int(j),s=s,d=int(d),kib=int(k),m=0))
        base['m']+=r['n']
        if platform=='wsl':
            for x in 'AB':
                for c in names(g)[2:]:base[x+c]=r[x+c]*s
    pairs=grouped((dict(x,head=x['tag'].rsplit('_',1)[0])for x in readpairs('fetch',platform)),'head')
    for key,row in out.items():
        z=pairs[key,]
        assert len(z)==row['m']
        for k in (['rate','speed','Acyc','Bcyc'] if platform=='wsl' else ['speed']):
            row[k]=med(z,k)*(row['s'] if 'cyc'in k else 1)
        if platform=='wsl':
            for h in 'AB':
                row[h+'fill']=row[h+'l2fillCCX']+row[h+'l2fillMem']
                row[h+'pref']=row[h+'pfL3']+row[h+'pfMem']
    save('result/fetch-detail-'+platform+'.csv',list(out.values()))
    return list(out.values())
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'fetch',design,6)
    report(PLAT)

"""Check all raw legs without performance-based exclusions and report cluster ranges."""
from pair import *
import pmcread,capacity,schedule
from statistics import quantiles
def audit():
    result=[]
    for p in sorted(Path('raw').glob('*.csv.gz')):
        name,plat,run=p.name[:-7].rsplit('-',2)
        assert plat in ('wsl','win','bare')
        rows=iter(load(p));n=0;working=0;bad=0
        labels=set();tags=set();order=[0,0]
        cpu=None
        for a in rows:
            z=[a,next(rows),next(rows),next(rows)]
            ident=a['label']
            tag,i,j=ident.rsplit(':',2)
            assert int(run)==int(i) and ident not in labels
            labels.add(ident);tags.add(tag)
            if cpu is None:cpu=int(a['cpu'])
            assert all(q['label']==ident and int(q['cpu'])==cpu for q in z)
            assert ''.join(q['seq'] for q in z)=='0123'
            which=''.join(q['side']for q in z)
            assert which in ('0110','1001')
            order[int(which[0])]+=1
            assert all(z[h]['fn']==z[3-h]['fn']and z[h]['pc']==z[3-h]['pc']for h in (0,1))
            for q in z:
                assert (int(q['enabled'])==int(q['running'])) and float(q['ns'])>0 and int(q['passes'])>0
                assert (int(q['running'])>0)==(plat=='wsl')
                if plat=='wsl':assert min(int(q['c0']),int(q['c1']))>0
                work=int(q['kib'])*1024*int(q['passes'])
                assert math.isclose(work/float(q['ns']),float(q['GBs']),rel_tol=.00005,abs_tol=1e-5)
                working+=float(q['ns'])*1.e-9
            if len({r['sum']for r in z})!=1:bad+=1
            n+=1
        assert n>0 and bad==0,(p,bad)
        result.append(dict(name=name,platform=plat,run=int(run),cpu=cpu,conditions=len(tags),blocks=n,legs=4*n,firstA=order[0],firstB=order[1],returnMismatch=bad,measuredSeconds=round(working,5)))
    for key,rr in grouped(result,'name','platform').items():
        assert len(rr)==6,(key,len(rr))
        assert len({x['conditions']for x in rr})==1 and len({x['blocks']for x in rr})==1
    save('result/inventory.csv',result)
    for (plat,),v in sorted(grouped(result,'platform').items()):
        print(plat,len(v),'files',sum(x['conditions']for x in v if x['run']==0),'settings',sum(x['blocks']for x in v),'blocks',sum(x['legs']for x in v),'legs')
    return result
def quant(a):
    x=quantiles(a,n=4,method='inclusive');return x[0],x[-1]
def clusters():
    selected=['exact','fetch','record','breaks','maskmove','wide','expand','narrow','dest','cppgcc','cppclang','pack','duration',
       *[p+t+s for p in ['real','fair','merge','bridge','select']for t in ['gcc','clang']for s in (('r','b')if p in ('real','fair')else ('',))]]
    out=[]
    for name in selected:
        for platform in (['win','wsl','bare']if name=='duration'else ['win','wsl']):
            subset=grouped(readpairs(name,platform),'tag')
            for (tag,),v in sorted(subset.items()):
                r=dict(name=name,platform=platform,tag=tag,n=len(v),groups=len(grouped(v,'run')))
                for k in (('rate','speed')if platform=='wsl'else ('speed',)):
                    a=[x[k]for x in v]
                    m=[med(q,k)for q in grouped(v,'run').values()]
                    r[k]=M(a)
                    r[k+'q1'],r[k+'q3']=quant(a)
                    r[k+'min']=min(m);r[k+'max']=max(m)
                    r[k+'groupWins']=sum(x>1 for x in m)
                    r[k+'firstA']=med([x for x in v if not x['first']],k)
                    r[k+'firstB']=med([x for x in v if x['first']],k)
                out.append(r)
    save('result/sensitivity.csv',out)
    print(len(out),'condition-level sensitivity summaries')
if __name__=='__main__':audit();clusters()

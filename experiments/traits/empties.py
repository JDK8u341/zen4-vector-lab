from pair import *
import filter
def rates():
    t='bin/empty'+XT
    cmd('gcc','-O2','-std=gnu11','empty.c','-o',t)
    p=Path('result/occupancy.csv')
    data=sp.check_output([t]).replace(b'\r\n',b'\n')
    if p.exists():assert p.read_bytes()==data
    else:p.write_bytes(data)
def report():
    fraction={(x['kind'],int(x['kib']),int(x['rank'])):float(x['nonempty'])for x in load('result/occupancy.csv')if x['lanes']=='16'}
    res=[]
    for key in filter.shapes:
        v=list(readpairs('filter'+key))
        t=[r for r in v if r['tag'].startswith('znzo_256_')]
        for (d,),rows in sorted(grouped(t,'dA').items()):
            p=d/256;e=fraction[key,256,d]
            r=dict(kind=key,rank=d,nonempty=e,p=p,n=len(rows),cycles=med(rows,'Acyc'),rate=med(rows,'rate'),speed=med(rows,'speed'))
            for k,b,c in [('ld',17,16),('st',19,1)]:
                r[k]=med(rows,'A'+k)
                r[k+'Err']=r[k]-(b+c*e)
                r[k+'Base']=r[k]-(b+c*p)
            res.append(r)
        y=[r for r in res if r['kind']==key]
        print(key,len(t),'max abs err p/e',*[round(max(abs(x[h])for x in y),5)for h in ('ldBase','ldErr','stBase','stErr')])
    save('result/empty-model.csv',res)
    return res
if __name__=='__main__':
    if 'make'in sys.argv:rates()
    else:report()

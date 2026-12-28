from pair import *
data={r['tag']:r for r in load('ref/holdout.csv')if r['kind']=='new' and r['src']=='WSL'}
wrong={k for k,r in data.items()if r['pred']!=r['rate15']}
assert len(data)==480 and len(wrong)==13
def design(i,j,cpu,rng):
    for k,r in sorted(data.items()):
        stem='edge'+k[0]+'before2'
        p=int(r['s'])+64*((23*i+13*j+9)%64);d=int(r['d'])
        yield k,4096,p,stem+'0',d,stem+'1',d,'trace',48
def analyze():
    for tagset in ('replica',):
        res=summary(tagset)
        assert set(x['tag']for x in res)==set(data)
        for x in res:
            v=data[x['tag']];L=int(v['line'])
            x.update(L=L,old=float(v['rate']),oldwrong=int(x['tag']in wrong))
            x['changed']=int((x['rate']>1.15)!=(x['old']>1.15))
            x['err']=int((x['rate']>1.15)!=(L==8))
            x['dl2']=x['BallL2']-x['AallL2']; x['dburst']=x['Bl2burstL3']-x['Al2burstL3']
        for key,rr in sorted(grouped(res,'L','oldwrong').items()):
            print(key,len(rr),'old rate/new rate/speed/L2/Burst',*[round(med(rr,k),3)for k in ('old','rate','speed','dl2','dburst')], 'errors',*[sum((x[k]>v)!=(x['L']==8) for x in rr)for k,v in [('rate',1.15),('dl2',.10),('dburst',.10)]])
        print('repeat errors',[x['tag']for x in res if x['err']and x['oldwrong']])
        save('result/replication.csv',res)
if __name__=='__main__':
    if 'run'in sys.argv:run(compile_(),'replica',design,8)
    analyze()

"""Recalculate paired 4-leg results from QPC ticks. Stdlib, Python 3.10+."""
from pathlib import Path
import sys,csv,math,statistics as st
from collections import defaultdict
from run import schedule
def collect(folder,partial=False):
    rows=[]
    for name,cpu,tag,seed,phase in schedule():
        f=folder/(name+'.csv')
        if partial and not f.exists():continue
        with f.open(encoding='utf-8-sig')as stream:
            raw=list(csv.DictReader(stream))
        expected={'chain':200,'short':568,'long':4,'control':576}[tag]
        if not partial:assert len(raw)==expected,(f,len(raw),expected)
        if partial:raw=raw[:max(0,(len(raw)-1)//4)*4]if len(raw)!=expected else raw
        seen=set()
        for j in range(0,len(raw),4):
            p=raw[j:j+4];r=p[0]
            k,n,i=map(int,[r['mode'],r['n'],r['block']])
            a=(i+phase)%2
            assert (k,n,i)not in seen
            seen.add((k,n,i))
            assert [int(x['bits'])for x in p]==[256*(1+(a^b)) for b in (0,1,1,0)]
            assert int(r['cpu'])==cpu and r['test']==tag and int(r['seed'])==seed
            for pos,x in enumerate(p):
                assert all(x[key]==r[key]for key in ('cpu','test','seed','block','mode','n','hz','offset','first'))
                assert x['offset']=='0' and int(x['first'])==256*(1+a) and int(x['pos'])==pos
                assert x['digest']==p[pos//2*2 if tag=='chain'else 0]['digest']
                if tag=='chain'and i==49 and pos>=2:assert x['digest']=='02a61f1b6a1c8b57'
                assert abs(float(x['gcell_s'])-2097152*n*int(x['hz'])/1e9/int(x['ticks']))<1e-6
            t=[[int(x['ticks']) for x in p if int(x['bits'])==b] for b in (256,512)]
            y,z=map(sum,t);scale=2*2097152*n/1e9*int(r['hz'])
            rows.append(dict(test=tag,cpu=cpu,k=k,n=n,block=i,first=256*(1+a),
                             y=scale/y,z=scale/z,ratio=y/z,geo=math.sqrt(math.prod(t[0])/math.prod(t[1])),
                             ys=y/int(r['hz']),zs=z/int(r['hz']),
                             yt=sum(float(x['thread_s'])for x in p if x['bits']=='256'),
                             zt=sum(float(x['thread_s'])for x in p if x['bits']=='512'),
                             minshare=min(float(x['thread_s'])*int(x['hz'])/int(x['ticks'])for x in p),
                             load=st.mean(float(x['busy_pct'])for x in p)))
    return rows
def group(rows,*keys):
    g=defaultdict(list)
    for r in rows:g[tuple(r[k]for k in keys)].append(r)
    return sorted(g.items())
def stats(rows):
    def vals(k):return [x[k]for x in rows]
    def med(k):return st.median(vals(k))
    def order(b):
        a=[r['ratio']for r in rows if r['first']==b]
        return st.median(a) if a else None
    y,z=sum(vals('ys')),sum(vals('zs'))
    v=sum(vals('n'))*2*2097152/1e9
    return dict(count=len(rows),ymed=med('y'),zmed=med('z'),gain=100*(med('ratio')-1),
                zwins=sum(i>1 for i in vals('ratio')),ties=vals('ratio').count(1),
                yall=v/y,zall=v/z,allgain=100*(y/z-1),
                yseconds=y,zseconds=z,geogain=100*(med('geo')-1),
                yfirst=order(256),zfirst=order(512))
def summarize(rows):
    return [dict(test=t,mode=k,gens=n,**stats(sub))for (t,k,n),sub in group(rows,'test','k','n')]
def crosscheck(rows):
    checks=[]
    for (test,),sub in group([r for r in rows if r['n']>=65536],'test'):
        for name in ['full','all4at90','all4at95']:
            threshold={'full':0,'all4at90':.9,'all4at95':.95}[name]
            part=[x for x in sub if x['minshare']>=threshold]
            if not part: continue
            s=stats(part)
            gain=100*(st.median(x['yt']/x['zt']for x in part)-1)
            checks.append(dict(test=test,subset=name,count=len(part),wallgain=s['gain'],threadgain=gain,
                threadwins=sum(x['yt']>x['zt']for x in part),wallwins=s['zwins'],
                ythread=sum(x['yt'] for x in part),zthread=sum(x['zt']for x in part),
                ysec=s['yseconds'],zsec=s['zseconds'],busy=st.mean(x['load']for x in part)))
    return checks
def display(sub):
    print('test mode gens | blocks | Y Z block medians | Z gain% wins | Y Z aggregate gain% | geo% | Yfirst Zfirst')
    for r in sub:
        print(r['test'],r['mode'],r['gens'],r['count'],*(round(r[k],3)if r[k]!=None else '-' for k in ('ymed','zmed','gain','zwins','yall','zall','allgain','geogain','yfirst','zfirst')))
def save(file,rows):
    with file.open('w',encoding='utf8',newline='')as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
if __name__=='__main__':
    folder=Path(sys.argv[1])if len(sys.argv)>1 else Path('results')
    partial='--partial'in sys.argv
    rows=collect(folder,partial)
    summary=summarize(rows)
    display(summary)
    ck=crosscheck(rows)
    for r in ck:print(r['test'],r['subset'],r['count'],'wall',round(r['wallgain'],2),'thread',round(r['threadgain'],2),'wins',r['wallwins'],r['threadwins'],'load',round(r['busy']))
    if not partial:
        save(folder/'sensitivity.csv',ck)
        save(folder/'bycpu.csv',[dict(cpu=cpu,test=t,mode=k,n=n,**stats(part))for (cpu,t,k,n),part in group(rows,'cpu','test','k','n')])
        assert len(rows)==1198,len(rows)
        save(folder/'blocks.csv',rows);save(folder/'summary.csv',summary)

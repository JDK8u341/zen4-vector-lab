"""Sensitivity check for uProf. Ratios referenced to measured progress and to instructions."""
from pmcread import *
def intervals(p,trim=17,delta=0):
    test,g,cpu,rep=p.stem.split('-')
    rows=[{k:int(x)for k,x in r.items()}for r in load(p.with_suffix('.counts'))]
    phases,progress,done,finish=decode(p)
    off,quality=align(phases,rows,done,finish);off+=delta
    for r in phases:
        tag,i,j,side=r['label'].split(':')
        expect,s=geometry(test,r['fn'],r['kib'])
        xy=[(r['begin'],0),*progress[r['j']],(r['end'],r['passes'])]
        mid=[v for v in rows if v['start']>=r['begin']+off+trim and v['t']<=r['end']+off-trim and v['t']>v['start']]
        for h,a in enumerate(mid):
            sweeps=where(a['t']-off,xy)-where(a['start']-off,xy)
            work=sweeps*r['kib']*16/s
            ins=a['ins']
            row=dict(test=test,tag=tag,run=int(i),cpu=int(cpu),group=g,side=int(side),seq=int(j),fn=r['fn'],idx=h,ms=a['t']-a['start'],sweeps=sweeps,work=work,ins=ins,err=ins/(work*expect)-1 if work else 1e6)
            for k in names(g)[1:]:
                row[k]=a[k]*expect/ins if ins else 0
                row['work_'+k]=a[k]/work if work else 0
            yield row
def report(test,delta=0,write=True):
    v=[w for p in sorted(Path('raw/pcm').glob(test+'-*.marks'))for w in intervals(p,delta=delta)]
    # Also present all ABBA blocks compared with the 3% whole-block subset.
    full=blocks(test,shift=delta,write=write)
    phases=[x for f in sorted(Path('raw/pcm').glob(test+'-*.marks')) for x in unpack(f,shift=delta)]
    if write:
        save(f'result/windows-{test}.csv',v)
        save(f'result/pcm-{test}-phases.csv',phases)
    sums=[]; paired=[]
    for (tag,g),r in sorted(grouped(v,'tag','group').items()):
        h=[a for a in r if abs(a['err'])<=.03]
        for side in (0,1):
            a=[x for x in h if x['side']==side]
            z=[x for x in r if x['side']==side]
            y=[x for x in phases if x['tag']==tag and x['group']==g and x['side']==side]
            u=[x for x in y if abs(x['err'])<=.03]
            d=dict(tag=tag,group=g,side=side,n=len(z),good=len(a),legs=len(y),legOK=len(u),legRep=len({x['run'] for x in u}),winRep=len({x['run']for x in a}))
            for k in names(g)[1:]:
                d['all_'+k]=med(y,k)
                d['all_work_'+k]=M(x[k]*(1+x['err']) for x in y)
                if u:
                    d['leg_'+k]=med(u,k)
                    d['leg_work_'+k]=M(x[k]*(1+x['err']) for x in u)
                if a:
                    d['win_'+k]=med(a,k)
                    d['win_work_'+k]=med(a,'work_'+k)
            sums.append(d)
        # Medians of valid intervals within each half, then full-block ratios.
        for (i,),w in sorted(grouped(r,'run').items()):
            sides=[[x for x in w if x['seq']==j and abs(x['err'])<=.03] for j in range(4)]
            if min(map(len,sides))<2:continue
            num=[med(z,'cyc')for z in sides if z[0]['side']==0]
            den=[med(z,'cyc')for z in sides if z[0]['side']==1]
            paired.append(dict(tag=tag,group=g,run=i,nmin=min(map(len,sides)),rate=math.sqrt(math.prod(num)/math.prod(den))))
    stats=[]
    for (tag,),z in sorted(grouped(full,'tag').items()):
        a=[x for x in z if x['worst']<=.03]
        r=[x for x in paired if x['tag']==tag]
        item=dict(tag=tag,n=len(z),good=len(a),win=len(r),speed=med(z,'speed'),raw_rate=med(z,'rate'))
        if a:item.update(strict=med(a,'rate'),strict_speed=med(a,'speed'))
        if r:item.update(interval=med(r,'rate'))
        stats.append(item)
    if write:
        save(f'result/sources-{test}.csv',sums)
        save(f'result/stable-{test}.csv',stats)
        save(f'result/winpairs-{test}.csv',paired)
    return sums,stats
if __name__=='__main__':
    for test in sys.argv[1:] or ['wide','stride','pack']:
        a,b=report(test)
        for x in b:print(x['tag'],x['n'],x['good'],x['win'],*[round(x.get(k,0),3)for k in ('speed','raw_rate','strict','interval')])

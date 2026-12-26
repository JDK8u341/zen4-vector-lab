"""Resummarize pair-level and single-load evidence using standard Python."""
from pathlib import Path
from statistics import median as med,mean
from tabulate import read,write,groups
import math,statistics,functools,sys,random,csv,json
from matched import samples,blocks
from events import names
@functools.lru_cache(None)
def readc(name):return read(name)
def filt(rows,**f):return [r for r in rows if all(r.get(k)==v for k,v in f.items())]
def values(rows,k):
    return [r[k] for r in rows if r.get(k,'')!='']
def M(rows,k='rate'):return med(values(rows,k))
def Q(rows,k,q):
    x=sorted(values(rows,k));index=q*(len(x)-1)
    a=int(index)
    return x[a]+(index-a)*(x[min(len(x)-1,a+1)]-x[a])
def W(rows,k='rate',higher=True):return sum(v>1 if higher else v<1 for v in values(rows,k))
def nat(test='triad',tag=None,**extra):
    b=readc('native/pairs.csv')
    if tag is not None:extra['tag']=tag
    return filt(b,test=test,**extra)
def pick(t,tag=None,**extra):
    sub={'nativefast':'windows','same':'place'}.get(t,'self')
    if tag is not None:extra['tag']=tag
    return filt(readc(f'{sub}/{t}-blocks.csv'),**extra)
def window(fn,folder='dense',mode=3,warm=0,kib=32,lo=64,hi=128):
    return filt(readc(folder+'/ranges.csv'),fn=fn,kind='regular',mode=mode,warm=warm,kib=kib,lo=lo,hi=hi)
def weighted(rows,k):return sum(r['count']*r[k]for r in rows)/sum(r['count']for r in rows)
def follow(folder,kib,warm,gap,first='direct',second='linked',metric='trim'):
    a=filt(readc('suffix-'+folder+'/suffix.csv'),kib=kib,warm=warm,gap=gap)
    return [dict(cpu=cpu,ratio=M(filt(v,fn=first),metric)/M(filt(v,fn=second),metric),a=M(filt(v,fn=first),metric),b=M(filt(v,fn=second),metric))for(cpu,),v in groups(a,'cpu').items()]
def by_offset(test):
    return {k:b for (k,),b in groups(pick(test),'dA').items()}
def rebuild():
    from align import get,paired
    a=get('native');p=paired(a)
    write('native/plateaux.csv',a);write('native/pairs.csv',p)
    for folder in ['self','windows','place']:
        for test in sorted({p.stem.rsplit('_',1)[0]for p in Path(folder).glob('*_*.plan')}):
            z=list(samples(folder,test))
            b=blocks(z)
            write(Path(folder)/(test+'-blocks.csv'),b)
            print(folder,test,len(b),flush=True)
def compact():
    root=Path('results');root.mkdir(exist_ok=True)
    summary=[];wide=[]
    def row(src,test,tag,ev,v):
        r=dict(source=src,test=test,tag=tag,group=ev,pairs=len(v))
        for name in ('kib','fnA','fnB','dA','dB','cpu'):
            items=sorted(set(values(v,name)))
            r[name]=items[0] if len(items)==1 else '/'.join(map(str,items))
        def val(k):return M(v,k) if values(v,k) else ''
        for k in ('AGBs','BGBs','Acyc','Bcyc','Aipc','Bipc','rate','speed'):
            r[k]=val(k)
        for k in ('rate','speed'):
            if values(v,k):
                r[k+'25']=Q(v,k,.25);r[k+'75']=Q(v,k,.75);r[k+'Wins']=W(v,k)
        if values(v,'ok'):r['ok']=sum(values(v,'ok'))
        for k in names(ev)[2:]+['MAB']:
            if values(v,'A'+k):
                wide.append(dict(source=src,test=test,tag=tag,group=ev,pairs=len(v),event=k,A=val('A'+k),B=val('B'+k)))
        summary.append(r)
    for (test,tag,ev),v in groups(readc('native/pairs.csv'),'test tag group').items():
        row('uProf',test,tag,ev,v)
    for folder in ('self','windows','place'):
        for f in sorted(Path(folder).glob('*-blocks.csv')):
            for (tag,ev),v in groups(readc(str(f).replace('\\','/')),'tag group').items():
                row(folder,f.name.split('-')[0],tag,ev,v)
    write(root/'effects.csv',summary);write(root/'counters.csv',wide)
    print('summaries',len(summary),len(wide))
def sensitive():
    from align import get,paired
    out=[]
    for shift,trim in [(0,17),(-6,17),(6,17),(0,9),(0,25)]:
        z=get('native','main',trim=trim,shift=shift)
        p=paired(z)
        for err in [None,2,5,10]:
            if err is None:s=p
            else:
                q=[dict(x,ok=int(abs(x['error'])<=err and x['quality']>=.7 and x['nwin']>=4))for x in z]
                s=paired(q,True)
            r=dict(shift_ms=shift,trim_ms=trim,max_error_pct='all' if err is None else err,blocks=len(s),rate=M(s),speed=M(s,'speed'),wins=W(s))
            for k in ('AallL2','BallL2','Al2burstHit','Bl2burstHit','Al2burstL3','Bl2burstL3'):
                if values(s,k):r[k]=M(s,k)
            out.append(r)
    write('results/alignment.csv',out)
def mainstats():
    for label,b in [('historical replay',pick('nativefast','orig')),('native-main',nat('main')),('native-good',nat('main',ok=1)),('guest',pick('bit')),('samePc',pick('same','orig'))]:
        print(label,len(b),*[f'{key} {M(b,key):.4f} [{Q(b,key,.25):.3f}, {Q(b,key,.75):.3f}] {W(b,key)} wins' for key in ('speed','rate')if values(b,key)])
    for (test,),b in groups(readc('native/pairs.csv'),'test').items():
        if test not in ['cc','ccu','cg','cgu']:continue
        print(test,[(k,round(M(v),3),round(M(v,'AallL2'),3),round(M(v,'BallL2'),3))for k,v in groups(b,'tag').items()])
if __name__=='__main__':
    if '--rebuild'in sys.argv:rebuild()
    compact();mainstats()
    if '--check'in sys.argv:sensitive()

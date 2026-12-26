"""Map driver interval totals to tagged plateaux without using A/B labels.
Time origin estimated only with low-IPC separators, then independently cross-checked with the
worker's own iteration progress and the integral of retired instructions.
"""
import csv,math,statistics as st,sys,bisect
from pathlib import Path
from tabulate import read,write,groups,num,ip,median
from matched import blocks,show
from sizes import outer
def decode(file):
    phase=[];progress={};key=[]
    for l in file.read_text().splitlines():
        z=l.split(',')
        if z[0]=='PHASE':
            if z[1]=='j':key=z[1:]
            else:phase.append(dict(zip(key,map(num,z[1:]))))
        if z[0]=='PROGRESS':progress[int(z[1])]=[tuple(map(float,x.split(':')))for x in z[2:]]
        if z[0]=='END':done,finish=map(float,z[1:])
    return phase,progress,done,finish
def where(t,xy):
    j=bisect.bisect_left(xy,(t,-1))
    if j==0:return xy[0][1]
    if j==len(xy):return xy[-1][1]
    t0,p0=xy[j-1];t1,p1=xy[j];return p0+(p1-p0)*(t-t0)/(t1-t0)
def align(p,windows,done,finish):
    seps=[(r['mark'],r['begin'])for r in p]+[(done,finish)]
    end=windows[-1]['t']
    win=[];prev=0
    for w in windows:
        t=w['t']
        if t>prev and w['cyc']>0:
            ipc=w['ins']/w['cyc']
            signal=1-min(1,abs(ipc-.354)/.165)
            win.append(((t+prev)*.5,signal))
        w['start']=prev
        prev=t
    def score(offset):
        total=0; j=0
        for t,signal in win:
            t-=offset
            while j<len(seps) and seps[j][1]<t:j+=1
            if j==len(seps):break
            a,b=seps[j]
            if a<=t<=b:
                total+=(signal-.25)*max(0,min(1,min(t-a,b-t)/13))
        return total
    # Source counters start just before launching, and end after the final marker.
    # Search broadly for long process-exit delays and trim both sides later.
    maximum=max(10,round(end-finish)+16)
    scores=[(score(h),h) for h in range(-4,maximum+1)]
    best,off=max(scores)
    return off,best/len(seps)
def analyze(file,trim=17,shift=0):
    rows=read(file.with_suffix('.counts'))
    p,progress,done,finish=decode(file)
    test,g,cpu,rep=file.stem.split('-')
    off,quality=align(p,rows,done,finish)
    off+=shift
    out=[]
    for r in p:
        tag,run,j,s=r['label'].split(':')
        x={k:r[k] for k in ('cpu','line','kib','fn','passes','pc')}
        x.update(test=test,tag=tag,group=g,run=int(run),rep=0,side=int(s),seq=int(j),delta=r['d'],offset=off,quality=quality)
        xy=[(r['begin'],0),*progress[r['j']],(r['end'],r['passes'])]
        mid=[w for w in rows if w['start']>=r['begin']+off+trim and w['t']<=r['end']+off-trim and w['t']>w['start']]
        if not mid: raise ValueError((file,tag,'no whole intervals'))
        start=mid[0]['start']-off;stop=mid[-1]['t']-off
        calls=where(stop,xy)-where(start,xy)
        l=r['kib']*16
        work=calls*l
        expect=ip(r['fn'])+(outer.get(r['fn'],10)+9.)/l
        if r['fn'].startswith('pad'):
            from spacing import patterns
            expect=3.5+patterns[r['fn'][4]].count('P')+19/l
        if test in ('cg','cc','cgu','ccu'):
            from compiled_ip import perline
            expect=perline[test]
        if test in ('fg','fc'):
            from fused_ip import per_kernel
            expect=per_kernel[r['fn']]
        if r['fn'].startswith('seg'):
            lg=int(r['fn'][3:].split('x')[0])
            # phase3.exe GCC listing (seg0/seg1), 9 wrapper + 10 entry/exit
            # per piece. Approx. 23+9 outer instructions per sweep.
            expect=3.5+19/(2**lg/64)+32/l
        ins=sum(w['ins']for w in mid)
        cyc=sum(w['cyc']for w in mid)
        x['GBs']=r['passes']*l*64/(1.e6*(r['end']-r['begin']))
        x['midGBs']=work*64/(1.e6*(stop-start))
        x['nwin']=len(mid);x['duration']=stop-start
        x['L']=work;x['expect']=expect;x['expectedIns']=work*expect
        x['recordedIns']=ins
        x['error']=100*(ins/(work*expect)-1)if work else 1e5
        x['ipc']=ins/max(1,cyc);x['GHzU']=cyc/((stop-start)*1.e6)
        for key in rows[0]:
            if key not in ('start','t'):
                total=sum(w[key]for w in mid)
                x[key]=total*expect/max(ins,1)
                x['work_'+key]=total/max(work,1)
        if 'mabSum' in x:x['MAB']=x['mabSum']/max(1e-8,x['cyc'])
        x['ok']=int(abs(x['error'])<=5 and quality>=0.7 and len(mid)>=4)
        out.append(x)
    return out
def get(base,test=None,trim=17,shift=0):
    return [r for f in sorted(Path(base).glob((test or '*')+'-*.marks')) for r in analyze(f,trim,shift)]
def paired(rows,valid=False):
    res=[]
    for (k,t,g,run),b in groups(rows,'test tag group run').items():
        if len(b)!=4:raise ValueError((k,t,g,run,len(b)))
        if valid and any(not r['ok'] for r in b): continue
        if any(not r['cyc']for r in b):continue
        pair=blocks(b)[0];pair['test']=k
        pair['ok']=int(all(r['ok']for r in b))
        pair['maxerr']=max(abs(r['error']) for r in b)
        res.append(pair)
    return res
if __name__=='__main__':
    root=Path(sys.argv[1]);a=get(root,*sys.argv[2:]);p=paired(a)
    print(len(a),len(p),sum(x['ok']for x in a),sum(x['ok']for x in p),'median err',round(median(a,'error'),3),'quality',round(median(a,'quality'),3))
    write(root/'plateaux.csv',a);write(root/'pairs.csv',p)
    for (t,),b in groups(p,'test').items():
        print(t);show(b)

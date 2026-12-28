"""Marker alignment and numeric extraction shared with the original local uProf lab."""
from pair import *
import bisect, statistics as st
def num(x):
    try:return int(x)
    except ValueError:
        try:return float(x)
        except ValueError:return x
def parse(folder,cpu,g):
    fs=list(folder.rglob('report_core_cpu_%d.csv'%cpu))
    if len(fs)!=1: raise ValueError('report count '+str(len(fs)))
    lines=fs[0].read_text(encoding='utf-8-sig').splitlines()
    n=next(i for i,x in enumerate(lines) if x.startswith('Relative Time'))
    header=next(csv.reader([lines[n]]))[2:8]
    if header!=names(g): raise ValueError((header,names(g)))
    rows=[]
    for cells in csv.reader(lines[n+1:]):
        if len(cells)<8:continue
        t=int(cells[0])
        v=[int(float(x)) for x in cells[2:8]]
        rows.append([t,*v])
    if not rows:raise ValueError('no data')
    return rows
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

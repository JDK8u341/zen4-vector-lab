"""Align stock AMD uProfPcm relative-time windows to the probe's progress samples."""
import csv,sys,statistics as st,bisect
from pathlib import Path
def save(file):
    group=file.stem[:-2];cpu=int(file.stem[-2:])
    lines=file.read_text(encoding='utf-8',errors='replace').splitlines()
    marks=[l for l in lines if l[:2] in ('P,','Q,','E,')]
    assert marks and marks[-1].startswith('E,')
    file.with_suffix('.marks').write_text('\n'.join(marks)+'\n',encoding='ascii')
    inputfiles=list(file.with_suffix('').rglob(f'report_core_cpu_{cpu}.csv'))
    assert len(inputfiles)==1
    lines=inputfiles[0].read_text(encoding='utf-8-sig').splitlines()
    i=next(i for i,l in enumerate(lines) if l.startswith('Relative Time'))
    header=next(csv.reader([lines[i]]))[2:8]
    assert len(header)==6 and header[:2]==['ins','cyc']
    with file.with_suffix('.counts').open('w',newline='') as f:
        w=csv.writer(f);w.writerow(['ms',*header])
        for x in csv.reader(lines[i+1:]):
            if len(x)>=8:w.writerow([int(x[0]),*[int(float(t))for t in x[2:8]]])
def progress(points,t):
    i=bisect.bisect_left(points,(t,-1))
    if i<=0:return points[0][1]
    if i>=len(points):return points[-1][1]
    x,y=points[i-1];a,b=points[i]
    return y+(b-y)*(t-x)/(a-x)
def analyze(file,trim=22,adj=0,expected_fast=24.0):
    rows=[{k:int(v)for k,v in w.items()} for w in csv.DictReader(file.with_suffix('.counts').open())]
    p=[];q={}
    for s in file.read_text().splitlines():
        x=s.split(',')
        if x[0]=='P':p.append((int(x[1]),int(x[2]),int(x[3]),x[4],*map(float,x[5:])))
        if x[0]=='Q':q[int(x[1])]=[tuple(map(float,t.split(':')))for t in x[2:]]
        if x[0]=='E':e,last=map(float,x[1:])
    assert len(p)%4==0 and len(q)==len(p)
    gaps=[(m,s)for i,r,d,label,m,s,t,g in p]+[(e,last)]
    samples=[];prev=0
    for w in rows:
        t=w['ms']
        if t>prev and w['cyc']>0:
            signal=1-min(1,abs(w['ins']/w['cyc']-.354)/.175)
            samples.append(((prev+t)*.5,signal))
        w['prev']=prev;prev=t
    def score(delta):
        y=0;v=0.
        for x,a in samples:
            x-=delta
            while y<len(gaps) and x>gaps[y][1]:y+=1
            if y==len(gaps):break
            left,right=gaps[y]
            if x>=left:v+=(a-.25)*min(1,min(x-left,right-x)/12)
        return v
    _,shift=max((score(t),t)for t in range(-16,max(24,round(prev-last)+48)))
    shift+=adj
    result=[]
    for i,r,d,label,m,s,t,g in p:
        stream=[(s,0),*q[i],(t,g)]
        samples2=[w for w in rows if w['prev']>=s+trim+shift and w['ms']<=t-trim+shift and w['ms']>w['prev']]
        assert samples2
        a=samples2[0]['prev']-shift;b=samples2[-1]['ms']-shift
        ticks=progress(stream,b)-progress(stream,a)
        work=ticks*4096.
        z=dict(session=file.stem,id=i,round=r,delta=d,name=label,shift_ms=shift,windows=len(samples2),span_ms=b-a,
            generations=ticks,gcell_s=work*512/(b-a)/1e6)
        for k in samples2[0]:
            if k not in ('ms','prev'):z[k]=sum(w[k] for w in samples2)/work
        expected=42.0 if label=='old' else expected_fast
        z['rate']=512/z['cyc']
        z['ipc']=z['ins']/z['cyc'];z['passed']=int(abs(z['ins']/expected-1)<.05)
        result.append(z)
    return result
def main():
    root=Path('pmc')
    if 'export' in sys.argv:
        for f in root.glob('check*.log'):save(f)
    rs=[v for f in sorted(root.glob('check*.marks'))for v in analyze(f)]
    dest=root/'by_phase.csv'
    with dest.open('w',newline='')as fp:
        w=csv.DictWriter(fp,fieldnames=list(rs[0]));w.writeheader();w.writerows(rs)
    print('sessions',len(rs)//32,'phases',len(rs))
    for label in ('old','fast'):
        a=[v for v in rs if v['name']==label]
        print(label,'pass',sum(v['passed']for v in a),'/',len(a), {k:round(st.median(v[k] for v in a),3)for k in ['ins','cyc','ops','ld','br','ipc','gcell_s']})
    for strict in (False,True):
        pairs=[]
        for i in range(0,len(rs),4):
            z=rs[i:i+4]
            if strict and not all(v['passed']for v in z):continue
            def avg(n):return st.mean(v['cyc']for v in z if v['name']==n)
            pairs.append(avg('old')/avg('fast'))
        if pairs:print('strict'if strict else'all',len(pairs),round(st.median(pairs),4))
if __name__=='__main__':main()

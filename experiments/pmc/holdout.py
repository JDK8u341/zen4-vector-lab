"""Test the fixed line-distance predictions again on new input tuples.
Controls also include ALL initial WSL classification errors at 15%, listed separately.
Prediction before collecting holdout data: line distance 8 identifies
rate>1.15, delta(44.01)>0.10 and delta(71.08)>0.10. No other thresholds here.
"""
from slide import compile_shift
from tabulate import read,write,groups,median
from pathlib import Path
import sys,os,random,subprocess as sp
from matched import samples,blocks
from events import codes
def choices():
    orig=[r for r in read('results/slide.csv') if r['src']=='WSL']
    used={r['tag'] for r in orig}
    for r in orig:
        if r['actual']!=r['linepred']:yield 'recheck',r['tag']
    rng=random.Random(87451)
    # Within each sampled pair of intra-line phases we cover THREE distances.
    # Require the combination to be new for every distance.
    # Distinct primary phases are possible for byte loads only.
    for t,align,count in [('b',1,120),('x',16,24),('y',32,16)]:
        n=0
        while n<count:
            s=rng.choice(range(0,64,align)); end=rng.randrange(64)
            tags=[f'{t}{s:02}d{64*l+end-s}' for l in (7,8,9)]
            if any(tag in used for tag in tags): continue
            n+=1
            for tag in tags:
                used.add(tag)
                yield 'new',tag
def linux(exe):
    seq=list(choices()); assert len(seq)==500
    ev=','.join('%x'%q for q in codes('trace'))
    base=Path('self');base.mkdir(exist_ok=True)
    for run,cpu in enumerate([10,4,6,0,8,2]):
        r=random.Random(32177+run)
        todo=[]
        for j in range(10):
            ii=list(range(len(seq)));r.shuffle(ii)
            for i in ii:
                typ,tag=seq[i]
                t,s,d=tag[0],int(tag[1:3]),int(tag[4:])
                f='edge'+t+'before2'
                pos=64*((run*13+j*7+1)%64)+s
                todo.append(f'{tag}:{run}:{j} 4096 {pos} {f}0 {d} {f}1 {d} trace {ev} 48 {(i+run+j)%2}')
        p=base/f'hold_{run}.plan'
        if p.exists() or p.with_suffix('.csv').exists():raise FileExistsError(p)
        p.write_text('\n'.join(todo)+'\n')
        with p.with_suffix('.csv').open('wb') as out:
            sp.run([str(exe),str(cpu),'4096',str(p)],stdout=out,check=True)
        print('completed hold',run,cpu,len(todo),flush=True)
    write(base/'hold-blocks.csv',blocks(list(samples(base,'hold'))))
def winsched(test,cpu,rep):
    tags=[tag for kind,tag in choices()if kind=='recheck']
    rng=random.Random(992+rep)
    idx=list(range(len(tags)));rng.shuffle(idx)
    for i in idx:
        tag=tags[i];t,s,d=tag[0],int(tag[1:3]),int(tag[4:])
        pos=64*((rep*19+2)%64)+s
        for j in range(4):
            bit=int(j in (1,2))^((rep+i)%2)
            yield f'{tag}:{rep}:{j}:{bit} 4096 {pos} edge{t}before2{bit} {d} 153'
def win(exe):
    import native
    from align import get,paired
    native.schedule=winsched
    for rep,cpu in enumerate([4,10,2,8,6,12,14,0]):
        native.run('native','recheck','trace',cpu,rep,str(exe))
    allp=get('native')
    write('native/plateaux.csv',allp);write('native/pairs.csv',paired(allp))
def summary():
    res=[];what={tag:kind for kind,tag in choices()}
    for src,r in [('WSL',read('self/hold-blocks.csv')),('uProf',[v for v in read('native/pairs.csv') if v['test']=='recheck'])]:
        for (tag,),v in sorted(groups(r,'tag').items()):
            t,s,d=tag[0],int(tag[1:3]),int(tag[4:])
            line=(s+d)//64
            assert all(z['line']%64==s and z['dA']==z['dB']==d for z in v)
            row=dict(src=src,tag=tag,kind=what[tag],width=t,s=s,d=d,line=line,n=len(v),rate=median(v,'rate'),speed=median(v,'speed'))
            for k in ['allL2','l2burstL3']:
                for a in 'AB':row[a+k]=median(v,a+k)
                row['gap'+k]=row['B'+k]-row['A'+k]
            row.update(pred=int(line==8),fixed=int(512<=d<576),rate15=int(row['rate']>1.15),L2=int(row['gapallL2']>.10),burst=int(row['gapl2burstL3']>.10))
            res.append(row)
    for k,v in groups(res,'src kind').items():
        print(k,len(v),'correct speed,L2,Burst,fixed-speed',*[sum(x[a]==x[b]for x in v)for a,b in [('pred','rate15'),('pred','L2'),('pred','burst'),('fixed','rate15')]])
        for l,m in groups(v,'line').items():
            print(l,len(m),*(round(median(m,k),3)for k in ['rate','gapallL2','gapl2burstL3']))
    write('results/holdout.csv',res)
if __name__=='__main__':
    if 'run'in sys.argv:(win if os.name=='nt'else linux)(compile_shift())
    if 'summary'in sys.argv:summary()

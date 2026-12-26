"""Out-of-sample line-distance check.
P mod 64 = s. Competing predictions: d in [512,575] vs floor((s+d)/64)==8.
Predict positive if paired cycles ratio exceeds 1.15. No performance filtering.
In this experiment only, 'line' encodes the byte position inside a 4 KiB page.
"""
from pathlib import Path
import os,sys,subprocess as sp,random
from events import codes
from tabulate import read,write,groups,median
from matched import samples,blocks
def compile_shift():
    win=os.name=='nt'
    fn='phase.c' if win else 'measure.c'
    src=Path(fn).read_text()
    orig='const B* p=base+'+('' if win else '(size_t)')+'line*64;'
    assert src.count(orig)==1
    src=src.replace(orig,'const B* p=base+line;')
    d=Path('slide-build');d.mkdir(exist_ok=True)
    (d/fn).write_text(src)
    exe=d/('shift.exe' if win else 'shift')
    sp.run(['gcc','-O3','-Wall','-Wextra','-std=gnu11','-mtune=generic','-I.',str(d/fn),'loops.S','-o',str(exe)],check=True)
    return exe
def template(t):
    if t=='b':return range(64)
    if t=='x':return range(0,64,16)
    if t=='y':return [0,32]
def cells():
    for t in ['b','x','y']:
        for s in template(t):
            for d in sorted(set([448,464,480,496,511,512,527,543,559,575,576,511-s,512-s,575-s,576-s])):
                yield t,s,d
def linux(exe):
    seq=list(cells()); ev=','.join('%x'%q for q in codes('trace'))
    base=Path('self');base.mkdir(exist_ok=True)
    for run,cpu in enumerate([2,8,4,10,6,0]):
        r=random.Random(758+run)
        todo=[]
        for j in range(4):
            ii=list(range(len(seq)));r.shuffle(ii)
            for i in ii:
                t,s,d=seq[i]
                f='edge'+t+'before2'
                pos=64*((run*17+j*13)%64)+s
                todo.append(f'{t}{s:02}d{d}:{run}:{j} 4096 {pos} {f}0 {d} {f}1 {d} trace {ev} 32 {(i+run+j)%2}')
        p=base/f'slide_{run}.plan'
        if p.exists() or p.with_suffix('.csv').exists():raise FileExistsError(p)
        p.write_text('\n'.join(todo)+'\n')
        with p.with_suffix('.csv').open('wb') as out:
            sp.run([str(exe),str(cpu),'4096',str(p)],stdout=out,check=True)
        print('completed',run,cpu,len(todo),flush=True)
    write(base/'slide-blocks.csv',blocks(list(samples(base,'slide'))))
def winsched(test,cpu,rep):
    todo=[(0,511),(63,511),(0,575),(63,575),(0,480),(32,480),(0,544),(32,544),(0,512),(63,512)]
    r=random.Random(71237+rep)
    ii=list(range(len(todo)));r.shuffle(ii)
    for i in ii:
        s,d=todo[i]
        pos=64*((rep*11)%64)+s
        for j in range(4):
            bit=int(j in (1,2))^((i+rep)%2)
            yield f'b{s:02}d{d}:{rep}:{j}:{bit} 4096 {pos} edgebbefore2{bit} {d} 152'
def windows(exe):
    import native
    from align import get,paired
    native.schedule=winsched
    for rep,cpu in enumerate([4,10,2,8,6,12,14,0,10,4,8,2]):
        native.run('native','slide','trace',cpu,rep,str(exe))
    allp=get('native')
    write('native/plateaux.csv',allp)
    write('native/pairs.csv',paired(allp))
def reduce():
    out=[]
    for src,r in [('WSL',read('self/slide-blocks.csv')),('uProf',[v for v in read('native/pairs.csv') if v['test']=='slide'])]:
        for (tag,),z in sorted(groups(r,'tag').items()):
            t,s,d=tag[0],int(tag[1:3]),int(tag[4:])
            line=(s+d)//64
            assert all(v['line']%64==s and v['dA']==v['dB']==d for v in z)
            y=median(z,'rate')
            out.append(dict(src=src,tag=tag,width=t,s=s,d=d,line=line,n=len(z),rate=y,speed=median(z,'speed'),
                actual=int(y>1.15),linepred=int(line==8),fixedpred=int(512<=d<576),
                **{k:median(z,k)for k in ['AallL2','BallL2','Al2burstL3','Bl2burstL3']}))
    for key,z in groups(out,'src width').items():
        print(*key,len(z),'correct line vs fixed',*[sum(v[k]==v['actual'] for v in z)for k in ['linepred','fixedpred']])
        for j,w in sorted(groups(z,'line').items()):
            print(*j,len(w),*(round(median(w,k),3)for k in ['rate','speed','AallL2','BallL2','Al2burstL3','Bl2burstL3']),sum(q['actual'] for q in w))
    Path('results').mkdir(exist_ok=True)
    write('results/slide.csv',out)
if __name__=='__main__':
    if 'run' in sys.argv:(windows if os.name=='nt' else linux)(compile_shift())
    if 'summary' in sys.argv:reduce()

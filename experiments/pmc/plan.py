"""Generate matched ABBA/BAAB plans and collect them locally. No external packages."""
from pathlib import Path
import random,subprocess,sys,os
from events import sets,codes
def cases(test):
    # label, KiB, loop0, offset0, loop1, offset1, counters, measured MiB per window
    if test=='calibrate':
        for kib in [8,256,4096,65536]:
            for k in ['math','vector','orig20']:
                for g in ['check','cal','data','pf','mab','tlb','response']:
                    yield f'{k}_{kib}',kib,k,512,k,512,g,32 if kib<65536 else 64
    if test=='bit':
        for g in 'check pf str reg next burst origin req data mab src tlb stall slots response trace'.split():
            yield 'main',4096,'orig20',512,'orig21',512,g,64
    if test=='ctrl':
        for v in ('orig','reverse','steady','mov','or0','imul','alt','t0','t1'):
            for j in (range(4) if v in ('orig','reverse','steady','alt') else [2]):
                for g in ('trace','sides','stall','check') if j==2 else ('trace',):
                    yield v+str(j),4096,f'{v}{j}0',512,f'{v}{j}1',512,g,32
        for d in (0,64,384,448,511,513,575,576,640,768,1024,1536,2048,4096,-512):
            yield 'd'+str(d),4096,'orig20',d,'orig21',d,'trace',32
        for n in (8,128,512,768,1024,1152,1536,2048,8192,12288,16384,32768,65536):
            yield 'k'+str(n),n,'orig20',512,'orig21',512,'trace',32
        for k in ['orig20','orig21','plain','vector']:
            for g in ('trace','sides'):
                yield 'edge'+k,4096,k,511,k,512,g,32
        for k in ['orig20','orig21']:
            yield 'null'+k,4096,k,512,k,512,'trace',64
    if test not in ('calibrate','bit','ctrl'):
        from extra import additional
        yield from additional(test)
def make(test,cpu,run,reps,native=False):
    rows=list(cases(test))
    m=max(x[1]for x in rows)
    r=random.Random(20261226+run*102+cpu)
    schedule=[]
    for j in range(reps):
        idx=list(range(len(rows)))
        r.shuffle(idx)
        for i in idx:
            label,n,a,d,b,e,g,mb=rows[i]
            line=(run*17+13*j)%64
            ev=','.join('%x'%v for v in codes(g)) if not native else '-'
            flip=(run+i+j)%2
            schedule.append(f'{label}:{run}:{j} {n} {line} {a} {d} {b} {e} {g} {ev} {mb} {flip}')
    return m,'\n'.join(schedule)+'\n'
def collect(prefix,test,cpus,reps,native=False,binary=None):
    root=Path(prefix)
    root.mkdir(exist_ok=True)
    exe=binary or ('measure.exe' if native else 'measure')
    for j,c in enumerate(cpus):
        n,plan=make(test,c,j,reps,native)
        p=root/f'{test}_{j}.plan'
        out=p.with_suffix('.csv')
        if out.exists():
            assert p.read_text()==plan
            if sum(1 for _ in out.open())==4*len(plan.splitlines())+1:continue
            raise RuntimeError('incomplete file '+str(out))
        p.write_text(plan,encoding='ascii')
        with out.open('wb') as f:
            subprocess.run([str(Path(exe).resolve()),str(c),str(n),str(p)],stdout=f,check=True)
        assert sum(1 for _ in out.open())==4*len(plan.splitlines())+1
        print(out,4*len(plan.splitlines()),flush=True)
if __name__=='__main__':
    collect(sys.argv[1],sys.argv[2],list(map(int,sys.argv[3].split(','))),int(sys.argv[4]),os.name=='nt',sys.argv[5] if len(sys.argv)>5 else None)

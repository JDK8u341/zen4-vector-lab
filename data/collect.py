"""Capture aggregate user-mode counts only on the logical CPU occupied by our probe.
Run from the experiment directory. Logs, raw uProf sessions and per-interval CSV retained.
No forced reclamation, no system-wide trace, no driver or power setting changes.
"""
import csv, sys, os, re, statistics as st, time, subprocess as sp, random, math
from pathlib import Path
from events import ini,names,sets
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
def capture(root,i,p):
    tag,cpu,line,kib,kernel,d,mib,g,rep,seq,side=p
    ident=f'{i:05d}'
    folder=root/ident
    log=root/(ident+'.log')
    if not log.exists():
        conf=Path('cfg')/(g+'.ini')
        conf.parent.mkdir(exist_ok=True)
        conf.write_text(ini(g),encoding='ascii')
        pcm=os.environ.get('UPROF_PCM',r'C:\Program Files\AMD\AMDuProf\bin\AMDuProfPcm.exe')
        args=[pcm,'--config','core='+str(conf.resolve()),'-u','1','-c','core='+str(cpu),'-x',str(cpu),'-I','16','-T','-O',str(folder),'--',str(Path('measure.exe').resolve()),str(cpu),str(kib),'burn',kernel,str(d),str(mib),str(line)]
        r=sp.run(args,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=60)
        log.write_bytes(r.stdout)
        if r.returncode: raise RuntimeError(r.stdout[-1000:])
    trace=log.read_bytes().decode('utf-8','replace')
    b=next(x for x in trace.splitlines() if x.startswith('burn,')).split(',')
    if (int(b[1]),int(b[4]),int(b[5]),b[6],int(b[7]))!=(cpu,kib,line,kernel,d): raise ValueError('session mismatch')
    rows=parse(folder,cpu,g)
    ns=float(b[10]);gb=float(b[11]);passes=int(b[9])
    lines=kib*1024//64*passes
    assert lines*64==int(b[12]) or kernel.startswith(('sad','two','real'))
    common=[ident,tag,cpu,line,kib,kernel,d,mib,g,rep,seq,side,passes,ns,gb,b[15],lines]
    return common,rows
keys='id tag cpu line kib fn d mib group rep seq side passes ns GBs pc lines'.split()
def run(base,plans):
    root=Path(base);root.mkdir(exist_ok=True)
    planfile=root/'schedule.csv'
    schedule='\n'.join(','.join(map(str,p)) for p in plans)+'\n'
    if planfile.exists():assert planfile.read_text()==schedule,'use a fresh directory'
    else:planfile.write_text(schedule,encoding='ascii')
    with (root/'series.csv').open('w',newline='') as f:
        out=csv.writer(f)
        out.writerow(keys+['j','t','dt','ins','cyc','ev0','ev1','ev2','ev3'])
        for i,p in enumerate(plans):
            common,rows=capture(root,i,p)
            prev=0
            for j,(t,*c) in enumerate(rows):
                out.writerow([*common,j,t,t-prev,*c]);prev=t
            f.flush()
            if i<4 or i%25==24 or i==len(plans)-1:
                print(base,i+1,'/',len(plans),p[0],p[4],p[7],common[14],len(rows),flush=True)
def pair(tag, a, b, groups, cpus=(4,8,12),kib=4096,mib=24576,seed=166):
    rng=random.Random(seed)
    for rep,cpu in enumerate(cpus):
        line=(0,13,47,3,27,31,62,16)[rep%8]
        gs=groups.split()
        rng.shuffle(gs)
        for g in gs:
            flip=(rep+seed+groups.split().index(g))%2
            for seq in range(4):
                side=int(seq==1 or seq==2)^flip
                k,d=(a,b)[side]
                yield tag,cpu,line,kib,k,d,mib,g,rep,seq,side
def series(phase):
    focus=('orig20',512),('orig21',512)
    if phase=='primary':
        return list(pair('bit',*focus,'pf str reg next burst origin req data mab src tlb stall slots response check'))
    if phase=='test':
        return list(pair('bit',*focus,'pf str req',cpus=[4]))
    if phase=='cal':
        cases=[]
        for kib,mb in [(8,49152),(256,49152),(4096,32768),(65536,8192)]:
            cases+=list(pair(f'k{kib}',('vector',0),('orig20',512),'cal data pf req',cpus=[6],kib=kib,mib=mb))
        return cases
    raise ValueError(phase)
if __name__=='__main__':
    run(sys.argv[2] if len(sys.argv)>2 else sys.argv[1],series(sys.argv[1]))

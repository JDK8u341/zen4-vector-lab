"""Time-marked Windows uProfPcm experiment. One core and one hardware group at a time."""
from collect import parse,ini,names
from pathlib import Path
import math, csv, statistics as st, random, sys, subprocess as sp,os
def schedule(test,cpu,rep):
    rng=random.Random(1571*rep+3109*cpu)
    line=(rep*13+(cpu%4)*7)%64
    groups=[]
    def add(tag,a,b,d=512,e=None,k=4096,ms=155):
        groups.append((tag,k,line,a,d,b,d if e is None else e,ms))
    if test.startswith('load'):
        add('orig','orig20','orig21',ms=180)
        add('near','orig20','orig21',511,ms=180)
        add('same','orig20','orig20',ms=180)
    elif test=='triad':
        for v in ['orig','reverse','steady']:
            add(v,v+'20',v+'21')
        add('near','orig20','orig21',511)
        add('plainEdge','plain','plain',511,512)
        add('same','orig20','orig20')
    elif test=='main':
        add('orig','orig20','orig21',ms=215)
        add('origII','orig20','orig21',ms=215)
    elif test=='cal':
        for k in [8,256,4096,65536]:add('k'+str(k),'vector','orig20',k=k,ms=160)
    elif test=='treat':
        for v in ['or0','imul','mov','alt','t0','t1']:
            add(v,v+'20',v+'21')
        for j in [0,1,3]:add(f'slot{j}',f'orig{j}0',f'orig{j}1')
    else:
        from extra import extra_native
        extra_native(test,add)
    order=list(range(len(groups)));rng.shuffle(order)
    for i in order:
        tag,k,line,a,d,b,e,ms=groups[i]
        flip=(rep+i+cpu//2)%2
        for j in range(4):
            side=int(j in (1,2))^flip
            name,dist=((a,d),(b,e))[side]
            yield f'{tag}:{rep}:{j}:{side} {k} {line} {name} {dist} {ms}'
def run(base,test,g,cpu,rep,exe='phase.exe'):
    root=Path(base)
    root.mkdir(exist_ok=True)
    ident=f'{test}-{g}-{cpu}-{rep:03d}'
    config=root/(g+'.ini')
    config.write_text(ini(g),encoding='ascii')
    plan=root/(ident+'.phases');out=root/ident;log=plan.with_suffix('.log')
    phase=list(schedule(test,cpu,rep))
    nk=max(int(x.split()[1]) for x in phase)
    content='\n'.join(phase)+'\n'
    if plan.exists():assert plan.read_text()==content
    else: plan.write_text(content,encoding='ascii')
    if not log.exists():
        if out.exists():raise RuntimeError('partial session '+ident)
        pcm=os.environ.get('UPROF_PCM',r'C:\Program Files\AMD\AMDuProf\bin\AMDuProfPcm.exe')
        args=[pcm,'--config','core='+str(config.resolve()),'-u','1','-c','core='+str(cpu),'-x',str(cpu),'-I','16','-T','-O',str(out),'--',str(Path(exe).resolve()),str(cpu),str(nk),str(plan.resolve())]
        if test.startswith('load'):
            # Primary is pinned in phase.c. A worker can only be placed after dropping
            # the optional process-wide -x restriction, while -c stays on the primary.
            cpu2=cpu^1 if test[4]=='s'else (cpu+4)%16
            mode=int(test[5])
            i=args.index('-x')
            del args[i:i+2]
            args.extend([str(cpu2),str(mode)])
        r=sp.run(args,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=150)
        log.write_bytes(r.stdout)
        if r.returncode:raise RuntimeError(r.stdout[-750:])
    text=log.read_text(encoding='utf-8',errors='replace')
    assert text.count('PHASE,')==len(phase)+1 and 'END,'in text
    rows=parse(out,cpu,g)
    # Plain numerical extracts for reproducibility. No host identifiers or absolute paths.
    with plan.with_suffix('.counts').open('w',newline='') as f:
        w=csv.writer(f)
        w.writerow(['t',*names(g)]);w.writerows(rows)
    plan.with_suffix('.marks').write_text('\n'.join(l for l in text.splitlines() if l.startswith(('PHASE,','PROGRESS,','END,')))+'\n',encoding='ascii')
    print(ident,len(phase),len(rows),'windows',flush=True)
if __name__=='__main__':
    # python native.py output test grp1,grp2 CPU1,CPU2 [first-rep] [binary]
    gs=sys.argv[3].split(',')
    for j,c in enumerate(map(int,sys.argv[4].split(','))):
        for g in gs[j%len(gs):]+gs[:j%len(gs)]:
            run(sys.argv[1],sys.argv[2],g,c,j+(int(sys.argv[5])if len(sys.argv)>5 else 0),sys.argv[6] if len(sys.argv)>6 else 'phase.exe')

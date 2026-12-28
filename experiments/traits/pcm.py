"""Windows-only user-mode AMDuProfPcm on one occupied logical core, no PMU reset."""
from phases import *
from ref.events import ini,sets
import fetch
from cadence import tag
def mplan(i,cpu,g):
    cfg=[(1,8,5040),(3,8,5040),(3,8,12288),(3,8,64512),(3,9,64512),(3,10,64512)]
    for j,(s,d,k)in enumerate(cfg):
        a=tag(4,2,0,'z',s)
        name=f's{s}d{d}k{k}'
        yield name,k,64*((i*13+7)%64),a+'0',d*64,a+'1',d*64,185
def build(n):
    stem='fetch' if n in ('stride','stride2')else n
    if n in ('stride','stride2'):fetch.build()
    elif n=='breaks':
        import breaks
        breaks.build()
    elif n=='wide':
        import wide
        wide.build()
    elif n=='pack':
        import pack
        pack.build()
    elif n=='record':
        import record
        record.build()
    else:raise KeyError(n)
    src=Path('bin')/(stem+'_src')
    phase=Path('ref/phase.c').read_text().replace('base+line*64;','base+line;')
    if n=='pack':
        import pack
        phase=pack.revise(phase)
    if n=='breaks':
        phase=(phase.replace('const int soft=!strncmp(name,"pf",2);','')
                     .replace('p+(soft?512:d);','base+limit+4096;')
                     .replace('soft?(size_t)(p+d):4095;', 'mask_threshold(d);')
                     .replace('guard=sum;', 'guard=sum; if(sum!=calls*(n/4)*d/256)exit(13);'))
    if n=='wide':
        phase=(phase.replace('const B* p=base+line;', 'const B* p=base+line+fieldid(name[2])*limit;')
                     .replace('const int soft=!strncmp(name,"pf",2);','')
                     .replace('p+(soft?512:d);','base+4*limit+4096;')
                     .replace('soft?(size_t)(p+d):4095;', 'widevalue((unsigned)d);')
                     .replace('guard=sum;', 'guard=sum; if(sum!=calls*(n>>fieldid(name[2]))*d/256)exit(13);'))
    (src/'phase.c').write_bytes(phase.encode())
    exe=Path('bin')/(stem+'_pcm.exe')
    cmd('gcc','-std=gnu11','-O3','-Wall','-mtune=generic','-I.',src/'phase.c','bin/'+stem+'.S','-o',exe)
    return exe
def capture(n,g,i,cpu,plan,exe):
    ident=f'{n}-{g}-{cpu}-{i:02d}'
    root=Path('raw/pcm')
    root.mkdir(exist_ok=True)
    if (root/(ident+'.counts')).exists():raise FileExistsError(ident)
    work=Path('bin')/'pcm'
    work.mkdir(exist_ok=True)
    cfg=work/(g+'.ini')
    cfg.write_text(ini(g),encoding='ascii')
    p=work/(ident+'.phases')
    log=work/(ident+'.log')
    out=work/ident
    if out.exists():out=work/(ident+'_'+str(int(time.time())))
    seq=list(enumerate(plan(i,cpu,g)))
    rng=random.Random(5155*i+cpu+sum(map(ord,g)))
    rng.shuffle(seq); lines=[]
    for j,(name,k,pos,a,d,b,e,ms)in seq:
        for h in range(4):
            side=int(h in (1,2))^((i+j)%2)
            fn,dist=((a,d),(b,e))[side]
            lines.append(f'{name}:{i}:{h}:{side} {k} {pos} {fn} {dist} {ms}\n')
    p.write_bytes(''.join(lines).encode())
    size=max(x[1] for _,x in seq)
    pcm=os.environ.get('UPROF_PCM',r'C:\Program Files\AMD\AMDuProf\bin\AMDuProfPcm.exe')
    args=[pcm,'--config','core='+str(cfg.resolve()),'-u','1','-c','core='+str(cpu),'-x',str(cpu),'-I','16','-T','-O',str(out.resolve()),'--',str(exe.resolve()),str(cpu),str(size),str(p.resolve())]
    run=sp.run(args,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=120)
    log.write_bytes(run.stdout)
    if run.returncode:raise RuntimeError(run.stdout[-550:])
    text=run.stdout.decode('utf-8',errors='replace')
    assert text.count('PHASE,')==len(lines)+1 and 'END,' in text
    rows=parse(out,cpu,g)
    f=root/(ident+'.marks')
    f.write_bytes(('\n'.join(l for l in text.splitlines() if l.startswith(('PHASE,','PROGRESS,','END,')))+'\n').encode('ascii'))
    with f.with_suffix('.counts').open('w',newline='') as w:
        c=csv.writer(w);c.writerow(['t',*names(g)]);c.writerows(rows)
    print(ident,len(lines),len(rows),'intervals',flush=True)
def measure(n,plan=mplan,groups=('cnt','fill','pref'),cpus=(4,10,2,8,12,6),start=0):
    assert W
    exe=build(n)
    for i,cpu in enumerate(cpus,start):
        for g in groups[i%len(groups):]+groups[:i%len(groups)]:capture(n,g,i,cpu,plan,exe)
if __name__=='__main__' and 'run'in sys.argv:
    measure('stride',start=int(sys.argv[-1]) if sys.argv[-1].isdecimal()else 0)

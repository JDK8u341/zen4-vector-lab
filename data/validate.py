"""Independent Windows acceptance matrix. Only the benchmark process is pinned."""
import os,sys,subprocess as sp,csv,statistics as st
from pathlib import Path
R=Path(__file__).resolve().parent
def tests(kind):
    # All choices are fixed by the protocol. Every round tests both engines.
    cpus=(4,8,12)
    if kind=='short':
        for j,seed in enumerate((0x8745,1824875,519420,1297325)):
            for i in range(3):
                cpu=cpus[(i+j)%3]
                for cc in (['gcc','clang']if (j+i)%2 else ['clang','gcc']):
                    yield cc,cpu,24,32,seed,None
    if kind=='odd':
        for n in (1,3,31,33,127,511,1025):
            for cc in ('clang','gcc'):
                yield cc,4,4,n,290320+n,None
    if kind=='long':
        for i,cpu in enumerate(cpus):
            for cc in (['gcc','clang'] if i%2 else ['clang','gcc']):
                yield cc,cpu,4,131072,983453,0
    if kind=='ten':
        yield 'clang',4,1,10000000,20261226,0
    if kind=='million':
        # The first observation was on CPU 4. Follow up in the opposite order on
        # each CPU. This pair of seeds puts old and fast first once each.
        for i,cpu in enumerate((4,8,12)):
            for s in ((5162390,5162389)if i==1 else (5162389,5162390)):
                yield 'clang',cpu,1,1048576,s,0
def run(kind,folder,exes,prefix='life'):
    base=Path(folder)
    base.mkdir(parents=True,exist_ok=True)
    for cc,cpu,n,g,s,d in tests(kind):
        label=f'{kind}-{cc}-{cpu}-{s}-{g}'
        csvfile=base/(label+'.csv')
        log=base/(label+'.txt')
        if csvfile.exists():
            if not log.exists()or not 'full boards match' in log.read_text():raise RuntimeError(label+' incomplete')
            continue
        cmd=[str(Path(exes).resolve()/f'{prefix}-{cc}.exe'),str(cpu),str(n),str(g),str(s),str(csvfile)]
        if d is not None:cmd.append(str(d))
        r=sp.run(cmd,stdout=sp.PIPE,stderr=sp.STDOUT,check=True,text=True)
        log.write_text(r.stdout)
        assert 'full boards match' in r.stdout
        print(label,r.stdout.splitlines()[-2].strip(),flush=True)
if __name__=='__main__':
    if len(sys.argv)<3:sys.exit('python validate.py new-results [--max] short [odd long million ten]')
    prefix='life_max' if '--max' in sys.argv else 'life'
    for k in sys.argv[2:]:
        if k=='--max':continue
        if k not in ('short','odd','long','million','ten'):sys.exit('unknown test')
        run(k,sys.argv[1],R,prefix)

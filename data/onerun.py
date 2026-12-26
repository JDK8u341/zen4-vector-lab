"""Randomized own-thread endpoint experiment. mode 0 asks for demand fills and loads.
Mode 3 simultaneously observes two independently encoded L2-hit events.
Mode 4 exchanges first/last counter read order while keeping data and gap constant.
"""
import subprocess as sp,random,sys,gzip
from pathlib import Path
def capture(folder,sessions):
    out=Path(folder);out.mkdir(exist_ok=True)
    for mode,cpu,kind,warm,reps,kib in sessions:
        path=out/(f'{kind}-{mode}-{cpu}-{warm}-{kib}.csv.gz')
        if path.exists():continue
        cmd=['./one-'+kind,str(cpu),str(mode),str(reps),str(warm),str(kib),str(3733+mode+cpu*498+warm*39)]
        z=sp.run(cmd,stdout=sp.PIPE,check=True)
        assert z.stdout.startswith(b'cpu,kib,rep,')
        with gzip.open(path,'wb',compresslevel=3)as f:f.write(z.stdout)
        print(path,len(z.stdout),flush=True)
def control():
    for cpu in [4,8]:
        for mode in [0,3,4]:
            for kind in ('regular','empty','primed','two'):
                yield mode,cpu,kind,0,32,32
def main():
    for i,c in enumerate([2,8,4,10,6,0]):
        z=[(3,c,'regular',w,224,32)for w in [0,1]]
        z.extend([(0,c,'regular',0,112,32),(4,c,'regular',0,112,32)])
        random.Random(i+206).shuffle(z)
        yield from z
def length():
    for c in [4,8,2,10]:
        for kib in [8,16,40,4]:
            yield 3,c,'regular',0,128,kib
if __name__=='__main__':
    for choice in sys.argv[1:]:
        plans={'control':control,'single':main,'length':length}
        capture(choice,plans[choice]())

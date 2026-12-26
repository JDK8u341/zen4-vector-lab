"""Uniform distance scan. One measurement per individual cache line from -8 through 159."""
from pathlib import Path
import subprocess as sp,gzip,random
root=Path('dense');root.mkdir(exist_ok=True)
sp.run(['gcc','-std=gnu11','-Wall','-Wextra','-O3','-DDENSE_GAP','one.c','single-loops.o','-o','one-dense'],check=True)
for j,c in enumerate([2,8,4,10,6,0]):
    for warm in [j%2,1-j%2]:
        path=root/f'regular-3-{c}-{warm}-32.csv.gz'
        if path.exists():continue
        cmd=['./one-dense',str(c),'3','128',str(warm),'32',str(24832+j*88+warm*9)]
        z=sp.run(cmd,stdout=sp.PIPE,check=True)
        assert z.stdout.startswith(b'cpu,kib,rep,')
        with gzip.open(path,'wb',compresslevel=3)as f:f.write(z.stdout)
        print(path,len(z.stdout),flush=True)

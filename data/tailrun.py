from pathlib import Path
import subprocess as sp,sys,os,gzip,shutil
exe='tail.exe' if os.name=='nt' else 'tailbench'
root=Path('forward'+('-win' if os.name=='nt' else '-guest'));root.mkdir(exist_ok=True)
for j,c in enumerate([4,10,12,8,14,6] if os.name=='nt' else [2,6,10,4]):
    for warm in ((0,1)if j%2==0 else (1,0)):
        q=root/f'scan-{c}-{warm}.csv.gz'
        if q.exists():continue
        cmd=[str(Path(exe).resolve()),str(c),str(288),'32',str(j*32+warm*5+908),str(warm)]
        a=sp.run(cmd,stdout=sp.PIPE,check=True)
        with gzip.open(q,'wb',compresslevel=3)as f:f.write(a.stdout)
        print(q,len(a.stdout),flush=True)

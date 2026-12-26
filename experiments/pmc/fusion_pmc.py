"""uProf check of the portable C++ sample. Each executable is checked against its final assembly."""
import subprocess as sp
import sys,random,os
from pathlib import Path
from tabulate import median,groups,write,read
from fusion import extract
def build():
    cfg={}
    for cc,compiler in [('fg','g++'),('fc','clang++')]:
        exe=Path('fusion-'+cc+'.exe')
        sp.run([compiler,'-O3','-std=c++17','-mtune=znver4','-Wall','-Wextra','fusedtrace.cpp','-o',str(exe)],check=True)
        dump=sp.check_output(['objdump','-dw','-C','-Mintel',str(exe)],text=True)
        extract(cc,dump)
        ops={}
        for line in Path('fusion-'+cc+'-bodies.txt').read_text().splitlines():
            if not line.startswith(' '):
                key=line;ops[key]=[]
            else:ops[key].append(line)
        for key,mode,scale in [('body',0,1),('body',1,1),('fuse256body',2,2),('fuse512body',3,1)]:
            count=sum('vpsadbw' in s for s in ops[key])
            assert count>0 and count%scale==0
            cfg[cc+str(mode)]=len(ops[key])*scale/count
    print(cfg)
    Path('fused_ip.py').write_text('per_kernel='+repr(cfg)+'\n')
def custom(cc,cpu,rep):
    variants=[('direct4',4096,0,0),('fused4',4096,0,2),('shift4',4096,0,1),
              ('direct8',8192,0,0),('fused8',8192,0,2),('directOff',4096,1,0)]
    ids=list(range(len(variants)));random.Random(1362+rep).shuffle(ids)
    for i in ids:
        tag,k,offset,left=variants[i]
        for j in range(4):
            bit=int(j in (1,2))^((i+rep)%2)
            mode=3 if bit else left
            yield f'{tag}:{rep}:{j}:{bit} {k} {(13*rep+5)%64} {cc}{mode} {offset} 178'
def run():
    import native
    from align import get,paired
    native.schedule=custom
    for rep,cpu in enumerate([2,6,12,10,4,14,8,0]):
        todo=[(cc,g) for cc in ['fg','fc']for g in ['trace','check']]
        random.Random(965+rep).shuffle(todo)
        for cc,g in todo:
            native.run('native',cc,g,cpu,rep,'fusion-'+cc+'.exe')
    p=get('native')
    write('native/plateaux.csv',p);write('native/pairs.csv',paired(p))
def summary():
    from evidence import nat,values
    for cc in ['fg','fc']:
        for (tag,),v in sorted(groups(nat(cc),'tag').items()):
            print(cc,tag,len(v),sum(x['ok']for x in v),*(round(median([x for x in v if x.get(k,'')!=''],k),3)for k in ['rate','speed','AallL2','BallL2','Ald','Bld','Aops','Bops']))
if __name__=='__main__':
    if 'build' in sys.argv:build()
    if 'run' in sys.argv:run()
    if 'summary'in sys.argv:summary()

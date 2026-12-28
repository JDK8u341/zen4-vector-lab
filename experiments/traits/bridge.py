"""Holdout: new shuffled ranks, misaligned inputs, all 16 word phases of the output."""
from pair import *
import filter,real
def patch(src):
    return (filter.revise(src)
      .replace('base+=PADDING;', 'base+=PADDING;const char* shift=getenv("ZEN4_SHIFT"); if(shift)base+=4*(atoi(shift)&15);')
      .replace('p=base+line;', 'p=base;')
      .replace('p+limit+4096;', 'p+limit+4096+line;'))
offsets=[0,1,2,3,7,15]
def design(i,j,cpu,rng):
    os.environ['ZEN4_SEED']=str(3822059+i*8701)
    os.environ['ZEN4_SHIFT']=str(offsets[i])
    for dest in range(16):
        relative=4*((dest-offsets[i])%16)
        for xy in ('avnk','bunk','nkop','buop','vlop','bubu'):
            yield f'{xy}_{dest:02}',256,relative,'sel'+xy[:2],128,'sel'+xy[2:],128,'mask',16 if xy=='avnk'else 48
def report(tool,platform):
    rr=summary('bridge'+tool,platform)
    zz=[]
    rows=readpairs('bridge'+tool,platform)
    for (t,i),q in sorted(grouped(rows,'tag','run').items()):
        xy,d=t.split('_')
        assert all((x['pos']//4+offsets[i])%16==int(d)for x in q)
        row=dict(vs=xy,run=i,cpu=q[0]['cpu'],src=4*offsets[i],dst=4*int(d),seed=3822059+i*8701,n=len(q),speed=med(q,'speed'))
        if platform=='wsl':row['rate']=med(q,'rate')
        zz.append(row)
    save('result/bridge'+tool+'-layout-'+platform+'.csv',zz)
    return zz
if __name__=='__main__':
    os.environ['ZEN4_SHAPE']='r'
    for tool in ['gcc','clang']:
        if 'build'in sys.argv:real.build(tool,bridge=True,fair=True)
        if 'run'in sys.argv:run(real.build(tool,bridge=True,fair=True),'bridge'+tool,design,5,seed=671177)
        if 'build'not in sys.argv:report(tool,PLAT)

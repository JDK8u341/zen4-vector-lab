"""4 KiB phase between disjoint buffers, near the L1 footprint boundary."""
from pair import *
from ref.events import sets
import cpp
sets['cap']='all allL2 dtlb ld'
def design(i,j,cpu,rng):
    for f in 'pt':
        for k in range(20,37):
            for g in range(64) if not W else range(0,64,4):
                a,b=('cpz'+f+v for v in 'rv')
                yield f'{f}_{k:02}_{g:02}',k,64*((i*23+j*7)%64),a,64*g,b,64*g,'cap',20
def occupancy(k,g):
    # Model only. Count lines of input and output landing in each set, no stack.
    z=[0]*64
    for j in range(k*16):z[j%64]+=1
    for j in range(k*4):z[(j+g)%64]+=1
    return sum(p>8 for p in z),sum(max(0,p-8)for p in z),max(z)
def report(platform):
    rr=summary('capacity',platform)
    for x in rr:
        f,k,g=x['tag'].split('_'); k=int(k);g=int(g)
        a,b,c=occupancy(k,g)
        x.update(f=f,g=g,full=a,excess=b,mx=c)
    save('result/capacity-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'run'in sys.argv:
        run(cpp.build('gcc'),'capacity',design,4 if not W else 8,seed=54613)
    report(PLAT)

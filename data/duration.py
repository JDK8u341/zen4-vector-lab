"""Hold data size fixed. Vary timed bytes to expose timer/PMU overhead."""
from pair import *
import pair,exact
def design(i,j,cpu,rng):
    for m in [1,4,16,64,128]:
        for a,b in [('m','e'),('e','e')]:
            yield f'{a}{b}_{m:03}',256,0,'exdz'+a,128,'exdz'+b,128,'mask',m
if __name__=='__main__':
    if 'run'in sys.argv:
        os.environ['ZEN4_SHAPE']='r'
        exe=exact.build()
        if W:
            run(exe,'duration',design,4,seed=91466)
            summary('duration',PLAT)
        else:
            # Interleave runs across the same vCPU. Use non-conflicting raw paths.
            for i,cpu in enumerate([4,10,0,8,2,6]):
                for platform in (('bare','wsl')if i%2 else ('wsl','bare')):
                    rng=random.Random(98431+i)
                    blocks=[]
                    for j in range(4):
                        z=[(f'{r[0]}:{i}:{j}',*r[1:],(i+j+k)%2)for k,r in enumerate(design(i,j,cpu,rng))]
                        rng.shuffle(z);blocks+=z
                    pair.W=(platform=='bare')
                    plan(exe,'duration-'+platform+'-%02d'%i,blocks,cpu)
                print('duration',i,cpu,flush=True)
            pair.W=False
            summary('duration','wsl');summary('duration','bare')

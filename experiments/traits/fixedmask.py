"""Use invariant masks instead of data comparisons, to challenge the nonempty model."""
from exact import gen
from machine import *
from ref.events import sets
import filter
def revise(src):
    return (src.replace('size_t bytes=(size_t)kib*1024','size_t bytes=(size_t)kib*2048')
      .replace('p+(soft?512:delta);','p+limit+4096;')
      .replace('soft?(size_t)(p+delta):4095;', '(unsigned)delta;')
      .replace('const int soft=!strncmp(name,"pf",2);','')
      .replace('    guard=sum;', '    if(sum!=passes*(n/64)*__builtin_popcount((unsigned)delta))exit(13);\n    guard=sum;'))
def generate(mode):
    z=gen('z',mode)
    r=[]
    for line in z:
        if line.startswith('vpcmpud'):continue
        if line.startswith('vpbroadcastd'):
            r.extend(f'kmovw k{i},r9d' for i in range(1,5))
        else:r.append(line)
    return r
def masks():
    seq=[0,8,4,12,2,10,6,14,1,9,5,13,3,11,7,15]
    for count in range(17):
        for pos in set([(1<<count)-1,(65536-(1<<(16-count)))&65535,sum(1<<i for i in seq[:count])]):
            yield count,pos
def build():
    return kernels('fixedmask',{'fixed'+m:generate(m)for m in 'me'},patch=revise)
def design(i,j,cpu,rng):
    for k,d in masks():yield f'k{k:02}_{d:04x}',256,0,'fixedm',d,'fixede',d,'mask',6
def report(plat):
    r=summary('fixedmask',plat)
    for x in r:
        x.update(k=x['dA'].bit_count(),mask=hex(x['dA']))
        if plat=='wsl':
            x['ldErr']=x['Ald']-17-16*(x['k']>0)
            x['stErr']=x['Ast']-19-(x['k']>0)
    save('result/fixedmask-detail-'+plat+'.csv',r)
    return r
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'fixedmask',design,4)
    if 'build'in sys.argv:build()
    else:report(PLAT)

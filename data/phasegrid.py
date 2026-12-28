"""Hold input, routine, count and CPU constant. Only shift the output by j words."""
import filter, real
from pair import *
def patch(src):
    return (filter.revise(src)
            .replace('p+limit+4096;', 'p+limit+4096+4*(delta>>9);')
            .replace('mask_threshold(delta);','mask_threshold(delta&511);')
            .replace('passes*(n/4)*delta/256','passes*(n/4)*(delta&511)/256'))
def design(i,rep,cpu,rng):
    for k in range(1,17):
        for j in range(16):
            yield f'{k:02}_{j:02}',256,0,'selop',16*k,'selop',16*k+512*j,'mask',24
def build(tool):
    real.build(tool)
    stem='real'+tool
    return compile_('phasegrid'+tool,extra=tuple('bin/'+stem+str(i)+'.o'for i in range(2)),symbols=['orig20','selop'],patch=patch,flags=('-I.',))
def report(tool,plat):
    rows=summary('phasegrid'+tool,plat)
    for r in rows:
        k,j=map(int,r['tag'].split('_'))
        r.update(k=k,offset=j*4,split=sum((j+k*i)%16+k>16 for i in range(16))/16,
                 alignedSplit=sum((k*i)%16+k>16 for i in range(16))/16)
    save('result/grid-'+tool+'-'+plat+'.csv',rows)
    return rows
if __name__=='__main__':
    os.environ['ZEN4_SHAPE']='u'
    for tool in ['gcc','clang']:
        if 'run'in sys.argv:run(build(tool),'phasegrid'+tool,design,4,seed=712890)
        report(tool,PLAT)

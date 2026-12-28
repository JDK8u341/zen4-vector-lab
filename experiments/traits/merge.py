"""Try retaining ignored high lanes to encourage register reuse without inline asm."""
from pair import *
from cppselect import build
def design(i,j,cpu,rng):
    for k,m in [(16,64),(256,64),(4096,64),(65536,64)]:
        for d in [0,1,16,128,240,256]:
            for xy in ['er','zq','rq','rr','mr']:
                if k!=256 and (d!=128 or xy not in ('er','zq','mr')):continue
                if xy in ('rr','mr')and d!=128:continue
                a,b=['cfzd'+v for v in xy]
                yield f'{xy}_{k}_{d:03}',k,0,a,d,b,d,'mask',m if xy!='mr'else max(8,k//1024)
def report(tool,platform):
    return summary('merge'+tool,platform)
if __name__=='__main__':
    os.environ['ZEN4_SHAPE']='r'
    for tool in ['gcc','clang']:
        if 'build' in sys.argv:build(tool,True)
        if 'run'in sys.argv:run(build(tool,True),'merge'+tool,design,5,seed=71762+(tool=='gcc'))
        if 'build'not in sys.argv:report(tool,PLAT)

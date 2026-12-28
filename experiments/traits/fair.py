"""Include fast AVX2 alternatives with and without a strict prefix contract."""
from pair import *
from real import build
def design(shape):
    def cases(i,j,cpu,rng):
        for k in ([16,256,4096,65536]if shape=='r'else [256,4096]):
            levels=[0,1,16,64,128,192,240,256] if k==256 and shape=='r' else [128]
            for d in levels:
                for xy in ['buop','toop','tsop','vlop','soop','avbu','tobu','bubu']:
                    if k==65536 and xy not in ('buop','toop','tsop','vlop'):continue
                    if d!=128 and xy in ('bubu','soop','avbu'):continue
                    if shape=='b' and xy not in ('buop','toop','vlop','tobu'):continue
                    a,b='sel'+xy[:2],'sel'+xy[2:]
                    mib=max(k//1024,24 if xy in ('soop','avbu')else 48)
                    yield f'{xy}_{k}_{d:03}',k,0,a,d,b,d,'mask',mib
    return cases
def report(tool,platform):
    details=[]
    for sh in 'rb':
        for r in summary('fair'+tool+sh,platform):
            a,k,d=r['tag'].split('_')
            r.update(shape=sh,vs=a,rank=int(d),compiler=tool)
            details.append(r)
    save('result/fair'+tool+'-detail-'+platform+'.csv',details)
    return details
if __name__=='__main__':
    for tool in ['gcc','clang']:
        if 'build'in sys.argv:build(tool,fair=True)
        if 'run'in sys.argv:
            exe=build(tool,fair=True)
            for s in 'rb':
                os.environ['ZEN4_SHAPE']=s
                run(exe,'fair'+tool+s,design(s),5,seed=99891+ord(s)*100+(tool=='gcc'))
        if 'build'not in sys.argv:report(tool,PLAT)

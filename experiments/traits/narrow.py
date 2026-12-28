"""XMM reference not used to fit the dispatch/retired-op model."""
from wide import *
def build():
    fs={'nr'+t+'x'+m:gen('x',m,kind=t) for m in 'me' for t in 'bwdq'}
    return kernels('narrow',fs,patch=revise,flags=('-I.',))
def design(i,j,cpu,rng):
    for t in 'bwdq':
        for d in [0,1,16,64,128,240,255]:
            yield f'{t}_xmxe_{d:03}',256,0,'nr'+t+'xm',d,'nr'+t+'xe',d,'micro',4
def report(platform):
    rr=summary('narrow',platform)
    for r in rr:
        t,xy,d=r['tag'].split('_')
        r.update(t=t,vs=xy,rank=int(d))
    save('result/narrow-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'narrow',design,5,seed=471644)
    if 'build'in sys.argv:build()
    else:report(PLAT)

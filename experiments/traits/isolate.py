"""Isolate instructions by differencing retirement events against the same empty loop.
A is a calibration with the timed instructions omitted. Never call A/B a speedup here.
"""
from machine import *
import wide
types={'b':('vpcompressb',1),'w':('vpcompressw',2),'d':('vpcompressd',4),'q':('vpcompressq',8),'s':('vcompressps',4),'l':('vcompresspd',8)}
masks={'e':0,'o':1,'s':0x5555555555555555,'a':-1,'n':-1}
def plan_set():
    for t in types:
        for w in 'xyz':
            for k in masks:yield t,w,k,'m'
            for target in 'rdu':
                for k in 'esa':yield t,w,k,target
def name(t,w,k,g):return f'ix{t}{w}{k}{g}'
def gen(t,w,k,g):
    op,n=types[t];vec=w+'mm'
    if g in 'du':op=op.replace('compress','expand')
    ms=''if k=='n'else '{k1}'
    pre=['xor eax,eax',f'mov r9,{masks[k]}','kmovq k1,r9','vmovdqu64 zmm31,[rcx]']
    sched=[]
    for j in range(8):
        addr=f'[rdx+{64*j}]'
        if g=='m':sched.append(f'{op} {addr}{ms},{vec}31')
        elif g!='x':sched.append(f'{op} {vec}{j+16}{ms}{{z}},'+(addr if g=='d' else vec+'31'))
    return loop(sched,64,pre)
def build():
    fs={name('d','z','a','x'):gen('d','z','a','x')}
    for t,w,k,g in plan_set():fs[name(t,w,k,g)]=gen(t,w,k,g)
    return kernels('isolate',fs)
def design(i,j,cpu,rng):
    for t,w,k,g in plan_set():
        yield t+w+k+g,1024,0,name('d','z','a','x'),4096,name(t,w,k,g),4096,'micro',1
def report():
    rr=summary('isolate')
    out=[]
    for x in rr:
        t,w,k,g=x['tag']
        n={'x':16,'y':32,'z':64}[w]//types[t][1]
        r=dict(tag=x['tag'],t=t,w=w,k=k,g=g,n=n,cycles=x['Bcyc']/8,reps=x['n'])
        for m in ['ops','ld','st','ins']:
            r[m]=(x['B'+m]-x['A'+m])/8
        if g=='m':
            e=int(k!='e')
            for f,pred in dict(ops=28+4*n+(3*n+4)*e,ld=n+e*n,st=n+3+e).items():
                r[f+'Pred']=pred;r[f+'Err']=r[f]-pred
        out.append(r)
    save('result/isolated.csv',out)
    return out
if __name__=='__main__':
    if 'run'in sys.argv:
        if W:raise RuntimeError('WSL/Linux PMU required')
        run(build(),'isolate',design,4,seed=992010)
    if 'build'in sys.argv:build()
    else:report()

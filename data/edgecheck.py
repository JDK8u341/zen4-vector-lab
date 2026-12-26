"""Bounded crossovers. Ask whether the +512 B variant gains vs its neighbors
or instead rescues a slowdown already visible in the independent-base version.
Use explicit edges instead of dividing between-session medians.
"""
import sys,os,subprocess as sp
from pathlib import Path
from tabulate import read,write,groups,median
from matched import samples,blocks
def contrasts():
    for label,k in [('left',511),('center',512),('right',576)]:
        yield label,'orig20',k,'orig21',k
    for a in [0,1]:
        code='orig2'+str(a)
        yield 'into'+str(a),code,511,code,512
        yield 'out'+str(a),code,512,code,576
    yield 'recovery','orig20',511,'orig21',512
    yield 'base','plain',511,'plain',512
    yield 'noprobe','vector',511,'vector',512
    yield 'compare','vector',512,'orig21',512
    yield 'repeat','orig20',512,'orig20',512
def windows():
    import native
    from align import get,paired
    exe=Path('edge-phase.exe').resolve()
    sp.run(['gcc','-std=gnu11','-O3','-mtune=generic','-Wall','-Wextra','phase.c','loops.S','-o',str(exe)],check=True)
    import extra
    def selected(t,add):
        for name,a,d,b,e in contrasts():add(name,a,b,d,e,ms=161)
    extra.extra_native=selected
    for j,c in enumerate([4,10,2,8,14,6,0,12,8,4,10,14,6,2,12,0]):
        native.run('native','edge','trace',c,j,str(exe))
    p=get('native')
    write('native/plateaux.csv',p);write('native/pairs.csv',paired(p))
def guest():
    import plan
    def g(test):
        for name,a,d,b,e in contrasts():yield name,4096,a,d,b,e,'trace',96
    plan.cases=g
    sp.run(['gcc','-std=gnu11','-O3','-mtune=generic','-Wall','-Wextra','measure.c','loops.S','-o','edge-measure'],check=True)
    plan.collect('self','edge',[4,8,0,2,10,6],24,binary='edge-measure')
    write('self/edge-blocks.csv',blocks(list(samples('self','edge'))))
def report():
    from evidence import nat,pick,values,Q,M,W
    r=[]
    for src,v in [('uProf',nat('edge')),('WSL',pick('edge'))]:
        for (tag,),z in sorted(groups(v,'tag').items()):
            w=dict(src=src,tag=tag,n=len(z),wins=W(z),q25=Q(z,'rate',.25),q75=Q(z,'rate',.75))
            for k in ['rate','speed','Acyc','Bcyc','AallL2','BallL2','Al2burstL3','Bl2burstL3']:w[k]=M(z,k)
            if src=='uProf':w['passed']=sum(x['ok']for x in z)
            print(src,tag,len(z),w['wins'],*(round(w[k],3)for k in ['rate','speed','AallL2','BallL2']))
            r.append(w)
    write('results/edge.csv',r)
if __name__=='__main__':
    if 'run'in sys.argv:(windows if os.name=='nt'else guest)()
    if 'summary'in sys.argv:report()

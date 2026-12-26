"""Separate native replication after the first 8 padz2hL4 blocks disagreed with WSL.
Keep every initial block; compare its two neighbors and two other controls.
"""
from pathlib import Path
import sys,random,statistics as st
from tabulate import groups,read,write,median
def schedule(test,cpu,rep):
    todo=[('orig2',8),('padz1h',5),('padz2h',3),('padz2h',4),('padz2h',5),('padz2a',8)]
    idx=list(range(len(todo)));random.Random(991111+rep).shuffle(idx)
    for i in idx:
        nm,L=todo[i]
        for j in range(4):
            bit=int(j in (1,2))^((i+rep)%2)
            yield f'{nm}L{L}:{rep}:{j}:{bit} 4096 {(rep*23+1)%64} {nm}{bit} {L*64} 189'
def run():
    from spacing import build
    import native
    from align import get,paired
    exe=build()
    native.schedule=schedule
    for j,cpu in enumerate([2,4,8,6,12,14,10,0,4,2,6,8,14,12,0,10]):
        native.run('native','padrepeat','trace',cpu,j,str(exe))
    z=get('native')
    write('native/plateaux.csv',z)
    write('native/pairs.csv',paired(z))
def report():
    from evidence import nat,M,Q,W
    out=[]
    for (tag,),v in sorted(groups(nat('padrepeat'),'tag').items()):
        for good in (0,1):
            z=[r for r in v if not good or r['ok']]
            if not z:continue
            row=dict(tag=tag,strict=good,n=len(z),rate=M(z),speed=M(z,'speed'),q25=Q(z,'rate',.25),q75=Q(z,'rate',.75),wins=W(z))
            row.update({k:M(z,k)for k in ['AallL2','BallL2','Al2burstL3','Bl2burstL3']})
            out.append(row)
            print(tag,good,len(z),W(z),*[round(row[k],3)for k in ['rate','speed','AallL2','BallL2']])
    write('results/padrepeat.csv',out)
if __name__=='__main__':
    if 'run'in sys.argv:run()
    if 'summary'in sys.argv:report()

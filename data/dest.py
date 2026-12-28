"""Throughput with invariant inputs and 1 vs 8 rotating vector destinations.
The only explicit data sources in the timed loop are registers 30 and 31.
"""
from machine import *
ops={**{'c'+k:'vpcompress'+k+' D,S' for k in 'bwdq'},
     **{'e'+k:'vpexpand'+k+' D,S'for k in 'bwdq'},
     'add':'vpaddd D,S,T','shuf':'vpshufb D,S,T','perm':'vpermb D,S,T','pop':'vpopcntd D,S','mul':'vpmulld D,S,T','shld':'vpshldd D,S,T,5'}
def name(op,w,m,c):return f'dst_{op}_{w}_{m}_{c}'
def gen(op,w,m,c):
    mask={'a':-1,'e':0,'f':-1}.get(m,0x5555555555555555)
    text=ops[op]; width=w+'mm'
    prep=['xor eax,eax',f'mov r9,{mask}','kmovq k1,r9','vmovdqu32 zmm30,[rcx]','vmovdqu32 zmm31,[rcx+64]']
    prep += [f'vmovdqa32 zmm{j},zmm30' for j in range(16,24)]
    mm='' if m=='n'else '{k1}'+('' if m in 'mf'else '{z}')
    ins=[]
    for j in range(16):
        r=width+str(16+j%c)
        ins.append(text.replace('D',r+mm).replace('S',width+'31').replace('T',width+'30'))
    return loop(ins,64,prep,('vmovq rax,xmm16','vzeroupper','ret'))
def cases():
    for w in 'xyz':
        for op in ops:
            for m in ('zneamf' if op in ('cd','ed','cb','eb','add')else 'znm'):
                for c in ((1,2,4) if op in ('cd','ed','cb','eb')and m in 'znm'else (1,)):yield op,w,m,c
def build():
    fs={name(o,w,m,t):gen(o,w,m,t) for o,w,m,c in cases()for t in (c,8)}
    return kernels('dest',fs)
def design(i,j,cpu,rng):
    for o,w,m,c in cases():
        if W and (c>1 or w=='x'):continue
        yield f'{o}_{w}_{m}_{c}',2048,0,name(o,w,m,c),0,name(o,w,m,8),0,'check',4
def report(plat):
    v=summary('dest',plat)
    for r in v:
        o,w,m,c=r['tag'].split('_');r.update(op=o,w=w,m=m,c=int(c))
        if plat=='wsl':
            for s in 'AB':r[s+'perOp']=r[s+'cyc']/16
    save('result/dest-detail-'+plat+'.csv',v)
    return v
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'dest',design,4,seed=78333)
    if 'build'in sys.argv:build()
    else:report(PLAT)

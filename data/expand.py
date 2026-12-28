"""Reverse operation: merge a dense stream into selected lanes with zeros elsewhere."""
from wide import *
def patch(src):
    return (revise(src)
        .replace('size_t bytes=(size_t)kib*5120','size_t bytes=(size_t)kib*6144')
        .replace('base+4*limit+4096;', 'base+5*limit+8192;'))
def generate(w,t,mode):
    bits={'b':8,'w':16,'d':32,'q':64}[t]
    step=32 if w=='y'else 64
    lanes=step*8//bits
    vr=w+'mm'
    ks='q'if lanes==64 else 'd' if lanes==32 else 'w'
    src='r11'if lanes==64 else 'r11d'
    tmp='r9'if lanes==64 else 'r9d'
    prep=['xor eax,eax','lea r10,[rdx-4096]','sub r10,r8','vmovq xmm5,r10','vpbroadcastq zmm31,r9']
    ops=[]
    for j in range(4):
        ops+=[f'vmovdqu{bits} {vr}{j},[rcx+rax+{step*j}]',f'vpcmpu{t} k{j+1},{vr}{j},{vr}31,1']
    for j in range(4):
        ops += [f'kmov{ks} {src},k{j+1}']
        if mode=='m':ops += [f'vpexpand{t} {vr}4{{k{j+1}}}{{z}},[r10]']
        else:
            if mode=='e':ops+=[f'pext {tmp},{src},{src}',f'kmov{ks} k5,{tmp}']
            ops+=[f'vmovdqu{bits} {vr}16'+('{k5}{z}'if mode=='e'else '')+',[r10]',f'vpexpand{t} {vr}4{{k{j+1}}}{{z}},{vr}16']
        ops+=[f'popcnt {src},{src}',f'lea r10,[r10+r11*{bits//8}]',f'vmovdqu{bits} [rdx+rax+{step*j}],{vr}4']
    return loop(ops,step*4,prep,('vmovq r9,xmm5','sub r10,r9','mov rax,r10','shr rax,'+str({8:0,16:1,32:2,64:3}[bits]),'vzeroupper','ret'))
def build():
    fs={'ep'+t+w+m:generate(w,t,m)for w in 'yz'for m in 'meo'for t in 'bwdq'}
    return kernels('expand',fs,patch=patch,flags=('-I.',))
def design(i,j,cpu,rng):
    for t in 'bwdq':
        for d in [0,1,16,64,128,240,255]:
            for xy in ['zmze','zezo','zeye','ymye']:
                if d not in (16,128) and xy not in ['zmze','ymye']:continue
                if W and(d not in (0,16,128,255)or xy not in ['zmze','ymye','zezo']):continue
                yield f'{t}_{xy}_{d:03}',256,0,'ep'+t+xy[:2],d,'ep'+t+xy[2:],d,'micro',4
def report(platform):
    rr=summary('expand',platform)
    for r in rr:
        t,xy,d=r['tag'].split('_')
        r.update(t=t,vs=xy,rank=int(d))
    save('result/expand-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'expand',design,4,seed=45777)
    if 'build'in sys.argv:build()
    else:report(PLAT)

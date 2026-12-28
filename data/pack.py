"""Pack four columns of 6-bit features into 32-bit fields at runtime offsets.
Data layout is identical for YMM, ZMM and scalar: tiles of [4][16] uint32_t.
"""
from machine import *
def revise(src):
    return (src.replace('size_t bytes=(size_t)kib*1024','size_t bytes=(size_t)kib*2048')
        .replace('p+(soft?512:delta);','p+limit+delta;').replace('p+(soft?512:d);','p+limit+d;')
        .replace('soft?(size_t)(p+delta):4095;', 'soft?(size_t)(p+delta):0x130d0701u;')
        .replace('soft?(size_t)(p+d):4095;', 'soft?(size_t)(p+d):0x130d0701u;'))
def fname(w,f,v,u,s):return f'pk{w}{f}{v}{u}{s}'
def gen(w,f,v,u,s):
    width=32 if w=='y' else 64
    reg=lambda j:w+'mm'+str(j)
    prep=['xor eax,eax']
    for i in range(4):
        if v=='i':break
        prep+=['movzx r10d,r9b',('vmovd xmm' if v=='r'else 'vpbroadcastd '+w+'mm')+f'{28+i},r10d']
        if i!=3:prep+=['shr r9d,8']
    # u chunks of width output. With u<=4 only volatile regs are used.
    rr=list(range(16,28))+list(range(4))
    ins=[];todos=[]
    for b in range(u):
        off=width*b
        dst=[reg(r) for r in rr[4*b:4*b+4]]
        loads=[];shifts=[]
        for j in range(4):
            loc=(off//64)*256+off%64+64*j
            addr='[rcx+rax+'+str(loc)+']'
            r=dst[j]
            loads.append(('vpopcntd '+r+','+addr)if f=='p' else ('vpsrld '+r+','+addr+',26'))
            if v=='r':shifts.append('vpslld '+r+','+r+',xmm'+str(28+j))
            if v=='v':shifts.append('vpsllvd '+r+','+r+','+reg(28+j))
            if v=='i':shifts.append('vpslld '+r+','+r+','+str(1+6*j))
        ends=[f'vpternlogd {dst[0]},{dst[1]},{dst[2]},0xfe',f'vpord {dst[0]},{dst[0]},{dst[3]}',f'vmovdqu32 [rdx+{off}],{dst[0]}']
        if s=='a':ins+=loads+shifts+ends
        if s=='b':ins+=[e for p in zip(loads,shifts)for e in p]+ends
        if s=='c':todos.append((loads,shifts,ends))
    if s=='c':ins=[q for phase in zip(*todos)for commands in phase for q in commands]
    prep+=['.p2align 6','@loop:']
    step=width*u
    assert step%64==0
    return prep+ins+[f'add rax,{step*4}',f'add rdx,{step}','cmp rax,r8','jb @loop','mov rax,[rdx-8]','vzeroupper','ret']
def cases():
    for w in 'yz':
        for f in 'pt':
            for u in ([2,4] if w=='y'else [1,2,4]):
                for s in ('ab'if u==1 else 'abc'):
                    yield w,f,u,s
def build():
    fs={fname(w,f,v,u,s):gen(w,f,v,u,s)for w,f,u,s in cases()for v in 'rvi'}
    return kernels('pack',fs,patch=revise)
def perline(fn,kib):
    w,f,v,u,s=fn[2:];u=int(u)
    step=u*(32 if w=='y'else 64)
    return (11*u+4)*16/step+ (16+(11 if v!='i'else 0))/(16*kib)
def design(i,rep,cpu,rng):
    for w,f,u,s in cases():
        for k,mib in [(12,48),(256,48),(4096,48),(65536,64)]:
            if k>12 and (s!='a' or u!= (4 if w=='y' else 2)):continue
            at=((i*29+rep*7)%64)*64
            gap=64*(1+(rep*11+i*17)%61)
            for x,y in ['rv','ri','vi']:
                a,b=(fname(w,f,v,u,s) for v in (x,y))
                yield f'{w}{f}{u}{s}_{x}{y}_{k}',k,at,a,gap,b,gap,'check',mib
def report(platform):
    rr=summary('pack',platform)
    for r in rr:
        w,f,v,u,s=r['A'][2:]
        r.update(w=w,f=f,u=int(u),s=s,vs=v+r['B'][4])
        if platform=='wsl':
            for a in 'AB':r[a+'err']=r[a+'ins']/perline(r[a],r['kib'])-1
    save('result/pack-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'build'in sys.argv:build()
    if 'run'in sys.argv:run(build(),'pack',design,8)
    if 'build'not in sys.argv:report(PLAT)

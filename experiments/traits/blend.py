"""Mix two independent sets of operations, keeping all data in registers.

A = X(10 chains) twice per trip, then Y(another 10 chains) twice per trip.
B = alternate X,Y in both loops. Mathematically identical per-register order.
Win64 ABI volatile SIMD registers only. All measured ops EVEX on both widths.
"""
from machine import *
from itertools import combinations_with_replacement
ops={
 'add':'vpaddq R,R,S', 'mul':'vpmulld R,R,S', 'mad':'vpmaddubsw R,R,S',
 'dot':'vpdpbusd R,S,T', 'sad':'vpsadbw R,R,S','max':'vpmaxub R,R,S',
 'xor':'vpxord R,R,S','tern':'vpternlogd R,S,T,0x96',
 'pop':'vpopcntb R,R','popq':'vpopcntq R,R','clz':'vplzcntd R,R',
 'shuf':'vpshufb R,R,S','perm':'vpermb R,R,S','lane':'vshufi32x4 R,R,S,0x1',
 'sll':'vpsllvd R,R,S','rot':'vprold R,R,13',
 'fma':'vfmadd231ps R,S,T','fadd':'vaddps R,R,S',
}
# Zero-indexed ABI bank. To force EVEX even for source-free YMM unary instructions
# use 16-29 first; R=0..5 unary ops below explicitly use {evex}.
regs=[*range(16,30),*range(6)]
def op(name,w,r):
    return '{evex} '+ops[name].replace('R',w+'mm'+str(r)).replace('S',w+'mm30').replace('T',w+'mm31')
def mname(x,y,w,b):
    return f'rg_{w}_{x}_{y}_{b}'
def body(x,y,w,b,c=10):
    ini=['mov eax,0x3f800000','vpbroadcastd zmm30,eax','mov eax,0x3f000000','vpbroadcastd zmm31,eax']
    ini+=[f'vmovdqa32 zmm{r},zmm31' for r in regs[:2*c]]
    ini+=['xor eax,eax','mov r10,r8','shr r10,1']
    xrun=[op(x,w,r)for r in regs[:c]]
    yrun=[op(y,w,r)for r in regs[c:c*2]]
    xx=xrun*2; yy=yrun*2
    xy=[v for ab in zip(xrun,yrun)for v in ab]
    schedules={'seq':[xx,yy],'mix':[xy,xy],'blk':[xrun+yrun,xrun+yrun],'rev':[yy,xx],'rmi':[xy[::-1],xy[::-1]]}
    for i,(ins,bound)in enumerate(zip(schedules[b],['r10','r8'])):
        ini+=['.p2align 6',f'@loop_{i}:',*ins,'add rax,64',f'cmp rax,{bound}',f'jb @loop_{i}']
    # Return XOR reduction (outside hot loop). For an audit invocation only,
    # the fourth argument is a 1280-byte output rather than the value 4095.
    ini+=['cmp r9,4095','je @loop_exit']
    ini+=[f'vmovdqu64 [r9+{j*64}],zmm{r}' for j,r in enumerate(regs[:2*c])]
    ini+=['@loop_exit:']
    ini+=[f'vpxorq zmm16,zmm16,zmm{r}'for r in regs[1:2*c]]
    return ini+['vmovq rax,xmm16','vzeroupper','ret']
def pairs():
    for w in 'yz':
        for x,y in combinations_with_replacement(ops,2):yield x,y,w
def design(i,j,cpu,rng):
    for x,y,w in pairs():
        yield f'{w}_{x}_{y}',4096,0,mname(x,y,w,'seq'),0,mname(x,y,w,'mix'),0,'check',16
def build():
    functions={mname(x,y,w,b):body(x,y,w,b)for x,y,w in pairs()for b in ['seq','mix']}
    return kernels('blend',functions)
def report(platform='wsl'):
    rr=summary('blend',platform)
    for r in rr:
        w,x,y=r['tag'].split('_')
        r.update(w=w,x=x,y=y)
        if platform=='wsl':
            for k in 'AB':
                r[k+'CPIv']=r[k+'cyc']/20
                r[k+'Bpc']=20*(32 if w=='y'else 64)/r[k+'cyc']
    save('result/blend-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'build'in sys.argv: build()
    if 'run'in sys.argv: run(build(),'blend',design,5)
    if 'build'not in sys.argv:report(PLAT)

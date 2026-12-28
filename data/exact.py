"""Memory COMPRESS vs register COMPRESS with exact masked store."""
from filter import *
def gen(w,method,unroll=4,kind='d'):
    # Input packed unsigned words, bytes or qwords. k-register width selected per ISA.
    assert kind in 'bwdq' and method in ['m','e','z','o','k','t']
    bits={'b':8,'w':16,'d':32,'q':64}[kind]
    step={'x':16,'y':32,'z':64}[w]
    lanes=step*8//bits
    vr=w+'mm'
    ks='q'if lanes==64 else 'd' if lanes==32 else 'w'
    src='r11'if lanes==64 else 'r11d'
    tmp='r10'if lanes==64 else 'r10d'
    ones='r9'if lanes==64 else 'r9d'
    assert 1<=unroll<=4
    pre=['xor eax,eax','vmovq xmm5,rdx']
    if lanes==64:pre+=['vpbroadcastq zmm31,r9']
    else:pre+=['vpbroadcastd zmm31,r9d']
    if method=='z':pre+=['mov '+ones+',-1']
    ops=[]
    for j in range(unroll):
        ops+=[f'vmovdqu{bits} {vr}{j},[rcx+rax+{j*step}]',f'vpcmpu{kind} k{j+1},{vr}{j},{vr}31,1']
    for j in range(unroll):
        h=f'k{j+1}';m='{'+h+'}'
        ops+=[f'kmov{ks} {src},{h}']
        if method=='m':
            ops += [f'vpcompress{kind} [rdx]{m},{vr}{j}',f'popcnt {src},{src}']
        else:
            ops += [f'vpcompress{kind} {vr}4{m}{{z}},{vr}{j}']
            if method in 'et':ops+=[f'pext {tmp},{src},{src}']
            ops += [f'popcnt {src},{src}']
            if method=='z':ops+=[f'bzhi {tmp},{ones},{src}']
            if method=='k':
                # VPCOMPRESS the input's 0/1? Construct a count mask from a runtime scalar.
                # Compare i < count for each lane, independently of the input values.
                assert kind=='d'
                ops += [f'vpbroadcastd {vr}16,r11d',f'vpcmpud k5,{vr}17,{vr}16,1']
            if method in 'ezt':ops += [f'kmov{ks} k5,{tmp}']
            if method=='t':ops+=[f'test {src},{src}',f'jz @loop_{j}']
            ops += [f'vmovdqu{bits} [rdx]'+(''if method=='o'else '{k5}')+f',{vr}4']
        ops += [f'lea rdx,[rdx+r11*{bits//8}]']
        if method=='t':ops+=[f'@loop_{j}:']
    if method=='k':pre+=['vmovdqu32 zmm17,[rip+@loop_indices]','jmp @loop','.p2align 6','@loop_indices:', '.long '+','.join(str(i)for i in range(16))]
    return loop(ops,step*unroll,pre,('vmovq r10,xmm5','sub rdx,r10','mov rax,rdx','shr rax,'+str({8:0,16:1,32:2,64:3}[bits]),'vzeroupper','ret'))
def build():
    fs={'exd'+w+m:gen(w,m) for w in 'yz'for m in 'mezokt'}
    return kernels('exact',fs,patch=revise,flags=('-I.',))
def design(i,j,cpu,rng):
    for k,mb in [(16,8),(256,8),(4096,8),(65536,64)]:
        for d in (0,1,4,16,64,128,192,240,255,256):
            for xy in ['zmze','zezz','zezo','zezk','zezt','zeye','ymye']:
                if k!=256 and (d not in (0,16,128,256)or xy not in ['zmze','zezo','zeye']):continue
                if k==65536 and (d not in (16,128) or xy not in ['zmze','zezo']):continue
                if W and (xy not in ['zmze','zezz','zezo','zeye']or d not in (0,16,128,256)):continue
                yield f'{xy}_{k}_{d:03}',k,0,'exd'+xy[:2],d,'exd'+xy[2:],d,'mask',mb
def report(platform):
    rows=summary('exact',platform)
    for r in rows:
        xy,k,d=r['tag'].split('_');r.update(vs=xy,rank=int(d))
    save('result/exact-detail-'+platform+'.csv',rows)
    return rows
if __name__=='__main__':
    if 'run'in sys.argv:
        os.environ['ZEN4_SHAPE']='r'
        run(build(),'exact',design,4 if W else 5,seed=73201)
    if 'build'in sys.argv:build()
    else:report(PLAT)

"""Read-only equal-size rows, with a controlled gap between rows.
The benchmark allocates BASE + n bytes. The input spans n+(s-1)*padding
bytes, strictly within BASE. All lines are aligned and exactly one visit
per useful line is executed. These kernels are specific to this plan.
"""
from plans import put,BASE,K,M
import generate as g
rows=[]
for n in [4*M,64*M]:
    for s in (8,16):
        names=[]
        for pad in ([0,64,4096] if s==8 else [0,64,512,2048,4096,4160]):
            row=n//s
            stride=row+pad
            step=1024//s
            offsets=[(j%s)*stride+(j//s)*64 for j in range(16)]
            assert (s-1)*stride+row<=BASE
            assert row%step==0 and stride%64==0 and max(offsets)+row-step+64<=BASE
            assert all([sorted(off-sid*stride for off in offsets if off//stride==sid)==list(range(0,step,64)) for sid in range(s)])
            for width in ('y','z'):
                name=f'pad_{n//M}_{s}_{pad}_{width}'
                names.append(name)
                g.registry.append((name,'read'))
                body=['.p2align 6','.globl '+name,name+':',f'    cmp r8,{n}',
                    '    jne '+width+'_read','    sub rcx,65536','    xor r10d,r10d',
                    '.L'+name+'_pass:','    xor eax,eax','    .p2align 6','.L'+name+'_loop:']
                for off in offsets:
                    for j in range(2 if width=='y' else 1):
                        body.append('    '+g.read(width,j,65536+off+j*32))
                body+=['    add rax,'+str(step),'    cmp rax,'+str(row),
                    '    jne .L'+name+'_loop','    dec r9','    jne .L'+name+'_pass','    vzeroupper','    ret','']
                g.asm.extend(body)
        rows.append((f'rows{s}',n,0,BASE,max(8*M,n),names))
put('padding',rows)
g.save()

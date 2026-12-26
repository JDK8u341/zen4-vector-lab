"""Matched order-only tests on disjoint read-only input. All counted loads are real assembly.
Every variant covers 16 whole lines per iteration with a disp32 address field.
The inner branch count and line count stay identical for all 8 orders.
"""
import generate as g
from plans import put,BASE,K,M
import random
shuffled=list(range(16))
random.Random(874523).shuffle(shuffled)
orders={'forward':(1,list(range(16))),
        'back16':(1,list(range(15,-1,-1))),
        'shuffle16':(1,shuffled),
        'evenodd':(1,list(range(0,16,2))+list(range(1,16,2)))}
for s in [2,4,8,16]:orders[f'stream{s}']=(s,list(range(16)))
rows=[]
for n in [4*M,64*M]:
    for code,(s,perm) in orders.items():
        assert sorted(perm)==list(range(16))
        # In each pass the sixteen addresses walk s equal contiguous subranges,
        # cycling across the subranges on every next line. Within one subrange,
        # each inner-loop step advances 16/s lines.
        advance=1024//s
        offsets=[(j%s)*(n//s)+(j//s)*64 for j in perm]
        # Exhaustive coverage proof for every timed size/order, no assumptions
        # about the operating system or memory placement.
        hits=bytearray(n//64)
        for off in offsets:
            assert off%64==0
            for pos in range(off,off+n//s,advance):
                assert hits[pos//64]==0
                hits[pos//64]=1
        assert all(hits)
        names=[]
        for kind in ['y','z','byte','hot','dup']:
            name=f'walk_{n//M}_{code}_{kind}'
            names.append(name)
            g.registry.append((name,'read'))
            body=['.p2align 6','.globl '+name,name+':',f'    cmp r8,{n}',
                  '    jne '+('y_read' if kind=='y' else 'z_read'),
                  '    sub rcx,65536','    xor r10d,r10d',
                  '.L'+name+'_pass:','    xor eax,eax','    .p2align 6','.L'+name+'_loop:']
            for off in offsets:
                disp=65536+off
                line=g.L(disp)
                # Source base adjusted once so all accesses use disp32 in every order.
                if kind=='byte':body.append('    movzx r11d,BYTE PTR '+line)
                if kind=='hot':body.append('    movzx r11d,BYTE PTR [rcx+r10+65536]')
                if kind=='dup':body.append('    '+g.read('z',1,disp))
                if kind=='y':
                    body.extend('    '+g.read('y',j,disp+j*32) for j in [0,1])
                else:body.append('    '+g.read('z',0,disp))
            body+=['    add rax,'+str(advance),'    cmp rax,'+str(n//s),
                   '    jne .L'+name+'_loop','    dec r9','    jne .L'+name+'_pass','    vzeroupper','    ret','']
            g.asm.extend(body)
        rows.append((code,n,0,BASE,max(n,16*M),names))
put('walk',rows)
g.save()
print('16-line permutation',shuffled)

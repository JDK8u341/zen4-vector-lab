"""Emit deterministic Windows x64 GNU assembly for the Ryzen vector experiments.
Only volatile registers are used. No calls or stack changes in the kernels."""
from pathlib import Path
import sys

asm=['.intel_syntax noprefix','.text']
registry=[]
def emit(name, body, size=256, reverse=False, result='copy', setup=None, finish=None, preloop=None, postloop=None):
    assert name not in {item[0] for item in registry}
    assert size>0 and 1024%size==0
    registry.append((name,result))
    outer='.L'+name+'_pass'
    loop='.L'+name+'_loop'
    asm.extend(['.p2align 6','.globl '+name,name+':'])
    asm.extend('    '+line for line in (setup or []))
    asm.append(outer+':')
    asm.extend('    '+line for line in (preloop or []))
    asm.append('    mov rax, r8' if reverse else '    xor eax, eax')
    asm.extend(['    .p2align 6',loop+':'])
    if reverse: asm.append('    sub rax, '+str(size))
    asm.extend('    '+line for line in body)
    if not reverse: asm.extend(['    add rax, '+str(size),'    cmp rax, r8'])
    else: asm.append('    test rax, rax')
    asm.append('    jne '+loop)
    asm.extend('    '+line for line in (postloop or []))
    asm.extend(['    dec r9','    jne '+outer])
    asm.extend('    '+line for line in (finish or []))
    asm.extend(['    vzeroupper','    ret',''])

def L(i): return f'[rcx+rax+{i}]'
def S(i): return f'[rdx+rax+{i}]'
def vm(w,r,addr,store=False,op=None):
    if op is None: op='vmovdqa64' if w=='z' or r>=16 else 'vmovdqa'
    reg=w+'mm'+str(r)
    return f'{op} {addr}, {reg}' if store else f'{op} {reg}, {addr}'
def read(w,r,i,op=None): return vm(w,r,L(i),False,op)
def write(w,r,i,op=None): return vm(w,r,S(i),True,op)
def pop(w,r,i): return f'vpopcntb {w}mm{r}, {L(i)}'
broadcast=['mov r10d, 0x5a5a5a5a','vpbroadcastd zmm5, r10d']
def seq(w,algo='copy',vex=True,rev=False,width=256,storeop=None,loadop=None):
    lines=[]
    step={'z':64,'y':32,'x':16}[w]
    r=0 if vex else 16
    indexes=list(range(0,width,step))
    if rev:indexes.reverse()
    for i in indexes:
        if algo=='pop': lines.append(pop(w,r,i))
        else: lines.append(read(w,r,i,loadop))
        if algo=='regpop': lines.append(f'vpopcntb {w}mm{r}, {w}mm{r}')
        if algo!='read':lines.append(write(w,5 if algo=='constant' else r,i,storeop))
    return lines
for w in 'yz':
    emit(w+'_copy',seq(w))
    emit(w+'_copy_rev',seq(w,rev=True),reverse=True)
    emit(w+'_pop',seq(w,'pop'),result='pop')
    emit(w+'_regpop',seq(w,'regpop'),result='pop')
    emit(w+'_const',seq(w,'constant'),result='constant',setup=broadcast)
    emit(w+'_read',seq(w,'read'),result='read')
    emit(w+'_fill',[write(w,5,i) for i in range(0,256,32 if w=='y' else 64)],result='constant',setup=broadcast)
emit('y_evex',seq('y',vex=False))
emit('z_evex16',seq('z',vex=False))
emit('z_unaligned_op',seq('z',storeop='vmovdqu64',loadop='vmovdqu64'))
# Same bytes, independently choose a single 512-bit access or two 256-bit
# accesses per line. Split and combine variants include an extract or insert.
for src in 'yz':
    for dst in 'yz':
        for algo in ['copy','constant','pop']:
            lines=[]
            for i in range(0,256,64):
                if src=='z':
                    lines.append(pop('z',0,i) if algo=='pop' else read('z',0,i))
                else:
                    for j in [0,1]:
                        lines.append(pop('y',j,i+32*j) if algo=='pop' else read('y',j,i+32*j))
                if algo!='constant' and src!=dst:
                    if dst=='z':lines.append('vinserti64x4 zmm0, zmm0, ymm1, 1')
                    else:lines.append('vextracti64x4 ymm1, zmm0, 1')
                if dst=='z':lines.append(write('z',5 if algo=='constant' else 0,i))
                else:
                    for j in [0,1]:lines.append(write('y',5 if algo=='constant' else j,i+32*j))
            emit(src+dst+'_'+algo,lines,result=algo,setup=broadcast if algo=='constant' else None)
# Alternative data movement for the mixed-width kernels.
for variant in ['split_mem','split_high_first','join_mem','two_high_first','split_pop']:
    lines=[]
    for i in range(0,256,64):
        if variant=='join_mem':
            lines += [read('y',0,i),f'vinserti64x4 zmm0, zmm0, YMMWORD PTR {L(i+32)}, 1',write('z',0,i)]
        elif variant=='two_high_first':
            lines += [read('y',0,i),read('y',1,i+32),write('y',1,i+32),write('y',0,i)]
        else:
            lines += [pop('z',0,i) if variant=='split_pop' else read('z',0,i)]
            stores=[write('y',0,i),f'vextracti64x4 YMMWORD PTR {S(i+32)}, zmm0, 1']
            lines += stores if variant!='split_high_first' else stores[::-1]
    emit(variant,lines,result='pop' if variant=='split_pop' else 'copy')


# Matched-distance experiment. All versions do 16 lines per inner iteration.
# Preload K lines, alternating store j and load j+K, no overread.
def ring(k,algo='copy'):
    assert k in [1,2,4,8,16]
    name='ahead'+str(k)+'_'+algo
    label='.L'+name
    def loadat(j):return pop('z',16+j%k,64*j) if algo=='pop' else read('z',16+j%k,64*j)
    def storeat(j):return write('z',5 if algo=='constant' else 16+j%k,64*j)
    registry.append((name,algo))
    asm.extend(['.p2align 6','.globl '+name,name+':'])
    if algo=='constant':asm.extend('    '+s for s in broadcast)
    asm.extend(['    lea r10, [r8-1024]',label+'_pass:','    xor eax,eax'])
    for j in range(k):asm.append('    '+loadat(j))
    asm.extend(['    test r10,r10','    je '+label+'_tail','    .p2align 6',label+'_loop:'])
    for j in range(16):
        asm.extend(['    '+storeat(j),'    '+loadat(j+k)])
    asm.extend(['    add rax,1024','    cmp rax,r10','    jne '+label+'_loop',label+'_tail:'])
    for j in range(16):
        asm.append('    '+storeat(j))
        if j+k<16:asm.append('    '+loadat(j+k))
    asm.extend(['    dec r9','    jne '+label+'_pass','    vzeroupper','    ret',''])
for k in [1,2,4,8,16]:
    for algo in ('copy','constant','pop'):ring(k,algo)
# More conventional group K loads / K stores. Same data, different schedule.
for k in [2,4,8,16]:
    for algo in ('copy','pop'):
        lines=[]
        for i in range(k):
            lines.append(read('z',16+i,64*i) if algo=='copy' else pop('z',16+i,64*i))
        for i in range(k):lines.append(write('z',16+i,64*i))
        emit('batch'+str(k)+'_'+algo,lines,size=k*64,result=algo)


# New predictions use odd K values and a separate, fully unrolled 2 KiB loop.
# The normal runner only calls this family for exactly 2048 bytes.
def fixed(k,algo,reverse):
    name=('down' if reverse else 'up')+str(k)+'_'+algo
    registry.append((name,algo))
    fallback={'pop':'z_pop','copy':'z_copy','constant':'z_const'}[algo]
    asm.extend(['.p2align 6','.globl '+name,name+':','    cmp r8,2048','    jne '+fallback])
    if algo=='constant':asm.extend('    '+s for s in broadcast)
    def pos(j):return 64*(31-j if reverse else j)
    def rdline(j):return pop('z',16+j%k,pos(j)) if algo=='pop' else read('z',16+j%k,pos(j))
    def wrline(j):return write('z',5 if algo=='constant' else 16+j%k,pos(j))
    asm.extend(['    xor eax,eax','    .p2align 6','.L'+name+':'])
    for j in range(k):asm.append('    '+rdline(j))
    for j in range(32):
        asm.append('    '+wrline(j))
        if j+k<32:asm.append('    '+rdline(j+k))
    asm.extend(['    dec r9','    jne .L'+name,'    vzeroupper','    ret',''])
for k in [3,5,7,9,11,13,15]:
    for algo in ['copy','pop','constant']:
        for rev in [False,True]:fixed(k,algo,rev)


# No address progression. We execute one logical line per inner iteration.
# Partial writes are intentional probes. The instruction addresses are constant.
regset=['mov r10, 0x5a5a5a5a5a5a5a5a','vpbroadcastd zmm5,r10d']
def tiny(name,loads,stores,operation='line0x64',setup=None,repeat=1):
    name='tiny_'+name
    registry.append((name,operation))
    asm.extend(['.p2align 6','.globl '+name,name+':','    imul r8,r9',
        '    shr r8,'+str({1:6,4:8}[repeat])])
    asm.extend('    '+s for s in regset+(setup or []))
    asm.extend(['    .p2align 6','.L'+name+':'])
    for _ in range(repeat):asm.extend('    '+s for s in stores+loads)
    asm.extend(['    dec r8','    jne .L'+name,'    vzeroupper','    ret',''])
fixed_z=['vmovdqa64 zmm0,[rcx]']
fixed_y=['vmovdqa ymm0,[rcx]','vmovdqa ymm1,[rcx+32]']
out_z=['vmovdqa64 [rdx],zmm5']
out_y=['vmovdqa [rdx],ymm5','vmovdqa [rdx+32],ymm5']
for a,reads in [('y',fixed_y),('z',fixed_z)]:
    for b,writes in [('y',out_y),('z',out_z)]:
        tiny(a+b,reads,writes)
        tiny(a+b+'_unroll4',reads,writes,repeat=4)
tiny('read',fixed_z,[],'read')
tiny('fill',[],out_z)
for name,ins in [
    ('high','vmovdqa ymm0,[rcx+32]'),('low','vmovdqa ymm0,[rcx]'),
    ('evex_y','vmovdqa64 ymm16,[rcx]'),
    ('dqu','vmovdqu64 zmm0,[rcx]'),('aps','vmovaps zmm0,[rcx]'),
    ('bcast32','vbroadcasti64x4 zmm0,YMMWORD PTR [rcx]'),
    ('expand32','vpmovzxbw zmm0,YMMWORD PTR [rcx]'),
    ('pop','vpopcntb zmm0,[rcx]'),('test','vptestmd k2,zmm5,[rcx]'),
    ('add','vpaddd zmm0,zmm5,[rcx]')]:
    tiny(name,[ins],out_z)
for mask in [0,1,15,16,240,255]:
    tiny('mask'+str(mask),['vmovdqu64 zmm0{k1}{z},[rcx]'],out_z,
        setup=['mov r11d,'+str(mask),'kmovw k1,r11d'])
for width,offsets in [(1,[0,1,7,8,15,16,23,31,32,40,47,48,55,62,63]),(4,[0,28,32,60]),(8,[0,24,32,56]),(16,[0,16,32,48]),(32,[0,32])]:
    for loc in offsets:
        adr=f'[rdx+{loc}]'
        out={1:f'mov BYTE PTR {adr},r10b',4:f'mov DWORD PTR {adr},r10d',8:f'mov QWORD PTR {adr},r10',16:f'vmovdqa {adr},xmm5',32:f'vmovdqa {adr},ymm5'}[width]
        tiny(f'st{width}_{loc}',fixed_z,[out],f'line{loc}x{width}')


# Test fixed addresses at different 64 B positions in the two independent pages.
tiny('scalar',['mov r11,QWORD PTR [rcx]'],['mov QWORD PTR [rdx],r10'],'line0x8')
tiny('xmm',['vmovdqa xmm0,[rcx]'],['vmovdqa [rdx],xmm5'],'line0x16')
tiny('ymm',['vmovdqa ymm0,[rcx]'],['vmovdqa [rdx],ymm5'],'line0x32')
tiny('byte_ylo',['vmovdqa ymm0,[rcx]'],['mov BYTE PTR [rdx],r10b'],'line0x1')
tiny('byte_yhi',['vmovdqa ymm0,[rcx+32]'],['mov BYTE PTR [rdx],r10b'],'line0x1')
tiny('byte_xlo',['vmovdqa xmm0,[rcx]'],['mov BYTE PTR [rdx],r10b'],'line0x1')
tiny('byte_qlo',['mov r11,QWORD PTR [rcx]'],['mov BYTE PTR [rdx],r10b'],'line0x1')


# Large arrays. A fence after the last store is included in the timed region.
for w in 'yz':
    for algo in ['copy','pop']:
        emit(w+'_nt_'+algo,seq(w,algo,storeop='vmovntdq'),result=algo,finish=['sfence'])
    emit(w+'_nt_fill',[write(w,5,i,'vmovntdq') for i in range(0,256,32 if w=='y' else 64)],
         setup=broadcast,result='constant',finish=['sfence'])
    emit(w+'_pop_rev',seq(w,'pop',rev=True),result='pop',reverse=True)


# Alignment study: these functions alone accept arbitrary byte offsets.
emit('unal_y',seq('y',storeop='vmovdqu',loadop='vmovdqu'))
emit('unal_z',seq('z',storeop='vmovdqu64',loadop='vmovdqu64'))
lines=[]
for i in range(0,256,64):
    lines += [read('y',0,i,'vmovdqu'),read('y',1,i+32,'vmovdqu'),
              'vinserti64x4 zmm0,zmm0,ymm1,1',write('z',0,i,'vmovdqu64')]
emit('unal_mix',lines)

def save():
    Path('loops.S').write_text('\n'.join(asm)+'\n',encoding='ascii')
    Path('list.inc').write_text(''.join('ITEM(%s,%s)\n'%(k,v) for k,v in registry),encoding='ascii')
    print('Generated',len(registry),'kernels')
if __name__=='__main__':save()

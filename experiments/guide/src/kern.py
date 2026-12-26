"""Deterministic Windows x64 assembly for the extra-byte tests.
rcx = data, rdx = secondary address, r8 = useful bytes, r9 = optional step.
One traversal per call. Only volatile registers. All unrolls divide 4096 B.
"""
from pathlib import Path
asm=['.intel_syntax noprefix','.text']
table=[]
def emit(name,body,chunk=256,setup=(),advance=(),tail=(),op='read'):
    assert name not in [row[0]for row in table]
    assert 4096%chunk==0
    table.append((name,op))
    loop='.L'+name
    seq=['.p2align 6','.globl '+name,name+':','    xor eax,eax']
    seq += ['    '+s for s in setup]
    seq += ['    .p2align 6',loop+':']
    seq += ['    '+s for s in body]
    seq += ['    '+s for s in advance]
    seq += ['    add rax,'+str(chunk),'    cmp rax,r8','    jb '+loop]
    seq += ['    '+s for s in tail]
    seq += ['    vzeroupper','    ret','']
    asm.extend(seq)
def address(d=0,b='rcx',index='rax'):
    return '['+b+'+'+index+'+'+str(d)+']'
def basic(i,kind='z'):
    if kind=='z':return ['vmovdqa64 zmm0,'+address(i)]
    if kind=='y':return ['vmovdqa ymm0,'+address(i),'vmovdqa ymm0,'+address(i+32)]
    if kind=='lo':return ['vmovdqa ymm0,'+address(i)]
    if kind=='hi':return ['vmovdqa ymm0,'+address(i+32)]
    if kind=='x':return ['vmovdqa xmm0,'+address(i+j) for j in (0,16,32,48)]
    raise ValueError(kind)
def addop(i,op='byte',base='rdx',index='rax'):
    a=address(i,base,index)
    return {'byte':'movzx r11d,BYTE PTR '+a,'word':'movzx r11d,WORD PTR '+a,'dword':'mov r11d,DWORD PTR '+a,'qword':'mov r11,QWORD PTR '+a,
       'xmm':'vmovdqu xmm1,'+a,'ymm':'vmovdqu ymm1,'+a,'zmm':'vmovdqu64 zmm1,'+a,
       'lea':'lea r11,'+a,'nop':'nop DWORD PTR '+a,'t0':'prefetcht0 '+a,'t1':'prefetcht1 '+a,'nta':'prefetchnta '+a,
       'reg':'movzx r11d,r10b'}[op]
def read_variant(name,op=None,kind='z',u=4,late=False,hot=False,samebase=False,independent=False):
    body=[]
    for i in range(0,u*64,64):
        idx='r10' if hot or independent else 'rax'
        extra=[addop(i,op,'rcx' if samebase else 'rdx',idx)]if op else []
        main=basic(i,kind)
        body+=main+extra if late else extra+main
    emit(name,body,chunk=64*u,setup=['xor r10d,r10d'],advance=['add r10,r9']if independent else [])
read_variant('z')
read_variant('y',kind='y')
read_variant('zbyte','byte',samebase=True)
read_variant('zlate','byte',late=True,samebase=True)
read_variant('zhot','byte',hot=True,samebase=True)
read_variant('byte','byte')
read_variant('late','byte',late=True)
read_variant('ystep','byte',kind='y',independent=True)
read_variant('step','byte',independent=True)
read_variant('stepafter','byte',late=True,independent=True)
read_variant('steplea','lea',independent=True)
for op in ['reg','nop','lea','t0','t1','nta','word','dword','qword','xmm','ymm','zmm']:
    read_variant('extra_'+op,op)
def save():
    Path('functions.inc').write_text(''.join('FN(%s,%s)\n'%r for r in table),encoding='ascii')
    Path('read.S').write_text('\n'.join(asm)+'\n',encoding='ascii')
    print('Generated',len(table),'kernels')
def reversed_read(name,u,op=None,late=False):
    loop='.L'+name
    table.append((name,'read'))
    lines=['.p2align 6','.globl '+name,name+':','    mov rax,r8','    xor r10d,r10d','    .p2align 6',loop+':',f'    sub rax,{u*64}']
    for i in reversed(range(0,u*64,64)):
        main=basic(i)
        extra=[addop(i,op)]if op else []
        lines+=['    '+s for s in (main+extra if late else extra+main)]
    lines+=['    test rax,rax','    jne '+loop,'    mov rax,r8','    vzeroupper','    ret','']
    asm.extend(lines)
reversed_read('revz',4)
reversed_read('revbyte',4,'byte')
for u in (1,2,4,8,16,32):
    for w in ('z','y'):
        read_variant(w+'base'+str(u),kind=w,u=u)
        read_variant(w+'early'+str(u),op='byte',kind=w,u=u)
        read_variant(w+'hot'+str(u),op='byte',kind=w,u=u,hot=True)
    read_variant('zlate'+str(u),op='byte',u=u,late=True)

# Same instruction address, same bytes, vary only the value loaded into k1.
# r9 holds the eight-bit mask value. Store/load addresses are always valid.
for v in ['x','z']:
    lines=[]
    for i in (0,64,128,192):
        lines.append(f'vmovdqu8 {v}mm1{{k1}}{{z}},'+address(i,'rdx'))
        lines+=basic(i)
    emit('mask'+v,lines,setup=['kmovq k1,r9'])
# One fixed length instruction slot (9 bytes) precedes each ZMM load.
# A MOVZX r11d, m8 in this form is 9 B, as is the specified NOP.
# The base is adjusted once to force a 32-bit displacement for every load.
for mode in ['even','group','hot']:
    for n in (0,1,2,4,8,12,16):
        choices=set(range(n)) if mode=='group' else set(j*16//n for j in range(n))
        lines=[]
        for j in range(16):
            i=j*64
            if j in choices:lines.append(addop(65536+i,'byte',index='r10' if mode=='hot' else 'rax'))
            else:lines.append('.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00')
            lines+=basic(i)
        emit(f'slot_{mode}{n}',lines,1024,setup=['xor r10d,r10d','sub rdx,65536'])
# Same traversal, one MOVZX per line; add PREFETCHT0/T1/T2 for a future line.
# The address always lies in the padded, initialized allocation.
for hint in ('t0','t1','t2'):
    for ahead in (4,8,12,16,24,32,48,64,96,128):
        for with_byte in [0,1]:
            lines=[]
            for i in range(0,256,64):
                lines.append('prefetch'+hint+' '+address(i+ahead*64))
                if with_byte:lines.append(addop(i))
                lines+=basic(i)
            emit(f'pf_{hint}_{ahead}_{with_byte}',lines,setup=['xor r10d,r10d'])

# Kernels that consume every input value. Produce a scalar result in RAX.
# Only non-overlapping source data. No destination stream.
def reduce_body(op,w,ways,extra='none',fixed=False):
    regs=[0,1,2,3,16,17,18,19][:ways]
    setup=['xor r10d,r10d']+[f'vpxord {w}mm{r},{w}mm{r},{w}mm{r}' for r in regs+[4]]
    lines=[]
    combine={'xor64':'vpxorq','squares':'vaddpd'}.get(op,'vpaddq')
    t=w+'mm5'
    u=8 if fixed else max(4,ways)
    for i in range(u):
        off=i*64
        if extra in ('byte','hot','t0','t1'):
            lines.append(addop(off,'byte' if extra=='hot' else extra,index='r10' if extra=='hot' else 'rax'))
        for j in range(1 if w=='z' else 2):
            r=w+'mm'+str(regs[(i*(1 if w=='z' else 2)+j)%ways])
            addr=address(off+32*j)
            if op in ('add64','xor64'):lines.append(f'{combine} {r},{r},{addr}')
            elif op=='bytesum':lines.extend([f'vpsadbw {t},{w}mm4,{addr}',f'vpaddq {r},{r},{t}'])
            elif op=='pop64':lines.extend([f'vpopcntq {t},{addr}',f'vpaddq {r},{r},{t}'])
            elif op=='squares':lines.extend([f'vmovapd {t},{addr}',f'vfmadd231pd {r},{t},{t}'])
        if extra=='late':lines.append(addop(off))
    tail=[]
    while len(regs)>1:
        half=len(regs)//2
        for a,b in zip(regs,regs[half:]):
            tail.append(f'{combine} {w}mm{a},{w}mm{a},{w}mm{b}')
        regs=regs[:half]
    if w=='z':tail+=['vextracti64x4 ymm1,zmm0,1',combine+' ymm0,ymm0,ymm1']
    tail+=['vextracti128 xmm1,ymm0,1',combine+' xmm0,xmm0,xmm1',
           'vpsrldq xmm1,xmm0,8',combine+' xmm0,xmm0,xmm1',
           'vcvttsd2si rax,xmm0' if op=='squares' else 'vmovq rax,xmm0']
    emit(('fixed_'if fixed else 'real_')+f'{op}_{w}{ways}_{extra}',lines,u*64,setup,[],tail,op)
for op in ['xor64','add64','bytesum','pop64','squares']:
    for width in 'yz':
        for ways in (1,2,4,8):reduce_body(op,width,ways)
        for extra in ('byte','hot','late','t0','t1'):reduce_body(op,width,4,extra)

# A third instruction at configurable line m (step argument stores m+32).
# Fixed binary across all distances d, m. Sources are within the owned padding.
for op in ['byte','t0','t1','lea','xmm']:
    for order in ['pbz','bpz','bzp']:
        lines=[]
        for i in (0,64,128,192):
            part={'p':addop(i,op,'r10'), 'b':addop(i), 'z':basic(i)[0]}
            lines.extend(part[j]for j in order)
        emit(f'bridge_{op}_{order}',lines,setup=['shl r9,6','lea r10,[rcx+r9-2048]'])

# Register-only. Equal useful operand byte count; 32 instructions per iteration.
# The output of every instruction is the input to a later instruction on its chain.
# These are hand-written assembly throughput measurements, not loops optimized
# by the C++ compiler. Time per instruction includes the loop and calling overhead.
def regtest(op,w,chains):
    size=64 if w=='z' else 32
    pref=w+'mm'
    init=['mov r10d,0x3f800000','vpbroadcastd '+pref+'4,r10d','vmovdqa64 '+pref+'5,[rcx+64]']
    if op in ['fmadd','fadd']:
        init+=['vpbroadcastd '+pref+'5,r10d']
    if op in ['imul','iadd']:init+=['mov r10d,0x75757575','vpbroadcastd '+pref+'4,r10d']
    if op in ['permb','shufb']:
        init+=['mov r10d,0x1f1f1f1f','vpbroadcastd '+pref+'4,r10d','vpandd '+pref+'5,'+pref+'5,'+pref+'4']
    for j in range(chains):
        reg=pref+str(16+j)
        if op in ('fmadd','fadd'):init.append('vpbroadcastd '+reg+',r10d')
        else:init.append(f'vmovdqa64 {reg},[rcx+{j*64}]')
    lines=[]
    for i in range(32):
        reg=pref+str(16+i%chains)
        c=pref+'4';d=pref+'5'
        lines.append({
            'fmadd':f'vfmadd231ps {reg},{c},{d}',
            'fadd':f'vaddps {reg},{reg},{c}',
            'iadd':f'vpaddd {reg},{reg},{c}',
            'imul':f'vpmulld {reg},{reg},{c}',
            'popb':f'vpopcntb {reg},{reg}',
            'popq':f'vpopcntq {reg},{reg}',
            'tern':f'vpternlogd {reg},{c},{d},0x96',
            'permb':f'vpermb {reg},{d},{reg}',
            'shufb':f'vpshufb {reg},{reg},{d}',
            'dot':f'vpdpbusd {reg},{c},{d}',
            'and':f'vpandd {reg},{reg},{d}',
            'shift':f'vpsllq {reg},{reg},1'
        }[op])
    emit(f'reg_{op}_{w}{chains}',lines,32*size,setup=init)
for op in ['fmadd','fadd','iadd','imul','popb','popq','tern','permb','shufb','dot','and','shift']:
    for w in ['y','z']:
        for ch in [1,2,4,8,16]:regtest(op,w,ch)
# Fixed 8 cache lines per iteration for the accumulator-count comparison.
for op in ('squares','pop64','bytesum','add64'):
    for w in 'yz':
        for count in (1,2,4,8):reduce_body(op,w,count,fixed=True)

# Whole-array sum of absolute differences of unsigned bytes with lag d:
# sum(abs(p[i] - p[i+d])). Both input references are real, no output array.
# The carry variant specializes d=512, reusing the earlier loads across iterations.
def sad_method(w,style):
    width=64 if w=='z' else 32
    move='vmovdqu64' if w=='z' else 'vmovdqu'
    reg=w+'mm'
    setup=[f'vpxord {reg}{j},{reg}{j},{reg}{j}'for j in range(4)]
    body=[]
    if style=='carry':
        for j in range(512//width):
            setup.append(f'vmovdqa64 {reg}{16+j},[rcx+{width*j}]')
    for j in range(512//width):
        i=j*width
        a,b=address(i),address(i,'rdx')
        old=reg+str(16+j)
        acc=reg+str(j%4)
        if style=='carry':
            body+=[f'{move} {reg}5,{b}',f'vpsadbw {reg}4,{old},{reg}5',f'vmovdqa64 {old},{reg}5']
        else:
            if style in ('t0','t1') and i%64==0:
                body+=['prefetch'+style+' '+address(i+256)]
            if style in ('first','separateFirst'):a,b=b,a
            body.append(f'{move} {reg}5,{a}')
            if style in ('separateFirst','separateLast'):
                body+=[f'{move} {reg}4,{b}',f'vpsadbw {reg}4,{reg}5,{reg}4']
            else:body.append(f'vpsadbw {reg}4,{reg}5,{b}')
        body.append(f'vpaddq {acc},{acc},{reg}4')
    tail=[f'vpaddq {reg}0,{reg}0,{reg}2',f'vpaddq {reg}1,{reg}1,{reg}3',f'vpaddq {reg}0,{reg}0,{reg}1']
    if w=='z':tail+=['vextracti64x4 ymm1,zmm0,1','vpaddq ymm0,ymm0,ymm1']
    tail+=['vextracti128 xmm1,ymm0,1','vpaddq xmm0,xmm0,xmm1','vpsrldq xmm1,xmm0,8','vpaddq xmm0,xmm0,xmm1','vmovq rax,xmm0']
    emit('sad_'+w+'_'+style,body,512,setup,[],tail,'sad')
for w in 'zy':
    for style in ['first','last','t0','t1','carry','separateFirst','separateLast']:sad_method(w,style)

# Progress/delay controls. Change only the arithmetic that generates the next
# chunk's address, or put a matched branch at a specified batch boundary.
# All versions consume the same number of useful, aligned input bytes.
for kind in ('plain','extra','hot','two'):
    for lag in [0,2,4,6,8,12,16,24,32]:
        name=f'pace_{kind}_{lag}'
        table.append((name,'read'))
        loop='.L'+name
        lines=['.p2align 6','.globl '+name,name+':','    xor eax,eax','    xor r10d,r10d','    .p2align 6',loop+':']
        for i in (0,64,128,192):
            if kind in ('extra','hot'):lines+=['    '+addop(i,index='r10'if kind=='hot' else 'rax')]
            lines+=['    '+x for x in basic(i,'y'if kind=='two' else 'z')]
        lines+=['    lea rax,[rax+1]']*lag
        lines+=['    add rax,'+str(256-lag),'    cmp rax,r8','    jb '+loop,'    vzeroupper','    ret','']
        asm.extend(lines)
    for instruction in ('mfence','nop'):
        name=f'gate_{kind}_{instruction}'
        table.append((name,'read'))
        loop='.L'+name
        lines=['.p2align 6','.globl '+name,name+':','    xor eax,eax','    xor r10d,r10d',
               '    shl r9,8','    dec r9','    .p2align 6',loop+':']
        for i in (0,64,128,192):
            if kind in ('extra','hot'):lines+=['    '+addop(i,index='r10'if kind=='hot' else 'rax')]
            lines+=['    '+x for x in basic(i,'y'if kind=='two' else 'z')]
        lines+=['    add rax,256','    test rax,r9','    jne '+loop+'_skip',
                '    mfence'if instruction=='mfence'else '    .byte 0x0f,0x1f,0x00',
                loop+'_skip:','    cmp rax,r8','    jb '+loop,'    vzeroupper','    ret','']
        asm.extend(lines)

# Keep the Clang v1 main loop, varying only 32 EVEX disp8 fields.
# Using rcx-4096 plus displacements of 4096..6080 avoids a shorter encoding
# for offset zero. The input is a multiple of 2048. RDX counts doubles.
import re
clang_src=Path('clang-loop.txt').read_text(encoding='ascii').splitlines()
def decode_load(s):
    a=re.search(r'\[rcx(?: \+ (\d+))?\]',s)
    return int(a[1]or 0) if a else None
permuted=[decode_load(s) for s in clang_src if s.startswith('vmovupd')]
ascending=list(range(0,2048,64))
assert sorted(permuted)==ascending
orders={'orig':permuted,'seq':ascending,'w4':sorted(permuted,key=lambda x:x//256),
        'w8':sorted(permuted,key=lambda x:x//512),'w16':sorted(permuted,key=lambda x:x//1024),
        'outlier':ascending.copy(),'minus':permuted.copy()}
# Move one displaced line forward, or put it back and keep the other jumps.
orders['outlier'].insert(4,orders['outlier'].pop(23))
orders['minus'].insert(23,orders['minus'].pop(4))
def replay(title,disps,just_loads):
    name=('loadplay_' if just_loads else 'replay_')+title
    loop='.L'+name
    assert sorted(disps)==ascending
    table.append((name,'read' if just_loads else 'squares'))
    lines=['.p2align 6','.globl '+name,name+':','    mov rax,r8','    mov rdx,r8','    shr rdx,3','    sub rcx,4096']
    lines+=['    vxorpd xmm%d,xmm%d,xmm%d'%(i,i,i)for i in range(4)]+['    .p2align 6',loop+':']
    d=iter(disps)
    for s in clang_src:
        if s.startswith('vmovupd'):
            s=s[:s.index('[')]+'[rcx+'+str(4096+next(d))+']'
        elif s.startswith('vfmadd') and just_loads:continue
        lines.append('    '+s)
    lines+=['    ja '+loop]
    if not just_loads:
        lines+=['    '+s for s in ['vaddpd zmm0,zmm0,zmm2','vaddpd zmm1,zmm3,zmm1','vaddpd zmm0,zmm1,zmm0',
            'vextracti64x4 ymm1,zmm0,1','vaddpd ymm0,ymm0,ymm1','vextracti128 xmm1,ymm0,1',
            'vaddpd xmm0,xmm0,xmm1','vpsrldq xmm1,xmm0,8','vaddpd xmm0,xmm0,xmm1','vcvttsd2si rax,xmm0']]
    asm.extend(lines+['    vzeroupper','    ret',''])
for loads in (False,True):
    for title,row in orders.items():replay(title,row,loads)
    for title in ('seq','orig'):replay(title+'2',orders[title],loads)

# Change the segment walk using only one argument, not the code. For power-of-two
# n, visiting segment indices (j * odd_step) modulo N is a permutation.
for chunk in (256,1024,4096):
    for kind in ('z','y','extra','hot'):
        name=f'walk_{kind}_{chunk}'
        loop='.L'+name
        table.append((name,'read'))
        lines=['.p2align 6','.globl '+name,name+':','    xor eax,eax','    xor r10d,r10d','    dec r8',
               '    or r9,1','    imul r9,r9,'+str(chunk),'    sub r9,'+str(chunk),'    .p2align 6',loop+':']
        for i in (0,64,128,192):
            if kind in ('extra','hot'):lines+=['    '+addop(i,index='r10'if kind=='hot'else 'rax')]
            lines+=['    '+s for s in basic(i,'y' if kind=='y'else'z')]
        lines+=['    add rax,256']
        if chunk>256:lines+=['    test eax,'+str(chunk-1),'    jne '+loop]
        lines+=['    add rax,r9','    and rax,r8','    jnz '+loop,'    lea rax,[r8+1]','    vzeroupper','    ret','']
        asm.extend(lines)

# A single instruction address for all segment sizes, strides and byte deltas.
# step field 16*t+k => segment of 256<<k bytes and stride 2*t+1 segments,
# with t=15 representing a stride of 127. The loop takes no extra arguments.
for kind in ('z','extra'):
    name='segment_'+kind
    table.append((name,'read'))
    loop='.L'+name
    lines=['.p2align 6','.globl '+name,name+':','    mov r10d,r9d','    and r10d,15','    add r10d,8',
           '    shr r9d,4','    cmp r9d,15','    jne '+loop+'_set','    mov r9d,63',loop+'_set:',
           '    add r9d,r9d','    xchg r10,rcx','    mov eax,1','    shl r9,cl','    shl rax,cl',
           '    xchg r10,rcx','    mov r10,rax','    cmp r10,r8','    ja z','    dec r10','    dec r8','    xor eax,eax',
           '    .p2align 6',loop+':']
    for i in (0,64,128,192):
        if kind=='extra':lines+=['    '+addop(i)]
        lines+=['    '+s for s in basic(i)]
    lines+=['    add rax,256','    test rax,r10','    jne '+loop,'    add rax,r9','    and rax,r8',
            '    jnz '+loop,'    lea rax,[r8+1]','    vzeroupper','    ret','']
    asm.extend(lines)

# Change only the first extra byte of one 4-line group every 2**k groups.
# All conditions execute the same MOV + TEST + CMOVZ. The main stream never
# changes. step 16*t + k. t=0..4 => displacement delta -1,0,1,64,4096.
def pulse():
    name='pulse'
    table.append((name,'read'))
    asm.extend(['.p2align 6','.globl pulse','pulse:','    mov r10,r9','    shr r10,4','    dec r10',
        '    cmp r10,2','    jne .Lpbig','    mov r10,64','.Lpbig:','    cmp r10,3','    jne .Lpset',
        '    mov r10,4096','.Lpset:','    add r10,rdx','    and r9d,15','    xchg r9,rcx',
        '    mov eax,256','    shl rax,cl','    xchg r9,rcx','    lea r9,[rax-1]','    xor eax,eax',
        '    .p2align 6','.Lpbeat:','    mov r11,rdx','    test rax,r9','    cmovz r11,r10',
        '    movzx r11d,BYTE PTR [r11+rax]','    '+basic(0)[0]])
    for i in (64,128,192):asm.extend(['    '+addop(i),'    '+basic(i)[0]])
    asm.extend(['    add rax,256','    cmp rax,r8','    jb .Lpbeat','    vzeroupper','    ret',''])
pulse()

# Multi-distance intermittent perturbations, one target within each 4-line
# iteration. For a fixed slot the entire program is invariant to the arguments.
shifts=[0,-1,1,-64,64,63,-65,-128,-512,512,4096,-4096,-8,8,128,192]
for position in (0,1,2,3):
    name='periodic_'+str(position)
    loop='.L'+name
    table.append((name,'read'))
    asm.extend(['.p2align 6','.globl '+name,name+':','    mov r10,r9','    shr r10,4','    and r10d,15',
                '    lea r11,[rip+.LshiftTable]','    movsxd r10,DWORD PTR [r11+4*r10]','    add r10,rdx',
                '    and r9d,15','    xchg r9,rcx','    mov eax,256','    shl rax,cl','    xchg r9,rcx',
                '    lea r9,[rax-1]','    xor eax,eax','    .p2align 6',loop+':'])
    for i in (0,64,128,192):
        if i==position*64:
            asm.extend(['    mov r11,rdx','    test rax,r9','    cmovz r11,r10','    '+addop(i,base='r11')])
        else:asm.append('    '+addop(i))
        asm.append('    '+basic(i)[0])
    asm.extend(['    add rax,256','    cmp rax,r8','    jb '+loop,'    vzeroupper','    ret',''])
asm.extend(['.p2align 6','.LshiftTable:','    .long '+','.join(map(str,shifts))])

# Same address stream, same dynamic instruction count. One MOVZX uses R11
# after CMOVZ (linked) or RDX directly (free). Both bases hold the same value.
# Both choices need a REX prefix for r11d. REX.B and the low SIB base bit differ.
for pad in range(0,64,8):
    for slot in range(4):
        for path in ('free','linked'):
            name=f'link_{path}_{slot}_{pad}'
            loop='.L'+name
            table.append((name,'read'))
            asm.extend(['.p2align 6','.globl '+name,name+':','    mov r10,rdx','    mov r9d,4095',
                        '    xor eax,eax','    .p2align 6'])
            if pad:asm.append(f'    .fill {pad},1,0x90')
            asm.append(loop+':')
            for i in (0,64,128,192):
                if i==64*slot:
                    asm.extend(['    mov r11,rdx','    test rax,r9','    cmovz r11,r10',
                           '    '+addop(i,base='r11' if path=='linked'else 'rdx')])
                else:asm.append('    '+addop(i))
                asm.append('    '+basic(i)[0])
            asm.extend(['    add rax,256','    cmp rax,r8','    jb '+loop,'    vzeroupper','    ret',''])

# Same position modulo 4096 for the pair. RDX and R10 differ only in the
# extension bit. Repeat the pairs with the opposite layout in page two.
# When op is z or sum, RDX is assigned from RCX to keep the main read aligned.
for layout in [0,1]:
    for op in ['extra','z','sum']:
        for pos in range(4):
            for link in ([False,True]if not layout else [True,False]):
                name=f'equal_{op}_{layout}_{pos}_{int(link)}'
                loop='.L'+name
                table.append((name,'bytesum' if op=='sum' else 'read'))
                asm.extend(['.p2align 12'])
                if layout:asm.append('    .fill 576,1,0x90')
                asm.extend(['.globl '+name,name+':','    xor eax,eax','    mov r9d,4095'])
                if op!='extra':asm.append('    mov rdx,rcx')
                if op=='sum':
                    for j in range(5):asm.append(f'    vpxord zmm{j},zmm{j},zmm{j}')
                asm.extend(['    .p2align 6',loop+':'])
                for j in range(4):
                    i=64*j
                    if j==pos:asm.extend(['    mov r10,rdx','    test rax,r9','    cmovz r10,rdx'])
                    reg='r10'if j==pos and link else 'rdx'
                    a=address(i,reg)
                    if op=='extra':asm.extend(['    '+addop(i,base=reg),'    '+basic(i)[0]])
                    if op=='z':asm.append('    vmovdqa64 zmm0,'+a)
                    if op=='sum':asm.extend(['    vpsadbw zmm5,zmm4,'+a,f'    vpaddq zmm{j},zmm{j},zmm5'])
                asm.extend(['    add rax,256','    cmp rax,r8','    jb '+loop])
                if op=='sum':
                    asm.extend('    '+s for s in ['vpaddq zmm0,zmm0,zmm2','vpaddq zmm1,zmm1,zmm3','vpaddq zmm0,zmm0,zmm1',
                       'vextracti64x4 ymm1,zmm0,1','vpaddq ymm0,ymm0,ymm1','vextracti128 xmm1,ymm0,1',
                       'vpaddq xmm0,xmm0,xmm1','vpsrldq xmm1,xmm0,8','vpaddq xmm0,xmm0,xmm1','vmovq rax,xmm0'])
                asm.extend(['    vzeroupper','    ret',''])

# Shift the entire read stream. This is different from the extra-byte
# experiment: one MOV or two MOVs per 64 B, always n useful bytes.
for code,ins,width in [('v','vmovdqu ymm0,',32),('e','vmovdqu64 ymm0,',32),('z','vmovdqu64 zmm0,',64)]:
    body=[ins+address(i,'rdx')for i in range(0,256,width)]
    emit('unaligned_'+code,body)

# Real unsigned byte sum on a variable base. Copies of the first line placed
# just beyond the end make every compared sum an exact cyclic rotation.
for w in ['y','z']:
    reg=w+'mm'
    init=[f'vpxord {reg}{j},{reg}{j},{reg}{j}'for j in range(5)]
    body=[]
    for j in range(4 if w=='z'else 8):
        i=j*(64 if w=='z'else 32)
        body.extend([f'vpsadbw {reg}5,{reg}4,'+address(i,'rdx'),
                     f'vpaddq {reg}{j%4},{reg}{j%4},{reg}5'])
    tail=[f'vpaddq {reg}0,{reg}0,{reg}2',f'vpaddq {reg}1,{reg}1,{reg}3',f'vpaddq {reg}0,{reg}0,{reg}1']
    if w=='z':tail+=['vextracti64x4 ymm1,zmm0,1','vpaddq ymm0,ymm0,ymm1']
    tail+=['vextracti128 xmm1,ymm0,1','vpaddq xmm0,xmm0,xmm1','vpsrldq xmm1,xmm0,8','vpaddq xmm0,xmm0,xmm1','vmovq rax,xmm0']
    emit('shift_'+w,body,256,init,[],tail,'rotated')

# Transfer tests for the +1 byte and dependency effects. Both forms traverse
# the same physical data in increasing order. Pointer-advance has one more
# scalar increment and a different address-generation chain. This compares
# loop idioms, not the isolated cost of an AGU. The RDX update is retained
# even when its value is unused by the baseline.
for form in ['index','pointer']:
    for distinct in [1,4]:
        for kind in ['z','y','byte','late','same','direct','via']:
            name=f'form_{form}_{distinct}_{kind}'
            table.append((name,'read'))
            loop='.L'+name
            bump=form=='pointer'
            asm.extend(['.p2align 6','.globl '+name,name+':','    mov r9d,4095'])
            if bump:asm.extend(['    mov rax,r8','    add r8,rcx'])
            else:asm.append('    xor eax,eax')
            asm.extend(['    .p2align 6',loop+':'])
            for j in range(4):
                a=lambda base,d=0:'['+base+(''if bump else '+rax')+'+'+str(64*j+d)+']'
                reg=j%distinct
                use='rdx' if kind!='same' else 'rcx'
                if j==2 and kind in ('direct','via'):
                    asm.extend(['    mov r10,rdx','    test '+('rcx'if bump else 'rax')+',r9','    cmovz r10,rdx'])
                    if kind=='via':use='r10'
                byte=['    movzx r11d,BYTE PTR '+a(use)]if kind not in ('z','y')else []
                if kind=='y':
                    main=[f'    vmovdqa ymm{(2*j+k)%distinct},'+a('rcx',32*k)for k in range(2)]
                else:main=[f'    vmovdqa64 zmm{reg},'+a('rcx')]
                asm.extend(main+byte if kind=='late'else byte+main)
            if bump:asm.extend(['    add rcx,256','    add rdx,256','    cmp rcx,r8'])
            else:asm.extend(['    add rax,256','    cmp rax,r8'])
            asm.extend(['    jb '+loop,'    vzeroupper','    ret',''])

# Test a different single register choice. Only the source of TEST changes.
# R9=63: the address index (or running main pointer) and the loop bound are
# both multiples of 64, so the arithmetic result and flags are identical.
# R9=256 is an additional within-function alternating-flag control for index.
for form in ('index','pointer'):
    bump=form=='pointer'
    for pos in (0,1,2,3):
        for source in ('fixed','moving'):
            for active in ('direct','via'):
                name=f'flag_{form}_{pos}_{source}_{active}'
                table.append((name,'read'))
                loop='.L'+name
                asm.extend(['.p2align 6','.globl '+name,name+':'])
                if bump:asm.extend(['    mov rax,r8','    add r8,rcx'])
                else:asm.append('    xor eax,eax')
                asm.extend(['    .p2align 6',loop+':'])
                for j in range(4):
                    addr=lambda base:'['+base+(''if bump else '+rax')+'+'+str(64*j)+']'
                    reg='rdx'
                    if j==pos:
                        flag=('rcx'if bump else'rax')if source=='moving'else'r8'
                        asm.extend(['    mov r10,rdx','    test '+flag+',r9','    cmovz r10,rdx'])
                        if active=='via':reg='r10'
                    asm.extend(['    movzx r11d,BYTE PTR '+addr(reg),'    vmovdqa64 zmm0,'+addr('rcx')])
                if bump:asm.extend(['    add rcx,256','    add rdx,256','    cmp rcx,r8'])
                else:asm.extend(['    add rax,256','    cmp rax,r8'])
                asm.extend(['    jb '+loop,'    vzeroupper','    ret',''])
if __name__=='__main__':save()

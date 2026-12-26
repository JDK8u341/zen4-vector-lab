"""Forward / backward traversal and lead / lag controls.
In each direction test offsets along the walk. Positive L means the secondary stream
is in front. d (bytes in the plan) is 64 * L * sign(direction).
Both builds read the same number of primary and secondary lines and offsets.
Check the single-bit difference from disassembly. Build in a separate directory.
"""
import sys,subprocess as sp,random,os,json
from pathlib import Path
from audit import delta,raw,parse
from tabulate import read,write,groups,median
from matched import samples,blocks
from events import codes
def emit():
    source=['.intel_syntax noprefix','.text']
    labels=[]
    for width in ['z','b']:
        for pos in ['before','after']:
            for slot in [0,2]:
                for bit in range(2):
                    name=f'back{width}{pos}{slot}{bit}'
                    labels.append(name)
                    source+=['.p2align 12','.globl '+name,'#ifndef _WIN32','.type '+name+',@function','#endif',
                             name+':','    mov rax,r8','    mov r9d,4095','    .p2align 6','.L'+name+':','    sub rax,256']
                    for s in range(4):
                        off=(3-s)*64
                        base='r10' if bit and s==slot else 'rdx'
                        addr='[rcx+rax+'+str(off)+']'
                        a=('vmovdqa64 zmm0,' if width=='z'else 'movzx r11d,BYTE PTR ')+addr
                        b=(['mov r10,rdx','test rax,r9','cmovz r10,rdx']if slot==s else [])+[f'movzx r11d,BYTE PTR [{base}+rax+{off}]']
                        source+=['    '+x for x in (b+[a] if pos=='before'else [a]+b)]
                    source+=['    test rax,rax','    jnz .L'+name,'    vzeroupper','    ret','#ifndef _WIN32','.size '+name+',.-'+name,'#endif']
    for pos in ['before','after']:
        for bit in range(2):
            name=f'edgeb{pos}0{bit}'
            labels.append(name)
            source+=['.p2align 12','.globl '+name,'#ifndef _WIN32','.type '+name+',@function','#endif',
                     name+':','    xor eax,eax','    mov r9d,4095','    .p2align 6','.L'+name+':']
            for s in range(4):
                off=s*64
                base='r10' if bit and s==0 else 'rdx'
                a=f'movzx r11d,BYTE PTR [rcx+rax+{off}]'
                b=(['mov r10,rdx','test rax,r9','cmovz r10,rdx']if s==0 else [])+[f'movzx r11d,BYTE PTR [{base}+rax+{off}]']
                source+=['    '+x for x in (b+[a] if pos=='before'else [a]+b)]
            source+=['    add rax,256','    cmp rax,r8','    jb .L'+name,'    vzeroupper','    ret','#ifndef _WIN32','.size '+name+',.-'+name,'#endif']
    source+=['#ifndef _WIN32','.section .note.GNU-stack,"",@progbits','#endif']
    return '\n'.join(source)+'\n',''.join('K('+k+')\n' for k in labels),labels
def compile_walk():
    win=os.name=='nt'
    temp=Path('walk-build');temp.mkdir(exist_ok=True)
    asm,inc,labels=emit()
    (temp/'back.S').write_text(asm)
    (temp/'loops.inc').write_text(Path('loops.inc').read_text()+inc)
    (temp/'measure.c').write_text(Path('measure.c').read_text())
    (temp/'phase.c').write_text(Path('phase.c').read_text())
    exe=temp/('walk.exe' if win else 'walk')
    sp.run(['gcc','-O3','-std=gnu11','-Wall','-Wextra','-mtune=generic',str(temp/('phase.c' if win else 'measure.c')),'loops.S',str(temp/'back.S'),'-o',str(exe)],check=True)
    dump=parse(sp.check_output(['objdump','-dw','-Mintel',str(exe)],text=True))
    docs=[]; proof={}
    for name in labels:
        z=dump[name]
        docs.append(name+'\n')
        for addr,b,op in z:docs.append(f' +{addr-z[0][0]:03x} {b.hex(" "):<36s} {op}\n')
        if name.endswith('0'):
            di=delta(raw(z),raw(dump[name[:-1]+'1']))
            assert len(di)==1 and di[0][1:]==(0x44,0x45)
            proof[name]=di[0][0]
    suf='win' if win else 'linux'
    (temp/f'{suf}.txt').write_text(''.join(docs))
    print('verified',suf,proof,flush=True)
    return exe
def linux(exe):
    configs=[(wd,o,j,dr,l)for wd in ['b','z']for o in ['before','after']for j in [0,2]for dr in [-1,1]for l in [-11,-10,-9,-8,-7,-6,0,6,7,8,9,10,11]]
    root=Path('self');root.mkdir(exist_ok=True)
    ev=','.join('%x'%x for x in codes('trace'))
    for rn,c in enumerate([0,4,6,2,8,10]):
        order=[];r=random.Random(3745+rn)
        for j in range(8):
            ix=list(range(len(configs)));r.shuffle(ix)
            for i in ix:
                w,o,s,dr,l=configs[i]
                stem=('edge'if dr==1 else 'back')+w+o+str(s)
                tag=stem+'L'+str(l)
                pos=(11*rn+21*j+8)%64
                d=64*dr*l
                order.append(f'{tag}:{rn}:{j} 4096 {pos} {stem}0 {d} {stem}1 {d} trace {ev} 48 {(i+j+rn)%2}')
        p=root/f'walk_{rn}.plan'
        if p.exists():raise FileExistsError(p)
        p.write_text('\n'.join(order)+'\n')
        with p.with_suffix('.csv').open('wb') as out:
            sp.run([str(exe),str(c),'4096',str(p)],stdout=out,check=True)
        print(rn,c,len(order),flush=True)
    write(root/'walk-blocks.csv',blocks(list(samples(root,'walk'))))
def winsched(test,cpu,rep):
    # Independent anchor cases only. Same order as Linux, no selected winners.
    seq=[('z','before',2,7),('z','before',2,8),('z','before',2,9),('z','after',0,8),('z','after',0,9),('z','after',0,10)]
    seq=[(w,o,s,l,dr)for w,o,s,l in seq for dr in (1,-1)]
    idx=list(range(len(seq)));random.Random(437+rep).shuffle(idx)
    for i in idx:
        w,o,s,l,dr=seq[i]
        stem=('edge'if dr==1 else 'back')+w+o+str(s)
        tag=stem+'L'+str(l)
        d=64*dr*l;pos=(21*rep+7)%64
        for j in range(4):
            bit=int(j in (1,2))^((rep+i)%2)
            yield f'{tag}:{rep}:{j}:{bit} 4096 {pos} {stem}{bit} {d} 158'
def win(exe):
    import native
    from align import get,paired
    native.schedule=winsched
    for rep,cpu in enumerate([8,2,10,4,12,6,0,14]):
        native.run('native','walk','trace',cpu,rep,str(exe))
    z=get('native')
    write('native/plateaux.csv',z);write('native/pairs.csv',paired(z))
def summary():
    out=[]
    for src,rows in [('WSL',read('self/walk-blocks.csv')),('uProf',[v for v in read('native/pairs.csv')if v['test']=='walk'])]:
        for (tag,),z in sorted(groups(rows,'tag').items()):
            stem,L=tag.split('L');L=int(L)
            d=z[0]['dA']
            assert d==L*64*(1 if tag.startswith('edge') else -1)
            r=dict(src=src,tag=tag,stem=stem,L=L,d=d,n=len(z))
            r.update({k:median(z,k)for k in ['rate','speed','Acyc','Bcyc','AallL2','BallL2','Al2burstL3','Bl2burstL3']})
            out.append(r)
        for (stem,),v in groups([r for r in out if r['src']==src],'stem').items():
            print(src,stem,' '.join('%s:%+.0f/%+.0f'%(r['L'],100*(r['rate']-1),100*(r['BallL2']-r['AallL2'])) for r in sorted(v,key=lambda r:r['L']) if r['L'] in [-9,-8,7,8,9,10]))
    write('results/walk.csv',out)
if __name__=='__main__':
    if 'run'in sys.argv:(win if os.name=='nt'else linux)(compile_walk())
    if 'summary'in sys.argv:summary()

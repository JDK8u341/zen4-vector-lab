"""Deterministic read-only microbenchmarks. No dynamic code generation at run time.
Microsoft x64 register arguments on both targets via ms_abi. No nonvolatile clobbers.
All reads stay in the padded allocations provided by measure.c.
"""
from pathlib import Path
import sys
code=['.intel_syntax noprefix','.text']
names=[]
def emit(name,body,setup=(),pad=0,step=256,finish=('vzeroupper','ret')):
    assert name not in names
    names.append(name)
    code.append('.p2align 12')
    if pad: code.append('    .fill %d,1,0x90'%pad)
    code.extend(['.globl '+name,'#ifdef _WIN32','    .def '+name+'; .scl 2; .type 32; .endef','#else','.type '+name+',@function','#endif',name+':'])
    code.extend('    '+s for s in ['xor eax,eax',*setup,'.p2align 6'])
    code.append('.L'+name+':')
    code.extend('    '+s for s in [*body,'add rax,%d'%step,'cmp rax,r8','jb .L'+name,*finish])
    code.extend(['#ifndef _WIN32','.size '+name+',.-'+name,'#endif',''])
def ld(base,i,index='rax',dest='r11d'):
    return f'movzx {dest},BYTE PTR [{base}+{index}+{i}]'
def vec(i,base='rcx',index='rax',dest='zmm0'):
    return f'vmovdqa64 {dest},[{base}+{index}+{i}]'
def pair(variant,slots=(2,),dist=0,pad=0,rev=False):
    # Every pair changes only REX.B on the selected byte load.
    for slot in slots:
        for b in ((1,0) if rev else (0,1)):
            setup=['mov r9d,4095']
            if variant in ('reverse','steady'): setup+=['mov r10,rdx']
            body=[]
            for j in range(4):
                i=64*j
                if j==slot:
                    block={'orig':['mov r10,rdx','test rax,r9','cmovz r10,rdx'],
                           'alt':['mov r10,rdx','test rax,r9','cmovz r10,rdx'],
                           'reverse':['mov rdx,r10','test rax,r9','cmovz rdx,r10'],
                           'steady':['mov r11,rdx','test rax,r9','cmovz r11,rdx'],
                           'mov':['mov r10,rdx','test rax,r9','mov r11,rdx','nop'],
                           'or0':['mov r10,rdx','test rax,r9','or r10,0'],
                           'imul':['mov r10,rdx','test rax,r9','imul r10,r10,1'],
                           't0':['prefetcht0 [rcx+rax+256]','mov r10,rdx','test rax,r9','cmovz r10,rdx'],
                           't1':['prefetcht1 [rcx+rax+256]','mov r10,rdx','test rax,r9','cmovz r10,rdx']}[variant]
                    body+=block
                body += [ld('r10' if ((j==slot and b) or (j!=slot and variant=='reverse')) else 'rdx',i),vec(i)]
            emit(f'{variant}{slot}{b}',body,setup,pad)
pair('orig',range(4))
pair('alt',range(4),pad=576,rev=True)
for v in ('reverse','steady','mov','or0','imul','t0','t1'):
    pair(v,range(4))
emit('vector',[vec(i) for i in range(0,256,64)])
emit('plain',[f for i in range(0,256,64) for f in (ld('rdx',i),vec(i))])
emit('byteonly',[ld('rdx',i) for i in range(0,256,64)])
emit('math',['add r11,1']*11)
from more_loops import generate
generate(emit,ld,vec)
from edge_loops import edge
edge(emit,ld,vec)
# Further tests are generated before this marker.
code+=['#ifndef _WIN32','.section .note.GNU-stack,"",@progbits','#endif']
Path('loops.S').write_text('\n'.join(code)+'\n',encoding='ascii')
Path('loops.inc').write_text(''.join('K('+n+')\n' for n in names),encoding='ascii')
print('loops',len(names))

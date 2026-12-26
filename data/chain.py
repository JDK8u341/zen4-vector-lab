"""Independent sanity check on chains of identity ops. Optimized away cases
are intentionally kept as code, never compiled from high-level expressions."""
from pathlib import Path
variants={'mov':['mov r10,r10'],'lea':['lea r10,[r10]'],'lea1':['lea r10,[r10+1]'],'add':['add r10,0'],'or':['or r10,0'],'imul':['imul r10,r10,1'],'cmov':['cmovz r10,rdx'],'xor':['xor r10,r10']}
code=['.intel_syntax noprefix','.text']
for k,t in variants.items():
    name='chain'+k
    code+=['.p2align 12','.globl '+name,name+':','    mov r10,rdx','    xor eax,eax','    .p2align 6','.L'+name+':']
    code+=['    '+s for s in ['test rax,r9',*t*64,'add rax,256','cmp rax,r8','jb .L'+name,'ret']]
code+=['#ifndef _WIN32','.section .note.GNU-stack,"",@progbits','#endif']
Path('chain.S').write_text('\n'.join(code)+'\n')
Path('chain.inc').write_text(''.join('K(chain'+k+')\n' for k in variants))

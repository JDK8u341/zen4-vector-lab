.intel_syntax noprefix
.text
.p2align 12
.globl target
.type target,@function
target:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .byte 0x66,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
.Ltarget:
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ltarget
    vzeroupper
    ret
.size target,.-target
.section .note.GNU-stack,"",@progbits

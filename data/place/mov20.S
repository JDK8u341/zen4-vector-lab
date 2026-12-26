.intel_syntax noprefix
.text
.p2align 12
.globl target
.type target,@function
target:
    xor eax,eax
    mov r9d,4095
    nop
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0
.Ltarget:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ltarget
    vzeroupper
    ret
.size target,.-target
.section .note.GNU-stack,"",@progbits

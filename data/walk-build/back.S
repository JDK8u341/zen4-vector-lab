.intel_syntax noprefix
.text
.p2align 12
.globl backzbefore00
#ifndef _WIN32
.type backzbefore00,@function
#endif
backzbefore00:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzbefore00:
    sub rax,256
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    test rax,rax
    jnz .Lbackzbefore00
    vzeroupper
    ret
#ifndef _WIN32
.size backzbefore00,.-backzbefore00
#endif
.p2align 12
.globl backzbefore01
#ifndef _WIN32
.type backzbefore01,@function
#endif
backzbefore01:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzbefore01:
    sub rax,256
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    test rax,rax
    jnz .Lbackzbefore01
    vzeroupper
    ret
#ifndef _WIN32
.size backzbefore01,.-backzbefore01
#endif
.p2align 12
.globl backzbefore20
#ifndef _WIN32
.type backzbefore20,@function
#endif
backzbefore20:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzbefore20:
    sub rax,256
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    test rax,rax
    jnz .Lbackzbefore20
    vzeroupper
    ret
#ifndef _WIN32
.size backzbefore20,.-backzbefore20
#endif
.p2align 12
.globl backzbefore21
#ifndef _WIN32
.type backzbefore21,@function
#endif
backzbefore21:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzbefore21:
    sub rax,256
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    test rax,rax
    jnz .Lbackzbefore21
    vzeroupper
    ret
#ifndef _WIN32
.size backzbefore21,.-backzbefore21
#endif
.p2align 12
.globl backzafter00
#ifndef _WIN32
.type backzafter00,@function
#endif
backzafter00:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzafter00:
    sub rax,256
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackzafter00
    vzeroupper
    ret
#ifndef _WIN32
.size backzafter00,.-backzafter00
#endif
.p2align 12
.globl backzafter01
#ifndef _WIN32
.type backzafter01,@function
#endif
backzafter01:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzafter01:
    sub rax,256
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackzafter01
    vzeroupper
    ret
#ifndef _WIN32
.size backzafter01,.-backzafter01
#endif
.p2align 12
.globl backzafter20
#ifndef _WIN32
.type backzafter20,@function
#endif
backzafter20:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzafter20:
    sub rax,256
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackzafter20
    vzeroupper
    ret
#ifndef _WIN32
.size backzafter20,.-backzafter20
#endif
.p2align 12
.globl backzafter21
#ifndef _WIN32
.type backzafter21,@function
#endif
backzafter21:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackzafter21:
    sub rax,256
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackzafter21
    vzeroupper
    ret
#ifndef _WIN32
.size backzafter21,.-backzafter21
#endif
.p2align 12
.globl backbbefore00
#ifndef _WIN32
.type backbbefore00,@function
#endif
backbbefore00:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbbefore00:
    sub rax,256
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    test rax,rax
    jnz .Lbackbbefore00
    vzeroupper
    ret
#ifndef _WIN32
.size backbbefore00,.-backbbefore00
#endif
.p2align 12
.globl backbbefore01
#ifndef _WIN32
.type backbbefore01,@function
#endif
backbbefore01:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbbefore01:
    sub rax,256
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    test rax,rax
    jnz .Lbackbbefore01
    vzeroupper
    ret
#ifndef _WIN32
.size backbbefore01,.-backbbefore01
#endif
.p2align 12
.globl backbbefore20
#ifndef _WIN32
.type backbbefore20,@function
#endif
backbbefore20:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbbefore20:
    sub rax,256
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    test rax,rax
    jnz .Lbackbbefore20
    vzeroupper
    ret
#ifndef _WIN32
.size backbbefore20,.-backbbefore20
#endif
.p2align 12
.globl backbbefore21
#ifndef _WIN32
.type backbbefore21,@function
#endif
backbbefore21:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbbefore21:
    sub rax,256
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    test rax,rax
    jnz .Lbackbbefore21
    vzeroupper
    ret
#ifndef _WIN32
.size backbbefore21,.-backbbefore21
#endif
.p2align 12
.globl backbafter00
#ifndef _WIN32
.type backbafter00,@function
#endif
backbafter00:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbafter00:
    sub rax,256
    movzx r11d,BYTE PTR [rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackbafter00
    vzeroupper
    ret
#ifndef _WIN32
.size backbafter00,.-backbafter00
#endif
.p2align 12
.globl backbafter01
#ifndef _WIN32
.type backbafter01,@function
#endif
backbafter01:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbafter01:
    sub rax,256
    movzx r11d,BYTE PTR [rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackbafter01
    vzeroupper
    ret
#ifndef _WIN32
.size backbafter01,.-backbafter01
#endif
.p2align 12
.globl backbafter20
#ifndef _WIN32
.type backbafter20,@function
#endif
backbafter20:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbafter20:
    sub rax,256
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackbafter20
    vzeroupper
    ret
#ifndef _WIN32
.size backbafter20,.-backbafter20
#endif
.p2align 12
.globl backbafter21
#ifndef _WIN32
.type backbafter21,@function
#endif
backbafter21:
    mov rax,r8
    mov r9d,4095
    .p2align 6
.Lbackbafter21:
    sub rax,256
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    test rax,rax
    jnz .Lbackbafter21
    vzeroupper
    ret
#ifndef _WIN32
.size backbafter21,.-backbafter21
#endif
.p2align 12
.globl edgebbefore00
#ifndef _WIN32
.type edgebbefore00,@function
#endif
edgebbefore00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebbefore00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebbefore00
    vzeroupper
    ret
#ifndef _WIN32
.size edgebbefore00,.-edgebbefore00
#endif
.p2align 12
.globl edgebbefore01
#ifndef _WIN32
.type edgebbefore01,@function
#endif
edgebbefore01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebbefore01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebbefore01
    vzeroupper
    ret
#ifndef _WIN32
.size edgebbefore01,.-edgebbefore01
#endif
.p2align 12
.globl edgebafter00
#ifndef _WIN32
.type edgebafter00,@function
#endif
edgebafter00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebafter00:
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebafter00
    vzeroupper
    ret
#ifndef _WIN32
.size edgebafter00,.-edgebafter00
#endif
.p2align 12
.globl edgebafter01
#ifndef _WIN32
.type edgebafter01,@function
#endif
edgebafter01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebafter01:
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebafter01
    vzeroupper
    ret
#ifndef _WIN32
.size edgebafter01,.-edgebafter01
#endif
#ifndef _WIN32
.section .note.GNU-stack,"",@progbits
#endif

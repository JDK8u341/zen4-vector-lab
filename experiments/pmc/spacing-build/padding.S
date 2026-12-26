.intel_syntax noprefix
.text
.p2align 12
.globl padz1h0
#ifndef _WIN32
.type padz1h0,@function
#endif
padz1h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz1h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz1h0
    vzeroupper
    ret
#ifndef _WIN32
.size padz1h0,.-padz1h0
#endif
.p2align 12
.globl padz1h1
#ifndef _WIN32
.type padz1h1,@function
#endif
padz1h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz1h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz1h1
    vzeroupper
    ret
#ifndef _WIN32
.size padz1h1,.-padz1h1
#endif
.p2align 12
.globl padz1a0
#ifndef _WIN32
.type padz1a0,@function
#endif
padz1a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz1a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz1a0
    vzeroupper
    ret
#ifndef _WIN32
.size padz1a0,.-padz1a0
#endif
.p2align 12
.globl padz1a1
#ifndef _WIN32
.type padz1a1,@function
#endif
padz1a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz1a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz1a1
    vzeroupper
    ret
#ifndef _WIN32
.size padz1a1,.-padz1a1
#endif
.p2align 12
.globl padz2h0
#ifndef _WIN32
.type padz2h0,@function
#endif
padz2h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz2h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadz2h0
    vzeroupper
    ret
#ifndef _WIN32
.size padz2h0,.-padz2h0
#endif
.p2align 12
.globl padz2h1
#ifndef _WIN32
.type padz2h1,@function
#endif
padz2h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz2h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadz2h1
    vzeroupper
    ret
#ifndef _WIN32
.size padz2h1,.-padz2h1
#endif
.p2align 12
.globl padz2a0
#ifndef _WIN32
.type padz2a0,@function
#endif
padz2a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz2a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadz2a0
    vzeroupper
    ret
#ifndef _WIN32
.size padz2a0,.-padz2a0
#endif
.p2align 12
.globl padz2a1
#ifndef _WIN32
.type padz2a1,@function
#endif
padz2a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz2a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadz2a1
    vzeroupper
    ret
#ifndef _WIN32
.size padz2a1,.-padz2a1
#endif
.p2align 12
.globl padz3h0
#ifndef _WIN32
.type padz3h0,@function
#endif
padz3h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz3h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadz3h0
    vzeroupper
    ret
#ifndef _WIN32
.size padz3h0,.-padz3h0
#endif
.p2align 12
.globl padz3h1
#ifndef _WIN32
.type padz3h1,@function
#endif
padz3h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz3h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadz3h1
    vzeroupper
    ret
#ifndef _WIN32
.size padz3h1,.-padz3h1
#endif
.p2align 12
.globl padz3a0
#ifndef _WIN32
.type padz3a0,@function
#endif
padz3a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz3a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    lea r11,[rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadz3a0
    vzeroupper
    ret
#ifndef _WIN32
.size padz3a0,.-padz3a0
#endif
.p2align 12
.globl padz3a1
#ifndef _WIN32
.type padz3a1,@function
#endif
padz3a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz3a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    lea r11,[rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadz3a1
    vzeroupper
    ret
#ifndef _WIN32
.size padz3a1,.-padz3a1
#endif
.p2align 12
.globl padz4h0
#ifndef _WIN32
.type padz4h0,@function
#endif
padz4h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz4h0:
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz4h0
    vzeroupper
    ret
#ifndef _WIN32
.size padz4h0,.-padz4h0
#endif
.p2align 12
.globl padz4h1
#ifndef _WIN32
.type padz4h1,@function
#endif
padz4h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz4h1:
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz4h1
    vzeroupper
    ret
#ifndef _WIN32
.size padz4h1,.-padz4h1
#endif
.p2align 12
.globl padz4a0
#ifndef _WIN32
.type padz4a0,@function
#endif
padz4a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz4a0:
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz4a0
    vzeroupper
    ret
#ifndef _WIN32
.size padz4a0,.-padz4a0
#endif
.p2align 12
.globl padz4a1
#ifndef _WIN32
.type padz4a1,@function
#endif
padz4a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz4a1:
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz4a1
    vzeroupper
    ret
#ifndef _WIN32
.size padz4a1,.-padz4a1
#endif
.p2align 12
.globl padz5h0
#ifndef _WIN32
.type padz5h0,@function
#endif
padz5h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz5h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz5h0
    vzeroupper
    ret
#ifndef _WIN32
.size padz5h0,.-padz5h0
#endif
.p2align 12
.globl padz5h1
#ifndef _WIN32
.type padz5h1,@function
#endif
padz5h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz5h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz5h1
    vzeroupper
    ret
#ifndef _WIN32
.size padz5h1,.-padz5h1
#endif
.p2align 12
.globl padz5a0
#ifndef _WIN32
.type padz5a0,@function
#endif
padz5a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz5a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz5a0
    vzeroupper
    ret
#ifndef _WIN32
.size padz5a0,.-padz5a0
#endif
.p2align 12
.globl padz5a1
#ifndef _WIN32
.type padz5a1,@function
#endif
padz5a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadz5a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadz5a1
    vzeroupper
    ret
#ifndef _WIN32
.size padz5a1,.-padz5a1
#endif
.p2align 12
.globl padb1h0
#ifndef _WIN32
.type padb1h0,@function
#endif
padb1h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb1h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb1h0
    vzeroupper
    ret
#ifndef _WIN32
.size padb1h0,.-padb1h0
#endif
.p2align 12
.globl padb1h1
#ifndef _WIN32
.type padb1h1,@function
#endif
padb1h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb1h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb1h1
    vzeroupper
    ret
#ifndef _WIN32
.size padb1h1,.-padb1h1
#endif
.p2align 12
.globl padb1a0
#ifndef _WIN32
.type padb1a0,@function
#endif
padb1a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb1a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb1a0
    vzeroupper
    ret
#ifndef _WIN32
.size padb1a0,.-padb1a0
#endif
.p2align 12
.globl padb1a1
#ifndef _WIN32
.type padb1a1,@function
#endif
padb1a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb1a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb1a1
    vzeroupper
    ret
#ifndef _WIN32
.size padb1a1,.-padb1a1
#endif
.p2align 12
.globl padb2h0
#ifndef _WIN32
.type padb2h0,@function
#endif
padb2h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb2h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadb2h0
    vzeroupper
    ret
#ifndef _WIN32
.size padb2h0,.-padb2h0
#endif
.p2align 12
.globl padb2h1
#ifndef _WIN32
.type padb2h1,@function
#endif
padb2h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb2h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadb2h1
    vzeroupper
    ret
#ifndef _WIN32
.size padb2h1,.-padb2h1
#endif
.p2align 12
.globl padb2a0
#ifndef _WIN32
.type padb2a0,@function
#endif
padb2a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb2a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadb2a0
    vzeroupper
    ret
#ifndef _WIN32
.size padb2a0,.-padb2a0
#endif
.p2align 12
.globl padb2a1
#ifndef _WIN32
.type padb2a1,@function
#endif
padb2a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb2a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    add rax,256
    cmp rax,r8
    jb .Lpadb2a1
    vzeroupper
    ret
#ifndef _WIN32
.size padb2a1,.-padb2a1
#endif
.p2align 12
.globl padb3h0
#ifndef _WIN32
.type padb3h0,@function
#endif
padb3h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb3h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadb3h0
    vzeroupper
    ret
#ifndef _WIN32
.size padb3h0,.-padb3h0
#endif
.p2align 12
.globl padb3h1
#ifndef _WIN32
.type padb3h1,@function
#endif
padb3h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb3h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadb3h1
    vzeroupper
    ret
#ifndef _WIN32
.size padb3h1,.-padb3h1
#endif
.p2align 12
.globl padb3a0
#ifndef _WIN32
.type padb3a0,@function
#endif
padb3a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb3a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    lea r11,[rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadb3a0
    vzeroupper
    ret
#ifndef _WIN32
.size padb3a0,.-padb3a0
#endif
.p2align 12
.globl padb3a1
#ifndef _WIN32
.type padb3a1,@function
#endif
padb3a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb3a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    lea r11,[rcx+r8+65536]
    add rax,256
    cmp rax,r8
    jb .Lpadb3a1
    vzeroupper
    ret
#ifndef _WIN32
.size padb3a1,.-padb3a1
#endif
.p2align 12
.globl padb4h0
#ifndef _WIN32
.type padb4h0,@function
#endif
padb4h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb4h0:
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb4h0
    vzeroupper
    ret
#ifndef _WIN32
.size padb4h0,.-padb4h0
#endif
.p2align 12
.globl padb4h1
#ifndef _WIN32
.type padb4h1,@function
#endif
padb4h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb4h1:
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb4h1
    vzeroupper
    ret
#ifndef _WIN32
.size padb4h1,.-padb4h1
#endif
.p2align 12
.globl padb4a0
#ifndef _WIN32
.type padb4a0,@function
#endif
padb4a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb4a0:
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb4a0
    vzeroupper
    ret
#ifndef _WIN32
.size padb4a0,.-padb4a0
#endif
.p2align 12
.globl padb4a1
#ifndef _WIN32
.type padb4a1,@function
#endif
padb4a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb4a1:
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    lea r11,[rcx+r8+65536]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    lea r11,[rcx+r8+65536]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb4a1
    vzeroupper
    ret
#ifndef _WIN32
.size padb4a1,.-padb4a1
#endif
.p2align 12
.globl padb5h0
#ifndef _WIN32
.type padb5h0,@function
#endif
padb5h0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb5h0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb5h0
    vzeroupper
    ret
#ifndef _WIN32
.size padb5h0,.-padb5h0
#endif
.p2align 12
.globl padb5h1
#ifndef _WIN32
.type padb5h1,@function
#endif
padb5h1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb5h1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+r8+65536]
    mov r11,QWORD PTR [rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb5h1
    vzeroupper
    ret
#ifndef _WIN32
.size padb5h1,.-padb5h1
#endif
.p2align 12
.globl padb5a0
#ifndef _WIN32
.type padb5a0,@function
#endif
padb5a0:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb5a0:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb5a0
    vzeroupper
    ret
#ifndef _WIN32
.size padb5a0,.-padb5a0
#endif
.p2align 12
.globl padb5a1
#ifndef _WIN32
.type padb5a1,@function
#endif
padb5a1:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lpadb5a1:
    movzx r11d,BYTE PTR [rdx+rax+0]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    lea r11,[rcx+r8+65536]
    lea r11,[rcx+r8+65600]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpadb5a1
    vzeroupper
    ret
#ifndef _WIN32
.size padb5a1,.-padb5a1
#endif
#ifndef _WIN32
.section .note.GNU-stack,"",@progbits
#endif

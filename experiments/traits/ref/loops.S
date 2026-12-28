.intel_syntax noprefix
.text
.p2align 12
.globl orig00
#ifdef _WIN32
    .def orig00; .scl 2; .type 32; .endef
#else
.type orig00,@function
#endif
orig00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig00
    vzeroupper
    ret
#ifndef _WIN32
.size orig00,.-orig00
#endif

.p2align 12
.globl orig01
#ifdef _WIN32
    .def orig01; .scl 2; .type 32; .endef
#else
.type orig01,@function
#endif
orig01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig01
    vzeroupper
    ret
#ifndef _WIN32
.size orig01,.-orig01
#endif

.p2align 12
.globl orig10
#ifdef _WIN32
    .def orig10; .scl 2; .type 32; .endef
#else
.type orig10,@function
#endif
orig10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig10
    vzeroupper
    ret
#ifndef _WIN32
.size orig10,.-orig10
#endif

.p2align 12
.globl orig11
#ifdef _WIN32
    .def orig11; .scl 2; .type 32; .endef
#else
.type orig11,@function
#endif
orig11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig11
    vzeroupper
    ret
#ifndef _WIN32
.size orig11,.-orig11
#endif

.p2align 12
.globl orig20
#ifdef _WIN32
    .def orig20; .scl 2; .type 32; .endef
#else
.type orig20,@function
#endif
orig20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig20
    vzeroupper
    ret
#ifndef _WIN32
.size orig20,.-orig20
#endif

.p2align 12
.globl orig21
#ifdef _WIN32
    .def orig21; .scl 2; .type 32; .endef
#else
.type orig21,@function
#endif
orig21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig21
    vzeroupper
    ret
#ifndef _WIN32
.size orig21,.-orig21
#endif

.p2align 12
.globl orig30
#ifdef _WIN32
    .def orig30; .scl 2; .type 32; .endef
#else
.type orig30,@function
#endif
orig30:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig30
    vzeroupper
    ret
#ifndef _WIN32
.size orig30,.-orig30
#endif

.p2align 12
.globl orig31
#ifdef _WIN32
    .def orig31; .scl 2; .type 32; .endef
#else
.type orig31,@function
#endif
orig31:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lorig31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lorig31
    vzeroupper
    ret
#ifndef _WIN32
.size orig31,.-orig31
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt01
#ifdef _WIN32
    .def alt01; .scl 2; .type 32; .endef
#else
.type alt01,@function
#endif
alt01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt01
    vzeroupper
    ret
#ifndef _WIN32
.size alt01,.-alt01
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt00
#ifdef _WIN32
    .def alt00; .scl 2; .type 32; .endef
#else
.type alt00,@function
#endif
alt00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt00
    vzeroupper
    ret
#ifndef _WIN32
.size alt00,.-alt00
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt11
#ifdef _WIN32
    .def alt11; .scl 2; .type 32; .endef
#else
.type alt11,@function
#endif
alt11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt11
    vzeroupper
    ret
#ifndef _WIN32
.size alt11,.-alt11
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt10
#ifdef _WIN32
    .def alt10; .scl 2; .type 32; .endef
#else
.type alt10,@function
#endif
alt10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt10
    vzeroupper
    ret
#ifndef _WIN32
.size alt10,.-alt10
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt21
#ifdef _WIN32
    .def alt21; .scl 2; .type 32; .endef
#else
.type alt21,@function
#endif
alt21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt21
    vzeroupper
    ret
#ifndef _WIN32
.size alt21,.-alt21
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt20
#ifdef _WIN32
    .def alt20; .scl 2; .type 32; .endef
#else
.type alt20,@function
#endif
alt20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt20
    vzeroupper
    ret
#ifndef _WIN32
.size alt20,.-alt20
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt31
#ifdef _WIN32
    .def alt31; .scl 2; .type 32; .endef
#else
.type alt31,@function
#endif
alt31:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt31
    vzeroupper
    ret
#ifndef _WIN32
.size alt31,.-alt31
#endif

.p2align 12
    .fill 576,1,0x90
.globl alt30
#ifdef _WIN32
    .def alt30; .scl 2; .type 32; .endef
#else
.type alt30,@function
#endif
alt30:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lalt30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lalt30
    vzeroupper
    ret
#ifndef _WIN32
.size alt30,.-alt30
#endif

.p2align 12
.globl reverse00
#ifdef _WIN32
    .def reverse00; .scl 2; .type 32; .endef
#else
.type reverse00,@function
#endif
reverse00:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse00:
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse00
    vzeroupper
    ret
#ifndef _WIN32
.size reverse00,.-reverse00
#endif

.p2align 12
.globl reverse01
#ifdef _WIN32
    .def reverse01; .scl 2; .type 32; .endef
#else
.type reverse01,@function
#endif
reverse01:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse01:
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse01
    vzeroupper
    ret
#ifndef _WIN32
.size reverse01,.-reverse01
#endif

.p2align 12
.globl reverse10
#ifdef _WIN32
    .def reverse10; .scl 2; .type 32; .endef
#else
.type reverse10,@function
#endif
reverse10:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse10:
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse10
    vzeroupper
    ret
#ifndef _WIN32
.size reverse10,.-reverse10
#endif

.p2align 12
.globl reverse11
#ifdef _WIN32
    .def reverse11; .scl 2; .type 32; .endef
#else
.type reverse11,@function
#endif
reverse11:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse11:
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse11
    vzeroupper
    ret
#ifndef _WIN32
.size reverse11,.-reverse11
#endif

.p2align 12
.globl reverse20
#ifdef _WIN32
    .def reverse20; .scl 2; .type 32; .endef
#else
.type reverse20,@function
#endif
reverse20:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse20:
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse20
    vzeroupper
    ret
#ifndef _WIN32
.size reverse20,.-reverse20
#endif

.p2align 12
.globl reverse21
#ifdef _WIN32
    .def reverse21; .scl 2; .type 32; .endef
#else
.type reverse21,@function
#endif
reverse21:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse21:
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
    jb .Lreverse21
    vzeroupper
    ret
#ifndef _WIN32
.size reverse21,.-reverse21
#endif

.p2align 12
.globl reverse30
#ifdef _WIN32
    .def reverse30; .scl 2; .type 32; .endef
#else
.type reverse30,@function
#endif
reverse30:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse30:
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse30
    vzeroupper
    ret
#ifndef _WIN32
.size reverse30,.-reverse30
#endif

.p2align 12
.globl reverse31
#ifdef _WIN32
    .def reverse31; .scl 2; .type 32; .endef
#else
.type reverse31,@function
#endif
reverse31:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lreverse31:
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov rdx,r10
    test rax,r9
    cmovz rdx,r10
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lreverse31
    vzeroupper
    ret
#ifndef _WIN32
.size reverse31,.-reverse31
#endif

.p2align 12
.globl steady00
#ifdef _WIN32
    .def steady00; .scl 2; .type 32; .endef
#else
.type steady00,@function
#endif
steady00:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady00:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady00
    vzeroupper
    ret
#ifndef _WIN32
.size steady00,.-steady00
#endif

.p2align 12
.globl steady01
#ifdef _WIN32
    .def steady01; .scl 2; .type 32; .endef
#else
.type steady01,@function
#endif
steady01:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady01:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady01
    vzeroupper
    ret
#ifndef _WIN32
.size steady01,.-steady01
#endif

.p2align 12
.globl steady10
#ifdef _WIN32
    .def steady10; .scl 2; .type 32; .endef
#else
.type steady10,@function
#endif
steady10:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady10
    vzeroupper
    ret
#ifndef _WIN32
.size steady10,.-steady10
#endif

.p2align 12
.globl steady11
#ifdef _WIN32
    .def steady11; .scl 2; .type 32; .endef
#else
.type steady11,@function
#endif
steady11:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady11
    vzeroupper
    ret
#ifndef _WIN32
.size steady11,.-steady11
#endif

.p2align 12
.globl steady20
#ifdef _WIN32
    .def steady20; .scl 2; .type 32; .endef
#else
.type steady20,@function
#endif
steady20:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady20
    vzeroupper
    ret
#ifndef _WIN32
.size steady20,.-steady20
#endif

.p2align 12
.globl steady21
#ifdef _WIN32
    .def steady21; .scl 2; .type 32; .endef
#else
.type steady21,@function
#endif
steady21:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady21
    vzeroupper
    ret
#ifndef _WIN32
.size steady21,.-steady21
#endif

.p2align 12
.globl steady30
#ifdef _WIN32
    .def steady30; .scl 2; .type 32; .endef
#else
.type steady30,@function
#endif
steady30:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady30
    vzeroupper
    ret
#ifndef _WIN32
.size steady30,.-steady30
#endif

.p2align 12
.globl steady31
#ifdef _WIN32
    .def steady31; .scl 2; .type 32; .endef
#else
.type steady31,@function
#endif
steady31:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lsteady31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lsteady31
    vzeroupper
    ret
#ifndef _WIN32
.size steady31,.-steady31
#endif

.p2align 12
.globl mov00
#ifdef _WIN32
    .def mov00; .scl 2; .type 32; .endef
#else
.type mov00,@function
#endif
mov00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov00:
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov00
    vzeroupper
    ret
#ifndef _WIN32
.size mov00,.-mov00
#endif

.p2align 12
.globl mov01
#ifdef _WIN32
    .def mov01; .scl 2; .type 32; .endef
#else
.type mov01,@function
#endif
mov01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov01:
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov01
    vzeroupper
    ret
#ifndef _WIN32
.size mov01,.-mov01
#endif

.p2align 12
.globl mov10
#ifdef _WIN32
    .def mov10; .scl 2; .type 32; .endef
#else
.type mov10,@function
#endif
mov10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov10
    vzeroupper
    ret
#ifndef _WIN32
.size mov10,.-mov10
#endif

.p2align 12
.globl mov11
#ifdef _WIN32
    .def mov11; .scl 2; .type 32; .endef
#else
.type mov11,@function
#endif
mov11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov11
    vzeroupper
    ret
#ifndef _WIN32
.size mov11,.-mov11
#endif

.p2align 12
.globl mov20
#ifdef _WIN32
    .def mov20; .scl 2; .type 32; .endef
#else
.type mov20,@function
#endif
mov20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov20:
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
    jb .Lmov20
    vzeroupper
    ret
#ifndef _WIN32
.size mov20,.-mov20
#endif

.p2align 12
.globl mov21
#ifdef _WIN32
    .def mov21; .scl 2; .type 32; .endef
#else
.type mov21,@function
#endif
mov21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov21
    vzeroupper
    ret
#ifndef _WIN32
.size mov21,.-mov21
#endif

.p2align 12
.globl mov30
#ifdef _WIN32
    .def mov30; .scl 2; .type 32; .endef
#else
.type mov30,@function
#endif
mov30:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov30
    vzeroupper
    ret
#ifndef _WIN32
.size mov30,.-mov30
#endif

.p2align 12
.globl mov31
#ifdef _WIN32
    .def mov31; .scl 2; .type 32; .endef
#else
.type mov31,@function
#endif
mov31:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmov31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    mov r11,rdx
    nop
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmov31
    vzeroupper
    ret
#ifndef _WIN32
.size mov31,.-mov31
#endif

.p2align 12
.globl or000
#ifdef _WIN32
    .def or000; .scl 2; .type 32; .endef
#else
.type or000,@function
#endif
or000:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor000:
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor000
    vzeroupper
    ret
#ifndef _WIN32
.size or000,.-or000
#endif

.p2align 12
.globl or001
#ifdef _WIN32
    .def or001; .scl 2; .type 32; .endef
#else
.type or001,@function
#endif
or001:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor001:
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor001
    vzeroupper
    ret
#ifndef _WIN32
.size or001,.-or001
#endif

.p2align 12
.globl or010
#ifdef _WIN32
    .def or010; .scl 2; .type 32; .endef
#else
.type or010,@function
#endif
or010:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor010:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor010
    vzeroupper
    ret
#ifndef _WIN32
.size or010,.-or010
#endif

.p2align 12
.globl or011
#ifdef _WIN32
    .def or011; .scl 2; .type 32; .endef
#else
.type or011,@function
#endif
or011:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor011:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor011
    vzeroupper
    ret
#ifndef _WIN32
.size or011,.-or011
#endif

.p2align 12
.globl or020
#ifdef _WIN32
    .def or020; .scl 2; .type 32; .endef
#else
.type or020,@function
#endif
or020:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor020:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor020
    vzeroupper
    ret
#ifndef _WIN32
.size or020,.-or020
#endif

.p2align 12
.globl or021
#ifdef _WIN32
    .def or021; .scl 2; .type 32; .endef
#else
.type or021,@function
#endif
or021:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor021:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor021
    vzeroupper
    ret
#ifndef _WIN32
.size or021,.-or021
#endif

.p2align 12
.globl or030
#ifdef _WIN32
    .def or030; .scl 2; .type 32; .endef
#else
.type or030,@function
#endif
or030:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor030:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor030
    vzeroupper
    ret
#ifndef _WIN32
.size or030,.-or030
#endif

.p2align 12
.globl or031
#ifdef _WIN32
    .def or031; .scl 2; .type 32; .endef
#else
.type or031,@function
#endif
or031:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lor031:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    or r10,0
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lor031
    vzeroupper
    ret
#ifndef _WIN32
.size or031,.-or031
#endif

.p2align 12
.globl imul00
#ifdef _WIN32
    .def imul00; .scl 2; .type 32; .endef
#else
.type imul00,@function
#endif
imul00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul00:
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul00
    vzeroupper
    ret
#ifndef _WIN32
.size imul00,.-imul00
#endif

.p2align 12
.globl imul01
#ifdef _WIN32
    .def imul01; .scl 2; .type 32; .endef
#else
.type imul01,@function
#endif
imul01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul01:
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul01
    vzeroupper
    ret
#ifndef _WIN32
.size imul01,.-imul01
#endif

.p2align 12
.globl imul10
#ifdef _WIN32
    .def imul10; .scl 2; .type 32; .endef
#else
.type imul10,@function
#endif
imul10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul10
    vzeroupper
    ret
#ifndef _WIN32
.size imul10,.-imul10
#endif

.p2align 12
.globl imul11
#ifdef _WIN32
    .def imul11; .scl 2; .type 32; .endef
#else
.type imul11,@function
#endif
imul11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul11
    vzeroupper
    ret
#ifndef _WIN32
.size imul11,.-imul11
#endif

.p2align 12
.globl imul20
#ifdef _WIN32
    .def imul20; .scl 2; .type 32; .endef
#else
.type imul20,@function
#endif
imul20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul20
    vzeroupper
    ret
#ifndef _WIN32
.size imul20,.-imul20
#endif

.p2align 12
.globl imul21
#ifdef _WIN32
    .def imul21; .scl 2; .type 32; .endef
#else
.type imul21,@function
#endif
imul21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul21
    vzeroupper
    ret
#ifndef _WIN32
.size imul21,.-imul21
#endif

.p2align 12
.globl imul30
#ifdef _WIN32
    .def imul30; .scl 2; .type 32; .endef
#else
.type imul30,@function
#endif
imul30:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul30
    vzeroupper
    ret
#ifndef _WIN32
.size imul30,.-imul30
#endif

.p2align 12
.globl imul31
#ifdef _WIN32
    .def imul31; .scl 2; .type 32; .endef
#else
.type imul31,@function
#endif
imul31:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Limul31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Limul31
    vzeroupper
    ret
#ifndef _WIN32
.size imul31,.-imul31
#endif

.p2align 12
.globl t000
#ifdef _WIN32
    .def t000; .scl 2; .type 32; .endef
#else
.type t000,@function
#endif
t000:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt000:
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt000
    vzeroupper
    ret
#ifndef _WIN32
.size t000,.-t000
#endif

.p2align 12
.globl t001
#ifdef _WIN32
    .def t001; .scl 2; .type 32; .endef
#else
.type t001,@function
#endif
t001:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt001:
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt001
    vzeroupper
    ret
#ifndef _WIN32
.size t001,.-t001
#endif

.p2align 12
.globl t010
#ifdef _WIN32
    .def t010; .scl 2; .type 32; .endef
#else
.type t010,@function
#endif
t010:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt010:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt010
    vzeroupper
    ret
#ifndef _WIN32
.size t010,.-t010
#endif

.p2align 12
.globl t011
#ifdef _WIN32
    .def t011; .scl 2; .type 32; .endef
#else
.type t011,@function
#endif
t011:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt011:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt011
    vzeroupper
    ret
#ifndef _WIN32
.size t011,.-t011
#endif

.p2align 12
.globl t020
#ifdef _WIN32
    .def t020; .scl 2; .type 32; .endef
#else
.type t020,@function
#endif
t020:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt020:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt020
    vzeroupper
    ret
#ifndef _WIN32
.size t020,.-t020
#endif

.p2align 12
.globl t021
#ifdef _WIN32
    .def t021; .scl 2; .type 32; .endef
#else
.type t021,@function
#endif
t021:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt021:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt021
    vzeroupper
    ret
#ifndef _WIN32
.size t021,.-t021
#endif

.p2align 12
.globl t030
#ifdef _WIN32
    .def t030; .scl 2; .type 32; .endef
#else
.type t030,@function
#endif
t030:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt030:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt030
    vzeroupper
    ret
#ifndef _WIN32
.size t030,.-t030
#endif

.p2align 12
.globl t031
#ifdef _WIN32
    .def t031; .scl 2; .type 32; .endef
#else
.type t031,@function
#endif
t031:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt031:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht0 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt031
    vzeroupper
    ret
#ifndef _WIN32
.size t031,.-t031
#endif

.p2align 12
.globl t100
#ifdef _WIN32
    .def t100; .scl 2; .type 32; .endef
#else
.type t100,@function
#endif
t100:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt100:
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt100
    vzeroupper
    ret
#ifndef _WIN32
.size t100,.-t100
#endif

.p2align 12
.globl t101
#ifdef _WIN32
    .def t101; .scl 2; .type 32; .endef
#else
.type t101,@function
#endif
t101:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt101:
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt101
    vzeroupper
    ret
#ifndef _WIN32
.size t101,.-t101
#endif

.p2align 12
.globl t110
#ifdef _WIN32
    .def t110; .scl 2; .type 32; .endef
#else
.type t110,@function
#endif
t110:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt110:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt110
    vzeroupper
    ret
#ifndef _WIN32
.size t110,.-t110
#endif

.p2align 12
.globl t111
#ifdef _WIN32
    .def t111; .scl 2; .type 32; .endef
#else
.type t111,@function
#endif
t111:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt111:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt111
    vzeroupper
    ret
#ifndef _WIN32
.size t111,.-t111
#endif

.p2align 12
.globl t120
#ifdef _WIN32
    .def t120; .scl 2; .type 32; .endef
#else
.type t120,@function
#endif
t120:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt120:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt120
    vzeroupper
    ret
#ifndef _WIN32
.size t120,.-t120
#endif

.p2align 12
.globl t121
#ifdef _WIN32
    .def t121; .scl 2; .type 32; .endef
#else
.type t121,@function
#endif
t121:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt121:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt121
    vzeroupper
    ret
#ifndef _WIN32
.size t121,.-t121
#endif

.p2align 12
.globl t130
#ifdef _WIN32
    .def t130; .scl 2; .type 32; .endef
#else
.type t130,@function
#endif
t130:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt130:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt130
    vzeroupper
    ret
#ifndef _WIN32
.size t130,.-t130
#endif

.p2align 12
.globl t131
#ifdef _WIN32
    .def t131; .scl 2; .type 32; .endef
#else
.type t131,@function
#endif
t131:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lt131:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht1 [rcx+rax+256]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lt131
    vzeroupper
    ret
#ifndef _WIN32
.size t131,.-t131
#endif

.p2align 12
.globl vector
#ifdef _WIN32
    .def vector; .scl 2; .type 32; .endef
#else
.type vector,@function
#endif
vector:
    xor eax,eax
    .p2align 6
.Lvector:
    vmovdqa64 zmm0,[rcx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lvector
    vzeroupper
    ret
#ifndef _WIN32
.size vector,.-vector
#endif

.p2align 12
.globl plain
#ifdef _WIN32
    .def plain; .scl 2; .type 32; .endef
#else
.type plain,@function
#endif
plain:
    xor eax,eax
    .p2align 6
.Lplain:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lplain
    vzeroupper
    ret
#ifndef _WIN32
.size plain,.-plain
#endif

.p2align 12
.globl byteonly
#ifdef _WIN32
    .def byteonly; .scl 2; .type 32; .endef
#else
.type byteonly,@function
#endif
byteonly:
    xor eax,eax
    .p2align 6
.Lbyteonly:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lbyteonly
    vzeroupper
    ret
#ifndef _WIN32
.size byteonly,.-byteonly
#endif

.p2align 12
.globl math
#ifdef _WIN32
    .def math; .scl 2; .type 32; .endef
#else
.type math,@function
#endif
math:
    xor eax,eax
    .p2align 6
.Lmath:
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add r11,1
    add rax,256
    cmp rax,r8
    jb .Lmath
    vzeroupper
    ret
#ifndef _WIN32
.size math,.-math
#endif

.p2align 12
.globl permB0123
#ifdef _WIN32
    .def permB0123; .scl 2; .type 32; .endef
#else
.type permB0123,@function
#endif
permB0123:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB0123:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB0123
    vzeroupper
    ret
#ifndef _WIN32
.size permB0123,.-permB0123
#endif

.p2align 12
.globl permZ0123
#ifdef _WIN32
    .def permZ0123; .scl 2; .type 32; .endef
#else
.type permZ0123,@function
#endif
permZ0123:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ0123:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermZ0123
    vzeroupper
    ret
#ifndef _WIN32
.size permZ0123,.-permZ0123
#endif

.p2align 12
.globl permP0123
#ifdef _WIN32
    .def permP0123; .scl 2; .type 32; .endef
#else
.type permP0123,@function
#endif
permP0123:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP0123:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermP0123
    vzeroupper
    ret
#ifndef _WIN32
.size permP0123,.-permP0123
#endif

.p2align 12
.globl permB0132
#ifdef _WIN32
    .def permB0132; .scl 2; .type 32; .endef
#else
.type permB0132,@function
#endif
permB0132:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB0132:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB0132
    vzeroupper
    ret
#ifndef _WIN32
.size permB0132,.-permB0132
#endif

.p2align 12
.globl permZ0132
#ifdef _WIN32
    .def permZ0132; .scl 2; .type 32; .endef
#else
.type permZ0132,@function
#endif
permZ0132:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ0132:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermZ0132
    vzeroupper
    ret
#ifndef _WIN32
.size permZ0132,.-permZ0132
#endif

.p2align 12
.globl permP0132
#ifdef _WIN32
    .def permP0132; .scl 2; .type 32; .endef
#else
.type permP0132,@function
#endif
permP0132:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP0132:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermP0132
    vzeroupper
    ret
#ifndef _WIN32
.size permP0132,.-permP0132
#endif

.p2align 12
.globl permB0213
#ifdef _WIN32
    .def permB0213; .scl 2; .type 32; .endef
#else
.type permB0213,@function
#endif
permB0213:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB0213:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB0213
    vzeroupper
    ret
#ifndef _WIN32
.size permB0213,.-permB0213
#endif

.p2align 12
.globl permZ0213
#ifdef _WIN32
    .def permZ0213; .scl 2; .type 32; .endef
#else
.type permZ0213,@function
#endif
permZ0213:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ0213:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermZ0213
    vzeroupper
    ret
#ifndef _WIN32
.size permZ0213,.-permZ0213
#endif

.p2align 12
.globl permP0213
#ifdef _WIN32
    .def permP0213; .scl 2; .type 32; .endef
#else
.type permP0213,@function
#endif
permP0213:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP0213:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermP0213
    vzeroupper
    ret
#ifndef _WIN32
.size permP0213,.-permP0213
#endif

.p2align 12
.globl permB0231
#ifdef _WIN32
    .def permB0231; .scl 2; .type 32; .endef
#else
.type permB0231,@function
#endif
permB0231:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB0231:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB0231
    vzeroupper
    ret
#ifndef _WIN32
.size permB0231,.-permB0231
#endif

.p2align 12
.globl permZ0231
#ifdef _WIN32
    .def permZ0231; .scl 2; .type 32; .endef
#else
.type permZ0231,@function
#endif
permZ0231:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ0231:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermZ0231
    vzeroupper
    ret
#ifndef _WIN32
.size permZ0231,.-permZ0231
#endif

.p2align 12
.globl permP0231
#ifdef _WIN32
    .def permP0231; .scl 2; .type 32; .endef
#else
.type permP0231,@function
#endif
permP0231:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP0231:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermP0231
    vzeroupper
    ret
#ifndef _WIN32
.size permP0231,.-permP0231
#endif

.p2align 12
.globl permB0312
#ifdef _WIN32
    .def permB0312; .scl 2; .type 32; .endef
#else
.type permB0312,@function
#endif
permB0312:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB0312:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB0312
    vzeroupper
    ret
#ifndef _WIN32
.size permB0312,.-permB0312
#endif

.p2align 12
.globl permZ0312
#ifdef _WIN32
    .def permZ0312; .scl 2; .type 32; .endef
#else
.type permZ0312,@function
#endif
permZ0312:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ0312:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermZ0312
    vzeroupper
    ret
#ifndef _WIN32
.size permZ0312,.-permZ0312
#endif

.p2align 12
.globl permP0312
#ifdef _WIN32
    .def permP0312; .scl 2; .type 32; .endef
#else
.type permP0312,@function
#endif
permP0312:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP0312:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermP0312
    vzeroupper
    ret
#ifndef _WIN32
.size permP0312,.-permP0312
#endif

.p2align 12
.globl permB0321
#ifdef _WIN32
    .def permB0321; .scl 2; .type 32; .endef
#else
.type permB0321,@function
#endif
permB0321:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB0321:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB0321
    vzeroupper
    ret
#ifndef _WIN32
.size permB0321,.-permB0321
#endif

.p2align 12
.globl permZ0321
#ifdef _WIN32
    .def permZ0321; .scl 2; .type 32; .endef
#else
.type permZ0321,@function
#endif
permZ0321:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ0321:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermZ0321
    vzeroupper
    ret
#ifndef _WIN32
.size permZ0321,.-permZ0321
#endif

.p2align 12
.globl permP0321
#ifdef _WIN32
    .def permP0321; .scl 2; .type 32; .endef
#else
.type permP0321,@function
#endif
permP0321:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP0321:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermP0321
    vzeroupper
    ret
#ifndef _WIN32
.size permP0321,.-permP0321
#endif

.p2align 12
.globl permB1023
#ifdef _WIN32
    .def permB1023; .scl 2; .type 32; .endef
#else
.type permB1023,@function
#endif
permB1023:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB1023:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB1023
    vzeroupper
    ret
#ifndef _WIN32
.size permB1023,.-permB1023
#endif

.p2align 12
.globl permZ1023
#ifdef _WIN32
    .def permZ1023; .scl 2; .type 32; .endef
#else
.type permZ1023,@function
#endif
permZ1023:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ1023:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermZ1023
    vzeroupper
    ret
#ifndef _WIN32
.size permZ1023,.-permZ1023
#endif

.p2align 12
.globl permP1023
#ifdef _WIN32
    .def permP1023; .scl 2; .type 32; .endef
#else
.type permP1023,@function
#endif
permP1023:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP1023:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermP1023
    vzeroupper
    ret
#ifndef _WIN32
.size permP1023,.-permP1023
#endif

.p2align 12
.globl permB1032
#ifdef _WIN32
    .def permB1032; .scl 2; .type 32; .endef
#else
.type permB1032,@function
#endif
permB1032:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB1032:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB1032
    vzeroupper
    ret
#ifndef _WIN32
.size permB1032,.-permB1032
#endif

.p2align 12
.globl permZ1032
#ifdef _WIN32
    .def permZ1032; .scl 2; .type 32; .endef
#else
.type permZ1032,@function
#endif
permZ1032:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ1032:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermZ1032
    vzeroupper
    ret
#ifndef _WIN32
.size permZ1032,.-permZ1032
#endif

.p2align 12
.globl permP1032
#ifdef _WIN32
    .def permP1032; .scl 2; .type 32; .endef
#else
.type permP1032,@function
#endif
permP1032:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP1032:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermP1032
    vzeroupper
    ret
#ifndef _WIN32
.size permP1032,.-permP1032
#endif

.p2align 12
.globl permB1203
#ifdef _WIN32
    .def permB1203; .scl 2; .type 32; .endef
#else
.type permB1203,@function
#endif
permB1203:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB1203:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB1203
    vzeroupper
    ret
#ifndef _WIN32
.size permB1203,.-permB1203
#endif

.p2align 12
.globl permZ1203
#ifdef _WIN32
    .def permZ1203; .scl 2; .type 32; .endef
#else
.type permZ1203,@function
#endif
permZ1203:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ1203:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermZ1203
    vzeroupper
    ret
#ifndef _WIN32
.size permZ1203,.-permZ1203
#endif

.p2align 12
.globl permP1203
#ifdef _WIN32
    .def permP1203; .scl 2; .type 32; .endef
#else
.type permP1203,@function
#endif
permP1203:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP1203:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermP1203
    vzeroupper
    ret
#ifndef _WIN32
.size permP1203,.-permP1203
#endif

.p2align 12
.globl permB1230
#ifdef _WIN32
    .def permB1230; .scl 2; .type 32; .endef
#else
.type permB1230,@function
#endif
permB1230:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB1230:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB1230
    vzeroupper
    ret
#ifndef _WIN32
.size permB1230,.-permB1230
#endif

.p2align 12
.globl permZ1230
#ifdef _WIN32
    .def permZ1230; .scl 2; .type 32; .endef
#else
.type permZ1230,@function
#endif
permZ1230:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ1230:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermZ1230
    vzeroupper
    ret
#ifndef _WIN32
.size permZ1230,.-permZ1230
#endif

.p2align 12
.globl permP1230
#ifdef _WIN32
    .def permP1230; .scl 2; .type 32; .endef
#else
.type permP1230,@function
#endif
permP1230:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP1230:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermP1230
    vzeroupper
    ret
#ifndef _WIN32
.size permP1230,.-permP1230
#endif

.p2align 12
.globl permB1302
#ifdef _WIN32
    .def permB1302; .scl 2; .type 32; .endef
#else
.type permB1302,@function
#endif
permB1302:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB1302:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB1302
    vzeroupper
    ret
#ifndef _WIN32
.size permB1302,.-permB1302
#endif

.p2align 12
.globl permZ1302
#ifdef _WIN32
    .def permZ1302; .scl 2; .type 32; .endef
#else
.type permZ1302,@function
#endif
permZ1302:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ1302:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermZ1302
    vzeroupper
    ret
#ifndef _WIN32
.size permZ1302,.-permZ1302
#endif

.p2align 12
.globl permP1302
#ifdef _WIN32
    .def permP1302; .scl 2; .type 32; .endef
#else
.type permP1302,@function
#endif
permP1302:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP1302:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermP1302
    vzeroupper
    ret
#ifndef _WIN32
.size permP1302,.-permP1302
#endif

.p2align 12
.globl permB1320
#ifdef _WIN32
    .def permB1320; .scl 2; .type 32; .endef
#else
.type permB1320,@function
#endif
permB1320:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB1320:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB1320
    vzeroupper
    ret
#ifndef _WIN32
.size permB1320,.-permB1320
#endif

.p2align 12
.globl permZ1320
#ifdef _WIN32
    .def permZ1320; .scl 2; .type 32; .endef
#else
.type permZ1320,@function
#endif
permZ1320:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ1320:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermZ1320
    vzeroupper
    ret
#ifndef _WIN32
.size permZ1320,.-permZ1320
#endif

.p2align 12
.globl permP1320
#ifdef _WIN32
    .def permP1320; .scl 2; .type 32; .endef
#else
.type permP1320,@function
#endif
permP1320:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP1320:
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermP1320
    vzeroupper
    ret
#ifndef _WIN32
.size permP1320,.-permP1320
#endif

.p2align 12
.globl permB2013
#ifdef _WIN32
    .def permB2013; .scl 2; .type 32; .endef
#else
.type permB2013,@function
#endif
permB2013:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB2013:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB2013
    vzeroupper
    ret
#ifndef _WIN32
.size permB2013,.-permB2013
#endif

.p2align 12
.globl permZ2013
#ifdef _WIN32
    .def permZ2013; .scl 2; .type 32; .endef
#else
.type permZ2013,@function
#endif
permZ2013:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ2013:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermZ2013
    vzeroupper
    ret
#ifndef _WIN32
.size permZ2013,.-permZ2013
#endif

.p2align 12
.globl permP2013
#ifdef _WIN32
    .def permP2013; .scl 2; .type 32; .endef
#else
.type permP2013,@function
#endif
permP2013:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP2013:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermP2013
    vzeroupper
    ret
#ifndef _WIN32
.size permP2013,.-permP2013
#endif

.p2align 12
.globl permB2031
#ifdef _WIN32
    .def permB2031; .scl 2; .type 32; .endef
#else
.type permB2031,@function
#endif
permB2031:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB2031:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB2031
    vzeroupper
    ret
#ifndef _WIN32
.size permB2031,.-permB2031
#endif

.p2align 12
.globl permZ2031
#ifdef _WIN32
    .def permZ2031; .scl 2; .type 32; .endef
#else
.type permZ2031,@function
#endif
permZ2031:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ2031:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermZ2031
    vzeroupper
    ret
#ifndef _WIN32
.size permZ2031,.-permZ2031
#endif

.p2align 12
.globl permP2031
#ifdef _WIN32
    .def permP2031; .scl 2; .type 32; .endef
#else
.type permP2031,@function
#endif
permP2031:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP2031:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermP2031
    vzeroupper
    ret
#ifndef _WIN32
.size permP2031,.-permP2031
#endif

.p2align 12
.globl permB2103
#ifdef _WIN32
    .def permB2103; .scl 2; .type 32; .endef
#else
.type permB2103,@function
#endif
permB2103:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB2103:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB2103
    vzeroupper
    ret
#ifndef _WIN32
.size permB2103,.-permB2103
#endif

.p2align 12
.globl permZ2103
#ifdef _WIN32
    .def permZ2103; .scl 2; .type 32; .endef
#else
.type permZ2103,@function
#endif
permZ2103:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ2103:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermZ2103
    vzeroupper
    ret
#ifndef _WIN32
.size permZ2103,.-permZ2103
#endif

.p2align 12
.globl permP2103
#ifdef _WIN32
    .def permP2103; .scl 2; .type 32; .endef
#else
.type permP2103,@function
#endif
permP2103:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP2103:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermP2103
    vzeroupper
    ret
#ifndef _WIN32
.size permP2103,.-permP2103
#endif

.p2align 12
.globl permB2130
#ifdef _WIN32
    .def permB2130; .scl 2; .type 32; .endef
#else
.type permB2130,@function
#endif
permB2130:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB2130:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB2130
    vzeroupper
    ret
#ifndef _WIN32
.size permB2130,.-permB2130
#endif

.p2align 12
.globl permZ2130
#ifdef _WIN32
    .def permZ2130; .scl 2; .type 32; .endef
#else
.type permZ2130,@function
#endif
permZ2130:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ2130:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermZ2130
    vzeroupper
    ret
#ifndef _WIN32
.size permZ2130,.-permZ2130
#endif

.p2align 12
.globl permP2130
#ifdef _WIN32
    .def permP2130; .scl 2; .type 32; .endef
#else
.type permP2130,@function
#endif
permP2130:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP2130:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermP2130
    vzeroupper
    ret
#ifndef _WIN32
.size permP2130,.-permP2130
#endif

.p2align 12
.globl permB2301
#ifdef _WIN32
    .def permB2301; .scl 2; .type 32; .endef
#else
.type permB2301,@function
#endif
permB2301:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB2301:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB2301
    vzeroupper
    ret
#ifndef _WIN32
.size permB2301,.-permB2301
#endif

.p2align 12
.globl permZ2301
#ifdef _WIN32
    .def permZ2301; .scl 2; .type 32; .endef
#else
.type permZ2301,@function
#endif
permZ2301:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ2301:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermZ2301
    vzeroupper
    ret
#ifndef _WIN32
.size permZ2301,.-permZ2301
#endif

.p2align 12
.globl permP2301
#ifdef _WIN32
    .def permP2301; .scl 2; .type 32; .endef
#else
.type permP2301,@function
#endif
permP2301:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP2301:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermP2301
    vzeroupper
    ret
#ifndef _WIN32
.size permP2301,.-permP2301
#endif

.p2align 12
.globl permB2310
#ifdef _WIN32
    .def permB2310; .scl 2; .type 32; .endef
#else
.type permB2310,@function
#endif
permB2310:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB2310:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB2310
    vzeroupper
    ret
#ifndef _WIN32
.size permB2310,.-permB2310
#endif

.p2align 12
.globl permZ2310
#ifdef _WIN32
    .def permZ2310; .scl 2; .type 32; .endef
#else
.type permZ2310,@function
#endif
permZ2310:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ2310:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermZ2310
    vzeroupper
    ret
#ifndef _WIN32
.size permZ2310,.-permZ2310
#endif

.p2align 12
.globl permP2310
#ifdef _WIN32
    .def permP2310; .scl 2; .type 32; .endef
#else
.type permP2310,@function
#endif
permP2310:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP2310:
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermP2310
    vzeroupper
    ret
#ifndef _WIN32
.size permP2310,.-permP2310
#endif

.p2align 12
.globl permB3012
#ifdef _WIN32
    .def permB3012; .scl 2; .type 32; .endef
#else
.type permB3012,@function
#endif
permB3012:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB3012:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB3012
    vzeroupper
    ret
#ifndef _WIN32
.size permB3012,.-permB3012
#endif

.p2align 12
.globl permZ3012
#ifdef _WIN32
    .def permZ3012; .scl 2; .type 32; .endef
#else
.type permZ3012,@function
#endif
permZ3012:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ3012:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermZ3012
    vzeroupper
    ret
#ifndef _WIN32
.size permZ3012,.-permZ3012
#endif

.p2align 12
.globl permP3012
#ifdef _WIN32
    .def permP3012; .scl 2; .type 32; .endef
#else
.type permP3012,@function
#endif
permP3012:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP3012:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermP3012
    vzeroupper
    ret
#ifndef _WIN32
.size permP3012,.-permP3012
#endif

.p2align 12
.globl permB3021
#ifdef _WIN32
    .def permB3021; .scl 2; .type 32; .endef
#else
.type permB3021,@function
#endif
permB3021:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB3021:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB3021
    vzeroupper
    ret
#ifndef _WIN32
.size permB3021,.-permB3021
#endif

.p2align 12
.globl permZ3021
#ifdef _WIN32
    .def permZ3021; .scl 2; .type 32; .endef
#else
.type permZ3021,@function
#endif
permZ3021:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ3021:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermZ3021
    vzeroupper
    ret
#ifndef _WIN32
.size permZ3021,.-permZ3021
#endif

.p2align 12
.globl permP3021
#ifdef _WIN32
    .def permP3021; .scl 2; .type 32; .endef
#else
.type permP3021,@function
#endif
permP3021:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP3021:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermP3021
    vzeroupper
    ret
#ifndef _WIN32
.size permP3021,.-permP3021
#endif

.p2align 12
.globl permB3102
#ifdef _WIN32
    .def permB3102; .scl 2; .type 32; .endef
#else
.type permB3102,@function
#endif
permB3102:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB3102:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB3102
    vzeroupper
    ret
#ifndef _WIN32
.size permB3102,.-permB3102
#endif

.p2align 12
.globl permZ3102
#ifdef _WIN32
    .def permZ3102; .scl 2; .type 32; .endef
#else
.type permZ3102,@function
#endif
permZ3102:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ3102:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermZ3102
    vzeroupper
    ret
#ifndef _WIN32
.size permZ3102,.-permZ3102
#endif

.p2align 12
.globl permP3102
#ifdef _WIN32
    .def permP3102; .scl 2; .type 32; .endef
#else
.type permP3102,@function
#endif
permP3102:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP3102:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    add rax,256
    cmp rax,r8
    jb .LpermP3102
    vzeroupper
    ret
#ifndef _WIN32
.size permP3102,.-permP3102
#endif

.p2align 12
.globl permB3120
#ifdef _WIN32
    .def permB3120; .scl 2; .type 32; .endef
#else
.type permB3120,@function
#endif
permB3120:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB3120:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB3120
    vzeroupper
    ret
#ifndef _WIN32
.size permB3120,.-permB3120
#endif

.p2align 12
.globl permZ3120
#ifdef _WIN32
    .def permZ3120; .scl 2; .type 32; .endef
#else
.type permZ3120,@function
#endif
permZ3120:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ3120:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermZ3120
    vzeroupper
    ret
#ifndef _WIN32
.size permZ3120,.-permZ3120
#endif

.p2align 12
.globl permP3120
#ifdef _WIN32
    .def permP3120; .scl 2; .type 32; .endef
#else
.type permP3120,@function
#endif
permP3120:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP3120:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermP3120
    vzeroupper
    ret
#ifndef _WIN32
.size permP3120,.-permP3120
#endif

.p2align 12
.globl permB3201
#ifdef _WIN32
    .def permB3201; .scl 2; .type 32; .endef
#else
.type permB3201,@function
#endif
permB3201:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB3201:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB3201
    vzeroupper
    ret
#ifndef _WIN32
.size permB3201,.-permB3201
#endif

.p2align 12
.globl permZ3201
#ifdef _WIN32
    .def permZ3201; .scl 2; .type 32; .endef
#else
.type permZ3201,@function
#endif
permZ3201:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ3201:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermZ3201
    vzeroupper
    ret
#ifndef _WIN32
.size permZ3201,.-permZ3201
#endif

.p2align 12
.globl permP3201
#ifdef _WIN32
    .def permP3201; .scl 2; .type 32; .endef
#else
.type permP3201,@function
#endif
permP3201:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP3201:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    add rax,256
    cmp rax,r8
    jb .LpermP3201
    vzeroupper
    ret
#ifndef _WIN32
.size permP3201,.-permP3201
#endif

.p2align 12
.globl permB3210
#ifdef _WIN32
    .def permB3210; .scl 2; .type 32; .endef
#else
.type permB3210,@function
#endif
permB3210:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermB3210:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .LpermB3210
    vzeroupper
    ret
#ifndef _WIN32
.size permB3210,.-permB3210
#endif

.p2align 12
.globl permZ3210
#ifdef _WIN32
    .def permZ3210; .scl 2; .type 32; .endef
#else
.type permZ3210,@function
#endif
permZ3210:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermZ3210:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+0]
    add rax,256
    cmp rax,r8
    jb .LpermZ3210
    vzeroupper
    ret
#ifndef _WIN32
.size permZ3210,.-permZ3210
#endif

.p2align 12
.globl permP3210
#ifdef _WIN32
    .def permP3210; .scl 2; .type 32; .endef
#else
.type permP3210,@function
#endif
permP3210:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.LpermP3210:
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
    add rax,256
    cmp rax,r8
    jb .LpermP3210
    vzeroupper
    ret
#ifndef _WIN32
.size permP3210,.-permP3210
#endif

.p2align 12
.globl lagbmv1_00
#ifdef _WIN32
    .def lagbmv1_00; .scl 2; .type 32; .endef
#else
.type lagbmv1_00,@function
#endif
lagbmv1_00:
    xor eax,eax
    .p2align 6
.Llagbmv1_00:
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_00,.-lagbmv1_00
#endif

.p2align 12
.globl lagbmv1_01
#ifdef _WIN32
    .def lagbmv1_01; .scl 2; .type 32; .endef
#else
.type lagbmv1_01,@function
#endif
lagbmv1_01:
    xor eax,eax
    .p2align 6
.Llagbmv1_01:
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_01,.-lagbmv1_01
#endif

.p2align 12
.globl lagbmv1_10
#ifdef _WIN32
    .def lagbmv1_10; .scl 2; .type 32; .endef
#else
.type lagbmv1_10,@function
#endif
lagbmv1_10:
    xor eax,eax
    .p2align 6
.Llagbmv1_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_10,.-lagbmv1_10
#endif

.p2align 12
.globl lagbmv1_11
#ifdef _WIN32
    .def lagbmv1_11; .scl 2; .type 32; .endef
#else
.type lagbmv1_11,@function
#endif
lagbmv1_11:
    xor eax,eax
    .p2align 6
.Llagbmv1_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_11,.-lagbmv1_11
#endif

.p2align 12
.globl lagbmv1_20
#ifdef _WIN32
    .def lagbmv1_20; .scl 2; .type 32; .endef
#else
.type lagbmv1_20,@function
#endif
lagbmv1_20:
    xor eax,eax
    .p2align 6
.Llagbmv1_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_20,.-lagbmv1_20
#endif

.p2align 12
.globl lagbmv1_21
#ifdef _WIN32
    .def lagbmv1_21; .scl 2; .type 32; .endef
#else
.type lagbmv1_21,@function
#endif
lagbmv1_21:
    xor eax,eax
    .p2align 6
.Llagbmv1_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_21,.-lagbmv1_21
#endif

.p2align 12
.globl lagbmv1_30
#ifdef _WIN32
    .def lagbmv1_30; .scl 2; .type 32; .endef
#else
.type lagbmv1_30,@function
#endif
lagbmv1_30:
    xor eax,eax
    .p2align 6
.Llagbmv1_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_30,.-lagbmv1_30
#endif

.p2align 12
.globl lagbmv1_31
#ifdef _WIN32
    .def lagbmv1_31; .scl 2; .type 32; .endef
#else
.type lagbmv1_31,@function
#endif
lagbmv1_31:
    xor eax,eax
    .p2align 6
.Llagbmv1_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    mov r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbmv1_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbmv1_31,.-lagbmv1_31
#endif

.p2align 12
.globl lagblea1_00
#ifdef _WIN32
    .def lagblea1_00; .scl 2; .type 32; .endef
#else
.type lagblea1_00,@function
#endif
lagblea1_00:
    xor eax,eax
    .p2align 6
.Llagblea1_00:
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_00,.-lagblea1_00
#endif

.p2align 12
.globl lagblea1_01
#ifdef _WIN32
    .def lagblea1_01; .scl 2; .type 32; .endef
#else
.type lagblea1_01,@function
#endif
lagblea1_01:
    xor eax,eax
    .p2align 6
.Llagblea1_01:
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_01,.-lagblea1_01
#endif

.p2align 12
.globl lagblea1_10
#ifdef _WIN32
    .def lagblea1_10; .scl 2; .type 32; .endef
#else
.type lagblea1_10,@function
#endif
lagblea1_10:
    xor eax,eax
    .p2align 6
.Llagblea1_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_10,.-lagblea1_10
#endif

.p2align 12
.globl lagblea1_11
#ifdef _WIN32
    .def lagblea1_11; .scl 2; .type 32; .endef
#else
.type lagblea1_11,@function
#endif
lagblea1_11:
    xor eax,eax
    .p2align 6
.Llagblea1_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_11,.-lagblea1_11
#endif

.p2align 12
.globl lagblea1_20
#ifdef _WIN32
    .def lagblea1_20; .scl 2; .type 32; .endef
#else
.type lagblea1_20,@function
#endif
lagblea1_20:
    xor eax,eax
    .p2align 6
.Llagblea1_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_20,.-lagblea1_20
#endif

.p2align 12
.globl lagblea1_21
#ifdef _WIN32
    .def lagblea1_21; .scl 2; .type 32; .endef
#else
.type lagblea1_21,@function
#endif
lagblea1_21:
    xor eax,eax
    .p2align 6
.Llagblea1_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_21,.-lagblea1_21
#endif

.p2align 12
.globl lagblea1_30
#ifdef _WIN32
    .def lagblea1_30; .scl 2; .type 32; .endef
#else
.type lagblea1_30,@function
#endif
lagblea1_30:
    xor eax,eax
    .p2align 6
.Llagblea1_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_30,.-lagblea1_30
#endif

.p2align 12
.globl lagblea1_31
#ifdef _WIN32
    .def lagblea1_31; .scl 2; .type 32; .endef
#else
.type lagblea1_31,@function
#endif
lagblea1_31:
    xor eax,eax
    .p2align 6
.Llagblea1_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea1_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea1_31,.-lagblea1_31
#endif

.p2align 12
.globl lagblea2_00
#ifdef _WIN32
    .def lagblea2_00; .scl 2; .type 32; .endef
#else
.type lagblea2_00,@function
#endif
lagblea2_00:
    xor eax,eax
    .p2align 6
.Llagblea2_00:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_00,.-lagblea2_00
#endif

.p2align 12
.globl lagblea2_01
#ifdef _WIN32
    .def lagblea2_01; .scl 2; .type 32; .endef
#else
.type lagblea2_01,@function
#endif
lagblea2_01:
    xor eax,eax
    .p2align 6
.Llagblea2_01:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_01,.-lagblea2_01
#endif

.p2align 12
.globl lagblea2_10
#ifdef _WIN32
    .def lagblea2_10; .scl 2; .type 32; .endef
#else
.type lagblea2_10,@function
#endif
lagblea2_10:
    xor eax,eax
    .p2align 6
.Llagblea2_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_10,.-lagblea2_10
#endif

.p2align 12
.globl lagblea2_11
#ifdef _WIN32
    .def lagblea2_11; .scl 2; .type 32; .endef
#else
.type lagblea2_11,@function
#endif
lagblea2_11:
    xor eax,eax
    .p2align 6
.Llagblea2_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_11,.-lagblea2_11
#endif

.p2align 12
.globl lagblea2_20
#ifdef _WIN32
    .def lagblea2_20; .scl 2; .type 32; .endef
#else
.type lagblea2_20,@function
#endif
lagblea2_20:
    xor eax,eax
    .p2align 6
.Llagblea2_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_20,.-lagblea2_20
#endif

.p2align 12
.globl lagblea2_21
#ifdef _WIN32
    .def lagblea2_21; .scl 2; .type 32; .endef
#else
.type lagblea2_21,@function
#endif
lagblea2_21:
    xor eax,eax
    .p2align 6
.Llagblea2_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_21,.-lagblea2_21
#endif

.p2align 12
.globl lagblea2_30
#ifdef _WIN32
    .def lagblea2_30; .scl 2; .type 32; .endef
#else
.type lagblea2_30,@function
#endif
lagblea2_30:
    xor eax,eax
    .p2align 6
.Llagblea2_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_30,.-lagblea2_30
#endif

.p2align 12
.globl lagblea2_31
#ifdef _WIN32
    .def lagblea2_31; .scl 2; .type 32; .endef
#else
.type lagblea2_31,@function
#endif
lagblea2_31:
    xor eax,eax
    .p2align 6
.Llagblea2_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea2_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea2_31,.-lagblea2_31
#endif

.p2align 12
.globl lagblea3_00
#ifdef _WIN32
    .def lagblea3_00; .scl 2; .type 32; .endef
#else
.type lagblea3_00,@function
#endif
lagblea3_00:
    xor eax,eax
    .p2align 6
.Llagblea3_00:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_00,.-lagblea3_00
#endif

.p2align 12
.globl lagblea3_01
#ifdef _WIN32
    .def lagblea3_01; .scl 2; .type 32; .endef
#else
.type lagblea3_01,@function
#endif
lagblea3_01:
    xor eax,eax
    .p2align 6
.Llagblea3_01:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_01,.-lagblea3_01
#endif

.p2align 12
.globl lagblea3_10
#ifdef _WIN32
    .def lagblea3_10; .scl 2; .type 32; .endef
#else
.type lagblea3_10,@function
#endif
lagblea3_10:
    xor eax,eax
    .p2align 6
.Llagblea3_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_10,.-lagblea3_10
#endif

.p2align 12
.globl lagblea3_11
#ifdef _WIN32
    .def lagblea3_11; .scl 2; .type 32; .endef
#else
.type lagblea3_11,@function
#endif
lagblea3_11:
    xor eax,eax
    .p2align 6
.Llagblea3_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_11,.-lagblea3_11
#endif

.p2align 12
.globl lagblea3_20
#ifdef _WIN32
    .def lagblea3_20; .scl 2; .type 32; .endef
#else
.type lagblea3_20,@function
#endif
lagblea3_20:
    xor eax,eax
    .p2align 6
.Llagblea3_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_20,.-lagblea3_20
#endif

.p2align 12
.globl lagblea3_21
#ifdef _WIN32
    .def lagblea3_21; .scl 2; .type 32; .endef
#else
.type lagblea3_21,@function
#endif
lagblea3_21:
    xor eax,eax
    .p2align 6
.Llagblea3_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_21,.-lagblea3_21
#endif

.p2align 12
.globl lagblea3_30
#ifdef _WIN32
    .def lagblea3_30; .scl 2; .type 32; .endef
#else
.type lagblea3_30,@function
#endif
lagblea3_30:
    xor eax,eax
    .p2align 6
.Llagblea3_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_30,.-lagblea3_30
#endif

.p2align 12
.globl lagblea3_31
#ifdef _WIN32
    .def lagblea3_31; .scl 2; .type 32; .endef
#else
.type lagblea3_31,@function
#endif
lagblea3_31:
    xor eax,eax
    .p2align 6
.Llagblea3_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea3_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea3_31,.-lagblea3_31
#endif

.p2align 12
.globl lagblea4_00
#ifdef _WIN32
    .def lagblea4_00; .scl 2; .type 32; .endef
#else
.type lagblea4_00,@function
#endif
lagblea4_00:
    xor eax,eax
    .p2align 6
.Llagblea4_00:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_00,.-lagblea4_00
#endif

.p2align 12
.globl lagblea4_01
#ifdef _WIN32
    .def lagblea4_01; .scl 2; .type 32; .endef
#else
.type lagblea4_01,@function
#endif
lagblea4_01:
    xor eax,eax
    .p2align 6
.Llagblea4_01:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_01,.-lagblea4_01
#endif

.p2align 12
.globl lagblea4_10
#ifdef _WIN32
    .def lagblea4_10; .scl 2; .type 32; .endef
#else
.type lagblea4_10,@function
#endif
lagblea4_10:
    xor eax,eax
    .p2align 6
.Llagblea4_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_10,.-lagblea4_10
#endif

.p2align 12
.globl lagblea4_11
#ifdef _WIN32
    .def lagblea4_11; .scl 2; .type 32; .endef
#else
.type lagblea4_11,@function
#endif
lagblea4_11:
    xor eax,eax
    .p2align 6
.Llagblea4_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_11,.-lagblea4_11
#endif

.p2align 12
.globl lagblea4_20
#ifdef _WIN32
    .def lagblea4_20; .scl 2; .type 32; .endef
#else
.type lagblea4_20,@function
#endif
lagblea4_20:
    xor eax,eax
    .p2align 6
.Llagblea4_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_20,.-lagblea4_20
#endif

.p2align 12
.globl lagblea4_21
#ifdef _WIN32
    .def lagblea4_21; .scl 2; .type 32; .endef
#else
.type lagblea4_21,@function
#endif
lagblea4_21:
    xor eax,eax
    .p2align 6
.Llagblea4_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_21,.-lagblea4_21
#endif

.p2align 12
.globl lagblea4_30
#ifdef _WIN32
    .def lagblea4_30; .scl 2; .type 32; .endef
#else
.type lagblea4_30,@function
#endif
lagblea4_30:
    xor eax,eax
    .p2align 6
.Llagblea4_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_30,.-lagblea4_30
#endif

.p2align 12
.globl lagblea4_31
#ifdef _WIN32
    .def lagblea4_31; .scl 2; .type 32; .endef
#else
.type lagblea4_31,@function
#endif
lagblea4_31:
    xor eax,eax
    .p2align 6
.Llagblea4_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea4_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea4_31,.-lagblea4_31
#endif

.p2align 12
.globl lagblea6_00
#ifdef _WIN32
    .def lagblea6_00; .scl 2; .type 32; .endef
#else
.type lagblea6_00,@function
#endif
lagblea6_00:
    xor eax,eax
    .p2align 6
.Llagblea6_00:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_00,.-lagblea6_00
#endif

.p2align 12
.globl lagblea6_01
#ifdef _WIN32
    .def lagblea6_01; .scl 2; .type 32; .endef
#else
.type lagblea6_01,@function
#endif
lagblea6_01:
    xor eax,eax
    .p2align 6
.Llagblea6_01:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_01,.-lagblea6_01
#endif

.p2align 12
.globl lagblea6_10
#ifdef _WIN32
    .def lagblea6_10; .scl 2; .type 32; .endef
#else
.type lagblea6_10,@function
#endif
lagblea6_10:
    xor eax,eax
    .p2align 6
.Llagblea6_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_10,.-lagblea6_10
#endif

.p2align 12
.globl lagblea6_11
#ifdef _WIN32
    .def lagblea6_11; .scl 2; .type 32; .endef
#else
.type lagblea6_11,@function
#endif
lagblea6_11:
    xor eax,eax
    .p2align 6
.Llagblea6_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_11,.-lagblea6_11
#endif

.p2align 12
.globl lagblea6_20
#ifdef _WIN32
    .def lagblea6_20; .scl 2; .type 32; .endef
#else
.type lagblea6_20,@function
#endif
lagblea6_20:
    xor eax,eax
    .p2align 6
.Llagblea6_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_20,.-lagblea6_20
#endif

.p2align 12
.globl lagblea6_21
#ifdef _WIN32
    .def lagblea6_21; .scl 2; .type 32; .endef
#else
.type lagblea6_21,@function
#endif
lagblea6_21:
    xor eax,eax
    .p2align 6
.Llagblea6_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_21,.-lagblea6_21
#endif

.p2align 12
.globl lagblea6_30
#ifdef _WIN32
    .def lagblea6_30; .scl 2; .type 32; .endef
#else
.type lagblea6_30,@function
#endif
lagblea6_30:
    xor eax,eax
    .p2align 6
.Llagblea6_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_30,.-lagblea6_30
#endif

.p2align 12
.globl lagblea6_31
#ifdef _WIN32
    .def lagblea6_31; .scl 2; .type 32; .endef
#else
.type lagblea6_31,@function
#endif
lagblea6_31:
    xor eax,eax
    .p2align 6
.Llagblea6_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea6_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea6_31,.-lagblea6_31
#endif

.p2align 12
.globl lagblea8_00
#ifdef _WIN32
    .def lagblea8_00; .scl 2; .type 32; .endef
#else
.type lagblea8_00,@function
#endif
lagblea8_00:
    xor eax,eax
    .p2align 6
.Llagblea8_00:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_00,.-lagblea8_00
#endif

.p2align 12
.globl lagblea8_01
#ifdef _WIN32
    .def lagblea8_01; .scl 2; .type 32; .endef
#else
.type lagblea8_01,@function
#endif
lagblea8_01:
    xor eax,eax
    .p2align 6
.Llagblea8_01:
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_01,.-lagblea8_01
#endif

.p2align 12
.globl lagblea8_10
#ifdef _WIN32
    .def lagblea8_10; .scl 2; .type 32; .endef
#else
.type lagblea8_10,@function
#endif
lagblea8_10:
    xor eax,eax
    .p2align 6
.Llagblea8_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_10,.-lagblea8_10
#endif

.p2align 12
.globl lagblea8_11
#ifdef _WIN32
    .def lagblea8_11; .scl 2; .type 32; .endef
#else
.type lagblea8_11,@function
#endif
lagblea8_11:
    xor eax,eax
    .p2align 6
.Llagblea8_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_11,.-lagblea8_11
#endif

.p2align 12
.globl lagblea8_20
#ifdef _WIN32
    .def lagblea8_20; .scl 2; .type 32; .endef
#else
.type lagblea8_20,@function
#endif
lagblea8_20:
    xor eax,eax
    .p2align 6
.Llagblea8_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_20,.-lagblea8_20
#endif

.p2align 12
.globl lagblea8_21
#ifdef _WIN32
    .def lagblea8_21; .scl 2; .type 32; .endef
#else
.type lagblea8_21,@function
#endif
lagblea8_21:
    xor eax,eax
    .p2align 6
.Llagblea8_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_21,.-lagblea8_21
#endif

.p2align 12
.globl lagblea8_30
#ifdef _WIN32
    .def lagblea8_30; .scl 2; .type 32; .endef
#else
.type lagblea8_30,@function
#endif
lagblea8_30:
    xor eax,eax
    .p2align 6
.Llagblea8_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_30,.-lagblea8_30
#endif

.p2align 12
.globl lagblea8_31
#ifdef _WIN32
    .def lagblea8_31; .scl 2; .type 32; .endef
#else
.type lagblea8_31,@function
#endif
lagblea8_31:
    xor eax,eax
    .p2align 6
.Llagblea8_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagblea8_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagblea8_31,.-lagblea8_31
#endif

.p2align 12
.globl lagbimul1_00
#ifdef _WIN32
    .def lagbimul1_00; .scl 2; .type 32; .endef
#else
.type lagbimul1_00,@function
#endif
lagbimul1_00:
    xor eax,eax
    .p2align 6
.Llagbimul1_00:
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_00,.-lagbimul1_00
#endif

.p2align 12
.globl lagbimul1_01
#ifdef _WIN32
    .def lagbimul1_01; .scl 2; .type 32; .endef
#else
.type lagbimul1_01,@function
#endif
lagbimul1_01:
    xor eax,eax
    .p2align 6
.Llagbimul1_01:
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_01,.-lagbimul1_01
#endif

.p2align 12
.globl lagbimul1_10
#ifdef _WIN32
    .def lagbimul1_10; .scl 2; .type 32; .endef
#else
.type lagbimul1_10,@function
#endif
lagbimul1_10:
    xor eax,eax
    .p2align 6
.Llagbimul1_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_10,.-lagbimul1_10
#endif

.p2align 12
.globl lagbimul1_11
#ifdef _WIN32
    .def lagbimul1_11; .scl 2; .type 32; .endef
#else
.type lagbimul1_11,@function
#endif
lagbimul1_11:
    xor eax,eax
    .p2align 6
.Llagbimul1_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_11,.-lagbimul1_11
#endif

.p2align 12
.globl lagbimul1_20
#ifdef _WIN32
    .def lagbimul1_20; .scl 2; .type 32; .endef
#else
.type lagbimul1_20,@function
#endif
lagbimul1_20:
    xor eax,eax
    .p2align 6
.Llagbimul1_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_20,.-lagbimul1_20
#endif

.p2align 12
.globl lagbimul1_21
#ifdef _WIN32
    .def lagbimul1_21; .scl 2; .type 32; .endef
#else
.type lagbimul1_21,@function
#endif
lagbimul1_21:
    xor eax,eax
    .p2align 6
.Llagbimul1_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_21,.-lagbimul1_21
#endif

.p2align 12
.globl lagbimul1_30
#ifdef _WIN32
    .def lagbimul1_30; .scl 2; .type 32; .endef
#else
.type lagbimul1_30,@function
#endif
lagbimul1_30:
    xor eax,eax
    .p2align 6
.Llagbimul1_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_30,.-lagbimul1_30
#endif

.p2align 12
.globl lagbimul1_31
#ifdef _WIN32
    .def lagbimul1_31; .scl 2; .type 32; .endef
#else
.type lagbimul1_31,@function
#endif
lagbimul1_31:
    xor eax,eax
    .p2align 6
.Llagbimul1_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul1_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul1_31,.-lagbimul1_31
#endif

.p2align 12
.globl lagbimul2_00
#ifdef _WIN32
    .def lagbimul2_00; .scl 2; .type 32; .endef
#else
.type lagbimul2_00,@function
#endif
lagbimul2_00:
    xor eax,eax
    .p2align 6
.Llagbimul2_00:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_00,.-lagbimul2_00
#endif

.p2align 12
.globl lagbimul2_01
#ifdef _WIN32
    .def lagbimul2_01; .scl 2; .type 32; .endef
#else
.type lagbimul2_01,@function
#endif
lagbimul2_01:
    xor eax,eax
    .p2align 6
.Llagbimul2_01:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_01,.-lagbimul2_01
#endif

.p2align 12
.globl lagbimul2_10
#ifdef _WIN32
    .def lagbimul2_10; .scl 2; .type 32; .endef
#else
.type lagbimul2_10,@function
#endif
lagbimul2_10:
    xor eax,eax
    .p2align 6
.Llagbimul2_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_10,.-lagbimul2_10
#endif

.p2align 12
.globl lagbimul2_11
#ifdef _WIN32
    .def lagbimul2_11; .scl 2; .type 32; .endef
#else
.type lagbimul2_11,@function
#endif
lagbimul2_11:
    xor eax,eax
    .p2align 6
.Llagbimul2_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_11,.-lagbimul2_11
#endif

.p2align 12
.globl lagbimul2_20
#ifdef _WIN32
    .def lagbimul2_20; .scl 2; .type 32; .endef
#else
.type lagbimul2_20,@function
#endif
lagbimul2_20:
    xor eax,eax
    .p2align 6
.Llagbimul2_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_20,.-lagbimul2_20
#endif

.p2align 12
.globl lagbimul2_21
#ifdef _WIN32
    .def lagbimul2_21; .scl 2; .type 32; .endef
#else
.type lagbimul2_21,@function
#endif
lagbimul2_21:
    xor eax,eax
    .p2align 6
.Llagbimul2_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_21,.-lagbimul2_21
#endif

.p2align 12
.globl lagbimul2_30
#ifdef _WIN32
    .def lagbimul2_30; .scl 2; .type 32; .endef
#else
.type lagbimul2_30,@function
#endif
lagbimul2_30:
    xor eax,eax
    .p2align 6
.Llagbimul2_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_30,.-lagbimul2_30
#endif

.p2align 12
.globl lagbimul2_31
#ifdef _WIN32
    .def lagbimul2_31; .scl 2; .type 32; .endef
#else
.type lagbimul2_31,@function
#endif
lagbimul2_31:
    xor eax,eax
    .p2align 6
.Llagbimul2_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul2_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul2_31,.-lagbimul2_31
#endif

.p2align 12
.globl lagbimul3_00
#ifdef _WIN32
    .def lagbimul3_00; .scl 2; .type 32; .endef
#else
.type lagbimul3_00,@function
#endif
lagbimul3_00:
    xor eax,eax
    .p2align 6
.Llagbimul3_00:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_00,.-lagbimul3_00
#endif

.p2align 12
.globl lagbimul3_01
#ifdef _WIN32
    .def lagbimul3_01; .scl 2; .type 32; .endef
#else
.type lagbimul3_01,@function
#endif
lagbimul3_01:
    xor eax,eax
    .p2align 6
.Llagbimul3_01:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_01,.-lagbimul3_01
#endif

.p2align 12
.globl lagbimul3_10
#ifdef _WIN32
    .def lagbimul3_10; .scl 2; .type 32; .endef
#else
.type lagbimul3_10,@function
#endif
lagbimul3_10:
    xor eax,eax
    .p2align 6
.Llagbimul3_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_10,.-lagbimul3_10
#endif

.p2align 12
.globl lagbimul3_11
#ifdef _WIN32
    .def lagbimul3_11; .scl 2; .type 32; .endef
#else
.type lagbimul3_11,@function
#endif
lagbimul3_11:
    xor eax,eax
    .p2align 6
.Llagbimul3_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_11,.-lagbimul3_11
#endif

.p2align 12
.globl lagbimul3_20
#ifdef _WIN32
    .def lagbimul3_20; .scl 2; .type 32; .endef
#else
.type lagbimul3_20,@function
#endif
lagbimul3_20:
    xor eax,eax
    .p2align 6
.Llagbimul3_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_20,.-lagbimul3_20
#endif

.p2align 12
.globl lagbimul3_21
#ifdef _WIN32
    .def lagbimul3_21; .scl 2; .type 32; .endef
#else
.type lagbimul3_21,@function
#endif
lagbimul3_21:
    xor eax,eax
    .p2align 6
.Llagbimul3_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_21,.-lagbimul3_21
#endif

.p2align 12
.globl lagbimul3_30
#ifdef _WIN32
    .def lagbimul3_30; .scl 2; .type 32; .endef
#else
.type lagbimul3_30,@function
#endif
lagbimul3_30:
    xor eax,eax
    .p2align 6
.Llagbimul3_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_30,.-lagbimul3_30
#endif

.p2align 12
.globl lagbimul3_31
#ifdef _WIN32
    .def lagbimul3_31; .scl 2; .type 32; .endef
#else
.type lagbimul3_31,@function
#endif
lagbimul3_31:
    xor eax,eax
    .p2align 6
.Llagbimul3_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul3_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul3_31,.-lagbimul3_31
#endif

.p2align 12
.globl lagbimul4_00
#ifdef _WIN32
    .def lagbimul4_00; .scl 2; .type 32; .endef
#else
.type lagbimul4_00,@function
#endif
lagbimul4_00:
    xor eax,eax
    .p2align 6
.Llagbimul4_00:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_00,.-lagbimul4_00
#endif

.p2align 12
.globl lagbimul4_01
#ifdef _WIN32
    .def lagbimul4_01; .scl 2; .type 32; .endef
#else
.type lagbimul4_01,@function
#endif
lagbimul4_01:
    xor eax,eax
    .p2align 6
.Llagbimul4_01:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_01,.-lagbimul4_01
#endif

.p2align 12
.globl lagbimul4_10
#ifdef _WIN32
    .def lagbimul4_10; .scl 2; .type 32; .endef
#else
.type lagbimul4_10,@function
#endif
lagbimul4_10:
    xor eax,eax
    .p2align 6
.Llagbimul4_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_10,.-lagbimul4_10
#endif

.p2align 12
.globl lagbimul4_11
#ifdef _WIN32
    .def lagbimul4_11; .scl 2; .type 32; .endef
#else
.type lagbimul4_11,@function
#endif
lagbimul4_11:
    xor eax,eax
    .p2align 6
.Llagbimul4_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_11,.-lagbimul4_11
#endif

.p2align 12
.globl lagbimul4_20
#ifdef _WIN32
    .def lagbimul4_20; .scl 2; .type 32; .endef
#else
.type lagbimul4_20,@function
#endif
lagbimul4_20:
    xor eax,eax
    .p2align 6
.Llagbimul4_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_20,.-lagbimul4_20
#endif

.p2align 12
.globl lagbimul4_21
#ifdef _WIN32
    .def lagbimul4_21; .scl 2; .type 32; .endef
#else
.type lagbimul4_21,@function
#endif
lagbimul4_21:
    xor eax,eax
    .p2align 6
.Llagbimul4_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_21,.-lagbimul4_21
#endif

.p2align 12
.globl lagbimul4_30
#ifdef _WIN32
    .def lagbimul4_30; .scl 2; .type 32; .endef
#else
.type lagbimul4_30,@function
#endif
lagbimul4_30:
    xor eax,eax
    .p2align 6
.Llagbimul4_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_30,.-lagbimul4_30
#endif

.p2align 12
.globl lagbimul4_31
#ifdef _WIN32
    .def lagbimul4_31; .scl 2; .type 32; .endef
#else
.type lagbimul4_31,@function
#endif
lagbimul4_31:
    xor eax,eax
    .p2align 6
.Llagbimul4_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul4_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul4_31,.-lagbimul4_31
#endif

.p2align 12
.globl lagbimul6_00
#ifdef _WIN32
    .def lagbimul6_00; .scl 2; .type 32; .endef
#else
.type lagbimul6_00,@function
#endif
lagbimul6_00:
    xor eax,eax
    .p2align 6
.Llagbimul6_00:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_00,.-lagbimul6_00
#endif

.p2align 12
.globl lagbimul6_01
#ifdef _WIN32
    .def lagbimul6_01; .scl 2; .type 32; .endef
#else
.type lagbimul6_01,@function
#endif
lagbimul6_01:
    xor eax,eax
    .p2align 6
.Llagbimul6_01:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_01,.-lagbimul6_01
#endif

.p2align 12
.globl lagbimul6_10
#ifdef _WIN32
    .def lagbimul6_10; .scl 2; .type 32; .endef
#else
.type lagbimul6_10,@function
#endif
lagbimul6_10:
    xor eax,eax
    .p2align 6
.Llagbimul6_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_10,.-lagbimul6_10
#endif

.p2align 12
.globl lagbimul6_11
#ifdef _WIN32
    .def lagbimul6_11; .scl 2; .type 32; .endef
#else
.type lagbimul6_11,@function
#endif
lagbimul6_11:
    xor eax,eax
    .p2align 6
.Llagbimul6_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_11,.-lagbimul6_11
#endif

.p2align 12
.globl lagbimul6_20
#ifdef _WIN32
    .def lagbimul6_20; .scl 2; .type 32; .endef
#else
.type lagbimul6_20,@function
#endif
lagbimul6_20:
    xor eax,eax
    .p2align 6
.Llagbimul6_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_20,.-lagbimul6_20
#endif

.p2align 12
.globl lagbimul6_21
#ifdef _WIN32
    .def lagbimul6_21; .scl 2; .type 32; .endef
#else
.type lagbimul6_21,@function
#endif
lagbimul6_21:
    xor eax,eax
    .p2align 6
.Llagbimul6_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_21,.-lagbimul6_21
#endif

.p2align 12
.globl lagbimul6_30
#ifdef _WIN32
    .def lagbimul6_30; .scl 2; .type 32; .endef
#else
.type lagbimul6_30,@function
#endif
lagbimul6_30:
    xor eax,eax
    .p2align 6
.Llagbimul6_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_30,.-lagbimul6_30
#endif

.p2align 12
.globl lagbimul6_31
#ifdef _WIN32
    .def lagbimul6_31; .scl 2; .type 32; .endef
#else
.type lagbimul6_31,@function
#endif
lagbimul6_31:
    xor eax,eax
    .p2align 6
.Llagbimul6_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul6_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul6_31,.-lagbimul6_31
#endif

.p2align 12
.globl lagbimul8_00
#ifdef _WIN32
    .def lagbimul8_00; .scl 2; .type 32; .endef
#else
.type lagbimul8_00,@function
#endif
lagbimul8_00:
    xor eax,eax
    .p2align 6
.Llagbimul8_00:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_00,.-lagbimul8_00
#endif

.p2align 12
.globl lagbimul8_01
#ifdef _WIN32
    .def lagbimul8_01; .scl 2; .type 32; .endef
#else
.type lagbimul8_01,@function
#endif
lagbimul8_01:
    xor eax,eax
    .p2align 6
.Llagbimul8_01:
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_01,.-lagbimul8_01
#endif

.p2align 12
.globl lagbimul8_10
#ifdef _WIN32
    .def lagbimul8_10; .scl 2; .type 32; .endef
#else
.type lagbimul8_10,@function
#endif
lagbimul8_10:
    xor eax,eax
    .p2align 6
.Llagbimul8_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_10,.-lagbimul8_10
#endif

.p2align 12
.globl lagbimul8_11
#ifdef _WIN32
    .def lagbimul8_11; .scl 2; .type 32; .endef
#else
.type lagbimul8_11,@function
#endif
lagbimul8_11:
    xor eax,eax
    .p2align 6
.Llagbimul8_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_11,.-lagbimul8_11
#endif

.p2align 12
.globl lagbimul8_20
#ifdef _WIN32
    .def lagbimul8_20; .scl 2; .type 32; .endef
#else
.type lagbimul8_20,@function
#endif
lagbimul8_20:
    xor eax,eax
    .p2align 6
.Llagbimul8_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_20,.-lagbimul8_20
#endif

.p2align 12
.globl lagbimul8_21
#ifdef _WIN32
    .def lagbimul8_21; .scl 2; .type 32; .endef
#else
.type lagbimul8_21,@function
#endif
lagbimul8_21:
    xor eax,eax
    .p2align 6
.Llagbimul8_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_21,.-lagbimul8_21
#endif

.p2align 12
.globl lagbimul8_30
#ifdef _WIN32
    .def lagbimul8_30; .scl 2; .type 32; .endef
#else
.type lagbimul8_30,@function
#endif
lagbimul8_30:
    xor eax,eax
    .p2align 6
.Llagbimul8_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_30,.-lagbimul8_30
#endif

.p2align 12
.globl lagbimul8_31
#ifdef _WIN32
    .def lagbimul8_31; .scl 2; .type 32; .endef
#else
.type lagbimul8_31,@function
#endif
lagbimul8_31:
    xor eax,eax
    .p2align 6
.Llagbimul8_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagbimul8_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagbimul8_31,.-lagbimul8_31
#endif

.p2align 12
.globl lagvmv1_00
#ifdef _WIN32
    .def lagvmv1_00; .scl 2; .type 32; .endef
#else
.type lagvmv1_00,@function
#endif
lagvmv1_00:
    xor eax,eax
    .p2align 6
.Llagvmv1_00:
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_00,.-lagvmv1_00
#endif

.p2align 12
.globl lagvmv1_01
#ifdef _WIN32
    .def lagvmv1_01; .scl 2; .type 32; .endef
#else
.type lagvmv1_01,@function
#endif
lagvmv1_01:
    xor eax,eax
    .p2align 6
.Llagvmv1_01:
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_01,.-lagvmv1_01
#endif

.p2align 12
.globl lagvmv1_10
#ifdef _WIN32
    .def lagvmv1_10; .scl 2; .type 32; .endef
#else
.type lagvmv1_10,@function
#endif
lagvmv1_10:
    xor eax,eax
    .p2align 6
.Llagvmv1_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_10,.-lagvmv1_10
#endif

.p2align 12
.globl lagvmv1_11
#ifdef _WIN32
    .def lagvmv1_11; .scl 2; .type 32; .endef
#else
.type lagvmv1_11,@function
#endif
lagvmv1_11:
    xor eax,eax
    .p2align 6
.Llagvmv1_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_11,.-lagvmv1_11
#endif

.p2align 12
.globl lagvmv1_20
#ifdef _WIN32
    .def lagvmv1_20; .scl 2; .type 32; .endef
#else
.type lagvmv1_20,@function
#endif
lagvmv1_20:
    xor eax,eax
    .p2align 6
.Llagvmv1_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_20,.-lagvmv1_20
#endif

.p2align 12
.globl lagvmv1_21
#ifdef _WIN32
    .def lagvmv1_21; .scl 2; .type 32; .endef
#else
.type lagvmv1_21,@function
#endif
lagvmv1_21:
    xor eax,eax
    .p2align 6
.Llagvmv1_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_21,.-lagvmv1_21
#endif

.p2align 12
.globl lagvmv1_30
#ifdef _WIN32
    .def lagvmv1_30; .scl 2; .type 32; .endef
#else
.type lagvmv1_30,@function
#endif
lagvmv1_30:
    xor eax,eax
    .p2align 6
.Llagvmv1_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_30,.-lagvmv1_30
#endif

.p2align 12
.globl lagvmv1_31
#ifdef _WIN32
    .def lagvmv1_31; .scl 2; .type 32; .endef
#else
.type lagvmv1_31,@function
#endif
lagvmv1_31:
    xor eax,eax
    .p2align 6
.Llagvmv1_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    mov r10,rcx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvmv1_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvmv1_31,.-lagvmv1_31
#endif

.p2align 12
.globl lagvlea1_00
#ifdef _WIN32
    .def lagvlea1_00; .scl 2; .type 32; .endef
#else
.type lagvlea1_00,@function
#endif
lagvlea1_00:
    xor eax,eax
    .p2align 6
.Llagvlea1_00:
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_00,.-lagvlea1_00
#endif

.p2align 12
.globl lagvlea1_01
#ifdef _WIN32
    .def lagvlea1_01; .scl 2; .type 32; .endef
#else
.type lagvlea1_01,@function
#endif
lagvlea1_01:
    xor eax,eax
    .p2align 6
.Llagvlea1_01:
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_01,.-lagvlea1_01
#endif

.p2align 12
.globl lagvlea1_10
#ifdef _WIN32
    .def lagvlea1_10; .scl 2; .type 32; .endef
#else
.type lagvlea1_10,@function
#endif
lagvlea1_10:
    xor eax,eax
    .p2align 6
.Llagvlea1_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_10,.-lagvlea1_10
#endif

.p2align 12
.globl lagvlea1_11
#ifdef _WIN32
    .def lagvlea1_11; .scl 2; .type 32; .endef
#else
.type lagvlea1_11,@function
#endif
lagvlea1_11:
    xor eax,eax
    .p2align 6
.Llagvlea1_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_11,.-lagvlea1_11
#endif

.p2align 12
.globl lagvlea1_20
#ifdef _WIN32
    .def lagvlea1_20; .scl 2; .type 32; .endef
#else
.type lagvlea1_20,@function
#endif
lagvlea1_20:
    xor eax,eax
    .p2align 6
.Llagvlea1_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_20,.-lagvlea1_20
#endif

.p2align 12
.globl lagvlea1_21
#ifdef _WIN32
    .def lagvlea1_21; .scl 2; .type 32; .endef
#else
.type lagvlea1_21,@function
#endif
lagvlea1_21:
    xor eax,eax
    .p2align 6
.Llagvlea1_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_21,.-lagvlea1_21
#endif

.p2align 12
.globl lagvlea1_30
#ifdef _WIN32
    .def lagvlea1_30; .scl 2; .type 32; .endef
#else
.type lagvlea1_30,@function
#endif
lagvlea1_30:
    xor eax,eax
    .p2align 6
.Llagvlea1_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_30,.-lagvlea1_30
#endif

.p2align 12
.globl lagvlea1_31
#ifdef _WIN32
    .def lagvlea1_31; .scl 2; .type 32; .endef
#else
.type lagvlea1_31,@function
#endif
lagvlea1_31:
    xor eax,eax
    .p2align 6
.Llagvlea1_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea1_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea1_31,.-lagvlea1_31
#endif

.p2align 12
.globl lagvlea2_00
#ifdef _WIN32
    .def lagvlea2_00; .scl 2; .type 32; .endef
#else
.type lagvlea2_00,@function
#endif
lagvlea2_00:
    xor eax,eax
    .p2align 6
.Llagvlea2_00:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_00,.-lagvlea2_00
#endif

.p2align 12
.globl lagvlea2_01
#ifdef _WIN32
    .def lagvlea2_01; .scl 2; .type 32; .endef
#else
.type lagvlea2_01,@function
#endif
lagvlea2_01:
    xor eax,eax
    .p2align 6
.Llagvlea2_01:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_01,.-lagvlea2_01
#endif

.p2align 12
.globl lagvlea2_10
#ifdef _WIN32
    .def lagvlea2_10; .scl 2; .type 32; .endef
#else
.type lagvlea2_10,@function
#endif
lagvlea2_10:
    xor eax,eax
    .p2align 6
.Llagvlea2_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_10,.-lagvlea2_10
#endif

.p2align 12
.globl lagvlea2_11
#ifdef _WIN32
    .def lagvlea2_11; .scl 2; .type 32; .endef
#else
.type lagvlea2_11,@function
#endif
lagvlea2_11:
    xor eax,eax
    .p2align 6
.Llagvlea2_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_11,.-lagvlea2_11
#endif

.p2align 12
.globl lagvlea2_20
#ifdef _WIN32
    .def lagvlea2_20; .scl 2; .type 32; .endef
#else
.type lagvlea2_20,@function
#endif
lagvlea2_20:
    xor eax,eax
    .p2align 6
.Llagvlea2_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_20,.-lagvlea2_20
#endif

.p2align 12
.globl lagvlea2_21
#ifdef _WIN32
    .def lagvlea2_21; .scl 2; .type 32; .endef
#else
.type lagvlea2_21,@function
#endif
lagvlea2_21:
    xor eax,eax
    .p2align 6
.Llagvlea2_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_21,.-lagvlea2_21
#endif

.p2align 12
.globl lagvlea2_30
#ifdef _WIN32
    .def lagvlea2_30; .scl 2; .type 32; .endef
#else
.type lagvlea2_30,@function
#endif
lagvlea2_30:
    xor eax,eax
    .p2align 6
.Llagvlea2_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_30,.-lagvlea2_30
#endif

.p2align 12
.globl lagvlea2_31
#ifdef _WIN32
    .def lagvlea2_31; .scl 2; .type 32; .endef
#else
.type lagvlea2_31,@function
#endif
lagvlea2_31:
    xor eax,eax
    .p2align 6
.Llagvlea2_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea2_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea2_31,.-lagvlea2_31
#endif

.p2align 12
.globl lagvlea3_00
#ifdef _WIN32
    .def lagvlea3_00; .scl 2; .type 32; .endef
#else
.type lagvlea3_00,@function
#endif
lagvlea3_00:
    xor eax,eax
    .p2align 6
.Llagvlea3_00:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_00,.-lagvlea3_00
#endif

.p2align 12
.globl lagvlea3_01
#ifdef _WIN32
    .def lagvlea3_01; .scl 2; .type 32; .endef
#else
.type lagvlea3_01,@function
#endif
lagvlea3_01:
    xor eax,eax
    .p2align 6
.Llagvlea3_01:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_01,.-lagvlea3_01
#endif

.p2align 12
.globl lagvlea3_10
#ifdef _WIN32
    .def lagvlea3_10; .scl 2; .type 32; .endef
#else
.type lagvlea3_10,@function
#endif
lagvlea3_10:
    xor eax,eax
    .p2align 6
.Llagvlea3_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_10,.-lagvlea3_10
#endif

.p2align 12
.globl lagvlea3_11
#ifdef _WIN32
    .def lagvlea3_11; .scl 2; .type 32; .endef
#else
.type lagvlea3_11,@function
#endif
lagvlea3_11:
    xor eax,eax
    .p2align 6
.Llagvlea3_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_11,.-lagvlea3_11
#endif

.p2align 12
.globl lagvlea3_20
#ifdef _WIN32
    .def lagvlea3_20; .scl 2; .type 32; .endef
#else
.type lagvlea3_20,@function
#endif
lagvlea3_20:
    xor eax,eax
    .p2align 6
.Llagvlea3_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_20,.-lagvlea3_20
#endif

.p2align 12
.globl lagvlea3_21
#ifdef _WIN32
    .def lagvlea3_21; .scl 2; .type 32; .endef
#else
.type lagvlea3_21,@function
#endif
lagvlea3_21:
    xor eax,eax
    .p2align 6
.Llagvlea3_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_21,.-lagvlea3_21
#endif

.p2align 12
.globl lagvlea3_30
#ifdef _WIN32
    .def lagvlea3_30; .scl 2; .type 32; .endef
#else
.type lagvlea3_30,@function
#endif
lagvlea3_30:
    xor eax,eax
    .p2align 6
.Llagvlea3_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_30,.-lagvlea3_30
#endif

.p2align 12
.globl lagvlea3_31
#ifdef _WIN32
    .def lagvlea3_31; .scl 2; .type 32; .endef
#else
.type lagvlea3_31,@function
#endif
lagvlea3_31:
    xor eax,eax
    .p2align 6
.Llagvlea3_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea3_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea3_31,.-lagvlea3_31
#endif

.p2align 12
.globl lagvlea4_00
#ifdef _WIN32
    .def lagvlea4_00; .scl 2; .type 32; .endef
#else
.type lagvlea4_00,@function
#endif
lagvlea4_00:
    xor eax,eax
    .p2align 6
.Llagvlea4_00:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_00,.-lagvlea4_00
#endif

.p2align 12
.globl lagvlea4_01
#ifdef _WIN32
    .def lagvlea4_01; .scl 2; .type 32; .endef
#else
.type lagvlea4_01,@function
#endif
lagvlea4_01:
    xor eax,eax
    .p2align 6
.Llagvlea4_01:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_01,.-lagvlea4_01
#endif

.p2align 12
.globl lagvlea4_10
#ifdef _WIN32
    .def lagvlea4_10; .scl 2; .type 32; .endef
#else
.type lagvlea4_10,@function
#endif
lagvlea4_10:
    xor eax,eax
    .p2align 6
.Llagvlea4_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_10,.-lagvlea4_10
#endif

.p2align 12
.globl lagvlea4_11
#ifdef _WIN32
    .def lagvlea4_11; .scl 2; .type 32; .endef
#else
.type lagvlea4_11,@function
#endif
lagvlea4_11:
    xor eax,eax
    .p2align 6
.Llagvlea4_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_11,.-lagvlea4_11
#endif

.p2align 12
.globl lagvlea4_20
#ifdef _WIN32
    .def lagvlea4_20; .scl 2; .type 32; .endef
#else
.type lagvlea4_20,@function
#endif
lagvlea4_20:
    xor eax,eax
    .p2align 6
.Llagvlea4_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_20,.-lagvlea4_20
#endif

.p2align 12
.globl lagvlea4_21
#ifdef _WIN32
    .def lagvlea4_21; .scl 2; .type 32; .endef
#else
.type lagvlea4_21,@function
#endif
lagvlea4_21:
    xor eax,eax
    .p2align 6
.Llagvlea4_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_21,.-lagvlea4_21
#endif

.p2align 12
.globl lagvlea4_30
#ifdef _WIN32
    .def lagvlea4_30; .scl 2; .type 32; .endef
#else
.type lagvlea4_30,@function
#endif
lagvlea4_30:
    xor eax,eax
    .p2align 6
.Llagvlea4_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_30,.-lagvlea4_30
#endif

.p2align 12
.globl lagvlea4_31
#ifdef _WIN32
    .def lagvlea4_31; .scl 2; .type 32; .endef
#else
.type lagvlea4_31,@function
#endif
lagvlea4_31:
    xor eax,eax
    .p2align 6
.Llagvlea4_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea4_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea4_31,.-lagvlea4_31
#endif

.p2align 12
.globl lagvlea6_00
#ifdef _WIN32
    .def lagvlea6_00; .scl 2; .type 32; .endef
#else
.type lagvlea6_00,@function
#endif
lagvlea6_00:
    xor eax,eax
    .p2align 6
.Llagvlea6_00:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_00,.-lagvlea6_00
#endif

.p2align 12
.globl lagvlea6_01
#ifdef _WIN32
    .def lagvlea6_01; .scl 2; .type 32; .endef
#else
.type lagvlea6_01,@function
#endif
lagvlea6_01:
    xor eax,eax
    .p2align 6
.Llagvlea6_01:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_01,.-lagvlea6_01
#endif

.p2align 12
.globl lagvlea6_10
#ifdef _WIN32
    .def lagvlea6_10; .scl 2; .type 32; .endef
#else
.type lagvlea6_10,@function
#endif
lagvlea6_10:
    xor eax,eax
    .p2align 6
.Llagvlea6_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_10,.-lagvlea6_10
#endif

.p2align 12
.globl lagvlea6_11
#ifdef _WIN32
    .def lagvlea6_11; .scl 2; .type 32; .endef
#else
.type lagvlea6_11,@function
#endif
lagvlea6_11:
    xor eax,eax
    .p2align 6
.Llagvlea6_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_11,.-lagvlea6_11
#endif

.p2align 12
.globl lagvlea6_20
#ifdef _WIN32
    .def lagvlea6_20; .scl 2; .type 32; .endef
#else
.type lagvlea6_20,@function
#endif
lagvlea6_20:
    xor eax,eax
    .p2align 6
.Llagvlea6_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_20,.-lagvlea6_20
#endif

.p2align 12
.globl lagvlea6_21
#ifdef _WIN32
    .def lagvlea6_21; .scl 2; .type 32; .endef
#else
.type lagvlea6_21,@function
#endif
lagvlea6_21:
    xor eax,eax
    .p2align 6
.Llagvlea6_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_21,.-lagvlea6_21
#endif

.p2align 12
.globl lagvlea6_30
#ifdef _WIN32
    .def lagvlea6_30; .scl 2; .type 32; .endef
#else
.type lagvlea6_30,@function
#endif
lagvlea6_30:
    xor eax,eax
    .p2align 6
.Llagvlea6_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_30,.-lagvlea6_30
#endif

.p2align 12
.globl lagvlea6_31
#ifdef _WIN32
    .def lagvlea6_31; .scl 2; .type 32; .endef
#else
.type lagvlea6_31,@function
#endif
lagvlea6_31:
    xor eax,eax
    .p2align 6
.Llagvlea6_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea6_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea6_31,.-lagvlea6_31
#endif

.p2align 12
.globl lagvlea8_00
#ifdef _WIN32
    .def lagvlea8_00; .scl 2; .type 32; .endef
#else
.type lagvlea8_00,@function
#endif
lagvlea8_00:
    xor eax,eax
    .p2align 6
.Llagvlea8_00:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_00,.-lagvlea8_00
#endif

.p2align 12
.globl lagvlea8_01
#ifdef _WIN32
    .def lagvlea8_01; .scl 2; .type 32; .endef
#else
.type lagvlea8_01,@function
#endif
lagvlea8_01:
    xor eax,eax
    .p2align 6
.Llagvlea8_01:
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_01,.-lagvlea8_01
#endif

.p2align 12
.globl lagvlea8_10
#ifdef _WIN32
    .def lagvlea8_10; .scl 2; .type 32; .endef
#else
.type lagvlea8_10,@function
#endif
lagvlea8_10:
    xor eax,eax
    .p2align 6
.Llagvlea8_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_10,.-lagvlea8_10
#endif

.p2align 12
.globl lagvlea8_11
#ifdef _WIN32
    .def lagvlea8_11; .scl 2; .type 32; .endef
#else
.type lagvlea8_11,@function
#endif
lagvlea8_11:
    xor eax,eax
    .p2align 6
.Llagvlea8_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_11,.-lagvlea8_11
#endif

.p2align 12
.globl lagvlea8_20
#ifdef _WIN32
    .def lagvlea8_20; .scl 2; .type 32; .endef
#else
.type lagvlea8_20,@function
#endif
lagvlea8_20:
    xor eax,eax
    .p2align 6
.Llagvlea8_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_20,.-lagvlea8_20
#endif

.p2align 12
.globl lagvlea8_21
#ifdef _WIN32
    .def lagvlea8_21; .scl 2; .type 32; .endef
#else
.type lagvlea8_21,@function
#endif
lagvlea8_21:
    xor eax,eax
    .p2align 6
.Llagvlea8_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_21,.-lagvlea8_21
#endif

.p2align 12
.globl lagvlea8_30
#ifdef _WIN32
    .def lagvlea8_30; .scl 2; .type 32; .endef
#else
.type lagvlea8_30,@function
#endif
lagvlea8_30:
    xor eax,eax
    .p2align 6
.Llagvlea8_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_30,.-lagvlea8_30
#endif

.p2align 12
.globl lagvlea8_31
#ifdef _WIN32
    .def lagvlea8_31; .scl 2; .type 32; .endef
#else
.type lagvlea8_31,@function
#endif
lagvlea8_31:
    xor eax,eax
    .p2align 6
.Llagvlea8_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    lea r10,[r10]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvlea8_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvlea8_31,.-lagvlea8_31
#endif

.p2align 12
.globl lagvimul1_00
#ifdef _WIN32
    .def lagvimul1_00; .scl 2; .type 32; .endef
#else
.type lagvimul1_00,@function
#endif
lagvimul1_00:
    xor eax,eax
    .p2align 6
.Llagvimul1_00:
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_00,.-lagvimul1_00
#endif

.p2align 12
.globl lagvimul1_01
#ifdef _WIN32
    .def lagvimul1_01; .scl 2; .type 32; .endef
#else
.type lagvimul1_01,@function
#endif
lagvimul1_01:
    xor eax,eax
    .p2align 6
.Llagvimul1_01:
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_01,.-lagvimul1_01
#endif

.p2align 12
.globl lagvimul1_10
#ifdef _WIN32
    .def lagvimul1_10; .scl 2; .type 32; .endef
#else
.type lagvimul1_10,@function
#endif
lagvimul1_10:
    xor eax,eax
    .p2align 6
.Llagvimul1_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_10,.-lagvimul1_10
#endif

.p2align 12
.globl lagvimul1_11
#ifdef _WIN32
    .def lagvimul1_11; .scl 2; .type 32; .endef
#else
.type lagvimul1_11,@function
#endif
lagvimul1_11:
    xor eax,eax
    .p2align 6
.Llagvimul1_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_11,.-lagvimul1_11
#endif

.p2align 12
.globl lagvimul1_20
#ifdef _WIN32
    .def lagvimul1_20; .scl 2; .type 32; .endef
#else
.type lagvimul1_20,@function
#endif
lagvimul1_20:
    xor eax,eax
    .p2align 6
.Llagvimul1_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_20,.-lagvimul1_20
#endif

.p2align 12
.globl lagvimul1_21
#ifdef _WIN32
    .def lagvimul1_21; .scl 2; .type 32; .endef
#else
.type lagvimul1_21,@function
#endif
lagvimul1_21:
    xor eax,eax
    .p2align 6
.Llagvimul1_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_21,.-lagvimul1_21
#endif

.p2align 12
.globl lagvimul1_30
#ifdef _WIN32
    .def lagvimul1_30; .scl 2; .type 32; .endef
#else
.type lagvimul1_30,@function
#endif
lagvimul1_30:
    xor eax,eax
    .p2align 6
.Llagvimul1_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_30,.-lagvimul1_30
#endif

.p2align 12
.globl lagvimul1_31
#ifdef _WIN32
    .def lagvimul1_31; .scl 2; .type 32; .endef
#else
.type lagvimul1_31,@function
#endif
lagvimul1_31:
    xor eax,eax
    .p2align 6
.Llagvimul1_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul1_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul1_31,.-lagvimul1_31
#endif

.p2align 12
.globl lagvimul2_00
#ifdef _WIN32
    .def lagvimul2_00; .scl 2; .type 32; .endef
#else
.type lagvimul2_00,@function
#endif
lagvimul2_00:
    xor eax,eax
    .p2align 6
.Llagvimul2_00:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_00,.-lagvimul2_00
#endif

.p2align 12
.globl lagvimul2_01
#ifdef _WIN32
    .def lagvimul2_01; .scl 2; .type 32; .endef
#else
.type lagvimul2_01,@function
#endif
lagvimul2_01:
    xor eax,eax
    .p2align 6
.Llagvimul2_01:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_01,.-lagvimul2_01
#endif

.p2align 12
.globl lagvimul2_10
#ifdef _WIN32
    .def lagvimul2_10; .scl 2; .type 32; .endef
#else
.type lagvimul2_10,@function
#endif
lagvimul2_10:
    xor eax,eax
    .p2align 6
.Llagvimul2_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_10,.-lagvimul2_10
#endif

.p2align 12
.globl lagvimul2_11
#ifdef _WIN32
    .def lagvimul2_11; .scl 2; .type 32; .endef
#else
.type lagvimul2_11,@function
#endif
lagvimul2_11:
    xor eax,eax
    .p2align 6
.Llagvimul2_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_11,.-lagvimul2_11
#endif

.p2align 12
.globl lagvimul2_20
#ifdef _WIN32
    .def lagvimul2_20; .scl 2; .type 32; .endef
#else
.type lagvimul2_20,@function
#endif
lagvimul2_20:
    xor eax,eax
    .p2align 6
.Llagvimul2_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_20,.-lagvimul2_20
#endif

.p2align 12
.globl lagvimul2_21
#ifdef _WIN32
    .def lagvimul2_21; .scl 2; .type 32; .endef
#else
.type lagvimul2_21,@function
#endif
lagvimul2_21:
    xor eax,eax
    .p2align 6
.Llagvimul2_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_21,.-lagvimul2_21
#endif

.p2align 12
.globl lagvimul2_30
#ifdef _WIN32
    .def lagvimul2_30; .scl 2; .type 32; .endef
#else
.type lagvimul2_30,@function
#endif
lagvimul2_30:
    xor eax,eax
    .p2align 6
.Llagvimul2_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_30,.-lagvimul2_30
#endif

.p2align 12
.globl lagvimul2_31
#ifdef _WIN32
    .def lagvimul2_31; .scl 2; .type 32; .endef
#else
.type lagvimul2_31,@function
#endif
lagvimul2_31:
    xor eax,eax
    .p2align 6
.Llagvimul2_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul2_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul2_31,.-lagvimul2_31
#endif

.p2align 12
.globl lagvimul3_00
#ifdef _WIN32
    .def lagvimul3_00; .scl 2; .type 32; .endef
#else
.type lagvimul3_00,@function
#endif
lagvimul3_00:
    xor eax,eax
    .p2align 6
.Llagvimul3_00:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_00,.-lagvimul3_00
#endif

.p2align 12
.globl lagvimul3_01
#ifdef _WIN32
    .def lagvimul3_01; .scl 2; .type 32; .endef
#else
.type lagvimul3_01,@function
#endif
lagvimul3_01:
    xor eax,eax
    .p2align 6
.Llagvimul3_01:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_01,.-lagvimul3_01
#endif

.p2align 12
.globl lagvimul3_10
#ifdef _WIN32
    .def lagvimul3_10; .scl 2; .type 32; .endef
#else
.type lagvimul3_10,@function
#endif
lagvimul3_10:
    xor eax,eax
    .p2align 6
.Llagvimul3_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_10,.-lagvimul3_10
#endif

.p2align 12
.globl lagvimul3_11
#ifdef _WIN32
    .def lagvimul3_11; .scl 2; .type 32; .endef
#else
.type lagvimul3_11,@function
#endif
lagvimul3_11:
    xor eax,eax
    .p2align 6
.Llagvimul3_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_11,.-lagvimul3_11
#endif

.p2align 12
.globl lagvimul3_20
#ifdef _WIN32
    .def lagvimul3_20; .scl 2; .type 32; .endef
#else
.type lagvimul3_20,@function
#endif
lagvimul3_20:
    xor eax,eax
    .p2align 6
.Llagvimul3_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_20,.-lagvimul3_20
#endif

.p2align 12
.globl lagvimul3_21
#ifdef _WIN32
    .def lagvimul3_21; .scl 2; .type 32; .endef
#else
.type lagvimul3_21,@function
#endif
lagvimul3_21:
    xor eax,eax
    .p2align 6
.Llagvimul3_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_21,.-lagvimul3_21
#endif

.p2align 12
.globl lagvimul3_30
#ifdef _WIN32
    .def lagvimul3_30; .scl 2; .type 32; .endef
#else
.type lagvimul3_30,@function
#endif
lagvimul3_30:
    xor eax,eax
    .p2align 6
.Llagvimul3_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_30,.-lagvimul3_30
#endif

.p2align 12
.globl lagvimul3_31
#ifdef _WIN32
    .def lagvimul3_31; .scl 2; .type 32; .endef
#else
.type lagvimul3_31,@function
#endif
lagvimul3_31:
    xor eax,eax
    .p2align 6
.Llagvimul3_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul3_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul3_31,.-lagvimul3_31
#endif

.p2align 12
.globl lagvimul4_00
#ifdef _WIN32
    .def lagvimul4_00; .scl 2; .type 32; .endef
#else
.type lagvimul4_00,@function
#endif
lagvimul4_00:
    xor eax,eax
    .p2align 6
.Llagvimul4_00:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_00,.-lagvimul4_00
#endif

.p2align 12
.globl lagvimul4_01
#ifdef _WIN32
    .def lagvimul4_01; .scl 2; .type 32; .endef
#else
.type lagvimul4_01,@function
#endif
lagvimul4_01:
    xor eax,eax
    .p2align 6
.Llagvimul4_01:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_01,.-lagvimul4_01
#endif

.p2align 12
.globl lagvimul4_10
#ifdef _WIN32
    .def lagvimul4_10; .scl 2; .type 32; .endef
#else
.type lagvimul4_10,@function
#endif
lagvimul4_10:
    xor eax,eax
    .p2align 6
.Llagvimul4_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_10,.-lagvimul4_10
#endif

.p2align 12
.globl lagvimul4_11
#ifdef _WIN32
    .def lagvimul4_11; .scl 2; .type 32; .endef
#else
.type lagvimul4_11,@function
#endif
lagvimul4_11:
    xor eax,eax
    .p2align 6
.Llagvimul4_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_11,.-lagvimul4_11
#endif

.p2align 12
.globl lagvimul4_20
#ifdef _WIN32
    .def lagvimul4_20; .scl 2; .type 32; .endef
#else
.type lagvimul4_20,@function
#endif
lagvimul4_20:
    xor eax,eax
    .p2align 6
.Llagvimul4_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_20,.-lagvimul4_20
#endif

.p2align 12
.globl lagvimul4_21
#ifdef _WIN32
    .def lagvimul4_21; .scl 2; .type 32; .endef
#else
.type lagvimul4_21,@function
#endif
lagvimul4_21:
    xor eax,eax
    .p2align 6
.Llagvimul4_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_21,.-lagvimul4_21
#endif

.p2align 12
.globl lagvimul4_30
#ifdef _WIN32
    .def lagvimul4_30; .scl 2; .type 32; .endef
#else
.type lagvimul4_30,@function
#endif
lagvimul4_30:
    xor eax,eax
    .p2align 6
.Llagvimul4_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_30,.-lagvimul4_30
#endif

.p2align 12
.globl lagvimul4_31
#ifdef _WIN32
    .def lagvimul4_31; .scl 2; .type 32; .endef
#else
.type lagvimul4_31,@function
#endif
lagvimul4_31:
    xor eax,eax
    .p2align 6
.Llagvimul4_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul4_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul4_31,.-lagvimul4_31
#endif

.p2align 12
.globl lagvimul6_00
#ifdef _WIN32
    .def lagvimul6_00; .scl 2; .type 32; .endef
#else
.type lagvimul6_00,@function
#endif
lagvimul6_00:
    xor eax,eax
    .p2align 6
.Llagvimul6_00:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_00,.-lagvimul6_00
#endif

.p2align 12
.globl lagvimul6_01
#ifdef _WIN32
    .def lagvimul6_01; .scl 2; .type 32; .endef
#else
.type lagvimul6_01,@function
#endif
lagvimul6_01:
    xor eax,eax
    .p2align 6
.Llagvimul6_01:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_01,.-lagvimul6_01
#endif

.p2align 12
.globl lagvimul6_10
#ifdef _WIN32
    .def lagvimul6_10; .scl 2; .type 32; .endef
#else
.type lagvimul6_10,@function
#endif
lagvimul6_10:
    xor eax,eax
    .p2align 6
.Llagvimul6_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_10,.-lagvimul6_10
#endif

.p2align 12
.globl lagvimul6_11
#ifdef _WIN32
    .def lagvimul6_11; .scl 2; .type 32; .endef
#else
.type lagvimul6_11,@function
#endif
lagvimul6_11:
    xor eax,eax
    .p2align 6
.Llagvimul6_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_11,.-lagvimul6_11
#endif

.p2align 12
.globl lagvimul6_20
#ifdef _WIN32
    .def lagvimul6_20; .scl 2; .type 32; .endef
#else
.type lagvimul6_20,@function
#endif
lagvimul6_20:
    xor eax,eax
    .p2align 6
.Llagvimul6_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_20,.-lagvimul6_20
#endif

.p2align 12
.globl lagvimul6_21
#ifdef _WIN32
    .def lagvimul6_21; .scl 2; .type 32; .endef
#else
.type lagvimul6_21,@function
#endif
lagvimul6_21:
    xor eax,eax
    .p2align 6
.Llagvimul6_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_21,.-lagvimul6_21
#endif

.p2align 12
.globl lagvimul6_30
#ifdef _WIN32
    .def lagvimul6_30; .scl 2; .type 32; .endef
#else
.type lagvimul6_30,@function
#endif
lagvimul6_30:
    xor eax,eax
    .p2align 6
.Llagvimul6_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_30,.-lagvimul6_30
#endif

.p2align 12
.globl lagvimul6_31
#ifdef _WIN32
    .def lagvimul6_31; .scl 2; .type 32; .endef
#else
.type lagvimul6_31,@function
#endif
lagvimul6_31:
    xor eax,eax
    .p2align 6
.Llagvimul6_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul6_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul6_31,.-lagvimul6_31
#endif

.p2align 12
.globl lagvimul8_00
#ifdef _WIN32
    .def lagvimul8_00; .scl 2; .type 32; .endef
#else
.type lagvimul8_00,@function
#endif
lagvimul8_00:
    xor eax,eax
    .p2align 6
.Llagvimul8_00:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_00
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_00,.-lagvimul8_00
#endif

.p2align 12
.globl lagvimul8_01
#ifdef _WIN32
    .def lagvimul8_01; .scl 2; .type 32; .endef
#else
.type lagvimul8_01,@function
#endif
lagvimul8_01:
    xor eax,eax
    .p2align 6
.Llagvimul8_01:
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[r10+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_01
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_01,.-lagvimul8_01
#endif

.p2align 12
.globl lagvimul8_10
#ifdef _WIN32
    .def lagvimul8_10; .scl 2; .type 32; .endef
#else
.type lagvimul8_10,@function
#endif
lagvimul8_10:
    xor eax,eax
    .p2align 6
.Llagvimul8_10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_10
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_10,.-lagvimul8_10
#endif

.p2align 12
.globl lagvimul8_11
#ifdef _WIN32
    .def lagvimul8_11; .scl 2; .type 32; .endef
#else
.type lagvimul8_11,@function
#endif
lagvimul8_11:
    xor eax,eax
    .p2align 6
.Llagvimul8_11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[r10+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_11
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_11,.-lagvimul8_11
#endif

.p2align 12
.globl lagvimul8_20
#ifdef _WIN32
    .def lagvimul8_20; .scl 2; .type 32; .endef
#else
.type lagvimul8_20,@function
#endif
lagvimul8_20:
    xor eax,eax
    .p2align 6
.Llagvimul8_20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_20
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_20,.-lagvimul8_20
#endif

.p2align 12
.globl lagvimul8_21
#ifdef _WIN32
    .def lagvimul8_21; .scl 2; .type 32; .endef
#else
.type lagvimul8_21,@function
#endif
lagvimul8_21:
    xor eax,eax
    .p2align 6
.Llagvimul8_21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[r10+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_21
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_21,.-lagvimul8_21
#endif

.p2align 12
.globl lagvimul8_30
#ifdef _WIN32
    .def lagvimul8_30; .scl 2; .type 32; .endef
#else
.type lagvimul8_30,@function
#endif
lagvimul8_30:
    xor eax,eax
    .p2align 6
.Llagvimul8_30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_30
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_30,.-lagvimul8_30
#endif

.p2align 12
.globl lagvimul8_31
#ifdef _WIN32
    .def lagvimul8_31; .scl 2; .type 32; .endef
#else
.type lagvimul8_31,@function
#endif
lagvimul8_31:
    xor eax,eax
    .p2align 6
.Llagvimul8_31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rcx
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    imul r10,r10,1
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Llagvimul8_31
    vzeroupper
    ret
#ifndef _WIN32
.size lagvimul8_31,.-lagvimul8_31
#endif

.p2align 12
.globl maskidx00
#ifdef _WIN32
    .def maskidx00; .scl 2; .type 32; .endef
#else
.type maskidx00,@function
#endif
maskidx00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx00
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx00,.-maskidx00
#endif

.p2align 12
.globl maskidx01
#ifdef _WIN32
    .def maskidx01; .scl 2; .type 32; .endef
#else
.type maskidx01,@function
#endif
maskidx01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx01
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx01,.-maskidx01
#endif

.p2align 12
.globl maskidx02
#ifdef _WIN32
    .def maskidx02; .scl 2; .type 32; .endef
#else
.type maskidx02,@function
#endif
maskidx02:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx02:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx02
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx02,.-maskidx02
#endif

.p2align 12
.globl maskidx03
#ifdef _WIN32
    .def maskidx03; .scl 2; .type 32; .endef
#else
.type maskidx03,@function
#endif
maskidx03:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx03:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx03
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx03,.-maskidx03
#endif

.p2align 12
.globl maskidx04
#ifdef _WIN32
    .def maskidx04; .scl 2; .type 32; .endef
#else
.type maskidx04,@function
#endif
maskidx04:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx04:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx04
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx04,.-maskidx04
#endif

.p2align 12
.globl maskidx05
#ifdef _WIN32
    .def maskidx05; .scl 2; .type 32; .endef
#else
.type maskidx05,@function
#endif
maskidx05:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx05:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx05
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx05,.-maskidx05
#endif

.p2align 12
.globl maskidx06
#ifdef _WIN32
    .def maskidx06; .scl 2; .type 32; .endef
#else
.type maskidx06,@function
#endif
maskidx06:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx06:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx06
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx06,.-maskidx06
#endif

.p2align 12
.globl maskidx07
#ifdef _WIN32
    .def maskidx07; .scl 2; .type 32; .endef
#else
.type maskidx07,@function
#endif
maskidx07:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx07:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx07
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx07,.-maskidx07
#endif

.p2align 12
.globl maskidx08
#ifdef _WIN32
    .def maskidx08; .scl 2; .type 32; .endef
#else
.type maskidx08,@function
#endif
maskidx08:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx08:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx08
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx08,.-maskidx08
#endif

.p2align 12
.globl maskidx09
#ifdef _WIN32
    .def maskidx09; .scl 2; .type 32; .endef
#else
.type maskidx09,@function
#endif
maskidx09:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx09:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx09
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx09,.-maskidx09
#endif

.p2align 12
.globl maskidx10
#ifdef _WIN32
    .def maskidx10; .scl 2; .type 32; .endef
#else
.type maskidx10,@function
#endif
maskidx10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx10:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx10
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx10,.-maskidx10
#endif

.p2align 12
.globl maskidx11
#ifdef _WIN32
    .def maskidx11; .scl 2; .type 32; .endef
#else
.type maskidx11,@function
#endif
maskidx11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx11:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx11
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx11,.-maskidx11
#endif

.p2align 12
.globl maskidx12
#ifdef _WIN32
    .def maskidx12; .scl 2; .type 32; .endef
#else
.type maskidx12,@function
#endif
maskidx12:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx12:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx12
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx12,.-maskidx12
#endif

.p2align 12
.globl maskidx13
#ifdef _WIN32
    .def maskidx13; .scl 2; .type 32; .endef
#else
.type maskidx13,@function
#endif
maskidx13:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx13:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx13
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx13,.-maskidx13
#endif

.p2align 12
.globl maskidx14
#ifdef _WIN32
    .def maskidx14; .scl 2; .type 32; .endef
#else
.type maskidx14,@function
#endif
maskidx14:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx14:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx14
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx14,.-maskidx14
#endif

.p2align 12
.globl maskidx15
#ifdef _WIN32
    .def maskidx15; .scl 2; .type 32; .endef
#else
.type maskidx15,@function
#endif
maskidx15:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Lmaskidx15:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskidx15
    vzeroupper
    ret
#ifndef _WIN32
.size maskidx15,.-maskidx15
#endif

.p2align 12
.globl maskstub00
#ifdef _WIN32
    .def maskstub00; .scl 2; .type 32; .endef
#else
.type maskstub00,@function
#endif
maskstub00:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub00:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub00
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub00,.-maskstub00
#endif

.p2align 12
.globl maskstub01
#ifdef _WIN32
    .def maskstub01; .scl 2; .type 32; .endef
#else
.type maskstub01,@function
#endif
maskstub01:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub01:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub01
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub01,.-maskstub01
#endif

.p2align 12
.globl maskstub02
#ifdef _WIN32
    .def maskstub02; .scl 2; .type 32; .endef
#else
.type maskstub02,@function
#endif
maskstub02:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub02:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub02
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub02,.-maskstub02
#endif

.p2align 12
.globl maskstub03
#ifdef _WIN32
    .def maskstub03; .scl 2; .type 32; .endef
#else
.type maskstub03,@function
#endif
maskstub03:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub03:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub03
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub03,.-maskstub03
#endif

.p2align 12
.globl maskstub04
#ifdef _WIN32
    .def maskstub04; .scl 2; .type 32; .endef
#else
.type maskstub04,@function
#endif
maskstub04:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub04:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub04
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub04,.-maskstub04
#endif

.p2align 12
.globl maskstub05
#ifdef _WIN32
    .def maskstub05; .scl 2; .type 32; .endef
#else
.type maskstub05,@function
#endif
maskstub05:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub05:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub05
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub05,.-maskstub05
#endif

.p2align 12
.globl maskstub06
#ifdef _WIN32
    .def maskstub06; .scl 2; .type 32; .endef
#else
.type maskstub06,@function
#endif
maskstub06:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub06:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub06
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub06,.-maskstub06
#endif

.p2align 12
.globl maskstub07
#ifdef _WIN32
    .def maskstub07; .scl 2; .type 32; .endef
#else
.type maskstub07,@function
#endif
maskstub07:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub07:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub07
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub07,.-maskstub07
#endif

.p2align 12
.globl maskstub08
#ifdef _WIN32
    .def maskstub08; .scl 2; .type 32; .endef
#else
.type maskstub08,@function
#endif
maskstub08:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub08:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub08
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub08,.-maskstub08
#endif

.p2align 12
.globl maskstub09
#ifdef _WIN32
    .def maskstub09; .scl 2; .type 32; .endef
#else
.type maskstub09,@function
#endif
maskstub09:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub09:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub09
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub09,.-maskstub09
#endif

.p2align 12
.globl maskstub10
#ifdef _WIN32
    .def maskstub10; .scl 2; .type 32; .endef
#else
.type maskstub10,@function
#endif
maskstub10:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub10:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub10
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub10,.-maskstub10
#endif

.p2align 12
.globl maskstub11
#ifdef _WIN32
    .def maskstub11; .scl 2; .type 32; .endef
#else
.type maskstub11,@function
#endif
maskstub11:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub11:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub11
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub11,.-maskstub11
#endif

.p2align 12
.globl maskstub12
#ifdef _WIN32
    .def maskstub12; .scl 2; .type 32; .endef
#else
.type maskstub12,@function
#endif
maskstub12:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub12:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub12
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub12,.-maskstub12
#endif

.p2align 12
.globl maskstub13
#ifdef _WIN32
    .def maskstub13; .scl 2; .type 32; .endef
#else
.type maskstub13,@function
#endif
maskstub13:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub13:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub13
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub13,.-maskstub13
#endif

.p2align 12
.globl maskstub14
#ifdef _WIN32
    .def maskstub14; .scl 2; .type 32; .endef
#else
.type maskstub14,@function
#endif
maskstub14:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub14:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub14
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub14,.-maskstub14
#endif

.p2align 12
.globl maskstub15
#ifdef _WIN32
    .def maskstub15; .scl 2; .type 32; .endef
#else
.type maskstub15,@function
#endif
maskstub15:
    xor eax,eax
    mov r9d,4095
    mov r10,rdx
    .p2align 6
.Lmaskstub15:
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r11,rdx
    test rax,r9
    cmovz r11,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lmaskstub15
    vzeroupper
    ret
#ifndef _WIN32
.size maskstub15,.-maskstub15
#endif

.p2align 12
.globl pfprefetcht000
#ifdef _WIN32
    .def pfprefetcht000; .scl 2; .type 32; .endef
#else
.type pfprefetcht000,@function
#endif
pfprefetcht000:
    xor eax,eax
    .p2align 6
.Lpfprefetcht000:
    prefetcht0 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht000
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht000,.-pfprefetcht000
#endif

.p2align 12
.globl pfprefetcht001
#ifdef _WIN32
    .def pfprefetcht001; .scl 2; .type 32; .endef
#else
.type pfprefetcht001,@function
#endif
pfprefetcht001:
    xor eax,eax
    .p2align 6
.Lpfprefetcht001:
    prefetcht0 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht001
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht001,.-pfprefetcht001
#endif

.p2align 12
.globl pfprefetcht100
#ifdef _WIN32
    .def pfprefetcht100; .scl 2; .type 32; .endef
#else
.type pfprefetcht100,@function
#endif
pfprefetcht100:
    xor eax,eax
    .p2align 6
.Lpfprefetcht100:
    prefetcht1 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht100
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht100,.-pfprefetcht100
#endif

.p2align 12
.globl pfprefetcht101
#ifdef _WIN32
    .def pfprefetcht101; .scl 2; .type 32; .endef
#else
.type pfprefetcht101,@function
#endif
pfprefetcht101:
    xor eax,eax
    .p2align 6
.Lpfprefetcht101:
    prefetcht1 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht101
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht101,.-pfprefetcht101
#endif

.p2align 12
.globl pflea00
#ifdef _WIN32
    .def pflea00; .scl 2; .type 32; .endef
#else
.type pflea00,@function
#endif
pflea00:
    xor eax,eax
    .p2align 6
.Lpflea00:
    lea r11,[r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea00
    vzeroupper
    ret
#ifndef _WIN32
.size pflea00,.-pflea00
#endif

.p2align 12
.globl pflea01
#ifdef _WIN32
    .def pflea01; .scl 2; .type 32; .endef
#else
.type pflea01,@function
#endif
pflea01:
    xor eax,eax
    .p2align 6
.Lpflea01:
    lea r11,[r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea01
    vzeroupper
    ret
#ifndef _WIN32
.size pflea01,.-pflea01
#endif

.p2align 12
.globl pfprefetchnta00
#ifdef _WIN32
    .def pfprefetchnta00; .scl 2; .type 32; .endef
#else
.type pfprefetchnta00,@function
#endif
pfprefetchnta00:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta00:
    prefetchnta [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta00
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta00,.-pfprefetchnta00
#endif

.p2align 12
.globl pfprefetchnta01
#ifdef _WIN32
    .def pfprefetchnta01; .scl 2; .type 32; .endef
#else
.type pfprefetchnta01,@function
#endif
pfprefetchnta01:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta01:
    prefetchnta [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta01
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta01,.-pfprefetchnta01
#endif

.p2align 12
.globl pfprefetcht010
#ifdef _WIN32
    .def pfprefetcht010; .scl 2; .type 32; .endef
#else
.type pfprefetcht010,@function
#endif
pfprefetcht010:
    xor eax,eax
    .p2align 6
.Lpfprefetcht010:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht0 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht010
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht010,.-pfprefetcht010
#endif

.p2align 12
.globl pfprefetcht011
#ifdef _WIN32
    .def pfprefetcht011; .scl 2; .type 32; .endef
#else
.type pfprefetcht011,@function
#endif
pfprefetcht011:
    xor eax,eax
    .p2align 6
.Lpfprefetcht011:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht0 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht011
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht011,.-pfprefetcht011
#endif

.p2align 12
.globl pfprefetcht110
#ifdef _WIN32
    .def pfprefetcht110; .scl 2; .type 32; .endef
#else
.type pfprefetcht110,@function
#endif
pfprefetcht110:
    xor eax,eax
    .p2align 6
.Lpfprefetcht110:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht1 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht110
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht110,.-pfprefetcht110
#endif

.p2align 12
.globl pfprefetcht111
#ifdef _WIN32
    .def pfprefetcht111; .scl 2; .type 32; .endef
#else
.type pfprefetcht111,@function
#endif
pfprefetcht111:
    xor eax,eax
    .p2align 6
.Lpfprefetcht111:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetcht1 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht111
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht111,.-pfprefetcht111
#endif

.p2align 12
.globl pflea10
#ifdef _WIN32
    .def pflea10; .scl 2; .type 32; .endef
#else
.type pflea10,@function
#endif
pflea10:
    xor eax,eax
    .p2align 6
.Lpflea10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea10
    vzeroupper
    ret
#ifndef _WIN32
.size pflea10,.-pflea10
#endif

.p2align 12
.globl pflea11
#ifdef _WIN32
    .def pflea11; .scl 2; .type 32; .endef
#else
.type pflea11,@function
#endif
pflea11:
    xor eax,eax
    .p2align 6
.Lpflea11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    lea r11,[r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea11
    vzeroupper
    ret
#ifndef _WIN32
.size pflea11,.-pflea11
#endif

.p2align 12
.globl pfprefetchnta10
#ifdef _WIN32
    .def pfprefetchnta10; .scl 2; .type 32; .endef
#else
.type pfprefetchnta10,@function
#endif
pfprefetchnta10:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetchnta [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta10
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta10,.-pfprefetchnta10
#endif

.p2align 12
.globl pfprefetchnta11
#ifdef _WIN32
    .def pfprefetchnta11; .scl 2; .type 32; .endef
#else
.type pfprefetchnta11,@function
#endif
pfprefetchnta11:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    prefetchnta [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta11
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta11,.-pfprefetchnta11
#endif

.p2align 12
.globl pfprefetcht020
#ifdef _WIN32
    .def pfprefetcht020; .scl 2; .type 32; .endef
#else
.type pfprefetcht020,@function
#endif
pfprefetcht020:
    xor eax,eax
    .p2align 6
.Lpfprefetcht020:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht0 [r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht020
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht020,.-pfprefetcht020
#endif

.p2align 12
.globl pfprefetcht021
#ifdef _WIN32
    .def pfprefetcht021; .scl 2; .type 32; .endef
#else
.type pfprefetcht021,@function
#endif
pfprefetcht021:
    xor eax,eax
    .p2align 6
.Lpfprefetcht021:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht0 [r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht021
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht021,.-pfprefetcht021
#endif

.p2align 12
.globl pfprefetcht120
#ifdef _WIN32
    .def pfprefetcht120; .scl 2; .type 32; .endef
#else
.type pfprefetcht120,@function
#endif
pfprefetcht120:
    xor eax,eax
    .p2align 6
.Lpfprefetcht120:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht1 [r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht120
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht120,.-pfprefetcht120
#endif

.p2align 12
.globl pfprefetcht121
#ifdef _WIN32
    .def pfprefetcht121; .scl 2; .type 32; .endef
#else
.type pfprefetcht121,@function
#endif
pfprefetcht121:
    xor eax,eax
    .p2align 6
.Lpfprefetcht121:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetcht1 [r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht121
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht121,.-pfprefetcht121
#endif

.p2align 12
.globl pflea20
#ifdef _WIN32
    .def pflea20; .scl 2; .type 32; .endef
#else
.type pflea20,@function
#endif
pflea20:
    xor eax,eax
    .p2align 6
.Lpflea20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea20
    vzeroupper
    ret
#ifndef _WIN32
.size pflea20,.-pflea20
#endif

.p2align 12
.globl pflea21
#ifdef _WIN32
    .def pflea21; .scl 2; .type 32; .endef
#else
.type pflea21,@function
#endif
pflea21:
    xor eax,eax
    .p2align 6
.Lpflea21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r11,[r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea21
    vzeroupper
    ret
#ifndef _WIN32
.size pflea21,.-pflea21
#endif

.p2align 12
.globl pfprefetchnta20
#ifdef _WIN32
    .def pfprefetchnta20; .scl 2; .type 32; .endef
#else
.type pfprefetchnta20,@function
#endif
pfprefetchnta20:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetchnta [r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta20
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta20,.-pfprefetchnta20
#endif

.p2align 12
.globl pfprefetchnta21
#ifdef _WIN32
    .def pfprefetchnta21; .scl 2; .type 32; .endef
#else
.type pfprefetchnta21,@function
#endif
pfprefetchnta21:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    prefetchnta [r9+rax]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta21
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta21,.-pfprefetchnta21
#endif

.p2align 12
.globl pfprefetcht030
#ifdef _WIN32
    .def pfprefetcht030; .scl 2; .type 32; .endef
#else
.type pfprefetcht030,@function
#endif
pfprefetcht030:
    xor eax,eax
    .p2align 6
.Lpfprefetcht030:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht0 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht030
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht030,.-pfprefetcht030
#endif

.p2align 12
.globl pfprefetcht031
#ifdef _WIN32
    .def pfprefetcht031; .scl 2; .type 32; .endef
#else
.type pfprefetcht031,@function
#endif
pfprefetcht031:
    xor eax,eax
    .p2align 6
.Lpfprefetcht031:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht0 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht031
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht031,.-pfprefetcht031
#endif

.p2align 12
.globl pfprefetcht130
#ifdef _WIN32
    .def pfprefetcht130; .scl 2; .type 32; .endef
#else
.type pfprefetcht130,@function
#endif
pfprefetcht130:
    xor eax,eax
    .p2align 6
.Lpfprefetcht130:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht1 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht130
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht130,.-pfprefetcht130
#endif

.p2align 12
.globl pfprefetcht131
#ifdef _WIN32
    .def pfprefetcht131; .scl 2; .type 32; .endef
#else
.type pfprefetcht131,@function
#endif
pfprefetcht131:
    xor eax,eax
    .p2align 6
.Lpfprefetcht131:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetcht1 [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetcht131
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetcht131,.-pfprefetcht131
#endif

.p2align 12
.globl pflea30
#ifdef _WIN32
    .def pflea30; .scl 2; .type 32; .endef
#else
.type pflea30,@function
#endif
pflea30:
    xor eax,eax
    .p2align 6
.Lpflea30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea30
    vzeroupper
    ret
#ifndef _WIN32
.size pflea30,.-pflea30
#endif

.p2align 12
.globl pflea31
#ifdef _WIN32
    .def pflea31; .scl 2; .type 32; .endef
#else
.type pflea31,@function
#endif
pflea31:
    xor eax,eax
    .p2align 6
.Lpflea31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    lea r11,[r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpflea31
    vzeroupper
    ret
#ifndef _WIN32
.size pflea31,.-pflea31
#endif

.p2align 12
.globl pfprefetchnta30
#ifdef _WIN32
    .def pfprefetchnta30; .scl 2; .type 32; .endef
#else
.type pfprefetchnta30,@function
#endif
pfprefetchnta30:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetchnta [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta30
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta30,.-pfprefetchnta30
#endif

.p2align 12
.globl pfprefetchnta31
#ifdef _WIN32
    .def pfprefetchnta31; .scl 2; .type 32; .endef
#else
.type pfprefetchnta31,@function
#endif
pfprefetchnta31:
    xor eax,eax
    .p2align 6
.Lpfprefetchnta31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    prefetchnta [r9+rax]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lpfprefetchnta31
    vzeroupper
    ret
#ifndef _WIN32
.size pfprefetchnta31,.-pfprefetchnta31
#endif

.p2align 12
.globl probebyte
#ifdef _WIN32
    .def probebyte; .scl 2; .type 32; .endef
#else
.type probebyte,@function
#endif
probebyte:
    xor eax,eax
    .p2align 6
.Lprobebyte:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lprobebyte
    vzeroupper
    ret
#ifndef _WIN32
.size probebyte,.-probebyte
#endif

.p2align 12
.globl probeqword
#ifdef _WIN32
    .def probeqword; .scl 2; .type 32; .endef
#else
.type probeqword,@function
#endif
probeqword:
    xor eax,eax
    .p2align 6
.Lprobeqword:
    mov r11,QWORD PTR [rdx+rax+0]
    mov r11,QWORD PTR [rdx+rax+64]
    mov r11,QWORD PTR [rdx+rax+128]
    mov r11,QWORD PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lprobeqword
    vzeroupper
    ret
#ifndef _WIN32
.size probeqword,.-probeqword
#endif

.p2align 12
.globl probex
#ifdef _WIN32
    .def probex; .scl 2; .type 32; .endef
#else
.type probex,@function
#endif
probex:
    xor eax,eax
    .p2align 6
.Lprobex:
    vmovdqu xmm0,[rdx+rax+0]
    vmovdqu xmm0,[rdx+rax+64]
    vmovdqu xmm0,[rdx+rax+128]
    vmovdqu xmm0,[rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lprobex
    vzeroupper
    ret
#ifndef _WIN32
.size probex,.-probex
#endif

.p2align 12
.globl probey
#ifdef _WIN32
    .def probey; .scl 2; .type 32; .endef
#else
.type probey,@function
#endif
probey:
    xor eax,eax
    .p2align 6
.Lprobey:
    vmovdqu ymm0,[rdx+rax+0]
    vmovdqu ymm0,[rdx+rax+64]
    vmovdqu ymm0,[rdx+rax+128]
    vmovdqu ymm0,[rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lprobey
    vzeroupper
    ret
#ifndef _WIN32
.size probey,.-probey
#endif

.p2align 12
.globl probez
#ifdef _WIN32
    .def probez; .scl 2; .type 32; .endef
#else
.type probez,@function
#endif
probez:
    xor eax,eax
    .p2align 6
.Lprobez:
    vmovdqu64 zmm0,[rdx+rax+0]
    vmovdqu64 zmm0,[rdx+rax+64]
    vmovdqu64 zmm0,[rdx+rax+128]
    vmovdqu64 zmm0,[rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Lprobez
    vzeroupper
    ret
#ifndef _WIN32
.size probez,.-probez
#endif

.p2align 12
.globl sadfar
#ifdef _WIN32
    .def sadfar; .scl 2; .type 32; .endef
#else
.type sadfar,@function
#endif
sadfar:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadfar:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadfar
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadfar,.-sadfar
#endif

.p2align 12
.globl sadnear
#ifdef _WIN32
    .def sadnear; .scl 2; .type 32; .endef
#else
.type sadnear,@function
#endif
sadnear:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadnear:
    vmovdqu64 zmm5,[rcx+rax+0]
    vmovdqu64 zmm4,[rdx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm5,[rcx+rax+64]
    vmovdqu64 zmm4,[rdx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm5,[rcx+rax+128]
    vmovdqu64 zmm4,[rdx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm5,[rcx+rax+192]
    vmovdqu64 zmm4,[rdx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadnear
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadnear,.-sadnear
#endif

.p2align 12
.globl sadt0
#ifdef _WIN32
    .def sadt0; .scl 2; .type 32; .endef
#else
.type sadt0,@function
#endif
sadt0:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadt0:
    prefetcht0 [rcx+rax+256]
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadt0
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadt0,.-sadt0
#endif

.p2align 12
.globl sadt1
#ifdef _WIN32
    .def sadt1; .scl 2; .type 32; .endef
#else
.type sadt1,@function
#endif
sadt1:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadt1:
    prefetcht1 [rcx+rax+256]
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadt1
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadt1,.-sadt1
#endif

.p2align 12
.globl sadt0x4
#ifdef _WIN32
    .def sadt0x4; .scl 2; .type 32; .endef
#else
.type sadt0x4,@function
#endif
sadt0x4:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadt0x4:
    prefetcht0 [rcx+rax+256]
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    prefetcht0 [rcx+rax+320]
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    prefetcht0 [rcx+rax+384]
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    prefetcht0 [rcx+rax+448]
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadt0x4
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadt0x4,.-sadt0x4
#endif

.p2align 12
.globl sadcarry
#ifdef _WIN32
    .def sadcarry; .scl 2; .type 32; .endef
#else
.type sadcarry,@function
#endif
sadcarry:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vmovdqu64 zmm16,[rcx+0]
    vmovdqu64 zmm17,[rcx+64]
    vmovdqu64 zmm18,[rcx+128]
    vmovdqu64 zmm19,[rcx+192]
    vmovdqu64 zmm20,[rcx+256]
    vmovdqu64 zmm21,[rcx+320]
    vmovdqu64 zmm22,[rcx+384]
    vmovdqu64 zmm23,[rcx+448]
    .p2align 6
.Lsadcarry:
    vmovdqu64 zmm4,[rdx+rax+0]
    vpsadbw zmm5,zmm4,zmm16
    vmovdqa64 zmm16,zmm20
    vmovdqa64 zmm20,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vpsadbw zmm5,zmm4,zmm17
    vmovdqa64 zmm17,zmm21
    vmovdqa64 zmm21,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vpsadbw zmm5,zmm4,zmm18
    vmovdqa64 zmm18,zmm22
    vmovdqa64 zmm22,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vpsadbw zmm5,zmm4,zmm19
    vmovdqa64 zmm19,zmm23
    vmovdqa64 zmm23,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadcarry
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadcarry,.-sadcarry
#endif

.p2align 12
.globl sadperm
#ifdef _WIN32
    .def sadperm; .scl 2; .type 32; .endef
#else
.type sadperm,@function
#endif
sadperm:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadperm:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadperm
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadperm,.-sadperm
#endif

.p2align 12
.globl sadskip
#ifdef _WIN32
    .def sadskip; .scl 2; .type 32; .endef
#else
.type sadskip,@function
#endif
sadskip:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadskip:
    vmovdqu64 zmm4,[rdx+rax+0]
    vpsadbw zmm5,zmm4,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vpsadbw zmm5,zmm4,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vpsadbw zmm5,zmm4,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vpsadbw zmm5,zmm4,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadskip
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadskip,.-sadskip
#endif

.p2align 12
.globl sadlead
#ifdef _WIN32
    .def sadlead; .scl 2; .type 32; .endef
#else
.type sadlead,@function
#endif
sadlead:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadlead:
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,[rdx+rax+0]
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,[rdx+rax+64]
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,[rdx+rax+128]
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,[rdx+rax+192]
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadlead
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadlead,.-sadlead
#endif

.p2align 12
.globl sadstaged
#ifdef _WIN32
    .def sadstaged; .scl 2; .type 32; .endef
#else
.type sadstaged,@function
#endif
sadstaged:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadstaged:
    vmovdqu64 zmm16,[rcx+rax+0]
    vmovdqu64 zmm17,[rcx+rax+64]
    vmovdqu64 zmm18,[rcx+rax+128]
    vmovdqu64 zmm19,[rcx+rax+192]
    vmovdqu64 zmm4,[rdx+rax+0]
    vpsadbw zmm5,zmm4,zmm16
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vpsadbw zmm5,zmm4,zmm17
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vpsadbw zmm5,zmm4,zmm18
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vpsadbw zmm5,zmm4,zmm19
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadstaged
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadstaged,.-sadstaged
#endif

.p2align 12
.globl sadrevpairs
#ifdef _WIN32
    .def sadrevpairs; .scl 2; .type 32; .endef
#else
.type sadrevpairs,@function
#endif
sadrevpairs:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lsadrevpairs:
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsadrevpairs
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sadrevpairs,.-sadrevpairs
#endif

.p2align 12
.globl sad00
#ifdef _WIN32
    .def sad00; .scl 2; .type 32; .endef
#else
.type sad00,@function
#endif
sad00:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad00
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad00,.-sad00
#endif

.p2align 12
.globl sad01
#ifdef _WIN32
    .def sad01; .scl 2; .type 32; .endef
#else
.type sad01,@function
#endif
sad01:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[r10+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad01
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad01,.-sad01
#endif

.p2align 12
.globl sad10
#ifdef _WIN32
    .def sad10; .scl 2; .type 32; .endef
#else
.type sad10,@function
#endif
sad10:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad10:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad10
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad10,.-sad10
#endif

.p2align 12
.globl sad11
#ifdef _WIN32
    .def sad11; .scl 2; .type 32; .endef
#else
.type sad11,@function
#endif
sad11:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad11:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[r10+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad11
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad11,.-sad11
#endif

.p2align 12
.globl sad20
#ifdef _WIN32
    .def sad20; .scl 2; .type 32; .endef
#else
.type sad20,@function
#endif
sad20:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad20:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad20
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad20,.-sad20
#endif

.p2align 12
.globl sad21
#ifdef _WIN32
    .def sad21; .scl 2; .type 32; .endef
#else
.type sad21,@function
#endif
sad21:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad21:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[r10+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad21
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad21,.-sad21
#endif

.p2align 12
.globl sad30
#ifdef _WIN32
    .def sad30; .scl 2; .type 32; .endef
#else
.type sad30,@function
#endif
sad30:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad30:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad30
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad30,.-sad30
#endif

.p2align 12
.globl sad31
#ifdef _WIN32
    .def sad31; .scl 2; .type 32; .endef
#else
.type sad31,@function
#endif
sad31:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lsad31:
    vmovdqu64 zmm4,[rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm4,[rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm4,[rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vmovdqu64 zmm4,[r10+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lsad31
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size sad31,.-sad31
#endif

.p2align 12
.globl refbytefar
#ifdef _WIN32
    .def refbytefar; .scl 2; .type 32; .endef
#else
.type refbytefar,@function
#endif
refbytefar:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytefar:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytefar
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytefar,.-refbytefar
#endif

.p2align 12
.globl refbytenear
#ifdef _WIN32
    .def refbytenear; .scl 2; .type 32; .endef
#else
.type refbytenear,@function
#endif
refbytenear:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytenear:
    vmovdqu64 zmm5,[rcx+rax+0]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vmovdqu64 zmm5,[rcx+rax+64]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vmovdqu64 zmm5,[rcx+rax+128]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vmovdqu64 zmm5,[rcx+rax+192]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytenear
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytenear,.-refbytenear
#endif

.p2align 12
.globl refbytet0
#ifdef _WIN32
    .def refbytet0; .scl 2; .type 32; .endef
#else
.type refbytet0,@function
#endif
refbytet0:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytet0:
    prefetcht0 [rcx+rax+256]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytet0
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytet0,.-refbytet0
#endif

.p2align 12
.globl refbytet1
#ifdef _WIN32
    .def refbytet1; .scl 2; .type 32; .endef
#else
.type refbytet1,@function
#endif
refbytet1:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytet1:
    prefetcht1 [rcx+rax+256]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytet1
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytet1,.-refbytet1
#endif

.p2align 12
.globl refbytet0x4
#ifdef _WIN32
    .def refbytet0x4; .scl 2; .type 32; .endef
#else
.type refbytet0x4,@function
#endif
refbytet0x4:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytet0x4:
    prefetcht0 [rcx+rax+256]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    prefetcht0 [rcx+rax+320]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    prefetcht0 [rcx+rax+384]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    prefetcht0 [rcx+rax+448]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytet0x4
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytet0x4,.-refbytet0x4
#endif

.p2align 12
.globl refbyteperm
#ifdef _WIN32
    .def refbyteperm; .scl 2; .type 32; .endef
#else
.type refbyteperm,@function
#endif
refbyteperm:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbyteperm:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyteperm
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyteperm,.-refbyteperm
#endif

.p2align 12
.globl refbyteskip
#ifdef _WIN32
    .def refbyteskip; .scl 2; .type 32; .endef
#else
.type refbyteskip,@function
#endif
refbyteskip:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbyteskip:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vpsadbw zmm5,zmm4,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vpsadbw zmm5,zmm4,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vpsadbw zmm5,zmm4,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vpsadbw zmm5,zmm4,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyteskip
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyteskip,.-refbyteskip
#endif

.p2align 12
.globl refbytelead
#ifdef _WIN32
    .def refbytelead; .scl 2; .type 32; .endef
#else
.type refbytelead,@function
#endif
refbytelead:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytelead:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpbroadcastb zmm4,r11d
    vpsadbw zmm5,zmm4,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm5
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpbroadcastb zmm4,r11d
    vpsadbw zmm5,zmm4,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm5
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpbroadcastb zmm4,r11d
    vpsadbw zmm5,zmm4,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm5
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpbroadcastb zmm4,r11d
    vpsadbw zmm5,zmm4,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytelead
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytelead,.-refbytelead
#endif

.p2align 12
.globl refbytestaged
#ifdef _WIN32
    .def refbytestaged; .scl 2; .type 32; .endef
#else
.type refbytestaged,@function
#endif
refbytestaged:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbytestaged:
    vmovdqu64 zmm16,[rcx+rax+0]
    vmovdqu64 zmm17,[rcx+rax+64]
    vmovdqu64 zmm18,[rcx+rax+128]
    vmovdqu64 zmm19,[rcx+rax+192]
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vpsadbw zmm5,zmm4,zmm16
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vpsadbw zmm5,zmm4,zmm17
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vpsadbw zmm5,zmm4,zmm18
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vpsadbw zmm5,zmm4,zmm19
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbytestaged
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbytestaged,.-refbytestaged
#endif

.p2align 12
.globl refbyterevpairs
#ifdef _WIN32
    .def refbyterevpairs; .scl 2; .type 32; .endef
#else
.type refbyterevpairs,@function
#endif
refbyterevpairs:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    .p2align 6
.Lrefbyterevpairs:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyterevpairs
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyterevpairs,.-refbyterevpairs
#endif

.p2align 12
.globl refbyte00
#ifdef _WIN32
    .def refbyte00; .scl 2; .type 32; .endef
#else
.type refbyte00,@function
#endif
refbyte00:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte00
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte00,.-refbyte00
#endif

.p2align 12
.globl refbyte01
#ifdef _WIN32
    .def refbyte01; .scl 2; .type 32; .endef
#else
.type refbyte01,@function
#endif
refbyte01:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [r10+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte01
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte01,.-refbyte01
#endif

.p2align 12
.globl refbyte10
#ifdef _WIN32
    .def refbyte10; .scl 2; .type 32; .endef
#else
.type refbyte10,@function
#endif
refbyte10:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte10:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte10
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte10,.-refbyte10
#endif

.p2align 12
.globl refbyte11
#ifdef _WIN32
    .def refbyte11; .scl 2; .type 32; .endef
#else
.type refbyte11,@function
#endif
refbyte11:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte11:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [r10+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte11
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte11,.-refbyte11
#endif

.p2align 12
.globl refbyte20
#ifdef _WIN32
    .def refbyte20; .scl 2; .type 32; .endef
#else
.type refbyte20,@function
#endif
refbyte20:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte20:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte20
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte20,.-refbyte20
#endif

.p2align 12
.globl refbyte21
#ifdef _WIN32
    .def refbyte21; .scl 2; .type 32; .endef
#else
.type refbyte21,@function
#endif
refbyte21:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte21:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [r10+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte21
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte21,.-refbyte21
#endif

.p2align 12
.globl refbyte30
#ifdef _WIN32
    .def refbyte30; .scl 2; .type 32; .endef
#else
.type refbyte30,@function
#endif
refbyte30:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte30:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte30
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte30,.-refbyte30
#endif

.p2align 12
.globl refbyte31
#ifdef _WIN32
    .def refbyte31; .scl 2; .type 32; .endef
#else
.type refbyte31,@function
#endif
refbyte31:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    mov r9d,4095
    .p2align 6
.Lrefbyte31:
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+0]
    vmovdqu64 zmm5,[rcx+rax+0]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm0,zmm0,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+64]
    vmovdqu64 zmm5,[rcx+rax+64]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm1,zmm1,zmm5
    vpbroadcastb zmm4,BYTE PTR [rdx+rax+128]
    vmovdqu64 zmm5,[rcx+rax+128]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm2,zmm2,zmm5
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    vpbroadcastb zmm4,BYTE PTR [r10+rax+192]
    vmovdqu64 zmm5,[rcx+rax+192]
    vpsadbw zmm5,zmm5,zmm4
    vpaddq zmm3,zmm3,zmm5
    add rax,256
    cmp rax,r8
    jb .Lrefbyte31
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    vzeroupper
    ret
#ifndef _WIN32
.size refbyte31,.-refbyte31
#endif

.p2align 12
.globl sumprobefar
#ifdef _WIN32
    .def sumprobefar; .scl 2; .type 32; .endef
#else
.type sumprobefar,@function
#endif
sumprobefar:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobefar:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobefar
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobefar,.-sumprobefar
#endif

.p2align 12
.globl sumprobenear
#ifdef _WIN32
    .def sumprobenear; .scl 2; .type 32; .endef
#else
.type sumprobenear,@function
#endif
sumprobenear:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobenear:
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    movzx r11d,BYTE PTR [rdx+rax+0]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    movzx r11d,BYTE PTR [rdx+rax+64]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    movzx r11d,BYTE PTR [rdx+rax+128]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    movzx r11d,BYTE PTR [rdx+rax+192]
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobenear
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobenear,.-sumprobenear
#endif

.p2align 12
.globl sumprobet0
#ifdef _WIN32
    .def sumprobet0; .scl 2; .type 32; .endef
#else
.type sumprobet0,@function
#endif
sumprobet0:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobet0:
    prefetcht0 [rcx+rax+256]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobet0
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobet0,.-sumprobet0
#endif

.p2align 12
.globl sumprobet1
#ifdef _WIN32
    .def sumprobet1; .scl 2; .type 32; .endef
#else
.type sumprobet1,@function
#endif
sumprobet1:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobet1:
    prefetcht1 [rcx+rax+256]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobet1
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobet1,.-sumprobet1
#endif

.p2align 12
.globl sumprobet0x4
#ifdef _WIN32
    .def sumprobet0x4; .scl 2; .type 32; .endef
#else
.type sumprobet0x4,@function
#endif
sumprobet0x4:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobet0x4:
    prefetcht0 [rcx+rax+256]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    prefetcht0 [rcx+rax+320]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    prefetcht0 [rcx+rax+384]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    prefetcht0 [rcx+rax+448]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobet0x4
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobet0x4,.-sumprobet0x4
#endif

.p2align 12
.globl sumprobeperm
#ifdef _WIN32
    .def sumprobeperm; .scl 2; .type 32; .endef
#else
.type sumprobeperm,@function
#endif
sumprobeperm:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobeperm:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobeperm
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobeperm,.-sumprobeperm
#endif

.p2align 12
.globl sumprobeskip
#ifdef _WIN32
    .def sumprobeskip; .scl 2; .type 32; .endef
#else
.type sumprobeskip,@function
#endif
sumprobeskip:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobeskip:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobeskip
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobeskip,.-sumprobeskip
#endif

.p2align 12
.globl sumprobelead
#ifdef _WIN32
    .def sumprobelead; .scl 2; .type 32; .endef
#else
.type sumprobelead,@function
#endif
sumprobelead:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobelead:
    movzx r11d,BYTE PTR [rdx+rax+0]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    movzx r11d,BYTE PTR [rdx+rax+64]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    movzx r11d,BYTE PTR [rdx+rax+128]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    movzx r11d,BYTE PTR [rdx+rax+192]
    add r9,r11
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add rax,256
    cmp rax,r8
    jb .Lsumprobelead
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobelead,.-sumprobelead
#endif

.p2align 12
.globl sumproberevpairs
#ifdef _WIN32
    .def sumproberevpairs; .scl 2; .type 32; .endef
#else
.type sumproberevpairs,@function
#endif
sumproberevpairs:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumproberevpairs:
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumproberevpairs
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumproberevpairs,.-sumproberevpairs
#endif

.p2align 12
.globl sumprobe00
#ifdef _WIN32
    .def sumprobe00; .scl 2; .type 32; .endef
#else
.type sumprobe00,@function
#endif
sumprobe00:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe00:
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe00
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe00,.-sumprobe00
#endif

.p2align 12
.globl sumprobe01
#ifdef _WIN32
    .def sumprobe01; .scl 2; .type 32; .endef
#else
.type sumprobe01,@function
#endif
sumprobe01:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe01:
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe01
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe01,.-sumprobe01
#endif

.p2align 12
.globl sumprobe10
#ifdef _WIN32
    .def sumprobe10; .scl 2; .type 32; .endef
#else
.type sumprobe10,@function
#endif
sumprobe10:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe10
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe10,.-sumprobe10
#endif

.p2align 12
.globl sumprobe11
#ifdef _WIN32
    .def sumprobe11; .scl 2; .type 32; .endef
#else
.type sumprobe11,@function
#endif
sumprobe11:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe11
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe11,.-sumprobe11
#endif

.p2align 12
.globl sumprobe20
#ifdef _WIN32
    .def sumprobe20; .scl 2; .type 32; .endef
#else
.type sumprobe20,@function
#endif
sumprobe20:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe20
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe20,.-sumprobe20
#endif

.p2align 12
.globl sumprobe21
#ifdef _WIN32
    .def sumprobe21; .scl 2; .type 32; .endef
#else
.type sumprobe21,@function
#endif
sumprobe21:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe21
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe21,.-sumprobe21
#endif

.p2align 12
.globl sumprobe30
#ifdef _WIN32
    .def sumprobe30; .scl 2; .type 32; .endef
#else
.type sumprobe30,@function
#endif
sumprobe30:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe30
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe30,.-sumprobe30
#endif

.p2align 12
.globl sumprobe31
#ifdef _WIN32
    .def sumprobe31; .scl 2; .type 32; .endef
#else
.type sumprobe31,@function
#endif
sumprobe31:
    xor eax,eax
    vpxord zmm0,zmm0,zmm0
    vpxord zmm1,zmm1,zmm1
    vpxord zmm2,zmm2,zmm2
    vpxord zmm3,zmm3,zmm3
    vpxord zmm5,zmm5,zmm5
    xor r9d,r9d
    .p2align 6
.Lsumprobe31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vpsadbw zmm4,zmm5,[rcx+rax+0]
    vpaddq zmm0,zmm0,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+64]
    vpsadbw zmm4,zmm5,[rcx+rax+64]
    vpaddq zmm1,zmm1,zmm4
    add r9,r11
    movzx r11d,BYTE PTR [rdx+rax+128]
    vpsadbw zmm4,zmm5,[rcx+rax+128]
    vpaddq zmm2,zmm2,zmm4
    add r9,r11
    mov r10,rdx
    test rax,r8
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vpsadbw zmm4,zmm5,[rcx+rax+192]
    vpaddq zmm3,zmm3,zmm4
    add r9,r11
    add rax,256
    cmp rax,r8
    jb .Lsumprobe31
    vpaddq zmm0,zmm0,zmm2
    vpaddq zmm1,zmm1,zmm3
    vpaddq zmm0,zmm0,zmm1
    vextracti64x4 ymm1,zmm0,1
    vpaddq ymm0,ymm0,ymm1
    vextracti128 xmm1,ymm0,1
    vpaddq xmm0,xmm0,xmm1
    vpsrldq xmm1,xmm0,8
    vpaddq xmm0,xmm0,xmm1
    vmovq rax,xmm0
    add rax,r9
    vzeroupper
    ret
#ifndef _WIN32
.size sumprobe31,.-sumprobe31
#endif

.p2align 12
.globl edgezbefore00
#ifdef _WIN32
    .def edgezbefore00; .scl 2; .type 32; .endef
#else
.type edgezbefore00,@function
#endif
edgezbefore00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore00
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore00,.-edgezbefore00
#endif

.p2align 12
.globl edgezbefore01
#ifdef _WIN32
    .def edgezbefore01; .scl 2; .type 32; .endef
#else
.type edgezbefore01,@function
#endif
edgezbefore01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore01
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore01,.-edgezbefore01
#endif

.p2align 12
.globl edgezbefore10
#ifdef _WIN32
    .def edgezbefore10; .scl 2; .type 32; .endef
#else
.type edgezbefore10,@function
#endif
edgezbefore10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore10:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore10
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore10,.-edgezbefore10
#endif

.p2align 12
.globl edgezbefore11
#ifdef _WIN32
    .def edgezbefore11; .scl 2; .type 32; .endef
#else
.type edgezbefore11,@function
#endif
edgezbefore11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore11:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore11
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore11,.-edgezbefore11
#endif

.p2align 12
.globl edgezbefore20
#ifdef _WIN32
    .def edgezbefore20; .scl 2; .type 32; .endef
#else
.type edgezbefore20,@function
#endif
edgezbefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore20,.-edgezbefore20
#endif

.p2align 12
.globl edgezbefore21
#ifdef _WIN32
    .def edgezbefore21; .scl 2; .type 32; .endef
#else
.type edgezbefore21,@function
#endif
edgezbefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore21,.-edgezbefore21
#endif

.p2align 12
.globl edgezbefore30
#ifdef _WIN32
    .def edgezbefore30; .scl 2; .type 32; .endef
#else
.type edgezbefore30,@function
#endif
edgezbefore30:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore30:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore30
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore30,.-edgezbefore30
#endif

.p2align 12
.globl edgezbefore31
#ifdef _WIN32
    .def edgezbefore31; .scl 2; .type 32; .endef
#else
.type edgezbefore31,@function
#endif
edgezbefore31:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezbefore31:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezbefore31
    vzeroupper
    ret
#ifndef _WIN32
.size edgezbefore31,.-edgezbefore31
#endif

.p2align 12
.globl edgezafter00
#ifdef _WIN32
    .def edgezafter00; .scl 2; .type 32; .endef
#else
.type edgezafter00,@function
#endif
edgezafter00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter00:
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter00
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter00,.-edgezafter00
#endif

.p2align 12
.globl edgezafter01
#ifdef _WIN32
    .def edgezafter01; .scl 2; .type 32; .endef
#else
.type edgezafter01,@function
#endif
edgezafter01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter01:
    vmovdqa64 zmm0,[rcx+rax+0]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter01
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter01,.-edgezafter01
#endif

.p2align 12
.globl edgezafter10
#ifdef _WIN32
    .def edgezafter10; .scl 2; .type 32; .endef
#else
.type edgezafter10,@function
#endif
edgezafter10:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter10:
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter10
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter10,.-edgezafter10
#endif

.p2align 12
.globl edgezafter11
#ifdef _WIN32
    .def edgezafter11; .scl 2; .type 32; .endef
#else
.type edgezafter11,@function
#endif
edgezafter11:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter11:
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter11
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter11,.-edgezafter11
#endif

.p2align 12
.globl edgezafter20
#ifdef _WIN32
    .def edgezafter20; .scl 2; .type 32; .endef
#else
.type edgezafter20,@function
#endif
edgezafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter20:
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter20,.-edgezafter20
#endif

.p2align 12
.globl edgezafter21
#ifdef _WIN32
    .def edgezafter21; .scl 2; .type 32; .endef
#else
.type edgezafter21,@function
#endif
edgezafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter21:
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter21,.-edgezafter21
#endif

.p2align 12
.globl edgezafter30
#ifdef _WIN32
    .def edgezafter30; .scl 2; .type 32; .endef
#else
.type edgezafter30,@function
#endif
edgezafter30:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter30:
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter30
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter30,.-edgezafter30
#endif

.p2align 12
.globl edgezafter31
#ifdef _WIN32
    .def edgezafter31; .scl 2; .type 32; .endef
#else
.type edgezafter31,@function
#endif
edgezafter31:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgezafter31:
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+192]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgezafter31
    vzeroupper
    ret
#ifndef _WIN32
.size edgezafter31,.-edgezafter31
#endif

.p2align 12
.globl edgeybefore20
#ifdef _WIN32
    .def edgeybefore20; .scl 2; .type 32; .endef
#else
.type edgeybefore20,@function
#endif
edgeybefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeybefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa ymm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa ymm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeybefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeybefore20,.-edgeybefore20
#endif

.p2align 12
.globl edgeybefore21
#ifdef _WIN32
    .def edgeybefore21; .scl 2; .type 32; .endef
#else
.type edgeybefore21,@function
#endif
edgeybefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeybefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa ymm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa ymm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeybefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeybefore21,.-edgeybefore21
#endif

.p2align 12
.globl edgeyafter20
#ifdef _WIN32
    .def edgeyafter20; .scl 2; .type 32; .endef
#else
.type edgeyafter20,@function
#endif
edgeyafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyafter20:
    vmovdqa ymm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa ymm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeyafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyafter20,.-edgeyafter20
#endif

.p2align 12
.globl edgeyafter21
#ifdef _WIN32
    .def edgeyafter21; .scl 2; .type 32; .endef
#else
.type edgeyafter21,@function
#endif
edgeyafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyafter21:
    vmovdqa ymm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa ymm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeyafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyafter21,.-edgeyafter21
#endif

.p2align 12
.globl edgeyhibefore20
#ifdef _WIN32
    .def edgeyhibefore20; .scl 2; .type 32; .endef
#else
.type edgeyhibefore20,@function
#endif
edgeyhibefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyhibefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+96]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa ymm0,[rcx+rax+160]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa ymm0,[rcx+rax+224]
    add rax,256
    cmp rax,r8
    jb .Ledgeyhibefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyhibefore20,.-edgeyhibefore20
#endif

.p2align 12
.globl edgeyhibefore21
#ifdef _WIN32
    .def edgeyhibefore21; .scl 2; .type 32; .endef
#else
.type edgeyhibefore21,@function
#endif
edgeyhibefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyhibefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+96]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa ymm0,[rcx+rax+160]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa ymm0,[rcx+rax+224]
    add rax,256
    cmp rax,r8
    jb .Ledgeyhibefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyhibefore21,.-edgeyhibefore21
#endif

.p2align 12
.globl edgeyhiafter20
#ifdef _WIN32
    .def edgeyhiafter20; .scl 2; .type 32; .endef
#else
.type edgeyhiafter20,@function
#endif
edgeyhiafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyhiafter20:
    vmovdqa ymm0,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+96]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+160]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa ymm0,[rcx+rax+224]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeyhiafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyhiafter20,.-edgeyhiafter20
#endif

.p2align 12
.globl edgeyhiafter21
#ifdef _WIN32
    .def edgeyhiafter21; .scl 2; .type 32; .endef
#else
.type edgeyhiafter21,@function
#endif
edgeyhiafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyhiafter21:
    vmovdqa ymm0,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+96]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+160]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa ymm0,[rcx+rax+224]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeyhiafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyhiafter21,.-edgeyhiafter21
#endif

.p2align 12
.globl edgexbefore20
#ifdef _WIN32
    .def edgexbefore20; .scl 2; .type 32; .endef
#else
.type edgexbefore20,@function
#endif
edgexbefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgexbefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa xmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa xmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa xmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa xmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgexbefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgexbefore20,.-edgexbefore20
#endif

.p2align 12
.globl edgexbefore21
#ifdef _WIN32
    .def edgexbefore21; .scl 2; .type 32; .endef
#else
.type edgexbefore21,@function
#endif
edgexbefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgexbefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa xmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa xmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa xmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa xmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgexbefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgexbefore21,.-edgexbefore21
#endif

.p2align 12
.globl edgexafter20
#ifdef _WIN32
    .def edgexafter20; .scl 2; .type 32; .endef
#else
.type edgexafter20,@function
#endif
edgexafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgexafter20:
    vmovdqa xmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa xmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa xmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa xmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgexafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgexafter20,.-edgexafter20
#endif

.p2align 12
.globl edgexafter21
#ifdef _WIN32
    .def edgexafter21; .scl 2; .type 32; .endef
#else
.type edgexafter21,@function
#endif
edgexafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgexafter21:
    vmovdqa xmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa xmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa xmm0,[rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa xmm0,[rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgexafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgexafter21,.-edgexafter21
#endif

.p2align 12
.globl edgeubefore20
#ifdef _WIN32
    .def edgeubefore20; .scl 2; .type 32; .endef
#else
.type edgeubefore20,@function
#endif
edgeubefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeubefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    mov r11,QWORD PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeubefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeubefore20,.-edgeubefore20
#endif

.p2align 12
.globl edgeubefore21
#ifdef _WIN32
    .def edgeubefore21; .scl 2; .type 32; .endef
#else
.type edgeubefore21,@function
#endif
edgeubefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeubefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    mov r11,QWORD PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    mov r11,QWORD PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeubefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeubefore21,.-edgeubefore21
#endif

.p2align 12
.globl edgeuafter20
#ifdef _WIN32
    .def edgeuafter20; .scl 2; .type 32; .endef
#else
.type edgeuafter20,@function
#endif
edgeuafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeuafter20:
    mov r11,QWORD PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    mov r11,QWORD PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeuafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeuafter20,.-edgeuafter20
#endif

.p2align 12
.globl edgeuafter21
#ifdef _WIN32
    .def edgeuafter21; .scl 2; .type 32; .endef
#else
.type edgeuafter21,@function
#endif
edgeuafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeuafter21:
    mov r11,QWORD PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    mov r11,QWORD PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    mov r11,QWORD PTR [rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    mov r11,QWORD PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeuafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeuafter21,.-edgeuafter21
#endif

.p2align 12
.globl edgebbefore20
#ifdef _WIN32
    .def edgebbefore20; .scl 2; .type 32; .endef
#else
.type edgebbefore20,@function
#endif
edgebbefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebbefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebbefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgebbefore20,.-edgebbefore20
#endif

.p2align 12
.globl edgebbefore21
#ifdef _WIN32
    .def edgebbefore21; .scl 2; .type 32; .endef
#else
.type edgebbefore21,@function
#endif
edgebbefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebbefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    movzx r11d,BYTE PTR [rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebbefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgebbefore21,.-edgebbefore21
#endif

.p2align 12
.globl edgebafter20
#ifdef _WIN32
    .def edgebafter20; .scl 2; .type 32; .endef
#else
.type edgebafter20,@function
#endif
edgebafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebafter20:
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgebafter20,.-edgebafter20
#endif

.p2align 12
.globl edgebafter21
#ifdef _WIN32
    .def edgebafter21; .scl 2; .type 32; .endef
#else
.type edgebafter21,@function
#endif
edgebafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgebafter21:
    movzx r11d,BYTE PTR [rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+0]
    movzx r11d,BYTE PTR [rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+64]
    movzx r11d,BYTE PTR [rcx+rax+128]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    movzx r11d,BYTE PTR [rcx+rax+192]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgebafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgebafter21,.-edgebafter21
#endif

.p2align 12
.globl edgeyybefore20
#ifdef _WIN32
    .def edgeyybefore20; .scl 2; .type 32; .endef
#else
.type edgeyybefore20,@function
#endif
edgeyybefore20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyybefore20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+0]
    vmovdqa ymm1,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+64]
    vmovdqa ymm1,[rcx+rax+96]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa ymm0,[rcx+rax+128]
    vmovdqa ymm1,[rcx+rax+160]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa ymm0,[rcx+rax+192]
    vmovdqa ymm1,[rcx+rax+224]
    add rax,256
    cmp rax,r8
    jb .Ledgeyybefore20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyybefore20,.-edgeyybefore20
#endif

.p2align 12
.globl edgeyybefore21
#ifdef _WIN32
    .def edgeyybefore21; .scl 2; .type 32; .endef
#else
.type edgeyybefore21,@function
#endif
edgeyybefore21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyybefore21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+0]
    vmovdqa ymm1,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+64]
    vmovdqa ymm1,[rcx+rax+96]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa ymm0,[rcx+rax+128]
    vmovdqa ymm1,[rcx+rax+160]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa ymm0,[rcx+rax+192]
    vmovdqa ymm1,[rcx+rax+224]
    add rax,256
    cmp rax,r8
    jb .Ledgeyybefore21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyybefore21,.-edgeyybefore21
#endif

.p2align 12
.globl edgeyyafter20
#ifdef _WIN32
    .def edgeyyafter20; .scl 2; .type 32; .endef
#else
.type edgeyyafter20,@function
#endif
edgeyyafter20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyyafter20:
    vmovdqa ymm0,[rcx+rax+0]
    vmovdqa ymm1,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+64]
    vmovdqa ymm1,[rcx+rax+96]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+128]
    vmovdqa ymm1,[rcx+rax+160]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa ymm0,[rcx+rax+192]
    vmovdqa ymm1,[rcx+rax+224]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeyyafter20
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyyafter20,.-edgeyyafter20
#endif

.p2align 12
.globl edgeyyafter21
#ifdef _WIN32
    .def edgeyyafter21; .scl 2; .type 32; .endef
#else
.type edgeyyafter21,@function
#endif
edgeyyafter21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ledgeyyafter21:
    vmovdqa ymm0,[rcx+rax+0]
    vmovdqa ymm1,[rcx+rax+32]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa ymm0,[rcx+rax+64]
    vmovdqa ymm1,[rcx+rax+96]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa ymm0,[rcx+rax+128]
    vmovdqa ymm1,[rcx+rax+160]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa ymm0,[rcx+rax+192]
    vmovdqa ymm1,[rcx+rax+224]
    movzx r11d,BYTE PTR [rdx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ledgeyyafter21
    vzeroupper
    ret
#ifndef _WIN32
.size edgeyyafter21,.-edgeyyafter21
#endif

.p2align 12
.globl delayflat00
#ifdef _WIN32
    .def delayflat00; .scl 2; .type 32; .endef
#else
.type delayflat00,@function
#endif
delayflat00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflat00:
    mov r10,rdx
    lea r10,[r10]
    nop
    nop
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflat00
    vzeroupper
    ret
#ifndef _WIN32
.size delayflat00,.-delayflat00
#endif

.p2align 12
.globl delayflat01
#ifdef _WIN32
    .def delayflat01; .scl 2; .type 32; .endef
#else
.type delayflat01,@function
#endif
delayflat01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflat01:
    mov r10,rdx
    lea r10,[r10]
    nop
    nop
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflat01
    vzeroupper
    ret
#ifndef _WIN32
.size delayflat01,.-delayflat01
#endif

.p2align 12
.globl delayflat20
#ifdef _WIN32
    .def delayflat20; .scl 2; .type 32; .endef
#else
.type delayflat20,@function
#endif
delayflat20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflat20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    nop
    nop
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflat20
    vzeroupper
    ret
#ifndef _WIN32
.size delayflat20,.-delayflat20
#endif

.p2align 12
.globl delayflat21
#ifdef _WIN32
    .def delayflat21; .scl 2; .type 32; .endef
#else
.type delayflat21,@function
#endif
delayflat21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflat21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    lea r10,[r10]
    nop
    nop
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflat21
    vzeroupper
    ret
#ifndef _WIN32
.size delayflat21,.-delayflat21
#endif

.p2align 12
.globl delayplus00
#ifdef _WIN32
    .def delayplus00; .scl 2; .type 32; .endef
#else
.type delayplus00,@function
#endif
delayplus00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus00:
    lea r10,[rdx+1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus00
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus00,.-delayplus00
#endif

.p2align 12
.globl delayplus01
#ifdef _WIN32
    .def delayplus01; .scl 2; .type 32; .endef
#else
.type delayplus01,@function
#endif
delayplus01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus01:
    lea r10,[rdx+1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus01
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus01,.-delayplus01
#endif

.p2align 12
.globl delayplus20
#ifdef _WIN32
    .def delayplus20; .scl 2; .type 32; .endef
#else
.type delayplus20,@function
#endif
delayplus20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r10,[rdx+1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus20
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus20,.-delayplus20
#endif

.p2align 12
.globl delayplus21
#ifdef _WIN32
    .def delayplus21; .scl 2; .type 32; .endef
#else
.type delayplus21,@function
#endif
delayplus21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r10,[rdx+1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus21
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus21,.-delayplus21
#endif

.p2align 12
.globl delayplus300
#ifdef _WIN32
    .def delayplus300; .scl 2; .type 32; .endef
#else
.type delayplus300,@function
#endif
delayplus300:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus300:
    lea r10,[rdx+3]
    lea r10,[r10-1]
    lea r10,[r10-1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus300
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus300,.-delayplus300
#endif

.p2align 12
.globl delayplus301
#ifdef _WIN32
    .def delayplus301; .scl 2; .type 32; .endef
#else
.type delayplus301,@function
#endif
delayplus301:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus301:
    lea r10,[rdx+3]
    lea r10,[r10-1]
    lea r10,[r10-1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus301
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus301,.-delayplus301
#endif

.p2align 12
.globl delayplus320
#ifdef _WIN32
    .def delayplus320; .scl 2; .type 32; .endef
#else
.type delayplus320,@function
#endif
delayplus320:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus320:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r10,[rdx+3]
    lea r10,[r10-1]
    lea r10,[r10-1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus320
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus320,.-delayplus320
#endif

.p2align 12
.globl delayplus321
#ifdef _WIN32
    .def delayplus321; .scl 2; .type 32; .endef
#else
.type delayplus321,@function
#endif
delayplus321:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayplus321:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    lea r10,[rdx+3]
    lea r10,[r10-1]
    lea r10,[r10-1]
    lea r10,[r10-1]
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayplus321
    vzeroupper
    ret
#ifndef _WIN32
.size delayplus321,.-delayplus321
#endif

.p2align 12
.globl delayadd00
#ifdef _WIN32
    .def delayadd00; .scl 2; .type 32; .endef
#else
.type delayadd00,@function
#endif
delayadd00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd00:
    mov r10,rdx
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd00
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd00,.-delayadd00
#endif

.p2align 12
.globl delayadd01
#ifdef _WIN32
    .def delayadd01; .scl 2; .type 32; .endef
#else
.type delayadd01,@function
#endif
delayadd01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd01:
    mov r10,rdx
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd01
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd01,.-delayadd01
#endif

.p2align 12
.globl delayadd20
#ifdef _WIN32
    .def delayadd20; .scl 2; .type 32; .endef
#else
.type delayadd20,@function
#endif
delayadd20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd20
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd20,.-delayadd20
#endif

.p2align 12
.globl delayadd21
#ifdef _WIN32
    .def delayadd21; .scl 2; .type 32; .endef
#else
.type delayadd21,@function
#endif
delayadd21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd21
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd21,.-delayadd21
#endif

.p2align 12
.globl delayadd200
#ifdef _WIN32
    .def delayadd200; .scl 2; .type 32; .endef
#else
.type delayadd200,@function
#endif
delayadd200:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd200:
    mov r10,rdx
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd200
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd200,.-delayadd200
#endif

.p2align 12
.globl delayadd201
#ifdef _WIN32
    .def delayadd201; .scl 2; .type 32; .endef
#else
.type delayadd201,@function
#endif
delayadd201:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd201:
    mov r10,rdx
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd201
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd201,.-delayadd201
#endif

.p2align 12
.globl delayadd220
#ifdef _WIN32
    .def delayadd220; .scl 2; .type 32; .endef
#else
.type delayadd220,@function
#endif
delayadd220:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd220:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd220
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd220,.-delayadd220
#endif

.p2align 12
.globl delayadd221
#ifdef _WIN32
    .def delayadd221; .scl 2; .type 32; .endef
#else
.type delayadd221,@function
#endif
delayadd221:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd221:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd221
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd221,.-delayadd221
#endif

.p2align 12
.globl delayadd400
#ifdef _WIN32
    .def delayadd400; .scl 2; .type 32; .endef
#else
.type delayadd400,@function
#endif
delayadd400:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd400:
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd400
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd400,.-delayadd400
#endif

.p2align 12
.globl delayadd401
#ifdef _WIN32
    .def delayadd401; .scl 2; .type 32; .endef
#else
.type delayadd401,@function
#endif
delayadd401:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd401:
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd401
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd401,.-delayadd401
#endif

.p2align 12
.globl delayadd420
#ifdef _WIN32
    .def delayadd420; .scl 2; .type 32; .endef
#else
.type delayadd420,@function
#endif
delayadd420:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd420:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd420
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd420,.-delayadd420
#endif

.p2align 12
.globl delayadd421
#ifdef _WIN32
    .def delayadd421; .scl 2; .type 32; .endef
#else
.type delayadd421,@function
#endif
delayadd421:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd421:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd421
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd421,.-delayadd421
#endif

.p2align 12
.globl delayadd800
#ifdef _WIN32
    .def delayadd800; .scl 2; .type 32; .endef
#else
.type delayadd800,@function
#endif
delayadd800:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd800:
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd800
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd800,.-delayadd800
#endif

.p2align 12
.globl delayadd801
#ifdef _WIN32
    .def delayadd801; .scl 2; .type 32; .endef
#else
.type delayadd801,@function
#endif
delayadd801:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd801:
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd801
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd801,.-delayadd801
#endif

.p2align 12
.globl delayadd820
#ifdef _WIN32
    .def delayadd820; .scl 2; .type 32; .endef
#else
.type delayadd820,@function
#endif
delayadd820:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd820:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd820
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd820,.-delayadd820
#endif

.p2align 12
.globl delayadd821
#ifdef _WIN32
    .def delayadd821; .scl 2; .type 32; .endef
#else
.type delayadd821,@function
#endif
delayadd821:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd821:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd821
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd821,.-delayadd821
#endif

.p2align 12
.globl delayadd1600
#ifdef _WIN32
    .def delayadd1600; .scl 2; .type 32; .endef
#else
.type delayadd1600,@function
#endif
delayadd1600:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd1600:
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd1600
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd1600,.-delayadd1600
#endif

.p2align 12
.globl delayadd1601
#ifdef _WIN32
    .def delayadd1601; .scl 2; .type 32; .endef
#else
.type delayadd1601,@function
#endif
delayadd1601:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd1601:
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd1601
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd1601,.-delayadd1601
#endif

.p2align 12
.globl delayadd1620
#ifdef _WIN32
    .def delayadd1620; .scl 2; .type 32; .endef
#else
.type delayadd1620,@function
#endif
delayadd1620:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd1620:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd1620
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd1620,.-delayadd1620
#endif

.p2align 12
.globl delayadd1621
#ifdef _WIN32
    .def delayadd1621; .scl 2; .type 32; .endef
#else
.type delayadd1621,@function
#endif
delayadd1621:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayadd1621:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    add r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayadd1621
    vzeroupper
    ret
#ifndef _WIN32
.size delayadd1621,.-delayadd1621
#endif

.p2align 12
.globl delayorr00
#ifdef _WIN32
    .def delayorr00; .scl 2; .type 32; .endef
#else
.type delayorr00,@function
#endif
delayorr00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayorr00:
    mov r10,rdx
    or r10,0
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayorr00
    vzeroupper
    ret
#ifndef _WIN32
.size delayorr00,.-delayorr00
#endif

.p2align 12
.globl delayorr01
#ifdef _WIN32
    .def delayorr01; .scl 2; .type 32; .endef
#else
.type delayorr01,@function
#endif
delayorr01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayorr01:
    mov r10,rdx
    or r10,0
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayorr01
    vzeroupper
    ret
#ifndef _WIN32
.size delayorr01,.-delayorr01
#endif

.p2align 12
.globl delayorr20
#ifdef _WIN32
    .def delayorr20; .scl 2; .type 32; .endef
#else
.type delayorr20,@function
#endif
delayorr20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayorr20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    or r10,0
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayorr20
    vzeroupper
    ret
#ifndef _WIN32
.size delayorr20,.-delayorr20
#endif

.p2align 12
.globl delayorr21
#ifdef _WIN32
    .def delayorr21; .scl 2; .type 32; .endef
#else
.type delayorr21,@function
#endif
delayorr21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayorr21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    or r10,0
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayorr21
    vzeroupper
    ret
#ifndef _WIN32
.size delayorr21,.-delayorr21
#endif

.p2align 12
.globl delayinx00
#ifdef _WIN32
    .def delayinx00; .scl 2; .type 32; .endef
#else
.type delayinx00,@function
#endif
delayinx00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayinx00:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayinx00
    vzeroupper
    ret
#ifndef _WIN32
.size delayinx00,.-delayinx00
#endif

.p2align 12
.globl delayinx01
#ifdef _WIN32
    .def delayinx01; .scl 2; .type 32; .endef
#else
.type delayinx01,@function
#endif
delayinx01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayinx01:
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayinx01
    vzeroupper
    ret
#ifndef _WIN32
.size delayinx01,.-delayinx01
#endif

.p2align 12
.globl delayinx20
#ifdef _WIN32
    .def delayinx20; .scl 2; .type 32; .endef
#else
.type delayinx20,@function
#endif
delayinx20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayinx20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayinx20
    vzeroupper
    ret
#ifndef _WIN32
.size delayinx20,.-delayinx20
#endif

.p2align 12
.globl delayinx21
#ifdef _WIN32
    .def delayinx21; .scl 2; .type 32; .endef
#else
.type delayinx21,@function
#endif
delayinx21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayinx21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test rax,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayinx21
    vzeroupper
    ret
#ifndef _WIN32
.size delayinx21,.-delayinx21
#endif

.p2align 12
.globl delayflags00
#ifdef _WIN32
    .def delayflags00; .scl 2; .type 32; .endef
#else
.type delayflags00,@function
#endif
delayflags00:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflags00:
    mov r10,rdx
    test r8,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflags00
    vzeroupper
    ret
#ifndef _WIN32
.size delayflags00,.-delayflags00
#endif

.p2align 12
.globl delayflags01
#ifdef _WIN32
    .def delayflags01; .scl 2; .type 32; .endef
#else
.type delayflags01,@function
#endif
delayflags01:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflags01:
    mov r10,rdx
    test r8,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflags01
    vzeroupper
    ret
#ifndef _WIN32
.size delayflags01,.-delayflags01
#endif

.p2align 12
.globl delayflags20
#ifdef _WIN32
    .def delayflags20; .scl 2; .type 32; .endef
#else
.type delayflags20,@function
#endif
delayflags20:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflags20:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test r8,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [rdx+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflags20
    vzeroupper
    ret
#ifndef _WIN32
.size delayflags20,.-delayflags20
#endif

.p2align 12
.globl delayflags21
#ifdef _WIN32
    .def delayflags21; .scl 2; .type 32; .endef
#else
.type delayflags21,@function
#endif
delayflags21:
    xor eax,eax
    mov r9d,4095
    .p2align 6
.Ldelayflags21:
    movzx r11d,BYTE PTR [rdx+rax+0]
    vmovdqa64 zmm0,[rcx+rax+0]
    movzx r11d,BYTE PTR [rdx+rax+64]
    vmovdqa64 zmm0,[rcx+rax+64]
    mov r10,rdx
    test r8,r9
    cmovz r10,rdx
    movzx r11d,BYTE PTR [r10+rax+128]
    vmovdqa64 zmm0,[rcx+rax+128]
    movzx r11d,BYTE PTR [rdx+rax+192]
    vmovdqa64 zmm0,[rcx+rax+192]
    add rax,256
    cmp rax,r8
    jb .Ldelayflags21
    vzeroupper
    ret
#ifndef _WIN32
.size delayflags21,.-delayflags21
#endif

#ifndef _WIN32
.section .note.GNU-stack,"",@progbits
#endif


bin/zmm.obj:	file format coff-x86-64

disassembly of section .text:

0000000000000000 <available>:
       0:      	sub	rsp, 0x28
       4:      	mov	ecx, dword ptr [rip]    # 0xa <available+0xa>
       a:      	mov	rdx, qword ptr gs:[0x58]
      13:      	mov	eax, dword ptr [rip]    # 0x19 <available+0x19>
      19:      	mov	rcx, qword ptr [rdx + 8*rcx]
      1d:      	cmp	eax, dword ptr [rcx]
      23:      	jg	0x31 <available+0x31>
      25:      	movzx	eax, byte ptr [rip]     # 0x2c <available+0x2c>
      2c:      	add	rsp, 0x28
      30:      	ret
      31:      	lea	rcx, [rip]              # 0x38 <available+0x38>
      38:      	call	0x3d <available+0x3d>
      3d:      	cmp	dword ptr [rip - 0x1], -0x1 # 0x43 <available+0x43>
      44:      	jne	0x25 <available+0x25>
      46:      	lea	rcx, [rsp + 0x27]
      4b:      	call	0x50 <available+0x50>
      50:      	lea	rcx, [rip]              # 0x57 <available+0x57>
      57:      	mov	byte ptr [rip], al      # 0x5d <available+0x5d>
      5d:      	call	0x62 <available+0x62>
      62:      	movzx	eax, byte ptr [rip]     # 0x69 <available+0x69>
      69:      	add	rsp, 0x28
      6d:      	ret
      6e:      	nop

0000000000000070 <zmm>:
      70:      	movsxd	r8, r8d
      73:      	mov	r9d, 0x200
      79:      	jmp	0x7e <zmm+0xe>
      7e:      	nop

0000000000000080 <zmm19>:
      80:      	push	r14
      82:      	push	rsi
      83:      	push	rdi
      84:      	push	rbx
      85:      	sub	rsp, 0x28
      89:      	mov	edi, r8d
      8c:      	mov	rsi, rdx
      8f:      	mov	r14, rcx
      92:      	call	0x97 <zmm19+0x17>
      97:      	test	edi, edi
      99:      	jle	0xba <zmm19+0x3a>
      9b:      	nop	dword ptr [rax + rax]
      a0:      	mov	rbx, rsi
      a3:      	mov	rsi, r14
      a6:      	mov	rcx, rbx
      a9:      	mov	rdx, r14
      ac:      	call	0xb1 <zmm19+0x31>
      b1:      	dec	edi
      b3:      	mov	r14, rbx
      b6:      	jne	0xa0 <zmm19+0x20>
      b8:      	jmp	0xbd <zmm19+0x3d>
      ba:      	mov	rbx, r14
      bd:      	mov	rcx, rsi
      c0:      	mov	rdx, rbx
      c3:      	call	0xc8 <zmm19+0x48>
      c8:      	mov	rax, rbx
      cb:      	add	rsp, 0x28
      cf:      	pop	rbx
      d0:      	pop	rdi
      d1:      	pop	rsi
      d2:      	pop	r14
      d4:      	ret
      d5:      	nop	word ptr cs:[rax + rax]

00000000000000e0 <zmm27>:
      e0:      	push	r14
      e2:      	push	rsi
      e3:      	push	rdi
      e4:      	push	rbx
      e5:      	sub	rsp, 0x28
      e9:      	mov	edi, r8d
      ec:      	mov	rsi, rdx
      ef:      	mov	r14, rcx
      f2:      	call	0xf7 <zmm27+0x17>
      f7:      	test	edi, edi
      f9:      	jle	0x11a <zmm27+0x3a>
      fb:      	nop	dword ptr [rax + rax]
     100:      	mov	rbx, rsi
     103:      	mov	rsi, r14
     106:      	mov	rcx, rbx
     109:      	mov	rdx, r14
     10c:      	call	0x111 <zmm27+0x31>
     111:      	dec	edi
     113:      	mov	r14, rbx
     116:      	jne	0x100 <zmm27+0x20>
     118:      	jmp	0x11d <zmm27+0x3d>
     11a:      	mov	rbx, r14
     11d:      	mov	rcx, rsi
     120:      	mov	rdx, rbx
     123:      	call	0x128 <zmm27+0x48>
     128:      	mov	rax, rbx
     12b:      	add	rsp, 0x28
     12f:      	pop	rbx
     130:      	pop	rdi
     131:      	pop	rsi
     132:      	pop	r14
     134:      	ret

disassembly of section .text:

0000000000000000 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z>:
       0:      	push	rbp
       1:      	push	r15
       3:      	push	r14
       5:      	push	rsi
       6:      	push	rdi
       7:      	push	rbx
       8:      	sub	rsp, 0x38
       c:      	lea	rbp, [rsp + 0x30]
      11:      	cmp	r9d, 0x200
      18:      	mov	r14, rcx
      1b:      	mov	qword ptr [rbp], -0x2
      23:      	mov	ebx, r9d
      26:      	mov	rsi, r8
      29:      	mov	rdi, rdx
      2c:      	setne	al
      2f:      	cmp	r8, 0x40
      33:      	setb	cl
      36:      	or	cl, al
      38:      	jne	0x7b <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x7b>
      3a:      	mov	ecx, dword ptr [rip]    # 0x40 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x40>
      40:      	mov	rdx, qword ptr gs:[0x58]
      49:      	mov	eax, dword ptr [rip]    # 0x4f <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x4f>
      4f:      	mov	rcx, qword ptr [rdx + 8*rcx]
      53:      	cmp	eax, dword ptr [rcx]
      59:      	jg	0x124 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x124>
      5f:      	cmp	byte ptr [rip - 0x1], 0x1 # 0x65 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x65>
      66:      	jne	0x7b <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x7b>
      68:      	mov	rcx, r14
      6b:      	mov	rdx, rdi
      6e:      	mov	r8, rsi
      71:      	call	0x76 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x76>
      76:      	mov	r15, rax
      79:      	jmp	0xdf <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xdf>
      7b:      	test	r14, r14
      7e:      	sete	al
      81:      	test	rdi, rdi
      84:      	sete	cl
      87:      	or	cl, al
      89:      	cmp	ebx, 0x3
      8c:      	setl	al
      8f:      	or	al, cl
      91:      	jne	0xdc <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xdc>
      93:      	mov	ecx, dword ptr [rip]    # 0x99 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x99>
      99:      	mov	rdx, qword ptr gs:[0x58]
      a2:      	mov	eax, dword ptr [rip]    # 0xa8 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xa8>
      a8:      	mov	rcx, qword ptr [rdx + 8*rcx]
      ac:      	cmp	eax, dword ptr [rcx]
      b2:      	jg	0x15d <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x15d>
      b8:      	cmp	byte ptr [rip - 0x1], 0x1 # 0xbe <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xbe>
      bf:      	jne	0xdc <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xdc>
      c1:      	mov	rax, r14
      c4:      	sub	rax, rdi
      c7:      	mov	rcx, rdi
      ca:      	sub	rcx, r14
      cd:      	cmovb	rcx, rax
      d1:      	mov	eax, ebx
      d3:      	shl	rax, 0x9
      d7:      	cmp	rcx, rax
      da:      	jae	0xef <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xef>
      dc:      	xor	r15d, r15d
      df:      	mov	rax, r15
      e2:      	add	rsp, 0x38
      e6:      	pop	rbx
      e7:      	pop	rdi
      e8:      	pop	rsi
      e9:      	pop	r14
      eb:      	pop	r15
      ed:      	pop	rbp
      ee:      	ret
      ef:      	test	rsi, rsi
      f2:      	je	0x11f <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x11f>
      f4:      	nop	word ptr cs:[rax + rax]
     100:      	mov	r15, rdi
     103:      	mov	rdi, r14
     106:      	mov	rcx, r14
     109:      	mov	rdx, r15
     10c:      	mov	r8d, ebx
     10f:      	call	0x114 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x114>
     114:      	nop
     115:      	dec	rsi
     118:      	mov	r14, r15
     11b:      	jne	0x100 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x100>
     11d:      	jmp	0xdf <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xdf>
     11f:      	mov	r15, r14
     122:      	jmp	0xdf <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xdf>
     124:      	lea	rcx, [rip]              # 0x12b <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x12b>
     12b:      	call	0x130 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x130>
     130:      	cmp	dword ptr [rip - 0x1], -0x1 # 0x136 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x136>
     137:      	jne	0x5f <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x5f>
     13d:      	lea	rcx, [rbp - 0x1]
     141:      	call	0x146 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x146>
     146:      	lea	rcx, [rip]              # 0x14d <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x14d>
     14d:      	mov	byte ptr [rip], al      # 0x153 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x153>
     153:      	call	0x158 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x158>
     158:      	jmp	0x5f <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x5f>
     15d:      	lea	rcx, [rip]              # 0x164 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x164>
     164:      	call	0x169 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x169>
     169:      	cmp	dword ptr [rip - 0x1], -0x1 # 0x16f <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x16f>
     170:      	jne	0xb8 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xb8>
     176:      	lea	rcx, [rbp - 0x2]
     17a:      	call	0x17f <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x17f>
     17f:      	nop
     180:      	lea	rcx, [rip]              # 0x187 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x187>
     187:      	mov	byte ptr [rip], al      # 0x18d <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x18d>
     18d:      	call	0x192 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0x192>
     192:      	jmp	0xb8 <??$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z+0xb8>
     197:      	nop	word ptr [rax + rax]

00000000000001a0 <?dtor$21@?0???$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z@4ha>:
     1a0:      	mov	qword ptr [rsp + 0x10], rdx
     1a5:      	push	rbp
     1a6:      	push	r15
     1a8:      	push	r14
     1aa:      	push	rsi
     1ab:      	push	rdi
     1ac:      	push	rbx
     1ad:      	sub	rsp, 0x28
     1b1:      	lea	rbp, [rdx + 0x30]
     1b5:      	call	0x1ba <?dtor$21@?0???$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z@4ha+0x1a>
     1ba:      	int3
     1bb:      	nop	dword ptr [rax + rax]

00000000000001c0 <?dtor$22@?0???$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z@4ha>:
     1c0:      	mov	qword ptr [rsp + 0x10], rdx
     1c5:      	push	rbp
     1c6:      	push	r15
     1c8:      	push	r14
     1ca:      	push	rsi
     1cb:      	push	rdi
     1cc:      	push	rbx
     1cd:      	sub	rsp, 0x28
     1d1:      	lea	rbp, [rdx + 0x30]
     1d5:      	call	0x1da <?dtor$22@?0???$evolve@$0baaa@@zen4_life_max@@yapeaepeae0_kh@z@4ha+0x1a>
     1da:      	int3

disassembly of section .text:

0000000000000000 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz>:
       0:      	push	rbp
       1:      	push	rbx
       2:      	sub	rsp, 0x38
       6:      	lea	rbp, [rsp + 0x30]
       b:      	mov	qword ptr [rbp], -0x2
      13:      	mov	ecx, dword ptr [rip]    # 0x19 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x19>
      19:      	mov	rdx, qword ptr gs:[0x58]
      22:      	mov	eax, dword ptr [rip]    # 0x28 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x28>
      28:      	mov	rcx, qword ptr [rdx + 8*rcx]
      2c:      	cmp	eax, dword ptr [rcx]
      32:      	jg	0x61 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x61>
      34:      	cmp	byte ptr [rip - 0x1], 0x1 # 0x3a <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x3a>
      3b:      	jne	0x58 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x58>
      3d:      	mov	eax, 0x7
      42:      	xor	ecx, ecx
      44:      	cpuid
      46:      	not	ecx
      48:      	test	ecx, 0x102
      4e:      	sete	al
      51:      	add	rsp, 0x38
      55:      	pop	rbx
      56:      	pop	rbp
      57:      	ret
      58:      	xor	eax, eax
      5a:      	add	rsp, 0x38
      5e:      	pop	rbx
      5f:      	pop	rbp
      60:      	ret
      61:      	lea	rcx, [rip]              # 0x68 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x68>
      68:      	call	0x6d <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x6d>
      6d:      	cmp	dword ptr [rip - 0x1], -0x1 # 0x73 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x73>
      74:      	jne	0x34 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x34>
      76:      	lea	rcx, [rbp - 0x1]
      7a:      	call	0x7f <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x7f>
      7f:      	nop
      80:      	lea	rcx, [rip]              # 0x87 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x87>
      87:      	mov	byte ptr [rip], al      # 0x8d <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x8d>
      8d:      	call	0x92 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x92>
      92:      	jmp	0x34 <??r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x34>
      94:      	nop	word ptr cs:[rax + rax]

00000000000000a0 <?dtor$8@?0???r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz@4ha>:
      a0:      	mov	qword ptr [rsp + 0x10], rdx
      a5:      	push	rbp
      a6:      	push	rbx
      a7:      	sub	rsp, 0x28
      ab:      	lea	rbp, [rdx + 0x30]
      af:      	call	0xb4 <?dtor$8@?0???r<lambda_1>@?0??supports_tiles@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz@4ha+0x14>
      b4:      	int3

disassembly of section .text:

0000000000000000 <??r<lambda_1>@?0??supported@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz>:
       0:      	push	rbx
       1:      	xor	r8d, r8d
       4:      	xor	eax, eax
       6:      	xor	ecx, ecx
       8:      	cpuid
       a:      	cmp	eax, 0x7
       d:      	jb	0x55 <??r<lambda_1>@?0??supported@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x55>
       f:      	mov	eax, 0x1
      14:      	xor	ecx, ecx
      16:      	cpuid
      18:      	not	ecx
      1a:      	xor	r8d, r8d
      1d:      	test	ecx, 0x18000000
      23:      	jne	0x55 <??r<lambda_1>@?0??supported@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x55>
      25:      	xor	ecx, ecx
      27:      	xgetbv
      2a:      	not	eax
      2c:      	xor	r8d, r8d
      2f:      	test	al, -0x1a
      31:      	jne	0x55 <??r<lambda_1>@?0??supported@zen4_life_max@@ya_nxz@qeba?a?<auto>@@xz+0x55>
      33:      	mov	eax, 0x7
      38:      	xor	ecx, ecx
      3a:      	cpuid
      3c:      	not	ebx
      3e:      	mov	r8d, ecx
      41:      	test	ebx, 0xc0010020
      47:      	sete	al
      4a:      	and	r8d, 0x40
      4e:      	shr	r8d, 0x6
      52:      	and	r8b, al
      55:      	mov	eax, r8d
      58:      	pop	rbx
      59:      	ret

disassembly of section .text:

0000000000000000 <?tiled@zen4_life_max@@yapeaepeae0_k@z>:
       0:      	push	rbp
       1:      	push	r15
       3:      	push	r14
       5:      	push	rsi
       6:      	push	rdi
       7:      	push	rbx
       8:      	sub	rsp, 0x38
       c:      	lea	rbp, [rsp + 0x30]
      11:      	mov	qword ptr [rbp], -0x2
      19:      	mov	rdi, rdx
      1c:      	mov	rbx, rcx
      1f:      	mov	rsi, r8
      22:      	mov	ecx, dword ptr [rip]    # 0x28 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x28>
      28:      	mov	rdx, qword ptr gs:[0x58]
      31:      	mov	eax, dword ptr [rip]    # 0x37 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x37>
      37:      	mov	rcx, qword ptr [rdx + 8*rcx]
      3b:      	cmp	eax, dword ptr [rcx]
      41:      	jg	0x113 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x113>
      47:      	cmp	byte ptr [rip - 0x1], 0x1 # 0x4d <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x4d>
      4e:      	jne	0xfb <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfb>
      54:      	xor	r14d, r14d
      57:      	test	rbx, rbx
      5a:      	je	0xfe <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfe>
      60:      	test	rdi, rdi
      63:      	je	0xfe <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfe>
      69:      	mov	ecx, dword ptr [rip]    # 0x6f <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x6f>
      6f:      	mov	rdx, qword ptr gs:[0x58]
      78:      	mov	eax, dword ptr [rip]    # 0x7e <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x7e>
      7e:      	mov	rcx, qword ptr [rdx + 8*rcx]
      82:      	cmp	eax, dword ptr [rcx]
      88:      	jg	0x14c <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x14c>
      8e:      	cmp	byte ptr [rip - 0x1], 0x1 # 0x94 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x94>
      95:      	jne	0xfb <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfb>
      97:      	mov	rax, rbx
      9a:      	sub	rax, rdi
      9d:      	mov	rcx, rdi
      a0:      	sub	rcx, rbx
      a3:      	cmovb	rcx, rax
      a7:      	cmp	rcx, 0x40000
      ae:      	jb	0xfb <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfb>
      b0:      	test	rsi, rsi
      b3:      	je	0x10e <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x10e>
      b5:      	mov	rcx, rbx
      b8:      	mov	rdx, rdi
      bb:      	call	0xc0 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xc0>
      c0:      	nop
      c1:      	xor	r15d, r15d
      c4:      	mov	r14, rbx
      c7:      	mov	rbx, rdi
      ca:      	cmp	r15, rsi
      cd:      	jae	0xed <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xed>
      cf:      	nop
      d0:      	mov	rcx, rbx
      d3:      	mov	rdx, r14
      d6:      	call	0xdb <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xdb>
      db:      	nop
      dc:      	inc	r15
      df:      	mov	rdi, r14
      e2:      	mov	r14, rbx
      e5:      	mov	rbx, rdi
      e8:      	cmp	r15, rsi
      eb:      	jb	0xd0 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xd0>
      ed:      	mov	rcx, rbx
      f0:      	mov	rdx, r14
      f3:      	call	0xf8 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xf8>
      f8:      	nop
      f9:      	jmp	0xfe <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfe>
      fb:      	xor	r14d, r14d
      fe:      	mov	rax, r14
     101:      	add	rsp, 0x38
     105:      	pop	rbx
     106:      	pop	rdi
     107:      	pop	rsi
     108:      	pop	r14
     10a:      	pop	r15
     10c:      	pop	rbp
     10d:      	ret
     10e:      	mov	r14, rbx
     111:      	jmp	0xfe <?tiled@zen4_life_max@@yapeaepeae0_k@z+0xfe>
     113:      	lea	rcx, [rip]              # 0x11a <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x11a>
     11a:      	call	0x11f <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x11f>
     11f:      	cmp	dword ptr [rip - 0x1], -0x1 # 0x125 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x125>
     126:      	jne	0x47 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x47>
     12c:      	lea	rcx, [rbp - 0x1]
     130:      	call	0x135 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x135>
     135:      	lea	rcx, [rip]              # 0x13c <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x13c>
     13c:      	mov	byte ptr [rip], al      # 0x142 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x142>
     142:      	call	0x147 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x147>
     147:      	jmp	0x47 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x47>
     14c:      	lea	rcx, [rip]              # 0x153 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x153>
     153:      	call	0x158 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x158>
     158:      	cmp	dword ptr [rip - 0x1], -0x1 # 0x15e <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x15e>
     15f:      	jne	0x8e <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x8e>
     165:      	lea	rcx, [rbp - 0x2]
     169:      	call	0x16e <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x16e>
     16e:      	nop
     16f:      	lea	rcx, [rip]              # 0x176 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x176>
     176:      	mov	byte ptr [rip], al      # 0x17c <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x17c>
     17c:      	call	0x181 <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x181>
     181:      	jmp	0x8e <?tiled@zen4_life_max@@yapeaepeae0_k@z+0x8e>
     186:      	nop	word ptr cs:[rax + rax]

0000000000000190 <?dtor$23@?0??tiled@zen4_life_max@@yapeaepeae0_k@z@4ha>:
     190:      	mov	qword ptr [rsp + 0x10], rdx
     195:      	push	rbp
     196:      	push	r15
     198:      	push	r14
     19a:      	push	rsi
     19b:      	push	rdi
     19c:      	push	rbx
     19d:      	sub	rsp, 0x28
     1a1:      	lea	rbp, [rdx + 0x30]
     1a5:      	call	0x1aa <?dtor$23@?0??tiled@zen4_life_max@@yapeaepeae0_k@z@4ha+0x1a>
     1aa:      	int3
     1ab:      	nop	dword ptr [rax + rax]

00000000000001b0 <?dtor$24@?0??tiled@zen4_life_max@@yapeaepeae0_k@z@4ha>:
     1b0:      	mov	qword ptr [rsp + 0x10], rdx
     1b5:      	push	rbp
     1b6:      	push	r15
     1b8:      	push	r14
     1ba:      	push	rsi
     1bb:      	push	rdi
     1bc:      	push	rbx
     1bd:      	sub	rsp, 0x28
     1c1:      	lea	rbp, [rdx + 0x30]
     1c5:      	call	0x1ca <?dtor$24@?0??tiled@zen4_life_max@@yapeaepeae0_k@z@4ha+0x1a>
     1ca:      	int3

disassembly of section .text:

0000000000000000 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z>:
       0:      	push	rbp
       1:      	mov	eax, 0x1030
       6:      	call	0xb <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0xb>
       b:      	sub	rsp, rax
       e:      	lea	rbp, [rsp + 0x80]
      16:      	and	rsp, -0x40
      1a:      	vmovdqa64	zmm0, zmmword ptr [rip] # 0x24 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0x24>
      24:      	vpbroadcastq	zmm1, qword ptr [rip] # 0x2e <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0x2e>
      2e:      	vmovdqa64	zmm2, zmmword ptr [rip + 0x40] # 0x78 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0x78>
      38:      	vmovdqa64	zmm3, zmmword ptr [rip + 0x80] # 0xc2 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0xc2>
      42:      	add	rcx, 0x1c0
      49:      	xor	eax, eax
      4b:      	nop	dword ptr [rax + rax]
      50:      	mov	r8, -0x200
      57:      	mov	r9, rcx
      5a:      	nop	word ptr [rax + rax]
      60:      	vpermb	zmm4, zmm0, zmmword ptr [r9 - 0x1c0]
      67:      	vpermb	zmm5, zmm0, zmmword ptr [r9 - 0x180]
      6e:      	vpermb	zmm16, zmm0, zmmword ptr [r9 - 0x140]
      75:      	vpermb	zmm17, zmm0, zmmword ptr [r9 - 0x100]
      7c:      	vpermb	zmm18, zmm0, zmmword ptr [r9 - 0xc0]
      83:      	vpermb	zmm19, zmm0, zmmword ptr [r9 - 0x80]
      8a:      	vpermb	zmm20, zmm0, zmmword ptr [r9 - 0x40]
      91:      	vpermb	zmm21, zmm0, zmmword ptr [r9]
      97:      	add	r9, 0x8000
      9e:      	vgf2p8affineqb	zmm4, zmm1, zmm4, 0x0
      a5:      	vgf2p8affineqb	zmm5, zmm1, zmm5, 0x0
      ac:      	vgf2p8affineqb	zmm16, zmm1, zmm16, 0x0
      b3:      	vgf2p8affineqb	zmm17, zmm1, zmm17, 0x0
      ba:      	vgf2p8affineqb	zmm18, zmm1, zmm18, 0x0
      c1:      	vgf2p8affineqb	zmm19, zmm1, zmm19, 0x0
      c8:      	vgf2p8affineqb	zmm20, zmm1, zmm20, 0x0
      cf:      	vgf2p8affineqb	zmm21, zmm1, zmm21, 0x0
      d6:      	vpunpcklqdq	zmm22, zmm4, zmm5 # zmm22 = zmm4[0],zmm5[0],zmm4[2],zmm5[2],zmm4[4],zmm5[4],zmm4[6],zmm5[6]
      dc:      	vpunpcklqdq	zmm23, zmm16, zmm17 # zmm23 = zmm16[0],zmm17[0],zmm16[2],zmm17[2],zmm16[4],zmm17[4],zmm16[6],zmm17[6]
      e2:      	vpunpckhqdq	zmm4, zmm4, zmm5 # zmm4 = zmm4[1],zmm5[1],zmm4[3],zmm5[3],zmm4[5],zmm5[5],zmm4[7],zmm5[7]
      e8:      	vpunpckhqdq	zmm16, zmm16, zmm17 # zmm16 = zmm16[1],zmm17[1],zmm16[3],zmm17[3],zmm16[5],zmm17[5],zmm16[7],zmm17[7]
      ee:      	vpunpcklqdq	zmm17, zmm18, zmm19 # zmm17 = zmm18[0],zmm19[0],zmm18[2],zmm19[2],zmm18[4],zmm19[4],zmm18[6],zmm19[6]
      f4:      	vpunpckhqdq	zmm18, zmm18, zmm19 # zmm18 = zmm18[1],zmm19[1],zmm18[3],zmm19[3],zmm18[5],zmm19[5],zmm18[7],zmm19[7]
      fa:      	vpunpcklqdq	zmm19, zmm20, zmm21 # zmm19 = zmm20[0],zmm21[0],zmm20[2],zmm21[2],zmm20[4],zmm21[4],zmm20[6],zmm21[6]
     100:      	vpunpckhqdq	zmm20, zmm20, zmm21 # zmm20 = zmm20[1],zmm21[1],zmm20[3],zmm21[3],zmm20[5],zmm21[5],zmm20[7],zmm21[7]
     106:      	vshufi64x2	zmm5, zmm22, zmm23, 0xdd # zmm5 = zmm22[2,3,6,7],zmm23[2,3,6,7]
     10d:      	vshufi64x2	zmm21, zmm22, zmm23, 0x88 # zmm21 = zmm22[0,1,4,5],zmm23[0,1,4,5]
     114:      	vshufi64x2	zmm22, zmm4, zmm16, 0x88 # zmm22 = zmm4[0,1,4,5],zmm16[0,1,4,5]
     11b:      	vshufi64x2	zmm4, zmm4, zmm16, 0xdd # zmm4 = zmm4[2,3,6,7],zmm16[2,3,6,7]
     122:      	vshufi64x2	zmm16, zmm17, zmm19, 0x88 # zmm16 = zmm17[0,1,4,5],zmm19[0,1,4,5]
     129:      	vshufi64x2	zmm17, zmm17, zmm19, 0xdd # zmm17 = zmm17[2,3,6,7],zmm19[2,3,6,7]
     130:      	vshufi64x2	zmm19, zmm18, zmm20, 0x88 # zmm19 = zmm18[0,1,4,5],zmm20[0,1,4,5]
     137:      	vshufi64x2	zmm18, zmm18, zmm20, 0xdd # zmm18 = zmm18[2,3,6,7],zmm20[2,3,6,7]
     13e:      	vmovdqa64	zmm20, zmm21
     144:      	vmovdqa64	zmm23, zmm22
     14a:      	vpermt2b	zmm20, zmm2, zmm16
     150:      	vpermt2b	zmm23, zmm2, zmm19
     156:      	vmovdqa64	zmm24, zmm5
     15c:      	vpermt2b	zmm24, zmm2, zmm17
     162:      	vpermt2b	zmm21, zmm3, zmm16
     168:      	vpermt2b	zmm22, zmm3, zmm19
     16e:      	vpermt2b	zmm5, zmm3, zmm17
     174:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x200], zmm20
     17c:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x400], zmm23
     184:      	vmovdqa64	zmm23, zmm4
     18a:      	vpermt2b	zmm23, zmm2, zmm18
     190:      	vpermt2b	zmm4, zmm3, zmm18
     196:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x600], zmm24
     19e:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x800], zmm23
     1a6:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xa00], zmm21
     1ae:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xc00], zmm22
     1b6:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xe00], zmm5
     1be:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x1000], zmm4
     1c6:      	add	r8, 0x40
     1ca:      	jne	0x60 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0x60>
     1d0:      	xor	r8d, r8d
     1d3:      	nop	word ptr cs:[rax + rax]
     1e0:      	vmovdqa64	zmm16, zmmword ptr [rsp + r8 + 0x80]
     1e8:      	vmovdqa64	zmm17, zmmword ptr [rsp + r8 + 0xc0]
     1f0:      	vmovdqa64	zmm21, zmmword ptr [rsp + r8 + 0x140]
     1f8:      	vmovdqa64	zmm19, zmmword ptr [rsp + r8 + 0x100]
     200:      	vmovdqa64	zmm4, zmmword ptr [rsp + r8]
     207:      	vmovdqa64	zmm5, zmmword ptr [rsp + r8 + 0x40]
     20f:      	vmovdqa64	zmm23, zmmword ptr [rsp + r8 + 0x1c0]
     217:      	vpunpcklqdq	zmm24, zmm16, zmm17 # zmm24 = zmm16[0],zmm17[0],zmm16[2],zmm17[2],zmm16[4],zmm17[4],zmm16[6],zmm17[6]
     21d:      	vpunpckhqdq	zmm16, zmm16, zmm17 # zmm16 = zmm16[1],zmm17[1],zmm16[3],zmm17[3],zmm16[5],zmm17[5],zmm16[7],zmm17[7]
     223:      	vpunpcklqdq	zmm20, zmm19, zmm21 # zmm20 = zmm19[0],zmm21[0],zmm19[2],zmm21[2],zmm19[4],zmm21[4],zmm19[6],zmm21[6]
     229:      	vpunpckhqdq	zmm17, zmm19, zmm21 # zmm17 = zmm19[1],zmm21[1],zmm19[3],zmm21[3],zmm19[5],zmm21[5],zmm19[7],zmm21[7]
     22f:      	vmovdqa64	zmm21, zmmword ptr [rsp + r8 + 0x180]
     237:      	vpunpcklqdq	zmm18, zmm4, zmm5 # zmm18 = zmm4[0],zmm5[0],zmm4[2],zmm5[2],zmm4[4],zmm5[4],zmm4[6],zmm5[6]
     23d:      	vpunpckhqdq	zmm4, zmm4, zmm5 # zmm4 = zmm4[1],zmm5[1],zmm4[3],zmm5[3],zmm4[5],zmm5[5],zmm4[7],zmm5[7]
     243:      	vshufi64x2	zmm5, zmm18, zmm24, 0xdd # zmm5 = zmm18[2,3,6,7],zmm24[2,3,6,7]
     24a:      	vpunpcklqdq	zmm22, zmm21, zmm23 # zmm22 = zmm21[0],zmm23[0],zmm21[2],zmm23[2],zmm21[4],zmm23[4],zmm21[6],zmm23[6]
     250:      	vpunpckhqdq	zmm19, zmm21, zmm23 # zmm19 = zmm21[1],zmm23[1],zmm21[3],zmm23[3],zmm21[5],zmm23[5],zmm21[7],zmm23[7]
     256:      	vshufi64x2	zmm21, zmm18, zmm24, 0x88 # zmm21 = zmm18[0,1,4,5],zmm24[0,1,4,5]
     25d:      	vshufi64x2	zmm18, zmm4, zmm16, 0x88 # zmm18 = zmm4[0,1,4,5],zmm16[0,1,4,5]
     264:      	vshufi64x2	zmm4, zmm4, zmm16, 0xdd # zmm4 = zmm4[2,3,6,7],zmm16[2,3,6,7]
     26b:      	vshufi64x2	zmm16, zmm20, zmm22, 0x88 # zmm16 = zmm20[0,1,4,5],zmm22[0,1,4,5]
     272:      	vshufi64x2	zmm20, zmm20, zmm22, 0xdd # zmm20 = zmm20[2,3,6,7],zmm22[2,3,6,7]
     279:      	vshufi64x2	zmm22, zmm17, zmm19, 0x88 # zmm22 = zmm17[0,1,4,5],zmm19[0,1,4,5]
     280:      	vshufi64x2	zmm17, zmm17, zmm19, 0xdd # zmm17 = zmm17[2,3,6,7],zmm19[2,3,6,7]
     287:      	vshufi64x2	zmm19, zmm21, zmm16, 0x88 # zmm19 = zmm21[0,1,4,5],zmm16[0,1,4,5]
     28e:      	vshufi64x2	zmm16, zmm21, zmm16, 0xdd # zmm16 = zmm21[2,3,6,7],zmm16[2,3,6,7]
     295:      	vshufi64x2	zmm21, zmm18, zmm22, 0x88 # zmm21 = zmm18[0,1,4,5],zmm22[0,1,4,5]
     29c:      	vmovdqa64	zmmword ptr [rsp + r8], zmm19
     2a3:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x100], zmm16
     2ab:      	vshufi64x2	zmm19, zmm18, zmm22, 0xdd # zmm19 = zmm18[2,3,6,7],zmm22[2,3,6,7]
     2b2:      	vshufi64x2	zmm18, zmm5, zmm20, 0x88 # zmm18 = zmm5[0,1,4,5],zmm20[0,1,4,5]
     2b9:      	vshufi64x2	zmm16, zmm4, zmm17, 0x88 # zmm16 = zmm4[0,1,4,5],zmm17[0,1,4,5]
     2c0:      	vshufi64x2	zmm5, zmm5, zmm20, 0xdd # zmm5 = zmm5[2,3,6,7],zmm20[2,3,6,7]
     2c7:      	vshufi64x2	zmm4, zmm4, zmm17, 0xdd # zmm4 = zmm4[2,3,6,7],zmm17[2,3,6,7]
     2ce:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x40], zmm21
     2d6:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x140], zmm19
     2de:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x80], zmm18
     2e6:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x180], zmm5
     2ee:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xc0], zmm16
     2f6:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x1c0], zmm4
     2fe:      	vmovups	zmm5, zmmword ptr [rsp + r8 + 0x180]
     306:      	vmovups	zmm16, zmmword ptr [rsp + r8 + 0x140]
     30e:      	vmovdqu64	zmm4, zmmword ptr [rsp + r8 + 0x1c0]
     316:      	vmovups	zmmword ptr [rdx + r8 + 0x180], zmm5
     31e:      	vmovups	zmm5, zmmword ptr [rsp + r8 + 0x100]
     326:      	vmovups	zmmword ptr [rdx + r8 + 0x140], zmm16
     32e:      	vmovups	zmm16, zmmword ptr [rsp + r8 + 0xc0]
     336:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x1c0], zmm4
     33e:      	vmovups	zmmword ptr [rdx + r8 + 0x100], zmm5
     346:      	vmovups	zmm5, zmmword ptr [rsp + r8 + 0x80]
     34e:      	vmovups	zmmword ptr [rdx + r8 + 0xc0], zmm16
     356:      	vmovdqu64	zmm16, zmmword ptr [rsp + r8 + 0x40]
     35e:      	vmovups	zmmword ptr [rdx + r8 + 0x80], zmm5
     366:      	vmovdqu64	zmm5, zmmword ptr [rsp + r8]
     36d:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x40], zmm16
     375:      	vmovdqu64	zmmword ptr [rdx + r8], zmm5
     37c:      	add	r8, 0x200
     383:      	cmp	r8, 0x1000
     38a:      	jne	0x1e0 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0x1e0>
     390:      	inc	rax
     393:      	add	rcx, 0x200
     39a:      	add	rdx, 0x1000
     3a1:      	cmp	rax, 0x40
     3a5:      	jne	0x50 <??$convert@$0a@@detail@zen4_life_max@@yaxpeibepeiae@z+0x50>
     3ab:      	lea	rsp, [rbp + 0xfb0]
     3b2:      	pop	rbp
     3b3:      	vzeroupper
     3b6:      	ret

disassembly of section .text:

0000000000000000 <??$tile_step@$01$06@detail@zen4_life_max@@yaxpeibepeiae@z>:
       0:      	vmovdqu64	zmm0, zmmword ptr [rcx + 0x3ffc0]
       a:      	vmovdqu64	zmm1, zmmword ptr [rcx + 0xfc0]
      11:      	vmovdqu64	zmm2, zmmword ptr [rcx + 0x1fc0]
      18:      	vmovdqu64	zmm16, zmmword ptr [rcx]
      1e:      	vmovdqu64	zmm5, zmmword ptr [rcx + 0x1000]
      25:      	mov	rax, -0x3
      2c:      	xor	r8d, r8d
      2f:      	valignq	zmm0, zmm0, zmm0, 0x7   # zmm0 = zmm0[7,0,1,2,3,4,5,6]
      36:      	vmovdqa64	zmm3, zmm0
      3c:      	vpternlogd	zmm0, zmm1, zmm2, 0xe8 # zmm0 = (zmm0 | zmm1) & ((zmm0 & zmm1) | zmm2)
      43:      	vpternlogd	zmm3, zmm1, zmm2, 0x96 # zmm3 = zmm3 ^ zmm1 ^ zmm2
      4a:      	vprolq	zmm1, zmm0, 0x1
      51:      	vmovdqu64	zmm0, zmmword ptr [rcx + 0x3f000]
      5b:      	vprolq	zmm2, zmm3, 0x1
      62:      	valignq	zmm3, zmm0, zmm0, 0x7   # zmm3 = zmm0[7,0,1,2,3,4,5,6]
      69:      	vmovdqa64	zmm4, zmm3
      6f:      	vpternlogd	zmm4, zmm16, zmm5, 0x96 # zmm4 = zmm4 ^ zmm16 ^ zmm5
      76:      	vpternlogd	zmm3, zmm16, zmm5, 0xe8 # zmm3 = (zmm3 | zmm16) & ((zmm3 & zmm16) | zmm5)
      7d:      	vmovdqa64	zmm17, zmm4
      83:      	vmovdqa64	zmm5, zmm3
      89:      	nop	dword ptr [rax]
      90:      	vmovdqu64	zmm18, zmmword ptr [rcx + r8 + 0x3f040]
      9b:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 + 0x40]
      a3:      	vmovdqu64	zmm20, zmmword ptr [rcx + r8 + 0x1040]
      ab:      	vmovdqa64	zmm22, zmm1
      b1:      	add	rax, 0x3
      b5:      	valignq	zmm18, zmm18, zmm18, 0x7 # zmm18 = zmm18[7,0,1,2,3,4,5,6]
      bc:      	vmovdqa64	zmm21, zmm18
      c2:      	vpternlogd	zmm21, zmm19, zmm20, 0x96 # zmm21 = zmm21 ^ zmm19 ^ zmm20
      c9:      	vpternlogd	zmm18, zmm19, zmm20, 0xe8 # zmm18 = (zmm18 | zmm19) & ((zmm18 & zmm19) | zmm20)
      d0:      	vmovdqa64	zmm20, zmm2
      d6:      	vpternlogd	zmm20, zmm17, zmm21, 0x96 # zmm20 = zmm20 ^ zmm17 ^ zmm21
      dd:      	vpternlogd	zmm2, zmm17, zmm21, 0x7e # zmm2 = (zmm2 ^ zmm17) | (zmm2 ^ zmm21)
      e4:      	vpternlogd	zmm22, zmm5, zmm18, 0x16 # zmm22 = zmm22 ^ ((zmm22 & zmm5) | (zmm5 ^ zmm18))
      eb:      	vpternlogd	zmm1, zmm18, zmm20, 0xe8 # zmm1 = (zmm1 | zmm18) & ((zmm1 & zmm18) | zmm20)
      f2:      	vpternlogd	zmm1, zmm2, zmm22, 0x89 # zmm1 = ~(zmm2 ^ zmm22) & (zmm2 | ~zmm1)
      f9:      	vmovdqa64	zmm22, zmm5
      ff:      	vpternlogd	zmm1, zmm16, zmm20, 0xe0 # zmm1 = zmm1 & (zmm16 | zmm20)
     106:      	vmovdqu64	zmm20, zmmword ptr [rcx + r8 + 0x80]
     10e:      	vmovdqu64	zmm16, zmmword ptr [rcx + r8 + 0x1080]
     116:      	vmovdqu64	zmmword ptr [rdx + r8], zmm1
     11d:      	vmovdqu64	zmm1, zmmword ptr [rcx + r8 + 0x3f080]
     128:      	valignq	zmm1, zmm1, zmm1, 0x7   # zmm1 = zmm1[7,0,1,2,3,4,5,6]
     12f:      	vmovdqa64	zmm2, zmm1
     135:      	vpternlogd	zmm2, zmm20, zmm16, 0x96 # zmm2 = zmm2 ^ zmm20 ^ zmm16
     13c:      	vpternlogd	zmm1, zmm20, zmm16, 0xe8 # zmm1 = (zmm1 | zmm20) & ((zmm1 & zmm20) | zmm16)
     143:      	vmovdqa64	zmm16, zmm17
     149:      	vpternlogd	zmm16, zmm21, zmm2, 0x96 # zmm16 = zmm16 ^ zmm21 ^ zmm2
     150:      	vpternlogd	zmm17, zmm21, zmm2, 0x7e # zmm17 = (zmm17 ^ zmm21) | (zmm17 ^ zmm2)
     157:      	vpternlogd	zmm22, zmm18, zmm1, 0x16 # zmm22 = zmm22 ^ ((zmm22 & zmm18) | (zmm18 ^ zmm1))
     15e:      	vpternlogd	zmm5, zmm1, zmm16, 0xe8 # zmm5 = (zmm5 | zmm1) & ((zmm5 & zmm1) | zmm16)
     165:      	vpternlogd	zmm5, zmm17, zmm22, 0x89 # zmm5 = ~(zmm17 ^ zmm22) & (zmm17 | ~zmm5)
     16c:      	vmovdqa64	zmm22, zmm18
     172:      	vpternlogd	zmm5, zmm19, zmm16, 0xe0 # zmm5 = zmm5 & (zmm19 | zmm16)
     179:      	vmovdqu64	zmm16, zmmword ptr [rcx + r8 + 0xc0]
     181:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 + 0x10c0]
     189:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x40], zmm5
     191:      	vmovdqu64	zmm5, zmmword ptr [rcx + r8 + 0x3f0c0]
     19c:      	valignq	zmm5, zmm5, zmm5, 0x7   # zmm5 = zmm5[7,0,1,2,3,4,5,6]
     1a3:      	vmovdqa64	zmm17, zmm5
     1a9:      	vpternlogd	zmm17, zmm16, zmm19, 0x96 # zmm17 = zmm17 ^ zmm16 ^ zmm19
     1b0:      	vpternlogd	zmm5, zmm16, zmm19, 0xe8 # zmm5 = (zmm5 | zmm16) & ((zmm5 & zmm16) | zmm19)
     1b7:      	vmovdqa64	zmm19, zmm21
     1bd:      	vpternlogd	zmm19, zmm2, zmm17, 0x96 # zmm19 = zmm19 ^ zmm2 ^ zmm17
     1c4:      	vpternlogd	zmm21, zmm2, zmm17, 0x7e # zmm21 = (zmm21 ^ zmm2) | (zmm21 ^ zmm17)
     1cb:      	vpternlogd	zmm22, zmm1, zmm5, 0x16 # zmm22 = zmm22 ^ ((zmm22 & zmm1) | (zmm1 ^ zmm5))
     1d2:      	vpternlogd	zmm18, zmm5, zmm19, 0xe8 # zmm18 = (zmm18 | zmm5) & ((zmm18 & zmm5) | zmm19)
     1d9:      	vpternlogd	zmm18, zmm21, zmm22, 0x89 # zmm18 = ~(zmm21 ^ zmm22) & (zmm21 | ~zmm18)
     1e0:      	vpternlogd	zmm18, zmm20, zmm19, 0xe0 # zmm18 = zmm18 & (zmm20 | zmm19)
     1e7:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x80], zmm18
     1ef:      	add	r8, 0xc0
     1f6:      	cmp	rax, 0x3c
     1fa:      	jb	0x90 <??$tile_step@$01$06@detail@zen4_life_max@@yaxpeibepeiae@z+0x90>
     200:      	vprolq	zmm4, zmm4, 0x3f
     207:      	vprolq	zmm3, zmm3, 0x3f
     20e:      	vmovdqa64	zmm18, zmm2
     214:      	mov	r8d, 0x1
     21a:      	mov	eax, 0x2180
     21f:      	vpternlogd	zmm18, zmm17, zmm4, 0x96 # zmm18 = zmm18 ^ zmm17 ^ zmm4
     226:      	vpternlogd	zmm5, zmm1, zmm3, 0x16 # zmm5 = zmm5 ^ ((zmm5 & zmm1) | (zmm1 ^ zmm3))
     22d:      	vpternlogd	zmm2, zmm17, zmm4, 0x7e # zmm2 = (zmm2 ^ zmm17) | (zmm2 ^ zmm4)
     234:      	vpternlogd	zmm1, zmm3, zmm18, 0xe8 # zmm1 = (zmm1 | zmm3) & ((zmm1 & zmm3) | zmm18)
     23b:      	vpternlogd	zmm1, zmm2, zmm5, 0x89 # zmm1 = ~(zmm2 ^ zmm5) & (zmm2 | ~zmm1)
     242:      	vpternlogd	zmm16, zmm18, zmm1, 0xa8 # zmm16 = zmm1 & (zmm16 | zmm18)
     249:      	vmovdqu64	zmmword ptr [rdx + 0xfc0], zmm16
     250:      	mov	r9, r8
     253:      	shl	r9, 0xc
     257:      	mov	r10, -0x7
     25e:      	mov	r11, rax
     261:      	vmovdqu64	zmm1, zmmword ptr [rcx + r9 - 0x40]
     269:      	vmovdqu64	zmm2, zmmword ptr [rcx + r9 + 0xfc0]
     271:      	vmovdqu64	zmm3, zmmword ptr [rcx + r9 + 0x1fc0]
     279:      	vmovdqu64	zmm24, zmmword ptr [rcx + r9]
     280:      	vmovdqu64	zmm20, zmmword ptr [rcx + r9 + 0x1000]
     288:      	vmovdqa64	zmm4, zmm1
     28e:      	vpternlogd	zmm1, zmm2, zmm3, 0xe8 # zmm1 = (zmm1 | zmm2) & ((zmm1 & zmm2) | zmm3)
     295:      	vpternlogd	zmm4, zmm2, zmm3, 0x96 # zmm4 = zmm4 ^ zmm2 ^ zmm3
     29c:      	vprolq	zmm17, zmm1, 0x1
     2a3:      	vmovdqu64	zmm1, zmmword ptr [rcx + r9 + 0x2fc0]
     2ae:      	vprolq	zmm18, zmm4, 0x1
     2b5:      	vmovdqa64	zmm4, zmm2
     2bb:      	vpternlogd	zmm4, zmm3, zmm1, 0x96 # zmm4 = zmm4 ^ zmm3 ^ zmm1
     2c2:      	vpternlogd	zmm2, zmm3, zmm1, 0xe8 # zmm2 = (zmm2 | zmm3) & ((zmm2 & zmm3) | zmm1)
     2c9:      	vmovdqu64	zmm3, zmmword ptr [rcx + r9 - 0x1000]
     2d1:      	vmovdqu64	zmm1, zmmword ptr [rcx + r9 + 0x2000]
     2dc:      	vprolq	zmm16, zmm4, 0x1
     2e3:      	vprolq	zmm5, zmm2, 0x1
     2ea:      	vmovdqa64	zmm2, zmm24
     2f0:      	vmovdqa64	zmm4, zmm3
     2f6:      	vpternlogd	zmm2, zmm20, zmm1, 0x96 # zmm2 = zmm2 ^ zmm20 ^ zmm1
     2fd:      	vpternlogd	zmm4, zmm24, zmm20, 0x96 # zmm4 = zmm4 ^ zmm24 ^ zmm20
     304:      	vpternlogd	zmm3, zmm24, zmm20, 0xe8 # zmm3 = (zmm3 | zmm24) & ((zmm3 & zmm24) | zmm20)
     30b:      	vpternlogd	zmm1, zmm20, zmm24, 0xe8 # zmm1 = (zmm1 | zmm20) & ((zmm1 & zmm20) | zmm24)
     312:      	vmovdqa64	zmm23, zmm4
     318:      	vmovdqa64	zmm21, zmm3
     31e:      	vmovdqa64	zmm22, zmm2
     324:      	vmovdqa64	zmm19, zmm1
     32a:      	nop	word ptr [rax + rax]
     330:      	vmovdqu64	zmm25, zmmword ptr [rcx + r11 - 0x2140]
     33b:      	vmovdqu64	zmm29, zmmword ptr [rcx + r11 - 0x1140]
     343:      	vmovdqu64	zmm28, zmmword ptr [rcx + r11 - 0x140]
     34b:      	vmovdqa64	zmm27, zmm18
     351:      	vmovdqa64	zmm30, zmm17
     357:      	vmovdqu64	zmm31, zmmword ptr [rcx + r11 + 0xfc0]
     35f:      	add	r10, 0x7
     363:      	vmovdqa64	zmm26, zmm25
     369:      	vpternlogd	zmm26, zmm29, zmm28, 0x96 # zmm26 = zmm26 ^ zmm29 ^ zmm28
     370:      	vpternlogd	zmm25, zmm29, zmm28, 0xe8 # zmm25 = (zmm25 | zmm29) & ((zmm25 & zmm29) | zmm28)
     377:      	vpternlogd	zmm27, zmm23, zmm26, 0x96 # zmm27 = zmm27 ^ zmm23 ^ zmm26
     37e:      	vpternlogd	zmm18, zmm23, zmm26, 0x7e # zmm18 = (zmm18 ^ zmm23) | (zmm18 ^ zmm26)
     385:      	vpternlogd	zmm30, zmm21, zmm25, 0x16 # zmm30 = zmm30 ^ ((zmm30 & zmm21) | (zmm21 ^ zmm25))
     38c:      	vpternlogd	zmm17, zmm25, zmm27, 0xe8 # zmm17 = (zmm17 | zmm25) & ((zmm17 & zmm25) | zmm27)
     393:      	vpternlogd	zmm17, zmm18, zmm30, 0x89 # zmm17 = ~(zmm18 ^ zmm30) & (zmm18 | ~zmm17)
     39a:      	vmovdqa64	zmm18, zmm16
     3a0:      	vmovdqu64	zmm30, zmmword ptr [rcx + r11 - 0x1100]
     3a8:      	vpternlogd	zmm17, zmm24, zmm27, 0xe0 # zmm17 = zmm17 & (zmm24 | zmm27)
     3af:      	vmovdqa64	zmm24, zmm29
     3b5:      	vmovdqa64	zmm27, zmm5
     3bb:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x1180], zmm17
     3c3:      	vmovdqu64	zmm17, zmmword ptr [rcx + r11 + 0xec0]
     3cb:      	vpternlogd	zmm24, zmm28, zmm17, 0x96 # zmm24 = zmm24 ^ zmm28 ^ zmm17
     3d2:      	vpternlogd	zmm17, zmm28, zmm29, 0xe8 # zmm17 = (zmm17 | zmm28) & ((zmm17 & zmm28) | zmm29)
     3d9:      	vpternlogd	zmm18, zmm22, zmm24, 0x96 # zmm18 = zmm18 ^ zmm22 ^ zmm24
     3e0:      	vpternlogd	zmm16, zmm22, zmm24, 0x7e # zmm16 = (zmm16 ^ zmm22) | (zmm16 ^ zmm24)
     3e7:      	vpternlogd	zmm27, zmm19, zmm17, 0x16 # zmm27 = zmm27 ^ ((zmm27 & zmm19) | (zmm19 ^ zmm17))
     3ee:      	vpternlogd	zmm5, zmm17, zmm18, 0xe8 # zmm5 = (zmm5 | zmm17) & ((zmm5 & zmm17) | zmm18)
     3f5:      	vpternlogd	zmm5, zmm16, zmm27, 0x89 # zmm5 = ~(zmm16 ^ zmm27) & (zmm16 | ~zmm5)
     3fc:      	vmovdqa64	zmm16, zmm23
     402:      	vpternlogd	zmm5, zmm20, zmm18, 0xe0 # zmm5 = zmm5 & (zmm20 | zmm18)
     409:      	vmovdqu64	zmm20, zmmword ptr [rcx + r11 - 0x100]
     411:      	vmovdqa64	zmm18, zmm21
     417:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x180], zmm5
     41f:      	vmovdqu64	zmm5, zmmword ptr [rcx + r11 - 0x2100]
     42a:      	vmovdqa64	zmm27, zmm5
     430:      	vpternlogd	zmm27, zmm30, zmm20, 0x96 # zmm27 = zmm27 ^ zmm30 ^ zmm20
     437:      	vpternlogd	zmm5, zmm30, zmm20, 0xe8 # zmm5 = (zmm5 | zmm30) & ((zmm5 & zmm30) | zmm20)
     43e:      	vpternlogd	zmm16, zmm26, zmm27, 0x96 # zmm16 = zmm16 ^ zmm26 ^ zmm27
     445:      	vpternlogd	zmm23, zmm26, zmm27, 0x7e # zmm23 = (zmm23 ^ zmm26) | (zmm23 ^ zmm27)
     44c:      	vpternlogd	zmm18, zmm25, zmm5, 0x16 # zmm18 = zmm18 ^ ((zmm18 & zmm25) | (zmm25 ^ zmm5))
     453:      	vpternlogd	zmm21, zmm5, zmm16, 0xe8 # zmm21 = (zmm21 | zmm5) & ((zmm21 & zmm5) | zmm16)
     45a:      	vpternlogd	zmm21, zmm23, zmm18, 0x89 # zmm21 = ~(zmm23 ^ zmm18) & (zmm23 | ~zmm21)
     461:      	vmovdqu64	zmm18, zmmword ptr [rcx + r11 + 0xf00]
     469:      	vmovdqa64	zmm23, zmm30
     46f:      	vpternlogd	zmm21, zmm29, zmm16, 0xe0 # zmm21 = zmm21 & (zmm29 | zmm16)
     476:      	vmovdqa64	zmm16, zmm22
     47c:      	vmovdqa64	zmm29, zmm25
     482:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x1140], zmm21
     48a:      	vmovdqa64	zmm21, zmm19
     490:      	vpternlogd	zmm23, zmm20, zmm18, 0x96 # zmm23 = zmm23 ^ zmm20 ^ zmm18
     497:      	vpternlogd	zmm18, zmm20, zmm30, 0xe8 # zmm18 = (zmm18 | zmm20) & ((zmm18 & zmm20) | zmm30)
     49e:      	vpternlogd	zmm16, zmm24, zmm23, 0x96 # zmm16 = zmm16 ^ zmm24 ^ zmm23
     4a5:      	vpternlogd	zmm22, zmm24, zmm23, 0x7e # zmm22 = (zmm22 ^ zmm24) | (zmm22 ^ zmm23)
     4ac:      	vpternlogd	zmm21, zmm17, zmm18, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm17) | (zmm17 ^ zmm18))
     4b3:      	vpternlogd	zmm19, zmm18, zmm16, 0xe8 # zmm19 = (zmm19 | zmm18) & ((zmm19 & zmm18) | zmm16)
     4ba:      	vpternlogd	zmm19, zmm22, zmm21, 0x89 # zmm19 = ~(zmm22 ^ zmm21) & (zmm22 | ~zmm19)
     4c1:      	vmovdqu64	zmm22, zmmword ptr [rcx + r11 - 0x10c0]
     4c9:      	vmovdqa64	zmm21, zmm26
     4cf:      	vpternlogd	zmm19, zmm28, zmm16, 0xe0 # zmm19 = zmm19 & (zmm28 | zmm16)
     4d6:      	vmovdqu64	zmm16, zmmword ptr [rcx + r11 - 0x20c0]
     4e1:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x140], zmm19
     4e9:      	vmovdqu64	zmm19, zmmword ptr [rcx + r11 - 0xc0]
     4f1:      	vmovdqa64	zmm28, zmm16
     4f7:      	vpternlogd	zmm28, zmm22, zmm19, 0x96 # zmm28 = zmm28 ^ zmm22 ^ zmm19
     4fe:      	vpternlogd	zmm16, zmm22, zmm19, 0xe8 # zmm16 = (zmm16 | zmm22) & ((zmm16 & zmm22) | zmm19)
     505:      	vpternlogd	zmm21, zmm27, zmm28, 0x96 # zmm21 = zmm21 ^ zmm27 ^ zmm28
     50c:      	vpternlogd	zmm26, zmm27, zmm28, 0x7e # zmm26 = (zmm26 ^ zmm27) | (zmm26 ^ zmm28)
     513:      	vpternlogd	zmm29, zmm5, zmm16, 0x16 # zmm29 = zmm29 ^ ((zmm29 & zmm5) | (zmm5 ^ zmm16))
     51a:      	vpternlogd	zmm25, zmm16, zmm21, 0xe8 # zmm25 = (zmm25 | zmm16) & ((zmm25 & zmm16) | zmm21)
     521:      	vpternlogd	zmm25, zmm26, zmm29, 0x89 # zmm25 = ~(zmm26 ^ zmm29) & (zmm26 | ~zmm25)
     528:      	vmovdqa64	zmm29, zmm22
     52e:      	vmovdqa64	zmm26, zmm17
     534:      	vpternlogd	zmm25, zmm30, zmm21, 0xe0 # zmm25 = zmm25 & (zmm30 | zmm21)
     53b:      	vmovdqu64	zmm21, zmmword ptr [rcx + r11 + 0xf40]
     543:      	vmovdqa64	zmm30, zmm5
     549:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x1100], zmm25
     551:      	vmovdqa64	zmm25, zmm24
     557:      	vpternlogd	zmm29, zmm19, zmm21, 0x96 # zmm29 = zmm29 ^ zmm19 ^ zmm21
     55e:      	vpternlogd	zmm21, zmm19, zmm22, 0xe8 # zmm21 = (zmm21 | zmm19) & ((zmm21 & zmm19) | zmm22)
     565:      	vpternlogd	zmm25, zmm23, zmm29, 0x96 # zmm25 = zmm25 ^ zmm23 ^ zmm29
     56c:      	vpternlogd	zmm24, zmm23, zmm29, 0x7e # zmm24 = (zmm24 ^ zmm23) | (zmm24 ^ zmm29)
     573:      	vpternlogd	zmm26, zmm18, zmm21, 0x16 # zmm26 = zmm26 ^ ((zmm26 & zmm18) | (zmm18 ^ zmm21))
     57a:      	vpternlogd	zmm17, zmm21, zmm25, 0xe8 # zmm17 = (zmm17 | zmm21) & ((zmm17 & zmm21) | zmm25)
     581:      	vpternlogd	zmm17, zmm24, zmm26, 0x89 # zmm17 = ~(zmm24 ^ zmm26) & (zmm24 | ~zmm17)
     588:      	vmovdqa64	zmm26, zmm27
     58e:      	vpternlogd	zmm17, zmm20, zmm25, 0xe0 # zmm17 = zmm17 & (zmm20 | zmm25)
     595:      	vmovdqu64	zmm20, zmmword ptr [rcx + r11 - 0x2080]
     5a0:      	vmovdqu64	zmm25, zmmword ptr [rcx + r11 - 0x1080]
     5a8:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x100], zmm17
     5b0:      	vmovdqu64	zmm17, zmmword ptr [rcx + r11 - 0x80]
     5b8:      	vmovdqa64	zmm24, zmm20
     5be:      	vpternlogd	zmm24, zmm25, zmm17, 0x96 # zmm24 = zmm24 ^ zmm25 ^ zmm17
     5c5:      	vpternlogd	zmm20, zmm25, zmm17, 0xe8 # zmm20 = (zmm20 | zmm25) & ((zmm20 & zmm25) | zmm17)
     5cc:      	vpternlogd	zmm26, zmm28, zmm24, 0x96 # zmm26 = zmm26 ^ zmm28 ^ zmm24
     5d3:      	vpternlogd	zmm27, zmm28, zmm24, 0x7e # zmm27 = (zmm27 ^ zmm28) | (zmm27 ^ zmm24)
     5da:      	vpternlogd	zmm30, zmm16, zmm20, 0x16 # zmm30 = zmm30 ^ ((zmm30 & zmm16) | (zmm16 ^ zmm20))
     5e1:      	vpternlogd	zmm5, zmm20, zmm26, 0xe8 # zmm5 = (zmm5 | zmm20) & ((zmm5 & zmm20) | zmm26)
     5e8:      	vpternlogd	zmm5, zmm27, zmm30, 0x89 # zmm5 = ~(zmm27 ^ zmm30) & (zmm27 | ~zmm5)
     5ef:      	vmovdqa64	zmm30, zmm25
     5f5:      	vmovdqa64	zmm27, zmm16
     5fb:      	vpternlogd	zmm5, zmm22, zmm26, 0xe0 # zmm5 = zmm5 & (zmm22 | zmm26)
     602:      	vmovdqu64	zmm22, zmmword ptr [rcx + r11 + 0xf80]
     60a:      	vmovdqa64	zmm26, zmm18
     610:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x10c0], zmm5
     618:      	vmovdqa64	zmm5, zmm23
     61e:      	vpternlogd	zmm30, zmm17, zmm22, 0x96 # zmm30 = zmm30 ^ zmm17 ^ zmm22
     625:      	vpternlogd	zmm22, zmm17, zmm25, 0xe8 # zmm22 = (zmm22 | zmm17) & ((zmm22 & zmm17) | zmm25)
     62c:      	vpternlogd	zmm5, zmm29, zmm30, 0x96 # zmm5 = zmm5 ^ zmm29 ^ zmm30
     633:      	vpternlogd	zmm23, zmm29, zmm30, 0x7e # zmm23 = (zmm23 ^ zmm29) | (zmm23 ^ zmm30)
     63a:      	vpternlogd	zmm26, zmm21, zmm22, 0x16 # zmm26 = zmm26 ^ ((zmm26 & zmm21) | (zmm21 ^ zmm22))
     641:      	vpternlogd	zmm18, zmm22, zmm5, 0xe8 # zmm18 = (zmm18 | zmm22) & ((zmm18 & zmm22) | zmm5)
     648:      	vpternlogd	zmm18, zmm23, zmm26, 0x89 # zmm18 = ~(zmm23 ^ zmm26) & (zmm23 | ~zmm18)
     64f:      	vmovdqu64	zmm23, zmmword ptr [rcx + r11 - 0x40]
     657:      	vpternlogd	zmm18, zmm19, zmm5, 0xe0 # zmm18 = zmm18 & (zmm19 | zmm5)
     65e:      	vmovdqu64	zmm19, zmmword ptr [rcx + r11 - 0x2040]
     669:      	vmovdqu64	zmm5, zmmword ptr [rcx + r11 - 0x1040]
     671:      	vmovdqu64	zmmword ptr [rdx + r11 - 0xc0], zmm18
     679:      	vmovdqa64	zmm18, zmm28
     67f:      	vmovdqa64	zmm26, zmm19
     685:      	vpternlogd	zmm26, zmm5, zmm23, 0x96 # zmm26 = zmm26 ^ zmm5 ^ zmm23
     68c:      	vpternlogd	zmm19, zmm5, zmm23, 0xe8 # zmm19 = (zmm19 | zmm5) & ((zmm19 & zmm5) | zmm23)
     693:      	vpternlogd	zmm18, zmm24, zmm26, 0x96 # zmm18 = zmm18 ^ zmm24 ^ zmm26
     69a:      	vpternlogd	zmm28, zmm24, zmm26, 0x7e # zmm28 = (zmm28 ^ zmm24) | (zmm28 ^ zmm26)
     6a1:      	vpternlogd	zmm27, zmm20, zmm19, 0x16 # zmm27 = zmm27 ^ ((zmm27 & zmm20) | (zmm20 ^ zmm19))
     6a8:      	vpternlogd	zmm16, zmm19, zmm18, 0xe8 # zmm16 = (zmm16 | zmm19) & ((zmm16 & zmm19) | zmm18)
     6af:      	vpternlogd	zmm16, zmm28, zmm27, 0x89 # zmm16 = ~(zmm28 ^ zmm27) & (zmm28 | ~zmm16)
     6b6:      	vmovdqa64	zmm27, zmm5
     6bc:      	vpternlogd	zmm27, zmm23, zmm31, 0x96 # zmm27 = zmm27 ^ zmm23 ^ zmm31
     6c3:      	vpternlogd	zmm31, zmm23, zmm5, 0xe8 # zmm31 = (zmm31 | zmm23) & ((zmm31 & zmm23) | zmm5)
     6ca:      	vmovdqu64	zmm28, zmmword ptr [rcx + r11]
     6d1:      	vpternlogd	zmm16, zmm25, zmm18, 0xe0 # zmm16 = zmm16 & (zmm25 | zmm18)
     6d8:      	vmovdqa64	zmm18, zmm21
     6de:      	vpternlogd	zmm18, zmm22, zmm31, 0x16 # zmm18 = zmm18 ^ ((zmm18 & zmm22) | (zmm22 ^ zmm31))
     6e5:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x1080], zmm16
     6ed:      	vmovdqa64	zmm16, zmm29
     6f3:      	vpternlogd	zmm16, zmm30, zmm27, 0x96 # zmm16 = zmm16 ^ zmm30 ^ zmm27
     6fa:      	vpternlogd	zmm29, zmm30, zmm27, 0x7e # zmm29 = (zmm29 ^ zmm30) | (zmm29 ^ zmm27)
     701:      	vpternlogd	zmm21, zmm31, zmm16, 0xe8 # zmm21 = (zmm21 | zmm31) & ((zmm21 & zmm31) | zmm16)
     708:      	vpternlogd	zmm21, zmm29, zmm18, 0x89 # zmm21 = ~(zmm29 ^ zmm18) & (zmm29 | ~zmm21)
     70f:      	vmovdqu64	zmm29, zmmword ptr [rcx + r11 - 0x1000]
     717:      	vpternlogd	zmm21, zmm17, zmm16, 0xe0 # zmm21 = zmm21 & (zmm17 | zmm16)
     71e:      	vmovdqu64	zmm17, zmmword ptr [rcx + r11 - 0x2000]
     726:      	vmovdqa64	zmm16, zmm24
     72c:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x80], zmm21
     734:      	vmovdqa64	zmm21, zmm20
     73a:      	vmovdqa64	zmm18, zmm17
     740:      	vpternlogd	zmm18, zmm29, zmm28, 0x96 # zmm18 = zmm18 ^ zmm29 ^ zmm28
     747:      	vpternlogd	zmm17, zmm29, zmm28, 0xe8 # zmm17 = (zmm17 | zmm29) & ((zmm17 & zmm29) | zmm28)
     74e:      	vpternlogd	zmm16, zmm26, zmm18, 0x96 # zmm16 = zmm16 ^ zmm26 ^ zmm18
     755:      	vpternlogd	zmm24, zmm26, zmm18, 0x7e # zmm24 = (zmm24 ^ zmm26) | (zmm24 ^ zmm18)
     75c:      	vpternlogd	zmm21, zmm19, zmm17, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm19) | (zmm19 ^ zmm17))
     763:      	vpternlogd	zmm20, zmm17, zmm16, 0xe8 # zmm20 = (zmm20 | zmm17) & ((zmm20 & zmm17) | zmm16)
     76a:      	vpternlogd	zmm20, zmm24, zmm21, 0x89 # zmm20 = ~(zmm24 ^ zmm21) & (zmm24 | ~zmm20)
     771:      	vmovdqa64	zmm21, zmm22
     777:      	vmovdqu64	zmm24, zmmword ptr [rcx + r11 - 0xfc0]
     77f:      	vpternlogd	zmm20, zmm5, zmm16, 0xe0 # zmm20 = zmm20 & (zmm5 | zmm16)
     786:      	vmovdqu64	zmm5, zmmword ptr [rcx + r11 + 0x1000]
     78e:      	vmovdqa64	zmm16, zmm29
     794:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x1040], zmm20
     79c:      	vmovdqa64	zmm20, zmm30
     7a2:      	vpternlogd	zmm16, zmm28, zmm5, 0x96 # zmm16 = zmm16 ^ zmm28 ^ zmm5
     7a9:      	vpternlogd	zmm5, zmm28, zmm29, 0xe8 # zmm5 = (zmm5 | zmm28) & ((zmm5 & zmm28) | zmm29)
     7b0:      	vpternlogd	zmm20, zmm27, zmm16, 0x96 # zmm20 = zmm20 ^ zmm27 ^ zmm16
     7b7:      	vpternlogd	zmm30, zmm27, zmm16, 0x7e # zmm30 = (zmm30 ^ zmm27) | (zmm30 ^ zmm16)
     7be:      	vpternlogd	zmm21, zmm31, zmm5, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm31) | (zmm31 ^ zmm5))
     7c5:      	vpternlogd	zmm22, zmm5, zmm20, 0xe8 # zmm22 = (zmm22 | zmm5) & ((zmm22 & zmm5) | zmm20)
     7cc:      	vpternlogd	zmm22, zmm30, zmm21, 0x89 # zmm22 = ~(zmm30 ^ zmm21) & (zmm30 | ~zmm22)
     7d3:      	vmovdqu64	zmm21, zmmword ptr [rcx + r11 - 0x1fc0]
     7db:      	vmovdqa64	zmm30, zmm19
     7e1:      	vpternlogd	zmm22, zmm23, zmm20, 0xe0 # zmm22 = zmm22 & (zmm23 | zmm20)
     7e8:      	vmovdqu64	zmm20, zmmword ptr [rcx + r11 + 0x40]
     7f0:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x40], zmm22
     7f8:      	vmovdqa64	zmm22, zmm26
     7fe:      	vmovdqa64	zmm23, zmm21
     804:      	vpternlogd	zmm23, zmm24, zmm20, 0x96 # zmm23 = zmm23 ^ zmm24 ^ zmm20
     80b:      	vpternlogd	zmm21, zmm24, zmm20, 0xe8 # zmm21 = (zmm21 | zmm24) & ((zmm21 & zmm24) | zmm20)
     812:      	vpternlogd	zmm22, zmm18, zmm23, 0x96 # zmm22 = zmm22 ^ zmm18 ^ zmm23
     819:      	vpternlogd	zmm26, zmm18, zmm23, 0x7e # zmm26 = (zmm26 ^ zmm18) | (zmm26 ^ zmm23)
     820:      	vpternlogd	zmm30, zmm17, zmm21, 0x16 # zmm30 = zmm30 ^ ((zmm30 & zmm17) | (zmm17 ^ zmm21))
     827:      	vpternlogd	zmm19, zmm21, zmm22, 0xe8 # zmm19 = (zmm19 | zmm21) & ((zmm19 & zmm21) | zmm22)
     82e:      	vpternlogd	zmm19, zmm26, zmm30, 0x89 # zmm19 = ~(zmm26 ^ zmm30) & (zmm26 | ~zmm19)
     835:      	vmovdqa64	zmm26, zmm27
     83b:      	vpternlogd	zmm19, zmm29, zmm22, 0xe0 # zmm19 = zmm19 & (zmm29 | zmm22)
     842:      	vmovdqa64	zmm22, zmm24
     848:      	vmovdqa64	zmm29, zmm31
     84e:      	vmovdqu64	zmmword ptr [rdx + r11 - 0x1000], zmm19
     856:      	vmovdqu64	zmm19, zmmword ptr [rcx + r11 + 0x1040]
     85e:      	vpternlogd	zmm22, zmm20, zmm19, 0x96 # zmm22 = zmm22 ^ zmm20 ^ zmm19
     865:      	vpternlogd	zmm19, zmm20, zmm24, 0xe8 # zmm19 = (zmm19 | zmm20) & ((zmm19 & zmm20) | zmm24)
     86c:      	vpternlogd	zmm26, zmm16, zmm22, 0x96 # zmm26 = zmm26 ^ zmm16 ^ zmm22
     873:      	vpternlogd	zmm27, zmm16, zmm22, 0x7e # zmm27 = (zmm27 ^ zmm16) | (zmm27 ^ zmm22)
     87a:      	vpternlogd	zmm29, zmm5, zmm19, 0x16 # zmm29 = zmm29 ^ ((zmm29 & zmm5) | (zmm5 ^ zmm19))
     881:      	vpternlogd	zmm31, zmm19, zmm26, 0xe8 # zmm31 = (zmm31 | zmm19) & ((zmm31 & zmm19) | zmm26)
     888:      	vpternlogd	zmm31, zmm27, zmm29, 0x89 # zmm31 = ~(zmm27 ^ zmm29) & (zmm27 | ~zmm31)
     88f:      	vpternlogd	zmm31, zmm28, zmm26, 0xe0 # zmm31 = zmm31 & (zmm28 | zmm26)
     896:      	vmovdqu64	zmmword ptr [rdx + r11], zmm31
     89d:      	add	r11, 0x1c0
     8a4:      	cmp	r10, 0x38
     8a8:      	jb	0x330 <??$tile_step@$01$06@detail@zen4_life_max@@yaxpeibepeiae@z+0x330>
     8ae:      	vprolq	zmm4, zmm4, 0x3f
     8b5:      	vprolq	zmm2, zmm2, 0x3f
     8bc:      	vprolq	zmm3, zmm3, 0x3f
     8c3:      	vprolq	zmm1, zmm1, 0x3f
     8ca:      	vmovdqa64	zmm25, zmm18
     8d0:      	add	rax, 0x2000
     8d6:      	vpternlogd	zmm25, zmm23, zmm4, 0x96 # zmm25 = zmm25 ^ zmm23 ^ zmm4
     8dd:      	vpternlogd	zmm18, zmm23, zmm4, 0x7e # zmm18 = (zmm18 ^ zmm23) | (zmm18 ^ zmm4)
     8e4:      	vmovdqa64	zmm4, zmm16
     8ea:      	vpternlogd	zmm4, zmm22, zmm2, 0x96 # zmm4 = zmm4 ^ zmm22 ^ zmm2
     8f1:      	vpternlogd	zmm21, zmm17, zmm3, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm17) | (zmm17 ^ zmm3))
     8f8:      	vpternlogd	zmm19, zmm5, zmm1, 0x16 # zmm19 = zmm19 ^ ((zmm19 & zmm5) | (zmm5 ^ zmm1))
     8ff:      	vpternlogd	zmm16, zmm22, zmm2, 0x7e # zmm16 = (zmm16 ^ zmm22) | (zmm16 ^ zmm2)
     906:      	vpternlogd	zmm17, zmm3, zmm25, 0xe8 # zmm17 = (zmm17 | zmm3) & ((zmm17 & zmm3) | zmm25)
     90d:      	vpternlogd	zmm5, zmm1, zmm4, 0xe8 # zmm5 = (zmm5 | zmm1) & ((zmm5 & zmm1) | zmm4)
     914:      	vpternlogd	zmm17, zmm18, zmm21, 0x89 # zmm17 = ~(zmm18 ^ zmm21) & (zmm18 | ~zmm17)
     91b:      	vpternlogd	zmm5, zmm16, zmm19, 0x89 # zmm5 = ~(zmm16 ^ zmm19) & (zmm16 | ~zmm5)
     922:      	vpternlogd	zmm24, zmm25, zmm17, 0xa8 # zmm24 = zmm17 & (zmm24 | zmm25)
     929:      	vpternlogd	zmm20, zmm4, zmm5, 0xa8 # zmm20 = zmm5 & (zmm20 | zmm4)
     930:      	vmovdqu64	zmmword ptr [rdx + r9 + 0xfc0], zmm24
     938:      	vmovdqu64	zmmword ptr [rdx + r9 + 0x1fc0], zmm20
     940:      	cmp	r8, 0x3d
     944:      	lea	r8, [r8 + 0x2]
     948:      	jb	0x250 <??$tile_step@$01$06@detail@zen4_life_max@@yaxpeibepeiae@z+0x250>
     94e:      	vmovdqu64	zmm3, zmmword ptr [rcx + 0xfc0]
     955:      	vmovdqu64	zmm1, zmmword ptr [rcx + 0x3efc0]
     95f:      	vmovdqu64	zmm2, zmmword ptr [rcx + 0x3ffc0]
     969:      	mov	rax, -0x3
     970:      	xor	r8d, r8d
     973:      	valignq	zmm3, zmm3, zmm3, 0x1   # zmm3 = zmm3[1,2,3,4,5,6,7,0]
     97a:      	vmovdqa64	zmm4, zmm1
     980:      	vpternlogd	zmm4, zmm2, zmm3, 0x96 # zmm4 = zmm4 ^ zmm2 ^ zmm3
     987:      	vpternlogd	zmm1, zmm2, zmm3, 0xe8 # zmm1 = (zmm1 | zmm2) & ((zmm1 & zmm2) | zmm3)
     98e:      	vmovdqu64	zmm3, zmmword ptr [rcx + 0x3e000]
     998:      	vprolq	zmm2, zmm4, 0x1
     99f:      	vmovdqu64	zmm4, zmmword ptr [rcx]
     9a5:      	vprolq	zmm1, zmm1, 0x1
     9ac:      	valignq	zmm5, zmm4, zmm4, 0x1   # zmm5 = zmm4[1,2,3,4,5,6,7,0]
     9b3:      	vmovdqa64	zmm4, zmm3
     9b9:      	vpternlogd	zmm4, zmm0, zmm5, 0x96 # zmm4 = zmm4 ^ zmm0 ^ zmm5
     9c0:      	vpternlogd	zmm3, zmm0, zmm5, 0xe8 # zmm3 = (zmm3 | zmm0) & ((zmm3 & zmm0) | zmm5)
     9c7:      	vmovdqa64	zmm16, zmm4
     9cd:      	vmovdqa64	zmm5, zmm3
     9d3:      	nop	word ptr cs:[rax + rax]
     9e0:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 + 0x40]
     9e8:      	vmovdqu64	zmm17, zmmword ptr [rcx + r8 + 0x3e040]
     9f3:      	vmovdqu64	zmm18, zmmword ptr [rcx + r8 + 0x3f040]
     9fe:      	vmovdqa64	zmm21, zmm1
     a04:      	add	rax, 0x3
     a08:      	valignq	zmm19, zmm19, zmm19, 0x1 # zmm19 = zmm19[1,2,3,4,5,6,7,0]
     a0f:      	vmovdqa64	zmm20, zmm17
     a15:      	vpternlogd	zmm20, zmm18, zmm19, 0x96 # zmm20 = zmm20 ^ zmm18 ^ zmm19
     a1c:      	vpternlogd	zmm17, zmm18, zmm19, 0xe8 # zmm17 = (zmm17 | zmm18) & ((zmm17 & zmm18) | zmm19)
     a23:      	vmovdqa64	zmm19, zmm2
     a29:      	vpternlogd	zmm19, zmm16, zmm20, 0x96 # zmm19 = zmm19 ^ zmm16 ^ zmm20
     a30:      	vpternlogd	zmm2, zmm16, zmm20, 0x7e # zmm2 = (zmm2 ^ zmm16) | (zmm2 ^ zmm20)
     a37:      	vpternlogd	zmm21, zmm5, zmm17, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm5) | (zmm5 ^ zmm17))
     a3e:      	vpternlogd	zmm1, zmm17, zmm19, 0xe8 # zmm1 = (zmm1 | zmm17) & ((zmm1 & zmm17) | zmm19)
     a45:      	vpternlogd	zmm1, zmm2, zmm21, 0x89 # zmm1 = ~(zmm2 ^ zmm21) & (zmm2 | ~zmm1)
     a4c:      	vmovdqu64	zmm2, zmmword ptr [rcx + r8 + 0x80]
     a54:      	vmovdqa64	zmm21, zmm5
     a5a:      	vpternlogd	zmm1, zmm0, zmm19, 0xe0 # zmm1 = zmm1 & (zmm0 | zmm19)
     a61:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 + 0x3f080]
     a6c:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x3f000], zmm1
     a77:      	vmovdqu64	zmm1, zmmword ptr [rcx + r8 + 0x3e080]
     a82:      	valignq	zmm0, zmm2, zmm2, 0x1   # zmm0 = zmm2[1,2,3,4,5,6,7,0]
     a89:      	vmovdqa64	zmm2, zmm1
     a8f:      	vpternlogd	zmm2, zmm19, zmm0, 0x96 # zmm2 = zmm2 ^ zmm19 ^ zmm0
     a96:      	vpternlogd	zmm1, zmm19, zmm0, 0xe8 # zmm1 = (zmm1 | zmm19) & ((zmm1 & zmm19) | zmm0)
     a9d:      	vmovdqa64	zmm0, zmm16
     aa3:      	vpternlogd	zmm0, zmm20, zmm2, 0x96 # zmm0 = zmm0 ^ zmm20 ^ zmm2
     aaa:      	vpternlogd	zmm16, zmm20, zmm2, 0x7e # zmm16 = (zmm16 ^ zmm20) | (zmm16 ^ zmm2)
     ab1:      	vpternlogd	zmm21, zmm17, zmm1, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm17) | (zmm17 ^ zmm1))
     ab8:      	vpternlogd	zmm5, zmm1, zmm0, 0xe8 # zmm5 = (zmm5 | zmm1) & ((zmm5 & zmm1) | zmm0)
     abf:      	vpternlogd	zmm5, zmm16, zmm21, 0x89 # zmm5 = ~(zmm16 ^ zmm21) & (zmm16 | ~zmm5)
     ac6:      	vmovdqu64	zmm16, zmmword ptr [rcx + r8 + 0xc0]
     ace:      	vmovdqa64	zmm21, zmm17
     ad4:      	vpternlogd	zmm5, zmm18, zmm0, 0xe0 # zmm5 = zmm5 & (zmm18 | zmm0)
     adb:      	vmovdqu64	zmm0, zmmword ptr [rcx + r8 + 0x3f0c0]
     ae6:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x3f040], zmm5
     af1:      	vmovdqu64	zmm5, zmmword ptr [rcx + r8 + 0x3e0c0]
     afc:      	valignq	zmm18, zmm16, zmm16, 0x1 # zmm18 = zmm16[1,2,3,4,5,6,7,0]
     b03:      	vmovdqa64	zmm16, zmm5
     b09:      	vpternlogd	zmm16, zmm0, zmm18, 0x96 # zmm16 = zmm16 ^ zmm0 ^ zmm18
     b10:      	vpternlogd	zmm5, zmm0, zmm18, 0xe8 # zmm5 = (zmm5 | zmm0) & ((zmm5 & zmm0) | zmm18)
     b17:      	vmovdqa64	zmm18, zmm20
     b1d:      	vpternlogd	zmm18, zmm2, zmm16, 0x96 # zmm18 = zmm18 ^ zmm2 ^ zmm16
     b24:      	vpternlogd	zmm20, zmm2, zmm16, 0x7e # zmm20 = (zmm20 ^ zmm2) | (zmm20 ^ zmm16)
     b2b:      	vpternlogd	zmm21, zmm1, zmm5, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm1) | (zmm1 ^ zmm5))
     b32:      	vpternlogd	zmm17, zmm5, zmm18, 0xe8 # zmm17 = (zmm17 | zmm5) & ((zmm17 & zmm5) | zmm18)
     b39:      	vpternlogd	zmm17, zmm20, zmm21, 0x89 # zmm17 = ~(zmm20 ^ zmm21) & (zmm20 | ~zmm17)
     b40:      	vpternlogd	zmm17, zmm19, zmm18, 0xe0 # zmm17 = zmm17 & (zmm19 | zmm18)
     b47:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x3f080], zmm17
     b52:      	add	r8, 0xc0
     b59:      	cmp	rax, 0x3c
     b5d:      	jb	0x9e0 <??$tile_step@$01$06@detail@zen4_life_max@@yaxpeibepeiae@z+0x9e0>
     b63:      	vprolq	zmm4, zmm4, 0x3f
     b6a:      	vprolq	zmm3, zmm3, 0x3f
     b71:      	vmovdqa64	zmm17, zmm2
     b77:      	vpternlogd	zmm17, zmm16, zmm4, 0x96 # zmm17 = zmm17 ^ zmm16 ^ zmm4
     b7e:      	vpternlogd	zmm5, zmm1, zmm3, 0x16 # zmm5 = zmm5 ^ ((zmm5 & zmm1) | (zmm1 ^ zmm3))
     b85:      	vpternlogd	zmm2, zmm16, zmm4, 0x7e # zmm2 = (zmm2 ^ zmm16) | (zmm2 ^ zmm4)
     b8c:      	vpternlogd	zmm1, zmm3, zmm17, 0xe8 # zmm1 = (zmm1 | zmm3) & ((zmm1 & zmm3) | zmm17)
     b93:      	vpternlogd	zmm1, zmm2, zmm5, 0x89 # zmm1 = ~(zmm2 ^ zmm5) & (zmm2 | ~zmm1)
     b9a:      	vpternlogd	zmm0, zmm17, zmm1, 0xa8 # zmm0 = zmm1 & (zmm0 | zmm17)
     ba1:      	vmovdqu64	zmmword ptr [rdx + 0x3ffc0], zmm0
     bab:      	vzeroupper
     bae:      	ret

disassembly of section .text:

0000000000000000 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z>:
       0:      	push	rbp
       1:      	mov	eax, 0x1030
       6:      	call	0xb <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0xb>
       b:      	sub	rsp, rax
       e:      	lea	rbp, [rsp + 0x80]
      16:      	and	rsp, -0x40
      1a:      	vmovdqa64	zmm0, zmmword ptr [rip + 0xc0] # 0xe4 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0xe4>
      24:      	vmovdqa64	zmm1, zmmword ptr [rip + 0x100] # 0x12e <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x12e>
      2e:      	vbroadcasti32x4	zmm2, xmmword ptr [rip] # zmm2 = mem[0,1,2,3,0,1,2,3,0,1,2,3,0,1,2,3]
                                                # 0x38 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x38>
      38:      	vpbroadcastq	zmm3, qword ptr [rip] # 0x42 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x42>
      42:      	vmovdqa64	zmm4, zmmword ptr [rip + 0x180] # 0x1cc <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x1cc>
      4c:      	add	rcx, 0x1c0
      53:      	add	rdx, 0x1c0
      5a:      	xor	eax, eax
      5c:      	nop	dword ptr [rax]
      60:      	xor	r8d, r8d
      63:      	nop	word ptr cs:[rax + rax]
      70:      	vmovdqu64	zmm5, zmmword ptr [rcx + 8*r8 - 0x1c0]
      78:      	vmovdqu64	zmm16, zmmword ptr [rcx + 8*r8 - 0x180]
      80:      	vmovdqu64	zmm17, zmmword ptr [rcx + 8*r8 - 0x140]
      88:      	vmovdqu64	zmm18, zmmword ptr [rcx + 8*r8 - 0x100]
      90:      	vmovdqu64	zmm19, zmmword ptr [rcx + 8*r8 - 0xc0]
      98:      	vmovdqu64	zmm20, zmmword ptr [rcx + 8*r8 - 0x80]
      a0:      	vmovdqu64	zmm21, zmmword ptr [rcx + 8*r8 - 0x40]
      a8:      	vmovdqu64	zmm22, zmmword ptr [rcx + 8*r8]
      af:      	vpunpcklqdq	zmm23, zmm5, zmm16 # zmm23 = zmm5[0],zmm16[0],zmm5[2],zmm16[2],zmm5[4],zmm16[4],zmm5[6],zmm16[6]
      b5:      	vpunpcklqdq	zmm24, zmm17, zmm18 # zmm24 = zmm17[0],zmm18[0],zmm17[2],zmm18[2],zmm17[4],zmm18[4],zmm17[6],zmm18[6]
      bb:      	vpunpckhqdq	zmm5, zmm5, zmm16 # zmm5 = zmm5[1],zmm16[1],zmm5[3],zmm16[3],zmm5[5],zmm16[5],zmm5[7],zmm16[7]
      c1:      	vpunpckhqdq	zmm17, zmm17, zmm18 # zmm17 = zmm17[1],zmm18[1],zmm17[3],zmm18[3],zmm17[5],zmm18[5],zmm17[7],zmm18[7]
      c7:      	vpunpcklqdq	zmm18, zmm19, zmm20 # zmm18 = zmm19[0],zmm20[0],zmm19[2],zmm20[2],zmm19[4],zmm20[4],zmm19[6],zmm20[6]
      cd:      	vpunpckhqdq	zmm19, zmm19, zmm20 # zmm19 = zmm19[1],zmm20[1],zmm19[3],zmm20[3],zmm19[5],zmm20[5],zmm19[7],zmm20[7]
      d3:      	vpunpcklqdq	zmm20, zmm21, zmm22 # zmm20 = zmm21[0],zmm22[0],zmm21[2],zmm22[2],zmm21[4],zmm22[4],zmm21[6],zmm22[6]
      d9:      	vpunpckhqdq	zmm21, zmm21, zmm22 # zmm21 = zmm21[1],zmm22[1],zmm21[3],zmm22[3],zmm21[5],zmm22[5],zmm21[7],zmm22[7]
      df:      	vshufi64x2	zmm16, zmm23, zmm24, 0xdd # zmm16 = zmm23[2,3,6,7],zmm24[2,3,6,7]
      e6:      	vshufi64x2	zmm22, zmm23, zmm24, 0x88 # zmm22 = zmm23[0,1,4,5],zmm24[0,1,4,5]
      ed:      	vshufi64x2	zmm23, zmm5, zmm17, 0x88 # zmm23 = zmm5[0,1,4,5],zmm17[0,1,4,5]
      f4:      	vshufi64x2	zmm5, zmm5, zmm17, 0xdd # zmm5 = zmm5[2,3,6,7],zmm17[2,3,6,7]
      fb:      	vshufi64x2	zmm17, zmm18, zmm20, 0x88 # zmm17 = zmm18[0,1,4,5],zmm20[0,1,4,5]
     102:      	vshufi64x2	zmm18, zmm18, zmm20, 0xdd # zmm18 = zmm18[2,3,6,7],zmm20[2,3,6,7]
     109:      	vshufi64x2	zmm20, zmm19, zmm21, 0x88 # zmm20 = zmm19[0,1,4,5],zmm21[0,1,4,5]
     110:      	vshufi64x2	zmm19, zmm19, zmm21, 0xdd # zmm19 = zmm19[2,3,6,7],zmm21[2,3,6,7]
     117:      	vmovdqa64	zmm21, zmm22
     11d:      	vmovdqa64	zmm24, zmm23
     123:      	vpermt2b	zmm21, zmm0, zmm17
     129:      	vpermt2b	zmm24, zmm0, zmm20
     12f:      	vmovdqa64	zmm25, zmm16
     135:      	vpermt2b	zmm25, zmm0, zmm18
     13b:      	vpermt2b	zmm22, zmm1, zmm17
     141:      	vpermt2b	zmm23, zmm1, zmm20
     147:      	vpermt2b	zmm16, zmm1, zmm18
     14d:      	vmovdqa64	zmmword ptr [rsp + r8], zmm21
     154:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x200], zmm24
     15c:      	vmovdqa64	zmm24, zmm5
     162:      	vpermt2b	zmm24, zmm0, zmm19
     168:      	vpermt2b	zmm5, zmm1, zmm19
     16e:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x400], zmm25
     176:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x600], zmm24
     17e:      	vmovdqa64	zmmword ptr [rsp + r8 + 0x800], zmm22
     186:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xa00], zmm23
     18e:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xc00], zmm16
     196:      	vmovdqa64	zmmword ptr [rsp + r8 + 0xe00], zmm5
     19e:      	add	r8, 0x40
     1a2:      	cmp	r8, 0x200
     1a9:      	jne	0x70 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x70>
     1af:      	mov	r8, rdx
     1b2:      	xor	r9d, r9d
     1b5:      	nop	word ptr cs:[rax + rax]
     1c0:      	vmovdqa64	zmm17, zmmword ptr [rsp + r9 + 0x80]
     1c8:      	vmovdqa64	zmm18, zmmword ptr [rsp + r9 + 0xc0]
     1d0:      	vmovdqa64	zmm22, zmmword ptr [rsp + r9 + 0x140]
     1d8:      	vmovdqa64	zmm20, zmmword ptr [rsp + r9 + 0x100]
     1e0:      	vmovdqa64	zmm5, zmmword ptr [rsp + r9]
     1e7:      	vmovdqa64	zmm16, zmmword ptr [rsp + r9 + 0x40]
     1ef:      	vmovdqa64	zmm24, zmmword ptr [rsp + r9 + 0x1c0]
     1f7:      	vpunpcklqdq	zmm25, zmm17, zmm18 # zmm25 = zmm17[0],zmm18[0],zmm17[2],zmm18[2],zmm17[4],zmm18[4],zmm17[6],zmm18[6]
     1fd:      	vpunpckhqdq	zmm17, zmm17, zmm18 # zmm17 = zmm17[1],zmm18[1],zmm17[3],zmm18[3],zmm17[5],zmm18[5],zmm17[7],zmm18[7]
     203:      	vpunpcklqdq	zmm21, zmm20, zmm22 # zmm21 = zmm20[0],zmm22[0],zmm20[2],zmm22[2],zmm20[4],zmm22[4],zmm20[6],zmm22[6]
     209:      	vpunpckhqdq	zmm18, zmm20, zmm22 # zmm18 = zmm20[1],zmm22[1],zmm20[3],zmm22[3],zmm20[5],zmm22[5],zmm20[7],zmm22[7]
     20f:      	vmovdqa64	zmm22, zmmword ptr [rsp + r9 + 0x180]
     217:      	vpunpcklqdq	zmm19, zmm5, zmm16 # zmm19 = zmm5[0],zmm16[0],zmm5[2],zmm16[2],zmm5[4],zmm16[4],zmm5[6],zmm16[6]
     21d:      	vpunpckhqdq	zmm5, zmm5, zmm16 # zmm5 = zmm5[1],zmm16[1],zmm5[3],zmm16[3],zmm5[5],zmm16[5],zmm5[7],zmm16[7]
     223:      	vshufi64x2	zmm16, zmm19, zmm25, 0xdd # zmm16 = zmm19[2,3,6,7],zmm25[2,3,6,7]
     22a:      	vpunpcklqdq	zmm23, zmm22, zmm24 # zmm23 = zmm22[0],zmm24[0],zmm22[2],zmm24[2],zmm22[4],zmm24[4],zmm22[6],zmm24[6]
     230:      	vpunpckhqdq	zmm20, zmm22, zmm24 # zmm20 = zmm22[1],zmm24[1],zmm22[3],zmm24[3],zmm22[5],zmm24[5],zmm22[7],zmm24[7]
     236:      	vshufi64x2	zmm22, zmm19, zmm25, 0x88 # zmm22 = zmm19[0,1,4,5],zmm25[0,1,4,5]
     23d:      	vshufi64x2	zmm19, zmm5, zmm17, 0x88 # zmm19 = zmm5[0,1,4,5],zmm17[0,1,4,5]
     244:      	vshufi64x2	zmm5, zmm5, zmm17, 0xdd # zmm5 = zmm5[2,3,6,7],zmm17[2,3,6,7]
     24b:      	vshufi64x2	zmm17, zmm21, zmm23, 0x88 # zmm17 = zmm21[0,1,4,5],zmm23[0,1,4,5]
     252:      	vshufi64x2	zmm21, zmm21, zmm23, 0xdd # zmm21 = zmm21[2,3,6,7],zmm23[2,3,6,7]
     259:      	vshufi64x2	zmm23, zmm18, zmm20, 0x88 # zmm23 = zmm18[0,1,4,5],zmm20[0,1,4,5]
     260:      	vshufi64x2	zmm18, zmm18, zmm20, 0xdd # zmm18 = zmm18[2,3,6,7],zmm20[2,3,6,7]
     267:      	vshufi64x2	zmm20, zmm22, zmm17, 0x88 # zmm20 = zmm22[0,1,4,5],zmm17[0,1,4,5]
     26e:      	vshufi64x2	zmm17, zmm22, zmm17, 0xdd # zmm17 = zmm22[2,3,6,7],zmm17[2,3,6,7]
     275:      	vshufi64x2	zmm22, zmm19, zmm23, 0x88 # zmm22 = zmm19[0,1,4,5],zmm23[0,1,4,5]
     27c:      	vshufi64x2	zmm19, zmm19, zmm23, 0xdd # zmm19 = zmm19[2,3,6,7],zmm23[2,3,6,7]
     283:      	vshufi64x2	zmm23, zmm16, zmm21, 0x88 # zmm23 = zmm16[0,1,4,5],zmm21[0,1,4,5]
     28a:      	vshufi64x2	zmm16, zmm16, zmm21, 0xdd # zmm16 = zmm16[2,3,6,7],zmm21[2,3,6,7]
     291:      	vshufi64x2	zmm21, zmm5, zmm18, 0x88 # zmm21 = zmm5[0,1,4,5],zmm18[0,1,4,5]
     298:      	vshufi64x2	zmm5, zmm5, zmm18, 0xdd # zmm5 = zmm5[2,3,6,7],zmm18[2,3,6,7]
     29f:      	vpshufb	zmm18, zmm20, zmm2
     2a5:      	vmovdqa64	zmmword ptr [rsp + r9], zmm20
     2ac:      	vpshufb	zmm20, zmm22, zmm2
     2b2:      	vmovdqa64	zmmword ptr [rsp + r9 + 0x100], zmm17
     2ba:      	vmovdqa64	zmmword ptr [rsp + r9 + 0x40], zmm22
     2c2:      	vpshufb	zmm22, zmm23, zmm2
     2c8:      	vpshufb	zmm17, zmm17, zmm2
     2ce:      	vmovdqa64	zmmword ptr [rsp + r9 + 0x140], zmm19
     2d6:      	vmovdqa64	zmmword ptr [rsp + r9 + 0x80], zmm23
     2de:      	vmovdqa64	zmmword ptr [rsp + r9 + 0x180], zmm16
     2e6:      	vpshufb	zmm16, zmm16, zmm2
     2ec:      	vmovdqa64	zmmword ptr [rsp + r9 + 0xc0], zmm21
     2f4:      	vmovdqa64	zmmword ptr [rsp + r9 + 0x1c0], zmm5
     2fc:      	vpshufb	zmm5, zmm5, zmm2
     302:      	add	r9, 0x200
     309:      	vgf2p8affineqb	zmm18, zmm3, zmm18, 0x0
     310:      	vgf2p8affineqb	zmm17, zmm3, zmm17, 0x0
     317:      	vgf2p8affineqb	zmm16, zmm3, zmm16, 0x0
     31e:      	vgf2p8affineqb	zmm5, zmm3, zmm5, 0x0
     325:      	vpermb	zmm18, zmm4, zmm18
     32b:      	vpermb	zmm17, zmm4, zmm17
     331:      	vpermb	zmm16, zmm4, zmm16
     337:      	vpermb	zmm5, zmm4, zmm5
     33d:      	vmovdqu64	zmmword ptr [r8 - 0x1c0], zmm18
     344:      	vgf2p8affineqb	zmm18, zmm3, zmm20, 0x0
     34b:      	vpshufb	zmm20, zmm21, zmm2
     351:      	vpermb	zmm18, zmm4, zmm18
     357:      	vmovdqu64	zmmword ptr [r8 - 0x180], zmm18
     35e:      	vgf2p8affineqb	zmm18, zmm3, zmm22, 0x0
     365:      	vpermb	zmm18, zmm4, zmm18
     36b:      	vmovdqu64	zmmword ptr [r8 - 0x140], zmm18
     372:      	vgf2p8affineqb	zmm18, zmm3, zmm20, 0x0
     379:      	vpermb	zmm18, zmm4, zmm18
     37f:      	vmovdqu64	zmmword ptr [r8 - 0x100], zmm18
     386:      	vpshufb	zmm18, zmm19, zmm2
     38c:      	vmovdqu64	zmmword ptr [r8 - 0xc0], zmm17
     393:      	vgf2p8affineqb	zmm17, zmm3, zmm18, 0x0
     39a:      	vpermb	zmm17, zmm4, zmm17
     3a0:      	vmovdqu64	zmmword ptr [r8 - 0x80], zmm17
     3a7:      	vmovdqu64	zmmword ptr [r8 - 0x40], zmm16
     3ae:      	vmovdqu64	zmmword ptr [r8], zmm5
     3b4:      	add	r8, 0x8000
     3bb:      	cmp	r9, 0x1000
     3c2:      	jne	0x1c0 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x1c0>
     3c8:      	inc	rax
     3cb:      	add	rcx, 0x1000
     3d2:      	add	rdx, 0x200
     3d9:      	cmp	rax, 0x40
     3dd:      	jne	0x60 <??$convert@$00@detail@zen4_life_max@@yaxpeibepeiae@z+0x60>
     3e3:      	lea	rsp, [rbp + 0xfb0]
     3ea:      	pop	rbp
     3eb:      	vzeroupper
     3ee:      	ret

disassembly of section .text:

0000000000000000 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z>:
       0:      	push	rsi
       1:      	push	rdi
       2:      	sub	rsp, 0x428
       9:      	vmovaps	xmmword ptr [rsp + 0x410], xmm15
      12:      	vmovaps	xmmword ptr [rsp + 0x400], xmm14
      1b:      	vmovaps	xmmword ptr [rsp + 0x3f0], xmm13
      24:      	vmovaps	xmmword ptr [rsp + 0x3e0], xmm12
      2d:      	vmovaps	xmmword ptr [rsp + 0x3d0], xmm11
      36:      	vmovaps	xmmword ptr [rsp + 0x3c0], xmm10
      3f:      	vmovaps	xmmword ptr [rsp + 0x3b0], xmm9
      48:      	vmovaps	xmmword ptr [rsp + 0x3a0], xmm8
      51:      	vmovaps	xmmword ptr [rsp + 0x390], xmm7
      5a:      	vmovaps	xmmword ptr [rsp + 0x380], xmm6
      63:      	movsxd	r9, r8d
      66:      	vmovdqu64	zmm11, zmmword ptr [rcx]
      6c:      	vmovdqu64	zmm6, zmmword ptr [rcx + 0x40]
      73:      	vmovdqu64	zmm8, zmmword ptr [rcx + 0x80]
      7a:      	vmovdqu64	zmm10, zmmword ptr [rcx + 0xc0]
      81:      	lea	eax, [r8 - 0x1]
      85:      	xor	esi, esi
      87:      	mov	r11, r9
      8a:      	shl	r11, 0x9
      8e:      	sub	r9d, 0x3
      92:      	vmovdqu64	zmm3, zmmword ptr [rcx + r11 - 0x200]
      9a:      	vmovdqu64	zmm0, zmmword ptr [rcx + r11 - 0x1c0]
      a2:      	vmovdqu64	zmm2, zmmword ptr [rcx + r11 - 0x40]
      aa:      	vmovdqu64	zmm1, zmmword ptr [rcx + r11 - 0x180]
      b2:      	vmovdqu64	zmm18, zmmword ptr [rcx + r11 - 0x140]
      ba:      	mov	r9d, r9d
      bd:      	vmovdqu64	zmmword ptr [rsp + 0x140], zmm11
      c5:      	vmovdqu64	zmmword ptr [rsp + 0xc0], zmm10
      cd:      	vmovdqu64	zmmword ptr [rsp + 0x1c0], zmm2
      d5:      	valignq	zmm2, zmm3, zmm2, 0x7   # zmm2 = zmm2[7],zmm3[0,1,2,3,4,5,6]
      dc:      	valignq	zmm4, zmm0, zmm3, 0x1   # zmm4 = zmm3[1,2,3,4,5,6,7],zmm0[0]
      e3:      	valignq	zmm5, zmm0, zmm3, 0x7   # zmm5 = zmm3[7],zmm0[0,1,2,3,4,5,6]
      ea:      	vmovdqu64	zmmword ptr [rsp + 0x180], zmm3
      f2:      	vmovdqu64	zmmword ptr [rsp + 0x100], zmm18
      fa:      	vpshldq	zmm16, zmm3, zmm2, 0x1
     101:      	vpshldq	zmm2, zmm4, zmm3, 0x3f
     108:      	vpshldq	zmm25, zmm0, zmm5, 0x1
     10f:      	vmovdqa64	zmm4, zmm16
     115:      	vpternlogd	zmm4, zmm3, zmm2, 0x96 # zmm4 = zmm4 ^ zmm3 ^ zmm2
     11c:      	vpternlogd	zmm16, zmm3, zmm2, 0xe8 # zmm16 = (zmm16 | zmm3) & ((zmm16 & zmm3) | zmm2)
     123:      	valignq	zmm3, zmm1, zmm0, 0x1   # zmm3 = zmm0[1,2,3,4,5,6,7],zmm1[0]
     12a:      	vmovdqa64	zmm29, zmm25
     130:      	vpshldq	zmm2, zmm3, zmm0, 0x3f
     137:      	valignq	zmm3, zmm18, zmm1, 0x7  # zmm3 = zmm1[7],zmm18[0,1,2,3,4,5,6]
     13e:      	vpternlogd	zmm29, zmm0, zmm2, 0x96 # zmm29 = zmm29 ^ zmm0 ^ zmm2
     145:      	vpternlogd	zmm25, zmm0, zmm2, 0xe8 # zmm25 = (zmm25 | zmm0) & ((zmm25 & zmm0) | zmm2)
     14c:      	valignq	zmm0, zmm1, zmm0, 0x7   # zmm0 = zmm0[7],zmm1[0,1,2,3,4,5,6]
     153:      	valignq	zmm2, zmm18, zmm1, 0x1  # zmm2 = zmm1[1,2,3,4,5,6,7],zmm18[0]
     15a:      	vpshldq	zmm17, zmm18, zmm3, 0x1
     161:      	valignq	zmm3, zmm6, zmm11, 0x7  # zmm3 = zmm11[7],zmm6[0,1,2,3,4,5,6]
     168:      	vpshldq	zmm24, zmm1, zmm0, 0x1
     16f:      	vpshldq	zmm0, zmm2, zmm1, 0x3f
     176:      	vmovdqu64	zmm2, zmmword ptr [rcx + r11 - 0x100]
     17e:      	vmovdqa64	zmm5, zmm17
     184:      	vpshldq	zmm14, zmm6, zmm3, 0x1
     18b:      	valignq	zmm3, zmm8, zmm6, 0x7   # zmm3 = zmm6[7],zmm8[0,1,2,3,4,5,6]
     192:      	vmovdqa64	zmm21, zmm24
     198:      	vpternlogd	zmm21, zmm1, zmm0, 0x96 # zmm21 = zmm21 ^ zmm1 ^ zmm0
     19f:      	vpternlogd	zmm24, zmm1, zmm0, 0xe8 # zmm24 = (zmm24 | zmm1) & ((zmm24 & zmm1) | zmm0)
     1a6:      	vpshldq	zmm30, zmm8, zmm3, 0x1
     1ad:      	vmovdqa64	zmm19, zmm14
     1b3:      	vmovdqa64	zmm31, zmm30
     1b9:      	valignq	zmm1, zmm2, zmm18, 0x1  # zmm1 = zmm18[1,2,3,4,5,6,7],zmm2[0]
     1c0:      	vmovdqu64	zmmword ptr [rsp + 0x80], zmm2
     1c8:      	valignq	zmm2, zmm6, zmm11, 0x1  # zmm2 = zmm11[1,2,3,4,5,6,7],zmm6[0]
     1cf:      	vpshldq	zmm0, zmm1, zmm18, 0x3f
     1d6:      	vpternlogd	zmm5, zmm18, zmm0, 0x96 # zmm5 = zmm5 ^ zmm18 ^ zmm0
     1dd:      	vpternlogd	zmm17, zmm18, zmm0, 0xe8 # zmm17 = (zmm17 | zmm18) & ((zmm17 & zmm18) | zmm0)
     1e4:      	vmovdqu64	zmm0, zmmword ptr [rcx + 0x1c0]
     1eb:      	valignq	zmm1, zmm11, zmm0, 0x7  # zmm1 = zmm0[7],zmm11[0,1,2,3,4,5,6]
     1f2:      	vpshldq	zmm12, zmm11, zmm1, 0x1
     1f9:      	vpshldq	zmm1, zmm2, zmm11, 0x3f
     200:      	valignq	zmm2, zmm8, zmm6, 0x1   # zmm2 = zmm6[1,2,3,4,5,6,7],zmm8[0]
     207:      	vmovdqa64	zmm20, zmm12
     20d:      	vpternlogd	zmm20, zmm11, zmm1, 0x96 # zmm20 = zmm20 ^ zmm11 ^ zmm1
     214:      	vpternlogd	zmm12, zmm11, zmm1, 0xe8 # zmm12 = (zmm12 | zmm11) & ((zmm12 & zmm11) | zmm1)
     21b:      	vpshldq	zmm1, zmm2, zmm6, 0x3f
     222:      	valignq	zmm2, zmm10, zmm8, 0x1  # zmm2 = zmm8[1,2,3,4,5,6,7],zmm10[0]
     229:      	vmovdqu64	zmmword ptr [rsp + 0x280], zmm12
     231:      	vmovdqu64	zmmword ptr [rsp + 0x200], zmm20
     239:      	vpternlogd	zmm19, zmm6, zmm1, 0x96 # zmm19 = zmm19 ^ zmm6 ^ zmm1
     240:      	vpternlogd	zmm14, zmm6, zmm1, 0xe8 # zmm14 = (zmm14 | zmm6) & ((zmm14 & zmm6) | zmm1)
     247:      	vpshldq	zmm1, zmm2, zmm8, 0x3f
     24e:      	valignq	zmm2, zmm10, zmm8, 0x7  # zmm2 = zmm8[7],zmm10[0,1,2,3,4,5,6]
     255:      	vmovdqu64	zmmword ptr [rsp + 0x300], zmm14
     25d:      	vmovdqu64	zmmword ptr [rsp + 0x240], zmm19
     265:      	vpternlogd	zmm31, zmm8, zmm1, 0x96 # zmm31 = zmm31 ^ zmm8 ^ zmm1
     26c:      	vpternlogd	zmm30, zmm8, zmm1, 0xe8 # zmm30 = (zmm30 | zmm8) & ((zmm30 & zmm8) | zmm1)
     273:      	vmovdqu64	zmm1, zmmword ptr [rcx + 0x100]
     27a:      	vpshldq	zmm7, zmm10, zmm2, 0x1
     281:      	vmovdqu64	zmmword ptr [rsp], zmm30
     288:      	vmovdqu64	zmmword ptr [rsp + 0x2c0], zmm31
     290:      	vmovdqa64	zmm9, zmm7
     296:      	valignq	zmm2, zmm1, zmm10, 0x1  # zmm2 = zmm10[1,2,3,4,5,6,7],zmm1[0]
     29d:      	vpshldq	zmm2, zmm2, zmm10, 0x3f
     2a4:      	vpternlogd	zmm9, zmm10, zmm2, 0x96 # zmm9 = zmm9 ^ zmm10 ^ zmm2
     2ab:      	vpternlogd	zmm7, zmm10, zmm2, 0xe8 # zmm7 = (zmm7 | zmm10) & ((zmm7 & zmm10) | zmm2)
     2b2:      	vmovdqu64	zmmword ptr [rsp + 0x40], zmm7
     2ba:      	vmovdqu64	zmmword ptr [rsp + 0x340], zmm9
     2c2:      	jge	0x2d5 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x2d5>
     2c4:      	vmovdqa64	zmm15, zmm19
     2ca:      	vmovdqa64	zmm13, zmm20
     2d0:      	jmp	0x727 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x727>
     2d5:      	xor	esi, esi
     2d7:      	xor	r10d, r10d
     2da:      	vmovdqa64	zmm13, zmm20
     2e0:      	vmovdqa64	zmm15, zmm19
     2e6:      	nop	word ptr cs:[rax + rax]
     2f0:      	vmovdqu64	zmm3, zmmword ptr [rcx + r10 + 0x200]
     2f8:      	vmovdqu64	zmm22, zmmword ptr [rcx + r10 + 0x240]
     300:      	vmovdqa64	zmm27, zmm5
     306:      	vmovdqa64	zmm5, zmm24
     30c:      	vmovdqa64	zmm24, zmm16
     312:      	vmovdqa64	zmm2, zmm25
     318:      	vmovdqa64	zmm25, zmm4
     31e:      	vmovdqa64	zmm28, zmm17
     324:      	vmovdqa64	zmm17, zmm21
     32a:      	vmovdqa64	zmm21, zmm29
     330:      	vmovdqa64	zmm29, zmm24
     336:      	vmovdqa64	zmm20, zmm9
     33c:      	vmovdqa64	zmm9, zmm31
     342:      	vmovdqa64	zmm31, zmm15
     348:      	vmovdqa64	zmm19, zmm7
     34e:      	vmovdqa64	zmm7, zmm30
     354:      	vmovdqa64	zmm30, zmm14
     35a:      	vmovdqa64	zmm14, zmm12
     360:      	vmovdqa64	zmm15, zmm13
     366:      	add	rsi, 0x2
     36a:      	valignq	zmm18, zmm3, zmmword ptr [rcx + r10 + 0x3c0], 0x7 # zmm18 = mem[7],zmm3[0,1,2,3,4,5,6]
     373:      	valignq	zmm23, zmm22, zmm3, 0x1 # zmm23 = zmm3[1,2,3,4,5,6,7],zmm22[0]
     37a:      	vpshldq	zmm16, zmm3, zmm18, 0x1
     381:      	vpshldq	zmm26, zmm23, zmm3, 0x3f
     388:      	vmovdqa64	zmm4, zmm16
     38e:      	vpternlogd	zmm4, zmm3, zmm26, 0x96 # zmm4 = zmm4 ^ zmm3 ^ zmm26
     395:      	vpternlogd	zmm16, zmm3, zmm26, 0xe8 # zmm16 = (zmm16 | zmm3) & ((zmm16 & zmm3) | zmm26)
     39c:      	vmovdqa64	zmm26, zmm25
     3a2:      	vpternlogd	zmm26, zmm13, zmm4, 0x96 # zmm26 = zmm26 ^ zmm13 ^ zmm4
     3a9:      	vpternlogd	zmm25, zmm13, zmm4, 0x7e # zmm25 = (zmm25 ^ zmm13) | (zmm25 ^ zmm4)
     3b0:      	vpternlogd	zmm29, zmm12, zmm16, 0x16 # zmm29 = zmm29 ^ ((zmm29 & zmm12) | (zmm12 ^ zmm16))
     3b7:      	vpternlogd	zmm24, zmm16, zmm26, 0xe8 # zmm24 = (zmm24 | zmm16) & ((zmm24 & zmm16) | zmm26)
     3be:      	vpternlogd	zmm24, zmm25, zmm29, 0x89 # zmm24 = ~(zmm25 ^ zmm29) & (zmm25 | ~zmm24)
     3c5:      	vpternlogd	zmm24, zmm11, zmm26, 0xe0 # zmm24 = zmm24 & (zmm11 | zmm26)
     3cc:      	vmovdqu64	zmm26, zmmword ptr [rcx + r10 + 0x280]
     3d4:      	vmovdqa64	zmm11, zmm2
     3da:      	vmovdqu64	zmmword ptr [rdx + r10], zmm24
     3e1:      	valignq	zmm24, zmm22, zmm3, 0x7 # zmm24 = zmm3[7],zmm22[0,1,2,3,4,5,6]
     3e8:      	vpshldq	zmm25, zmm22, zmm24, 0x1
     3ef:      	vmovdqa64	zmm29, zmm25
     3f5:      	valignq	zmm24, zmm26, zmm22, 0x1 # zmm24 = zmm22[1,2,3,4,5,6,7],zmm26[0]
     3fc:      	vpshldq	zmm24, zmm24, zmm22, 0x3f
     403:      	vpternlogd	zmm29, zmm22, zmm24, 0x96 # zmm29 = zmm29 ^ zmm22 ^ zmm24
     40a:      	vpternlogd	zmm25, zmm22, zmm24, 0xe8 # zmm25 = (zmm25 | zmm22) & ((zmm25 & zmm22) | zmm24)
     411:      	vmovdqa64	zmm24, zmm21
     417:      	vpternlogd	zmm24, zmm31, zmm29, 0x96 # zmm24 = zmm24 ^ zmm31 ^ zmm29
     41e:      	vpternlogd	zmm21, zmm31, zmm29, 0x7e # zmm21 = (zmm21 ^ zmm31) | (zmm21 ^ zmm29)
     425:      	vpternlogd	zmm11, zmm30, zmm25, 0x16 # zmm11 = zmm11 ^ ((zmm11 & zmm30) | (zmm30 ^ zmm25))
     42c:      	vpternlogd	zmm2, zmm25, zmm24, 0xe8 # zmm2 = (zmm2 | zmm25) & ((zmm2 & zmm25) | zmm24)
     433:      	vpternlogd	zmm2, zmm21, zmm11, 0x89 # zmm2 = ~(zmm21 ^ zmm11) & (zmm21 | ~zmm2)
     43a:      	valignq	zmm21, zmm26, zmm22, 0x7 # zmm21 = zmm22[7],zmm26[0,1,2,3,4,5,6]
     441:      	vmovdqa64	zmm11, zmm5
     447:      	vpternlogd	zmm2, zmm6, zmm24, 0xe0 # zmm2 = zmm2 & (zmm6 | zmm24)
     44e:      	vmovdqu64	zmmword ptr [rdx + r10 + 0x40], zmm2
     456:      	vmovdqu64	zmm2, zmmword ptr [rcx + r10 + 0x2c0]
     45e:      	vpshldq	zmm24, zmm26, zmm21, 0x1
     465:      	valignq	zmm21, zmm2, zmm26, 0x1 # zmm21 = zmm26[1,2,3,4,5,6,7],zmm2[0]
     46c:      	vpshldq	zmm6, zmm21, zmm26, 0x3f
     473:      	vmovdqa64	zmm21, zmm24
     479:      	vpternlogd	zmm21, zmm26, zmm6, 0x96 # zmm21 = zmm21 ^ zmm26 ^ zmm6
     480:      	vpternlogd	zmm24, zmm26, zmm6, 0xe8 # zmm24 = (zmm24 | zmm26) & ((zmm24 & zmm26) | zmm6)
     487:      	vmovdqa64	zmm6, zmm17
     48d:      	vpternlogd	zmm6, zmm9, zmm21, 0x96 # zmm6 = zmm6 ^ zmm9 ^ zmm21
     494:      	vpternlogd	zmm17, zmm9, zmm21, 0x7e # zmm17 = (zmm17 ^ zmm9) | (zmm17 ^ zmm21)
     49b:      	vpternlogd	zmm11, zmm7, zmm24, 0x16 # zmm11 = zmm11 ^ ((zmm11 & zmm7) | (zmm7 ^ zmm24))
     4a2:      	vpternlogd	zmm5, zmm24, zmm6, 0xe8 # zmm5 = (zmm5 | zmm24) & ((zmm5 & zmm24) | zmm6)
     4a9:      	vpternlogd	zmm5, zmm17, zmm11, 0x89 # zmm5 = ~(zmm17 ^ zmm11) & (zmm17 | ~zmm5)
     4b0:      	valignq	zmm17, zmm2, zmm26, 0x7 # zmm17 = zmm26[7],zmm2[0,1,2,3,4,5,6]
     4b7:      	vmovdqu64	zmm11, zmmword ptr [rcx + r10 + 0x400]
     4bf:      	vpternlogd	zmm5, zmm8, zmm6, 0xe0 # zmm5 = zmm5 & (zmm8 | zmm6)
     4c6:      	vmovdqa64	zmm8, zmm28
     4cc:      	vmovdqu64	zmmword ptr [rdx + r10 + 0x80], zmm5
     4d4:      	vmovdqu64	zmm5, zmmword ptr [rcx + r10 + 0x300]
     4dc:      	vpshldq	zmm17, zmm2, zmm17, 0x1
     4e3:      	valignq	zmm5, zmm5, zmm2, 0x1   # zmm5 = zmm2[1,2,3,4,5,6,7],zmm5[0]
     4ea:      	vpshldq	zmm6, zmm5, zmm2, 0x3f
     4f1:      	vmovdqa64	zmm5, zmm17
     4f7:      	vpternlogd	zmm5, zmm2, zmm6, 0x96 # zmm5 = zmm5 ^ zmm2 ^ zmm6
     4fe:      	vpternlogd	zmm17, zmm2, zmm6, 0xe8 # zmm17 = (zmm17 | zmm2) & ((zmm17 & zmm2) | zmm6)
     505:      	vmovdqa64	zmm6, zmm27
     50b:      	vpternlogd	zmm6, zmm20, zmm5, 0x96 # zmm6 = zmm6 ^ zmm20 ^ zmm5
     512:      	vpternlogd	zmm27, zmm20, zmm5, 0x7e # zmm27 = (zmm27 ^ zmm20) | (zmm27 ^ zmm5)
     519:      	vpternlogd	zmm8, zmm19, zmm17, 0x16 # zmm8 = zmm8 ^ ((zmm8 & zmm19) | (zmm19 ^ zmm17))
     520:      	vpternlogd	zmm28, zmm17, zmm6, 0xe8 # zmm28 = (zmm28 | zmm17) & ((zmm28 & zmm17) | zmm6)
     527:      	vpternlogd	zmm28, zmm27, zmm8, 0x89 # zmm28 = ~(zmm27 ^ zmm8) & (zmm27 | ~zmm28)
     52e:      	valignq	zmm27, zmm11, zmmword ptr [rcx + r10 + 0x5c0], 0x7 # zmm27 = mem[7],zmm11[0,1,2,3,4,5,6]
     537:      	vmovdqu64	zmm8, zmmword ptr [rcx + r10 + 0x480]
     53f:      	vpternlogd	zmm28, zmm10, zmm6, 0xe0 # zmm28 = zmm28 & (zmm10 | zmm6)
     546:      	vmovdqu64	zmm6, zmmword ptr [rcx + r10 + 0x440]
     54e:      	vmovdqu64	zmm10, zmmword ptr [rcx + r10 + 0x4c0]
     556:      	vmovdqu64	zmmword ptr [rdx + r10 + 0xc0], zmm28
     55e:      	vmovdqa64	zmm28, zmm14
     564:      	vpshldq	zmm12, zmm11, zmm27, 0x1
     56b:      	valignq	zmm27, zmm6, zmm11, 0x1 # zmm27 = zmm11[1,2,3,4,5,6,7],zmm6[0]
     572:      	valignq	zmm18, zmm6, zmm11, 0x7 # zmm18 = zmm11[7],zmm6[0,1,2,3,4,5,6]
     579:      	valignq	zmm23, zmm8, zmm6, 0x1  # zmm23 = zmm6[1,2,3,4,5,6,7],zmm8[0]
     580:      	vmovdqa64	zmm13, zmm12
     586:      	vpshldq	zmm27, zmm27, zmm11, 0x3f
     58d:      	vpternlogd	zmm13, zmm11, zmm27, 0x96 # zmm13 = zmm13 ^ zmm11 ^ zmm27
     594:      	vpternlogd	zmm12, zmm11, zmm27, 0xe8 # zmm12 = (zmm12 | zmm11) & ((zmm12 & zmm11) | zmm27)
     59b:      	vmovdqa64	zmm27, zmm15
     5a1:      	vpternlogd	zmm27, zmm4, zmm13, 0x96 # zmm27 = zmm27 ^ zmm4 ^ zmm13
     5a8:      	vpternlogd	zmm15, zmm4, zmm13, 0x7e # zmm15 = (zmm15 ^ zmm4) | (zmm15 ^ zmm13)
     5af:      	vpternlogd	zmm28, zmm16, zmm12, 0x16 # zmm28 = zmm28 ^ ((zmm28 & zmm16) | (zmm16 ^ zmm12))
     5b6:      	vpternlogd	zmm14, zmm12, zmm27, 0xe8 # zmm14 = (zmm14 | zmm12) & ((zmm14 & zmm12) | zmm27)
     5bd:      	vpternlogd	zmm14, zmm15, zmm28, 0x89 # zmm14 = ~(zmm15 ^ zmm28) & (zmm15 | ~zmm14)
     5c4:      	vpternlogd	zmm14, zmm3, zmm27, 0xe0 # zmm14 = zmm14 & (zmm3 | zmm27)
     5cb:      	vpshldq	zmm3, zmm23, zmm6, 0x3f
     5d2:      	vmovdqa64	zmm27, zmm30
     5d8:      	vmovdqu64	zmmword ptr [rdx + r10 + 0x200], zmm14
     5e0:      	vpshldq	zmm14, zmm6, zmm18, 0x1
     5e7:      	valignq	zmm18, zmm8, zmm6, 0x7  # zmm18 = zmm6[7],zmm8[0,1,2,3,4,5,6]
     5ee:      	vmovdqa64	zmm15, zmm14
     5f4:      	vpternlogd	zmm15, zmm6, zmm3, 0x96 # zmm15 = zmm15 ^ zmm6 ^ zmm3
     5fb:      	vpternlogd	zmm14, zmm6, zmm3, 0xe8 # zmm14 = (zmm14 | zmm6) & ((zmm14 & zmm6) | zmm3)
     602:      	vmovdqa64	zmm3, zmm31
     608:      	vpternlogd	zmm3, zmm29, zmm15, 0x96 # zmm3 = zmm3 ^ zmm29 ^ zmm15
     60f:      	vpternlogd	zmm31, zmm29, zmm15, 0x7e # zmm31 = (zmm31 ^ zmm29) | (zmm31 ^ zmm15)
     616:      	vpternlogd	zmm27, zmm25, zmm14, 0x16 # zmm27 = zmm27 ^ ((zmm27 & zmm25) | (zmm25 ^ zmm14))
     61d:      	vpternlogd	zmm30, zmm14, zmm3, 0xe8 # zmm30 = (zmm30 | zmm14) & ((zmm30 & zmm14) | zmm3)
     624:      	vpternlogd	zmm30, zmm31, zmm27, 0x89 # zmm30 = ~(zmm31 ^ zmm27) & (zmm31 | ~zmm30)
     62b:      	vpternlogd	zmm30, zmm22, zmm3, 0xe0 # zmm30 = zmm30 & (zmm22 | zmm3)
     632:      	valignq	zmm22, zmm10, zmm8, 0x1 # zmm22 = zmm8[1,2,3,4,5,6,7],zmm10[0]
     639:      	vmovdqu64	zmmword ptr [rdx + r10 + 0x240], zmm30
     641:      	vpshldq	zmm30, zmm8, zmm18, 0x1
     648:      	vmovdqu64	zmm18, zmmword ptr [rcx + r10 + 0x500]
     650:      	vpshldq	zmm3, zmm22, zmm8, 0x3f
     657:      	vmovdqa64	zmm22, zmm7
     65d:      	vmovdqa64	zmm31, zmm30
     663:      	vpternlogd	zmm31, zmm8, zmm3, 0x96 # zmm31 = zmm31 ^ zmm8 ^ zmm3
     66a:      	vpternlogd	zmm30, zmm8, zmm3, 0xe8 # zmm30 = (zmm30 | zmm8) & ((zmm30 & zmm8) | zmm3)
     671:      	vmovdqa64	zmm3, zmm9
     677:      	vpternlogd	zmm3, zmm21, zmm31, 0x96 # zmm3 = zmm3 ^ zmm21 ^ zmm31
     67e:      	vpternlogd	zmm9, zmm21, zmm31, 0x7e # zmm9 = (zmm9 ^ zmm21) | (zmm9 ^ zmm31)
     685:      	vpternlogd	zmm22, zmm24, zmm30, 0x16 # zmm22 = zmm22 ^ ((zmm22 & zmm24) | (zmm24 ^ zmm30))
     68c:      	vpternlogd	zmm7, zmm30, zmm3, 0xe8 # zmm7 = (zmm7 | zmm30) & ((zmm7 & zmm30) | zmm3)
     693:      	vpternlogd	zmm7, zmm9, zmm22, 0x89 # zmm7 = ~(zmm9 ^ zmm22) & (zmm9 | ~zmm7)
     69a:      	valignq	zmm22, zmm10, zmm8, 0x7 # zmm22 = zmm8[7],zmm10[0,1,2,3,4,5,6]
     6a1:      	vpternlogd	zmm7, zmm26, zmm3, 0xe0 # zmm7 = zmm7 & (zmm26 | zmm3)
     6a8:      	valignq	zmm3, zmm18, zmm10, 0x1 # zmm3 = zmm10[1,2,3,4,5,6,7],zmm18[0]
     6af:      	vmovdqu64	zmmword ptr [rdx + r10 + 0x280], zmm7
     6b7:      	vpshldq	zmm7, zmm10, zmm22, 0x1
     6be:      	vmovdqa64	zmm22, zmm19
     6c4:      	vpshldq	zmm3, zmm3, zmm10, 0x3f
     6cb:      	vmovdqa64	zmm9, zmm7
     6d1:      	vpternlogd	zmm9, zmm10, zmm3, 0x96 # zmm9 = zmm9 ^ zmm10 ^ zmm3
     6d8:      	vpternlogd	zmm7, zmm10, zmm3, 0xe8 # zmm7 = (zmm7 | zmm10) & ((zmm7 & zmm10) | zmm3)
     6df:      	vmovdqa64	zmm3, zmm20
     6e5:      	vpternlogd	zmm3, zmm5, zmm9, 0x96 # zmm3 = zmm3 ^ zmm5 ^ zmm9
     6ec:      	vpternlogd	zmm20, zmm5, zmm9, 0x7e # zmm20 = (zmm20 ^ zmm5) | (zmm20 ^ zmm9)
     6f3:      	vpternlogd	zmm22, zmm17, zmm7, 0x16 # zmm22 = zmm22 ^ ((zmm22 & zmm17) | (zmm17 ^ zmm7))
     6fa:      	vpternlogd	zmm19, zmm7, zmm3, 0xe8 # zmm19 = (zmm19 | zmm7) & ((zmm19 & zmm7) | zmm3)
     701:      	vpternlogd	zmm19, zmm20, zmm22, 0x89 # zmm19 = ~(zmm20 ^ zmm22) & (zmm20 | ~zmm19)
     708:      	vpternlogd	zmm19, zmm2, zmm3, 0xe0 # zmm19 = zmm19 & (zmm2 | zmm3)
     70f:      	vmovdqu64	zmmword ptr [rdx + r10 + 0x2c0], zmm19
     717:      	add	r10, 0x400
     71e:      	cmp	rsi, r9
     721:      	jbe	0x2f0 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x2f0>
     727:      	add	r11, -0x200
     72e:      	mov	edi, esi
     730:      	mov	r10d, eax
     733:      	cmp	esi, eax
     735:      	jge	0x9bc <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x9bc>
     73b:      	mov	rsi, r10
     73e:      	sub	rsi, rdi
     741:      	shl	rdi, 0x9
     745:      	nop	word ptr cs:[rax + rax]
     750:      	vmovdqa64	zmm22, zmm21
     756:      	vmovdqa64	zmm21, zmm31
     75c:      	vmovdqa64	zmm31, zmm11
     762:      	vmovdqu64	zmm11, zmmword ptr [rcx + rdi + 0x200]
     76a:      	vmovdqa64	zmm2, zmm17
     770:      	vmovdqa64	zmm20, zmm24
     776:      	vmovdqa64	zmm17, zmm7
     77c:      	vmovdqa64	zmm24, zmm30
     782:      	vmovdqa64	zmm30, zmm6
     788:      	vmovdqu64	zmm6, zmmword ptr [rcx + rdi + 0x240]
     790:      	vmovdqa64	zmm18, zmm16
     796:      	vmovdqa64	zmm16, zmm12
     79c:      	vmovdqa64	zmm23, zmm4
     7a2:      	vmovdqa64	zmm4, zmm13
     7a8:      	vmovdqa64	zmm26, zmm8
     7ae:      	vmovdqa64	zmm8, zmm18
     7b4:      	vmovdqa64	zmm27, zmm25
     7ba:      	vmovdqa64	zmm25, zmm14
     7c0:      	vmovdqa64	zmm19, zmm10
     7c6:      	vmovdqu64	zmm10, zmmword ptr [rcx + rdi + 0x2c0]
     7ce:      	vmovdqa64	zmm28, zmm29
     7d4:      	vmovdqa64	zmm29, zmm15
     7da:      	vmovdqa64	zmm3, zmm5
     7e0:      	vmovdqa64	zmm5, zmm9
     7e6:      	valignq	zmm7, zmm11, zmmword ptr [rcx + rdi + 0x3c0], 0x7 # zmm7 = mem[7],zmm11[0,1,2,3,4,5,6]
     7ef:      	vpshldq	zmm12, zmm11, zmm7, 0x1
     7f6:      	valignq	zmm7, zmm6, zmm11, 0x1  # zmm7 = zmm11[1,2,3,4,5,6,7],zmm6[0]
     7fd:      	vpshldq	zmm7, zmm7, zmm11, 0x3f
     804:      	vmovdqa64	zmm13, zmm12
     80a:      	vpternlogd	zmm13, zmm11, zmm7, 0x96 # zmm13 = zmm13 ^ zmm11 ^ zmm7
     811:      	vpternlogd	zmm12, zmm11, zmm7, 0xe8 # zmm12 = (zmm12 | zmm11) & ((zmm12 & zmm11) | zmm7)
     818:      	vmovdqa64	zmm7, zmm23
     81e:      	vpternlogd	zmm7, zmm4, zmm13, 0x96 # zmm7 = zmm7 ^ zmm4 ^ zmm13
     825:      	vpternlogd	zmm23, zmm4, zmm13, 0x7e # zmm23 = (zmm23 ^ zmm4) | (zmm23 ^ zmm13)
     82c:      	vpternlogd	zmm8, zmm16, zmm12, 0x16 # zmm8 = zmm8 ^ ((zmm8 & zmm16) | (zmm16 ^ zmm12))
     833:      	vpternlogd	zmm18, zmm12, zmm7, 0xe8 # zmm18 = (zmm18 | zmm12) & ((zmm18 & zmm12) | zmm7)
     83a:      	vpternlogd	zmm18, zmm23, zmm8, 0x89 # zmm18 = ~(zmm23 ^ zmm8) & (zmm23 | ~zmm18)
     841:      	vmovdqu64	zmm8, zmmword ptr [rcx + rdi + 0x280]
     849:      	vmovdqa64	zmm23, zmm27
     84f:      	vpternlogd	zmm18, zmm31, zmm7, 0xe0 # zmm18 = zmm18 & (zmm31 | zmm7)
     856:      	vmovdqu64	zmmword ptr [rdx + rdi], zmm18
     85d:      	valignq	zmm18, zmm6, zmm11, 0x7 # zmm18 = zmm11[7],zmm6[0,1,2,3,4,5,6]
     864:      	vpshldq	zmm14, zmm6, zmm18, 0x1
     86b:      	vmovdqa64	zmm15, zmm14
     871:      	valignq	zmm18, zmm8, zmm6, 0x1  # zmm18 = zmm6[1,2,3,4,5,6,7],zmm8[0]
     878:      	vpshldq	zmm18, zmm18, zmm6, 0x3f
     87f:      	vpternlogd	zmm15, zmm6, zmm18, 0x96 # zmm15 = zmm15 ^ zmm6 ^ zmm18
     886:      	vpternlogd	zmm14, zmm6, zmm18, 0xe8 # zmm14 = (zmm14 | zmm6) & ((zmm14 & zmm6) | zmm18)
     88d:      	vmovdqa64	zmm18, zmm28
     893:      	vpternlogd	zmm18, zmm29, zmm15, 0x96 # zmm18 = zmm18 ^ zmm29 ^ zmm15
     89a:      	vpternlogd	zmm28, zmm29, zmm15, 0x7e # zmm28 = (zmm28 ^ zmm29) | (zmm28 ^ zmm15)
     8a1:      	vpternlogd	zmm23, zmm25, zmm14, 0x16 # zmm23 = zmm23 ^ ((zmm23 & zmm25) | (zmm25 ^ zmm14))
     8a8:      	vpternlogd	zmm27, zmm14, zmm18, 0xe8 # zmm27 = (zmm27 | zmm14) & ((zmm27 & zmm14) | zmm18)
     8af:      	vpternlogd	zmm27, zmm28, zmm23, 0x89 # zmm27 = ~(zmm28 ^ zmm23) & (zmm28 | ~zmm27)
     8b6:      	valignq	zmm23, zmm10, zmm8, 0x1 # zmm23 = zmm8[1,2,3,4,5,6,7],zmm10[0]
     8bd:      	vpternlogd	zmm27, zmm30, zmm18, 0xe0 # zmm27 = zmm27 & (zmm30 | zmm18)
     8c4:      	vmovdqu64	zmmword ptr [rdx + rdi + 0x40], zmm27
     8cc:      	valignq	zmm27, zmm8, zmm6, 0x7  # zmm27 = zmm6[7],zmm8[0,1,2,3,4,5,6]
     8d3:      	vpshldq	zmm18, zmm23, zmm8, 0x3f
     8da:      	vmovdqa64	zmm23, zmm20
     8e0:      	vpshldq	zmm30, zmm8, zmm27, 0x1
     8e7:      	vmovdqa64	zmm31, zmm30
     8ed:      	vpternlogd	zmm31, zmm8, zmm18, 0x96 # zmm31 = zmm31 ^ zmm8 ^ zmm18
     8f4:      	vpternlogd	zmm30, zmm8, zmm18, 0xe8 # zmm30 = (zmm30 | zmm8) & ((zmm30 & zmm8) | zmm18)
     8fb:      	vmovdqa64	zmm18, zmm22
     901:      	vpternlogd	zmm18, zmm21, zmm31, 0x96 # zmm18 = zmm18 ^ zmm21 ^ zmm31
     908:      	vpternlogd	zmm22, zmm21, zmm31, 0x7e # zmm22 = (zmm22 ^ zmm21) | (zmm22 ^ zmm31)
     90f:      	vpternlogd	zmm23, zmm24, zmm30, 0x16 # zmm23 = zmm23 ^ ((zmm23 & zmm24) | (zmm24 ^ zmm30))
     916:      	vpternlogd	zmm20, zmm30, zmm18, 0xe8 # zmm20 = (zmm20 | zmm30) & ((zmm20 & zmm30) | zmm18)
     91d:      	vpternlogd	zmm20, zmm22, zmm23, 0x89 # zmm20 = ~(zmm22 ^ zmm23) & (zmm22 | ~zmm20)
     924:      	vmovdqu64	zmm22, zmmword ptr [rcx + rdi + 0x300]
     92c:      	vpternlogd	zmm20, zmm26, zmm18, 0xe0 # zmm20 = zmm20 & (zmm26 | zmm18)
     933:      	vmovdqu64	zmmword ptr [rdx + rdi + 0x80], zmm20
     93b:      	valignq	zmm20, zmm10, zmm8, 0x7 # zmm20 = zmm8[7],zmm10[0,1,2,3,4,5,6]
     942:      	vpshldq	zmm7, zmm10, zmm20, 0x1
     949:      	vmovdqa64	zmm20, zmm2
     94f:      	vmovdqa64	zmm9, zmm7
     955:      	valignq	zmm18, zmm22, zmm10, 0x1 # zmm18 = zmm10[1,2,3,4,5,6,7],zmm22[0]
     95c:      	vpshldq	zmm18, zmm18, zmm10, 0x3f
     963:      	vpternlogd	zmm9, zmm10, zmm18, 0x96 # zmm9 = zmm9 ^ zmm10 ^ zmm18
     96a:      	vpternlogd	zmm7, zmm10, zmm18, 0xe8 # zmm7 = (zmm7 | zmm10) & ((zmm7 & zmm10) | zmm18)
     971:      	vmovdqa64	zmm18, zmm3
     977:      	vpternlogd	zmm18, zmm5, zmm9, 0x96 # zmm18 = zmm18 ^ zmm5 ^ zmm9
     97e:      	vpternlogd	zmm3, zmm5, zmm9, 0x7e # zmm3 = (zmm3 ^ zmm5) | (zmm3 ^ zmm9)
     985:      	vpternlogd	zmm20, zmm17, zmm7, 0x16 # zmm20 = zmm20 ^ ((zmm20 & zmm17) | (zmm17 ^ zmm7))
     98c:      	vpternlogd	zmm2, zmm7, zmm18, 0xe8 # zmm2 = (zmm2 | zmm7) & ((zmm2 & zmm7) | zmm18)
     993:      	vpternlogd	zmm2, zmm3, zmm20, 0x89 # zmm2 = ~(zmm3 ^ zmm20) & (zmm3 | ~zmm2)
     99a:      	vpternlogd	zmm2, zmm19, zmm18, 0xe0 # zmm2 = zmm2 & (zmm19 | zmm18)
     9a1:      	vmovdqu64	zmmword ptr [rdx + rdi + 0xc0], zmm2
     9a9:      	add	rdi, 0x200
     9b0:      	dec	rsi
     9b3:      	jne	0x750 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x750>
     9b9:      	mov	rdi, r10
     9bc:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x200]
     9c4:      	vmovdqa64	zmm2, zmm4
     9ca:      	shl	rdi, 0x9
     9ce:      	vmovdqu64	zmm20, zmmword ptr [rcx + 0x140]
     9d5:      	vmovdqu64	zmm23, zmmword ptr [rcx + 0x180]
     9dc:      	vpternlogd	zmm2, zmm13, zmm3, 0x96 # zmm2 = zmm2 ^ zmm13 ^ zmm3
     9e3:      	vpternlogd	zmm4, zmm13, zmm3, 0x7e # zmm4 = (zmm4 ^ zmm13) | (zmm4 ^ zmm3)
     9ea:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x280]
     9f2:      	vpternlogd	zmm12, zmm16, zmm3, 0x16 # zmm12 = zmm12 ^ ((zmm12 & zmm16) | (zmm16 ^ zmm3))
     9f9:      	vpternlogd	zmm16, zmm3, zmm2, 0xe8 # zmm16 = (zmm16 | zmm3) & ((zmm16 & zmm3) | zmm2)
     a00:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x240]
     a08:      	vpternlogd	zmm16, zmm4, zmm12, 0x89 # zmm16 = ~(zmm4 ^ zmm12) & (zmm4 | ~zmm16)
     a0f:      	vpternlogd	zmm16, zmm11, zmm2, 0xe0 # zmm16 = zmm16 & (zmm11 | zmm2)
     a16:      	vmovdqa64	zmm2, zmm29
     a1c:      	vmovdqu64	zmmword ptr [rdx + rdi], zmm16
     a23:      	vmovdqu64	zmm16, zmmword ptr [rcx + r11 + 0x140]
     a2b:      	vpternlogd	zmm2, zmm15, zmm3, 0x96 # zmm2 = zmm2 ^ zmm15 ^ zmm3
     a32:      	vpternlogd	zmm29, zmm15, zmm3, 0x7e # zmm29 = (zmm29 ^ zmm15) | (zmm29 ^ zmm3)
     a39:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x300]
     a41:      	vpternlogd	zmm14, zmm25, zmm3, 0x16 # zmm14 = zmm14 ^ ((zmm14 & zmm25) | (zmm25 ^ zmm3))
     a48:      	vpternlogd	zmm25, zmm3, zmm2, 0xe8 # zmm25 = (zmm25 | zmm3) & ((zmm25 & zmm3) | zmm2)
     a4f:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x2c0]
     a57:      	vpternlogd	zmm25, zmm29, zmm14, 0x89 # zmm25 = ~(zmm29 ^ zmm14) & (zmm29 | ~zmm25)
     a5e:      	vpternlogd	zmm25, zmm6, zmm2, 0xe0 # zmm25 = zmm25 & (zmm6 | zmm2)
     a65:      	vmovdqa64	zmm2, zmm21
     a6b:      	vmovdqu64	zmmword ptr [rdx + rdi + 0x40], zmm25
     a73:      	vpternlogd	zmm2, zmm31, zmm3, 0x96 # zmm2 = zmm2 ^ zmm31 ^ zmm3
     a7a:      	vpternlogd	zmm21, zmm31, zmm3, 0x7e # zmm21 = (zmm21 ^ zmm31) | (zmm21 ^ zmm3)
     a81:      	vmovdqu64	zmm3, zmmword ptr [rsp]
     a88:      	vpternlogd	zmm30, zmm24, zmm3, 0x16 # zmm30 = zmm30 ^ ((zmm30 & zmm24) | (zmm24 ^ zmm3))
     a8f:      	vpternlogd	zmm24, zmm3, zmm2, 0xe8 # zmm24 = (zmm24 | zmm3) & ((zmm24 & zmm3) | zmm2)
     a96:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x340]
     a9e:      	vpternlogd	zmm24, zmm21, zmm30, 0x89 # zmm24 = ~(zmm21 ^ zmm30) & (zmm21 | ~zmm24)
     aa5:      	vpternlogd	zmm24, zmm8, zmm2, 0xe0 # zmm24 = zmm24 & (zmm8 | zmm2)
     aac:      	vmovdqa64	zmm2, zmm5
     ab2:      	vmovdqu64	zmmword ptr [rdx + rdi + 0x80], zmm24
     aba:      	vpternlogd	zmm2, zmm9, zmm3, 0x96 # zmm2 = zmm2 ^ zmm9 ^ zmm3
     ac1:      	vpternlogd	zmm5, zmm9, zmm3, 0x7e # zmm5 = (zmm5 ^ zmm9) | (zmm5 ^ zmm3)
     ac8:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x40]
     ad0:      	vpternlogd	zmm7, zmm17, zmm3, 0x16 # zmm7 = zmm7 ^ ((zmm7 & zmm17) | (zmm17 ^ zmm3))
     ad7:      	vpternlogd	zmm17, zmm3, zmm2, 0xe8 # zmm17 = (zmm17 | zmm3) & ((zmm17 & zmm3) | zmm2)
     ade:      	vpternlogd	zmm17, zmm5, zmm7, 0x89 # zmm17 = ~(zmm5 ^ zmm7) & (zmm5 | ~zmm17)
     ae5:      	vmovdqu64	zmm5, zmmword ptr [rsp + 0x80]
     aed:      	valignq	zmm3, zmm5, zmmword ptr [rsp + 0x100], 0x7 # zmm3 = mem[7],zmm5[0,1,2,3,4,5,6]
     af6:      	vpternlogd	zmm17, zmm10, zmm2, 0xe0 # zmm17 = zmm17 & (zmm10 | zmm2)
     afd:      	vmovdqu64	zmmword ptr [rdx + rdi + 0xc0], zmm17
     b05:      	valignq	zmm17, zmm0, zmm23, 0x7 # zmm17 = zmm23[7],zmm0[0,1,2,3,4,5,6]
     b0c:      	vpshldq	zmm17, zmm0, zmm17, 0x1
     b13:      	valignq	zmm4, zmm16, zmm5, 0x1  # zmm4 = zmm5[1,2,3,4,5,6,7],zmm16[0]
     b1a:      	vpshldq	zmm27, zmm5, zmm3, 0x1
     b21:      	vmovdqu64	zmm3, zmmword ptr [rcx + r11 + 0x180]
     b29:      	xor	r11d, r11d
     b2c:      	vpshldq	zmm4, zmm4, zmm5, 0x3f
     b33:      	vmovdqa64	zmm29, zmm27
     b39:      	vpternlogd	zmm29, zmm5, zmm4, 0x96 # zmm29 = zmm29 ^ zmm5 ^ zmm4
     b40:      	vpternlogd	zmm27, zmm5, zmm4, 0xe8 # zmm27 = (zmm27 | zmm5) & ((zmm27 & zmm5) | zmm4)
     b47:      	valignq	zmm4, zmm16, zmm5, 0x7  # zmm4 = zmm5[7],zmm16[0,1,2,3,4,5,6]
     b4e:      	vpshldq	zmm14, zmm16, zmm4, 0x1
     b55:      	vmovdqa64	zmm28, zmm14
     b5b:      	valignq	zmm4, zmm3, zmm16, 0x1  # zmm4 = zmm16[1,2,3,4,5,6,7],zmm3[0]
     b62:      	valignq	zmm2, zmm3, zmm16, 0x7  # zmm2 = zmm16[7],zmm3[0,1,2,3,4,5,6]
     b69:      	vpshldq	zmm4, zmm4, zmm16, 0x3f
     b70:      	vpshldq	zmm22, zmm3, zmm2, 0x1
     b77:      	vpternlogd	zmm28, zmm16, zmm4, 0x96 # zmm28 = zmm28 ^ zmm16 ^ zmm4
     b7e:      	vpternlogd	zmm14, zmm16, zmm4, 0xe8 # zmm14 = (zmm14 | zmm16) & ((zmm14 & zmm16) | zmm4)
     b85:      	vmovdqu64	zmm4, zmmword ptr [rsp + 0x1c0]
     b8d:      	vmovdqa64	zmm26, zmm22
     b93:      	valignq	zmm2, zmm4, zmm3, 0x1   # zmm2 = zmm3[1,2,3,4,5,6,7],zmm4[0]
     b9a:      	valignq	zmm5, zmm4, zmm3, 0x7   # zmm5 = zmm3[7],zmm4[0,1,2,3,4,5,6]
     ba1:      	vpshldq	zmm2, zmm2, zmm3, 0x3f
     ba8:      	vpshldq	zmm21, zmm4, zmm5, 0x1
     baf:      	vpternlogd	zmm26, zmm3, zmm2, 0x96 # zmm26 = zmm26 ^ zmm3 ^ zmm2
     bb6:      	vpternlogd	zmm22, zmm3, zmm2, 0xe8 # zmm22 = (zmm22 | zmm3) & ((zmm22 & zmm3) | zmm2)
     bbd:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x180]
     bc5:      	vmovdqa64	zmm24, zmm21
     bcb:      	valignq	zmm2, zmm3, zmm4, 0x1   # zmm2 = zmm4[1,2,3,4,5,6,7],zmm3[0]
     bd2:      	valignq	zmm3, zmm20, zmm1, 0x1  # zmm3 = zmm1[1,2,3,4,5,6,7],zmm20[0]
     bd9:      	vpshldq	zmm2, zmm2, zmm4, 0x3f
     be0:      	vpternlogd	zmm24, zmm4, zmm2, 0x96 # zmm24 = zmm24 ^ zmm4 ^ zmm2
     be7:      	vpternlogd	zmm21, zmm4, zmm2, 0xe8 # zmm21 = (zmm21 | zmm4) & ((zmm21 & zmm4) | zmm2)
     bee:      	valignq	zmm4, zmm1, zmmword ptr [rsp + 0xc0], 0x7 # zmm4 = mem[7],zmm1[0,1,2,3,4,5,6]
     bf7:      	vpshldq	zmm2, zmm3, zmm1, 0x3f
     bfe:      	valignq	zmm3, zmm23, zmm20, 0x1 # zmm3 = zmm20[1,2,3,4,5,6,7],zmm23[0]
     c05:      	vpshldq	zmm30, zmm1, zmm4, 0x1
     c0c:      	valignq	zmm4, zmm20, zmm1, 0x7  # zmm4 = zmm1[7],zmm20[0,1,2,3,4,5,6]
     c13:      	vmovdqa64	zmm16, zmm30
     c19:      	vpshldq	zmm6, zmm20, zmm4, 0x1
     c20:      	vpternlogd	zmm16, zmm1, zmm2, 0x96 # zmm16 = zmm16 ^ zmm1 ^ zmm2
     c27:      	vpternlogd	zmm30, zmm1, zmm2, 0xe8 # zmm30 = (zmm30 | zmm1) & ((zmm30 & zmm1) | zmm2)
     c2e:      	vpshldq	zmm2, zmm3, zmm20, 0x3f
     c35:      	valignq	zmm3, zmm0, zmm23, 0x1  # zmm3 = zmm23[1,2,3,4,5,6,7],zmm0[0]
     c3c:      	valignq	zmm4, zmm23, zmm20, 0x7 # zmm4 = zmm20[7],zmm23[0,1,2,3,4,5,6]
     c43:      	vmovdqu64	zmmword ptr [rsp + 0x80], zmm30
     c4b:      	vmovdqu64	zmmword ptr [rsp], zmm16
     c52:      	vmovdqa64	zmm5, zmm6
     c58:      	vpternlogd	zmm5, zmm20, zmm2, 0x96 # zmm5 = zmm5 ^ zmm20 ^ zmm2
     c5f:      	vpternlogd	zmm6, zmm20, zmm2, 0xe8 # zmm6 = (zmm6 | zmm20) & ((zmm6 & zmm20) | zmm2)
     c66:      	vpshldq	zmm2, zmm3, zmm23, 0x3f
     c6d:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x140]
     c75:      	vpshldq	zmm8, zmm23, zmm4, 0x1
     c7c:      	vmovdqu64	zmmword ptr [rsp + 0x100], zmm6
     c84:      	vmovdqu64	zmmword ptr [rsp + 0x40], zmm5
     c8c:      	vmovdqa64	zmm4, zmm8
     c92:      	vpternlogd	zmm4, zmm23, zmm2, 0x96 # zmm4 = zmm4 ^ zmm23 ^ zmm2
     c99:      	vpternlogd	zmm8, zmm23, zmm2, 0xe8 # zmm8 = (zmm8 | zmm23) & ((zmm8 & zmm23) | zmm2)
     ca0:      	vmovdqu64	zmmword ptr [rsp + 0x1c0], zmm8
     ca8:      	vmovdqu64	zmmword ptr [rsp + 0xc0], zmm4
     cb0:      	valignq	zmm2, zmm3, zmm0, 0x1   # zmm2 = zmm0[1,2,3,4,5,6,7],zmm3[0]
     cb7:      	vmovdqa64	zmm3, zmm17
     cbd:      	vpshldq	zmm2, zmm2, zmm0, 0x3f
     cc4:      	vpternlogd	zmm3, zmm0, zmm2, 0x96 # zmm3 = zmm3 ^ zmm0 ^ zmm2
     ccb:      	vpternlogd	zmm17, zmm0, zmm2, 0xe8 # zmm17 = (zmm17 | zmm0) & ((zmm17 & zmm0) | zmm2)
     cd2:      	vmovdqu64	zmmword ptr [rsp + 0x180], zmm3
     cda:      	cmp	r8d, 0x3
     cde:      	jge	0xd03 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0xd03>
     ce0:      	vmovdqa64	zmm31, zmm16
     ce6:      	vmovdqa64	zmm7, zmm5
     cec:      	vmovdqa64	zmm9, zmm4
     cf2:      	vmovdqa64	zmm11, zmm3
     cf8:      	vmovdqa64	zmm10, zmm17
     cfe:      	jmp	0x1166 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x1166>
     d03:      	mov	r8d, 0x3c0
     d09:      	xor	r11d, r11d
     d0c:      	vmovdqa64	zmm10, zmm17
     d12:      	vmovdqa64	zmm11, zmm3
     d18:      	vmovdqa64	zmm9, zmm4
     d1e:      	vmovdqa64	zmm7, zmm5
     d24:      	vmovdqa64	zmm31, zmm16
     d2a:      	nop	word ptr [rax + rax]
     d30:      	vmovdqa64	zmm4, zmm6
     d36:      	vmovdqu64	zmm6, zmmword ptr [rcx + r8 - 0xc0]
     d3e:      	vmovdqa64	zmm18, zmm30
     d44:      	vmovdqa64	zmm30, zmm21
     d4a:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 - 0x80]
     d52:      	vmovdqa64	zmm15, zmm9
     d58:      	vmovdqa64	zmm12, zmm10
     d5e:      	vmovdqa64	zmm9, zmm27
     d64:      	vmovdqu64	zmm10, zmmword ptr [rcx + r8 - 0x40]
     d6c:      	vmovdqa64	zmm2, zmm29
     d72:      	vmovdqa64	zmm3, zmm31
     d78:      	vmovdqa64	zmm16, zmm7
     d7e:      	vmovdqa64	zmm7, zmm22
     d84:      	vmovdqa64	zmm22, zmm9
     d8a:      	vmovdqa64	zmm25, zmm14
     d90:      	vmovdqa64	zmm13, zmm11
     d96:      	vmovdqa64	zmm11, zmm28
     d9c:      	vmovdqa64	zmm5, zmm8
     da2:      	vmovdqa64	zmm8, zmm26
     da8:      	vmovdqa64	zmm31, zmm24
     dae:      	add	r11, 0x2
     db2:      	valignq	zmm21, zmm6, zmmword ptr [rcx + r8 - 0x100], 0x7 # zmm21 = mem[7],zmm6[0,1,2,3,4,5,6]
     dbb:      	vpshldq	zmm27, zmm6, zmm21, 0x1
     dc2:      	valignq	zmm21, zmm19, zmm6, 0x1 # zmm21 = zmm6[1,2,3,4,5,6,7],zmm19[0]
     dc9:      	vpshldq	zmm21, zmm21, zmm6, 0x3f
     dd0:      	vmovdqa64	zmm29, zmm27
     dd6:      	vpternlogd	zmm29, zmm6, zmm21, 0x96 # zmm29 = zmm29 ^ zmm6 ^ zmm21
     ddd:      	vpternlogd	zmm27, zmm6, zmm21, 0xe8 # zmm27 = (zmm27 | zmm6) & ((zmm27 & zmm6) | zmm21)
     de4:      	vmovdqa64	zmm21, zmm2
     dea:      	vpternlogd	zmm21, zmm3, zmm29, 0x96 # zmm21 = zmm21 ^ zmm3 ^ zmm29
     df1:      	vpternlogd	zmm2, zmm3, zmm29, 0x7e # zmm2 = (zmm2 ^ zmm3) | (zmm2 ^ zmm29)
     df8:      	vpternlogd	zmm22, zmm18, zmm27, 0x16 # zmm22 = zmm22 ^ ((zmm22 & zmm18) | (zmm18 ^ zmm27))
     dff:      	vpternlogd	zmm9, zmm27, zmm21, 0xe8 # zmm9 = (zmm9 | zmm27) & ((zmm9 & zmm27) | zmm21)
     e06:      	vpternlogd	zmm9, zmm2, zmm22, 0x89 # zmm9 = ~(zmm2 ^ zmm22) & (zmm2 | ~zmm9)
     e0d:      	valignq	zmm2, zmm10, zmm19, 0x1 # zmm2 = zmm19[1,2,3,4,5,6,7],zmm10[0]
     e14:      	vpternlogd	zmm9, zmm1, zmm21, 0xe0 # zmm9 = zmm9 & (zmm1 | zmm21)
     e1b:      	valignq	zmm21, zmm19, zmm6, 0x7 # zmm21 = zmm6[7],zmm19[0,1,2,3,4,5,6]
     e22:      	vpshldq	zmm1, zmm2, zmm19, 0x3f
     e29:      	vmovdqa64	zmm2, zmm25
     e2f:      	vmovdqu64	zmmword ptr [rdx + r8 - 0x2c0], zmm9
     e37:      	vpshldq	zmm14, zmm19, zmm21, 0x1
     e3e:      	vmovdqa64	zmm28, zmm14
     e44:      	vpternlogd	zmm28, zmm19, zmm1, 0x96 # zmm28 = zmm28 ^ zmm19 ^ zmm1
     e4b:      	vpternlogd	zmm14, zmm19, zmm1, 0xe8 # zmm14 = (zmm14 | zmm19) & ((zmm14 & zmm19) | zmm1)
     e52:      	vmovdqa64	zmm1, zmm11
     e58:      	vpternlogd	zmm1, zmm16, zmm28, 0x96 # zmm1 = zmm1 ^ zmm16 ^ zmm28
     e5f:      	vpternlogd	zmm11, zmm16, zmm28, 0x7e # zmm11 = (zmm11 ^ zmm16) | (zmm11 ^ zmm28)
     e66:      	vpternlogd	zmm2, zmm4, zmm14, 0x16 # zmm2 = zmm2 ^ ((zmm2 & zmm4) | (zmm4 ^ zmm14))
     e6d:      	vpternlogd	zmm25, zmm14, zmm1, 0xe8 # zmm25 = (zmm25 | zmm14) & ((zmm25 & zmm14) | zmm1)
     e74:      	vpternlogd	zmm25, zmm11, zmm2, 0x89 # zmm25 = ~(zmm11 ^ zmm2) & (zmm11 | ~zmm25)
     e7b:      	vpternlogd	zmm25, zmm20, zmm1, 0xe0 # zmm25 = zmm25 & (zmm20 | zmm1)
     e82:      	valignq	zmm1, zmm10, zmm19, 0x7 # zmm1 = zmm19[7],zmm10[0,1,2,3,4,5,6]
     e89:      	vmovdqa64	zmm20, zmm7
     e8f:      	vmovdqu64	zmmword ptr [rdx + r8 - 0x280], zmm25
     e97:      	vmovdqu64	zmm25, zmmword ptr [rcx + r8]
     e9e:      	vpshldq	zmm22, zmm10, zmm1, 0x1
     ea5:      	vmovdqa64	zmm26, zmm22
     eab:      	valignq	zmm1, zmm25, zmm10, 0x1 # zmm1 = zmm10[1,2,3,4,5,6,7],zmm25[0]
     eb2:      	vpshldq	zmm1, zmm1, zmm10, 0x3f
     eb9:      	vpternlogd	zmm26, zmm10, zmm1, 0x96 # zmm26 = zmm26 ^ zmm10 ^ zmm1
     ec0:      	vpternlogd	zmm22, zmm10, zmm1, 0xe8 # zmm22 = (zmm22 | zmm10) & ((zmm22 & zmm10) | zmm1)
     ec7:      	vmovdqa64	zmm1, zmm8
     ecd:      	vpternlogd	zmm1, zmm15, zmm26, 0x96 # zmm1 = zmm1 ^ zmm15 ^ zmm26
     ed4:      	vpternlogd	zmm8, zmm15, zmm26, 0x7e # zmm8 = (zmm8 ^ zmm15) | (zmm8 ^ zmm26)
     edb:      	vpternlogd	zmm20, zmm5, zmm22, 0x16 # zmm20 = zmm20 ^ ((zmm20 & zmm5) | (zmm5 ^ zmm22))
     ee2:      	vpternlogd	zmm7, zmm22, zmm1, 0xe8 # zmm7 = (zmm7 | zmm22) & ((zmm7 & zmm22) | zmm1)
     ee9:      	vpternlogd	zmm7, zmm8, zmm20, 0x89 # zmm7 = ~(zmm8 ^ zmm20) & (zmm8 | ~zmm7)
     ef0:      	valignq	zmm20, zmm25, zmm10, 0x7 # zmm20 = zmm10[7],zmm25[0,1,2,3,4,5,6]
     ef7:      	vpternlogd	zmm7, zmm23, zmm1, 0xe0 # zmm7 = zmm7 & (zmm23 | zmm1)
     efe:      	vmovdqu64	zmm23, zmmword ptr [rcx + r8 - 0x1c0]
     f06:      	vpshldq	zmm21, zmm25, zmm20, 0x1
     f0d:      	vmovdqa64	zmm20, zmm30
     f13:      	vmovdqu64	zmmword ptr [rdx + r8 - 0x240], zmm7
     f1b:      	vmovdqa64	zmm24, zmm21
     f21:      	valignq	zmm1, zmm23, zmm25, 0x1 # zmm1 = zmm25[1,2,3,4,5,6,7],zmm23[0]
     f28:      	vpshldq	zmm1, zmm1, zmm25, 0x3f
     f2f:      	vpternlogd	zmm24, zmm25, zmm1, 0x96 # zmm24 = zmm24 ^ zmm25 ^ zmm1
     f36:      	vpternlogd	zmm21, zmm25, zmm1, 0xe8 # zmm21 = (zmm21 | zmm25) & ((zmm21 & zmm25) | zmm1)
     f3d:      	vmovdqa64	zmm1, zmm31
     f43:      	vpternlogd	zmm1, zmm13, zmm24, 0x96 # zmm1 = zmm1 ^ zmm13 ^ zmm24
     f4a:      	vpternlogd	zmm31, zmm13, zmm24, 0x7e # zmm31 = (zmm31 ^ zmm13) | (zmm31 ^ zmm24)
     f51:      	vpternlogd	zmm20, zmm12, zmm21, 0x16 # zmm20 = zmm20 ^ ((zmm20 & zmm12) | (zmm12 ^ zmm21))
     f58:      	vpternlogd	zmm30, zmm21, zmm1, 0xe8 # zmm30 = (zmm30 | zmm21) & ((zmm30 & zmm21) | zmm1)
     f5f:      	vpternlogd	zmm30, zmm31, zmm20, 0x89 # zmm30 = ~(zmm31 ^ zmm20) & (zmm31 | ~zmm30)
     f66:      	vmovdqu64	zmm20, zmmword ptr [rcx + r8 + 0x180]
     f6e:      	vpternlogd	zmm30, zmm0, zmm1, 0xe0 # zmm30 = zmm30 & (zmm0 | zmm1)
     f75:      	vmovdqu64	zmm1, zmmword ptr [rcx + r8 + 0x140]
     f7d:      	valignq	zmm0, zmm1, zmmword ptr [rcx + r8 + 0x100], 0x7 # zmm0 = mem[7],zmm1[0,1,2,3,4,5,6]
     f86:      	vmovdqu64	zmmword ptr [rdx + r8 - 0x200], zmm30
     f8e:      	valignq	zmm23, zmm20, zmm1, 0x1 # zmm23 = zmm1[1,2,3,4,5,6,7],zmm20[0]
     f95:      	vpshldq	zmm30, zmm1, zmm0, 0x1
     f9c:      	vpshldq	zmm0, zmm23, zmm1, 0x3f
     fa3:      	vmovdqa64	zmm23, zmm18
     fa9:      	vmovdqa64	zmm31, zmm30
     faf:      	vpternlogd	zmm31, zmm1, zmm0, 0x96 # zmm31 = zmm31 ^ zmm1 ^ zmm0
     fb6:      	vpternlogd	zmm30, zmm1, zmm0, 0xe8 # zmm30 = (zmm30 | zmm1) & ((zmm30 & zmm1) | zmm0)
     fbd:      	vmovdqa64	zmm0, zmm3
     fc3:      	vpternlogd	zmm0, zmm29, zmm31, 0x96 # zmm0 = zmm0 ^ zmm29 ^ zmm31
     fca:      	vpternlogd	zmm3, zmm29, zmm31, 0x7e # zmm3 = (zmm3 ^ zmm29) | (zmm3 ^ zmm31)
     fd1:      	vpternlogd	zmm23, zmm27, zmm30, 0x16 # zmm23 = zmm23 ^ ((zmm23 & zmm27) | (zmm27 ^ zmm30))
     fd8:      	vpternlogd	zmm18, zmm30, zmm0, 0xe8 # zmm18 = (zmm18 | zmm30) & ((zmm18 & zmm30) | zmm0)
     fdf:      	vpternlogd	zmm18, zmm3, zmm23, 0x89 # zmm18 = ~(zmm3 ^ zmm23) & (zmm3 | ~zmm18)
     fe6:      	vmovdqu64	zmm23, zmmword ptr [rcx + r8 + 0x1c0]
     fee:      	vmovdqa64	zmm3, zmm4
     ff4:      	vpternlogd	zmm18, zmm6, zmm0, 0xe0 # zmm18 = zmm18 & (zmm6 | zmm0)
     ffb:      	valignq	zmm0, zmm20, zmm1, 0x7  # zmm0 = zmm1[7],zmm20[0,1,2,3,4,5,6]
    1002:      	vmovdqu64	zmmword ptr [rdx + r8 - 0xc0], zmm18
    100a:      	vpshldq	zmm6, zmm20, zmm0, 0x1
    1011:      	vmovdqa64	zmm7, zmm6
    1017:      	valignq	zmm0, zmm23, zmm20, 0x1 # zmm0 = zmm20[1,2,3,4,5,6,7],zmm23[0]
    101e:      	vpshldq	zmm0, zmm0, zmm20, 0x3f
    1025:      	vpternlogd	zmm7, zmm20, zmm0, 0x96 # zmm7 = zmm7 ^ zmm20 ^ zmm0
    102c:      	vpternlogd	zmm6, zmm20, zmm0, 0xe8 # zmm6 = (zmm6 | zmm20) & ((zmm6 & zmm20) | zmm0)
    1033:      	vmovdqa64	zmm0, zmm16
    1039:      	vpternlogd	zmm0, zmm28, zmm7, 0x96 # zmm0 = zmm0 ^ zmm28 ^ zmm7
    1040:      	vpternlogd	zmm16, zmm28, zmm7, 0x7e # zmm16 = (zmm16 ^ zmm28) | (zmm16 ^ zmm7)
    1047:      	vpternlogd	zmm3, zmm14, zmm6, 0x16 # zmm3 = zmm3 ^ ((zmm3 & zmm14) | (zmm14 ^ zmm6))
    104e:      	vpternlogd	zmm4, zmm6, zmm0, 0xe8 # zmm4 = (zmm4 | zmm6) & ((zmm4 & zmm6) | zmm0)
    1055:      	vpternlogd	zmm4, zmm16, zmm3, 0x89 # zmm4 = ~(zmm16 ^ zmm3) & (zmm16 | ~zmm4)
    105c:      	valignq	zmm3, zmm23, zmm20, 0x7 # zmm3 = zmm20[7],zmm23[0,1,2,3,4,5,6]
    1063:      	vpternlogd	zmm4, zmm19, zmm0, 0xe0 # zmm4 = zmm4 & (zmm19 | zmm0)
    106a:      	vmovdqu64	zmm0, zmmword ptr [rcx + r8 + 0x200]
    1072:      	vpshldq	zmm8, zmm23, zmm3, 0x1
    1079:      	vmovdqu64	zmmword ptr [rdx + r8 - 0x80], zmm4
    1081:      	vmovdqa64	zmm4, zmm5
    1087:      	vmovdqa64	zmm9, zmm8
    108d:      	valignq	zmm3, zmm0, zmm23, 0x1  # zmm3 = zmm23[1,2,3,4,5,6,7],zmm0[0]
    1094:      	vpshldq	zmm3, zmm3, zmm23, 0x3f
    109b:      	vpternlogd	zmm9, zmm23, zmm3, 0x96 # zmm9 = zmm9 ^ zmm23 ^ zmm3
    10a2:      	vpternlogd	zmm8, zmm23, zmm3, 0xe8 # zmm8 = (zmm8 | zmm23) & ((zmm8 & zmm23) | zmm3)
    10a9:      	vmovdqa64	zmm3, zmm15
    10af:      	vpternlogd	zmm3, zmm26, zmm9, 0x96 # zmm3 = zmm3 ^ zmm26 ^ zmm9
    10b6:      	vpternlogd	zmm15, zmm26, zmm9, 0x7e # zmm15 = (zmm15 ^ zmm26) | (zmm15 ^ zmm9)
    10bd:      	vpternlogd	zmm4, zmm22, zmm8, 0x16 # zmm4 = zmm4 ^ ((zmm4 & zmm22) | (zmm22 ^ zmm8))
    10c4:      	vpternlogd	zmm5, zmm8, zmm3, 0xe8 # zmm5 = (zmm5 | zmm8) & ((zmm5 & zmm8) | zmm3)
    10cb:      	vpternlogd	zmm5, zmm15, zmm4, 0x89 # zmm5 = ~(zmm15 ^ zmm4) & (zmm15 | ~zmm5)
    10d2:      	valignq	zmm4, zmm0, zmm23, 0x7  # zmm4 = zmm23[7],zmm0[0,1,2,3,4,5,6]
    10d9:      	vpternlogd	zmm5, zmm10, zmm3, 0xe0 # zmm5 = zmm5 & (zmm10 | zmm3)
    10e0:      	vmovdqu64	zmmword ptr [rdx + r8 - 0x40], zmm5
    10e8:      	vmovdqu64	zmm5, zmmword ptr [rcx + r8 + 0x40]
    10f0:      	vpshldq	zmm10, zmm0, zmm4, 0x1
    10f7:      	vmovdqa64	zmm4, zmm12
    10fd:      	vmovdqa64	zmm11, zmm10
    1103:      	valignq	zmm3, zmm5, zmm0, 0x1   # zmm3 = zmm0[1,2,3,4,5,6,7],zmm5[0]
    110a:      	vpshldq	zmm3, zmm3, zmm0, 0x3f
    1111:      	vpternlogd	zmm11, zmm0, zmm3, 0x96 # zmm11 = zmm11 ^ zmm0 ^ zmm3
    1118:      	vpternlogd	zmm10, zmm0, zmm3, 0xe8 # zmm10 = (zmm10 | zmm0) & ((zmm10 & zmm0) | zmm3)
    111f:      	vmovdqa64	zmm3, zmm13
    1125:      	vpternlogd	zmm3, zmm24, zmm11, 0x96 # zmm3 = zmm3 ^ zmm24 ^ zmm11
    112c:      	vpternlogd	zmm13, zmm24, zmm11, 0x7e # zmm13 = (zmm13 ^ zmm24) | (zmm13 ^ zmm11)
    1133:      	vpternlogd	zmm4, zmm21, zmm10, 0x16 # zmm4 = zmm4 ^ ((zmm4 & zmm21) | (zmm21 ^ zmm10))
    113a:      	vpternlogd	zmm12, zmm10, zmm3, 0xe8 # zmm12 = (zmm12 | zmm10) & ((zmm12 & zmm10) | zmm3)
    1141:      	vpternlogd	zmm12, zmm13, zmm4, 0x89 # zmm12 = ~(zmm13 ^ zmm4) & (zmm13 | ~zmm12)
    1148:      	vpternlogd	zmm12, zmm25, zmm3, 0xe0 # zmm12 = zmm12 & (zmm25 | zmm3)
    114f:      	vmovdqu64	zmmword ptr [rdx + r8], zmm12
    1156:      	add	r8, 0x400
    115d:      	cmp	r11, r9
    1160:      	jbe	0xd30 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0xd30>
    1166:      	mov	r8d, r11d
    1169:      	cmp	r11d, eax
    116c:      	jge	0x1435 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x1435>
    1172:      	mov	rax, r10
    1175:      	sub	rax, r8
    1178:      	shl	r8, 0x9
    117c:      	vmovdqu64	zmmword ptr [rsp + 0x140], zmm17
    1184:      	nop	word ptr cs:[rax + rax]
    1190:      	vmovdqa64	zmm5, zmm1
    1196:      	vmovdqa64	zmm17, zmm20
    119c:      	vmovdqu64	zmm1, zmmword ptr [rcx + r8 + 0x300]
    11a4:      	vmovdqu64	zmm20, zmmword ptr [rcx + r8 + 0x340]
    11ac:      	vmovdqa64	zmm2, zmm0
    11b2:      	vmovdqa64	zmm3, zmm23
    11b8:      	vmovdqa64	zmm12, zmm30
    11be:      	vmovdqa64	zmm13, zmm31
    11c4:      	vmovdqa64	zmm25, zmm6
    11ca:      	vmovdqa64	zmm15, zmm7
    11d0:      	vmovdqa64	zmm4, zmm8
    11d6:      	vmovdqa64	zmm16, zmm9
    11dc:      	vmovdqa64	zmm18, zmm10
    11e2:      	vmovdqa64	zmm19, zmm11
    11e8:      	valignq	zmm0, zmm1, zmmword ptr [rcx + r8 + 0x2c0], 0x7 # zmm0 = mem[7],zmm1[0,1,2,3,4,5,6]
    11f1:      	valignq	zmm23, zmm20, zmm1, 0x1 # zmm23 = zmm1[1,2,3,4,5,6,7],zmm20[0]
    11f8:      	vpshldq	zmm30, zmm1, zmm0, 0x1
    11ff:      	vpshldq	zmm0, zmm23, zmm1, 0x3f
    1206:      	vmovdqa64	zmm23, zmm27
    120c:      	vmovdqa64	zmm31, zmm30
    1212:      	vpternlogd	zmm31, zmm1, zmm0, 0x96 # zmm31 = zmm31 ^ zmm1 ^ zmm0
    1219:      	vpternlogd	zmm30, zmm1, zmm0, 0xe8 # zmm30 = (zmm30 | zmm1) & ((zmm30 & zmm1) | zmm0)
    1220:      	vmovdqa64	zmm0, zmm29
    1226:      	vpternlogd	zmm0, zmm13, zmm31, 0x96 # zmm0 = zmm0 ^ zmm13 ^ zmm31
    122d:      	vpternlogd	zmm29, zmm13, zmm31, 0x7e # zmm29 = (zmm29 ^ zmm13) | (zmm29 ^ zmm31)
    1234:      	vpternlogd	zmm23, zmm12, zmm30, 0x16 # zmm23 = zmm23 ^ ((zmm23 & zmm12) | (zmm12 ^ zmm30))
    123b:      	vpternlogd	zmm27, zmm30, zmm0, 0xe8 # zmm27 = (zmm27 | zmm30) & ((zmm27 & zmm30) | zmm0)
    1242:      	vpternlogd	zmm27, zmm29, zmm23, 0x89 # zmm27 = ~(zmm29 ^ zmm23) & (zmm29 | ~zmm27)
    1249:      	vmovdqu64	zmm23, zmmword ptr [rcx + r8 + 0x380]
    1251:      	vmovdqa64	zmm29, zmm13
    1257:      	vpternlogd	zmm27, zmm5, zmm0, 0xe0 # zmm27 = zmm27 & (zmm5 | zmm0)
    125e:      	valignq	zmm0, zmm20, zmm1, 0x7  # zmm0 = zmm1[7],zmm20[0,1,2,3,4,5,6]
    1265:      	vmovdqa64	zmm5, zmm14
    126b:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x100], zmm27
    1273:      	vmovdqa64	zmm27, zmm12
    1279:      	vpshldq	zmm6, zmm20, zmm0, 0x1
    1280:      	vmovdqa64	zmm7, zmm6
    1286:      	valignq	zmm0, zmm23, zmm20, 0x1 # zmm0 = zmm20[1,2,3,4,5,6,7],zmm23[0]
    128d:      	vpshldq	zmm0, zmm0, zmm20, 0x3f
    1294:      	vpternlogd	zmm7, zmm20, zmm0, 0x96 # zmm7 = zmm7 ^ zmm20 ^ zmm0
    129b:      	vpternlogd	zmm6, zmm20, zmm0, 0xe8 # zmm6 = (zmm6 | zmm20) & ((zmm6 & zmm20) | zmm0)
    12a2:      	vmovdqa64	zmm0, zmm28
    12a8:      	vpternlogd	zmm0, zmm15, zmm7, 0x96 # zmm0 = zmm0 ^ zmm15 ^ zmm7
    12af:      	vpternlogd	zmm28, zmm15, zmm7, 0x7e # zmm28 = (zmm28 ^ zmm15) | (zmm28 ^ zmm7)
    12b6:      	vpternlogd	zmm5, zmm25, zmm6, 0x16 # zmm5 = zmm5 ^ ((zmm5 & zmm25) | (zmm25 ^ zmm6))
    12bd:      	vpternlogd	zmm14, zmm6, zmm0, 0xe8 # zmm14 = (zmm14 | zmm6) & ((zmm14 & zmm6) | zmm0)
    12c4:      	vpternlogd	zmm14, zmm28, zmm5, 0x89 # zmm14 = ~(zmm28 ^ zmm5) & (zmm28 | ~zmm14)
    12cb:      	valignq	zmm5, zmm23, zmm20, 0x7 # zmm5 = zmm20[7],zmm23[0,1,2,3,4,5,6]
    12d2:      	vmovdqa64	zmm28, zmm15
    12d8:      	vpternlogd	zmm14, zmm17, zmm0, 0xe0 # zmm14 = zmm14 & (zmm17 | zmm0)
    12df:      	vmovdqu64	zmm0, zmmword ptr [rcx + r8 + 0x3c0]
    12e7:      	vmovdqa64	zmm17, zmm22
    12ed:      	vpshldq	zmm8, zmm23, zmm5, 0x1
    12f4:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x140], zmm14
    12fc:      	vmovdqa64	zmm14, zmm25
    1302:      	vmovdqa64	zmm9, zmm8
    1308:      	valignq	zmm5, zmm0, zmm23, 0x1  # zmm5 = zmm23[1,2,3,4,5,6,7],zmm0[0]
    130f:      	vpshldq	zmm5, zmm5, zmm23, 0x3f
    1316:      	vpternlogd	zmm9, zmm23, zmm5, 0x96 # zmm9 = zmm9 ^ zmm23 ^ zmm5
    131d:      	vpternlogd	zmm8, zmm23, zmm5, 0xe8 # zmm8 = (zmm8 | zmm23) & ((zmm8 & zmm23) | zmm5)
    1324:      	vmovdqa64	zmm5, zmm26
    132a:      	vpternlogd	zmm5, zmm16, zmm9, 0x96 # zmm5 = zmm5 ^ zmm16 ^ zmm9
    1331:      	vpternlogd	zmm26, zmm16, zmm9, 0x7e # zmm26 = (zmm26 ^ zmm16) | (zmm26 ^ zmm9)
    1338:      	vpternlogd	zmm17, zmm4, zmm8, 0x16 # zmm17 = zmm17 ^ ((zmm17 & zmm4) | (zmm4 ^ zmm8))
    133f:      	vpternlogd	zmm22, zmm8, zmm5, 0xe8 # zmm22 = (zmm22 | zmm8) & ((zmm22 & zmm8) | zmm5)
    1346:      	vpternlogd	zmm22, zmm26, zmm17, 0x89 # zmm22 = ~(zmm26 ^ zmm17) & (zmm26 | ~zmm22)
    134d:      	vmovdqu64	zmm17, zmmword ptr [rcx + r8 + 0x200]
    1355:      	vmovdqa64	zmm26, zmm16
    135b:      	vpternlogd	zmm22, zmm3, zmm5, 0xe0 # zmm22 = zmm22 & (zmm3 | zmm5)
    1362:      	valignq	zmm5, zmm0, zmm23, 0x7  # zmm5 = zmm23[7],zmm0[0,1,2,3,4,5,6]
    1369:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x180], zmm22
    1371:      	vmovdqa64	zmm22, zmm4
    1377:      	vpshldq	zmm10, zmm0, zmm5, 0x1
    137e:      	vmovdqa64	zmm5, zmm21
    1384:      	vmovdqa64	zmm11, zmm10
    138a:      	valignq	zmm3, zmm17, zmm0, 0x1  # zmm3 = zmm0[1,2,3,4,5,6,7],zmm17[0]
    1391:      	vpshldq	zmm3, zmm3, zmm0, 0x3f
    1398:      	vpternlogd	zmm11, zmm0, zmm3, 0x96 # zmm11 = zmm11 ^ zmm0 ^ zmm3
    139f:      	vpternlogd	zmm10, zmm0, zmm3, 0xe8 # zmm10 = (zmm10 | zmm0) & ((zmm10 & zmm0) | zmm3)
    13a6:      	vmovdqa64	zmm3, zmm24
    13ac:      	vpternlogd	zmm3, zmm19, zmm11, 0x96 # zmm3 = zmm3 ^ zmm19 ^ zmm11
    13b3:      	vpternlogd	zmm24, zmm19, zmm11, 0x7e # zmm24 = (zmm24 ^ zmm19) | (zmm24 ^ zmm11)
    13ba:      	vpternlogd	zmm5, zmm18, zmm10, 0x16 # zmm5 = zmm5 ^ ((zmm5 & zmm18) | (zmm18 ^ zmm10))
    13c1:      	vpternlogd	zmm21, zmm10, zmm3, 0xe8 # zmm21 = (zmm21 | zmm10) & ((zmm21 & zmm10) | zmm3)
    13c8:      	vpternlogd	zmm21, zmm24, zmm5, 0x89 # zmm21 = ~(zmm24 ^ zmm5) & (zmm24 | ~zmm21)
    13cf:      	vmovdqa64	zmm24, zmm19
    13d5:      	vpternlogd	zmm21, zmm2, zmm3, 0xe0 # zmm21 = zmm21 & (zmm2 | zmm3)
    13dc:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x1c0], zmm21
    13e4:      	add	r8, 0x200
    13eb:      	dec	rax
    13ee:      	vmovdqa64	zmm21, zmm18
    13f4:      	jne	0x1190 <??$kernel@$0baaa@$03$01@detail@zen4_life_max@@yaxpeibepeiaeh@z+0x1190>
    13fa:      	vmovdqu64	zmm17, zmmword ptr [rsp + 0x140]
    1402:      	mov	r8, r10
    1405:      	vmovdqa64	zmm29, zmm13
    140b:      	vmovdqa64	zmm27, zmm12
    1411:      	vmovdqa64	zmm28, zmm15
    1417:      	vmovdqa64	zmm14, zmm25
    141d:      	vmovdqa64	zmm26, zmm16
    1423:      	vmovdqa64	zmm22, zmm4
    1429:      	vmovdqa64	zmm24, zmm19
    142f:      	vmovdqa64	zmm21, zmm18
    1435:      	vmovdqu64	zmm3, zmmword ptr [rsp]
    143c:      	vmovdqu64	zmm4, zmmword ptr [rsp + 0x80]
    1444:      	vmovdqa64	zmm2, zmm29
    144a:      	shl	r8, 0x9
    144e:      	vpternlogd	zmm10, zmm21, zmm17, 0x16 # zmm10 = zmm10 ^ ((zmm10 & zmm21) | (zmm21 ^ zmm17))
    1455:      	vmovaps	xmm12, xmmword ptr [rsp + 0x3e0]
    145e:      	vmovaps	xmm13, xmmword ptr [rsp + 0x3f0]
    1467:      	vmovaps	xmm15, xmmword ptr [rsp + 0x410]
    1470:      	vpternlogd	zmm2, zmm31, zmm3, 0x96 # zmm2 = zmm2 ^ zmm31 ^ zmm3
    1477:      	vpternlogd	zmm29, zmm31, zmm3, 0x7e # zmm29 = (zmm29 ^ zmm31) | (zmm29 ^ zmm3)
    147e:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x40]
    1486:      	vpternlogd	zmm30, zmm27, zmm4, 0x16 # zmm30 = zmm30 ^ ((zmm30 & zmm27) | (zmm27 ^ zmm4))
    148d:      	vpternlogd	zmm27, zmm4, zmm2, 0xe8 # zmm27 = (zmm27 | zmm4) & ((zmm27 & zmm4) | zmm2)
    1494:      	vmovdqu64	zmm4, zmmword ptr [rsp + 0x100]
    149c:      	vpternlogd	zmm27, zmm29, zmm30, 0x89 # zmm27 = ~(zmm29 ^ zmm30) & (zmm29 | ~zmm27)
    14a3:      	vpternlogd	zmm27, zmm1, zmm2, 0xe0 # zmm27 = zmm27 & (zmm1 | zmm2)
    14aa:      	vmovdqa64	zmm1, zmm28
    14b0:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x100], zmm27
    14b8:      	vpternlogd	zmm1, zmm7, zmm3, 0x96 # zmm1 = zmm1 ^ zmm7 ^ zmm3
    14bf:      	vpternlogd	zmm28, zmm7, zmm3, 0x7e # zmm28 = (zmm28 ^ zmm7) | (zmm28 ^ zmm3)
    14c6:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0xc0]
    14ce:      	vmovaps	xmm7, xmmword ptr [rsp + 0x390]
    14d7:      	vpternlogd	zmm6, zmm14, zmm4, 0x16 # zmm6 = zmm6 ^ ((zmm6 & zmm14) | (zmm14 ^ zmm4))
    14de:      	vpternlogd	zmm14, zmm4, zmm1, 0xe8 # zmm14 = (zmm14 | zmm4) & ((zmm14 & zmm4) | zmm1)
    14e5:      	vmovdqu64	zmm4, zmmword ptr [rsp + 0x1c0]
    14ed:      	vpternlogd	zmm14, zmm28, zmm6, 0x89 # zmm14 = ~(zmm28 ^ zmm6) & (zmm28 | ~zmm14)
    14f4:      	vmovaps	xmm6, xmmword ptr [rsp + 0x380]
    14fd:      	vpternlogd	zmm14, zmm20, zmm1, 0xe0 # zmm14 = zmm14 & (zmm20 | zmm1)
    1504:      	vmovdqa64	zmm1, zmm26
    150a:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x140], zmm14
    1512:      	vmovaps	xmm14, xmmword ptr [rsp + 0x400]
    151b:      	vpternlogd	zmm1, zmm9, zmm3, 0x96 # zmm1 = zmm1 ^ zmm9 ^ zmm3
    1522:      	vpternlogd	zmm26, zmm9, zmm3, 0x7e # zmm26 = (zmm26 ^ zmm9) | (zmm26 ^ zmm3)
    1529:      	vmovdqu64	zmm3, zmmword ptr [rsp + 0x180]
    1531:      	vmovaps	xmm9, xmmword ptr [rsp + 0x3b0]
    153a:      	vpternlogd	zmm8, zmm22, zmm4, 0x16 # zmm8 = zmm8 ^ ((zmm8 & zmm22) | (zmm22 ^ zmm4))
    1541:      	vpternlogd	zmm22, zmm4, zmm1, 0xe8 # zmm22 = (zmm22 | zmm4) & ((zmm22 & zmm4) | zmm1)
    1548:      	vpternlogd	zmm22, zmm26, zmm8, 0x89 # zmm22 = ~(zmm26 ^ zmm8) & (zmm26 | ~zmm22)
    154f:      	vmovaps	xmm8, xmmword ptr [rsp + 0x3a0]
    1558:      	vpternlogd	zmm22, zmm23, zmm1, 0xe0 # zmm22 = zmm22 & (zmm23 | zmm1)
    155f:      	vmovdqa64	zmm1, zmm24
    1565:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x180], zmm22
    156d:      	vpternlogd	zmm1, zmm11, zmm3, 0x96 # zmm1 = zmm1 ^ zmm11 ^ zmm3
    1574:      	vpternlogd	zmm24, zmm11, zmm3, 0x7e # zmm24 = (zmm24 ^ zmm11) | (zmm24 ^ zmm3)
    157b:      	vmovaps	xmm11, xmmword ptr [rsp + 0x3d0]
    1584:      	vpternlogd	zmm21, zmm17, zmm1, 0xe8 # zmm21 = (zmm21 | zmm17) & ((zmm21 & zmm17) | zmm1)
    158b:      	vpternlogd	zmm21, zmm24, zmm10, 0x89 # zmm21 = ~(zmm24 ^ zmm10) & (zmm24 | ~zmm21)
    1592:      	vmovaps	xmm10, xmmword ptr [rsp + 0x3c0]
    159b:      	vpternlogd	zmm21, zmm0, zmm1, 0xe0 # zmm21 = zmm21 & (zmm0 | zmm1)
    15a2:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x1c0], zmm21
    15aa:      	add	rsp, 0x428
    15b1:      	pop	rdi
    15b2:      	pop	rsi
    15b3:      	vzeroupper
    15b6:      	ret

disassembly of section .text:

0000000000000000 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z>:
       0:      	push	rsi
       1:      	push	rdi
       2:      	push	rbx
       3:      	vmovdqu64	zmm1, zmmword ptr [rcx + 0x3ffc0]
       d:      	vmovdqu64	zmm2, zmmword ptr [rcx + 0xfc0]
      14:      	vmovdqu64	zmm0, zmmword ptr [rcx + 0x1fc0]
      1b:      	vmovdqu64	zmm18, zmmword ptr [rcx + 0x1000]
      22:      	mov	rax, -0x3
      29:      	xor	r8d, r8d
      2c:      	valignq	zmm3, zmm1, zmm1, 0x7   # zmm3 = zmm1[7,0,1,2,3,4,5,6]
      33:      	vmovdqa64	zmm4, zmm3
      39:      	vpternlogd	zmm4, zmm2, zmm0, 0x96 # zmm4 = zmm4 ^ zmm2 ^ zmm0
      40:      	vpternlogd	zmm3, zmm2, zmm0, 0xe8 # zmm3 = (zmm3 | zmm2) & ((zmm3 & zmm2) | zmm0)
      47:      	vmovdqu64	zmm0, zmmword ptr [rcx + 0x3f000]
      51:      	vprolq	zmm5, zmm4, 0x1
      58:      	vprolq	zmm4, zmm3, 0x1
      5f:      	vmovdqu64	zmm3, zmmword ptr [rcx]
      65:      	valignq	zmm16, zmm0, zmm0, 0x7  # zmm16 = zmm0[7,0,1,2,3,4,5,6]
      6c:      	vmovdqa64	zmm20, zmm3
      72:      	vmovdqa64	zmm17, zmm16
      78:      	vpternlogd	zmm17, zmm3, zmm18, 0x96 # zmm17 = zmm17 ^ zmm3 ^ zmm18
      7f:      	vpternlogd	zmm16, zmm3, zmm18, 0xe8 # zmm16 = (zmm16 | zmm3) & ((zmm16 & zmm3) | zmm18)
      86:      	vmovdqa64	zmm19, zmm17
      8c:      	vmovdqa64	zmm18, zmm16
      92:      	nop	word ptr cs:[rax + rax]
      a0:      	vmovdqu64	zmm21, zmmword ptr [rcx + r8 + 0x3f040]
      ab:      	vmovdqu64	zmm22, zmmword ptr [rcx + r8 + 0x40]
      b3:      	vmovdqu64	zmm23, zmmword ptr [rcx + r8 + 0x1040]
      bb:      	vmovdqa64	zmm25, zmm4
      c1:      	add	rax, 0x3
      c5:      	valignq	zmm21, zmm21, zmm21, 0x7 # zmm21 = zmm21[7,0,1,2,3,4,5,6]
      cc:      	vmovdqa64	zmm24, zmm21
      d2:      	vpternlogd	zmm24, zmm22, zmm23, 0x96 # zmm24 = zmm24 ^ zmm22 ^ zmm23
      d9:      	vpternlogd	zmm21, zmm22, zmm23, 0xe8 # zmm21 = (zmm21 | zmm22) & ((zmm21 & zmm22) | zmm23)
      e0:      	vmovdqa64	zmm23, zmm5
      e6:      	vpternlogd	zmm23, zmm19, zmm24, 0x96 # zmm23 = zmm23 ^ zmm19 ^ zmm24
      ed:      	vpternlogd	zmm5, zmm19, zmm24, 0x7e # zmm5 = (zmm5 ^ zmm19) | (zmm5 ^ zmm24)
      f4:      	vpternlogd	zmm25, zmm18, zmm21, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm18) | (zmm18 ^ zmm21))
      fb:      	vpternlogd	zmm4, zmm21, zmm23, 0xe8 # zmm4 = (zmm4 | zmm21) & ((zmm4 & zmm21) | zmm23)
     102:      	vpternlogd	zmm4, zmm5, zmm25, 0x89 # zmm4 = ~(zmm5 ^ zmm25) & (zmm5 | ~zmm4)
     109:      	vmovdqa64	zmm25, zmm18
     10f:      	vpternlogd	zmm4, zmm20, zmm23, 0xe0 # zmm4 = zmm4 & (zmm20 | zmm23)
     116:      	vmovdqu64	zmm23, zmmword ptr [rcx + r8 + 0x80]
     11e:      	vmovdqu64	zmm20, zmmword ptr [rcx + r8 + 0x1080]
     126:      	vmovdqu64	zmmword ptr [rdx + r8], zmm4
     12d:      	vmovdqu64	zmm4, zmmword ptr [rcx + r8 + 0x3f080]
     138:      	valignq	zmm4, zmm4, zmm4, 0x7   # zmm4 = zmm4[7,0,1,2,3,4,5,6]
     13f:      	vmovdqa64	zmm5, zmm4
     145:      	vpternlogd	zmm5, zmm23, zmm20, 0x96 # zmm5 = zmm5 ^ zmm23 ^ zmm20
     14c:      	vpternlogd	zmm4, zmm23, zmm20, 0xe8 # zmm4 = (zmm4 | zmm23) & ((zmm4 & zmm23) | zmm20)
     153:      	vmovdqa64	zmm20, zmm19
     159:      	vpternlogd	zmm20, zmm24, zmm5, 0x96 # zmm20 = zmm20 ^ zmm24 ^ zmm5
     160:      	vpternlogd	zmm19, zmm24, zmm5, 0x7e # zmm19 = (zmm19 ^ zmm24) | (zmm19 ^ zmm5)
     167:      	vpternlogd	zmm25, zmm21, zmm4, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm21) | (zmm21 ^ zmm4))
     16e:      	vpternlogd	zmm18, zmm4, zmm20, 0xe8 # zmm18 = (zmm18 | zmm4) & ((zmm18 & zmm4) | zmm20)
     175:      	vpternlogd	zmm18, zmm19, zmm25, 0x89 # zmm18 = ~(zmm19 ^ zmm25) & (zmm19 | ~zmm18)
     17c:      	vmovdqa64	zmm25, zmm21
     182:      	vpternlogd	zmm18, zmm22, zmm20, 0xe0 # zmm18 = zmm18 & (zmm22 | zmm20)
     189:      	vmovdqu64	zmm20, zmmword ptr [rcx + r8 + 0xc0]
     191:      	vmovdqu64	zmm22, zmmword ptr [rcx + r8 + 0x10c0]
     199:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x40], zmm18
     1a1:      	vmovdqu64	zmm18, zmmword ptr [rcx + r8 + 0x3f0c0]
     1ac:      	valignq	zmm18, zmm18, zmm18, 0x7 # zmm18 = zmm18[7,0,1,2,3,4,5,6]
     1b3:      	vmovdqa64	zmm19, zmm18
     1b9:      	vpternlogd	zmm19, zmm20, zmm22, 0x96 # zmm19 = zmm19 ^ zmm20 ^ zmm22
     1c0:      	vpternlogd	zmm18, zmm20, zmm22, 0xe8 # zmm18 = (zmm18 | zmm20) & ((zmm18 & zmm20) | zmm22)
     1c7:      	vmovdqa64	zmm22, zmm24
     1cd:      	vpternlogd	zmm22, zmm5, zmm19, 0x96 # zmm22 = zmm22 ^ zmm5 ^ zmm19
     1d4:      	vpternlogd	zmm24, zmm5, zmm19, 0x7e # zmm24 = (zmm24 ^ zmm5) | (zmm24 ^ zmm19)
     1db:      	vpternlogd	zmm25, zmm4, zmm18, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm4) | (zmm4 ^ zmm18))
     1e2:      	vpternlogd	zmm21, zmm18, zmm22, 0xe8 # zmm21 = (zmm21 | zmm18) & ((zmm21 & zmm18) | zmm22)
     1e9:      	vpternlogd	zmm21, zmm24, zmm25, 0x89 # zmm21 = ~(zmm24 ^ zmm25) & (zmm24 | ~zmm21)
     1f0:      	vpternlogd	zmm21, zmm23, zmm22, 0xe0 # zmm21 = zmm21 & (zmm23 | zmm22)
     1f7:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x80], zmm21
     1ff:      	add	r8, 0xc0
     206:      	cmp	rax, 0x3c
     20a:      	jb	0xa0 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0xa0>
     210:      	vprolq	zmm17, zmm17, 0x3f
     217:      	vprolq	zmm16, zmm16, 0x3f
     21e:      	vmovdqa64	zmm21, zmm5
     224:      	lea	rax, [rcx + 0x40]
     228:      	mov	r8d, 0x1
     22e:      	mov	r9, rdx
     231:      	vpternlogd	zmm21, zmm19, zmm17, 0x96 # zmm21 = zmm21 ^ zmm19 ^ zmm17
     238:      	vpternlogd	zmm18, zmm4, zmm16, 0x16 # zmm18 = zmm18 ^ ((zmm18 & zmm4) | (zmm4 ^ zmm16))
     23f:      	vpternlogd	zmm5, zmm19, zmm17, 0x7e # zmm5 = (zmm5 ^ zmm19) | (zmm5 ^ zmm17)
     246:      	vpternlogd	zmm4, zmm16, zmm21, 0xe8 # zmm4 = (zmm4 | zmm16) & ((zmm4 & zmm16) | zmm21)
     24d:      	vpternlogd	zmm4, zmm5, zmm18, 0x89 # zmm4 = ~(zmm5 ^ zmm18) & (zmm5 | ~zmm4)
     254:      	vpternlogd	zmm20, zmm21, zmm4, 0xa8 # zmm20 = zmm4 & (zmm20 | zmm21)
     25b:      	vmovdqu64	zmmword ptr [rdx + 0xfc0], zmm20
     262:      	jmp	0x2d0 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x2d0>
     264:      	nop	word ptr cs:[rax + rax]
     270:      	vprolq	zmm5, zmm5, 0x3f
     277:      	vprolq	zmm4, zmm4, 0x3f
     27e:      	vmovdqa64	zmm20, zmm17
     284:      	inc	r8
     287:      	add	r9, 0x1000
     28e:      	add	rax, 0x1000
     294:      	vpternlogd	zmm20, zmm19, zmm5, 0x96 # zmm20 = zmm20 ^ zmm19 ^ zmm5
     29b:      	vpternlogd	zmm18, zmm16, zmm4, 0x16 # zmm18 = zmm18 ^ ((zmm18 & zmm16) | (zmm16 ^ zmm4))
     2a2:      	vpternlogd	zmm17, zmm19, zmm5, 0x7e # zmm17 = (zmm17 ^ zmm19) | (zmm17 ^ zmm5)
     2a9:      	vpternlogd	zmm16, zmm4, zmm20, 0xe8 # zmm16 = (zmm16 | zmm4) & ((zmm16 & zmm4) | zmm20)
     2b0:      	vpternlogd	zmm16, zmm17, zmm18, 0x89 # zmm16 = ~(zmm17 ^ zmm18) & (zmm17 | ~zmm16)
     2b7:      	vpternlogd	zmm22, zmm20, zmm16, 0xa8 # zmm22 = zmm16 & (zmm22 | zmm20)
     2be:      	vmovdqu64	zmmword ptr [rdx + r10 + 0xfc0], zmm22
     2c6:      	cmp	r8, 0x3f
     2ca:      	je	0x707 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x707>
     2d0:      	mov	r10, r8
     2d3:      	shl	r10, 0xc
     2d7:      	mov	r11, rax
     2da:      	mov	rsi, r9
     2dd:      	xor	edi, edi
     2df:      	vmovdqu64	zmm4, zmmword ptr [rcx + r10 - 0x40]
     2e7:      	vmovdqu64	zmm5, zmmword ptr [rcx + r10 + 0xfc0]
     2ef:      	vmovdqu64	zmm16, zmmword ptr [rcx + r10 + 0x1fc0]
     2f7:      	vmovdqu64	zmm20, zmmword ptr [rcx + r10]
     2fe:      	vmovdqu64	zmm18, zmmword ptr [rcx + r10 + 0x1000]
     306:      	vmovdqa64	zmm17, zmm4
     30c:      	vpternlogd	zmm4, zmm5, zmm16, 0xe8 # zmm4 = (zmm4 | zmm5) & ((zmm4 & zmm5) | zmm16)
     313:      	vpternlogd	zmm17, zmm5, zmm16, 0x96 # zmm17 = zmm17 ^ zmm5 ^ zmm16
     31a:      	vprolq	zmm16, zmm4, 0x1
     321:      	vmovdqu64	zmm4, zmmword ptr [rcx + r10 - 0x1000]
     329:      	vprolq	zmm17, zmm17, 0x1
     330:      	vmovdqa64	zmm5, zmm4
     336:      	vpternlogd	zmm5, zmm20, zmm18, 0x96 # zmm5 = zmm5 ^ zmm20 ^ zmm18
     33d:      	vpternlogd	zmm4, zmm20, zmm18, 0xe8 # zmm4 = (zmm4 | zmm20) & ((zmm4 & zmm20) | zmm18)
     344:      	vmovdqa64	zmm18, zmm4
     34a:      	vmovdqa64	zmm19, zmm5
     350:      	jmp	0x382 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x382>
     352:      	nop	word ptr cs:[rax + rax]
     360:      	add	rsi, 0x240
     367:      	add	r11, 0x240
     36e:      	vmovdqa64	zmm20, zmm22
     374:      	cmp	rdi, 0x36
     378:      	lea	rdi, [rdi + 0x9]
     37c:      	jae	0x270 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x270>
     382:      	mov	ebx, 0x1000
     387:      	vmovdqa64	zmm21, zmm16
     38d:      	vmovdqa64	zmm23, zmm17
     393:      	vmovdqa64	zmm16, zmm18
     399:      	vmovdqa64	zmm17, zmm19
     39f:      	nop
     3a0:      	vmovdqu64	zmm18, zmmword ptr [r11 + rbx - 0x1000]
     3a8:      	vmovdqu64	zmm22, zmmword ptr [r11 + rbx]
     3af:      	vmovdqu64	zmm24, zmmword ptr [r11 + rbx + 0x1000]
     3b7:      	vmovdqa64	zmm25, zmm21
     3bd:      	vmovdqa64	zmm19, zmm18
     3c3:      	vpternlogd	zmm19, zmm22, zmm24, 0x96 # zmm19 = zmm19 ^ zmm22 ^ zmm24
     3ca:      	vpternlogd	zmm18, zmm22, zmm24, 0xe8 # zmm18 = (zmm18 | zmm22) & ((zmm18 & zmm22) | zmm24)
     3d1:      	vmovdqa64	zmm24, zmm23
     3d7:      	vpternlogd	zmm24, zmm17, zmm19, 0x96 # zmm24 = zmm24 ^ zmm17 ^ zmm19
     3de:      	vpternlogd	zmm23, zmm17, zmm19, 0x7e # zmm23 = (zmm23 ^ zmm17) | (zmm23 ^ zmm19)
     3e5:      	vpternlogd	zmm25, zmm16, zmm18, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm16) | (zmm16 ^ zmm18))
     3ec:      	vpternlogd	zmm21, zmm18, zmm24, 0xe8 # zmm21 = (zmm21 | zmm18) & ((zmm21 & zmm18) | zmm24)
     3f3:      	vpternlogd	zmm21, zmm23, zmm25, 0x89 # zmm21 = ~(zmm23 ^ zmm25) & (zmm23 | ~zmm21)
     3fa:      	vpternlogd	zmm21, zmm20, zmm24, 0xe0 # zmm21 = zmm21 & (zmm20 | zmm24)
     401:      	vmovdqu64	zmmword ptr [rsi + rbx], zmm21
     408:      	cmp	rbx, 0x1200
     40f:      	je	0x360 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x360>
     415:      	vmovdqu64	zmm20, zmmword ptr [r11 + rbx - 0xfc0]
     41d:      	vmovdqu64	zmm21, zmmword ptr [r11 + rbx + 0x1040]
     425:      	vmovdqu64	zmm23, zmmword ptr [r11 + rbx + 0x40]
     42d:      	vmovdqa64	zmm25, zmm16
     433:      	vmovdqa64	zmm24, zmm20
     439:      	vpternlogd	zmm24, zmm23, zmm21, 0x96 # zmm24 = zmm24 ^ zmm23 ^ zmm21
     440:      	vpternlogd	zmm20, zmm23, zmm21, 0xe8 # zmm20 = (zmm20 | zmm23) & ((zmm20 & zmm23) | zmm21)
     447:      	vmovdqa64	zmm21, zmm17
     44d:      	vpternlogd	zmm21, zmm19, zmm24, 0x96 # zmm21 = zmm21 ^ zmm19 ^ zmm24
     454:      	vpternlogd	zmm17, zmm19, zmm24, 0x7e # zmm17 = (zmm17 ^ zmm19) | (zmm17 ^ zmm24)
     45b:      	vpternlogd	zmm25, zmm18, zmm20, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm18) | (zmm18 ^ zmm20))
     462:      	vpternlogd	zmm16, zmm20, zmm21, 0xe8 # zmm16 = (zmm16 | zmm20) & ((zmm16 & zmm20) | zmm21)
     469:      	vpternlogd	zmm16, zmm17, zmm25, 0x89 # zmm16 = ~(zmm17 ^ zmm25) & (zmm17 | ~zmm16)
     470:      	vmovdqu64	zmm17, zmmword ptr [r11 + rbx + 0x1080]
     478:      	vmovdqa64	zmm25, zmm18
     47e:      	vpternlogd	zmm22, zmm21, zmm16, 0xa8 # zmm22 = zmm16 & (zmm22 | zmm21)
     485:      	vmovdqu64	zmm16, zmmword ptr [r11 + rbx - 0xf80]
     48d:      	vmovdqu64	zmm21, zmmword ptr [r11 + rbx + 0x80]
     495:      	vmovdqu64	zmmword ptr [rsi + rbx + 0x40], zmm22
     49d:      	vmovdqa64	zmm22, zmm16
     4a3:      	vpternlogd	zmm22, zmm21, zmm17, 0x96 # zmm22 = zmm22 ^ zmm21 ^ zmm17
     4aa:      	vpternlogd	zmm16, zmm21, zmm17, 0xe8 # zmm16 = (zmm16 | zmm21) & ((zmm16 & zmm21) | zmm17)
     4b1:      	vmovdqa64	zmm17, zmm19
     4b7:      	vpternlogd	zmm17, zmm24, zmm22, 0x96 # zmm17 = zmm17 ^ zmm24 ^ zmm22
     4be:      	vpternlogd	zmm19, zmm24, zmm22, 0x7e # zmm19 = (zmm19 ^ zmm24) | (zmm19 ^ zmm22)
     4c5:      	vpternlogd	zmm25, zmm20, zmm16, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm20) | (zmm20 ^ zmm16))
     4cc:      	vpternlogd	zmm18, zmm16, zmm17, 0xe8 # zmm18 = (zmm18 | zmm16) & ((zmm18 & zmm16) | zmm17)
     4d3:      	vpternlogd	zmm18, zmm19, zmm25, 0x89 # zmm18 = ~(zmm19 ^ zmm25) & (zmm19 | ~zmm18)
     4da:      	vmovdqu64	zmm25, zmmword ptr [r11 + rbx + 0x10c0]
     4e2:      	vmovdqu64	zmm19, zmmword ptr [r11 + rbx + 0xc0]
     4ea:      	vpternlogd	zmm18, zmm23, zmm17, 0xe0 # zmm18 = zmm18 & (zmm23 | zmm17)
     4f1:      	vmovdqu64	zmm17, zmmword ptr [r11 + rbx - 0xf40]
     4f9:      	vmovdqu64	zmmword ptr [rsi + rbx + 0x80], zmm18
     501:      	vmovdqa64	zmm18, zmm24
     507:      	vmovdqa64	zmm23, zmm17
     50d:      	vpternlogd	zmm23, zmm19, zmm25, 0x96 # zmm23 = zmm23 ^ zmm19 ^ zmm25
     514:      	vpternlogd	zmm17, zmm19, zmm25, 0xe8 # zmm17 = (zmm17 | zmm19) & ((zmm17 & zmm19) | zmm25)
     51b:      	vmovdqa64	zmm25, zmm20
     521:      	vpternlogd	zmm18, zmm22, zmm23, 0x96 # zmm18 = zmm18 ^ zmm22 ^ zmm23
     528:      	vpternlogd	zmm24, zmm22, zmm23, 0x7e # zmm24 = (zmm24 ^ zmm22) | (zmm24 ^ zmm23)
     52f:      	vpternlogd	zmm25, zmm16, zmm17, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm16) | (zmm16 ^ zmm17))
     536:      	vpternlogd	zmm20, zmm17, zmm18, 0xe8 # zmm20 = (zmm20 | zmm17) & ((zmm20 & zmm17) | zmm18)
     53d:      	vpternlogd	zmm20, zmm24, zmm25, 0x89 # zmm20 = ~(zmm24 ^ zmm25) & (zmm24 | ~zmm20)
     544:      	vmovdqu64	zmm25, zmmword ptr [r11 + rbx + 0x1100]
     54c:      	vpternlogd	zmm20, zmm21, zmm18, 0xe0 # zmm20 = zmm20 & (zmm21 | zmm18)
     553:      	vmovdqu64	zmm18, zmmword ptr [r11 + rbx - 0xf00]
     55b:      	vmovdqu64	zmm21, zmmword ptr [r11 + rbx + 0x100]
     563:      	vmovdqu64	zmmword ptr [rsi + rbx + 0xc0], zmm20
     56b:      	vmovdqa64	zmm20, zmm22
     571:      	vmovdqa64	zmm24, zmm18
     577:      	vpternlogd	zmm24, zmm21, zmm25, 0x96 # zmm24 = zmm24 ^ zmm21 ^ zmm25
     57e:      	vpternlogd	zmm18, zmm21, zmm25, 0xe8 # zmm18 = (zmm18 | zmm21) & ((zmm18 & zmm21) | zmm25)
     585:      	vmovdqa64	zmm25, zmm16
     58b:      	vpternlogd	zmm20, zmm23, zmm24, 0x96 # zmm20 = zmm20 ^ zmm23 ^ zmm24
     592:      	vpternlogd	zmm22, zmm23, zmm24, 0x7e # zmm22 = (zmm22 ^ zmm23) | (zmm22 ^ zmm24)
     599:      	vpternlogd	zmm25, zmm17, zmm18, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm17) | (zmm17 ^ zmm18))
     5a0:      	vpternlogd	zmm16, zmm18, zmm20, 0xe8 # zmm16 = (zmm16 | zmm18) & ((zmm16 & zmm18) | zmm20)
     5a7:      	vpternlogd	zmm16, zmm22, zmm25, 0x89 # zmm16 = ~(zmm22 ^ zmm25) & (zmm22 | ~zmm16)
     5ae:      	vmovdqa64	zmm25, zmm17
     5b4:      	vpternlogd	zmm16, zmm19, zmm20, 0xe0 # zmm16 = zmm16 & (zmm19 | zmm20)
     5bb:      	vmovdqu64	zmm19, zmmword ptr [r11 + rbx - 0xec0]
     5c3:      	vmovdqu64	zmm20, zmmword ptr [r11 + rbx + 0x140]
     5cb:      	vmovdqu64	zmmword ptr [rsi + rbx + 0x100], zmm16
     5d3:      	vmovdqu64	zmm16, zmmword ptr [r11 + rbx + 0x1140]
     5db:      	vmovdqa64	zmm22, zmm19
     5e1:      	vpternlogd	zmm22, zmm20, zmm16, 0x96 # zmm22 = zmm22 ^ zmm20 ^ zmm16
     5e8:      	vpternlogd	zmm19, zmm20, zmm16, 0xe8 # zmm19 = (zmm19 | zmm20) & ((zmm19 & zmm20) | zmm16)
     5ef:      	vmovdqa64	zmm16, zmm23
     5f5:      	vpternlogd	zmm16, zmm24, zmm22, 0x96 # zmm16 = zmm16 ^ zmm24 ^ zmm22
     5fc:      	vpternlogd	zmm23, zmm24, zmm22, 0x7e # zmm23 = (zmm23 ^ zmm24) | (zmm23 ^ zmm22)
     603:      	vpternlogd	zmm25, zmm18, zmm19, 0x16 # zmm25 = zmm25 ^ ((zmm25 & zmm18) | (zmm18 ^ zmm19))
     60a:      	vpternlogd	zmm17, zmm19, zmm16, 0xe8 # zmm17 = (zmm17 | zmm19) & ((zmm17 & zmm19) | zmm16)
     611:      	vpternlogd	zmm17, zmm23, zmm25, 0x89 # zmm17 = ~(zmm23 ^ zmm25) & (zmm23 | ~zmm17)
     618:      	vmovdqu64	zmm25, zmmword ptr [r11 + rbx + 0x180]
     620:      	vpternlogd	zmm17, zmm21, zmm16, 0xe0 # zmm17 = zmm17 & (zmm21 | zmm16)
     627:      	vmovdqu64	zmm21, zmmword ptr [r11 + rbx - 0xe80]
     62f:      	vmovdqu64	zmm16, zmmword ptr [r11 + rbx + 0x1180]
     637:      	vmovdqu64	zmmword ptr [rsi + rbx + 0x140], zmm17
     63f:      	vmovdqa64	zmm17, zmm18
     645:      	vmovdqa64	zmm23, zmm21
     64b:      	vpternlogd	zmm23, zmm25, zmm16, 0x96 # zmm23 = zmm23 ^ zmm25 ^ zmm16
     652:      	vpternlogd	zmm21, zmm25, zmm16, 0xe8 # zmm21 = (zmm21 | zmm25) & ((zmm21 & zmm25) | zmm16)
     659:      	vmovdqa64	zmm16, zmm24
     65f:      	vpternlogd	zmm16, zmm22, zmm23, 0x96 # zmm16 = zmm16 ^ zmm22 ^ zmm23
     666:      	vpternlogd	zmm24, zmm22, zmm23, 0x7e # zmm24 = (zmm24 ^ zmm22) | (zmm24 ^ zmm23)
     66d:      	vpternlogd	zmm17, zmm19, zmm21, 0x16 # zmm17 = zmm17 ^ ((zmm17 & zmm19) | (zmm19 ^ zmm21))
     674:      	vpternlogd	zmm18, zmm21, zmm16, 0xe8 # zmm18 = (zmm18 | zmm21) & ((zmm18 & zmm21) | zmm16)
     67b:      	vpternlogd	zmm18, zmm24, zmm17, 0x89 # zmm18 = ~(zmm24 ^ zmm17) & (zmm24 | ~zmm18)
     682:      	vmovdqu64	zmm24, zmmword ptr [r11 + rbx + 0x11c0]
     68a:      	vpternlogd	zmm18, zmm20, zmm16, 0xe0 # zmm18 = zmm18 & (zmm20 | zmm16)
     691:      	vmovdqu64	zmm16, zmmword ptr [r11 + rbx - 0xe40]
     699:      	vmovdqu64	zmm20, zmmword ptr [r11 + rbx + 0x1c0]
     6a1:      	vmovdqu64	zmmword ptr [rsi + rbx + 0x180], zmm18
     6a9:      	vmovdqa64	zmm18, zmm22
     6af:      	vmovdqa64	zmm17, zmm16
     6b5:      	vpternlogd	zmm17, zmm20, zmm24, 0x96 # zmm17 = zmm17 ^ zmm20 ^ zmm24
     6bc:      	vpternlogd	zmm16, zmm20, zmm24, 0xe8 # zmm16 = (zmm16 | zmm20) & ((zmm16 & zmm20) | zmm24)
     6c3:      	vmovdqa64	zmm24, zmm19
     6c9:      	vpternlogd	zmm18, zmm23, zmm17, 0x96 # zmm18 = zmm18 ^ zmm23 ^ zmm17
     6d0:      	vpternlogd	zmm22, zmm23, zmm17, 0x7e # zmm22 = (zmm22 ^ zmm23) | (zmm22 ^ zmm17)
     6d7:      	vpternlogd	zmm24, zmm21, zmm16, 0x16 # zmm24 = zmm24 ^ ((zmm24 & zmm21) | (zmm21 ^ zmm16))
     6de:      	vpternlogd	zmm19, zmm16, zmm18, 0xe8 # zmm19 = (zmm19 | zmm16) & ((zmm19 & zmm16) | zmm18)
     6e5:      	vpternlogd	zmm19, zmm22, zmm24, 0x89 # zmm19 = ~(zmm22 ^ zmm24) & (zmm22 | ~zmm19)
     6ec:      	vpternlogd	zmm19, zmm25, zmm18, 0xe0 # zmm19 = zmm19 & (zmm25 | zmm18)
     6f3:      	vmovdqu64	zmmword ptr [rsi + rbx + 0x1c0], zmm19
     6fb:      	add	rbx, 0x200
     702:      	jmp	0x3a0 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x3a0>
     707:      	vmovdqu64	zmm4, zmmword ptr [rcx + 0x3efc0]
     711:      	valignq	zmm2, zmm2, zmm2, 0x1   # zmm2 = zmm2[1,2,3,4,5,6,7,0]
     718:      	mov	rax, -0x3
     71f:      	xor	r8d, r8d
     722:      	vmovdqa64	zmm5, zmm4
     728:      	vpternlogd	zmm4, zmm1, zmm2, 0xe8 # zmm4 = (zmm4 | zmm1) & ((zmm4 & zmm1) | zmm2)
     72f:      	vpternlogd	zmm5, zmm1, zmm2, 0x96 # zmm5 = zmm5 ^ zmm1 ^ zmm2
     736:      	vprolq	zmm1, zmm4, 0x1
     73d:      	vmovdqu64	zmm4, zmmword ptr [rcx + 0x3e000]
     747:      	vprolq	zmm2, zmm5, 0x1
     74e:      	valignq	zmm5, zmm3, zmm3, 0x1   # zmm5 = zmm3[1,2,3,4,5,6,7,0]
     755:      	vmovdqa64	zmm3, zmm4
     75b:      	vpternlogd	zmm3, zmm0, zmm5, 0x96 # zmm3 = zmm3 ^ zmm0 ^ zmm5
     762:      	vpternlogd	zmm4, zmm0, zmm5, 0xe8 # zmm4 = (zmm4 | zmm0) & ((zmm4 & zmm0) | zmm5)
     769:      	vmovdqa64	zmm16, zmm3
     76f:      	vmovdqa64	zmm5, zmm4
     775:      	nop	word ptr cs:[rax + rax]
     780:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 + 0x40]
     788:      	vmovdqu64	zmm17, zmmword ptr [rcx + r8 + 0x3e040]
     793:      	vmovdqu64	zmm18, zmmword ptr [rcx + r8 + 0x3f040]
     79e:      	vmovdqa64	zmm21, zmm1
     7a4:      	add	rax, 0x3
     7a8:      	valignq	zmm19, zmm19, zmm19, 0x1 # zmm19 = zmm19[1,2,3,4,5,6,7,0]
     7af:      	vmovdqa64	zmm20, zmm17
     7b5:      	vpternlogd	zmm20, zmm18, zmm19, 0x96 # zmm20 = zmm20 ^ zmm18 ^ zmm19
     7bc:      	vpternlogd	zmm17, zmm18, zmm19, 0xe8 # zmm17 = (zmm17 | zmm18) & ((zmm17 & zmm18) | zmm19)
     7c3:      	vmovdqa64	zmm19, zmm2
     7c9:      	vpternlogd	zmm19, zmm16, zmm20, 0x96 # zmm19 = zmm19 ^ zmm16 ^ zmm20
     7d0:      	vpternlogd	zmm2, zmm16, zmm20, 0x7e # zmm2 = (zmm2 ^ zmm16) | (zmm2 ^ zmm20)
     7d7:      	vpternlogd	zmm21, zmm5, zmm17, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm5) | (zmm5 ^ zmm17))
     7de:      	vpternlogd	zmm1, zmm17, zmm19, 0xe8 # zmm1 = (zmm1 | zmm17) & ((zmm1 & zmm17) | zmm19)
     7e5:      	vpternlogd	zmm1, zmm2, zmm21, 0x89 # zmm1 = ~(zmm2 ^ zmm21) & (zmm2 | ~zmm1)
     7ec:      	vmovdqu64	zmm2, zmmword ptr [rcx + r8 + 0x80]
     7f4:      	vmovdqa64	zmm21, zmm5
     7fa:      	vpternlogd	zmm1, zmm0, zmm19, 0xe0 # zmm1 = zmm1 & (zmm0 | zmm19)
     801:      	vmovdqu64	zmm19, zmmword ptr [rcx + r8 + 0x3f080]
     80c:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x3f000], zmm1
     817:      	vmovdqu64	zmm1, zmmword ptr [rcx + r8 + 0x3e080]
     822:      	valignq	zmm0, zmm2, zmm2, 0x1   # zmm0 = zmm2[1,2,3,4,5,6,7,0]
     829:      	vmovdqa64	zmm2, zmm1
     82f:      	vpternlogd	zmm2, zmm19, zmm0, 0x96 # zmm2 = zmm2 ^ zmm19 ^ zmm0
     836:      	vpternlogd	zmm1, zmm19, zmm0, 0xe8 # zmm1 = (zmm1 | zmm19) & ((zmm1 & zmm19) | zmm0)
     83d:      	vmovdqa64	zmm0, zmm16
     843:      	vpternlogd	zmm0, zmm20, zmm2, 0x96 # zmm0 = zmm0 ^ zmm20 ^ zmm2
     84a:      	vpternlogd	zmm16, zmm20, zmm2, 0x7e # zmm16 = (zmm16 ^ zmm20) | (zmm16 ^ zmm2)
     851:      	vpternlogd	zmm21, zmm17, zmm1, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm17) | (zmm17 ^ zmm1))
     858:      	vpternlogd	zmm5, zmm1, zmm0, 0xe8 # zmm5 = (zmm5 | zmm1) & ((zmm5 & zmm1) | zmm0)
     85f:      	vpternlogd	zmm5, zmm16, zmm21, 0x89 # zmm5 = ~(zmm16 ^ zmm21) & (zmm16 | ~zmm5)
     866:      	vmovdqu64	zmm16, zmmword ptr [rcx + r8 + 0xc0]
     86e:      	vmovdqa64	zmm21, zmm17
     874:      	vpternlogd	zmm5, zmm18, zmm0, 0xe0 # zmm5 = zmm5 & (zmm18 | zmm0)
     87b:      	vmovdqu64	zmm0, zmmword ptr [rcx + r8 + 0x3f0c0]
     886:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x3f040], zmm5
     891:      	vmovdqu64	zmm5, zmmword ptr [rcx + r8 + 0x3e0c0]
     89c:      	valignq	zmm18, zmm16, zmm16, 0x1 # zmm18 = zmm16[1,2,3,4,5,6,7,0]
     8a3:      	vmovdqa64	zmm16, zmm5
     8a9:      	vpternlogd	zmm16, zmm0, zmm18, 0x96 # zmm16 = zmm16 ^ zmm0 ^ zmm18
     8b0:      	vpternlogd	zmm5, zmm0, zmm18, 0xe8 # zmm5 = (zmm5 | zmm0) & ((zmm5 & zmm0) | zmm18)
     8b7:      	vmovdqa64	zmm18, zmm20
     8bd:      	vpternlogd	zmm18, zmm2, zmm16, 0x96 # zmm18 = zmm18 ^ zmm2 ^ zmm16
     8c4:      	vpternlogd	zmm20, zmm2, zmm16, 0x7e # zmm20 = (zmm20 ^ zmm2) | (zmm20 ^ zmm16)
     8cb:      	vpternlogd	zmm21, zmm1, zmm5, 0x16 # zmm21 = zmm21 ^ ((zmm21 & zmm1) | (zmm1 ^ zmm5))
     8d2:      	vpternlogd	zmm17, zmm5, zmm18, 0xe8 # zmm17 = (zmm17 | zmm5) & ((zmm17 & zmm5) | zmm18)
     8d9:      	vpternlogd	zmm17, zmm20, zmm21, 0x89 # zmm17 = ~(zmm20 ^ zmm21) & (zmm20 | ~zmm17)
     8e0:      	vpternlogd	zmm17, zmm19, zmm18, 0xe0 # zmm17 = zmm17 & (zmm19 | zmm18)
     8e7:      	vmovdqu64	zmmword ptr [rdx + r8 + 0x3f080], zmm17
     8f2:      	add	r8, 0xc0
     8f9:      	cmp	rax, 0x3c
     8fd:      	jb	0x780 <??$tile_step@$00$08@detail@zen4_life_max@@yaxpeibepeiae@z+0x780>
     903:      	vprolq	zmm3, zmm3, 0x3f
     90a:      	vprolq	zmm4, zmm4, 0x3f
     911:      	vmovdqa64	zmm17, zmm2
     917:      	vpternlogd	zmm17, zmm16, zmm3, 0x96 # zmm17 = zmm17 ^ zmm16 ^ zmm3
     91e:      	vpternlogd	zmm5, zmm1, zmm4, 0x16 # zmm5 = zmm5 ^ ((zmm5 & zmm1) | (zmm1 ^ zmm4))
     925:      	vpternlogd	zmm2, zmm16, zmm3, 0x7e # zmm2 = (zmm2 ^ zmm16) | (zmm2 ^ zmm3)
     92c:      	vpternlogd	zmm1, zmm4, zmm17, 0xe8 # zmm1 = (zmm1 | zmm4) & ((zmm1 & zmm4) | zmm17)
     933:      	vpternlogd	zmm1, zmm2, zmm5, 0x89 # zmm1 = ~(zmm2 ^ zmm5) & (zmm2 | ~zmm1)
     93a:      	vpternlogd	zmm0, zmm17, zmm1, 0xa8 # zmm0 = zmm1 & (zmm0 | zmm17)
     941:      	vmovdqu64	zmmword ptr [rdx + 0x3ffc0], zmm0
     94b:      	pop	rbx
     94c:      	pop	rdi
     94d:      	pop	rsi
     94e:      	vzeroupper
     951:      	ret

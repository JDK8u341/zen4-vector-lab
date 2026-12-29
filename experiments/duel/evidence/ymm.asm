
bin/ymm.obj:	file format coff-x86-64

disassembly of section .text:

0000000000000000 <ymm>:
       0:      	push	r14
       2:      	push	rsi
       3:      	push	rdi
       4:      	push	rbx
       5:      	sub	rsp, 0x28
       9:      	test	rcx, rcx
       c:      	mov	rsi, rdx
       f:      	sete	al
      12:      	test	rdx, rdx
      15:      	sete	dl
      18:      	or	dl, al
      1a:      	test	r8d, r8d
      1d:      	sets	al
      20:      	or	al, dl
      22:      	jne	0x3d <ymm+0x3d>
      24:      	mov	rax, rcx
      27:      	sub	rax, rsi
      2a:      	mov	rdx, rsi
      2d:      	sub	rdx, rcx
      30:      	cmovb	rdx, rax
      34:      	cmp	rdx, 0x40000
      3b:      	jae	0x4d <ymm+0x4d>
      3d:      	xor	r14d, r14d
      40:      	mov	rax, r14
      43:      	add	rsp, 0x28
      47:      	pop	rbx
      48:      	pop	rdi
      49:      	pop	rsi
      4a:      	pop	r14
      4c:      	ret
      4d:      	mov	edi, r8d
      50:      	mov	r8, rcx
      53:      	mov	eax, 0x1
      58:      	xor	ecx, ecx
      5a:      	cpuid
      5c:      	not	ecx
      5e:      	xor	r14d, r14d
      61:      	test	ecx, 0x18000000
      67:      	jne	0x40 <ymm+0x40>
      69:      	xor	ecx, ecx
      6b:      	xgetbv
      6e:      	not	eax
      70:      	xor	r14d, r14d
      73:      	test	al, -0x1a
      75:      	jne	0x40 <ymm+0x40>
      77:      	mov	eax, 0x7
      7c:      	xor	ecx, ecx
      7e:      	cpuid
      80:      	not	ecx
      82:      	not	ebx
      84:      	xor	r14d, r14d
      87:      	and	ebx, 0xc0010020
      8d:      	and	ecx, 0x102
      93:      	or	ecx, ebx
      95:      	jne	0x40 <ymm+0x40>
      97:      	test	edi, edi
      99:      	je	0xd8 <ymm+0xd8>
      9b:      	mov	rbx, r8
      9e:      	mov	rcx, r8
      a1:      	mov	rdx, rsi
      a4:      	call	0xa9 <ymm+0xa9>
      a9:      	nop	dword ptr [rax]
      b0:      	mov	r14, rsi
      b3:      	mov	rsi, rbx
      b6:      	mov	rcx, r14
      b9:      	mov	rdx, rbx
      bc:      	call	0xc1 <ymm+0xc1>
      c1:      	dec	edi
      c3:      	mov	rbx, r14
      c6:      	jne	0xb0 <ymm+0xb0>
      c8:      	mov	rcx, rsi
      cb:      	mov	rdx, r14
      ce:      	call	0xd3 <ymm+0xd3>
      d3:      	jmp	0x40 <ymm+0x40>
      d8:      	mov	r14, r8
      db:      	jmp	0x40 <ymm+0x40>

00000000000000e0 <ymm27>:
      e0:      	push	r14
      e2:      	push	rsi
      e3:      	push	rdi
      e4:      	push	rbx
      e5:      	sub	rsp, 0x28
      e9:      	mov	r14, rcx
      ec:      	test	r8d, r8d
      ef:      	jle	0x125 <ymm27+0x45>
      f1:      	mov	rcx, r14
      f4:      	mov	edi, r8d
      f7:      	mov	rsi, rdx
      fa:      	call	0xff <ymm27+0x1f>
      ff:      	nop
     100:      	mov	rbx, rsi
     103:      	mov	rsi, r14
     106:      	mov	rcx, rbx
     109:      	mov	rdx, r14
     10c:      	call	0x111 <ymm27+0x31>
     111:      	dec	edi
     113:      	mov	r14, rbx
     116:      	jne	0x100 <ymm27+0x20>
     118:      	mov	rcx, rsi
     11b:      	mov	rdx, rbx
     11e:      	call	0x123 <ymm27+0x43>
     123:      	jmp	0x128 <ymm27+0x48>
     125:      	mov	rbx, r14
     128:      	mov	rax, rbx
     12b:      	add	rsp, 0x28
     12f:      	pop	rbx
     130:      	pop	rdi
     131:      	pop	rsi
     132:      	pop	r14
     134:      	ret
     135:      	nop	word ptr cs:[rax + rax]

0000000000000140 <ymm19>:
     140:      	push	r14
     142:      	push	rsi
     143:      	push	rdi
     144:      	push	rbx
     145:      	sub	rsp, 0x28
     149:      	mov	r14, rcx
     14c:      	test	r8d, r8d
     14f:      	jle	0x185 <ymm19+0x45>
     151:      	mov	rcx, r14
     154:      	mov	edi, r8d
     157:      	mov	rsi, rdx
     15a:      	call	0x15f <ymm19+0x1f>
     15f:      	nop
     160:      	mov	rbx, rsi
     163:      	mov	rsi, r14
     166:      	mov	rcx, rbx
     169:      	mov	rdx, r14
     16c:      	call	0x171 <ymm19+0x31>
     171:      	dec	edi
     173:      	mov	r14, rbx
     176:      	jne	0x160 <ymm19+0x20>
     178:      	mov	rcx, rsi
     17b:      	mov	rdx, rbx
     17e:      	call	0x183 <ymm19+0x43>
     183:      	jmp	0x188 <ymm19+0x48>
     185:      	mov	rbx, r14
     188:      	mov	rax, rbx
     18b:      	add	rsp, 0x28
     18f:      	pop	rbx
     190:      	pop	rdi
     191:      	pop	rsi
     192:      	pop	r14
     194:      	ret

disassembly of section .text:

0000000000000000 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z>:
       0:      	push	rbp
       1:      	sub	rsp, 0x830
       8:      	lea	rbp, [rsp + 0x80]
      10:      	and	rsp, -0x40
      14:      	vmovdqa	ymm0, ymmword ptr [rip] # 0x1c <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x1c>
      1c:      	vmovdqa	ymm1, ymmword ptr [rip] # 0x24 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x24>
      24:      	vmovdqa	ymm2, ymmword ptr [rip] # 0x2c <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x2c>
      2c:      	vmovdqa	ymm3, ymmword ptr [rip] # 0x34 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x34>
      34:      	vmovdqa	ymm4, ymmword ptr [rip] # 0x3c <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x3c>
      3c:      	vpbroadcastq	ymm5, qword ptr [rip] # 0x45 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x45>
      45:      	vmovdqa64	ymm16, ymmword ptr [rip] # 0x4f <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x4f>
      4f:      	vmovdqa64	ymm17, ymmword ptr [rip] # 0x59 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x59>
      59:      	vmovdqa64	ymm18, ymmword ptr [rip] # 0x63 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x63>
      63:      	add	rcx, 0x30020
      6a:      	lea	rax, [rsp + 0xe0]
      72:      	xor	r8d, r8d
      75:      	nop	word ptr cs:[rax + rax]
      80:      	xor	r9d, r9d
      83:      	nop	word ptr cs:[rax + rax]
      90:      	vmovdqu64	ymm19, ymmword ptr [rcx + 2*r9 - 0x20020]
      9b:      	vmovdqu64	ymm22, ymmword ptr [rcx + 2*r9 - 0x30020]
      a6:      	vmovdqu64	ymm20, ymmword ptr [rcx + 2*r9 - 0x10020]
      b1:      	vmovdqu64	ymm21, ymmword ptr [rcx + 2*r9 - 0x20]
      b9:      	vmovdqu64	ymm23, ymmword ptr [rcx + 2*r9 - 0x30000]
      c4:      	vmovdqu64	ymm27, ymmword ptr [rcx + 2*r9 - 0x10000]
      cf:      	vmovdqu64	ymm28, ymmword ptr [rcx + 2*r9]
      d6:      	vpunpcklqdq	ymm24, ymm22, ymm19 # ymm24 = ymm22[0],ymm19[0],ymm22[2],ymm19[2]
      dc:      	vpunpckhqdq	ymm22, ymm22, ymm19 # ymm22 = ymm22[1],ymm19[1],ymm22[3],ymm19[3]
      e2:      	vmovdqu64	ymm19, ymmword ptr [rcx + 2*r9 - 0x20000]
      ed:      	vpunpcklqdq	ymm25, ymm20, ymm21 # ymm25 = ymm20[0],ymm21[0],ymm20[2],ymm21[2]
      f3:      	vpunpckhqdq	ymm20, ymm20, ymm21 # ymm20 = ymm20[1],ymm21[1],ymm20[3],ymm21[3]
      f9:      	vpunpcklqdq	ymm30, ymm27, ymm28 # ymm30 = ymm27[0],ymm28[0],ymm27[2],ymm28[2]
      ff:      	vpunpckhqdq	ymm27, ymm27, ymm28 # ymm27 = ymm27[1],ymm28[1],ymm27[3],ymm28[3]
     105:      	vshufi64x2	ymm26, ymm22, ymm20, 0x3 # ymm26 = ymm22[2,3],ymm20[2,3]
     10c:      	vshufi64x2	ymm21, ymm24, ymm25, 0x3 # ymm21 = ymm24[2,3],ymm25[2,3]
     113:      	vinserti32x4	ymm20, ymm22, xmm20, 0x1
     11a:      	vinserti32x4	ymm22, ymm24, xmm25, 0x1
     121:      	vmovdqa64	ymm24, ymm22
     127:      	vpermt2b	ymm24, ymm0, ymm20
     12d:      	vpermt2b	ymm22, ymm1, ymm20
     133:      	vmovdqa64	ymm20, ymm21
     139:      	vpermt2b	ymm20, ymm0, ymm26
     13f:      	vpermt2b	ymm21, ymm1, ymm26
     145:      	vpunpcklqdq	ymm29, ymm23, ymm19 # ymm29 = ymm23[0],ymm19[0],ymm23[2],ymm19[2]
     14b:      	vpunpckhqdq	ymm23, ymm23, ymm19 # ymm23 = ymm23[1],ymm19[1],ymm23[3],ymm19[3]
     151:      	vinserti32x4	ymm19, ymm29, xmm30, 0x1
     158:      	vinserti32x4	ymm28, ymm23, xmm27, 0x1
     15f:      	vshufi64x2	ymm29, ymm29, ymm30, 0x3 # ymm29 = ymm29[2,3],ymm30[2,3]
     166:      	vshufi64x2	ymm23, ymm23, ymm27, 0x3 # ymm23 = ymm23[2,3],ymm27[2,3]
     16d:      	vmovdqa64	ymm25, ymm19
     173:      	vpermt2b	ymm25, ymm0, ymm28
     179:      	vpermt2b	ymm19, ymm1, ymm28
     17f:      	vmovdqa64	ymm26, ymm29
     185:      	vpermt2b	ymm26, ymm0, ymm23
     18b:      	vpermt2b	ymm29, ymm1, ymm23
     191:      	vmovdqa64	ymm23, ymm24
     197:      	vpermt2w	ymm23, ymm2, ymm20
     19d:      	vpermt2w	ymm24, ymm3, ymm20
     1a3:      	vmovdqa64	ymm20, ymm22
     1a9:      	vpermt2w	ymm20, ymm2, ymm21
     1af:      	vpermt2w	ymm22, ymm3, ymm21
     1b5:      	vmovdqa64	ymm21, ymm25
     1bb:      	vpermt2w	ymm21, ymm2, ymm26
     1c1:      	vpermt2w	ymm25, ymm3, ymm26
     1c7:      	vmovdqa64	ymm26, ymm19
     1cd:      	vpermt2w	ymm26, ymm2, ymm29
     1d3:      	vpermt2w	ymm19, ymm3, ymm29
     1d9:      	vmovdqa64	ymm27, ymm21
     1df:      	vpermt2b	ymm27, ymm4, ymm23
     1e5:      	vpermt2b	ymm21, ymm16, ymm23
     1eb:      	vgf2p8affineqb	ymm27, ymm5, ymm27, 0x0
     1f2:      	vgf2p8affineqb	ymm21, ymm5, ymm21, 0x0
     1f9:      	vmovdqa64	ymmword ptr [rsp + r9], ymm27
     200:      	vmovdqa64	ymm27, ymm26
     206:      	vpermt2b	ymm27, ymm4, ymm20
     20c:      	vpermt2b	ymm26, ymm16, ymm20
     212:      	vgf2p8affineqb	ymm27, ymm5, ymm27, 0x0
     219:      	vgf2p8affineqb	ymm20, ymm5, ymm26, 0x0
     220:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x100], ymm27
     228:      	vmovdqa64	ymm27, ymm25
     22e:      	vpermt2b	ymm27, ymm4, ymm24
     234:      	vpermt2b	ymm25, ymm16, ymm24
     23a:      	vgf2p8affineqb	ymm27, ymm5, ymm27, 0x0
     241:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x200], ymm27
     249:      	vmovdqa64	ymm27, ymm19
     24f:      	vpermt2b	ymm27, ymm4, ymm22
     255:      	vpermt2b	ymm19, ymm16, ymm22
     25b:      	vgf2p8affineqb	ymm27, ymm5, ymm27, 0x0
     262:      	vgf2p8affineqb	ymm19, ymm5, ymm19, 0x0
     269:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x300], ymm27
     271:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x400], ymm21
     279:      	vgf2p8affineqb	ymm21, ymm5, ymm25, 0x0
     280:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x500], ymm20
     288:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x600], ymm21
     290:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x700], ymm19
     298:      	add	r9, 0x20
     29c:      	cmp	r9, 0x100
     2a3:      	jne	0x90 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x90>
     2a9:      	xor	r9d, r9d
     2ac:      	nop	dword ptr [rax]
     2b0:      	vmovdqa64	ymm19, ymmword ptr [rsp + r9]
     2b7:      	vmovdqa64	ymm20, ymmword ptr [rsp + r9 + 0x20]
     2bf:      	vmovdqa64	ymm21, ymmword ptr [rsp + r9 + 0x40]
     2c7:      	vmovdqa64	ymm22, ymmword ptr [rsp + r9 + 0x60]
     2cf:      	vmovdqa64	ymm24, ymmword ptr [rsp + r9 + 0xa0]
     2d7:      	vmovdqa64	ymm23, ymm19
     2dd:      	vpermt2b	ymm23, ymm0, ymm20
     2e3:      	vpermt2b	ymm19, ymm1, ymm20
     2e9:      	vmovdqa64	ymm20, ymm21
     2ef:      	vpermt2b	ymm20, ymm0, ymm22
     2f5:      	vpermt2b	ymm21, ymm1, ymm22
     2fb:      	vmovdqa64	ymm22, ymmword ptr [rsp + r9 + 0x80]
     303:      	vmovdqa64	ymm27, ymm23
     309:      	vpermt2w	ymm27, ymm2, ymm20
     30f:      	vpermt2w	ymm23, ymm3, ymm20
     315:      	vmovdqa64	ymm20, ymm19
     31b:      	vpermt2w	ymm19, ymm3, ymm21
     321:      	vpermt2w	ymm20, ymm2, ymm21
     327:      	vmovdqa64	ymm25, ymm22
     32d:      	vpermt2b	ymm22, ymm1, ymm24
     333:      	vpermt2b	ymm25, ymm0, ymm24
     339:      	vmovdqa64	ymmword ptr [rsp + r9 + 0xa0], ymm22
     341:      	vmovdqa64	ymm22, ymmword ptr [rsp + r9 + 0xc0]
     349:      	vmovdqa64	ymm24, ymmword ptr [rsp + r9 + 0xe0]
     351:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x40], ymm23
     359:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x60], ymm19
     361:      	vmovdqa64	ymm19, ymm25
     367:      	vmovdqa64	ymm26, ymm22
     36d:      	vpermt2b	ymm26, ymm0, ymm24
     373:      	vpermt2b	ymm22, ymm1, ymm24
     379:      	vpermt2w	ymm25, ymm3, ymm26
     37f:      	vpermt2w	ymm19, ymm2, ymm26
     385:      	vmovdqa64	ymmword ptr [rsp + r9 + 0xc0], ymm25
     38d:      	vmovdqa64	ymm21, ymmword ptr [rsp + r9 + 0xa0]
     395:      	vmovdqa64	ymm23, ymm21
     39b:      	vpermt2w	ymm23, ymm2, ymm22
     3a1:      	vpermt2w	ymm21, ymm3, ymm22
     3a7:      	vmovdqa64	ymm22, ymm27
     3ad:      	vpermt2d	ymm22, ymm17, ymm19
     3b3:      	vpermt2d	ymm27, ymm18, ymm19
     3b9:      	vmovdqa64	ymm19, ymm20
     3bf:      	vpermt2d	ymm19, ymm17, ymm23
     3c5:      	vpermt2d	ymm20, ymm18, ymm23
     3cb:      	vmovdqa64	ymmword ptr [rsp + r9 + 0xe0], ymm21
     3d3:      	vmovdqa64	ymmword ptr [rsp + r9], ymm22
     3da:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x80], ymm27
     3e2:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x20], ymm19
     3ea:      	vmovdqa64	ymmword ptr [rsp + r9 + 0xa0], ymm20
     3f2:      	vmovdqa64	ymm19, ymmword ptr [rsp + r9 + 0x40]
     3fa:      	vmovdqa64	ymm20, ymm19
     400:      	vpermt2d	ymm20, ymm17, ymm25
     406:      	vpermt2d	ymm19, ymm18, ymm25
     40c:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x40], ymm20
     414:      	vmovdqa64	ymmword ptr [rsp + r9 + 0xc0], ymm19
     41c:      	vmovdqa64	ymm19, ymmword ptr [rsp + r9 + 0x60]
     424:      	vmovdqa64	ymm20, ymm19
     42a:      	vpermt2d	ymm20, ymm17, ymm21
     430:      	vpermt2d	ymm19, ymm18, ymm21
     436:      	vmovdqa64	ymmword ptr [rsp + r9 + 0x60], ymm20
     43e:      	vmovdqa64	ymmword ptr [rsp + r9 + 0xe0], ymm19
     446:      	vmovups	ymm20, ymmword ptr [rax + r9 - 0x20]
     44e:      	vmovups	ymm21, ymmword ptr [rax + r9 - 0x40]
     456:      	vmovdqu64	ymm19, ymmword ptr [rax + r9]
     45d:      	vmovdqu64	ymm23, ymmword ptr [rax + r9 - 0xe0]
     465:      	vmovdqu64	ymm22, ymmword ptr [rax + r9 - 0x80]
     46d:      	vmovups	ymmword ptr [rdx + r9 + 0xc0], ymm20
     475:      	vmovups	ymm20, ymmword ptr [rax + r9 - 0x60]
     47d:      	vmovups	ymmword ptr [rdx + r9 + 0xa0], ymm21
     485:      	vmovdqu64	ymm21, ymmword ptr [rax + r9 - 0xa0]
     48d:      	vmovdqu64	ymmword ptr [rdx + r9 + 0xe0], ymm19
     495:      	vmovdqu64	ymmword ptr [rdx + r9 + 0x60], ymm22
     49d:      	vmovdqu64	ymmword ptr [rdx + r9], ymm23
     4a4:      	vmovups	ymmword ptr [rdx + r9 + 0x80], ymm20
     4ac:      	vmovdqu64	ymm20, ymmword ptr [rax + r9 - 0xc0]
     4b4:      	vmovdqu64	ymmword ptr [rdx + r9 + 0x40], ymm21
     4bc:      	vmovdqu64	ymmword ptr [rdx + r9 + 0x20], ymm20
     4c4:      	add	r9, 0x100
     4cb:      	cmp	r9, 0x800
     4d2:      	jne	0x2b0 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x2b0>
     4d8:      	inc	r8
     4db:      	add	rcx, 0x200
     4e2:      	add	rdx, 0x800
     4e9:      	cmp	r8, 0x80
     4f0:      	jne	0x80 <??$convert@$0a@@detail@life256@@yaxpeibepeiae@z+0x80>
     4f6:      	lea	rsp, [rbp + 0x7b0]
     4fd:      	pop	rbp
     4fe:      	vzeroupper
     501:      	ret

disassembly of section .text:

0000000000000000 <??$sweep@$00$08$0a@@detail@life256@@yaxpeibepeiae@z>:
       0:      	vmovdqu	ymm1, ymmword ptr [rcx + 0x3ffe0]
       8:      	vmovdqu	ymm0, ymmword ptr [rcx + 0xfe0]
      10:      	vmovdqu	ymm2, ymmword ptr [rcx + 0x7e0]
      18:      	vmovdqu64	ymm16, ymmword ptr [rcx + 0x800]
      1f:      	vmovdqu64	ymm17, ymmword ptr [rcx]
      25:      	mov	rax, -0x3
      2c:      	xor	r8d, r8d
      2f:      	vpermq	ymm4, ymm1, 0x93        # ymm4 = ymm1[3,0,1,2]
      35:      	vmovdqa	ymm3, ymm4
      39:      	vpternlogd	ymm3, ymm2, ymm0, 0x96 # ymm3 = ymm3 ^ ymm2 ^ ymm0
      40:      	vpternlogd	ymm4, ymm2, ymm0, 0xe8 # ymm4 = (ymm4 | ymm2) & ((ymm4 & ymm2) | ymm0)
      47:      	vmovdqu	ymm0, ymmword ptr [rcx + 0x3f800]
      4f:      	vprolq	ymm2, ymm4, 0x1
      56:      	vprolq	ymm3, ymm3, 0x1
      5d:      	vpermq	ymm4, ymm0, 0x93        # ymm4 = ymm0[3,0,1,2]
      63:      	vmovdqa	ymm5, ymm4
      67:      	vpternlogd	ymm5, ymm17, ymm16, 0x96 # ymm5 = ymm5 ^ ymm17 ^ ymm16
      6e:      	vpternlogd	ymm4, ymm17, ymm16, 0xe8 # ymm4 = (ymm4 | ymm17) & ((ymm4 & ymm17) | ymm16)
      75:      	vmovdqa64	ymm18, ymm5
      7b:      	vmovdqa64	ymm16, ymm4
      81:      	nop	word ptr cs:[rax + rax]
      90:      	vpermq	ymm21, ymmword ptr [rcx + r8 + 0x3f820], 0x93 # ymm21 = mem[3,0,1,2]
      9c:      	vmovdqu64	ymm19, ymmword ptr [rcx + r8 + 0x820]
      a4:      	vmovdqu64	ymm20, ymmword ptr [rcx + r8 + 0x20]
      ac:      	vmovdqa64	ymm23, ymm2
      b2:      	add	rax, 0x3
      b6:      	vmovdqa64	ymm22, ymm21
      bc:      	vpternlogd	ymm22, ymm20, ymm19, 0x96 # ymm22 = ymm22 ^ ymm20 ^ ymm19
      c3:      	vpternlogd	ymm21, ymm20, ymm19, 0xe8 # ymm21 = (ymm21 | ymm20) & ((ymm21 & ymm20) | ymm19)
      ca:      	vmovdqa64	ymm19, ymm3
      d0:      	vpternlogd	ymm19, ymm18, ymm22, 0x96 # ymm19 = ymm19 ^ ymm18 ^ ymm22
      d7:      	vpternlogd	ymm3, ymm18, ymm22, 0x7e # ymm3 = (ymm3 ^ ymm18) | (ymm3 ^ ymm22)
      de:      	vpternlogd	ymm23, ymm16, ymm21, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm16) | (ymm16 ^ ymm21))
      e5:      	vpternlogd	ymm2, ymm21, ymm19, 0xe8 # ymm2 = (ymm2 | ymm21) & ((ymm2 & ymm21) | ymm19)
      ec:      	vpternlogd	ymm2, ymm3, ymm23, 0x89 # ymm2 = ~(ymm3 ^ ymm23) & (ymm3 | ~ymm2)
      f3:      	vmovdqa64	ymm23, ymm16
      f9:      	vpternlogd	ymm2, ymm17, ymm19, 0xe0 # ymm2 = ymm2 & (ymm17 | ymm19)
     100:      	vmovdqu64	ymm17, ymmword ptr [rcx + r8 + 0x840]
     108:      	vmovdqu64	ymm19, ymmword ptr [rcx + r8 + 0x40]
     110:      	vmovdqu	ymmword ptr [rdx + r8], ymm2
     116:      	vpermq	ymm2, ymmword ptr [rcx + r8 + 0x3f840], 0x93 # ymm2 = mem[3,0,1,2]
     121:      	vmovdqa	ymm3, ymm2
     125:      	vpternlogd	ymm3, ymm19, ymm17, 0x96 # ymm3 = ymm3 ^ ymm19 ^ ymm17
     12c:      	vpternlogd	ymm2, ymm19, ymm17, 0xe8 # ymm2 = (ymm2 | ymm19) & ((ymm2 & ymm19) | ymm17)
     133:      	vmovdqa64	ymm17, ymm18
     139:      	vpternlogd	ymm17, ymm22, ymm3, 0x96 # ymm17 = ymm17 ^ ymm22 ^ ymm3
     140:      	vpternlogd	ymm18, ymm22, ymm3, 0x7e # ymm18 = (ymm18 ^ ymm22) | (ymm18 ^ ymm3)
     147:      	vpternlogd	ymm23, ymm21, ymm2, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm21) | (ymm21 ^ ymm2))
     14e:      	vpternlogd	ymm16, ymm2, ymm17, 0xe8 # ymm16 = (ymm16 | ymm2) & ((ymm16 & ymm2) | ymm17)
     155:      	vpternlogd	ymm16, ymm18, ymm23, 0x89 # ymm16 = ~(ymm18 ^ ymm23) & (ymm18 | ~ymm16)
     15c:      	vmovdqa64	ymm23, ymm21
     162:      	vpternlogd	ymm16, ymm20, ymm17, 0xe0 # ymm16 = ymm16 & (ymm20 | ymm17)
     169:      	vmovdqu64	ymm20, ymmword ptr [rcx + r8 + 0x860]
     171:      	vmovdqu64	ymm17, ymmword ptr [rcx + r8 + 0x60]
     179:      	vmovdqu64	ymmword ptr [rdx + r8 + 0x20], ymm16
     181:      	vpermq	ymm16, ymmword ptr [rcx + r8 + 0x3f860], 0x93 # ymm16 = mem[3,0,1,2]
     18d:      	vmovdqa64	ymm18, ymm16
     193:      	vpternlogd	ymm18, ymm17, ymm20, 0x96 # ymm18 = ymm18 ^ ymm17 ^ ymm20
     19a:      	vpternlogd	ymm16, ymm17, ymm20, 0xe8 # ymm16 = (ymm16 | ymm17) & ((ymm16 & ymm17) | ymm20)
     1a1:      	vmovdqa64	ymm20, ymm22
     1a7:      	vpternlogd	ymm20, ymm3, ymm18, 0x96 # ymm20 = ymm20 ^ ymm3 ^ ymm18
     1ae:      	vpternlogd	ymm22, ymm3, ymm18, 0x7e # ymm22 = (ymm22 ^ ymm3) | (ymm22 ^ ymm18)
     1b5:      	vpternlogd	ymm23, ymm2, ymm16, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm2) | (ymm2 ^ ymm16))
     1bc:      	vpternlogd	ymm21, ymm16, ymm20, 0xe8 # ymm21 = (ymm21 | ymm16) & ((ymm21 & ymm16) | ymm20)
     1c3:      	vpternlogd	ymm21, ymm22, ymm23, 0x89 # ymm21 = ~(ymm22 ^ ymm23) & (ymm22 | ~ymm21)
     1ca:      	vpternlogd	ymm21, ymm19, ymm20, 0xe0 # ymm21 = ymm21 & (ymm19 | ymm20)
     1d1:      	vmovdqu64	ymmword ptr [rdx + r8 + 0x40], ymm21
     1d9:      	add	r8, 0x60
     1dd:      	cmp	rax, 0x3c
     1e1:      	jb	0x90 <??$sweep@$00$08$0a@@detail@life256@@yaxpeibepeiae@z+0x90>
     1e7:      	vprolq	ymm5, ymm5, 0x3f
     1ee:      	vprolq	ymm4, ymm4, 0x3f
     1f5:      	vmovdqa64	ymm19, ymm3
     1fb:      	mov	eax, 0x1
     200:      	mov	r8d, 0x900
     206:      	vpternlogd	ymm19, ymm18, ymm5, 0x96 # ymm19 = ymm19 ^ ymm18 ^ ymm5
     20d:      	vpternlogd	ymm16, ymm2, ymm4, 0x16 # ymm16 = ymm16 ^ ((ymm16 & ymm2) | (ymm2 ^ ymm4))
     214:      	vpternlogd	ymm3, ymm18, ymm5, 0x7e # ymm3 = (ymm3 ^ ymm18) | (ymm3 ^ ymm5)
     21b:      	vpternlogd	ymm2, ymm4, ymm19, 0xe8 # ymm2 = (ymm2 | ymm4) & ((ymm2 & ymm4) | ymm19)
     222:      	vpternlogd	ymm2, ymm3, ymm16, 0x89 # ymm2 = ~(ymm3 ^ ymm16) & (ymm3 | ~ymm2)
     229:      	vpternlogd	ymm17, ymm19, ymm2, 0xa8 # ymm17 = ymm2 & (ymm17 | ymm19)
     230:      	vmovdqu64	ymmword ptr [rdx + 0x7e0], ymm17
     237:      	nop	word ptr [rax + rax]
     240:      	mov	r9, rax
     243:      	shl	r9, 0xb
     247:      	mov	r10, -0x9
     24e:      	mov	r11, r8
     251:      	vmovdqu	ymm4, ymmword ptr [rcx + r9 - 0x20]
     258:      	vmovdqu	ymm2, ymmword ptr [rcx + r9 + 0xfe0]
     262:      	vmovdqu	ymm3, ymmword ptr [rcx + r9 + 0x7e0]
     26c:      	vmovdqu64	ymm16, ymmword ptr [rcx + r9 + 0x800]
     274:      	vmovdqu64	ymm17, ymmword ptr [rcx + r9]
     27b:      	vmovdqa	ymm5, ymm4
     27f:      	vpternlogd	ymm5, ymm3, ymm2, 0x96 # ymm5 = ymm5 ^ ymm3 ^ ymm2
     286:      	vpternlogd	ymm4, ymm3, ymm2, 0xe8 # ymm4 = (ymm4 | ymm3) & ((ymm4 & ymm3) | ymm2)
     28d:      	vmovdqu	ymm2, ymmword ptr [rcx + r9 - 0x800]
     297:      	vprolq	ymm5, ymm5, 0x1
     29e:      	vprolq	ymm4, ymm4, 0x1
     2a5:      	vmovdqa	ymm3, ymm2
     2a9:      	vpternlogd	ymm3, ymm17, ymm16, 0x96 # ymm3 = ymm3 ^ ymm17 ^ ymm16
     2b0:      	vpternlogd	ymm2, ymm17, ymm16, 0xe8 # ymm2 = (ymm2 | ymm17) & ((ymm2 & ymm17) | ymm16)
     2b7:      	vmovdqa64	ymm18, ymm3
     2bd:      	vmovdqa64	ymm16, ymm2
     2c3:      	nop	word ptr cs:[rax + rax]
     2d0:      	vmovdqu64	ymm21, ymmword ptr [rcx + r11 - 0x8e0]
     2d8:      	vmovdqu64	ymm19, ymmword ptr [rcx + r11 + 0x720]
     2e0:      	vmovdqu64	ymm20, ymmword ptr [rcx + r11 - 0xe0]
     2e8:      	vmovdqa64	ymm23, ymm4
     2ee:      	vmovdqu64	ymm25, ymmword ptr [rcx + r11 - 0x880]
     2f6:      	vmovdqu64	ymm24, ymmword ptr [rcx + r11 - 0x820]
     2fe:      	add	r10, 0x9
     302:      	vmovdqa64	ymm22, ymm21
     308:      	vpternlogd	ymm22, ymm20, ymm19, 0x96 # ymm22 = ymm22 ^ ymm20 ^ ymm19
     30f:      	vpternlogd	ymm21, ymm20, ymm19, 0xe8 # ymm21 = (ymm21 | ymm20) & ((ymm21 & ymm20) | ymm19)
     316:      	vmovdqa64	ymm19, ymm5
     31c:      	vpternlogd	ymm19, ymm18, ymm22, 0x96 # ymm19 = ymm19 ^ ymm18 ^ ymm22
     323:      	vpternlogd	ymm5, ymm18, ymm22, 0x7e # ymm5 = (ymm5 ^ ymm18) | (ymm5 ^ ymm22)
     32a:      	vpternlogd	ymm23, ymm16, ymm21, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm16) | (ymm16 ^ ymm21))
     331:      	vpternlogd	ymm4, ymm21, ymm19, 0xe8 # ymm4 = (ymm4 | ymm21) & ((ymm4 & ymm21) | ymm19)
     338:      	vpternlogd	ymm4, ymm5, ymm23, 0x89 # ymm4 = ~(ymm5 ^ ymm23) & (ymm5 | ~ymm4)
     33f:      	vmovdqu	ymm5, ymmword ptr [rcx + r11 - 0xc0]
     349:      	vmovdqa64	ymm23, ymm16
     34f:      	vpternlogd	ymm4, ymm17, ymm19, 0xe0 # ymm4 = ymm4 & (ymm17 | ymm19)
     356:      	vmovdqu64	ymm17, ymmword ptr [rcx + r11 - 0x8c0]
     35e:      	vmovdqu	ymmword ptr [rdx + r11 - 0x100], ymm4
     368:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 + 0x740]
     372:      	vmovdqa64	ymm19, ymm17
     378:      	vpternlogd	ymm19, ymm5, ymm4, 0x96 # ymm19 = ymm19 ^ ymm5 ^ ymm4
     37f:      	vpternlogd	ymm17, ymm5, ymm4, 0xe8 # ymm17 = (ymm17 | ymm5) & ((ymm17 & ymm5) | ymm4)
     386:      	vmovdqa64	ymm4, ymm18
     38c:      	vpternlogd	ymm4, ymm22, ymm19, 0x96 # ymm4 = ymm4 ^ ymm22 ^ ymm19
     393:      	vpternlogd	ymm18, ymm22, ymm19, 0x7e # ymm18 = (ymm18 ^ ymm22) | (ymm18 ^ ymm19)
     39a:      	vpternlogd	ymm23, ymm21, ymm17, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm21) | (ymm21 ^ ymm17))
     3a1:      	vpternlogd	ymm16, ymm17, ymm4, 0xe8 # ymm16 = (ymm16 | ymm17) & ((ymm16 & ymm17) | ymm4)
     3a8:      	vpternlogd	ymm16, ymm18, ymm23, 0x89 # ymm16 = ~(ymm18 ^ ymm23) & (ymm18 | ~ymm16)
     3af:      	vmovdqu64	ymm18, ymmword ptr [rcx + r11 - 0x8a0]
     3b7:      	vmovdqa64	ymm23, ymm21
     3bd:      	vpternlogd	ymm16, ymm20, ymm4, 0xe0 # ymm16 = ymm16 & (ymm20 | ymm4)
     3c4:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 + 0x760]
     3ce:      	vmovdqu64	ymmword ptr [rdx + r11 - 0xe0], ymm16
     3d6:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 - 0xa0]
     3de:      	vmovdqa64	ymm20, ymm18
     3e4:      	vpternlogd	ymm20, ymm16, ymm4, 0x96 # ymm20 = ymm20 ^ ymm16 ^ ymm4
     3eb:      	vpternlogd	ymm18, ymm16, ymm4, 0xe8 # ymm18 = (ymm18 | ymm16) & ((ymm18 & ymm16) | ymm4)
     3f2:      	vmovdqa64	ymm4, ymm22
     3f8:      	vpternlogd	ymm4, ymm19, ymm20, 0x96 # ymm4 = ymm4 ^ ymm19 ^ ymm20
     3ff:      	vpternlogd	ymm22, ymm19, ymm20, 0x7e # ymm22 = (ymm22 ^ ymm19) | (ymm22 ^ ymm20)
     406:      	vpternlogd	ymm23, ymm17, ymm18, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm17) | (ymm17 ^ ymm18))
     40d:      	vpternlogd	ymm21, ymm18, ymm4, 0xe8 # ymm21 = (ymm21 | ymm18) & ((ymm21 & ymm18) | ymm4)
     414:      	vpternlogd	ymm21, ymm22, ymm23, 0x89 # ymm21 = ~(ymm22 ^ ymm23) & (ymm22 | ~ymm21)
     41b:      	vmovdqa64	ymm22, ymm25
     421:      	vmovdqa64	ymm23, ymm17
     427:      	vpternlogd	ymm21, ymm5, ymm4, 0xe0 # ymm21 = ymm21 & (ymm5 | ymm4)
     42e:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 + 0x780]
     438:      	vmovdqu	ymm5, ymmword ptr [rcx + r11 - 0x80]
     43f:      	vmovdqu64	ymmword ptr [rdx + r11 - 0xc0], ymm21
     447:      	vpternlogd	ymm22, ymm5, ymm4, 0x96 # ymm22 = ymm22 ^ ymm5 ^ ymm4
     44e:      	vpternlogd	ymm25, ymm5, ymm4, 0xe8 # ymm25 = (ymm25 | ymm5) & ((ymm25 & ymm5) | ymm4)
     455:      	vmovdqa64	ymm4, ymm19
     45b:      	vpternlogd	ymm4, ymm20, ymm22, 0x96 # ymm4 = ymm4 ^ ymm20 ^ ymm22
     462:      	vpternlogd	ymm19, ymm20, ymm22, 0x7e # ymm19 = (ymm19 ^ ymm20) | (ymm19 ^ ymm22)
     469:      	vpternlogd	ymm23, ymm18, ymm25, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm18) | (ymm18 ^ ymm25))
     470:      	vpternlogd	ymm17, ymm25, ymm4, 0xe8 # ymm17 = (ymm17 | ymm25) & ((ymm17 & ymm25) | ymm4)
     477:      	vpternlogd	ymm17, ymm19, ymm23, 0x89 # ymm17 = ~(ymm19 ^ ymm23) & (ymm19 | ~ymm17)
     47e:      	vmovdqa64	ymm23, ymm18
     484:      	vpternlogd	ymm17, ymm16, ymm4, 0xe0 # ymm17 = ymm17 & (ymm16 | ymm4)
     48b:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 + 0x7a0]
     495:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 - 0x60]
     49d:      	vmovdqu64	ymmword ptr [rdx + r11 - 0xa0], ymm17
     4a5:      	vmovdqu64	ymm17, ymmword ptr [rcx + r11 - 0x860]
     4ad:      	vmovdqa64	ymm19, ymm17
     4b3:      	vpternlogd	ymm19, ymm16, ymm4, 0x96 # ymm19 = ymm19 ^ ymm16 ^ ymm4
     4ba:      	vpternlogd	ymm17, ymm16, ymm4, 0xe8 # ymm17 = (ymm17 | ymm16) & ((ymm17 & ymm16) | ymm4)
     4c1:      	vmovdqa64	ymm4, ymm20
     4c7:      	vpternlogd	ymm4, ymm22, ymm19, 0x96 # ymm4 = ymm4 ^ ymm22 ^ ymm19
     4ce:      	vpternlogd	ymm20, ymm22, ymm19, 0x7e # ymm20 = (ymm20 ^ ymm22) | (ymm20 ^ ymm19)
     4d5:      	vpternlogd	ymm23, ymm25, ymm17, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm25) | (ymm25 ^ ymm17))
     4dc:      	vpternlogd	ymm18, ymm17, ymm4, 0xe8 # ymm18 = (ymm18 | ymm17) & ((ymm18 & ymm17) | ymm4)
     4e3:      	vpternlogd	ymm18, ymm20, ymm23, 0x89 # ymm18 = ~(ymm20 ^ ymm23) & (ymm20 | ~ymm18)
     4ea:      	vmovdqa64	ymm23, ymm25
     4f0:      	vpternlogd	ymm18, ymm5, ymm4, 0xe0 # ymm18 = ymm18 & (ymm5 | ymm4)
     4f7:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 + 0x7c0]
     501:      	vmovdqu	ymm5, ymmword ptr [rcx + r11 - 0x40]
     508:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x80], ymm18
     510:      	vmovdqu64	ymm18, ymmword ptr [rcx + r11 - 0x840]
     518:      	vmovdqa64	ymm20, ymm18
     51e:      	vpternlogd	ymm20, ymm5, ymm4, 0x96 # ymm20 = ymm20 ^ ymm5 ^ ymm4
     525:      	vpternlogd	ymm18, ymm5, ymm4, 0xe8 # ymm18 = (ymm18 | ymm5) & ((ymm18 & ymm5) | ymm4)
     52c:      	vmovdqa64	ymm4, ymm22
     532:      	vpternlogd	ymm4, ymm19, ymm20, 0x96 # ymm4 = ymm4 ^ ymm19 ^ ymm20
     539:      	vpternlogd	ymm22, ymm19, ymm20, 0x7e # ymm22 = (ymm22 ^ ymm19) | (ymm22 ^ ymm20)
     540:      	vpternlogd	ymm23, ymm17, ymm18, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm17) | (ymm17 ^ ymm18))
     547:      	vpternlogd	ymm25, ymm18, ymm4, 0xe8 # ymm25 = (ymm25 | ymm18) & ((ymm25 & ymm18) | ymm4)
     54e:      	vpternlogd	ymm25, ymm22, ymm23, 0x89 # ymm25 = ~(ymm22 ^ ymm23) & (ymm22 | ~ymm25)
     555:      	vmovdqa64	ymm22, ymm24
     55b:      	vmovdqa64	ymm23, ymm17
     561:      	vpternlogd	ymm25, ymm16, ymm4, 0xe0 # ymm25 = ymm25 & (ymm16 | ymm4)
     568:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 + 0x7e0]
     572:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 - 0x20]
     57a:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x60], ymm25
     582:      	vpternlogd	ymm22, ymm16, ymm4, 0x96 # ymm22 = ymm22 ^ ymm16 ^ ymm4
     589:      	vpternlogd	ymm24, ymm16, ymm4, 0xe8 # ymm24 = (ymm24 | ymm16) & ((ymm24 & ymm16) | ymm4)
     590:      	vmovdqa64	ymm4, ymm19
     596:      	vpternlogd	ymm4, ymm20, ymm22, 0x96 # ymm4 = ymm4 ^ ymm20 ^ ymm22
     59d:      	vpternlogd	ymm19, ymm20, ymm22, 0x7e # ymm19 = (ymm19 ^ ymm20) | (ymm19 ^ ymm22)
     5a4:      	vpternlogd	ymm23, ymm18, ymm24, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm18) | (ymm18 ^ ymm24))
     5ab:      	vpternlogd	ymm17, ymm24, ymm4, 0xe8 # ymm17 = (ymm17 | ymm24) & ((ymm17 & ymm24) | ymm4)
     5b2:      	vpternlogd	ymm17, ymm19, ymm23, 0x89 # ymm17 = ~(ymm19 ^ ymm23) & (ymm19 | ~ymm17)
     5b9:      	vmovdqu64	ymm19, ymmword ptr [rcx + r11]
     5c0:      	vmovdqa64	ymm23, ymm18
     5c6:      	vpternlogd	ymm17, ymm5, ymm4, 0xe0 # ymm17 = ymm17 & (ymm5 | ymm4)
     5cd:      	vmovdqu	ymm4, ymmword ptr [rcx + r11 - 0x800]
     5d7:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x40], ymm17
     5df:      	vmovdqu64	ymm17, ymmword ptr [rcx + r11 + 0x800]
     5e7:      	vmovdqa	ymm5, ymm4
     5eb:      	vpternlogd	ymm5, ymm19, ymm17, 0x96 # ymm5 = ymm5 ^ ymm19 ^ ymm17
     5f2:      	vpternlogd	ymm4, ymm19, ymm17, 0xe8 # ymm4 = (ymm4 | ymm19) & ((ymm4 & ymm19) | ymm17)
     5f9:      	vmovdqa64	ymm17, ymm20
     5ff:      	vpternlogd	ymm17, ymm22, ymm5, 0x96 # ymm17 = ymm17 ^ ymm22 ^ ymm5
     606:      	vpternlogd	ymm20, ymm22, ymm5, 0x7e # ymm20 = (ymm20 ^ ymm22) | (ymm20 ^ ymm5)
     60d:      	vpternlogd	ymm23, ymm24, ymm4, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm24) | (ymm24 ^ ymm4))
     614:      	vpternlogd	ymm18, ymm4, ymm17, 0xe8 # ymm18 = (ymm18 | ymm4) & ((ymm18 & ymm4) | ymm17)
     61b:      	vpternlogd	ymm18, ymm20, ymm23, 0x89 # ymm18 = ~(ymm20 ^ ymm23) & (ymm20 | ~ymm18)
     622:      	vmovdqu64	ymm20, ymmword ptr [rcx + r11 + 0x820]
     62a:      	vmovdqa64	ymm23, ymm24
     630:      	vpternlogd	ymm18, ymm16, ymm17, 0xe0 # ymm18 = ymm18 & (ymm16 | ymm17)
     637:      	vmovdqu64	ymm17, ymmword ptr [rcx + r11 + 0x20]
     63f:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 - 0x7e0]
     647:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x20], ymm18
     64f:      	vmovdqa64	ymm18, ymm16
     655:      	vpternlogd	ymm18, ymm17, ymm20, 0x96 # ymm18 = ymm18 ^ ymm17 ^ ymm20
     65c:      	vpternlogd	ymm16, ymm17, ymm20, 0xe8 # ymm16 = (ymm16 | ymm17) & ((ymm16 & ymm17) | ymm20)
     663:      	vmovdqa64	ymm20, ymm22
     669:      	vpternlogd	ymm20, ymm5, ymm18, 0x96 # ymm20 = ymm20 ^ ymm5 ^ ymm18
     670:      	vpternlogd	ymm22, ymm5, ymm18, 0x7e # ymm22 = (ymm22 ^ ymm5) | (ymm22 ^ ymm18)
     677:      	vpternlogd	ymm23, ymm4, ymm16, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm4) | (ymm4 ^ ymm16))
     67e:      	vpternlogd	ymm24, ymm16, ymm20, 0xe8 # ymm24 = (ymm24 | ymm16) & ((ymm24 & ymm16) | ymm20)
     685:      	vpternlogd	ymm24, ymm22, ymm23, 0x89 # ymm24 = ~(ymm22 ^ ymm23) & (ymm22 | ~ymm24)
     68c:      	vpternlogd	ymm24, ymm19, ymm20, 0xe0 # ymm24 = ymm24 & (ymm19 | ymm20)
     693:      	vmovdqu64	ymmword ptr [rdx + r11], ymm24
     69a:      	add	r11, 0x120
     6a1:      	cmp	r10, 0x36
     6a5:      	jb	0x2d0 <??$sweep@$00$08$0a@@detail@life256@@yaxpeibepeiae@z+0x2d0>
     6ab:      	vprolq	ymm3, ymm3, 0x3f
     6b2:      	vprolq	ymm2, ymm2, 0x3f
     6b9:      	vmovdqa64	ymm19, ymm5
     6bf:      	inc	rax
     6c2:      	add	r8, 0x800
     6c9:      	vpternlogd	ymm19, ymm18, ymm3, 0x96 # ymm19 = ymm19 ^ ymm18 ^ ymm3
     6d0:      	vpternlogd	ymm16, ymm4, ymm2, 0x16 # ymm16 = ymm16 ^ ((ymm16 & ymm4) | (ymm4 ^ ymm2))
     6d7:      	vpternlogd	ymm5, ymm18, ymm3, 0x7e # ymm5 = (ymm5 ^ ymm18) | (ymm5 ^ ymm3)
     6de:      	vpternlogd	ymm4, ymm2, ymm19, 0xe8 # ymm4 = (ymm4 | ymm2) & ((ymm4 & ymm2) | ymm19)
     6e5:      	vpternlogd	ymm4, ymm5, ymm16, 0x89 # ymm4 = ~(ymm5 ^ ymm16) & (ymm5 | ~ymm4)
     6ec:      	vpternlogd	ymm17, ymm19, ymm4, 0xa8 # ymm17 = ymm4 & (ymm17 | ymm19)
     6f3:      	vmovdqu64	ymmword ptr [rdx + r9 + 0x7e0], ymm17
     6fb:      	cmp	rax, 0x7f
     6ff:      	jne	0x240 <??$sweep@$00$08$0a@@detail@life256@@yaxpeibepeiae@z+0x240>
     705:      	vmovdqu	ymm3, ymmword ptr [rcx + 0x3f7e0]
     70d:      	vpermq	ymm2, ymmword ptr [rcx + 0x7e0], 0x39 # ymm2 = mem[1,2,3,0]
     717:      	vpermq	ymm5, ymmword ptr [rcx], 0x39 # ymm5 = mem[1,2,3,0]
     71d:      	mov	rax, -0x3
     724:      	xor	r8d, r8d
     727:      	vmovdqa	ymm4, ymm3
     72b:      	vpternlogd	ymm3, ymm1, ymm2, 0xe8 # ymm3 = (ymm3 | ymm1) & ((ymm3 & ymm1) | ymm2)
     732:      	vpternlogd	ymm4, ymm1, ymm2, 0x96 # ymm4 = ymm4 ^ ymm1 ^ ymm2
     739:      	vprolq	ymm1, ymm3, 0x1
     740:      	vmovdqu	ymm3, ymmword ptr [rcx + 0x3f000]
     748:      	vprolq	ymm2, ymm4, 0x1
     74f:      	vmovdqa	ymm4, ymm3
     753:      	vpternlogd	ymm4, ymm0, ymm5, 0x96 # ymm4 = ymm4 ^ ymm0 ^ ymm5
     75a:      	vpternlogd	ymm3, ymm0, ymm5, 0xe8 # ymm3 = (ymm3 | ymm0) & ((ymm3 & ymm0) | ymm5)
     761:      	vmovdqa64	ymm16, ymm4
     767:      	vmovdqa	ymm5, ymm3
     76b:      	nop	dword ptr [rax + rax]
     770:      	vmovdqu64	ymm18, ymmword ptr [rcx + r8 + 0x3f020]
     77b:      	vmovdqu64	ymm17, ymmword ptr [rcx + r8 + 0x3f820]
     786:      	vpermq	ymm19, ymmword ptr [rcx + r8 + 0x20], 0x39 # ymm19 = mem[1,2,3,0]
     78f:      	vmovdqa64	ymm21, ymm1
     795:      	add	rax, 0x3
     799:      	vmovdqa64	ymm20, ymm18
     79f:      	vpternlogd	ymm20, ymm17, ymm19, 0x96 # ymm20 = ymm20 ^ ymm17 ^ ymm19
     7a6:      	vpternlogd	ymm18, ymm17, ymm19, 0xe8 # ymm18 = (ymm18 | ymm17) & ((ymm18 & ymm17) | ymm19)
     7ad:      	vmovdqa64	ymm19, ymm2
     7b3:      	vpternlogd	ymm19, ymm16, ymm20, 0x96 # ymm19 = ymm19 ^ ymm16 ^ ymm20
     7ba:      	vpternlogd	ymm2, ymm16, ymm20, 0x7e # ymm2 = (ymm2 ^ ymm16) | (ymm2 ^ ymm20)
     7c1:      	vpternlogd	ymm21, ymm5, ymm18, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm5) | (ymm5 ^ ymm18))
     7c8:      	vpternlogd	ymm1, ymm18, ymm19, 0xe8 # ymm1 = (ymm1 | ymm18) & ((ymm1 & ymm18) | ymm19)
     7cf:      	vpternlogd	ymm1, ymm2, ymm21, 0x89 # ymm1 = ~(ymm2 ^ ymm21) & (ymm2 | ~ymm1)
     7d6:      	vmovdqa64	ymm21, ymm5
     7dc:      	vpternlogd	ymm1, ymm0, ymm19, 0xe0 # ymm1 = ymm1 & (ymm0 | ymm19)
     7e3:      	vmovdqu64	ymm19, ymmword ptr [rcx + r8 + 0x3f840]
     7ee:      	vpermq	ymm0, ymmword ptr [rcx + r8 + 0x40], 0x39 # ymm0 = mem[1,2,3,0]
     7f6:      	vmovdqu	ymmword ptr [rdx + r8 + 0x3f800], ymm1
     800:      	vmovdqu	ymm1, ymmword ptr [rcx + r8 + 0x3f040]
     80a:      	vmovdqa	ymm2, ymm1
     80e:      	vpternlogd	ymm2, ymm19, ymm0, 0x96 # ymm2 = ymm2 ^ ymm19 ^ ymm0
     815:      	vpternlogd	ymm1, ymm19, ymm0, 0xe8 # ymm1 = (ymm1 | ymm19) & ((ymm1 & ymm19) | ymm0)
     81c:      	vmovdqa64	ymm0, ymm16
     822:      	vpternlogd	ymm0, ymm20, ymm2, 0x96 # ymm0 = ymm0 ^ ymm20 ^ ymm2
     829:      	vpternlogd	ymm16, ymm20, ymm2, 0x7e # ymm16 = (ymm16 ^ ymm20) | (ymm16 ^ ymm2)
     830:      	vpternlogd	ymm21, ymm18, ymm1, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm18) | (ymm18 ^ ymm1))
     837:      	vpternlogd	ymm5, ymm1, ymm0, 0xe8 # ymm5 = (ymm5 | ymm1) & ((ymm5 & ymm1) | ymm0)
     83e:      	vpternlogd	ymm5, ymm16, ymm21, 0x89 # ymm5 = ~(ymm16 ^ ymm21) & (ymm16 | ~ymm5)
     845:      	vmovdqa64	ymm21, ymm18
     84b:      	vpternlogd	ymm5, ymm17, ymm0, 0xe0 # ymm5 = ymm5 & (ymm17 | ymm0)
     852:      	vmovdqu	ymm0, ymmword ptr [rcx + r8 + 0x3f860]
     85c:      	vpermq	ymm17, ymmword ptr [rcx + r8 + 0x60], 0x39 # ymm17 = mem[1,2,3,0]
     865:      	vmovdqu	ymmword ptr [rdx + r8 + 0x3f820], ymm5
     86f:      	vmovdqu	ymm5, ymmword ptr [rcx + r8 + 0x3f060]
     879:      	vmovdqa64	ymm16, ymm5
     87f:      	vpternlogd	ymm16, ymm0, ymm17, 0x96 # ymm16 = ymm16 ^ ymm0 ^ ymm17
     886:      	vpternlogd	ymm5, ymm0, ymm17, 0xe8 # ymm5 = (ymm5 | ymm0) & ((ymm5 & ymm0) | ymm17)
     88d:      	vmovdqa64	ymm17, ymm20
     893:      	vpternlogd	ymm17, ymm2, ymm16, 0x96 # ymm17 = ymm17 ^ ymm2 ^ ymm16
     89a:      	vpternlogd	ymm20, ymm2, ymm16, 0x7e # ymm20 = (ymm20 ^ ymm2) | (ymm20 ^ ymm16)
     8a1:      	vpternlogd	ymm21, ymm1, ymm5, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm1) | (ymm1 ^ ymm5))
     8a8:      	vpternlogd	ymm18, ymm5, ymm17, 0xe8 # ymm18 = (ymm18 | ymm5) & ((ymm18 & ymm5) | ymm17)
     8af:      	vpternlogd	ymm18, ymm20, ymm21, 0x89 # ymm18 = ~(ymm20 ^ ymm21) & (ymm20 | ~ymm18)
     8b6:      	vpternlogd	ymm18, ymm19, ymm17, 0xe0 # ymm18 = ymm18 & (ymm19 | ymm17)
     8bd:      	vmovdqu64	ymmword ptr [rdx + r8 + 0x3f840], ymm18
     8c8:      	add	r8, 0x60
     8cc:      	cmp	rax, 0x3c
     8d0:      	jb	0x770 <??$sweep@$00$08$0a@@detail@life256@@yaxpeibepeiae@z+0x770>
     8d6:      	vprolq	ymm4, ymm4, 0x3f
     8dd:      	vprolq	ymm3, ymm3, 0x3f
     8e4:      	vmovdqa64	ymm17, ymm2
     8ea:      	vpternlogd	ymm17, ymm16, ymm4, 0x96 # ymm17 = ymm17 ^ ymm16 ^ ymm4
     8f1:      	vpternlogd	ymm5, ymm1, ymm3, 0x16 # ymm5 = ymm5 ^ ((ymm5 & ymm1) | (ymm1 ^ ymm3))
     8f8:      	vpternlogd	ymm2, ymm16, ymm4, 0x7e # ymm2 = (ymm2 ^ ymm16) | (ymm2 ^ ymm4)
     8ff:      	vpternlogd	ymm1, ymm3, ymm17, 0xe8 # ymm1 = (ymm1 | ymm3) & ((ymm1 & ymm3) | ymm17)
     906:      	vpternlogd	ymm1, ymm2, ymm5, 0x89 # ymm1 = ~(ymm2 ^ ymm5) & (ymm2 | ~ymm1)
     90d:      	vpternlogd	ymm0, ymm17, ymm1, 0xa8 # ymm0 = ymm1 & (ymm0 | ymm17)
     914:      	vmovdqu	ymmword ptr [rdx + 0x3ffe0], ymm0
     91c:      	vzeroupper
     91f:      	ret

disassembly of section .text:

0000000000000000 <??$convert@$00@detail@life256@@yaxpeibepeiae@z>:
       0:      	push	rbp
       1:      	sub	rsp, 0x830
       8:      	lea	rbp, [rsp + 0x80]
      10:      	and	rsp, -0x40
      14:      	vmovdqa	ymm0, ymmword ptr [rip] # 0x1c <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x1c>
      1c:      	vmovdqa	ymm1, ymmword ptr [rip] # 0x24 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x24>
      24:      	vmovdqa	ymm2, ymmword ptr [rip] # 0x2c <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x2c>
      2c:      	vmovdqa	ymm3, ymmword ptr [rip] # 0x34 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x34>
      34:      	vmovdqa	ymm4, ymmword ptr [rip] # 0x3c <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x3c>
      3c:      	vpbroadcastq	ymm5, qword ptr [rip] # 0x45 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x45>
      45:      	vmovdqa64	ymm16, ymmword ptr [rip] # 0x4f <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x4f>
      4f:      	vmovdqa64	ymm17, ymmword ptr [rip] # 0x59 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x59>
      59:      	vmovdqa64	ymm18, ymmword ptr [rip] # 0x63 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x63>
      63:      	add	rcx, 0xe0
      6a:      	add	rdx, 0x30020
      71:      	xor	eax, eax
      73:      	nop	word ptr cs:[rax + rax]
      80:      	xor	r8d, r8d
      83:      	nop	word ptr cs:[rax + rax]
      90:      	vmovdqu64	ymm19, ymmword ptr [rcx + 8*r8 - 0xe0]
      98:      	vmovdqu64	ymm21, ymmword ptr [rcx + 8*r8 - 0xc0]
      a0:      	vmovdqu64	ymm22, ymmword ptr [rcx + 8*r8 - 0xa0]
      a8:      	vmovdqu64	ymm23, ymmword ptr [rcx + 8*r8 - 0x80]
      b0:      	vmovdqu64	ymm20, ymmword ptr [rcx + 8*r8 - 0x60]
      b8:      	vmovdqu64	ymm24, ymmword ptr [rcx + 8*r8 - 0x40]
      c0:      	vmovdqu64	ymm25, ymmword ptr [rcx + 8*r8 - 0x20]
      c8:      	vmovdqu64	ymm26, ymmword ptr [rcx + 8*r8]
      cf:      	vmovdqa64	ymm27, ymm19
      d5:      	vpermt2b	ymm27, ymm0, ymm21
      db:      	vpermt2b	ymm19, ymm1, ymm21
      e1:      	vmovdqa64	ymm21, ymm22
      e7:      	vpermt2b	ymm21, ymm0, ymm23
      ed:      	vpermt2b	ymm22, ymm1, ymm23
      f3:      	vmovdqa64	ymm23, ymm20
      f9:      	vpermt2b	ymm23, ymm0, ymm24
      ff:      	vpermt2b	ymm20, ymm1, ymm24
     105:      	vmovdqa64	ymm24, ymm25
     10b:      	vpermt2b	ymm24, ymm0, ymm26
     111:      	vpermt2b	ymm25, ymm1, ymm26
     117:      	vmovdqa64	ymm26, ymm27
     11d:      	vpermt2w	ymm26, ymm2, ymm21
     123:      	vpermt2w	ymm27, ymm3, ymm21
     129:      	vmovdqa64	ymm21, ymm19
     12f:      	vpermt2w	ymm21, ymm2, ymm22
     135:      	vpermt2w	ymm19, ymm3, ymm22
     13b:      	vmovdqa64	ymm22, ymm23
     141:      	vpermt2w	ymm22, ymm2, ymm24
     147:      	vpermt2w	ymm23, ymm3, ymm24
     14d:      	vmovdqa64	ymm24, ymm20
     153:      	vpermt2w	ymm24, ymm2, ymm25
     159:      	vpermt2w	ymm20, ymm3, ymm25
     15f:      	vmovdqa64	ymm25, ymm22
     165:      	vpermt2b	ymm25, ymm4, ymm26
     16b:      	vpermt2b	ymm22, ymm16, ymm26
     171:      	vgf2p8affineqb	ymm25, ymm5, ymm25, 0x0
     178:      	vgf2p8affineqb	ymm22, ymm5, ymm22, 0x0
     17f:      	vmovdqa64	ymmword ptr [rsp + r8], ymm25
     186:      	vmovdqa64	ymm25, ymm24
     18c:      	vpermt2b	ymm25, ymm4, ymm21
     192:      	vpermt2b	ymm24, ymm16, ymm21
     198:      	vgf2p8affineqb	ymm25, ymm5, ymm25, 0x0
     19f:      	vgf2p8affineqb	ymm21, ymm5, ymm24, 0x0
     1a6:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x100], ymm25
     1ae:      	vmovdqa64	ymm25, ymm23
     1b4:      	vpermt2b	ymm25, ymm4, ymm27
     1ba:      	vpermt2b	ymm23, ymm16, ymm27
     1c0:      	vgf2p8affineqb	ymm25, ymm5, ymm25, 0x0
     1c7:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x200], ymm25
     1cf:      	vmovdqa64	ymm25, ymm20
     1d5:      	vpermt2b	ymm25, ymm4, ymm19
     1db:      	vpermt2b	ymm20, ymm16, ymm19
     1e1:      	vgf2p8affineqb	ymm25, ymm5, ymm25, 0x0
     1e8:      	vgf2p8affineqb	ymm19, ymm5, ymm20, 0x0
     1ef:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x300], ymm25
     1f7:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x400], ymm22
     1ff:      	vgf2p8affineqb	ymm22, ymm5, ymm23, 0x0
     206:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x500], ymm21
     20e:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x600], ymm22
     216:      	vmovdqa64	ymmword ptr [rsp + r8 + 0x700], ymm19
     21e:      	add	r8, 0x20
     222:      	cmp	r8, 0x100
     229:      	jne	0x90 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x90>
     22f:      	xor	r8d, r8d
     232:      	nop	word ptr cs:[rax + rax]
     240:      	vmovdqa64	ymm19, ymmword ptr [rsp + 4*r8]
     247:      	vmovdqa64	ymm20, ymmword ptr [rsp + 4*r8 + 0x20]
     24f:      	vmovdqa64	ymm21, ymmword ptr [rsp + 4*r8 + 0x40]
     257:      	vmovdqa64	ymm22, ymmword ptr [rsp + 4*r8 + 0x60]
     25f:      	vmovdqa64	ymm24, ymmword ptr [rsp + 4*r8 + 0xa0]
     267:      	vmovdqa64	ymm23, ymm19
     26d:      	vpermt2b	ymm23, ymm0, ymm20
     273:      	vpermt2b	ymm19, ymm1, ymm20
     279:      	vmovdqa64	ymm20, ymm21
     27f:      	vpermt2b	ymm20, ymm0, ymm22
     285:      	vpermt2b	ymm21, ymm1, ymm22
     28b:      	vmovdqa64	ymm22, ymmword ptr [rsp + 4*r8 + 0x80]
     293:      	vmovdqa64	ymm25, ymm22
     299:      	vpermt2b	ymm22, ymm1, ymm24
     29f:      	vpermt2b	ymm25, ymm0, ymm24
     2a5:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xa0], ymm22
     2ad:      	vmovdqa64	ymm22, ymmword ptr [rsp + 4*r8 + 0xc0]
     2b5:      	vmovdqa64	ymm24, ymmword ptr [rsp + 4*r8 + 0xe0]
     2bd:      	vmovdqa64	ymm26, ymm22
     2c3:      	vpermt2b	ymm22, ymm1, ymm24
     2c9:      	vpermt2b	ymm26, ymm0, ymm24
     2cf:      	vmovdqa64	ymm24, ymm23
     2d5:      	vpermt2w	ymm24, ymm2, ymm20
     2db:      	vpermt2w	ymm23, ymm3, ymm20
     2e1:      	vmovdqa64	ymm20, ymm19
     2e7:      	vpermt2w	ymm20, ymm2, ymm21
     2ed:      	vpermt2w	ymm19, ymm3, ymm21
     2f3:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xe0], ymm22
     2fb:      	vmovdqa64	ymmword ptr [rsp + 4*r8], ymm24
     302:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x40], ymm23
     30a:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x20], ymm20
     312:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x60], ymm19
     31a:      	vmovdqa64	ymm19, ymm25
     320:      	vpermt2w	ymm19, ymm2, ymm26
     326:      	vpermt2w	ymm25, ymm3, ymm26
     32c:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x80], ymm19
     334:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xc0], ymm25
     33c:      	vmovdqa64	ymm21, ymmword ptr [rsp + 4*r8 + 0xa0]
     344:      	vmovdqa64	ymm23, ymm21
     34a:      	vpermt2w	ymm23, ymm2, ymm22
     350:      	vpermt2w	ymm21, ymm3, ymm22
     356:      	vmovdqa64	ymm22, ymm24
     35c:      	vpermt2d	ymm22, ymm17, ymm19
     362:      	vpermt2d	ymm24, ymm18, ymm19
     368:      	vmovdqa64	ymm19, ymm20
     36e:      	vpermt2d	ymm19, ymm17, ymm23
     374:      	vpermt2d	ymm20, ymm18, ymm23
     37a:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xa0], ymm23
     382:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xe0], ymm21
     38a:      	vmovdqa64	ymmword ptr [rsp + 4*r8], ymm22
     391:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x80], ymm24
     399:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x20], ymm19
     3a1:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xa0], ymm20
     3a9:      	vmovdqa64	ymm19, ymmword ptr [rsp + 4*r8 + 0x40]
     3b1:      	vmovdqa64	ymm20, ymm19
     3b7:      	vpermt2d	ymm20, ymm17, ymm25
     3bd:      	vpermt2d	ymm19, ymm18, ymm25
     3c3:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x40], ymm20
     3cb:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xc0], ymm19
     3d3:      	vmovdqa64	ymm19, ymmword ptr [rsp + 4*r8 + 0x60]
     3db:      	vmovdqa64	ymm20, ymm19
     3e1:      	vpermt2d	ymm20, ymm17, ymm21
     3e7:      	vpermt2d	ymm19, ymm18, ymm21
     3ed:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x60], ymm20
     3f5:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xe0], ymm19
     3fd:      	vmovdqa64	ymm20, ymmword ptr [rsp + 4*r8 + 0x20]
     405:      	vmovdqa64	ymm21, ymmword ptr [rsp + 4*r8]
     40c:      	vmovdqa64	ymm23, ymmword ptr [rsp + 4*r8 + 0x40]
     414:      	vpunpcklqdq	ymm22, ymm21, ymm20 # ymm22 = ymm21[0],ymm20[0],ymm21[2],ymm20[2]
     41a:      	vpunpckhqdq	ymm20, ymm21, ymm20 # ymm20 = ymm21[1],ymm20[1],ymm21[3],ymm20[3]
     420:      	vmovdqa64	ymm21, ymmword ptr [rsp + 4*r8 + 0x60]
     428:      	vpunpcklqdq	ymm24, ymm23, ymm21 # ymm24 = ymm23[0],ymm21[0],ymm23[2],ymm21[2]
     42e:      	vpunpckhqdq	ymm21, ymm23, ymm21 # ymm21 = ymm23[1],ymm21[1],ymm23[3],ymm21[3]
     434:      	vinserti32x4	ymm23, ymm22, xmm24, 0x1
     43b:      	vinserti32x4	ymm25, ymm20, xmm21, 0x1
     442:      	vshufi64x2	ymm22, ymm22, ymm24, 0x3 # ymm22 = ymm22[2,3],ymm24[2,3]
     449:      	vshufi64x2	ymm20, ymm20, ymm21, 0x3 # ymm20 = ymm20[2,3],ymm21[2,3]
     450:      	vmovdqa64	ymmword ptr [rsp + 4*r8], ymm23
     457:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x20], ymm25
     45f:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x30020], ymm23
     46a:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x20020], ymm25
     475:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x40], ymm22
     47d:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x60], ymm20
     485:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x10020], ymm22
     490:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x20], ymm20
     498:      	vmovdqa64	ymm20, ymmword ptr [rsp + 4*r8 + 0x80]
     4a0:      	vmovdqa64	ymm21, ymmword ptr [rsp + 4*r8 + 0xa0]
     4a8:      	vmovdqa64	ymm22, ymmword ptr [rsp + 4*r8 + 0xc0]
     4b0:      	vpunpcklqdq	ymm23, ymm20, ymm21 # ymm23 = ymm20[0],ymm21[0],ymm20[2],ymm21[2]
     4b6:      	vpunpckhqdq	ymm20, ymm20, ymm21 # ymm20 = ymm20[1],ymm21[1],ymm20[3],ymm21[3]
     4bc:      	vpunpcklqdq	ymm21, ymm22, ymm19 # ymm21 = ymm22[0],ymm19[0],ymm22[2],ymm19[2]
     4c2:      	vpunpckhqdq	ymm19, ymm22, ymm19 # ymm19 = ymm22[1],ymm19[1],ymm22[3],ymm19[3]
     4c8:      	vinserti32x4	ymm22, ymm23, xmm21, 0x1
     4cf:      	vinserti32x4	ymm24, ymm20, xmm19, 0x1
     4d6:      	vshufi64x2	ymm21, ymm23, ymm21, 0x3 # ymm21 = ymm23[2,3],ymm21[2,3]
     4dd:      	vshufi64x2	ymm19, ymm20, ymm19, 0x3 # ymm19 = ymm20[2,3],ymm19[2,3]
     4e4:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0x80], ymm22
     4ec:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xa0], ymm24
     4f4:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x30000], ymm22
     4ff:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x20000], ymm24
     50a:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xc0], ymm21
     512:      	vmovdqu64	ymmword ptr [rdx + r8 - 0x10000], ymm21
     51d:      	vmovdqa64	ymmword ptr [rsp + 4*r8 + 0xe0], ymm19
     525:      	vmovdqu64	ymmword ptr [rdx + r8], ymm19
     52c:      	add	r8, 0x40
     530:      	cmp	r8, 0x200
     537:      	jne	0x240 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x240>
     53d:      	inc	rax
     540:      	add	rcx, 0x800
     547:      	add	rdx, 0x200
     54e:      	cmp	rax, 0x80
     554:      	jne	0x80 <??$convert@$00@detail@life256@@yaxpeibepeiae@z+0x80>
     55a:      	lea	rsp, [rbp + 0x7b0]
     561:      	pop	rbp
     562:      	vzeroupper
     565:      	ret

disassembly of section .text:

0000000000000000 <??$sweep@$01$06$0a@@detail@life256@@yaxpeibepeiae@z>:
       0:      	vmovdqu	ymm1, ymmword ptr [rcx + 0x3ffe0]
       8:      	vmovdqu	ymm0, ymmword ptr [rcx + 0xfe0]
      10:      	vmovdqu	ymm2, ymmword ptr [rcx + 0x7e0]
      18:      	vmovdqu64	ymm16, ymmword ptr [rcx + 0x800]
      1f:      	vmovdqu64	ymm17, ymmword ptr [rcx]
      25:      	mov	rax, -0x3
      2c:      	xor	r8d, r8d
      2f:      	vpermq	ymm4, ymm1, 0x93        # ymm4 = ymm1[3,0,1,2]
      35:      	vmovdqa	ymm3, ymm4
      39:      	vpternlogd	ymm3, ymm2, ymm0, 0x96 # ymm3 = ymm3 ^ ymm2 ^ ymm0
      40:      	vpternlogd	ymm4, ymm2, ymm0, 0xe8 # ymm4 = (ymm4 | ymm2) & ((ymm4 & ymm2) | ymm0)
      47:      	vmovdqu	ymm0, ymmword ptr [rcx + 0x3f800]
      4f:      	vprolq	ymm2, ymm4, 0x1
      56:      	vprolq	ymm3, ymm3, 0x1
      5d:      	vpermq	ymm4, ymm0, 0x93        # ymm4 = ymm0[3,0,1,2]
      63:      	vmovdqa	ymm5, ymm4
      67:      	vpternlogd	ymm5, ymm17, ymm16, 0x96 # ymm5 = ymm5 ^ ymm17 ^ ymm16
      6e:      	vpternlogd	ymm4, ymm17, ymm16, 0xe8 # ymm4 = (ymm4 | ymm17) & ((ymm4 & ymm17) | ymm16)
      75:      	vmovdqa64	ymm18, ymm5
      7b:      	vmovdqa64	ymm16, ymm4
      81:      	nop	word ptr cs:[rax + rax]
      90:      	vpermq	ymm21, ymmword ptr [rcx + r8 + 0x3f820], 0x93 # ymm21 = mem[3,0,1,2]
      9c:      	vmovdqu64	ymm19, ymmword ptr [rcx + r8 + 0x820]
      a4:      	vmovdqu64	ymm20, ymmword ptr [rcx + r8 + 0x20]
      ac:      	vmovdqa64	ymm23, ymm2
      b2:      	add	rax, 0x3
      b6:      	vmovdqa64	ymm22, ymm21
      bc:      	vpternlogd	ymm22, ymm20, ymm19, 0x96 # ymm22 = ymm22 ^ ymm20 ^ ymm19
      c3:      	vpternlogd	ymm21, ymm20, ymm19, 0xe8 # ymm21 = (ymm21 | ymm20) & ((ymm21 & ymm20) | ymm19)
      ca:      	vmovdqa64	ymm19, ymm3
      d0:      	vpternlogd	ymm19, ymm18, ymm22, 0x96 # ymm19 = ymm19 ^ ymm18 ^ ymm22
      d7:      	vpternlogd	ymm3, ymm18, ymm22, 0x7e # ymm3 = (ymm3 ^ ymm18) | (ymm3 ^ ymm22)
      de:      	vpternlogd	ymm23, ymm16, ymm21, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm16) | (ymm16 ^ ymm21))
      e5:      	vpternlogd	ymm2, ymm21, ymm19, 0xe8 # ymm2 = (ymm2 | ymm21) & ((ymm2 & ymm21) | ymm19)
      ec:      	vpternlogd	ymm2, ymm3, ymm23, 0x89 # ymm2 = ~(ymm3 ^ ymm23) & (ymm3 | ~ymm2)
      f3:      	vmovdqa64	ymm23, ymm16
      f9:      	vpternlogd	ymm2, ymm17, ymm19, 0xe0 # ymm2 = ymm2 & (ymm17 | ymm19)
     100:      	vmovdqu64	ymm17, ymmword ptr [rcx + r8 + 0x840]
     108:      	vmovdqu64	ymm19, ymmword ptr [rcx + r8 + 0x40]
     110:      	vmovdqu	ymmword ptr [rdx + r8], ymm2
     116:      	vpermq	ymm2, ymmword ptr [rcx + r8 + 0x3f840], 0x93 # ymm2 = mem[3,0,1,2]
     121:      	vmovdqa	ymm3, ymm2
     125:      	vpternlogd	ymm3, ymm19, ymm17, 0x96 # ymm3 = ymm3 ^ ymm19 ^ ymm17
     12c:      	vpternlogd	ymm2, ymm19, ymm17, 0xe8 # ymm2 = (ymm2 | ymm19) & ((ymm2 & ymm19) | ymm17)
     133:      	vmovdqa64	ymm17, ymm18
     139:      	vpternlogd	ymm17, ymm22, ymm3, 0x96 # ymm17 = ymm17 ^ ymm22 ^ ymm3
     140:      	vpternlogd	ymm18, ymm22, ymm3, 0x7e # ymm18 = (ymm18 ^ ymm22) | (ymm18 ^ ymm3)
     147:      	vpternlogd	ymm23, ymm21, ymm2, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm21) | (ymm21 ^ ymm2))
     14e:      	vpternlogd	ymm16, ymm2, ymm17, 0xe8 # ymm16 = (ymm16 | ymm2) & ((ymm16 & ymm2) | ymm17)
     155:      	vpternlogd	ymm16, ymm18, ymm23, 0x89 # ymm16 = ~(ymm18 ^ ymm23) & (ymm18 | ~ymm16)
     15c:      	vmovdqa64	ymm23, ymm21
     162:      	vpternlogd	ymm16, ymm20, ymm17, 0xe0 # ymm16 = ymm16 & (ymm20 | ymm17)
     169:      	vmovdqu64	ymm20, ymmword ptr [rcx + r8 + 0x860]
     171:      	vmovdqu64	ymm17, ymmword ptr [rcx + r8 + 0x60]
     179:      	vmovdqu64	ymmword ptr [rdx + r8 + 0x20], ymm16
     181:      	vpermq	ymm16, ymmword ptr [rcx + r8 + 0x3f860], 0x93 # ymm16 = mem[3,0,1,2]
     18d:      	vmovdqa64	ymm18, ymm16
     193:      	vpternlogd	ymm18, ymm17, ymm20, 0x96 # ymm18 = ymm18 ^ ymm17 ^ ymm20
     19a:      	vpternlogd	ymm16, ymm17, ymm20, 0xe8 # ymm16 = (ymm16 | ymm17) & ((ymm16 & ymm17) | ymm20)
     1a1:      	vmovdqa64	ymm20, ymm22
     1a7:      	vpternlogd	ymm20, ymm3, ymm18, 0x96 # ymm20 = ymm20 ^ ymm3 ^ ymm18
     1ae:      	vpternlogd	ymm22, ymm3, ymm18, 0x7e # ymm22 = (ymm22 ^ ymm3) | (ymm22 ^ ymm18)
     1b5:      	vpternlogd	ymm23, ymm2, ymm16, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm2) | (ymm2 ^ ymm16))
     1bc:      	vpternlogd	ymm21, ymm16, ymm20, 0xe8 # ymm21 = (ymm21 | ymm16) & ((ymm21 & ymm16) | ymm20)
     1c3:      	vpternlogd	ymm21, ymm22, ymm23, 0x89 # ymm21 = ~(ymm22 ^ ymm23) & (ymm22 | ~ymm21)
     1ca:      	vpternlogd	ymm21, ymm19, ymm20, 0xe0 # ymm21 = ymm21 & (ymm19 | ymm20)
     1d1:      	vmovdqu64	ymmword ptr [rdx + r8 + 0x40], ymm21
     1d9:      	add	r8, 0x60
     1dd:      	cmp	rax, 0x3c
     1e1:      	jb	0x90 <??$sweep@$01$06$0a@@detail@life256@@yaxpeibepeiae@z+0x90>
     1e7:      	vprolq	ymm5, ymm5, 0x3f
     1ee:      	vprolq	ymm4, ymm4, 0x3f
     1f5:      	vmovdqa64	ymm19, ymm3
     1fb:      	mov	r8d, 0x1
     201:      	mov	eax, 0x10c0
     206:      	vpternlogd	ymm19, ymm18, ymm5, 0x96 # ymm19 = ymm19 ^ ymm18 ^ ymm5
     20d:      	vpternlogd	ymm16, ymm2, ymm4, 0x16 # ymm16 = ymm16 ^ ((ymm16 & ymm2) | (ymm2 ^ ymm4))
     214:      	vpternlogd	ymm3, ymm18, ymm5, 0x7e # ymm3 = (ymm3 ^ ymm18) | (ymm3 ^ ymm5)
     21b:      	vpternlogd	ymm2, ymm4, ymm19, 0xe8 # ymm2 = (ymm2 | ymm4) & ((ymm2 & ymm4) | ymm19)
     222:      	vpternlogd	ymm2, ymm3, ymm16, 0x89 # ymm2 = ~(ymm3 ^ ymm16) & (ymm3 | ~ymm2)
     229:      	vpternlogd	ymm17, ymm19, ymm2, 0xa8 # ymm17 = ymm2 & (ymm17 | ymm19)
     230:      	vmovdqu64	ymmword ptr [rdx + 0x7e0], ymm17
     237:      	nop	word ptr [rax + rax]
     240:      	mov	r9, r8
     243:      	shl	r9, 0xb
     247:      	mov	r10, -0x7
     24e:      	mov	r11, rax
     251:      	vmovdqu	ymm4, ymmword ptr [rcx + r9 - 0x20]
     258:      	vmovdqu	ymm2, ymmword ptr [rcx + r9 + 0xfe0]
     262:      	vmovdqu	ymm3, ymmword ptr [rcx + r9 + 0x7e0]
     26c:      	vmovdqu64	ymm20, ymmword ptr [rcx + r9 + 0x800]
     274:      	vmovdqu64	ymm25, ymmword ptr [rcx + r9]
     27b:      	vmovdqa	ymm5, ymm4
     27f:      	vpternlogd	ymm4, ymm3, ymm2, 0xe8 # ymm4 = (ymm4 | ymm3) & ((ymm4 & ymm3) | ymm2)
     286:      	vpternlogd	ymm5, ymm3, ymm2, 0x96 # ymm5 = ymm5 ^ ymm3 ^ ymm2
     28d:      	vprolq	ymm18, ymm4, 0x1
     294:      	vmovdqu	ymm4, ymmword ptr [rcx + r9 + 0x17e0]
     29e:      	vprolq	ymm19, ymm5, 0x1
     2a5:      	vmovdqa	ymm5, ymm3
     2a9:      	vpternlogd	ymm5, ymm2, ymm4, 0x96 # ymm5 = ymm5 ^ ymm2 ^ ymm4
     2b0:      	vpternlogd	ymm3, ymm2, ymm4, 0xe8 # ymm3 = (ymm3 | ymm2) & ((ymm3 & ymm2) | ymm4)
     2b7:      	vmovdqu	ymm4, ymmword ptr [rcx + r9 - 0x800]
     2c1:      	vmovdqu	ymm2, ymmword ptr [rcx + r9 + 0x1000]
     2cb:      	vprolq	ymm17, ymm5, 0x1
     2d2:      	vprolq	ymm16, ymm3, 0x1
     2d9:      	vmovdqa64	ymm3, ymm25
     2df:      	vmovdqa	ymm5, ymm4
     2e3:      	vpternlogd	ymm3, ymm20, ymm2, 0x96 # ymm3 = ymm3 ^ ymm20 ^ ymm2
     2ea:      	vpternlogd	ymm5, ymm25, ymm20, 0x96 # ymm5 = ymm5 ^ ymm25 ^ ymm20
     2f1:      	vpternlogd	ymm4, ymm25, ymm20, 0xe8 # ymm4 = (ymm4 | ymm25) & ((ymm4 & ymm25) | ymm20)
     2f8:      	vpternlogd	ymm2, ymm20, ymm25, 0xe8 # ymm2 = (ymm2 | ymm20) & ((ymm2 & ymm20) | ymm25)
     2ff:      	vmovdqa64	ymm21, ymm2
     305:      	vmovdqa64	ymm22, ymm3
     30b:      	vmovdqa64	ymm23, ymm4
     311:      	vmovdqa64	ymm24, ymm5
     317:      	nop	word ptr [rax + rax]
     320:      	vmovdqu64	ymm26, ymmword ptr [rcx + r11 - 0x10a0]
     32b:      	vmovdqu64	ymm29, ymmword ptr [rcx + r11 - 0xa0]
     333:      	vmovdqu64	ymm30, ymmword ptr [rcx + r11 - 0x8a0]
     33b:      	vmovdqa64	ymm28, ymm19
     341:      	vmovdqa64	ymm31, ymm18
     347:      	add	r10, 0x7
     34b:      	vmovdqa64	ymm27, ymm26
     351:      	vpternlogd	ymm27, ymm30, ymm29, 0x96 # ymm27 = ymm27 ^ ymm30 ^ ymm29
     358:      	vpternlogd	ymm26, ymm30, ymm29, 0xe8 # ymm26 = (ymm26 | ymm30) & ((ymm26 & ymm30) | ymm29)
     35f:      	vpternlogd	ymm28, ymm24, ymm27, 0x96 # ymm28 = ymm28 ^ ymm24 ^ ymm27
     366:      	vpternlogd	ymm19, ymm24, ymm27, 0x7e # ymm19 = (ymm19 ^ ymm24) | (ymm19 ^ ymm27)
     36d:      	vpternlogd	ymm31, ymm23, ymm26, 0x16 # ymm31 = ymm31 ^ ((ymm31 & ymm23) | (ymm23 ^ ymm26))
     374:      	vpternlogd	ymm18, ymm26, ymm28, 0xe8 # ymm18 = (ymm18 | ymm26) & ((ymm18 & ymm26) | ymm28)
     37b:      	vpternlogd	ymm18, ymm19, ymm31, 0x89 # ymm18 = ~(ymm19 ^ ymm31) & (ymm19 | ~ymm18)
     382:      	vmovdqa64	ymm19, ymm17
     388:      	vmovdqu64	ymm31, ymmword ptr [rcx + r11 - 0x80]
     390:      	vpternlogd	ymm18, ymm25, ymm28, 0xe0 # ymm18 = ymm18 & (ymm25 | ymm28)
     397:      	vmovdqa64	ymm25, ymm30
     39d:      	vmovdqa64	ymm28, ymm16
     3a3:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x8c0], ymm18
     3ab:      	vmovdqu64	ymm18, ymmword ptr [rcx + r11 + 0x760]
     3b3:      	vpternlogd	ymm25, ymm29, ymm18, 0x96 # ymm25 = ymm25 ^ ymm29 ^ ymm18
     3ba:      	vpternlogd	ymm18, ymm29, ymm30, 0xe8 # ymm18 = (ymm18 | ymm29) & ((ymm18 & ymm29) | ymm30)
     3c1:      	vpternlogd	ymm19, ymm22, ymm25, 0x96 # ymm19 = ymm19 ^ ymm22 ^ ymm25
     3c8:      	vpternlogd	ymm17, ymm22, ymm25, 0x7e # ymm17 = (ymm17 ^ ymm22) | (ymm17 ^ ymm25)
     3cf:      	vpternlogd	ymm28, ymm21, ymm18, 0x16 # ymm28 = ymm28 ^ ((ymm28 & ymm21) | (ymm21 ^ ymm18))
     3d6:      	vpternlogd	ymm16, ymm18, ymm19, 0xe8 # ymm16 = (ymm16 | ymm18) & ((ymm16 & ymm18) | ymm19)
     3dd:      	vpternlogd	ymm16, ymm17, ymm28, 0x89 # ymm16 = ~(ymm17 ^ ymm28) & (ymm17 | ~ymm16)
     3e4:      	vmovdqa64	ymm17, ymm24
     3ea:      	vpternlogd	ymm16, ymm20, ymm19, 0xe0 # ymm16 = ymm16 & (ymm20 | ymm19)
     3f1:      	vmovdqu64	ymm20, ymmword ptr [rcx + r11 - 0x880]
     3f9:      	vmovdqa64	ymm19, ymm23
     3ff:      	vmovdqu64	ymmword ptr [rdx + r11 - 0xc0], ymm16
     407:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 - 0x1080]
     412:      	vmovdqa64	ymm28, ymm16
     418:      	vpternlogd	ymm28, ymm20, ymm31, 0x96 # ymm28 = ymm28 ^ ymm20 ^ ymm31
     41f:      	vpternlogd	ymm16, ymm20, ymm31, 0xe8 # ymm16 = (ymm16 | ymm20) & ((ymm16 & ymm20) | ymm31)
     426:      	vpternlogd	ymm17, ymm27, ymm28, 0x96 # ymm17 = ymm17 ^ ymm27 ^ ymm28
     42d:      	vpternlogd	ymm24, ymm27, ymm28, 0x7e # ymm24 = (ymm24 ^ ymm27) | (ymm24 ^ ymm28)
     434:      	vpternlogd	ymm19, ymm26, ymm16, 0x16 # ymm19 = ymm19 ^ ((ymm19 & ymm26) | (ymm26 ^ ymm16))
     43b:      	vpternlogd	ymm23, ymm16, ymm17, 0xe8 # ymm23 = (ymm23 | ymm16) & ((ymm23 & ymm16) | ymm17)
     442:      	vpternlogd	ymm23, ymm24, ymm19, 0x89 # ymm23 = ~(ymm24 ^ ymm19) & (ymm24 | ~ymm23)
     449:      	vmovdqa64	ymm24, ymm20
     44f:      	vmovdqa64	ymm19, ymm22
     455:      	vpternlogd	ymm23, ymm30, ymm17, 0xe0 # ymm23 = ymm23 & (ymm30 | ymm17)
     45c:      	vmovdqu64	ymm17, ymmword ptr [rcx + r11 + 0x780]
     464:      	vmovdqa64	ymm30, ymm26
     46a:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x8a0], ymm23
     472:      	vmovdqa64	ymm23, ymm21
     478:      	vpternlogd	ymm24, ymm31, ymm17, 0x96 # ymm24 = ymm24 ^ ymm31 ^ ymm17
     47f:      	vpternlogd	ymm17, ymm31, ymm20, 0xe8 # ymm17 = (ymm17 | ymm31) & ((ymm17 & ymm31) | ymm20)
     486:      	vpternlogd	ymm19, ymm25, ymm24, 0x96 # ymm19 = ymm19 ^ ymm25 ^ ymm24
     48d:      	vpternlogd	ymm22, ymm25, ymm24, 0x7e # ymm22 = (ymm22 ^ ymm25) | (ymm22 ^ ymm24)
     494:      	vpternlogd	ymm23, ymm18, ymm17, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm18) | (ymm18 ^ ymm17))
     49b:      	vpternlogd	ymm21, ymm17, ymm19, 0xe8 # ymm21 = (ymm21 | ymm17) & ((ymm21 & ymm17) | ymm19)
     4a2:      	vpternlogd	ymm21, ymm22, ymm23, 0x89 # ymm21 = ~(ymm22 ^ ymm23) & (ymm22 | ~ymm21)
     4a9:      	vmovdqu64	ymm23, ymmword ptr [rcx + r11 - 0x860]
     4b1:      	vmovdqa64	ymm22, ymm27
     4b7:      	vpternlogd	ymm21, ymm29, ymm19, 0xe0 # ymm21 = ymm21 & (ymm29 | ymm19)
     4be:      	vmovdqu64	ymm19, ymmword ptr [rcx + r11 - 0x1060]
     4c9:      	vmovdqu64	ymmword ptr [rdx + r11 - 0xa0], ymm21
     4d1:      	vmovdqu64	ymm21, ymmword ptr [rcx + r11 - 0x60]
     4d9:      	vmovdqa64	ymm29, ymm19
     4df:      	vpternlogd	ymm29, ymm23, ymm21, 0x96 # ymm29 = ymm29 ^ ymm23 ^ ymm21
     4e6:      	vpternlogd	ymm19, ymm23, ymm21, 0xe8 # ymm19 = (ymm19 | ymm23) & ((ymm19 & ymm23) | ymm21)
     4ed:      	vpternlogd	ymm22, ymm28, ymm29, 0x96 # ymm22 = ymm22 ^ ymm28 ^ ymm29
     4f4:      	vpternlogd	ymm27, ymm28, ymm29, 0x7e # ymm27 = (ymm27 ^ ymm28) | (ymm27 ^ ymm29)
     4fb:      	vpternlogd	ymm30, ymm16, ymm19, 0x16 # ymm30 = ymm30 ^ ((ymm30 & ymm16) | (ymm16 ^ ymm19))
     502:      	vpternlogd	ymm26, ymm19, ymm22, 0xe8 # ymm26 = (ymm26 | ymm19) & ((ymm26 & ymm19) | ymm22)
     509:      	vpternlogd	ymm26, ymm27, ymm30, 0x89 # ymm26 = ~(ymm27 ^ ymm30) & (ymm27 | ~ymm26)
     510:      	vmovdqa64	ymm30, ymm23
     516:      	vmovdqa64	ymm27, ymm28
     51c:      	vpternlogd	ymm26, ymm20, ymm22, 0xe0 # ymm26 = ymm26 & (ymm20 | ymm22)
     523:      	vmovdqu64	ymm20, ymmword ptr [rcx + r11 + 0x7a0]
     52b:      	vmovdqa64	ymm22, ymm25
     531:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x880], ymm26
     539:      	vmovdqa64	ymm26, ymm18
     53f:      	vpternlogd	ymm30, ymm21, ymm20, 0x96 # ymm30 = ymm30 ^ ymm21 ^ ymm20
     546:      	vpternlogd	ymm20, ymm21, ymm23, 0xe8 # ymm20 = (ymm20 | ymm21) & ((ymm20 & ymm21) | ymm23)
     54d:      	vpternlogd	ymm22, ymm24, ymm30, 0x96 # ymm22 = ymm22 ^ ymm24 ^ ymm30
     554:      	vpternlogd	ymm25, ymm24, ymm30, 0x7e # ymm25 = (ymm25 ^ ymm24) | (ymm25 ^ ymm30)
     55b:      	vpternlogd	ymm26, ymm17, ymm20, 0x16 # ymm26 = ymm26 ^ ((ymm26 & ymm17) | (ymm17 ^ ymm20))
     562:      	vpternlogd	ymm18, ymm20, ymm22, 0xe8 # ymm18 = (ymm18 | ymm20) & ((ymm18 & ymm20) | ymm22)
     569:      	vpternlogd	ymm18, ymm25, ymm26, 0x89 # ymm18 = ~(ymm25 ^ ymm26) & (ymm25 | ~ymm18)
     570:      	vmovdqu64	ymm26, ymmword ptr [rcx + r11 - 0x840]
     578:      	vpternlogd	ymm18, ymm31, ymm22, 0xe0 # ymm18 = ymm18 & (ymm31 | ymm22)
     57f:      	vmovdqu64	ymm22, ymmword ptr [rcx + r11 - 0x1040]
     58a:      	vmovdqa64	ymm31, ymm16
     590:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x80], ymm18
     598:      	vmovdqu64	ymm18, ymmword ptr [rcx + r11 - 0x40]
     5a0:      	vmovdqa64	ymm25, ymm22
     5a6:      	vpternlogd	ymm25, ymm26, ymm18, 0x96 # ymm25 = ymm25 ^ ymm26 ^ ymm18
     5ad:      	vpternlogd	ymm22, ymm26, ymm18, 0xe8 # ymm22 = (ymm22 | ymm26) & ((ymm22 & ymm26) | ymm18)
     5b4:      	vpternlogd	ymm27, ymm29, ymm25, 0x96 # ymm27 = ymm27 ^ ymm29 ^ ymm25
     5bb:      	vpternlogd	ymm28, ymm29, ymm25, 0x7e # ymm28 = (ymm28 ^ ymm29) | (ymm28 ^ ymm25)
     5c2:      	vpternlogd	ymm31, ymm19, ymm22, 0x16 # ymm31 = ymm31 ^ ((ymm31 & ymm19) | (ymm19 ^ ymm22))
     5c9:      	vpternlogd	ymm16, ymm22, ymm27, 0xe8 # ymm16 = (ymm16 | ymm22) & ((ymm16 & ymm22) | ymm27)
     5d0:      	vpternlogd	ymm16, ymm28, ymm31, 0x89 # ymm16 = ~(ymm28 ^ ymm31) & (ymm28 | ~ymm16)
     5d7:      	vmovdqa64	ymm31, ymm26
     5dd:      	vmovdqa64	ymm28, ymm19
     5e3:      	vpternlogd	ymm16, ymm23, ymm27, 0xe0 # ymm16 = ymm16 & (ymm23 | ymm27)
     5ea:      	vmovdqu64	ymm23, ymmword ptr [rcx + r11 + 0x7c0]
     5f2:      	vmovdqa64	ymm27, ymm17
     5f8:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x860], ymm16
     600:      	vmovdqa64	ymm16, ymm24
     606:      	vpternlogd	ymm31, ymm18, ymm23, 0x96 # ymm31 = ymm31 ^ ymm18 ^ ymm23
     60d:      	vpternlogd	ymm23, ymm18, ymm26, 0xe8 # ymm23 = (ymm23 | ymm18) & ((ymm23 & ymm18) | ymm26)
     614:      	vpternlogd	ymm16, ymm30, ymm31, 0x96 # ymm16 = ymm16 ^ ymm30 ^ ymm31
     61b:      	vpternlogd	ymm24, ymm30, ymm31, 0x7e # ymm24 = (ymm24 ^ ymm30) | (ymm24 ^ ymm31)
     622:      	vpternlogd	ymm27, ymm20, ymm23, 0x16 # ymm27 = ymm27 ^ ((ymm27 & ymm20) | (ymm20 ^ ymm23))
     629:      	vpternlogd	ymm17, ymm23, ymm16, 0xe8 # ymm17 = (ymm17 | ymm23) & ((ymm17 & ymm23) | ymm16)
     630:      	vpternlogd	ymm17, ymm24, ymm27, 0x89 # ymm17 = ~(ymm24 ^ ymm27) & (ymm24 | ~ymm17)
     637:      	vmovdqu64	ymm24, ymmword ptr [rcx + r11 - 0x20]
     63f:      	vpternlogd	ymm17, ymm21, ymm16, 0xe0 # ymm17 = ymm17 & (ymm21 | ymm16)
     646:      	vmovdqu64	ymm21, ymmword ptr [rcx + r11 - 0x1020]
     651:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 - 0x820]
     659:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x60], ymm17
     661:      	vmovdqa64	ymm17, ymm29
     667:      	vmovdqa64	ymm27, ymm21
     66d:      	vpternlogd	ymm27, ymm16, ymm24, 0x96 # ymm27 = ymm27 ^ ymm16 ^ ymm24
     674:      	vpternlogd	ymm21, ymm16, ymm24, 0xe8 # ymm21 = (ymm21 | ymm16) & ((ymm21 & ymm16) | ymm24)
     67b:      	vpternlogd	ymm17, ymm25, ymm27, 0x96 # ymm17 = ymm17 ^ ymm25 ^ ymm27
     682:      	vpternlogd	ymm29, ymm25, ymm27, 0x7e # ymm29 = (ymm29 ^ ymm25) | (ymm29 ^ ymm27)
     689:      	vpternlogd	ymm28, ymm22, ymm21, 0x16 # ymm28 = ymm28 ^ ((ymm28 & ymm22) | (ymm22 ^ ymm21))
     690:      	vpternlogd	ymm19, ymm21, ymm17, 0xe8 # ymm19 = (ymm19 | ymm21) & ((ymm19 & ymm21) | ymm17)
     697:      	vpternlogd	ymm19, ymm29, ymm28, 0x89 # ymm19 = ~(ymm29 ^ ymm28) & (ymm29 | ~ymm19)
     69e:      	vmovdqa64	ymm28, ymm16
     6a4:      	vmovdqu64	ymm29, ymmword ptr [rcx + r11]
     6ab:      	vpternlogd	ymm19, ymm26, ymm17, 0xe0 # ymm19 = ymm19 & (ymm26 | ymm17)
     6b2:      	vmovdqu64	ymm26, ymmword ptr [rcx + r11 + 0x7e0]
     6ba:      	vmovdqa64	ymm17, ymm30
     6c0:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x840], ymm19
     6c8:      	vmovdqa64	ymm19, ymm20
     6ce:      	vpternlogd	ymm28, ymm24, ymm26, 0x96 # ymm28 = ymm28 ^ ymm24 ^ ymm26
     6d5:      	vpternlogd	ymm26, ymm24, ymm16, 0xe8 # ymm26 = (ymm26 | ymm24) & ((ymm26 & ymm24) | ymm16)
     6dc:      	vpternlogd	ymm17, ymm31, ymm28, 0x96 # ymm17 = ymm17 ^ ymm31 ^ ymm28
     6e3:      	vpternlogd	ymm30, ymm31, ymm28, 0x7e # ymm30 = (ymm30 ^ ymm31) | (ymm30 ^ ymm28)
     6ea:      	vpternlogd	ymm19, ymm23, ymm26, 0x16 # ymm19 = ymm19 ^ ((ymm19 & ymm23) | (ymm23 ^ ymm26))
     6f1:      	vpternlogd	ymm20, ymm26, ymm17, 0xe8 # ymm20 = (ymm20 | ymm26) & ((ymm20 & ymm26) | ymm17)
     6f8:      	vpternlogd	ymm20, ymm30, ymm19, 0x89 # ymm20 = ~(ymm30 ^ ymm19) & (ymm30 | ~ymm20)
     6ff:      	vmovdqu64	ymm30, ymmword ptr [rcx + r11 - 0x800]
     707:      	vpternlogd	ymm20, ymm18, ymm17, 0xe0 # ymm20 = ymm20 & (ymm18 | ymm17)
     70e:      	vmovdqu64	ymm18, ymmword ptr [rcx + r11 - 0x1000]
     716:      	vmovdqa64	ymm17, ymm25
     71c:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x40], ymm20
     724:      	vmovdqa64	ymm20, ymm22
     72a:      	vmovdqa64	ymm19, ymm18
     730:      	vpternlogd	ymm19, ymm30, ymm29, 0x96 # ymm19 = ymm19 ^ ymm30 ^ ymm29
     737:      	vpternlogd	ymm18, ymm30, ymm29, 0xe8 # ymm18 = (ymm18 | ymm30) & ((ymm18 & ymm30) | ymm29)
     73e:      	vpternlogd	ymm17, ymm27, ymm19, 0x96 # ymm17 = ymm17 ^ ymm27 ^ ymm19
     745:      	vpternlogd	ymm25, ymm27, ymm19, 0x7e # ymm25 = (ymm25 ^ ymm27) | (ymm25 ^ ymm19)
     74c:      	vpternlogd	ymm20, ymm21, ymm18, 0x16 # ymm20 = ymm20 ^ ((ymm20 & ymm21) | (ymm21 ^ ymm18))
     753:      	vpternlogd	ymm22, ymm18, ymm17, 0xe8 # ymm22 = (ymm22 | ymm18) & ((ymm22 & ymm18) | ymm17)
     75a:      	vpternlogd	ymm22, ymm25, ymm20, 0x89 # ymm22 = ~(ymm25 ^ ymm20) & (ymm25 | ~ymm22)
     761:      	vmovdqa64	ymm20, ymm31
     767:      	vmovdqu64	ymm25, ymmword ptr [rcx + r11 - 0x7e0]
     76f:      	vpternlogd	ymm22, ymm16, ymm17, 0xe0 # ymm22 = ymm22 & (ymm16 | ymm17)
     776:      	vmovdqu64	ymm16, ymmword ptr [rcx + r11 + 0x800]
     77e:      	vmovdqa64	ymm17, ymm30
     784:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x820], ymm22
     78c:      	vmovdqa64	ymm22, ymm23
     792:      	vpternlogd	ymm17, ymm29, ymm16, 0x96 # ymm17 = ymm17 ^ ymm29 ^ ymm16
     799:      	vpternlogd	ymm16, ymm29, ymm30, 0xe8 # ymm16 = (ymm16 | ymm29) & ((ymm16 & ymm29) | ymm30)
     7a0:      	vpternlogd	ymm20, ymm28, ymm17, 0x96 # ymm20 = ymm20 ^ ymm28 ^ ymm17
     7a7:      	vpternlogd	ymm31, ymm28, ymm17, 0x7e # ymm31 = (ymm31 ^ ymm28) | (ymm31 ^ ymm17)
     7ae:      	vpternlogd	ymm22, ymm26, ymm16, 0x16 # ymm22 = ymm22 ^ ((ymm22 & ymm26) | (ymm26 ^ ymm16))
     7b5:      	vpternlogd	ymm23, ymm16, ymm20, 0xe8 # ymm23 = (ymm23 | ymm16) & ((ymm23 & ymm16) | ymm20)
     7bc:      	vpternlogd	ymm23, ymm31, ymm22, 0x89 # ymm23 = ~(ymm31 ^ ymm22) & (ymm31 | ~ymm23)
     7c3:      	vmovdqa64	ymm22, ymm27
     7c9:      	vmovdqa64	ymm31, ymm21
     7cf:      	vpternlogd	ymm23, ymm24, ymm20, 0xe0 # ymm23 = ymm23 & (ymm24 | ymm20)
     7d6:      	vmovdqu64	ymm20, ymmword ptr [rcx + r11 + 0x20]
     7de:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x20], ymm23
     7e6:      	vmovdqu64	ymm23, ymmword ptr [rcx + r11 - 0xfe0]
     7ee:      	vmovdqa64	ymm24, ymm23
     7f4:      	vpternlogd	ymm24, ymm25, ymm20, 0x96 # ymm24 = ymm24 ^ ymm25 ^ ymm20
     7fb:      	vpternlogd	ymm23, ymm25, ymm20, 0xe8 # ymm23 = (ymm23 | ymm25) & ((ymm23 & ymm25) | ymm20)
     802:      	vpternlogd	ymm22, ymm19, ymm24, 0x96 # ymm22 = ymm22 ^ ymm19 ^ ymm24
     809:      	vpternlogd	ymm27, ymm19, ymm24, 0x7e # ymm27 = (ymm27 ^ ymm19) | (ymm27 ^ ymm24)
     810:      	vpternlogd	ymm31, ymm18, ymm23, 0x16 # ymm31 = ymm31 ^ ((ymm31 & ymm18) | (ymm18 ^ ymm23))
     817:      	vpternlogd	ymm21, ymm23, ymm22, 0xe8 # ymm21 = (ymm21 | ymm23) & ((ymm21 & ymm23) | ymm22)
     81e:      	vpternlogd	ymm21, ymm27, ymm31, 0x89 # ymm21 = ~(ymm27 ^ ymm31) & (ymm27 | ~ymm21)
     825:      	vmovdqa64	ymm27, ymm28
     82b:      	vpternlogd	ymm21, ymm30, ymm22, 0xe0 # ymm21 = ymm21 & (ymm30 | ymm22)
     832:      	vmovdqa64	ymm22, ymm25
     838:      	vmovdqa64	ymm30, ymm26
     83e:      	vmovdqu64	ymmword ptr [rdx + r11 - 0x800], ymm21
     846:      	vmovdqu64	ymm21, ymmword ptr [rcx + r11 + 0x820]
     84e:      	vpternlogd	ymm22, ymm20, ymm21, 0x96 # ymm22 = ymm22 ^ ymm20 ^ ymm21
     855:      	vpternlogd	ymm21, ymm20, ymm25, 0xe8 # ymm21 = (ymm21 | ymm20) & ((ymm21 & ymm20) | ymm25)
     85c:      	vpternlogd	ymm27, ymm17, ymm22, 0x96 # ymm27 = ymm27 ^ ymm17 ^ ymm22
     863:      	vpternlogd	ymm28, ymm17, ymm22, 0x7e # ymm28 = (ymm28 ^ ymm17) | (ymm28 ^ ymm22)
     86a:      	vpternlogd	ymm30, ymm16, ymm21, 0x16 # ymm30 = ymm30 ^ ((ymm30 & ymm16) | (ymm16 ^ ymm21))
     871:      	vpternlogd	ymm26, ymm21, ymm27, 0xe8 # ymm26 = (ymm26 | ymm21) & ((ymm26 & ymm21) | ymm27)
     878:      	vpternlogd	ymm26, ymm28, ymm30, 0x89 # ymm26 = ~(ymm28 ^ ymm30) & (ymm28 | ~ymm26)
     87f:      	vpternlogd	ymm26, ymm29, ymm27, 0xe0 # ymm26 = ymm26 & (ymm29 | ymm27)
     886:      	vmovdqu64	ymmword ptr [rdx + r11], ymm26
     88d:      	add	r11, 0xe0
     894:      	cmp	r10, 0x38
     898:      	jb	0x320 <??$sweep@$01$06$0a@@detail@life256@@yaxpeibepeiae@z+0x320>
     89e:      	vprolq	ymm5, ymm5, 0x3f
     8a5:      	vprolq	ymm3, ymm3, 0x3f
     8ac:      	vprolq	ymm4, ymm4, 0x3f
     8b3:      	vprolq	ymm2, ymm2, 0x3f
     8ba:      	vmovdqa64	ymm26, ymm19
     8c0:      	add	rax, 0x1000
     8c6:      	vpternlogd	ymm26, ymm24, ymm5, 0x96 # ymm26 = ymm26 ^ ymm24 ^ ymm5
     8cd:      	vpternlogd	ymm19, ymm24, ymm5, 0x7e # ymm19 = (ymm19 ^ ymm24) | (ymm19 ^ ymm5)
     8d4:      	vmovdqa64	ymm5, ymm17
     8da:      	vpternlogd	ymm5, ymm22, ymm3, 0x96 # ymm5 = ymm5 ^ ymm22 ^ ymm3
     8e1:      	vpternlogd	ymm23, ymm18, ymm4, 0x16 # ymm23 = ymm23 ^ ((ymm23 & ymm18) | (ymm18 ^ ymm4))
     8e8:      	vpternlogd	ymm21, ymm16, ymm2, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm16) | (ymm16 ^ ymm2))
     8ef:      	vpternlogd	ymm17, ymm22, ymm3, 0x7e # ymm17 = (ymm17 ^ ymm22) | (ymm17 ^ ymm3)
     8f6:      	vpternlogd	ymm18, ymm4, ymm26, 0xe8 # ymm18 = (ymm18 | ymm4) & ((ymm18 & ymm4) | ymm26)
     8fd:      	vpternlogd	ymm16, ymm2, ymm5, 0xe8 # ymm16 = (ymm16 | ymm2) & ((ymm16 & ymm2) | ymm5)
     904:      	vpternlogd	ymm18, ymm19, ymm23, 0x89 # ymm18 = ~(ymm19 ^ ymm23) & (ymm19 | ~ymm18)
     90b:      	vpternlogd	ymm16, ymm17, ymm21, 0x89 # ymm16 = ~(ymm17 ^ ymm21) & (ymm17 | ~ymm16)
     912:      	vpternlogd	ymm25, ymm26, ymm18, 0xa8 # ymm25 = ymm18 & (ymm25 | ymm26)
     919:      	vpternlogd	ymm20, ymm5, ymm16, 0xa8 # ymm20 = ymm16 & (ymm20 | ymm5)
     920:      	vmovdqu64	ymmword ptr [rdx + r9 + 0x7e0], ymm25
     928:      	vmovdqu64	ymmword ptr [rdx + r9 + 0xfe0], ymm20
     930:      	cmp	r8, 0x7d
     934:      	lea	r8, [r8 + 0x2]
     938:      	jb	0x240 <??$sweep@$01$06$0a@@detail@life256@@yaxpeibepeiae@z+0x240>
     93e:      	vmovdqu	ymm3, ymmword ptr [rcx + 0x3f7e0]
     946:      	vpermq	ymm2, ymmword ptr [rcx + 0x7e0], 0x39 # ymm2 = mem[1,2,3,0]
     950:      	vpermq	ymm5, ymmword ptr [rcx], 0x39 # ymm5 = mem[1,2,3,0]
     956:      	mov	rax, -0x3
     95d:      	xor	r8d, r8d
     960:      	vmovdqa	ymm4, ymm3
     964:      	vpternlogd	ymm3, ymm1, ymm2, 0xe8 # ymm3 = (ymm3 | ymm1) & ((ymm3 & ymm1) | ymm2)
     96b:      	vpternlogd	ymm4, ymm1, ymm2, 0x96 # ymm4 = ymm4 ^ ymm1 ^ ymm2
     972:      	vprolq	ymm1, ymm3, 0x1
     979:      	vmovdqu	ymm3, ymmword ptr [rcx + 0x3f000]
     981:      	vprolq	ymm2, ymm4, 0x1
     988:      	vmovdqa	ymm4, ymm3
     98c:      	vpternlogd	ymm4, ymm0, ymm5, 0x96 # ymm4 = ymm4 ^ ymm0 ^ ymm5
     993:      	vpternlogd	ymm3, ymm0, ymm5, 0xe8 # ymm3 = (ymm3 | ymm0) & ((ymm3 & ymm0) | ymm5)
     99a:      	vmovdqa64	ymm16, ymm4
     9a0:      	vmovdqa	ymm5, ymm3
     9a4:      	nop	word ptr cs:[rax + rax]
     9b0:      	vmovdqu64	ymm18, ymmword ptr [rcx + r8 + 0x3f020]
     9bb:      	vmovdqu64	ymm17, ymmword ptr [rcx + r8 + 0x3f820]
     9c6:      	vpermq	ymm19, ymmword ptr [rcx + r8 + 0x20], 0x39 # ymm19 = mem[1,2,3,0]
     9cf:      	vmovdqa64	ymm21, ymm1
     9d5:      	add	rax, 0x3
     9d9:      	vmovdqa64	ymm20, ymm18
     9df:      	vpternlogd	ymm20, ymm17, ymm19, 0x96 # ymm20 = ymm20 ^ ymm17 ^ ymm19
     9e6:      	vpternlogd	ymm18, ymm17, ymm19, 0xe8 # ymm18 = (ymm18 | ymm17) & ((ymm18 & ymm17) | ymm19)
     9ed:      	vmovdqa64	ymm19, ymm2
     9f3:      	vpternlogd	ymm19, ymm16, ymm20, 0x96 # ymm19 = ymm19 ^ ymm16 ^ ymm20
     9fa:      	vpternlogd	ymm2, ymm16, ymm20, 0x7e # ymm2 = (ymm2 ^ ymm16) | (ymm2 ^ ymm20)
     a01:      	vpternlogd	ymm21, ymm5, ymm18, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm5) | (ymm5 ^ ymm18))
     a08:      	vpternlogd	ymm1, ymm18, ymm19, 0xe8 # ymm1 = (ymm1 | ymm18) & ((ymm1 & ymm18) | ymm19)
     a0f:      	vpternlogd	ymm1, ymm2, ymm21, 0x89 # ymm1 = ~(ymm2 ^ ymm21) & (ymm2 | ~ymm1)
     a16:      	vmovdqa64	ymm21, ymm5
     a1c:      	vpternlogd	ymm1, ymm0, ymm19, 0xe0 # ymm1 = ymm1 & (ymm0 | ymm19)
     a23:      	vmovdqu64	ymm19, ymmword ptr [rcx + r8 + 0x3f840]
     a2e:      	vpermq	ymm0, ymmword ptr [rcx + r8 + 0x40], 0x39 # ymm0 = mem[1,2,3,0]
     a36:      	vmovdqu	ymmword ptr [rdx + r8 + 0x3f800], ymm1
     a40:      	vmovdqu	ymm1, ymmword ptr [rcx + r8 + 0x3f040]
     a4a:      	vmovdqa	ymm2, ymm1
     a4e:      	vpternlogd	ymm2, ymm19, ymm0, 0x96 # ymm2 = ymm2 ^ ymm19 ^ ymm0
     a55:      	vpternlogd	ymm1, ymm19, ymm0, 0xe8 # ymm1 = (ymm1 | ymm19) & ((ymm1 & ymm19) | ymm0)
     a5c:      	vmovdqa64	ymm0, ymm16
     a62:      	vpternlogd	ymm0, ymm20, ymm2, 0x96 # ymm0 = ymm0 ^ ymm20 ^ ymm2
     a69:      	vpternlogd	ymm16, ymm20, ymm2, 0x7e # ymm16 = (ymm16 ^ ymm20) | (ymm16 ^ ymm2)
     a70:      	vpternlogd	ymm21, ymm18, ymm1, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm18) | (ymm18 ^ ymm1))
     a77:      	vpternlogd	ymm5, ymm1, ymm0, 0xe8 # ymm5 = (ymm5 | ymm1) & ((ymm5 & ymm1) | ymm0)
     a7e:      	vpternlogd	ymm5, ymm16, ymm21, 0x89 # ymm5 = ~(ymm16 ^ ymm21) & (ymm16 | ~ymm5)
     a85:      	vmovdqa64	ymm21, ymm18
     a8b:      	vpternlogd	ymm5, ymm17, ymm0, 0xe0 # ymm5 = ymm5 & (ymm17 | ymm0)
     a92:      	vmovdqu	ymm0, ymmword ptr [rcx + r8 + 0x3f860]
     a9c:      	vpermq	ymm17, ymmword ptr [rcx + r8 + 0x60], 0x39 # ymm17 = mem[1,2,3,0]
     aa5:      	vmovdqu	ymmword ptr [rdx + r8 + 0x3f820], ymm5
     aaf:      	vmovdqu	ymm5, ymmword ptr [rcx + r8 + 0x3f060]
     ab9:      	vmovdqa64	ymm16, ymm5
     abf:      	vpternlogd	ymm16, ymm0, ymm17, 0x96 # ymm16 = ymm16 ^ ymm0 ^ ymm17
     ac6:      	vpternlogd	ymm5, ymm0, ymm17, 0xe8 # ymm5 = (ymm5 | ymm0) & ((ymm5 & ymm0) | ymm17)
     acd:      	vmovdqa64	ymm17, ymm20
     ad3:      	vpternlogd	ymm17, ymm2, ymm16, 0x96 # ymm17 = ymm17 ^ ymm2 ^ ymm16
     ada:      	vpternlogd	ymm20, ymm2, ymm16, 0x7e # ymm20 = (ymm20 ^ ymm2) | (ymm20 ^ ymm16)
     ae1:      	vpternlogd	ymm21, ymm1, ymm5, 0x16 # ymm21 = ymm21 ^ ((ymm21 & ymm1) | (ymm1 ^ ymm5))
     ae8:      	vpternlogd	ymm18, ymm5, ymm17, 0xe8 # ymm18 = (ymm18 | ymm5) & ((ymm18 & ymm5) | ymm17)
     aef:      	vpternlogd	ymm18, ymm20, ymm21, 0x89 # ymm18 = ~(ymm20 ^ ymm21) & (ymm20 | ~ymm18)
     af6:      	vpternlogd	ymm18, ymm19, ymm17, 0xe0 # ymm18 = ymm18 & (ymm19 | ymm17)
     afd:      	vmovdqu64	ymmword ptr [rdx + r8 + 0x3f840], ymm18
     b08:      	add	r8, 0x60
     b0c:      	cmp	rax, 0x3c
     b10:      	jb	0x9b0 <??$sweep@$01$06$0a@@detail@life256@@yaxpeibepeiae@z+0x9b0>
     b16:      	vprolq	ymm4, ymm4, 0x3f
     b1d:      	vprolq	ymm3, ymm3, 0x3f
     b24:      	vmovdqa64	ymm17, ymm2
     b2a:      	vpternlogd	ymm17, ymm16, ymm4, 0x96 # ymm17 = ymm17 ^ ymm16 ^ ymm4
     b31:      	vpternlogd	ymm5, ymm1, ymm3, 0x16 # ymm5 = ymm5 ^ ((ymm5 & ymm1) | (ymm1 ^ ymm3))
     b38:      	vpternlogd	ymm2, ymm16, ymm4, 0x7e # ymm2 = (ymm2 ^ ymm16) | (ymm2 ^ ymm4)
     b3f:      	vpternlogd	ymm1, ymm3, ymm17, 0xe8 # ymm1 = (ymm1 | ymm3) & ((ymm1 & ymm3) | ymm17)
     b46:      	vpternlogd	ymm1, ymm2, ymm5, 0x89 # ymm1 = ~(ymm2 ^ ymm5) & (ymm2 | ~ymm1)
     b4d:      	vpternlogd	ymm0, ymm17, ymm1, 0xa8 # ymm0 = ymm1 & (ymm0 | ymm17)
     b54:      	vmovdqu	ymmword ptr [rdx + 0x3ffe0], ymm0
     b5c:      	vzeroupper
     b5f:      	ret


bin/duel.obj:	file format coff-x86-64

disassembly of section .text:

0000000000000000 <?need@@yax_npebd@z>:
       0:      	push	rsi
       1:      	sub	rsp, 0x20
       5:      	test	cl, cl
       7:      	je	0xf <?need@@yax_npebd@z+0xf>
       9:      	add	rsp, 0x20
       d:      	pop	rsi
       e:      	ret
       f:      	mov	ecx, 0x2
      14:      	mov	rsi, rdx
      17:      	call	0x1c <?need@@yax_npebd@z+0x1c>
      1c:      	lea	rdx, [rip]              # 0x23 <?need@@yax_npebd@z+0x23>
      23:      	mov	rcx, rax
      26:      	mov	r8, rsi
      29:      	call	0x2e <?need@@yax_npebd@z+0x2e>
      2e:      	mov	ecx, 0x1
      33:      	call	0x38 <?need@@yax_npebd@z+0x38>
      38:      	int3
      39:      	nop	dword ptr [rax]

0000000000000040 <main>:
      40:      	push	rbp
      41:      	push	r15
      43:      	push	r14
      45:      	push	r13
      47:      	push	r12
      49:      	push	rsi
      4a:      	push	rdi
      4b:      	push	rbx
      4c:      	mov	eax, 0x29c8
      51:      	call	0x56 <main+0x16>
      56:      	sub	rsp, rax
      59:      	lea	rbp, [rsp + 0x80]
      61:      	movdqa	xmmword ptr [rbp + 0x2930], xmm15
      6a:      	movdqa	xmmword ptr [rbp + 0x2920], xmm14
      73:      	movapd	xmmword ptr [rbp + 0x2910], xmm13
      7c:      	movapd	xmmword ptr [rbp + 0x2900], xmm12
      85:      	movapd	xmmword ptr [rbp + 0x28f0], xmm11
      8e:      	movapd	xmmword ptr [rbp + 0x28e0], xmm10
      97:      	movapd	xmmword ptr [rbp + 0x28d0], xmm9
      a0:      	movapd	xmmword ptr [rbp + 0x28c0], xmm8
      a9:      	movdqa	xmmword ptr [rbp + 0x28b0], xmm7
      b1:      	movdqa	xmmword ptr [rbp + 0x28a0], xmm6
      b9:      	mov	qword ptr [rbp + 0x2898], -0x2
      c4:      	cmp	ecx, 0x6
      c7:      	jne	0x4a5 <main+0x465>
      cd:      	mov	rcx, qword ptr [rdx + 0x8]
      d1:      	mov	rsi, rdx
      d4:      	call	0xd9 <main+0x99>
      d9:      	mov	rcx, qword ptr [rsi + 0x20]
      dd:      	mov	edi, eax
      df:      	call	0xe4 <main+0xa4>
      e4:      	mov	rcx, qword ptr [rsi + 0x28]
      e8:      	mov	qword ptr [rbp + 0x2788], rax
      ef:      	call	0xf4 <main+0xb4>
      f4:      	mov	rcx, qword ptr [rsi + 0x18]
      f8:      	mov	r8d, 0xa
      fe:      	xor	edx, edx
     100:      	mov	dword ptr [rbp + 0x2824], eax
     106:      	call	0x10b <main+0xcb>
     10b:      	mov	rcx, qword ptr [rsi + 0x10]
     10f:      	lea	rdx, [rip]              # 0x116 <main+0xd6>
     116:      	mov	dword ptr [rbp + 0x287c], eax
     11c:      	mov	qword ptr [rbp + 0x27c8], rcx
     123:      	call	0x128 <main+0xe8>
     128:      	mov	dword ptr [rbp + 0x2878], eax
     12e:      	call	0x133 <main+0xf3>
     133:      	test	al, al
     135:      	je	0x1a52 <main+0x1a12>
     13b:      	cmp	edi, 0x3f
     13e:      	ja	0x1a7c <main+0x1a3c>
     144:      	cmp	dword ptr [rbp + 0x2824], 0xfff
     14e:      	ja	0x1a7c <main+0x1a3c>
     154:      	cmp	dword ptr [rbp + 0x2788], 0x2
     15b:      	jae	0x1a7c <main+0x1a3c>
     161:      	mov	esi, 0x1
     166:      	mov	ecx, edi
     168:      	mov	dword ptr [rbp + 0x27a0], edi
     16e:      	shl	rsi, cl
     171:      	call	qword ptr [rip]         # 0x177 <main+0x137>
     177:      	mov	rcx, rax
     17a:      	mov	rdx, rsi
     17d:      	call	qword ptr [rip]         # 0x183 <main+0x143>
     183:      	test	rax, rax
     186:      	je	0x1aa6 <main+0x1a66>
     18c:      	lea	rcx, [rbp + 0x2720]
     193:      	call	qword ptr [rip]         # 0x199 <main+0x159>
     199:      	mov	edx, 0x1100000
     19e:      	mov	r8d, 0x3000
     1a4:      	mov	r9d, 0x4
     1aa:      	xor	ecx, ecx
     1ac:      	call	qword ptr [rip]         # 0x1b2 <main+0x172>
     1b2:      	mov	qword ptr [rbp + 0x2870], rax
     1b9:      	test	rax, rax
     1bc:      	je	0x1ad0 <main+0x1a90>
     1c2:      	mov	ecx, 0x40027
     1c7:      	call	0x1cc <main+0x18c>
     1cc:      	lea	rcx, [rax + 0x27]
     1d0:      	mov	r8d, 0x40000
     1d6:      	xor	edx, edx
     1d8:      	and	rcx, -0x20
     1dc:      	mov	qword ptr [rcx - 0x8], rax
     1e0:      	mov	qword ptr [rbp + 0x2890], rcx
     1e7:      	call	0x1ec <main+0x1ac>
     1ec:      	nop
     1ed:      	mov	ecx, 0x40027
     1f2:      	call	0x1f7 <main+0x1b7>
     1f7:      	nop
     1f8:      	mov	rsi, rax
     1fb:      	add	rsi, 0x27
     1ff:      	mov	r8d, 0x40000
     205:      	xor	edx, edx
     207:      	and	rsi, -0x20
     20b:      	mov	rcx, rsi
     20e:      	mov	qword ptr [rsi - 0x8], rax
     212:      	lea	rdi, [rsi + 0x40000]
     219:      	call	0x21e <main+0x1de>
     21e:      	mov	qword ptr [rbp + 0x2778], rdi
     225:      	mov	qword ptr [rbp + 0x2770], rsi
     22c:      	mov	ecx, 0x40027
     231:      	call	0x236 <main+0x1f6>
     236:      	nop
     237:      	mov	rcx, rax
     23a:      	mov	eax, dword ptr [rbp + 0x2824]
     240:      	mov	rdx, qword ptr [rbp + 0x2870]
     247:      	mov	r8, rcx
     24a:      	add	rcx, 0x27
     24e:      	mov	qword ptr [rbp + 0x2850], rdi
     255:      	mov	qword ptr [rbp + 0x2880], rsi
     25c:      	and	rcx, -0x20
     260:      	mov	qword ptr [rcx - 0x8], r8
     264:      	mov	r8d, 0x40000
     26a:      	mov	qword ptr [rbp + 0x2828], rcx
     271:      	lea	rax, [rdx + rax + 0x1010000]
     279:      	xor	edx, edx
     27b:      	mov	qword ptr [rbp + 0x2818], rax
     282:      	call	0x287 <main+0x247>
     287:      	mov	ecx, dword ptr [rbp + 0x287c]
     28d:      	mov	eax, 0x2
     292:      	mov	dword ptr [rbp + 0x2714], 0xffffffff
     29c:      	mov	dword ptr [rbp + 0x1394], ecx
     2a2:      	nop	word ptr cs:[rax + rax]
     2b0:      	mov	edx, ecx
     2b2:      	shr	edx, 0x1e
     2b5:      	xor	edx, ecx
     2b7:      	imul	ecx, edx, 0x6c078965
     2bd:      	lea	ecx, [rax + rcx - 0x1]
     2c1:      	mov	dword ptr [rbp + 4*rax + 0x1390], ecx
     2c8:      	inc	rax
     2cb:      	cmp	rax, 0x271
     2d1:      	jne	0x2b0 <main+0x270>
     2d3:      	mov	rax, qword ptr [rbp + 0x2828]
     2da:      	mov	r12, qword ptr [rbp + 0x2890]
     2e1:      	lea	rbx, [rbp + 0x1390]
     2e8:      	xor	esi, esi
     2ea:      	mov	dword ptr [rbp + 0x1390], 0x270
     2f4:      	add	rax, 0x40000
     2fa:      	mov	qword ptr [rbp + 0x2858], rax
     301:      	nop	word ptr cs:[rax + rax]
     310:      	mov	rax, qword ptr [rbp + 0x2858]
     317:      	mov	r8, qword ptr [rbp + 0x2828]
     31e:      	mov	rdx, qword ptr [rbp + 0x2850]
     325:      	mov	qword ptr [rbp + 0x27f0], rax
     32c:      	mov	rax, qword ptr [rbp + 0x2880]
     333:      	mov	qword ptr [rbp + 0x27e8], r8
     33a:      	mov	qword ptr [rbp + 0x27e0], rdx
     341:      	mov	qword ptr [rbp + 0x27d8], rax
     348:      	mov	rcx, rbx
     34b:      	call	0x350 <main+0x310>
     350:      	nop
     351:      	mov	dword ptr [r12 + rsi], eax
     355:      	cmp	rsi, 0x3fffc
     35c:      	lea	rsi, [rsi + 0x4]
     360:      	jb	0x310 <main+0x2d0>
     362:      	mov	rcx, qword ptr [rbp + 0x27c8]
     369:      	lea	rdx, [rip]              # 0x370 <main+0x330>
     370:      	call	0x375 <main+0x335>
     375:      	test	eax, eax
     377:      	je	0x4bb <main+0x47b>
     37d:      	cmp	dword ptr [rbp + 0x2878], 0x0
     384:      	pxor	xmm0, xmm0
     388:      	mov	qword ptr [rbp + 0x2840], 0x0
     393:      	movdqa	xmmword ptr [rbp + 0x2830], xmm0
     39b:      	je	0x911 <main+0x8d1>
     3a1:      	mov	rsi, qword ptr [rbp + 0x27c8]
     3a8:      	lea	rdx, [rip]              # 0x3af <main+0x36f>
     3af:      	mov	rcx, rsi
     3b2:      	call	0x3b7 <main+0x377>
     3b7:      	test	eax, eax
     3b9:      	je	0x958 <main+0x918>
     3bf:      	lea	rdx, [rip]              # 0x3c6 <main+0x386>
     3c6:      	mov	rcx, rsi
     3c9:      	call	0x3ce <main+0x38e>
     3ce:      	test	eax, eax
     3d0:      	je	0x99c <main+0x95c>
     3d6:      	lea	rdx, [rip]              # 0x3dd <main+0x39d>
     3dd:      	mov	rcx, rsi
     3e0:      	call	0x3e5 <main+0x3a5>
     3e5:      	mov	rcx, qword ptr [rbp + 0x2828]
     3ec:      	mov	rdx, qword ptr [rbp + 0x2858]
     3f3:      	mov	ebx, 0x2
     3f8:      	test	eax, eax
     3fa:      	jne	0x8f3 <main+0x8b3>
     400:      	movdqa	xmm6, xmmword ptr [rip] # 0x408 <main+0x3c8>
     408:      	movabs	rax, 0x200000001
     412:      	lea	rbx, [rbp + 0x2830]
     419:      	lea	r15, [rbp + 0x2868]
     420:      	xor	esi, esi
     422:      	mov	qword ptr [rbp + 0x8], rax
     426:      	mov	dword ptr [rbp + 0x10], 0x3
     42d:      	jmp	0x434 <main+0x3f4>
     42f:      	nop
     430:      	add	rsi, 0x4
     434:      	cmp	rsi, 0xc
     438:      	je	0xa04 <main+0x9c4>
     43e:      	mov	edi, dword ptr [rbp + rsi + 0x8]
     442:      	xor	r14d, r14d
     445:      	movdqa	xmmword ptr [rbp + 0x1390], xmm6
     44d:      	jmp	0x46d <main+0x42d>
     44f:      	nop
     450:      	mov	rax, qword ptr [rbp + 0x2868]
     457:      	mov	qword ptr [rdx], rax
     45a:      	add	qword ptr [rbp + 0x2838], 0x8
     462:      	mov	r12, qword ptr [rbp + 0x2890]
     469:      	add	r14, 0x4
     46d:      	cmp	r14, 0x10
     471:      	je	0x430 <main+0x3f0>
     473:      	mov	eax, dword ptr [rbp + r14 + 0x1390]
     47b:      	mov	rdx, qword ptr [rbp + 0x2838]
     482:      	mov	dword ptr [rbp + 0x2868], edi
     488:      	mov	dword ptr [rbp + 0x286c], eax
     48e:      	cmp	rdx, qword ptr [rbp + 0x2840]
     495:      	jne	0x450 <main+0x410>
     497:      	mov	rcx, rbx
     49a:      	mov	r8, r15
     49d:      	call	0x4a2 <main+0x462>
     4a2:      	nop
     4a3:      	jmp	0x462 <main+0x422>
     4a5:      	lea	rcx, [rip]              # 0x4ac <main+0x46c>
     4ac:      	call	0x4b1 <main+0x471>
     4b1:      	mov	ebx, 0x1
     4b6:      	jmp	0x190d <main+0x18cd>
     4bb:      	mov	rcx, qword ptr [rbp + 0x2880]
     4c2:      	mov	r8d, 0x40000
     4c8:      	xor	edx, edx
     4ca:      	xor	esi, esi
     4cc:      	call	0x4d1 <main+0x491>
     4d1:      	mov	eax, 0xfffffe00
     4d6:      	jmp	0x4f3 <main+0x4b3>
     4d8:      	nop	dword ptr [rax + rax]
     4e0:      	inc	esi
     4e2:      	add	eax, 0x200
     4e7:      	cmp	esi, 0x200
     4ed:      	je	0x5f0 <main+0x5b0>
     4f3:      	mov	edx, esi
     4f5:      	shl	edx, 0x9
     4f8:      	xor	r9d, r9d
     4fb:      	mov	r8d, edx
     4fe:      	jmp	0x540 <main+0x500>
     500:      	mov	r10d, r9d
     503:      	shr	r10d, 0x3
     507:      	mov	ecx, r9d
     50a:      	mov	r11d, 0x1
     510:      	add	r10, r8
     513:      	and	cl, 0x7
     516:      	movzx	edi, byte ptr [r12 + r10]
     51b:      	shl	r11d, cl
     51e:      	mov	ecx, r9d
     521:      	and	ecx, 0x7
     524:      	bt	edi, ecx
     527:      	jae	0x534 <main+0x4f4>
     529:      	mov	rcx, qword ptr [rbp + 0x2880]
     530:      	or	byte ptr [rcx + r10], r11b
     534:      	inc	r9d
     537:      	cmp	r9d, 0x1000
     53e:      	je	0x4e0 <main+0x4a0>
     540:      	mov	r10d, 0xffffffff
     546:      	xor	ecx, ecx
     548:      	jmp	0x559 <main+0x519>
     54a:      	nop	word ptr [rax + rax]
     550:      	inc	r10d
     553:      	cmp	r10d, 0x2
     557:      	je	0x5c0 <main+0x580>
     559:      	lea	r11d, [r10 + r9]
     55d:      	mov	r14d, 0xffffffff
     563:      	mov	ebx, eax
     565:      	mov	edi, r11d
     568:      	shr	edi, 0x3
     56b:      	and	r11d, 0x7
     56f:      	and	edi, 0x1ff
     575:      	jmp	0x58f <main+0x54f>
     577:      	nop	word ptr [rax + rax]
     580:      	inc	r14d
     583:      	add	ebx, 0x200
     589:      	cmp	r14d, 0x2
     58d:      	je	0x550 <main+0x510>
     58f:      	mov	r15d, r14d
     592:      	or	r15d, r10d
     595:      	je	0x580 <main+0x540>
     597:      	mov	r15d, ebx
     59a:      	and	r15d, 0x3fe00
     5a1:      	or	r15d, edi
     5a4:      	movzx	r15d, byte ptr [r12 + r15]
     5a9:      	bt	r15d, r11d
     5ad:      	adc	ecx, 0x0
     5b0:      	jmp	0x580 <main+0x540>
     5b2:      	nop	word ptr cs:[rax + rax]
     5c0:      	cmp	ecx, 0x2
     5c3:      	je	0x500 <main+0x4c0>
     5c9:      	cmp	ecx, 0x3
     5cc:      	jne	0x534 <main+0x4f4>
     5d2:      	mov	ecx, r9d
     5d5:      	mov	r10d, r9d
     5d8:      	shr	r10d, 0x3
     5dc:      	mov	r11d, 0x1
     5e2:      	and	cl, 0x7
     5e5:      	add	r10d, edx
     5e8:      	shl	r11d, cl
     5eb:      	jmp	0x529 <main+0x4e9>
     5f0:      	mov	r14, qword ptr [rbp + 0x2828]
     5f7:      	mov	rsi, qword ptr [rbp + 0x2858]
     5fe:      	mov	ebx, 0x1
     603:      	jmp	0x619 <main+0x5d9>
     605:      	nop	word ptr cs:[rax + rax]
     610:      	mov	r12, qword ptr [rbp + 0x2890]
     617:      	inc	ebx
     619:      	cmp	ebx, 0x5
     61c:      	jae	0x8df <main+0x89f>
     622:      	cmp	ebx, 0x2
     625:      	jb	0x78f <main+0x74f>
     62b:      	mov	r8d, 0x40000
     631:      	mov	qword ptr [rbp + 0x2858], rsi
     638:      	xor	esi, esi
     63a:      	mov	r13, r14
     63d:      	mov	rcx, r14
     640:      	xor	edx, edx
     642:      	call	0x647 <main+0x607>
     647:      	mov	r12, qword ptr [rbp + 0x2880]
     64e:      	mov	eax, 0xfffffe00
     653:      	jmp	0x673 <main+0x633>
     655:      	nop	word ptr cs:[rax + rax]
     660:      	inc	esi
     662:      	add	eax, 0x200
     667:      	cmp	esi, 0x200
     66d:      	je	0x770 <main+0x730>
     673:      	mov	edx, esi
     675:      	shl	edx, 0x9
     678:      	xor	r8d, r8d
     67b:      	jmp	0x6bd <main+0x67d>
     67d:      	nop	dword ptr [rax]
     680:      	mov	ecx, r8d
     683:      	shr	ecx, 0x3
     686:      	mov	r9d, edx
     689:      	mov	r10d, 0x1
     68f:      	add	r9, rcx
     692:      	mov	ecx, r8d
     695:      	movzx	r11d, byte ptr [r12 + r9]
     69a:      	and	cl, 0x7
     69d:      	shl	r10d, cl
     6a0:      	mov	ecx, r8d
     6a3:      	and	ecx, 0x7
     6a6:      	bt	r11d, ecx
     6aa:      	jae	0x6b1 <main+0x671>
     6ac:      	or	byte ptr [r13 + r9], r10b
     6b1:      	inc	r8d
     6b4:      	cmp	r8d, 0x1000
     6bb:      	je	0x660 <main+0x620>
     6bd:      	mov	r9d, 0xffffffff
     6c3:      	xor	ecx, ecx
     6c5:      	jmp	0x6d9 <main+0x699>
     6c7:      	nop	word ptr [rax + rax]
     6d0:      	inc	r9d
     6d3:      	cmp	r9d, 0x2
     6d7:      	je	0x740 <main+0x700>
     6d9:      	lea	r10d, [r9 + r8]
     6dd:      	mov	r14d, 0xffffffff
     6e3:      	mov	edi, eax
     6e5:      	mov	r11d, r10d
     6e8:      	shr	r11d, 0x3
     6ec:      	and	r10d, 0x7
     6f0:      	and	r11d, 0x1ff
     6f7:      	jmp	0x70f <main+0x6cf>
     6f9:      	nop	dword ptr [rax]
     700:      	inc	r14d
     703:      	add	edi, 0x200
     709:      	cmp	r14d, 0x2
     70d:      	je	0x6d0 <main+0x690>
     70f:      	mov	r15d, r14d
     712:      	or	r15d, r9d
     715:      	je	0x700 <main+0x6c0>
     717:      	mov	r15d, edi
     71a:      	and	r15d, 0x3fe00
     721:      	or	r15d, r11d
     724:      	movzx	r15d, byte ptr [r12 + r15]
     729:      	bt	r15d, r10d
     72d:      	adc	ecx, 0x0
     730:      	jmp	0x700 <main+0x6c0>
     732:      	nop	word ptr cs:[rax + rax]
     740:      	cmp	ecx, 0x2
     743:      	je	0x680 <main+0x640>
     749:      	cmp	ecx, 0x3
     74c:      	jne	0x6b1 <main+0x671>
     752:      	mov	ecx, r8d
     755:      	mov	r9d, r8d
     758:      	shr	r9d, 0x3
     75c:      	mov	r10d, 0x1
     762:      	and	cl, 0x7
     765:      	add	r9d, edx
     768:      	shl	r10d, cl
     76b:      	jmp	0x6ac <main+0x66c>
     770:      	mov	rsi, qword ptr [rbp + 0x2850]
     777:      	mov	rax, qword ptr [rbp + 0x2858]
     77e:      	mov	r14, r12
     781:      	mov	qword ptr [rbp + 0x2880], r13
     788:      	mov	qword ptr [rbp + 0x2850], rax
     78f:      	test	bl, 0x1
     792:      	mov	r15, qword ptr [rbp + 0x2818]
     799:      	cmove	r15, qword ptr [rbp + 0x2870]
     7a1:      	xor	ecx, ecx
     7a3:      	jmp	0x7b7 <main+0x777>
     7a5:      	nop	word ptr cs:[rax + rax]
     7b0:      	mov	rcx, qword ptr [rbp + 0x2810]
     7b7:      	cmp	rcx, 0x40
     7bb:      	je	0x610 <main+0x5d0>
     7c1:      	lea	rax, [rip]              # 0x7c8 <main+0x788>
     7c8:      	lea	rdi, [rcx + rax + 0x10]
     7cd:      	lea	r13, [rax + rcx]
     7d1:      	add	rcx, 0x10
     7d5:      	mov	qword ptr [rbp + 0x2810], rcx
     7dc:      	nop	dword ptr [rax]
     7e0:      	cmp	r13, rdi
     7e3:      	je	0x7b0 <main+0x770>
     7e5:      	mov	r12, qword ptr [rbp + 0x2870]
     7ec:      	mov	rdx, qword ptr [rbp + 0x2890]
     7f3:      	mov	r8d, 0x40000
     7f9:      	mov	rcx, r12
     7fc:      	call	0x801 <main+0x7c1>
     801:      	mov	rax, qword ptr [rbp + 0x2850]
     808:      	mov	r9, qword ptr [rbp + 0x2880]
     80f:      	mov	qword ptr [rbp + 0x27f0], rsi
     816:      	mov	qword ptr [rbp + 0x27e8], r14
     81d:      	mov	qword ptr [rbp + 0x27e0], rax
     824:      	mov	qword ptr [rbp + 0x27d8], r9
     82b:      	mov	rdx, qword ptr [rbp + 0x2818]
     832:      	mov	rcx, r12
     835:      	mov	r8d, ebx
     838:      	call	qword ptr [r13]
     83c:      	nop
     83d:      	cmp	rax, r15
     840:      	jne	0x85f <main+0x81f>
     842:      	mov	rdx, qword ptr [rbp + 0x2880]
     849:      	mov	r8d, 0x40000
     84f:      	mov	rcx, rax
     852:      	call	0x857 <main+0x817>
     857:      	add	r13, 0x8
     85b:      	test	eax, eax
     85d:      	je	0x7e0 <main+0x7a0>
     85f:      	mov	rax, qword ptr [rbp + 0x2850]
     866:      	mov	rdx, qword ptr [rbp + 0x2880]
     86d:      	mov	qword ptr [rbp + 0x27f0], rsi
     874:      	mov	qword ptr [rbp + 0x27e8], r14
     87b:      	mov	qword ptr [rbp + 0x27e0], rax
     882:      	mov	qword ptr [rbp + 0x27d8], rdx
     889:      	mov	ecx, 0x2
     88e:      	call	0x893 <main+0x853>
     893:      	nop
     894:      	lea	rdx, [rip]              # 0x89b <main+0x85b>
     89b:      	lea	r8, [rip]               # 0x8a2 <main+0x862>
     8a2:      	mov	rcx, rax
     8a5:      	call	0x8aa <main+0x86a>
     8aa:      	mov	rdx, qword ptr [rbp + 0x2880]
     8b1:      	mov	rax, qword ptr [rbp + 0x2850]
     8b8:      	mov	qword ptr [rbp + 0x27f0], rsi
     8bf:      	mov	qword ptr [rbp + 0x27e8], r14
     8c6:      	mov	qword ptr [rbp + 0x27e0], rax
     8cd:      	mov	qword ptr [rbp + 0x27d8], rdx
     8d4:      	mov	ecx, 0x1
     8d9:      	call	0x8de <main+0x89e>
     8de:      	nop
     8df:      	lea	rcx, [rip]              # 0x8e6 <main+0x8a6>
     8e6:      	call	0x8eb <main+0x8ab>
     8eb:      	mov	rdx, rsi
     8ee:      	mov	rcx, r14
     8f1:      	xor	ebx, ebx
     8f3:      	test	rcx, rcx
     8f6:      	jne	0x1863 <main+0x1823>
     8fc:      	mov	rcx, qword ptr [rbp + 0x2880]
     903:      	test	rcx, rcx
     906:      	jne	0x189c <main+0x185c>
     90c:      	jmp	0x18d2 <main+0x1892>
     911:      	lea	rcx, [rbp + 0x2830]
     918:      	mov	edx, 0x1
     91d:      	call	0x922 <main+0x8e2>
     922:      	nop
     923:      	mov	rax, qword ptr [rbp + 0x2830]
     92a:      	mov	r12, qword ptr [rbp + 0x2890]
     931:      	movabs	rcx, 0x186a000000000
     93b:      	mov	dword ptr [rbp + 0x2864], 0x32
     945:      	mov	qword ptr [rax], rcx
     948:      	add	rax, 0x8
     94c:      	mov	qword ptr [rbp + 0x2838], rax
     953:      	jmp	0xa0e <main+0x9ce>
     958:      	lea	rcx, [rbp + 0x2830]
     95f:      	mov	edx, 0x1
     964:      	call	0x969 <main+0x929>
     969:      	nop
     96a:      	mov	rax, qword ptr [rbp + 0x2830]
     971:      	mov	r12, qword ptr [rbp + 0x2890]
     978:      	movabs	rcx, 0x10000000000000
     982:      	mov	dword ptr [rbp + 0x2864], 0x1
     98c:      	mov	qword ptr [rax], rcx
     98f:      	add	rax, 0x8
     993:      	mov	qword ptr [rbp + 0x2838], rax
     99a:      	jmp	0xa0e <main+0x9ce>
     99c:      	lea	rcx, [rbp + 0x2830]
     9a3:      	mov	edx, 0x8
     9a8:      	call	0x9ad <main+0x96d>
     9ad:      	nop
     9ae:      	movups	xmm1, xmmword ptr [rip + 0x60] # 0xa15 <main+0x9d5>
     9b5:      	mov	rax, qword ptr [rbp + 0x2830]
     9bc:      	movdqu	xmm0, xmmword ptr [rip + 0x70] # 0xa34 <main+0x9f4>
     9c4:      	movdqu	xmm2, xmmword ptr [rip + 0x50] # 0xa1c <main+0x9dc>
     9cc:      	mov	r12, qword ptr [rbp + 0x2890]
     9d3:      	mov	dword ptr [rbp + 0x2864], 0x14
     9dd:      	movups	xmmword ptr [rax + 0x20], xmm1
     9e1:      	movdqu	xmm1, xmmword ptr [rip + 0x40] # 0xa29 <main+0x9e9>
     9e9:      	movdqu	xmmword ptr [rax + 0x30], xmm0
     9ee:      	movdqu	xmmword ptr [rax + 0x10], xmm2
     9f3:      	movdqu	xmmword ptr [rax], xmm1
     9f7:      	add	rax, 0x40
     9fb:      	mov	qword ptr [rbp + 0x2838], rax
     a02:      	jmp	0xa0e <main+0x9ce>
     a04:      	mov	dword ptr [rbp + 0x2864], 0xc
     a0e:      	mov	ecx, dword ptr [rbp + 0x287c]
     a14:      	mov	eax, 0x2
     a19:      	mov	dword ptr [rbp + 0x138c], 0xffffffff
     a23:      	xor	ecx, 0xabc131
     a29:      	mov	dword ptr [rbp + 0xc], ecx
     a2c:      	nop	dword ptr [rax]
     a30:      	mov	edx, ecx
     a32:      	shr	edx, 0x1e
     a35:      	xor	edx, ecx
     a37:      	imul	ecx, edx, 0x6c078965
     a3d:      	lea	ecx, [rax + rcx - 0x1]
     a41:      	mov	dword ptr [rbp + 4*rax + 0x8], ecx
     a45:      	inc	rax
     a48:      	cmp	rax, 0x271
     a4e:      	jne	0xa30 <main+0x9f0>
     a50:      	mov	rdi, qword ptr [rbp + 0x2870]
     a57:      	xor	esi, esi
     a59:      	mov	dword ptr [rbp + 0x8], 0x270
     a60:      	cmp	esi, 0x8
     a63:      	jae	0xab0 <main+0xa70>
     a65:      	nop	word ptr cs:[rax + rax]
     a70:      	mov	r8d, 0x40000
     a76:      	mov	rcx, rdi
     a79:      	mov	rdx, r12
     a7c:      	call	0xa81 <main+0xa41>
     a81:      	mov	eax, esi
     a83:      	and	eax, 0x1
     a86:      	mov	rdx, qword ptr [rbp + 0x2818]
     a8d:      	mov	r8d, 0x800
     a93:      	lea	r9, [rip]               # 0xa9a <main+0xa5a>
     a9a:      	mov	rcx, rdi
     a9d:      	call	qword ptr [r9 + 8*rax]
     aa1:      	nop
     aa2:      	mov	r12, qword ptr [rbp + 0x2890]
     aa9:      	inc	esi
     aab:      	cmp	esi, 0x8
     aae:      	jb	0xa70 <main+0xa30>
     ab0:      	lea	rcx, [rip]              # 0xab7 <main+0xa77>
     ab7:      	call	0xabc <main+0xa7c>
     abc:      	movq	xmm7, qword ptr [rip]   # 0xac4 <main+0xa84>
     ac4:      	movapd	xmm8, xmmword ptr [rip] # 0xacd <main+0xa8d>
     acd:      	movsd	xmm10, qword ptr [rip]  # 0xad6 <main+0xa96>
     ad6:      	movapd	xmm11, xmmword ptr [rip] # 0xadf <main+0xa9f>
     adf:      	movsd	xmm12, qword ptr [rip]  # 0xae8 <main+0xaa8>
     ae8:      	movsd	xmm13, qword ptr [rip]  # 0xaf1 <main+0xab1>
     af1:      	movdqa	xmm14, xmmword ptr [rip] # 0xafa <main+0xaba>
     afa:      	movdqa	xmm15, xmmword ptr [rip] # 0xb03 <main+0xac3>
     b03:      	movdqa	xmm6, xmmword ptr [rip] # 0xb0b <main+0xacb>
     b0b:      	mov	eax, dword ptr [rbp + 0x287c]
     b11:      	mov	esi, 0x270
     b16:      	lea	r14, [rbp + 0x1390]
     b1d:      	mov	edi, 0x80000000
     b22:      	mov	r12d, 0xffffffff
     b28:      	xor	ebx, ebx
     b2a:      	mov	ecx, eax
     b2c:      	xor	ecx, 0x4ec596
     b32:      	xor	eax, 0x4ec595
     b37:      	mov	dword ptr [rbp + 0x27a4], ecx
     b3d:      	mov	dword ptr [rbp + 0x27a8], eax
     b43:      	jmp	0xb52 <main+0xb12>
     b45:      	nop	word ptr cs:[rax + rax]
     b50:      	inc	ebx
     b52:      	cmp	ebx, dword ptr [rbp + 0x2864]
     b58:      	jae	0x17e4 <main+0x17a4>
     b5e:      	mov	rax, qword ptr [rbp + 0x2838]
     b65:      	mov	rcx, qword ptr [rbp + 0x2830]
     b6c:      	mov	qword ptr [rbp + 0x27c0], rax
     b73:      	cmp	rcx, rax
     b76:      	je	0xea5 <main+0xe65>
     b7c:      	lea	r10, [rcx + 0x8]
     b80:      	cmp	r10, rax
     b83:      	je	0xea5 <main+0xe65>
     b89:      	mov	r11d, 0x1
     b8f:      	jmp	0xbb1 <main+0xb71>
     b91:      	nop	word ptr cs:[rax + rax]
     ba0:      	add	r10, 0x8
     ba4:      	cmp	r10, qword ptr [rbp + 0x27c0]
     bab:      	je	0xe90 <main+0xe50>
     bb1:      	mov	r15, r11
     bb4:      	inc	r11
     bb7:      	mov	r13, rcx
     bba:      	xor	ecx, ecx
     bbc:      	xor	eax, eax
     bbe:      	nop
     bc0:      	cmp	esi, 0x270
     bc6:      	jne	0xc30 <main+0xbf0>
     bc8:      	mov	edx, 0x4
     bcd:      	nop	dword ptr [rax]
     bd0:      	movdqu	xmm0, xmmword ptr [rbp + rdx + 0x8]
     bd6:      	movdqu	xmm1, xmmword ptr [rbp + rdx + 0xc]
     bdc:      	movdqu	xmm3, xmmword ptr [rbp + rdx + 0x63c]
     be5:      	movdqa	xmm2, xmm1
     be9:      	pand	xmm0, xmm14
     bee:      	pand	xmm2, xmm15
     bf3:      	pslld	xmm1, 0x1f
     bf8:      	por	xmm2, xmm0
     bfc:      	psrad	xmm1, 0x1f
     c01:      	psrld	xmm2, 0x1
     c06:      	pand	xmm1, xmm6
     c0a:      	pxor	xmm3, xmm2
     c0e:      	pxor	xmm3, xmm1
     c12:      	movdqu	xmmword ptr [rbp + rdx + 0x9c8], xmm3
     c1b:      	add	rdx, 0x10
     c1f:      	cmp	rdx, 0x9c4
     c26:      	jne	0xbd0 <main+0xb90>
     c28:      	mov	esi, dword ptr [rbp + 0x8]
     c2b:      	jmp	0xd98 <main+0xd58>
     c30:      	cmp	esi, 0x4e0
     c36:      	jb	0xd98 <main+0xd58>
     c3c:      	mov	rdx, -0x380
     c43:      	nop	word ptr cs:[rax + rax]
     c50:      	movdqu	xmm0, xmmword ptr [rbp + rdx + 0xd4c]
     c59:      	movdqu	xmm1, xmmword ptr [rbp + rdx + 0xd50]
     c62:      	movdqu	xmm3, xmmword ptr [rbp + rdx + 0x1380]
     c6b:      	movdqa	xmm2, xmm1
     c6f:      	pand	xmm0, xmm14
     c74:      	pand	xmm2, xmm15
     c79:      	pslld	xmm1, 0x1f
     c7e:      	por	xmm2, xmm0
     c82:      	psrad	xmm1, 0x1f
     c87:      	psrld	xmm2, 0x1
     c8c:      	pand	xmm1, xmm6
     c90:      	pxor	xmm3, xmm2
     c94:      	pxor	xmm3, xmm1
     c98:      	movdqu	xmmword ptr [rbp + rdx + 0x38c], xmm3
     ca1:      	add	rdx, 0x10
     ca5:      	jne	0xc50 <main+0xc10>
     ca7:      	xor	edx, edx
     ca9:      	nop	dword ptr [rax]
     cb0:      	mov	r9d, dword ptr [rbp + 4*rdx + 0xd50]
     cb8:      	mov	r8d, dword ptr [rbp + 4*rdx + 0xd4c]
     cc0:      	mov	esi, r9d
     cc3:      	and	r9d, 0x1
     cc7:      	and	r8d, edi
     cca:      	and	esi, 0x7ffffffe
     cd0:      	neg	r9d
     cd3:      	or	esi, r8d
     cd6:      	and	r9d, 0x9908b0df
     cdd:      	xor	r9d, dword ptr [rbp + 4*rdx + 0x1380]
     ce5:      	shr	esi
     ce7:      	xor	r9d, esi
     cea:      	mov	dword ptr [rbp + 4*rdx + 0x38c], r9d
     cf2:      	inc	rdx
     cf5:      	cmp	rdx, 0x3
     cf9:      	jne	0xcb0 <main+0xc70>
     cfb:      	xor	edx, edx
     cfd:      	nop	dword ptr [rax]
     d00:      	movdqu	xmm0, xmmword ptr [rbp + 4*rdx + 0xd58]
     d09:      	movdqu	xmm1, xmmword ptr [rbp + 4*rdx + 0xd5c]
     d12:      	movdqu	xmm3, xmmword ptr [rbp + 4*rdx + 0xc]
     d18:      	movdqa	xmm2, xmm1
     d1c:      	pand	xmm0, xmm14
     d21:      	pand	xmm2, xmm15
     d26:      	pslld	xmm1, 0x1f
     d2b:      	por	xmm2, xmm0
     d2f:      	psrad	xmm1, 0x1f
     d34:      	psrld	xmm2, 0x1
     d39:      	pand	xmm1, xmm6
     d3d:      	pxor	xmm3, xmm2
     d41:      	pxor	xmm3, xmm1
     d45:      	movdqu	xmmword ptr [rbp + 4*rdx + 0x398], xmm3
     d4e:      	add	rdx, 0x4
     d52:      	cmp	rdx, 0x18c
     d59:      	jne	0xd00 <main+0xcc0>
     d5b:      	mov	r8d, dword ptr [rbp + 0xc]
     d5f:      	mov	edx, dword ptr [rbp + 0x1388]
     d65:      	xor	esi, esi
     d67:      	mov	r9d, r8d
     d6a:      	and	r8d, 0x1
     d6e:      	and	edx, edi
     d70:      	and	r9d, 0x7ffffffe
     d77:      	neg	r8d
     d7a:      	or	r9d, edx
     d7d:      	and	r8d, 0x9908b0df
     d84:      	xor	r8d, dword ptr [rbp + 0x63c]
     d8b:      	shr	r9d
     d8e:      	xor	r8d, r9d
     d91:      	mov	dword ptr [rbp + 0x9c8], r8d
     d98:      	mov	edx, esi
     d9a:      	mov	r8d, esi
     d9d:      	lea	esi, [rdx + 0x1]
     da0:      	shl	rcx, 0x20
     da4:      	shl	rax, 0x20
     da8:      	mov	dword ptr [rbp + 0x8], esi
     dab:      	or	rcx, r12
     dae:      	mov	edx, dword ptr [rbp + 4*r8 + 0xc]
     db3:      	mov	r8d, edx
     db6:      	shr	r8d, 0xb
     dba:      	and	r8d, dword ptr [rbp + 0x138c]
     dc1:      	xor	r8d, edx
     dc4:      	mov	edx, r8d
     dc7:      	shl	edx, 0x7
     dca:      	and	edx, 0x9d2c5680
     dd0:      	xor	edx, r8d
     dd3:      	mov	r8d, edx
     dd6:      	shl	r8d, 0xf
     dda:      	and	r8d, 0xefc60000
     de1:      	xor	r8d, edx
     de4:      	mov	edx, r8d
     de7:      	shr	edx, 0x12
     dea:      	xor	edx, r8d
     ded:      	or	rax, rdx
     df0:      	cmp	rcx, r15
     df3:      	jb	0xbc0 <main+0xb80>
     df9:      	mov	rdx, rax
     dfc:      	or	rdx, r11
     dff:      	shr	rdx, 0x20
     e03:      	je	0xe2b <main+0xdeb>
     e05:      	xor	edx, edx
     e07:      	div	r11
     e0a:      	mov	r8, rdx
     e0d:      	mov	r9, rax
     e10:      	mov	rax, rcx
     e13:      	or	rax, r11
     e16:      	shr	rax, 0x20
     e1a:      	je	0xe42 <main+0xe02>
     e1c:      	mov	rax, rcx
     e1f:      	xor	edx, edx
     e21:      	div	r11
     e24:      	cmp	r9, rax
     e27:      	jae	0xe4e <main+0xe0e>
     e29:      	jmp	0xe61 <main+0xe21>
     e2b:      	xor	edx, edx
     e2d:      	div	r11d
     e30:      	mov	r8d, edx
     e33:      	mov	r9d, eax
     e36:      	mov	rax, rcx
     e39:      	or	rax, r11
     e3c:      	shr	rax, 0x20
     e40:      	jne	0xe1c <main+0xddc>
     e42:      	mov	eax, ecx
     e44:      	xor	edx, edx
     e46:      	div	r11d
     e49:      	cmp	r9, rax
     e4c:      	jb	0xe61 <main+0xe21>
     e4e:      	mov	ecx, 0x0
     e53:      	mov	eax, 0x0
     e58:      	cmp	rdx, r15
     e5b:      	jne	0xbc0 <main+0xb80>
     e61:      	mov	rcx, r13
     e64:      	cmp	r8, r15
     e67:      	je	0xba0 <main+0xb60>
     e6d:      	mov	rax, qword ptr [r10]
     e70:      	mov	rcx, qword ptr [r13 + 8*r8]
     e75:      	mov	qword ptr [r10], rcx
     e78:      	mov	rcx, r13
     e7b:      	mov	qword ptr [r13 + 8*r8], rax
     e80:      	jmp	0xba0 <main+0xb60>
     e85:      	nop	word ptr cs:[rax + rax]
     e90:      	mov	rcx, qword ptr [rbp + 0x2830]
     e97:      	mov	rax, qword ptr [rbp + 0x2838]
     e9e:      	mov	qword ptr [rbp + 0x27c0], rax
     ea5:      	mov	rax, qword ptr [rbp + 0x2788]
     eac:      	imul	r9d, ebx, 0x65
     eb0:      	mov	r8d, ebx
     eb3:      	add	r9d, dword ptr [rbp + 0x287c]
     eba:      	xor	r8d, 0x31
     ebe:      	mov	qword ptr [rbp + 0x2768], rbx
     ec5:      	mov	dword ptr [rbp + 0x279c], esi
     ecb:      	lea	edx, [rbx + rax]
     ece:      	mov	dword ptr [rbp + 0x27ac], r9d
     ed5:      	and	edx, 0x1
     ed8:      	or	r8d, dword ptr [rbp + 0x2878]
     edf:      	mov	dword ptr [rbp + 0x2794], edx
     ee5:      	sete	byte ptr [rbp + 0x288d]
     eec:      	shl	edx, 0x8
     eef:      	add	edx, 0x100
     ef5:      	mov	dword ptr [rbp + 0x2798], edx
     efb:      	jmp	0xf0b <main+0xecb>
     efd:      	nop	dword ptr [rax]
     f00:      	mov	rcx, qword ptr [rbp + 0x2780]
     f07:      	add	rcx, 0x8
     f0b:      	cmp	rcx, qword ptr [rbp + 0x27c0]
     f12:      	je	0xb50 <main+0xb10>
     f18:      	mov	qword ptr [rbp + 0x2780], rcx
     f1f:      	mov	ecx, dword ptr [rcx + 0x4]
     f22:      	cmp	ebx, 0x2
     f25:      	setae	al
     f28:      	cmp	ecx, 0x10000
     f2e:      	mov	dword ptr [rbp + 0x2820], ecx
     f34:      	sete	cl
     f37:      	test	cl, al
     f39:      	jne	0xf00 <main+0xec0>
     f3b:      	mov	rax, qword ptr [rbp + 0x2780]
     f42:      	cmp	dword ptr [rbp + 0x2878], 0x0
     f49:      	mov	eax, dword ptr [rax]
     f4b:      	mov	dword ptr [rbp + 0x27d4], eax
     f51:      	je	0x1210 <main+0x11d0>
     f57:      	mov	ecx, dword ptr [rbp + 0x27ac]
     f5d:      	mov	eax, 0x2
     f62:      	mov	dword ptr [rbp + 0x2714], 0xffffffff
     f6c:      	mov	dword ptr [rbp + 0x1394], ecx
     f72:      	nop	word ptr cs:[rax + rax]
     f80:      	mov	edx, ecx
     f82:      	shr	edx, 0x1e
     f85:      	xor	edx, ecx
     f87:      	imul	ecx, edx, 0x6c078965
     f8d:      	lea	ecx, [rax + rcx - 0x1]
     f91:      	mov	dword ptr [rbp + 4*rax + 0x1390], ecx
     f98:      	inc	rax
     f9b:      	cmp	rax, 0x271
     fa1:      	jne	0xf80 <main+0xf40>
     fa3:      	mov	r10, qword ptr [rbp + 0x2890]
     faa:      	mov	ecx, 0x270
     faf:      	xor	eax, eax
     fb1:      	mov	dword ptr [rbp + 0x1390], 0x270
     fbb:      	jmp	0x101f <main+0xfdf>
     fbd:      	nop	dword ptr [rax]
     fc0:      	mov	edx, ecx
     fc2:      	inc	ecx
     fc4:      	mov	dword ptr [rbp + 0x1390], ecx
     fca:      	mov	edx, dword ptr [rbp + 4*rdx + 0x1394]
     fd1:      	mov	r8d, edx
     fd4:      	shr	r8d, 0xb
     fd8:      	and	r8d, dword ptr [rbp + 0x2714]
     fdf:      	xor	r8d, edx
     fe2:      	mov	edx, r8d
     fe5:      	shl	edx, 0x7
     fe8:      	and	edx, 0x9d2c5680
     fee:      	xor	edx, r8d
     ff1:      	mov	r8d, edx
     ff4:      	shl	r8d, 0xf
     ff8:      	and	r8d, 0xefc60000
     fff:      	xor	r8d, edx
    1002:      	mov	edx, r8d
    1005:      	shr	edx, 0x12
    1008:      	xor	edx, r8d
    100b:      	cmp	rax, 0x3fffc
    1011:      	mov	dword ptr [r10 + rax], edx
    1015:      	lea	rax, [rax + 0x4]
    1019:      	jae	0x1210 <main+0x11d0>
    101f:      	cmp	ecx, 0x270
    1025:      	jne	0x10a0 <main+0x1060>
    1027:      	mov	ecx, 0x4
    102c:      	nop	dword ptr [rax]
    1030:      	movdqu	xmm0, xmmword ptr [rbp + rcx + 0x1390]
    1039:      	movdqu	xmm1, xmmword ptr [rbp + rcx + 0x1394]
    1042:      	movdqu	xmm3, xmmword ptr [rbp + rcx + 0x19c4]
    104b:      	movdqa	xmm2, xmm1
    104f:      	pand	xmm0, xmm14
    1054:      	pand	xmm2, xmm15
    1059:      	pslld	xmm1, 0x1f
    105e:      	por	xmm2, xmm0
    1062:      	psrad	xmm1, 0x1f
    1067:      	psrld	xmm2, 0x1
    106c:      	pand	xmm1, xmm6
    1070:      	pxor	xmm3, xmm2
    1074:      	pxor	xmm3, xmm1
    1078:      	movdqu	xmmword ptr [rbp + rcx + 0x1d50], xmm3
    1081:      	add	rcx, 0x10
    1085:      	cmp	rcx, 0x9c4
    108c:      	jne	0x1030 <main+0xff0>
    108e:      	mov	ecx, dword ptr [rbp + 0x1390]
    1094:      	jmp	0xfc0 <main+0xf80>
    1099:      	nop	dword ptr [rax]
    10a0:      	cmp	ecx, 0x4e0
    10a6:      	jb	0xfc0 <main+0xf80>
    10ac:      	mov	rcx, -0x380
    10b3:      	nop	word ptr cs:[rax + rax]
    10c0:      	movdqu	xmm0, xmmword ptr [rbp + rcx + 0x20d4]
    10c9:      	movdqu	xmm1, xmmword ptr [rbp + rcx + 0x20d8]
    10d2:      	movdqu	xmm3, xmmword ptr [rbp + rcx + 0x2708]
    10db:      	movdqa	xmm2, xmm1
    10df:      	pand	xmm0, xmm14
    10e4:      	pand	xmm2, xmm15
    10e9:      	pslld	xmm1, 0x1f
    10ee:      	por	xmm2, xmm0
    10f2:      	psrad	xmm1, 0x1f
    10f7:      	psrld	xmm2, 0x1
    10fc:      	pand	xmm1, xmm6
    1100:      	pxor	xmm3, xmm2
    1104:      	pxor	xmm3, xmm1
    1108:      	movdqu	xmmword ptr [rbp + rcx + 0x1714], xmm3
    1111:      	add	rcx, 0x10
    1115:      	jne	0x10c0 <main+0x1080>
    1117:      	xor	ecx, ecx
    1119:      	nop	dword ptr [rax]
    1120:      	mov	r8d, dword ptr [rbp + 4*rcx + 0x20d8]
    1128:      	mov	edx, dword ptr [rbp + 4*rcx + 0x20d4]
    112f:      	mov	r9d, r8d
    1132:      	and	r8d, 0x1
    1136:      	and	edx, edi
    1138:      	and	r9d, 0x7ffffffe
    113f:      	neg	r8d
    1142:      	or	r9d, edx
    1145:      	and	r8d, 0x9908b0df
    114c:      	xor	r8d, dword ptr [rbp + 4*rcx + 0x2708]
    1154:      	shr	r9d
    1157:      	xor	r8d, r9d
    115a:      	mov	dword ptr [rbp + 4*rcx + 0x1714], r8d
    1162:      	inc	rcx
    1165:      	cmp	rcx, 0x3
    1169:      	jne	0x1120 <main+0x10e0>
    116b:      	xor	ecx, ecx
    116d:      	nop	dword ptr [rax]
    1170:      	movdqu	xmm0, xmmword ptr [rbp + 4*rcx + 0x20e0]
    1179:      	movdqu	xmm1, xmmword ptr [rbp + 4*rcx + 0x20e4]
    1182:      	movdqu	xmm3, xmmword ptr [rbp + 4*rcx + 0x1394]
    118b:      	movdqa	xmm2, xmm1
    118f:      	pand	xmm0, xmm14
    1194:      	pand	xmm2, xmm15
    1199:      	pslld	xmm1, 0x1f
    119e:      	por	xmm2, xmm0
    11a2:      	psrad	xmm1, 0x1f
    11a7:      	psrld	xmm2, 0x1
    11ac:      	pand	xmm1, xmm6
    11b0:      	pxor	xmm3, xmm2
    11b4:      	pxor	xmm3, xmm1
    11b8:      	movdqu	xmmword ptr [rbp + 4*rcx + 0x1720], xmm3
    11c1:      	add	rcx, 0x4
    11c5:      	cmp	rcx, 0x18c
    11cc:      	jne	0x1170 <main+0x1130>
    11ce:      	mov	edx, dword ptr [rbp + 0x1394]
    11d4:      	mov	ecx, dword ptr [rbp + 0x2710]
    11da:      	mov	r8d, edx
    11dd:      	and	edx, 0x1
    11e0:      	and	ecx, edi
    11e2:      	and	r8d, 0x7ffffffe
    11e9:      	neg	edx
    11eb:      	or	r8d, ecx
    11ee:      	xor	ecx, ecx
    11f0:      	and	edx, 0x9908b0df
    11f6:      	xor	edx, dword ptr [rbp + 0x19c4]
    11fc:      	shr	r8d
    11ff:      	xor	edx, r8d
    1202:      	mov	dword ptr [rbp + 0x1d50], edx
    1208:      	jmp	0xfc0 <main+0xf80>
    120d:      	nop	dword ptr [rax]
    1210:      	movsxd	rcx, dword ptr [rbp + 0x27d4]
    1217:      	mov	edx, dword ptr [rbp + 0x2820]
    121d:      	lea	rax, [rip]              # 0x1224 <main+0x11e4>
    1224:      	shl	rcx, 0x4
    1228:      	add	rcx, rax
    122b:      	cmp	edx, 0x80
    1231:      	mov	eax, 0x80
    1236:      	xorps	xmm9, xmm9
    123a:      	cvtsi2sd	xmm9, edx
    123f:      	mulsd	xmm9, qword ptr [rip]   # 0x1248 <main+0x1208>
    1248:      	cmovl	eax, edx
    124b:      	test	dl, 0x1
    124e:      	mov	qword ptr [rbp + 0x2758], rcx
    1255:      	mov	dword ptr [rbp + 0x2790], eax
    125b:      	mov	rax, qword ptr [rbp + 0x2818]
    1262:      	cmove	rax, qword ptr [rbp + 0x2870]
    126a:      	mov	qword ptr [rbp + 0x2760], rax
    1271:      	mov	eax, edx
    1273:      	xor	eax, 0x100000
    1278:      	mov	ecx, eax
    127a:      	or	ecx, dword ptr [rbp + 0x27a8]
    1280:      	sete	byte ptr [rbp + 0x288e]
    1287:      	or	eax, dword ptr [rbp + 0x27a4]
    128d:      	setne	byte ptr [rbp + 0x288f]
    1294:      	xor	eax, eax
    1296:      	cmp	eax, 0x3
    1299:      	ja	0xf00 <main+0xec0>
    129f:      	nop
    12a0:      	mov	qword ptr [rbp + 0x2810], rax
    12a7:      	dec	eax
    12a9:      	xor	r13d, r13d
    12ac:      	mov	rdi, qword ptr [rbp + 0x2870]
    12b3:      	mov	rdx, qword ptr [rbp + 0x2890]
    12ba:      	mov	r8d, 0x40000
    12c0:      	cmp	eax, 0x2
    12c3:      	mov	rax, qword ptr [rbp + 0x2758]
    12ca:      	setb	r13b
    12ce:      	xor	r13d, dword ptr [rbp + 0x2794]
    12d5:      	mov	rcx, rdi
    12d8:      	mov	rsi, qword ptr [rax + 8*r13]
    12dc:      	call	0x12e1 <main+0x12a1>
    12e1:      	nop
    12e2:      	mov	rdx, qword ptr [rbp + 0x2818]
    12e9:      	mov	r8d, dword ptr [rbp + 0x2790]
    12f0:      	mov	rcx, rdi
    12f3:      	call	rsi
    12f5:      	nop
    12f6:      	mov	rcx, qword ptr [rbp + 0x2870]
    12fd:      	mov	rdx, qword ptr [rbp + 0x2890]
    1304:      	mov	r8d, 0x40000
    130a:      	call	0x130f <main+0x12cf>
    130f:      	mov	qword ptr [rbp + 0x1390], 0x0
    131a:      	mov	qword ptr [rbp + 0x2868], 0x0
    1325:      	mov	qword ptr [rbp + 0x27f8], 0x0
    1330:      	mov	qword ptr [rbp + 0x27b0], 0x0
    133b:      	mov	qword ptr [rbp + 0x27b8], 0x0
    1346:      	mov	qword ptr [rbp + 0x2800], 0x0
    1351:      	mov	qword ptr [rbp + 0x2808], 0x0
    135c:      	lea	rdx, [rbp + 0x2868]
    1363:      	lea	r8, [rbp + 0x27f8]
    136a:      	mov	rcx, r14
    136d:      	call	qword ptr [rip]         # 0x1373 <main+0x1333>
    1373:      	nop
    1374:      	call	qword ptr [rip]         # 0x137a <main+0x133a>
    137a:      	nop
    137b:      	lea	rcx, [rbp + 0x2808]
    1382:      	lea	rdx, [rbp + 0x27b0]
    1389:      	lea	r8, [rbp + 0x27b8]
    1390:      	lea	r9, [rbp + 0x2800]
    1397:      	mov	qword ptr [rsp + 0x20], rcx
    139c:      	mov	rcx, rax
    139f:      	call	qword ptr [rip]         # 0x13a5 <main+0x1365>
    13a5:      	nop
    13a6:      	mov	rax, qword ptr [rbp + 0x1390]
    13ad:      	mov	rdi, qword ptr [rbp + 0x27f8]
    13b4:      	mov	rdx, qword ptr [rbp + 0x2800]
    13bb:      	add	rdi, qword ptr [rbp + 0x2868]
    13c2:      	mov	qword ptr [rbp + 0x2748], rax
    13c9:      	mov	rax, qword ptr [rbp + 0x2808]
    13d0:      	mov	qword ptr [rbp + 0x2730], rdx
    13d7:      	mov	qword ptr [rbp + 0x2728], rax
    13de:      	mfence
    13e1:      	mov	rcx, r14
    13e4:      	call	qword ptr [rip]         # 0x13ea <main+0x13aa>
    13ea:      	nop
    13eb:      	mov	r15, qword ptr [rbp + 0x1390]
    13f2:      	mov	rcx, qword ptr [rbp + 0x2870]
    13f9:      	mov	rdx, qword ptr [rbp + 0x2818]
    1400:      	mov	r8d, dword ptr [rbp + 0x2820]
    1407:      	call	rsi
    1409:      	nop
    140a:      	mov	r12, rax
    140d:      	mfence
    1410:      	mov	rcx, r14
    1413:      	call	qword ptr [rip]         # 0x1419 <main+0x13d9>
    1419:      	nop
    141a:      	mov	rsi, qword ptr [rbp + 0x1390]
    1421:      	mov	qword ptr [rbp + 0x1390], 0x0
    142c:      	mov	qword ptr [rbp + 0x2868], 0x0
    1437:      	mov	qword ptr [rbp + 0x27f8], 0x0
    1442:      	mov	qword ptr [rbp + 0x27b0], 0x0
    144d:      	mov	qword ptr [rbp + 0x27b8], 0x0
    1458:      	mov	qword ptr [rbp + 0x2800], 0x0
    1463:      	mov	qword ptr [rbp + 0x2808], 0x0
    146e:      	lea	rdx, [rbp + 0x2868]
    1475:      	lea	r8, [rbp + 0x27f8]
    147c:      	mov	rcx, r14
    147f:      	call	qword ptr [rip]         # 0x1485 <main+0x1445>
    1485:      	nop
    1486:      	call	qword ptr [rip]         # 0x148c <main+0x144c>
    148c:      	nop
    148d:      	lea	rcx, [rbp + 0x2808]
    1494:      	lea	rdx, [rbp + 0x27b0]
    149b:      	lea	r8, [rbp + 0x27b8]
    14a2:      	lea	r9, [rbp + 0x2800]
    14a9:      	mov	qword ptr [rsp + 0x20], rcx
    14ae:      	mov	rcx, rax
    14b1:      	call	qword ptr [rip]         # 0x14b7 <main+0x1477>
    14b7:      	nop
    14b8:      	cmp	r12, qword ptr [rbp + 0x2760]
    14bf:      	jne	0x1971 <main+0x1931>
    14c5:      	cmp	rsi, r15
    14c8:      	je	0x1971 <main+0x1931>
    14ce:      	mov	rax, qword ptr [rbp + 0x1390]
    14d5:      	mov	rbx, qword ptr [rbp + 0x27f8]
    14dc:      	mov	qword ptr [rbp + 0x2738], rsi
    14e3:      	mov	rcx, qword ptr [rbp + 0x2808]
    14ea:      	mov	r14, qword ptr [rbp + 0x2800]
    14f1:      	mov	r8d, 0x40000
    14f7:      	add	rbx, qword ptr [rbp + 0x2868]
    14fe:      	mov	qword ptr [rbp + 0x2750], rax
    1505:      	mov	rax, qword ptr [rbp + 0x2810]
    150c:      	mov	qword ptr [rbp + 0x2740], rcx
    1513:      	mov	esi, eax
    1515:      	and	esi, 0x1
    1518:      	cmp	dword ptr [rbp + 0x2878], 0x0
    151f:      	cmove	eax, esi
    1522:      	test	eax, eax
    1524:      	je	0x1540 <main+0x1500>
    1526:      	mov	rdx, qword ptr [rbp + 0x2880]
    152d:      	mov	rcx, r12
    1530:      	call	0x1535 <main+0x14f5>
    1535:      	test	eax, eax
    1537:      	je	0x154f <main+0x150f>
    1539:      	jmp	0x199e <main+0x195e>
    153e:      	nop
    1540:      	mov	rcx, qword ptr [rbp + 0x2880]
    1547:      	mov	rdx, r12
    154a:      	call	0x154f <main+0x150f>
    154f:      	cmp	dword ptr [rbp + 0x2878], 0x0
    1556:      	setne	al
    1559:      	test	esi, esi
    155b:      	sete	cl
    155e:      	or	cl, al
    1560:      	jne	0x157b <main+0x153b>
    1562:      	mov	rcx, qword ptr [rbp + 0x2890]
    1569:      	mov	rdx, qword ptr [rbp + 0x2880]
    1570:      	mov	r8d, 0x40000
    1576:      	call	0x157b <main+0x153b>
    157b:      	mov	r9, qword ptr [rbp + 0x2738]
    1582:      	movabs	rax, -0x340d631b7bdddcdb
    158c:      	movabs	r8, 0x100000001b3
    1596:      	xor	ecx, ecx
    1598:      	sub	r9, r15
    159b:      	nop	dword ptr [rax + rax]
    15a0:      	movzx	edx, byte ptr [r12 + rcx]
    15a5:      	inc	rcx
    15a8:      	xor	rax, rdx
    15ab:      	imul	rax, r8
    15af:      	cmp	rcx, 0x40000
    15b6:      	jne	0x15a0 <main+0x1560>
    15b8:      	cmp	dword ptr [rbp + 0x287c], 0x135296a
    15c2:      	mov	r8, qword ptr [rbp + 0x2810]
    15c9:      	sete	cl
    15cc:      	cmp	r8d, 0x2
    15d0:      	setae	dl
    15d3:      	and	dl, byte ptr [rbp + 0x288d]
    15d9:      	and	dl, cl
    15db:      	cmp	dl, 0x1
    15de:      	jne	0x1600 <main+0x15c0>
    15e0:      	mov	rdx, qword ptr [rbp + 0x27c8]
    15e7:      	movabs	rcx, 0x2a61f1b6a1c8b57
    15f1:      	cmp	rax, rcx
    15f4:      	je	0x164c <main+0x160c>
    15f6:      	jmp	0x19cb <main+0x198b>
    15fb:      	nop	dword ptr [rax + rax]
    1600:      	cmp	byte ptr [rbp + 0x288e], 0x0
    1607:      	mov	rdx, qword ptr [rbp + 0x27c8]
    160e:      	je	0x1630 <main+0x15f0>
    1610:      	movabs	rcx, -0x59cd2fb43691d1ad
    161a:      	cmp	rax, rcx
    161d:      	je	0x164c <main+0x160c>
    161f:      	jmp	0x1a25 <main+0x19e5>
    1624:      	nop	word ptr cs:[rax + rax]
    1630:      	movabs	rcx, 0x1e4ab8b4b354bb6b
    163a:      	cmp	rax, rcx
    163d:      	sete	cl
    1640:      	or	cl, byte ptr [rbp + 0x288f]
    1646:      	je	0x19f8 <main+0x19b8>
    164c:      	mov	rcx, qword ptr [rbp + 0x2728]
    1653:      	movapd	xmm2, xmm10
    1658:      	add	rcx, qword ptr [rbp + 0x2730]
    165f:      	sub	r14, rcx
    1662:      	add	r14, qword ptr [rbp + 0x2740]
    1669:      	sub	rbx, rdi
    166c:      	movq	xmm1, r14
    1671:      	punpckldq	xmm1, xmm7      # xmm1 = xmm1[0],xmm7[0],xmm1[1],xmm7[1]
    1675:      	subpd	xmm1, xmm8
    167a:      	movapd	xmm0, xmm1
    167e:      	unpckhpd	xmm0, xmm1              # xmm0 = xmm0[1],xmm1[1]
    1682:      	addsd	xmm0, xmm1
    1686:      	mulsd	xmm0, qword ptr [rip]   # 0x168e <main+0x164e>
    168e:      	jbe	0x16e4 <main+0x16a4>
    1690:      	mov	rcx, qword ptr [rbp + 0x2750]
    1697:      	sub	rcx, qword ptr [rbp + 0x2748]
    169e:      	movq	xmm1, rcx
    16a3:      	punpckldq	xmm1, xmm7      # xmm1 = xmm1[0],xmm7[0],xmm1[1],xmm7[1]
    16a7:      	subpd	xmm1, xmm11
    16ac:      	movapd	xmm3, xmm1
    16b0:      	unpckhpd	xmm3, xmm1              # xmm3 = xmm3[1],xmm1[1]
    16b4:      	addsd	xmm3, xmm1
    16b8:      	movq	xmm1, rbx
    16bd:      	punpckldq	xmm1, xmm7      # xmm1 = xmm1[0],xmm7[0],xmm1[1],xmm7[1]
    16c1:      	subpd	xmm1, xmm11
    16c6:      	mulsd	xmm3, xmm12
    16cb:      	movapd	xmm2, xmm1
    16cf:      	unpckhpd	xmm2, xmm1              # xmm2 = xmm2[1],xmm1[1]
    16d3:      	addsd	xmm2, xmm1
    16d7:      	divsd	xmm3, xmm2
    16db:      	movapd	xmm2, xmm12
    16e0:      	subsd	xmm2, xmm3
    16e4:      	mov	rcx, qword ptr [rbp + 0x2720]
    16eb:      	movq	xmm3, r9
    16f0:      	shl	r13d, 0x8
    16f4:      	punpckldq	xmm3, xmm7      # xmm3 = xmm3[0],xmm7[0],xmm3[1],xmm7[1]
    16f8:      	add	r13d, 0x100
    16ff:      	subpd	xmm3, xmm8
    1704:      	movapd	xmm4, xmm3
    1708:      	unpckhpd	xmm4, xmm3              # xmm4 = xmm4[1],xmm3[1]
    170c:      	xorps	xmm1, xmm1
    170f:      	cvtsi2sd	xmm1, rcx
    1714:      	addsd	xmm4, xmm3
    1718:      	mulsd	xmm4, xmm13
    171d:      	mulsd	xmm1, xmm9
    1722:      	divsd	xmm1, xmm4
    1726:      	mov	qword ptr [rsp + 0x70], rax
    172b:      	mov	eax, dword ptr [rbp + 0x2798]
    1731:      	mov	qword ptr [rsp + 0x58], r9
    1736:      	mov	dword ptr [rsp + 0x40], r8d
    173b:      	mov	rbx, qword ptr [rbp + 0x2768]
    1742:      	mov	r8d, dword ptr [rbp + 0x27a0]
    1749:      	mov	r9d, dword ptr [rbp + 0x287c]
    1750:      	mov	qword ptr [rsp + 0x60], rcx
    1755:      	lea	rcx, [rip]              # 0x175c <main+0x171c>
    175c:      	movsd	qword ptr [rsp + 0x80], xmm0
    1765:      	movsd	qword ptr [rsp + 0x78], xmm2
    176b:      	mov	dword ptr [rsp + 0x50], r13d
    1770:      	movsd	qword ptr [rsp + 0x68], xmm1
    1776:      	mov	dword ptr [rsp + 0x48], eax
    177a:      	mov	eax, dword ptr [rbp + 0x2820]
    1780:      	mov	dword ptr [rsp + 0x38], ebx
    1784:      	mov	dword ptr [rsp + 0x30], eax
    1788:      	mov	eax, dword ptr [rbp + 0x27d4]
    178e:      	mov	dword ptr [rsp + 0x28], eax
    1792:      	mov	eax, dword ptr [rbp + 0x2824]
    1798:      	mov	dword ptr [rsp + 0x20], eax
    179c:      	call	0x17a1 <main+0x1761>
    17a1:      	nop
    17a2:      	lea	r14, [rbp + 0x1390]
    17a9:      	mov	ecx, 0x1
    17ae:      	call	0x17b3 <main+0x1773>
    17b3:      	nop
    17b4:      	mov	rcx, rax
    17b7:      	call	0x17bc <main+0x177c>
    17bc:      	mov	rax, qword ptr [rbp + 0x2810]
    17c3:      	mov	esi, dword ptr [rbp + 0x279c]
    17c9:      	mov	edi, 0x80000000
    17ce:      	mov	r12d, 0xffffffff
    17d4:      	inc	eax
    17d6:      	cmp	eax, 0x3
    17d9:      	jbe	0x12a0 <main+0x1260>
    17df:      	jmp	0xf00 <main+0xec0>
    17e4:      	mov	rcx, qword ptr [rbp + 0x2870]
    17eb:      	mov	r8d, 0x8000
    17f1:      	xor	edx, edx
    17f3:      	xor	ebx, ebx
    17f5:      	call	qword ptr [rip]         # 0x17fb <main+0x17bb>
    17fb:      	nop
    17fc:      	mov	rcx, qword ptr [rbp + 0x2830]
    1803:      	test	rcx, rcx
    1806:      	je	0x1845 <main+0x1805>
    1808:      	mov	rdx, qword ptr [rbp + 0x2840]
    180f:      	mov	r12, qword ptr [rbp + 0x2890]
    1816:      	sub	rdx, rcx
    1819:      	cmp	rdx, 0x1000
    1820:      	jb	0x183e <main+0x17fe>
    1822:      	mov	rax, qword ptr [rcx - 0x8]
    1826:      	add	rcx, -0x8
    182a:      	sub	rcx, rax
    182d:      	cmp	rcx, 0x20
    1831:      	jae	0x1b46 <main+0x1b06>
    1837:      	add	rdx, 0x27
    183b:      	mov	rcx, rax
    183e:      	call	0x1843 <main+0x1803>
    1843:      	jmp	0x184c <main+0x180c>
    1845:      	mov	r12, qword ptr [rbp + 0x2890]
    184c:      	mov	rcx, qword ptr [rbp + 0x2828]
    1853:      	mov	rdx, qword ptr [rbp + 0x2858]
    185a:      	test	rcx, rcx
    185d:      	je	0x8fc <main+0x8bc>
    1863:      	sub	rdx, rcx
    1866:      	cmp	rdx, 0x1000
    186d:      	jb	0x188b <main+0x184b>
    186f:      	mov	rax, qword ptr [rcx - 0x8]
    1873:      	add	rcx, -0x8
    1877:      	sub	rcx, rax
    187a:      	cmp	rcx, 0x20
    187e:      	jae	0x1b14 <main+0x1ad4>
    1884:      	add	rdx, 0x27
    1888:      	mov	rcx, rax
    188b:      	call	0x1890 <main+0x1850>
    1890:      	mov	rcx, qword ptr [rbp + 0x2880]
    1897:      	test	rcx, rcx
    189a:      	je	0x18d2 <main+0x1892>
    189c:      	mov	rax, qword ptr [rbp + 0x2850]
    18a3:      	sub	rax, rcx
    18a6:      	mov	rdx, rax
    18a9:      	cmp	rax, 0x1000
    18af:      	jb	0x18cd <main+0x188d>
    18b1:      	mov	rax, qword ptr [rcx - 0x8]
    18b5:      	add	rcx, -0x8
    18b9:      	sub	rcx, rax
    18bc:      	cmp	rcx, 0x20
    18c0:      	jae	0x1b2d <main+0x1aed>
    18c6:      	add	rdx, 0x27
    18ca:      	mov	rcx, rax
    18cd:      	call	0x18d2 <main+0x1892>
    18d2:      	lea	rax, [r12 + 0x40000]
    18da:      	sub	rax, r12
    18dd:      	mov	rdx, rax
    18e0:      	cmp	rax, 0x1000
    18e6:      	jb	0x1905 <main+0x18c5>
    18e8:      	mov	rax, qword ptr [r12 - 0x8]
    18ed:      	add	r12, -0x8
    18f1:      	sub	r12, rax
    18f4:      	cmp	r12, 0x20
    18f8:      	jae	0x1afb <main+0x1abb>
    18fe:      	add	rdx, 0x27
    1902:      	mov	r12, rax
    1905:      	mov	rcx, r12
    1908:      	call	0x190d <main+0x18cd>
    190d:      	movaps	xmm6, xmmword ptr [rbp + 0x28a0]
    1914:      	movaps	xmm7, xmmword ptr [rbp + 0x28b0]
    191b:      	movaps	xmm8, xmmword ptr [rbp + 0x28c0]
    1923:      	movaps	xmm9, xmmword ptr [rbp + 0x28d0]
    192b:      	movaps	xmm10, xmmword ptr [rbp + 0x28e0]
    1933:      	movaps	xmm11, xmmword ptr [rbp + 0x28f0]
    193b:      	movaps	xmm12, xmmword ptr [rbp + 0x2900]
    1943:      	movaps	xmm13, xmmword ptr [rbp + 0x2910]
    194b:      	movaps	xmm14, xmmword ptr [rbp + 0x2920]
    1953:      	movaps	xmm15, xmmword ptr [rbp + 0x2930]
    195b:      	mov	eax, ebx
    195d:      	add	rsp, 0x29c8
    1964:      	pop	rbx
    1965:      	pop	rdi
    1966:      	pop	rsi
    1967:      	pop	r12
    1969:      	pop	r13
    196b:      	pop	r14
    196d:      	pop	r15
    196f:      	pop	rbp
    1970:      	ret
    1971:      	mov	ecx, 0x2
    1976:      	call	0x197b <main+0x193b>
    197b:      	nop
    197c:      	lea	rdx, [rip]              # 0x1983 <main+0x1943>
    1983:      	lea	r8, [rip]               # 0x198a <main+0x194a>
    198a:      	mov	rcx, rax
    198d:      	call	0x1992 <main+0x1952>
    1992:      	nop
    1993:      	mov	ecx, 0x1
    1998:      	call	0x199d <main+0x195d>
    199d:      	nop
    199e:      	mov	ecx, 0x2
    19a3:      	call	0x19a8 <main+0x1968>
    19a8:      	nop
    19a9:      	lea	rdx, [rip]              # 0x19b0 <main+0x1970>
    19b0:      	lea	r8, [rip]               # 0x19b7 <main+0x1977>
    19b7:      	mov	rcx, rax
    19ba:      	call	0x19bf <main+0x197f>
    19bf:      	nop
    19c0:      	mov	ecx, 0x1
    19c5:      	call	0x19ca <main+0x198a>
    19ca:      	nop
    19cb:      	mov	ecx, 0x2
    19d0:      	call	0x19d5 <main+0x1995>
    19d5:      	nop
    19d6:      	lea	rdx, [rip]              # 0x19dd <main+0x199d>
    19dd:      	lea	r8, [rip]               # 0x19e4 <main+0x19a4>
    19e4:      	mov	rcx, rax
    19e7:      	call	0x19ec <main+0x19ac>
    19ec:      	nop
    19ed:      	mov	ecx, 0x1
    19f2:      	call	0x19f7 <main+0x19b7>
    19f7:      	nop
    19f8:      	mov	ecx, 0x2
    19fd:      	call	0x1a02 <main+0x19c2>
    1a02:      	nop
    1a03:      	lea	rdx, [rip]              # 0x1a0a <main+0x19ca>
    1a0a:      	lea	r8, [rip]               # 0x1a11 <main+0x19d1>
    1a11:      	mov	rcx, rax
    1a14:      	call	0x1a19 <main+0x19d9>
    1a19:      	nop
    1a1a:      	mov	ecx, 0x1
    1a1f:      	call	0x1a24 <main+0x19e4>
    1a24:      	nop
    1a25:      	mov	ecx, 0x2
    1a2a:      	call	0x1a2f <main+0x19ef>
    1a2f:      	nop
    1a30:      	lea	rdx, [rip]              # 0x1a37 <main+0x19f7>
    1a37:      	lea	r8, [rip]               # 0x1a3e <main+0x19fe>
    1a3e:      	mov	rcx, rax
    1a41:      	call	0x1a46 <main+0x1a06>
    1a46:      	nop
    1a47:      	mov	ecx, 0x1
    1a4c:      	call	0x1a51 <main+0x1a11>
    1a51:      	nop
    1a52:      	mov	ecx, 0x2
    1a57:      	call	0x1a5c <main+0x1a1c>
    1a5c:      	lea	rdx, [rip]              # 0x1a63 <main+0x1a23>
    1a63:      	lea	r8, [rip]               # 0x1a6a <main+0x1a2a>
    1a6a:      	mov	rcx, rax
    1a6d:      	call	0x1a72 <main+0x1a32>
    1a72:      	mov	ecx, 0x1
    1a77:      	call	0x1a7c <main+0x1a3c>
    1a7c:      	mov	ecx, 0x2
    1a81:      	call	0x1a86 <main+0x1a46>
    1a86:      	lea	rdx, [rip]              # 0x1a8d <main+0x1a4d>
    1a8d:      	lea	r8, [rip]               # 0x1a94 <main+0x1a54>
    1a94:      	mov	rcx, rax
    1a97:      	call	0x1a9c <main+0x1a5c>
    1a9c:      	mov	ecx, 0x1
    1aa1:      	call	0x1aa6 <main+0x1a66>
    1aa6:      	mov	ecx, 0x2
    1aab:      	call	0x1ab0 <main+0x1a70>
    1ab0:      	lea	rdx, [rip]              # 0x1ab7 <main+0x1a77>
    1ab7:      	lea	r8, [rip]               # 0x1abe <main+0x1a7e>
    1abe:      	mov	rcx, rax
    1ac1:      	call	0x1ac6 <main+0x1a86>
    1ac6:      	mov	ecx, 0x1
    1acb:      	call	0x1ad0 <main+0x1a90>
    1ad0:      	mov	ecx, 0x2
    1ad5:      	call	0x1ada <main+0x1a9a>
    1ada:      	lea	rdx, [rip]              # 0x1ae1 <main+0x1aa1>
    1ae1:      	lea	r8, [rip]               # 0x1ae8 <main+0x1aa8>
    1ae8:      	mov	rcx, rax
    1aeb:      	call	0x1af0 <main+0x1ab0>
    1af0:      	mov	ecx, 0x1
    1af5:      	call	0x1afa <main+0x1aba>
    1afa:      	nop
    1afb:      	mov	qword ptr [rsp + 0x20], 0x0
    1b04:      	xor	ecx, ecx
    1b06:      	xor	edx, edx
    1b08:      	xor	r8d, r8d
    1b0b:      	xor	r9d, r9d
    1b0e:      	call	0x1b13 <main+0x1ad3>
    1b13:      	nop
    1b14:      	mov	qword ptr [rsp + 0x20], 0x0
    1b1d:      	xor	ecx, ecx
    1b1f:      	xor	edx, edx
    1b21:      	xor	r8d, r8d
    1b24:      	xor	r9d, r9d
    1b27:      	call	0x1b2c <main+0x1aec>
    1b2c:      	nop
    1b2d:      	mov	qword ptr [rsp + 0x20], 0x0
    1b36:      	xor	ecx, ecx
    1b38:      	xor	edx, edx
    1b3a:      	xor	r8d, r8d
    1b3d:      	xor	r9d, r9d
    1b40:      	call	0x1b45 <main+0x1b05>
    1b45:      	nop
    1b46:      	mov	qword ptr [rsp + 0x20], 0x0
    1b4f:      	xor	ecx, ecx
    1b51:      	xor	edx, edx
    1b53:      	xor	r8d, r8d
    1b56:      	xor	r9d, r9d
    1b59:      	call	0x1b5e <main+0x1b1e>
    1b5e:      	nop
    1b5f:      	int3

0000000000001b60 <?dtor$200@?0?main@4ha>:
    1b60:      	mov	qword ptr [rsp + 0x10], rdx
    1b65:      	push	rbp
    1b66:      	push	r15
    1b68:      	push	r14
    1b6a:      	push	r13
    1b6c:      	push	r12
    1b6e:      	push	rsi
    1b6f:      	push	rdi
    1b70:      	push	rbx
    1b71:      	sub	rsp, 0x128
    1b78:      	lea	rbp, [rdx + 0x80]
    1b7f:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    1b89:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    1b93:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    1b9d:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    1ba7:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    1bb1:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    1bbb:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    1bc5:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    1bcf:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    1bd8:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    1be1:      	call	0x1be6 <?dtor$200@?0?main@4ha+0x86>
    1be6:      	int3
    1be7:      	nop	word ptr [rax + rax]

0000000000001bf0 <?dtor$209@?0?main@4ha>:
    1bf0:      	mov	qword ptr [rsp + 0x10], rdx
    1bf5:      	push	rbp
    1bf6:      	push	r15
    1bf8:      	push	r14
    1bfa:      	push	r13
    1bfc:      	push	r12
    1bfe:      	push	rsi
    1bff:      	push	rdi
    1c00:      	push	rbx
    1c01:      	sub	rsp, 0x128
    1c08:      	lea	rbp, [rdx + 0x80]
    1c0f:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    1c19:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    1c23:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    1c2d:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    1c37:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    1c41:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    1c4b:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    1c55:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    1c5f:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    1c68:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    1c71:      	call	0x1c76 <?dtor$209@?0?main@4ha+0x86>
    1c76:      	int3
    1c77:      	nop	word ptr [rax + rax]

0000000000001c80 <?dtor$217@?0?main@4ha>:
    1c80:      	mov	qword ptr [rsp + 0x10], rdx
    1c85:      	push	rbp
    1c86:      	push	r15
    1c88:      	push	r14
    1c8a:      	push	r13
    1c8c:      	push	r12
    1c8e:      	push	rsi
    1c8f:      	push	rdi
    1c90:      	push	rbx
    1c91:      	sub	rsp, 0x128
    1c98:      	lea	rbp, [rdx + 0x80]
    1c9f:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    1ca9:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    1cb3:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    1cbd:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    1cc7:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    1cd1:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    1cdb:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    1ce5:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    1cef:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    1cf8:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    1d01:      	call	0x1d06 <?dtor$217@?0?main@4ha+0x86>
    1d06:      	int3
    1d07:      	nop	word ptr [rax + rax]

0000000000001d10 <?dtor$224@?0?main@4ha>:
    1d10:      	mov	qword ptr [rsp + 0x10], rdx
    1d15:      	push	rbp
    1d16:      	push	r15
    1d18:      	push	r14
    1d1a:      	push	r13
    1d1c:      	push	r12
    1d1e:      	push	rsi
    1d1f:      	push	rdi
    1d20:      	push	rbx
    1d21:      	sub	rsp, 0x128
    1d28:      	lea	rbp, [rdx + 0x80]
    1d2f:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    1d39:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    1d43:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    1d4d:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    1d57:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    1d61:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    1d6b:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    1d75:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    1d7f:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    1d88:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    1d91:      	call	0x1d96 <?dtor$224@?0?main@4ha+0x86>
    1d96:      	int3
    1d97:      	nop	word ptr [rax + rax]

0000000000001da0 <?dtor$228@?0?main@4ha>:
    1da0:      	mov	qword ptr [rsp + 0x10], rdx
    1da5:      	push	rbp
    1da6:      	push	r15
    1da8:      	push	r14
    1daa:      	push	r13
    1dac:      	push	r12
    1dae:      	push	rsi
    1daf:      	push	rdi
    1db0:      	push	rbx
    1db1:      	sub	rsp, 0x128
    1db8:      	lea	rbp, [rdx + 0x80]
    1dbf:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    1dc9:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    1dd3:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    1ddd:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    1de7:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    1df1:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    1dfb:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    1e05:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    1e0f:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    1e18:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    1e21:      	mov	rcx, qword ptr [rbp + 0x2830]
    1e28:      	mov	rsi, qword ptr [rbp + 0x2880]
    1e2f:      	mov	rdi, qword ptr [rbp + 0x2850]
    1e36:      	test	rcx, rcx
    1e39:      	je	0x1e86 <?dtor$228@?0?main@4ha+0xe6>
    1e3b:      	mov	rdx, qword ptr [rbp + 0x2840]
    1e42:      	sub	rdx, rcx
    1e45:      	cmp	rdx, 0x1000
    1e4c:      	jb	0x1e6a <?dtor$228@?0?main@4ha+0xca>
    1e4e:      	mov	rax, qword ptr [rcx - 0x8]
    1e52:      	add	rcx, -0x8
    1e56:      	sub	rcx, rax
    1e59:      	cmp	rcx, 0x20
    1e5d:      	jae	0x1f1c <?dtor$228@?0?main@4ha+0x17c>
    1e63:      	add	rdx, 0x27
    1e67:      	mov	rcx, rax
    1e6a:      	call	0x1e6f <?dtor$228@?0?main@4ha+0xcf>
    1e6f:      	pxor	xmm0, xmm0
    1e73:      	mov	qword ptr [rbp + 0x2840], 0x0
    1e7e:      	movdqa	xmmword ptr [rbp + 0x2830], xmm0
    1e86:      	movaps	xmm6, xmmword ptr [rsp + 0x110]
    1e8e:      	movaps	xmm7, xmmword ptr [rsp + 0x100]
    1e96:      	movaps	xmm8, xmmword ptr [rsp + 0xf0]
    1e9f:      	movaps	xmm9, xmmword ptr [rsp + 0xe0]
    1ea8:      	movaps	xmm10, xmmword ptr [rsp + 0xd0]
    1eb1:      	movaps	xmm11, xmmword ptr [rsp + 0xc0]
    1eba:      	movaps	xmm12, xmmword ptr [rsp + 0xb0]
    1ec3:      	movaps	xmm13, xmmword ptr [rsp + 0xa0]
    1ecc:      	movaps	xmm14, xmmword ptr [rsp + 0x90]
    1ed5:      	movaps	xmm15, xmmword ptr [rsp + 0x80]
    1ede:      	mov	rax, qword ptr [rbp + 0x2858]
    1ee5:      	mov	rcx, qword ptr [rbp + 0x2828]
    1eec:      	mov	qword ptr [rbp + 0x27e0], rdi
    1ef3:      	mov	qword ptr [rbp + 0x27d8], rsi
    1efa:      	mov	qword ptr [rbp + 0x27f0], rax
    1f01:      	mov	qword ptr [rbp + 0x27e8], rcx
    1f08:      	add	rsp, 0x128
    1f0f:      	pop	rbx
    1f10:      	pop	rdi
    1f11:      	pop	rsi
    1f12:      	pop	r12
    1f14:      	pop	r13
    1f16:      	pop	r14
    1f18:      	pop	r15
    1f1a:      	pop	rbp
    1f1b:      	ret
    1f1c:      	mov	qword ptr [rsp + 0x20], 0x0
    1f25:      	xor	ecx, ecx
    1f27:      	xor	edx, edx
    1f29:      	xor	r8d, r8d
    1f2c:      	xor	r9d, r9d
    1f2f:      	call	0x1f34 <?dtor$228@?0?main@4ha+0x194>
    1f34:      	int3
    1f35:      	nop	word ptr cs:[rax + rax]

0000000000001f40 <?dtor$234@?0?main@4ha>:
    1f40:      	mov	qword ptr [rsp + 0x10], rdx
    1f45:      	push	rbp
    1f46:      	push	r15
    1f48:      	push	r14
    1f4a:      	push	r13
    1f4c:      	push	r12
    1f4e:      	push	rsi
    1f4f:      	push	rdi
    1f50:      	push	rbx
    1f51:      	sub	rsp, 0x128
    1f58:      	lea	rbp, [rdx + 0x80]
    1f5f:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    1f69:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    1f73:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    1f7d:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    1f87:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    1f91:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    1f9b:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    1fa5:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    1faf:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    1fb8:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    1fc1:      	mov	rsi, qword ptr [rbp + 0x27d8]
    1fc8:      	mov	rdi, qword ptr [rbp + 0x27e0]
    1fcf:      	mov	rcx, qword ptr [rbp + 0x27e8]
    1fd6:      	test	rcx, rcx
    1fd9:      	je	0x200f <?dtor$234@?0?main@4ha+0xcf>
    1fdb:      	mov	rdx, qword ptr [rbp + 0x27f0]
    1fe2:      	sub	rdx, rcx
    1fe5:      	cmp	rdx, 0x1000
    1fec:      	jb	0x200a <?dtor$234@?0?main@4ha+0xca>
    1fee:      	mov	rax, qword ptr [rcx - 0x8]
    1ff2:      	add	rcx, -0x8
    1ff6:      	sub	rcx, rax
    1ff9:      	cmp	rcx, 0x20
    1ffd:      	jae	0x2093 <?dtor$234@?0?main@4ha+0x153>
    2003:      	add	rdx, 0x27
    2007:      	mov	rcx, rax
    200a:      	call	0x200f <?dtor$234@?0?main@4ha+0xcf>
    200f:      	movdqa	xmm6, xmmword ptr [rsp + 0x110]
    2018:      	movdqa	xmm7, xmmword ptr [rsp + 0x100]
    2021:      	movapd	xmm8, xmmword ptr [rsp + 0xf0]
    202b:      	movapd	xmm9, xmmword ptr [rsp + 0xe0]
    2035:      	movapd	xmm10, xmmword ptr [rsp + 0xd0]
    203f:      	movapd	xmm11, xmmword ptr [rsp + 0xc0]
    2049:      	movapd	xmm12, xmmword ptr [rsp + 0xb0]
    2053:      	movapd	xmm13, xmmword ptr [rsp + 0xa0]
    205d:      	movdqa	xmm14, xmmword ptr [rsp + 0x90]
    2067:      	movdqa	xmm15, xmmword ptr [rsp + 0x80]
    2071:      	mov	qword ptr [rbp + 0x2778], rdi
    2078:      	mov	qword ptr [rbp + 0x2770], rsi
    207f:      	add	rsp, 0x128
    2086:      	pop	rbx
    2087:      	pop	rdi
    2088:      	pop	rsi
    2089:      	pop	r12
    208b:      	pop	r13
    208d:      	pop	r14
    208f:      	pop	r15
    2091:      	pop	rbp
    2092:      	ret
    2093:      	mov	qword ptr [rsp + 0x20], 0x0
    209c:      	xor	ecx, ecx
    209e:      	xor	edx, edx
    20a0:      	xor	r8d, r8d
    20a3:      	xor	r9d, r9d
    20a6:      	call	0x20ab <?dtor$234@?0?main@4ha+0x16b>
    20ab:      	int3
    20ac:      	nop	dword ptr [rax]

00000000000020b0 <?dtor$240@?0?main@4ha>:
    20b0:      	mov	qword ptr [rsp + 0x10], rdx
    20b5:      	push	rbp
    20b6:      	push	r15
    20b8:      	push	r14
    20ba:      	push	r13
    20bc:      	push	r12
    20be:      	push	rsi
    20bf:      	push	rdi
    20c0:      	push	rbx
    20c1:      	sub	rsp, 0x128
    20c8:      	lea	rbp, [rdx + 0x80]
    20cf:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    20d9:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    20e3:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    20ed:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    20f7:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    2101:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    210b:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    2115:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    211f:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    2128:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    2131:      	mov	rcx, qword ptr [rbp + 0x2770]
    2138:      	test	rcx, rcx
    213b:      	je	0x2171 <?dtor$240@?0?main@4ha+0xc1>
    213d:      	mov	rdx, qword ptr [rbp + 0x2778]
    2144:      	sub	rdx, rcx
    2147:      	cmp	rdx, 0x1000
    214e:      	jb	0x216c <?dtor$240@?0?main@4ha+0xbc>
    2150:      	mov	rax, qword ptr [rcx - 0x8]
    2154:      	add	rcx, -0x8
    2158:      	sub	rcx, rax
    215b:      	cmp	rcx, 0x20
    215f:      	jae	0x21e7 <?dtor$240@?0?main@4ha+0x137>
    2165:      	add	rdx, 0x27
    2169:      	mov	rcx, rax
    216c:      	call	0x2171 <?dtor$240@?0?main@4ha+0xc1>
    2171:      	movdqa	xmm6, xmmword ptr [rsp + 0x110]
    217a:      	movdqa	xmm7, xmmword ptr [rsp + 0x100]
    2183:      	movapd	xmm8, xmmword ptr [rsp + 0xf0]
    218d:      	movapd	xmm9, xmmword ptr [rsp + 0xe0]
    2197:      	movapd	xmm10, xmmword ptr [rsp + 0xd0]
    21a1:      	movapd	xmm11, xmmword ptr [rsp + 0xc0]
    21ab:      	movapd	xmm12, xmmword ptr [rsp + 0xb0]
    21b5:      	movapd	xmm13, xmmword ptr [rsp + 0xa0]
    21bf:      	movdqa	xmm14, xmmword ptr [rsp + 0x90]
    21c9:      	movdqa	xmm15, xmmword ptr [rsp + 0x80]
    21d3:      	add	rsp, 0x128
    21da:      	pop	rbx
    21db:      	pop	rdi
    21dc:      	pop	rsi
    21dd:      	pop	r12
    21df:      	pop	r13
    21e1:      	pop	r14
    21e3:      	pop	r15
    21e5:      	pop	rbp
    21e6:      	ret
    21e7:      	mov	qword ptr [rsp + 0x20], 0x0
    21f0:      	xor	ecx, ecx
    21f2:      	xor	edx, edx
    21f4:      	xor	r8d, r8d
    21f7:      	xor	r9d, r9d
    21fa:      	call	0x21ff <?dtor$240@?0?main@4ha+0x14f>
    21ff:      	int3

0000000000002200 <?dtor$246@?0?main@4ha>:
    2200:      	mov	qword ptr [rsp + 0x10], rdx
    2205:      	push	rbp
    2206:      	push	r15
    2208:      	push	r14
    220a:      	push	r13
    220c:      	push	r12
    220e:      	push	rsi
    220f:      	push	rdi
    2210:      	push	rbx
    2211:      	sub	rsp, 0x128
    2218:      	lea	rbp, [rdx + 0x80]
    221f:      	movdqa	xmmword ptr [rsp + 0x80], xmm15
    2229:      	movdqa	xmmword ptr [rsp + 0x90], xmm14
    2233:      	movapd	xmmword ptr [rsp + 0xa0], xmm13
    223d:      	movapd	xmmword ptr [rsp + 0xb0], xmm12
    2247:      	movapd	xmmword ptr [rsp + 0xc0], xmm11
    2251:      	movapd	xmmword ptr [rsp + 0xd0], xmm10
    225b:      	movapd	xmmword ptr [rsp + 0xe0], xmm9
    2265:      	movapd	xmmword ptr [rsp + 0xf0], xmm8
    226f:      	movdqa	xmmword ptr [rsp + 0x100], xmm7
    2278:      	movdqa	xmmword ptr [rsp + 0x110], xmm6
    2281:      	mov	rcx, qword ptr [rbp + 0x2890]
    2288:      	lea	rdx, [rcx + 0x40000]
    228f:      	sub	rdx, rcx
    2292:      	cmp	rdx, 0x1000
    2299:      	jb	0x22b3 <?dtor$246@?0?main@4ha+0xb3>
    229b:      	mov	rax, qword ptr [rcx - 0x8]
    229f:      	add	rcx, -0x8
    22a3:      	sub	rcx, rax
    22a6:      	cmp	rcx, 0x20
    22aa:      	jae	0x2324 <?dtor$246@?0?main@4ha+0x124>
    22ac:      	add	rdx, 0x27
    22b0:      	mov	rcx, rax
    22b3:      	call	0x22b8 <?dtor$246@?0?main@4ha+0xb8>
    22b8:      	movaps	xmm6, xmmword ptr [rsp + 0x110]
    22c0:      	movaps	xmm7, xmmword ptr [rsp + 0x100]
    22c8:      	movaps	xmm8, xmmword ptr [rsp + 0xf0]
    22d1:      	movaps	xmm9, xmmword ptr [rsp + 0xe0]
    22da:      	movaps	xmm10, xmmword ptr [rsp + 0xd0]
    22e3:      	movaps	xmm11, xmmword ptr [rsp + 0xc0]
    22ec:      	movaps	xmm12, xmmword ptr [rsp + 0xb0]
    22f5:      	movaps	xmm13, xmmword ptr [rsp + 0xa0]
    22fe:      	movaps	xmm14, xmmword ptr [rsp + 0x90]
    2307:      	movaps	xmm15, xmmword ptr [rsp + 0x80]
    2310:      	add	rsp, 0x128
    2317:      	pop	rbx
    2318:      	pop	rdi
    2319:      	pop	rsi
    231a:      	pop	r12
    231c:      	pop	r13
    231e:      	pop	r14
    2320:      	pop	r15
    2322:      	pop	rbp
    2323:      	ret
    2324:      	mov	qword ptr [rsp + 0x20], 0x0
    232d:      	xor	ecx, ecx
    232f:      	xor	edx, edx
    2331:      	xor	r8d, r8d
    2334:      	xor	r9d, r9d
    2337:      	call	0x233c <?dtor$246@?0?main@4ha+0x13c>
    233c:      	int3

disassembly of section .text:

0000000000000000 <fprintf>:
       0:      	push	rsi
       1:      	push	rdi
       2:      	push	rbx
       3:      	sub	rsp, 0x30
       7:      	lea	rbx, [rsp + 0x60]
       c:      	mov	rsi, rdx
       f:      	mov	rdi, rcx
      12:      	mov	qword ptr [rsp + 0x60], r8
      17:      	mov	qword ptr [rsp + 0x68], r9
      1c:      	mov	qword ptr [rsp + 0x28], rbx
      21:      	call	0x26 <fprintf+0x26>
      26:      	mov	rcx, qword ptr [rax]
      29:      	mov	qword ptr [rsp + 0x20], rbx
      2e:      	mov	rdx, rdi
      31:      	mov	r8, rsi
      34:      	xor	r9d, r9d
      37:      	call	0x3c <fprintf+0x3c>
      3c:      	nop
      3d:      	add	rsp, 0x30
      41:      	pop	rbx
      42:      	pop	rdi
      43:      	pop	rsi
      44:      	ret

disassembly of section .text:

0000000000000000 <printf>:
       0:      	push	rsi
       1:      	push	rdi
       2:      	push	rbx
       3:      	sub	rsp, 0x30
       7:      	mov	rsi, rcx
       a:      	lea	rbx, [rsp + 0x58]
       f:      	mov	ecx, 0x1
      14:      	mov	qword ptr [rsp + 0x58], rdx
      19:      	mov	qword ptr [rsp + 0x60], r8
      1e:      	mov	qword ptr [rsp + 0x68], r9
      23:      	mov	qword ptr [rsp + 0x28], rbx
      28:      	call	0x2d <printf+0x2d>
      2d:      	mov	rdi, rax
      30:      	call	0x35 <printf+0x35>
      35:      	mov	rcx, qword ptr [rax]
      38:      	mov	qword ptr [rsp + 0x20], rbx
      3d:      	mov	rdx, rdi
      40:      	mov	r8, rsi
      43:      	xor	r9d, r9d
      46:      	call	0x4b <printf+0x4b>
      4b:      	nop
      4c:      	add	rsp, 0x30
      50:      	pop	rbx
      51:      	pop	rdi
      52:      	pop	rsi
      53:      	ret

disassembly of section .text:

0000000000000000 <__local_stdio_printf_options>:
       0:      	lea	rax, [rip]              # 0x7 <__local_stdio_printf_options+0x7>
       7:      	ret

disassembly of section .text:

0000000000000000 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz>:
       0:      	mov	eax, dword ptr [rcx]
       2:      	cmp	eax, 0x270
       7:      	jne	0x8b <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x8b>
       d:      	movdqa	xmm0, xmmword ptr [rip] # 0x15 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x15>
      15:      	movdqa	xmm1, xmmword ptr [rip] # 0x1d <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x1d>
      1d:      	movdqa	xmm2, xmmword ptr [rip] # 0x25 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x25>
      25:      	mov	eax, 0x4
      2a:      	nop	word ptr [rax + rax]
      30:      	movdqu	xmm3, xmmword ptr [rcx + rax]
      35:      	movdqu	xmm4, xmmword ptr [rcx + rax + 0x4]
      3b:      	movdqa	xmm5, xmm4
      3f:      	pand	xmm3, xmm0
      43:      	pand	xmm5, xmm1
      47:      	pslld	xmm4, 0x1f
      4c:      	por	xmm5, xmm3
      50:      	movdqu	xmm3, xmmword ptr [rcx + rax + 0x634]
      59:      	psrad	xmm4, 0x1f
      5e:      	psrld	xmm5, 0x1
      63:      	pand	xmm4, xmm2
      67:      	pxor	xmm3, xmm5
      6b:      	pxor	xmm3, xmm4
      6f:      	movdqu	xmmword ptr [rcx + rax + 0x9c0], xmm3
      78:      	add	rax, 0x10
      7c:      	cmp	rax, 0x9c4
      82:      	jne	0x30 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x30>
      84:      	mov	eax, dword ptr [rcx]
      86:      	jmp	0x202 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x202>
      8b:      	cmp	eax, 0x4e0
      90:      	jb	0x202 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x202>
      96:      	movdqa	xmm0, xmmword ptr [rip] # 0x9e <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x9e>
      9e:      	movdqa	xmm1, xmmword ptr [rip] # 0xa6 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0xa6>
      a6:      	movdqa	xmm2, xmmword ptr [rip] # 0xae <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0xae>
      ae:      	mov	rax, -0x380
      b5:      	nop	word ptr cs:[rax + rax]
      c0:      	movdqu	xmm3, xmmword ptr [rcx + rax + 0xd44]
      c9:      	movdqu	xmm4, xmmword ptr [rcx + rax + 0xd48]
      d2:      	movdqa	xmm5, xmm4
      d6:      	pand	xmm3, xmm0
      da:      	pand	xmm5, xmm1
      de:      	pslld	xmm4, 0x1f
      e3:      	por	xmm5, xmm3
      e7:      	movdqu	xmm3, xmmword ptr [rcx + rax + 0x1378]
      f0:      	psrad	xmm4, 0x1f
      f5:      	psrld	xmm5, 0x1
      fa:      	pand	xmm4, xmm2
      fe:      	pxor	xmm3, xmm5
     102:      	pxor	xmm3, xmm4
     106:      	movdqu	xmmword ptr [rcx + rax + 0x384], xmm3
     10f:      	add	rax, 0x10
     113:      	jne	0xc0 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0xc0>
     115:      	mov	edx, 0x80000000
     11a:      	xor	eax, eax
     11c:      	nop	dword ptr [rax]
     120:      	mov	r9d, dword ptr [rcx + 4*rax + 0xd48]
     128:      	mov	r8d, dword ptr [rcx + 4*rax + 0xd44]
     130:      	mov	r10d, r9d
     133:      	and	r9d, 0x1
     137:      	and	r8d, edx
     13a:      	and	r10d, 0x7ffffffe
     141:      	neg	r9d
     144:      	or	r10d, r8d
     147:      	and	r9d, 0x9908b0df
     14e:      	xor	r9d, dword ptr [rcx + 4*rax + 0x1378]
     156:      	shr	r10d
     159:      	xor	r9d, r10d
     15c:      	mov	dword ptr [rcx + 4*rax + 0x384], r9d
     164:      	inc	rax
     167:      	cmp	rax, 0x3
     16b:      	jne	0x120 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x120>
     16d:      	xor	eax, eax
     16f:      	nop
     170:      	movdqu	xmm3, xmmword ptr [rcx + 4*rax + 0xd50]
     179:      	movdqu	xmm4, xmmword ptr [rcx + 4*rax + 0xd54]
     182:      	movdqa	xmm5, xmm4
     186:      	pand	xmm3, xmm0
     18a:      	pand	xmm5, xmm1
     18e:      	pslld	xmm4, 0x1f
     193:      	por	xmm5, xmm3
     197:      	movdqu	xmm3, xmmword ptr [rcx + 4*rax + 0x4]
     19d:      	psrad	xmm4, 0x1f
     1a2:      	psrld	xmm5, 0x1
     1a7:      	pand	xmm4, xmm2
     1ab:      	pxor	xmm3, xmm5
     1af:      	pxor	xmm3, xmm4
     1b3:      	movdqu	xmmword ptr [rcx + 4*rax + 0x390], xmm3
     1bc:      	add	rax, 0x4
     1c0:      	cmp	rax, 0x18c
     1c6:      	jne	0x170 <??r?$mersenne_twister@i$0ca@$0cha@$0bin@$0bp@$0jjailanp@$0l@$06$0jncmfgia@$0p@$0opmgaaaa@$0bc@@std@@qeaaixz+0x170>
     1c8:      	mov	edx, dword ptr [rcx + 0x4]
     1cb:      	mov	eax, 0x80000000
     1d0:      	and	eax, dword ptr [rcx + 0x1380]
     1d6:      	mov	r8d, edx
     1d9:      	and	edx, 0x1
     1dc:      	and	r8d, 0x7ffffffe
     1e3:      	neg	edx
     1e5:      	or	r8d, eax
     1e8:      	xor	eax, eax
     1ea:      	and	edx, 0x9908b0df
     1f0:      	xor	edx, dword ptr [rcx + 0x634]
     1f6:      	shr	r8d
     1f9:      	xor	edx, r8d
     1fc:      	mov	dword ptr [rcx + 0x9c0], edx
     202:      	lea	edx, [rax + 0x1]
     205:      	mov	eax, eax
     207:      	mov	dword ptr [rcx], edx
     209:      	mov	eax, dword ptr [rcx + 4*rax + 0x4]
     20d:      	mov	edx, eax
     20f:      	shr	edx, 0xb
     212:      	and	edx, dword ptr [rcx + 0x1384]
     218:      	xor	edx, eax
     21a:      	mov	eax, edx
     21c:      	shl	eax, 0x7
     21f:      	and	eax, 0x9d2c5680
     224:      	xor	eax, edx
     226:      	mov	ecx, eax
     228:      	shl	ecx, 0xf
     22b:      	and	ecx, 0xefc60000
     231:      	xor	ecx, eax
     233:      	mov	eax, ecx
     235:      	shr	eax, 0x12
     238:      	xor	eax, ecx
     23a:      	ret

disassembly of section .text:

0000000000000000 <?_throw_bad_array_new_length@std@@yaxxz>:
       0:      	sub	rsp, 0x38
       4:      	lea	rax, [rip]              # 0xb <?_throw_bad_array_new_length@std@@yaxxz+0xb>
       b:      	lea	rcx, [rip]              # 0x12 <?_throw_bad_array_new_length@std@@yaxxz+0x12>
      12:      	mov	qword ptr [rsp + 0x30], 0x0
      1b:      	lea	rdx, [rip]              # 0x22 <?_throw_bad_array_new_length@std@@yaxxz+0x22>
      22:      	mov	qword ptr [rsp + 0x28], rax
      27:      	mov	qword ptr [rsp + 0x20], rcx
      2c:      	lea	rcx, [rsp + 0x20]
      31:      	call	0x36 <?_throw_bad_array_new_length@std@@yaxxz+0x36>
      36:      	int3

disassembly of section .text:

0000000000000000 <??0bad_array_new_length@std@@qeaa@aebv01@@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	sub	rsp, 0x28
       6:      	lea	rbp, [rsp + 0x20]
       b:      	lea	rax, [rip]              # 0x12 <??0bad_array_new_length@std@@qeaa@aebv01@@z+0x12>
      12:      	xorps	xmm0, xmm0
      15:      	mov	qword ptr [rbp], -0x2
      1d:      	mov	rsi, rcx
      20:      	mov	qword ptr [rcx], rax
      23:      	lea	rax, [rcx + 0x8]
      27:      	movups	xmmword ptr [rcx + 0x8], xmm0
      2b:      	lea	rcx, [rdx + 0x8]
      2f:      	mov	rdx, rax
      32:      	call	0x37 <??0bad_array_new_length@std@@qeaa@aebv01@@z+0x37>
      37:      	nop
      38:      	lea	rax, [rip]              # 0x3f <??0bad_array_new_length@std@@qeaa@aebv01@@z+0x3f>
      3f:      	mov	qword ptr [rsi], rax
      42:      	mov	rax, rsi
      45:      	add	rsp, 0x28
      49:      	pop	rsi
      4a:      	pop	rbp
      4b:      	ret
      4c:      	nop	dword ptr [rax]

0000000000000050 <?dtor$2@?0???0bad_array_new_length@std@@qeaa@aebv01@@z@4ha>:
      50:      	mov	qword ptr [rsp + 0x10], rdx
      55:      	push	rbp
      56:      	push	rsi
      57:      	sub	rsp, 0x28
      5b:      	lea	rbp, [rdx + 0x20]
      5f:      	call	0x64 <?dtor$2@?0???0bad_array_new_length@std@@qeaa@aebv01@@z@4ha+0x14>
      64:      	int3

disassembly of section .text:

0000000000000000 <??0bad_alloc@std@@qeaa@aebv01@@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	sub	rsp, 0x28
       6:      	lea	rbp, [rsp + 0x20]
       b:      	lea	rax, [rip]              # 0x12 <??0bad_alloc@std@@qeaa@aebv01@@z+0x12>
      12:      	xorps	xmm0, xmm0
      15:      	mov	qword ptr [rbp], -0x2
      1d:      	mov	rsi, rcx
      20:      	mov	qword ptr [rcx], rax
      23:      	lea	rax, [rcx + 0x8]
      27:      	movups	xmmword ptr [rcx + 0x8], xmm0
      2b:      	lea	rcx, [rdx + 0x8]
      2f:      	mov	rdx, rax
      32:      	call	0x37 <??0bad_alloc@std@@qeaa@aebv01@@z+0x37>
      37:      	nop
      38:      	lea	rax, [rip]              # 0x3f <??0bad_alloc@std@@qeaa@aebv01@@z+0x3f>
      3f:      	mov	qword ptr [rsi], rax
      42:      	mov	rax, rsi
      45:      	add	rsp, 0x28
      49:      	pop	rsi
      4a:      	pop	rbp
      4b:      	ret
      4c:      	nop	dword ptr [rax]

0000000000000050 <?dtor$2@?0???0bad_alloc@std@@qeaa@aebv01@@z@4ha>:
      50:      	mov	qword ptr [rsp + 0x10], rdx
      55:      	push	rbp
      56:      	push	rsi
      57:      	sub	rsp, 0x28
      5b:      	lea	rbp, [rdx + 0x20]
      5f:      	call	0x64 <?dtor$2@?0???0bad_alloc@std@@qeaa@aebv01@@z@4ha+0x14>
      64:      	int3

disassembly of section .text:

0000000000000000 <??0exception@std@@qeaa@aebv01@@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	sub	rsp, 0x28
       6:      	lea	rbp, [rsp + 0x20]
       b:      	lea	rax, [rip]              # 0x12 <??0exception@std@@qeaa@aebv01@@z+0x12>
      12:      	xorps	xmm0, xmm0
      15:      	mov	qword ptr [rbp], -0x2
      1d:      	mov	rsi, rcx
      20:      	mov	qword ptr [rcx], rax
      23:      	lea	rax, [rcx + 0x8]
      27:      	movups	xmmword ptr [rcx + 0x8], xmm0
      2b:      	lea	rcx, [rdx + 0x8]
      2f:      	mov	rdx, rax
      32:      	call	0x37 <??0exception@std@@qeaa@aebv01@@z+0x37>
      37:      	nop
      38:      	mov	rax, rsi
      3b:      	add	rsp, 0x28
      3f:      	pop	rsi
      40:      	pop	rbp
      41:      	ret
      42:      	nop	word ptr cs:[rax + rax]

0000000000000050 <?dtor$2@?0???0exception@std@@qeaa@aebv01@@z@4ha>:
      50:      	mov	qword ptr [rsp + 0x10], rdx
      55:      	push	rbp
      56:      	push	rsi
      57:      	sub	rsp, 0x28
      5b:      	lea	rbp, [rdx + 0x20]
      5f:      	call	0x64 <?dtor$2@?0???0exception@std@@qeaa@aebv01@@z@4ha+0x14>
      64:      	int3

disassembly of section .text:

0000000000000000 <??1exception@std@@ueaa@xz>:
       0:      	push	rbp
       1:      	sub	rsp, 0x30
       5:      	lea	rbp, [rsp + 0x30]
       a:      	lea	rax, [rip]              # 0x11 <??1exception@std@@ueaa@xz+0x11>
      11:      	mov	qword ptr [rbp - 0x8], -0x2
      19:      	mov	qword ptr [rcx], rax
      1c:      	add	rcx, 0x8
      20:      	call	0x25 <??1exception@std@@ueaa@xz+0x25>
      25:      	nop
      26:      	add	rsp, 0x30
      2a:      	pop	rbp
      2b:      	ret
      2c:      	nop	dword ptr [rax]

0000000000000030 <?dtor$2@?0???1exception@std@@ueaa@xz@4ha>:
      30:      	mov	qword ptr [rsp + 0x10], rdx
      35:      	push	rbp
      36:      	sub	rsp, 0x20
      3a:      	lea	rbp, [rdx + 0x30]
      3e:      	call	0x43 <?dtor$2@?0???1exception@std@@ueaa@xz@4ha+0x13>
      43:      	int3

disassembly of section .text:

0000000000000000 <?what@exception@std@@uebapebdxz>:
       0:      	mov	rcx, qword ptr [rcx + 0x8]
       4:      	lea	rax, [rip]              # 0xb <?what@exception@std@@uebapebdxz+0xb>
       b:      	test	rcx, rcx
       e:      	cmovne	rax, rcx
      12:      	ret

disassembly of section .text:

0000000000000000 <??_gexception@std@@ueaapeaxi@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	push	rdi
       3:      	sub	rsp, 0x30
       7:      	lea	rbp, [rsp + 0x30]
       c:      	lea	rax, [rip]              # 0x13 <??_gexception@std@@ueaapeaxi@z+0x13>
      13:      	mov	qword ptr [rbp - 0x8], -0x2
      1b:      	mov	edi, edx
      1d:      	mov	rsi, rcx
      20:      	mov	qword ptr [rcx], rax
      23:      	add	rcx, 0x8
      27:      	call	0x2c <??_gexception@std@@ueaapeaxi@z+0x2c>
      2c:      	nop
      2d:      	test	dil, 0x1
      31:      	je	0x40 <??_gexception@std@@ueaapeaxi@z+0x40>
      33:      	mov	edx, 0x18
      38:      	mov	rcx, rsi
      3b:      	call	0x40 <??_gexception@std@@ueaapeaxi@z+0x40>
      40:      	mov	rax, rsi
      43:      	add	rsp, 0x30
      47:      	pop	rdi
      48:      	pop	rsi
      49:      	pop	rbp
      4a:      	ret
      4b:      	nop	dword ptr [rax + rax]

0000000000000050 <?dtor$4@?0???_gexception@std@@ueaapeaxi@z@4ha>:
      50:      	mov	qword ptr [rsp + 0x10], rdx
      55:      	push	rbp
      56:      	push	rsi
      57:      	push	rdi
      58:      	sub	rsp, 0x20
      5c:      	lea	rbp, [rdx + 0x30]
      60:      	call	0x65 <?dtor$4@?0???_gexception@std@@ueaapeaxi@z@4ha+0x15>
      65:      	int3

disassembly of section .text:

0000000000000000 <??_gbad_alloc@std@@ueaapeaxi@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	push	rdi
       3:      	sub	rsp, 0x30
       7:      	lea	rbp, [rsp + 0x30]
       c:      	lea	rax, [rip]              # 0x13 <??_gbad_alloc@std@@ueaapeaxi@z+0x13>
      13:      	mov	qword ptr [rbp - 0x8], -0x2
      1b:      	mov	edi, edx
      1d:      	mov	rsi, rcx
      20:      	mov	qword ptr [rcx], rax
      23:      	add	rcx, 0x8
      27:      	call	0x2c <??_gbad_alloc@std@@ueaapeaxi@z+0x2c>
      2c:      	nop
      2d:      	test	dil, 0x1
      31:      	je	0x40 <??_gbad_alloc@std@@ueaapeaxi@z+0x40>
      33:      	mov	edx, 0x18
      38:      	mov	rcx, rsi
      3b:      	call	0x40 <??_gbad_alloc@std@@ueaapeaxi@z+0x40>
      40:      	mov	rax, rsi
      43:      	add	rsp, 0x30
      47:      	pop	rdi
      48:      	pop	rsi
      49:      	pop	rbp
      4a:      	ret
      4b:      	nop	dword ptr [rax + rax]

0000000000000050 <?dtor$4@?0???_gbad_alloc@std@@ueaapeaxi@z@4ha>:
      50:      	mov	qword ptr [rsp + 0x10], rdx
      55:      	push	rbp
      56:      	push	rsi
      57:      	push	rdi
      58:      	sub	rsp, 0x20
      5c:      	lea	rbp, [rdx + 0x30]
      60:      	call	0x65 <?dtor$4@?0???_gbad_alloc@std@@ueaapeaxi@z@4ha+0x15>
      65:      	int3

disassembly of section .text:

0000000000000000 <??_gbad_array_new_length@std@@ueaapeaxi@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	push	rdi
       3:      	sub	rsp, 0x30
       7:      	lea	rbp, [rsp + 0x30]
       c:      	lea	rax, [rip]              # 0x13 <??_gbad_array_new_length@std@@ueaapeaxi@z+0x13>
      13:      	mov	qword ptr [rbp - 0x8], -0x2
      1b:      	mov	edi, edx
      1d:      	mov	rsi, rcx
      20:      	mov	qword ptr [rcx], rax
      23:      	add	rcx, 0x8
      27:      	call	0x2c <??_gbad_array_new_length@std@@ueaapeaxi@z+0x2c>
      2c:      	nop
      2d:      	test	dil, 0x1
      31:      	je	0x40 <??_gbad_array_new_length@std@@ueaapeaxi@z+0x40>
      33:      	mov	edx, 0x18
      38:      	mov	rcx, rsi
      3b:      	call	0x40 <??_gbad_array_new_length@std@@ueaapeaxi@z+0x40>
      40:      	mov	rax, rsi
      43:      	add	rsp, 0x30
      47:      	pop	rdi
      48:      	pop	rsi
      49:      	pop	rbp
      4a:      	ret
      4b:      	nop	dword ptr [rax + rax]

0000000000000050 <?dtor$4@?0???_gbad_array_new_length@std@@ueaapeaxi@z@4ha>:
      50:      	mov	qword ptr [rsp + 0x10], rdx
      55:      	push	rbp
      56:      	push	rsi
      57:      	push	rdi
      58:      	sub	rsp, 0x20
      5c:      	lea	rbp, [rdx + 0x30]
      60:      	call	0x65 <?dtor$4@?0???_gbad_array_new_length@std@@ueaapeaxi@z@4ha+0x15>
      65:      	int3

disassembly of section .text:

0000000000000000 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z>:
       0:      	push	rbp
       1:      	push	rsi
       2:      	push	rdi
       3:      	sub	rsp, 0x30
       7:      	lea	rbp, [rsp + 0x30]
       c:      	mov	rsi, rcx
       f:      	mov	rcx, rdx
      12:      	shr	rcx, 0x3d
      16:      	mov	qword ptr [rbp - 0x8], -0x2
      1e:      	jne	0x109 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x109>
      24:      	mov	rax, rdx
      27:      	mov	rcx, qword ptr [rsi]
      2a:      	mov	rdx, qword ptr [rsi + 0x10]
      2e:      	movabs	r9, 0x1fffffffffffffff
      38:      	mov	r10, r9
      3b:      	sub	rdx, rcx
      3e:      	mov	r8, rdx
      41:      	sar	r8, 0x3
      45:      	mov	rdi, r8
      48:      	shr	rdi
      4b:      	sub	r10, rdi
      4e:      	add	rdi, r8
      51:      	cmp	rdi, rax
      54:      	cmovbe	rdi, rax
      58:      	cmp	r8, r10
      5b:      	cmova	rdi, r9
      5f:      	test	rcx, rcx
      62:      	je	0x9c <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x9c>
      64:      	cmp	rdx, 0x1000
      6b:      	jb	0x89 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x89>
      6d:      	mov	rax, qword ptr [rcx - 0x8]
      71:      	add	rcx, -0x8
      75:      	sub	rcx, rax
      78:      	cmp	rcx, 0x20
      7c:      	jae	0x10f <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x10f>
      82:      	add	rdx, 0x27
      86:      	mov	rcx, rax
      89:      	call	0x8e <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x8e>
      8e:      	xorps	xmm0, xmm0
      91:      	mov	qword ptr [rsi + 0x10], 0x0
      99:      	movups	xmmword ptr [rsi], xmm0
      9c:      	mov	rax, rdi
      9f:      	shr	rax, 0x3d
      a3:      	jne	0x104 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x104>
      a5:      	test	rdi, rdi
      a8:      	je	0xe4 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0xe4>
      aa:      	lea	rcx, [8*rdi]
      b2:      	cmp	rdi, 0x200
      b9:      	jb	0xe8 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0xe8>
      bb:      	movabs	rax, 0x1ffffffffffffffc
      c5:      	cmp	rdi, rax
      c8:      	jae	0x104 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x104>
      ca:      	add	rcx, 0x27
      ce:      	call	0xd3 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0xd3>
      d3:      	mov	rcx, rax
      d6:      	add	rax, 0x27
      da:      	and	rax, -0x20
      de:      	mov	qword ptr [rax - 0x8], rcx
      e2:      	jmp	0xed <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0xed>
      e4:      	xor	eax, eax
      e6:      	jmp	0xed <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0xed>
      e8:      	call	0xed <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0xed>
      ed:      	mov	qword ptr [rsi], rax
      f0:      	mov	qword ptr [rsi + 0x8], rax
      f4:      	lea	rax, [rax + 8*rdi]
      f8:      	mov	qword ptr [rsi + 0x10], rax
      fc:      	add	rsp, 0x30
     100:      	pop	rdi
     101:      	pop	rsi
     102:      	pop	rbp
     103:      	ret
     104:      	call	0x109 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x109>
     109:      	call	0x10e <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x10e>
     10e:      	nop
     10f:      	mov	qword ptr [rsp + 0x20], 0x0
     118:      	xor	ecx, ecx
     11a:      	xor	edx, edx
     11c:      	xor	r8d, r8d
     11f:      	xor	r9d, r9d
     122:      	call	0x127 <?_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z+0x127>
     127:      	nop
     128:      	int3
     129:      	nop	dword ptr [rax]

0000000000000130 <?dtor$6@?0??_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z@4ha>:
     130:      	mov	qword ptr [rsp + 0x10], rdx
     135:      	push	rbp
     136:      	push	rsi
     137:      	push	rdi
     138:      	sub	rsp, 0x30
     13c:      	lea	rbp, [rdx + 0x30]
     140:      	call	0x145 <?dtor$6@?0??_clear_and_reserve_geometric@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaax_k@z@4ha+0x15>
     145:      	int3

disassembly of section .text:

0000000000000000 <?_xlength@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@caxxz>:
       0:      	sub	rsp, 0x28
       4:      	lea	rcx, [rip]              # 0xb <?_xlength@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@caxxz+0xb>
       b:      	call	0x10 <?_xlength@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@caxxz+0x10>
      10:      	int3

disassembly of section .text:

0000000000000000 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z>:
       0:      	push	rbp
       1:      	push	r15
       3:      	push	r14
       5:      	push	r13
       7:      	push	r12
       9:      	push	rsi
       a:      	push	rdi
       b:      	push	rbx
       c:      	sub	rsp, 0x38
      10:      	lea	rbp, [rsp + 0x30]
      15:      	mov	qword ptr [rbp], -0x2
      1d:      	mov	rsi, rcx
      20:      	mov	rdi, rdx
      23:      	mov	r14, qword ptr [rcx]
      26:      	mov	rax, qword ptr [rcx + 0x10]
      2a:      	mov	r12, qword ptr [rcx + 0x8]
      2e:      	movabs	rcx, 0x1fffffffffffffff
      38:      	mov	rdx, rcx
      3b:      	sub	rax, r14
      3e:      	sub	r12, r14
      41:      	sar	rax, 0x3
      45:      	sar	r12, 0x3
      49:      	mov	r13, rax
      4c:      	shr	r13
      4f:      	inc	r12
      52:      	sub	rdx, r13
      55:      	add	r13, rax
      58:      	cmp	r13, r12
      5b:      	cmovbe	r13, r12
      5f:      	cmp	rax, rdx
      62:      	cmova	r13, rcx
      66:      	mov	rax, r13
      69:      	shr	rax, 0x3d
      6d:      	jne	0x177 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x177>
      73:      	mov	r15, r8
      76:      	test	r13, r13
      79:      	je	0xb6 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xb6>
      7b:      	lea	rcx, [8*r13]
      83:      	cmp	r13, 0x200
      8a:      	jb	0xba <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xba>
      8c:      	movabs	rax, 0x1ffffffffffffffc
      96:      	cmp	r13, rax
      99:      	jae	0x177 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x177>
      9f:      	add	rcx, 0x27
      a3:      	call	0xa8 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xa8>
      a8:      	lea	rbx, [rax + 0x27]
      ac:      	and	rbx, -0x20
      b0:      	mov	qword ptr [rbx - 0x8], rax
      b4:      	jmp	0xc2 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xc2>
      b6:      	xor	ebx, ebx
      b8:      	jmp	0xc2 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xc2>
      ba:      	call	0xbf <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xbf>
      bf:      	mov	rbx, rax
      c2:      	mov	rcx, qword ptr [r15]
      c5:      	mov	rax, rdi
      c8:      	sub	rax, r14
      cb:      	lea	r14, [rbx + rax]
      cf:      	mov	qword ptr [rbx + rax], rcx
      d3:      	cmp	rdi, qword ptr [rsi + 0x8]
      d7:      	je	0x10a <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x10a>
      d9:      	mov	rdx, qword ptr [rsi]
      dc:      	mov	r8, rdi
      df:      	lea	r15, [r14 + 0x8]
      e3:      	mov	rcx, rbx
      e6:      	sub	r8, rdx
      e9:      	call	0xee <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0xee>
      ee:      	mov	r8, qword ptr [rsi + 0x8]
      f2:      	mov	rcx, r15
      f5:      	mov	rdx, rdi
      f8:      	sub	r8, rdi
      fb:      	call	0x100 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x100>
     100:      	mov	rcx, qword ptr [rsi]
     103:      	test	rcx, rcx
     106:      	jne	0x123 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x123>
     108:      	jmp	0x150 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x150>
     10a:      	mov	rdx, qword ptr [rsi]
     10d:      	mov	rcx, rbx
     110:      	sub	rdi, rdx
     113:      	mov	r8, rdi
     116:      	call	0x11b <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x11b>
     11b:      	mov	rcx, qword ptr [rsi]
     11e:      	test	rcx, rcx
     121:      	je	0x150 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x150>
     123:      	mov	rdx, qword ptr [rsi + 0x10]
     127:      	sub	rdx, rcx
     12a:      	cmp	rdx, 0x1000
     131:      	jb	0x14b <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x14b>
     133:      	mov	rax, qword ptr [rcx - 0x8]
     137:      	add	rcx, -0x8
     13b:      	sub	rcx, rax
     13e:      	cmp	rcx, 0x20
     142:      	jae	0x17d <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x17d>
     144:      	add	rdx, 0x27
     148:      	mov	rcx, rax
     14b:      	call	0x150 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x150>
     150:      	lea	rax, [rbx + 8*r12]
     154:      	lea	rcx, [rbx + 8*r13]
     158:      	mov	qword ptr [rsi], rbx
     15b:      	mov	qword ptr [rsi + 0x8], rax
     15f:      	mov	qword ptr [rsi + 0x10], rcx
     163:      	mov	rax, r14
     166:      	add	rsp, 0x38
     16a:      	pop	rbx
     16b:      	pop	rdi
     16c:      	pop	rsi
     16d:      	pop	r12
     16f:      	pop	r13
     171:      	pop	r14
     173:      	pop	r15
     175:      	pop	rbp
     176:      	ret
     177:      	call	0x17c <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x17c>
     17c:      	nop
     17d:      	mov	qword ptr [rsp + 0x20], 0x0
     186:      	xor	ecx, ecx
     188:      	xor	edx, edx
     18a:      	xor	r8d, r8d
     18d:      	xor	r9d, r9d
     190:      	call	0x195 <??$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z+0x195>
     195:      	nop
     196:      	int3
     197:      	nop	word ptr [rax + rax]

00000000000001a0 <?dtor$15@?0???$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z@4ha>:
     1a0:      	mov	qword ptr [rsp + 0x10], rdx
     1a5:      	push	rbp
     1a6:      	push	r15
     1a8:      	push	r14
     1aa:      	push	r13
     1ac:      	push	r12
     1ae:      	push	rsi
     1af:      	push	rdi
     1b0:      	push	rbx
     1b1:      	sub	rsp, 0x28
     1b5:      	lea	rbp, [rdx + 0x30]
     1b9:      	call	0x1be <?dtor$15@?0???$_emplace_reallocate@ucase@@@?$vector@ucase@@v?$allocator@ucase@@@std@@@std@@aeaapeaucase@@qeau2@$$qeau2@@z@4ha+0x1e>
     1be:      	int3

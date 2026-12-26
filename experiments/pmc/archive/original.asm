0000000140029000 <equal_extra_0_0_0>:
140029000: 31 c0                                xor	eax, eax
140029002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140029008: 90                                   nop
140029009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140029014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002901f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002902a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140029035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140029040: 49 89 d2                             mov	r10, rdx
140029043: 4c 85 c8                             test	rax, r9
140029046: 4c 0f 44 d2                          cmove	r10, rdx
14002904a: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14002904f: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140029056: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14002905c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140029064: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
14002906d: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140029075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002907e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140029086: 48 05 00 01 00 00                    add	rax, 0x100
14002908c: 4c 39 c0                             cmp	rax, r8
14002908f: 72 af                                jb	0x140029040 <equal_extra_0_0_0+0x40>
140029091: c5 f8 77                             vzeroupper
140029094: c3                                   ret

000000014002a000 <equal_extra_0_0_1>:
14002a000: 31 c0                                xor	eax, eax
14002a002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
14002a008: 90                                   nop
14002a009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002a014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002a01f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002a02a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002a035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002a040: 49 89 d2                             mov	r10, rdx
14002a043: 4c 85 c8                             test	rax, r9
14002a046: 4c 0f 44 d2                          cmove	r10, rdx
14002a04a: 45 0f b6 1c 02                       movzx	r11d, byte ptr [r10 + rax]
14002a04f: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002a056: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14002a05c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002a064: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
14002a06d: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002a075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002a07e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002a086: 48 05 00 01 00 00                    add	rax, 0x100
14002a08c: 4c 39 c0                             cmp	rax, r8
14002a08f: 72 af                                jb	0x14002a040 <equal_extra_0_0_1+0x40>
14002a091: c5 f8 77                             vzeroupper
14002a094: c3                                   ret

000000014002b000 <equal_extra_0_1_0>:
14002b000: 31 c0                                xor	eax, eax
14002b002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
14002b008: 90                                   nop
14002b009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002b014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002b01f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002b02a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002b035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002b040: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14002b045: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002b04c: 49 89 d2                             mov	r10, rdx
14002b04f: 4c 85 c8                             test	rax, r9
14002b052: 4c 0f 44 d2                          cmove	r10, rdx
14002b056: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14002b05c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002b064: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
14002b06d: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002b075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002b07e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002b086: 48 05 00 01 00 00                    add	rax, 0x100
14002b08c: 4c 39 c0                             cmp	rax, r8
14002b08f: 72 af                                jb	0x14002b040 <equal_extra_0_1_0+0x40>
14002b091: c5 f8 77                             vzeroupper
14002b094: c3                                   ret

000000014002c000 <equal_extra_0_1_1>:
14002c000: 31 c0                                xor	eax, eax
14002c002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
14002c008: 90                                   nop
14002c009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002c014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002c01f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002c02a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002c035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002c040: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14002c045: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002c04c: 49 89 d2                             mov	r10, rdx
14002c04f: 4c 85 c8                             test	rax, r9
14002c052: 4c 0f 44 d2                          cmove	r10, rdx
14002c056: 45 0f b6 5c 02 40                    movzx	r11d, byte ptr [r10 + rax + 0x40]
14002c05c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002c064: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
14002c06d: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002c075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002c07e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002c086: 48 05 00 01 00 00                    add	rax, 0x100
14002c08c: 4c 39 c0                             cmp	rax, r8
14002c08f: 72 af                                jb	0x14002c040 <equal_extra_0_1_1+0x40>
14002c091: c5 f8 77                             vzeroupper
14002c094: c3                                   ret

000000014002d000 <equal_extra_0_2_0>:
14002d000: 31 c0                                xor	eax, eax
14002d002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
14002d008: 90                                   nop
14002d009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002d014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002d01f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002d02a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002d035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002d040: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14002d045: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002d04c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14002d052: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002d05a: 49 89 d2                             mov	r10, rdx
14002d05d: 4c 85 c8                             test	rax, r9
14002d060: 4c 0f 44 d2                          cmove	r10, rdx
14002d064: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
14002d06d: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002d075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002d07e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002d086: 48 05 00 01 00 00                    add	rax, 0x100
14002d08c: 4c 39 c0                             cmp	rax, r8
14002d08f: 72 af                                jb	0x14002d040 <equal_extra_0_2_0+0x40>
14002d091: c5 f8 77                             vzeroupper
14002d094: c3                                   ret

000000014002e000 <equal_extra_0_2_1>:
14002e000: 31 c0                                xor	eax, eax
14002e002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
14002e008: 90                                   nop
14002e009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002e014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002e01f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002e02a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002e035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002e040: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14002e045: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002e04c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14002e052: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002e05a: 49 89 d2                             mov	r10, rdx
14002e05d: 4c 85 c8                             test	rax, r9
14002e060: 4c 0f 44 d2                          cmove	r10, rdx
14002e064: 45 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [r10 + rax + 0x80]
14002e06d: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002e075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002e07e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002e086: 48 05 00 01 00 00                    add	rax, 0x100
14002e08c: 4c 39 c0                             cmp	rax, r8
14002e08f: 72 af                                jb	0x14002e040 <equal_extra_0_2_1+0x40>
14002e091: c5 f8 77                             vzeroupper
14002e094: c3                                   ret

000000014002f000 <equal_extra_0_3_0>:
14002f000: 31 c0                                xor	eax, eax
14002f002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
14002f008: 90                                   nop
14002f009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002f014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002f01f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002f02a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002f035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14002f040: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14002f045: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002f04c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14002f052: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002f05a: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
14002f063: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002f06b: 49 89 d2                             mov	r10, rdx
14002f06e: 4c 85 c8                             test	rax, r9
14002f071: 4c 0f 44 d2                          cmove	r10, rdx
14002f075: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002f07e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002f086: 48 05 00 01 00 00                    add	rax, 0x100
14002f08c: 4c 39 c0                             cmp	rax, r8
14002f08f: 72 af                                jb	0x14002f040 <equal_extra_0_3_0+0x40>
14002f091: c5 f8 77                             vzeroupper
14002f094: c3                                   ret

0000000140030000 <equal_extra_0_3_1>:
140030000: 31 c0                                xor	eax, eax
140030002: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140030008: 90                                   nop
140030009: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140030014: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14003001f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14003002a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140030035: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140030040: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140030045: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14003004c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
140030052: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14003005a: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
140030063: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14003006b: 49 89 d2                             mov	r10, rdx
14003006e: 4c 85 c8                             test	rax, r9
140030071: 4c 0f 44 d2                          cmove	r10, rdx
140030075: 45 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [r10 + rax + 0xc0]
14003007e: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140030086: 48 05 00 01 00 00                    add	rax, 0x100
14003008c: 4c 39 c0                             cmp	rax, r8
14003008f: 72 af                                jb	0x140030040 <equal_extra_0_3_1+0x40>
140030091: c5 f8 77                             vzeroupper
140030094: c3                                   ret

0000000140042240 <equal_extra_1_0_0>:
140042240: 31 c0                                xor	eax, eax
140042242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140042248: 90                                   nop
140042249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140042254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004225f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004226a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140042275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140042280: 49 89 d2                             mov	r10, rdx
140042283: 4c 85 c8                             test	rax, r9
140042286: 4c 0f 44 d2                          cmove	r10, rdx
14004228a: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
14004228f: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140042296: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14004229c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400422a4: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400422ad: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400422b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400422be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400422c6: 48 05 00 01 00 00                    add	rax, 0x100
1400422cc: 4c 39 c0                             cmp	rax, r8
1400422cf: 72 af                                jb	0x140042280 <equal_extra_1_0_0+0x40>
1400422d1: c5 f8 77                             vzeroupper
1400422d4: c3                                   ret

0000000140041240 <equal_extra_1_0_1>:
140041240: 31 c0                                xor	eax, eax
140041242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140041248: 90                                   nop
140041249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140041254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004125f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004126a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140041275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140041280: 49 89 d2                             mov	r10, rdx
140041283: 4c 85 c8                             test	rax, r9
140041286: 4c 0f 44 d2                          cmove	r10, rdx
14004128a: 45 0f b6 1c 02                       movzx	r11d, byte ptr [r10 + rax]
14004128f: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140041296: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14004129c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400412a4: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400412ad: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400412b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400412be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400412c6: 48 05 00 01 00 00                    add	rax, 0x100
1400412cc: 4c 39 c0                             cmp	rax, r8
1400412cf: 72 af                                jb	0x140041280 <equal_extra_1_0_1+0x40>
1400412d1: c5 f8 77                             vzeroupper
1400412d4: c3                                   ret

0000000140044240 <equal_extra_1_1_0>:
140044240: 31 c0                                xor	eax, eax
140044242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140044248: 90                                   nop
140044249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140044254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004425f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004426a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140044275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140044280: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140044285: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004428c: 49 89 d2                             mov	r10, rdx
14004428f: 4c 85 c8                             test	rax, r9
140044292: 4c 0f 44 d2                          cmove	r10, rdx
140044296: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
14004429c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400442a4: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400442ad: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400442b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400442be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400442c6: 48 05 00 01 00 00                    add	rax, 0x100
1400442cc: 4c 39 c0                             cmp	rax, r8
1400442cf: 72 af                                jb	0x140044280 <equal_extra_1_1_0+0x40>
1400442d1: c5 f8 77                             vzeroupper
1400442d4: c3                                   ret

0000000140043240 <equal_extra_1_1_1>:
140043240: 31 c0                                xor	eax, eax
140043242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140043248: 90                                   nop
140043249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140043254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004325f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004326a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140043275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140043280: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140043285: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004328c: 49 89 d2                             mov	r10, rdx
14004328f: 4c 85 c8                             test	rax, r9
140043292: 4c 0f 44 d2                          cmove	r10, rdx
140043296: 45 0f b6 5c 02 40                    movzx	r11d, byte ptr [r10 + rax + 0x40]
14004329c: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400432a4: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400432ad: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400432b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400432be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400432c6: 48 05 00 01 00 00                    add	rax, 0x100
1400432cc: 4c 39 c0                             cmp	rax, r8
1400432cf: 72 af                                jb	0x140043280 <equal_extra_1_1_1+0x40>
1400432d1: c5 f8 77                             vzeroupper
1400432d4: c3                                   ret

0000000140046240 <equal_extra_1_2_0>:
140046240: 31 c0                                xor	eax, eax
140046242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140046248: 90                                   nop
140046249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140046254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004625f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004626a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140046275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140046280: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140046285: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004628c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
140046292: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004629a: 49 89 d2                             mov	r10, rdx
14004629d: 4c 85 c8                             test	rax, r9
1400462a0: 4c 0f 44 d2                          cmove	r10, rdx
1400462a4: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400462ad: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400462b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400462be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400462c6: 48 05 00 01 00 00                    add	rax, 0x100
1400462cc: 4c 39 c0                             cmp	rax, r8
1400462cf: 72 af                                jb	0x140046280 <equal_extra_1_2_0+0x40>
1400462d1: c5 f8 77                             vzeroupper
1400462d4: c3                                   ret

0000000140045240 <equal_extra_1_2_1>:
140045240: 31 c0                                xor	eax, eax
140045242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140045248: 90                                   nop
140045249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140045254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004525f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004526a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140045275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140045280: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140045285: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004528c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
140045292: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004529a: 49 89 d2                             mov	r10, rdx
14004529d: 4c 85 c8                             test	rax, r9
1400452a0: 4c 0f 44 d2                          cmove	r10, rdx
1400452a4: 45 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [r10 + rax + 0x80]
1400452ad: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400452b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400452be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400452c6: 48 05 00 01 00 00                    add	rax, 0x100
1400452cc: 4c 39 c0                             cmp	rax, r8
1400452cf: 72 af                                jb	0x140045280 <equal_extra_1_2_1+0x40>
1400452d1: c5 f8 77                             vzeroupper
1400452d4: c3                                   ret

0000000140048240 <equal_extra_1_3_0>:
140048240: 31 c0                                xor	eax, eax
140048242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140048248: 90                                   nop
140048249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140048254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004825f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004826a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140048275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140048280: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140048285: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004828c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
140048292: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004829a: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400482a3: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400482ab: 49 89 d2                             mov	r10, rdx
1400482ae: 4c 85 c8                             test	rax, r9
1400482b1: 4c 0f 44 d2                          cmove	r10, rdx
1400482b5: 44 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400482be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400482c6: 48 05 00 01 00 00                    add	rax, 0x100
1400482cc: 4c 39 c0                             cmp	rax, r8
1400482cf: 72 af                                jb	0x140048280 <equal_extra_1_3_0+0x40>
1400482d1: c5 f8 77                             vzeroupper
1400482d4: c3                                   ret

0000000140047240 <equal_extra_1_3_1>:
140047240: 31 c0                                xor	eax, eax
140047242: 41 b9 ff 0f 00 00                    mov	r9d, 0xfff
140047248: 90                                   nop
140047249: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140047254: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004725f: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
14004726a: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140047275: 66 66 2e 0f 1f 84 00 00 00 00 00     nop	word ptr cs:[rax + rax]
140047280: 44 0f b6 1c 02                       movzx	r11d, byte ptr [rdx + rax]
140047285: 62 f1 fd 48 6f 04 01                 vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004728c: 44 0f b6 5c 02 40                    movzx	r11d, byte ptr [rdx + rax + 0x40]
140047292: 62 f1 fd 48 6f 44 01 01              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004729a: 44 0f b6 9c 02 80 00 00 00           movzx	r11d, byte ptr [rdx + rax + 0x80]
1400472a3: 62 f1 fd 48 6f 44 01 02              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400472ab: 49 89 d2                             mov	r10, rdx
1400472ae: 4c 85 c8                             test	rax, r9
1400472b1: 4c 0f 44 d2                          cmove	r10, rdx
1400472b5: 45 0f b6 9c 02 c0 00 00 00           movzx	r11d, byte ptr [r10 + rax + 0xc0]
1400472be: 62 f1 fd 48 6f 44 01 03              vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400472c6: 48 05 00 01 00 00                    add	rax, 0x100
1400472cc: 4c 39 c0                             cmp	rax, r8
1400472cf: 72 af                                jb	0x140047280 <equal_extra_1_3_1+0x40>
1400472d1: c5 f8 77                             vzeroupper
1400472d4: c3                                   ret


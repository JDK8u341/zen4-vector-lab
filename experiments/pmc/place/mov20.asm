
place/mov20.so：     文件格式 elf64-x86-64


Disassembly of section .text:

0000000000001000 <target>:
    1000:	31 c0                	xor    eax,eax
    1002:	41 b9 ff 0f 00 00    	mov    r9d,0xfff
    1008:	90                   	nop
    1009:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1014:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    101f:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    102a:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1035:	66 66 2e 0f 1f 84 00 00 00 00 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1040:	44 0f b6 1c 02       	movzx  r11d,BYTE PTR [rdx+rax*1]
    1045:	62 f1 fd 48 6f 04 01 	vmovdqa64 zmm0,ZMMWORD PTR [rcx+rax*1]
    104c:	44 0f b6 5c 02 40    	movzx  r11d,BYTE PTR [rdx+rax*1+0x40]
    1052:	62 f1 fd 48 6f 44 01 01 	vmovdqa64 zmm0,ZMMWORD PTR [rcx+rax*1+0x40]
    105a:	49 89 d2             	mov    r10,rdx
    105d:	4c 85 c8             	test   rax,r9
    1060:	49 89 d3             	mov    r11,rdx
    1063:	90                   	nop
    1064:	44 0f b6 9c 02 80 00 00 00 	movzx  r11d,BYTE PTR [rdx+rax*1+0x80]
    106d:	62 f1 fd 48 6f 44 01 02 	vmovdqa64 zmm0,ZMMWORD PTR [rcx+rax*1+0x80]
    1075:	44 0f b6 9c 02 c0 00 00 00 	movzx  r11d,BYTE PTR [rdx+rax*1+0xc0]
    107e:	62 f1 fd 48 6f 44 01 03 	vmovdqa64 zmm0,ZMMWORD PTR [rcx+rax*1+0xc0]
    1086:	48 05 00 01 00 00    	add    rax,0x100
    108c:	4c 39 c0             	cmp    rax,r8
    108f:	72 af                	jb     1040 <target+0x40>
    1091:	c5 f8 77             	vzeroupper 
    1094:	c3                   	ret    

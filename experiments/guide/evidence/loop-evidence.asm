0000000140022b40 <replay_orig>:
140022b40: 4c 89 c0                    	mov	rax, r8
140022b43: 4c 89 c2                    	mov	rdx, r8
140022b46: 48 c1 ea 03                 	shr	rdx, 0x3
140022b4a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140022b51: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140022b55: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140022b59: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
140022b5d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140022b61: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140022b6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140022b75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140022b80: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140022b87: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
140022b8e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140022b95: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
140022b9c: 62 e1 fd 48 10 51 57        	vmovupd	zmm18, zmmword ptr [rcx + 0x15c0]
140022ba3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
140022baa: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140022bb0: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
140022bb7: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140022bbd: 62 f1 fd 48 10 41 44        	vmovupd	zmm0, zmmword ptr [rcx + 0x1100]
140022bc4: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
140022bca: 62 f1 fd 48 10 51 46        	vmovupd	zmm2, zmmword ptr [rcx + 0x1180]
140022bd1: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140022bd7: 62 f1 fd 48 10 59 47        	vmovupd	zmm3, zmmword ptr [rcx + 0x11c0]
140022bde: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140022be4: 62 f1 fd 48 10 69 48        	vmovupd	zmm5, zmmword ptr [rcx + 0x1200]
140022beb: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140022bf1: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140022bf7: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140022bfd: 62 e1 fd 48 10 41 4d        	vmovupd	zmm16, zmmword ptr [rcx + 0x1340]
140022c04: 62 e1 fd 48 10 49 5b        	vmovupd	zmm17, zmmword ptr [rcx + 0x16c0]
140022c0b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140022c11: 62 f1 fd 48 10 41 49        	vmovupd	zmm0, zmmword ptr [rcx + 0x1240]
140022c18: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022c1e: 62 f1 fd 48 10 49 4a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1280]
140022c25: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140022c2b: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140022c32: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140022c38: 62 f1 fd 48 10 51 4b        	vmovupd	zmm2, zmmword ptr [rcx + 0x12c0]
140022c3f: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022c45: 62 f1 fd 48 10 49 4f        	vmovupd	zmm1, zmmword ptr [rcx + 0x13c0]
140022c4c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140022c52: 62 f1 fd 48 10 59 4c        	vmovupd	zmm3, zmmword ptr [rcx + 0x1300]
140022c59: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140022c5f: 62 f1 fd 48 10 51 50        	vmovupd	zmm2, zmmword ptr [rcx + 0x1400]
140022c66: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140022c6c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140022c73: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140022c79: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140022c80: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140022c86: 62 f1 fd 48 10 41 53        	vmovupd	zmm0, zmmword ptr [rcx + 0x14c0]
140022c8d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140022c93: 62 e1 fd 48 10 41 5a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1680]
140022c9a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022ca0: 62 f1 fd 48 10 49 54        	vmovupd	zmm1, zmmword ptr [rcx + 0x1500]
140022ca7: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
140022cad: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140022cb4: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140022cba: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
140022cc1: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140022cc7: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022ccd: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140022cd4: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140022cda: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
140022ce1: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140022ce7: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140022cee: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140022cf4: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140022cfb: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140022d01: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140022d08: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140022d0e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140022d14: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
140022d1a: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140022d21: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140022d28: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
140022d2e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140022d32: 0f 87 48 fe ff ff           	ja	0x140022b80 <replay_orig+0x40>
140022d38: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
140022d3e: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140022d44: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
140022d4a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140022d51: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140022d55: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
140022d5b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140022d5f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140022d64: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140022d68: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
140022d6d: c5 f8 77                    	vzeroupper
140022d70: c3                          	ret

0000000140022d80 <replay_seq>:
140022d80: 4c 89 c0                    	mov	rax, r8
140022d83: 4c 89 c2                    	mov	rdx, r8
140022d86: 48 c1 ea 03                 	shr	rdx, 0x3
140022d8a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140022d91: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140022d95: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140022d99: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
140022d9d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140022da1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140022daa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140022db5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140022dc0: 62 f1 fd 48 10 69 40        	vmovupd	zmm5, zmmword ptr [rcx + 0x1000]
140022dc7: 62 e1 fd 48 10 41 41        	vmovupd	zmm16, zmmword ptr [rcx + 0x1040]
140022dce: 62 f1 fd 48 10 61 42        	vmovupd	zmm4, zmmword ptr [rcx + 0x1080]
140022dd5: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
140022ddc: 62 e1 fd 48 10 51 44        	vmovupd	zmm18, zmmword ptr [rcx + 0x1100]
140022de3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
140022dea: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140022df0: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
140022df7: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140022dfd: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140022e04: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
140022e0a: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
140022e11: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140022e17: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
140022e1e: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140022e24: 62 f1 fd 48 10 69 49        	vmovupd	zmm5, zmmword ptr [rcx + 0x1240]
140022e2b: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140022e31: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140022e37: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140022e3d: 62 e1 fd 48 10 41 4a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1280]
140022e44: 62 e1 fd 48 10 49 4b        	vmovupd	zmm17, zmmword ptr [rcx + 0x12c0]
140022e4b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140022e51: 62 f1 fd 48 10 41 4c        	vmovupd	zmm0, zmmword ptr [rcx + 0x1300]
140022e58: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022e5e: 62 f1 fd 48 10 49 4d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1340]
140022e65: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140022e6b: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140022e72: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140022e78: 62 f1 fd 48 10 51 4f        	vmovupd	zmm2, zmmword ptr [rcx + 0x13c0]
140022e7f: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022e85: 62 f1 fd 48 10 49 50        	vmovupd	zmm1, zmmword ptr [rcx + 0x1400]
140022e8c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140022e92: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140022e99: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140022e9f: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
140022ea6: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140022eac: 62 f1 fd 48 10 69 53        	vmovupd	zmm5, zmmword ptr [rcx + 0x14c0]
140022eb3: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140022eb9: 62 f1 fd 48 10 59 54        	vmovupd	zmm3, zmmword ptr [rcx + 0x1500]
140022ec0: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140022ec6: 62 f1 fd 48 10 41 55        	vmovupd	zmm0, zmmword ptr [rcx + 0x1540]
140022ecd: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140022ed3: 62 e1 fd 48 10 41 56        	vmovupd	zmm16, zmmword ptr [rcx + 0x1580]
140022eda: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022ee0: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
140022ee7: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
140022eed: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140022ef4: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140022efa: 62 f1 fd 48 10 51 59        	vmovupd	zmm2, zmmword ptr [rcx + 0x1640]
140022f01: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140022f07: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140022f0d: 62 f1 fd 48 10 49 5a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1680]
140022f14: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140022f1a: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
140022f21: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140022f27: 62 f1 fd 48 10 69 5c        	vmovupd	zmm5, zmmword ptr [rcx + 0x1700]
140022f2e: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140022f34: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
140022f3b: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140022f41: 62 f1 fd 48 10 51 5e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1780]
140022f48: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140022f4e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140022f54: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
140022f5a: 62 f1 fd 48 10 41 5f        	vmovupd	zmm0, zmmword ptr [rcx + 0x17c0]
140022f61: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140022f68: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
140022f6e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140022f72: 0f 87 48 fe ff ff           	ja	0x140022dc0 <replay_seq+0x40>
140022f78: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
140022f7e: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140022f84: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
140022f8a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140022f91: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140022f95: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
140022f9b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140022f9f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140022fa4: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140022fa8: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
140022fad: c5 f8 77                    	vzeroupper
140022fb0: c3                          	ret

0000000140022fc0 <replay_w4>:
140022fc0: 4c 89 c0                    	mov	rax, r8
140022fc3: 4c 89 c2                    	mov	rdx, r8
140022fc6: 48 c1 ea 03                 	shr	rdx, 0x3
140022fca: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140022fd1: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140022fd5: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140022fd9: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
140022fdd: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140022fe1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140022fea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140022ff5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023000: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140023007: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002300e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140023015: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002301c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
140023023: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002302a: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140023030: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
140023037: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
14002303d: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140023044: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
14002304a: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
140023051: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140023057: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
14002305e: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023064: 62 f1 fd 48 10 69 49        	vmovupd	zmm5, zmmword ptr [rcx + 0x1240]
14002306b: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140023071: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140023077: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
14002307d: 62 e1 fd 48 10 41 4a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1280]
140023084: 62 e1 fd 48 10 49 4b        	vmovupd	zmm17, zmmword ptr [rcx + 0x12c0]
14002308b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023091: 62 f1 fd 48 10 41 4d        	vmovupd	zmm0, zmmword ptr [rcx + 0x1340]
140023098: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002309e: 62 f1 fd 48 10 49 4e        	vmovupd	zmm1, zmmword ptr [rcx + 0x1380]
1400230a5: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
1400230ab: 62 f1 fd 48 10 41 4f        	vmovupd	zmm0, zmmword ptr [rcx + 0x13c0]
1400230b2: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400230b8: 62 f1 fd 48 10 51 4c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1300]
1400230bf: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
1400230c5: 62 f1 fd 48 10 49 50        	vmovupd	zmm1, zmmword ptr [rcx + 0x1400]
1400230cc: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
1400230d2: 62 f1 fd 48 10 59 52        	vmovupd	zmm3, zmmword ptr [rcx + 0x1480]
1400230d9: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400230df: 62 f1 fd 48 10 51 51        	vmovupd	zmm2, zmmword ptr [rcx + 0x1440]
1400230e6: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
1400230ec: 62 f1 fd 48 10 69 53        	vmovupd	zmm5, zmmword ptr [rcx + 0x14c0]
1400230f3: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
1400230f9: 62 f1 fd 48 10 59 57        	vmovupd	zmm3, zmmword ptr [rcx + 0x15c0]
140023100: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023106: 62 f1 fd 48 10 41 54        	vmovupd	zmm0, zmmword ptr [rcx + 0x1500]
14002310d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140023113: 62 e1 fd 48 10 41 55        	vmovupd	zmm16, zmmword ptr [rcx + 0x1540]
14002311a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023120: 62 f1 fd 48 10 49 56        	vmovupd	zmm1, zmmword ptr [rcx + 0x1580]
140023127: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
14002312d: 62 f1 fd 48 10 41 5b        	vmovupd	zmm0, zmmword ptr [rcx + 0x16c0]
140023134: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
14002313a: 62 f1 fd 48 10 51 5a        	vmovupd	zmm2, zmmword ptr [rcx + 0x1680]
140023141: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140023147: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002314d: 62 f1 fd 48 10 49 58        	vmovupd	zmm1, zmmword ptr [rcx + 0x1600]
140023154: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
14002315a: 62 f1 fd 48 10 59 59        	vmovupd	zmm3, zmmword ptr [rcx + 0x1640]
140023161: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023167: 62 f1 fd 48 10 69 5d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1740]
14002316e: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140023174: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
14002317b: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140023181: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140023188: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
14002318e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023194: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
14002319a: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
1400231a1: 48 81 c1 00 08 00 00        	add	rcx, 0x800
1400231a8: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
1400231ae: 48 83 fa 1f                 	cmp	rdx, 0x1f
1400231b2: 0f 87 48 fe ff ff           	ja	0x140023000 <replay_w4+0x40>
1400231b8: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
1400231be: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
1400231c4: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
1400231ca: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400231d1: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
1400231d5: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400231db: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
1400231df: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400231e4: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
1400231e8: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
1400231ed: c5 f8 77                    	vzeroupper
1400231f0: c3                          	ret

0000000140023200 <replay_w8>:
140023200: 4c 89 c0                    	mov	rax, r8
140023203: 4c 89 c2                    	mov	rdx, r8
140023206: 48 c1 ea 03                 	shr	rdx, 0x3
14002320a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140023211: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140023215: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140023219: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002321d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140023221: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14002322a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023235: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023240: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140023247: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002324e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140023255: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002325c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
140023263: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002326a: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140023270: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
140023277: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
14002327d: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140023284: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
14002328a: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
140023291: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140023297: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
14002329e: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
1400232a4: 62 f1 fd 48 10 69 4d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1340]
1400232ab: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
1400232b1: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
1400232b7: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
1400232bd: 62 e1 fd 48 10 41 49        	vmovupd	zmm16, zmmword ptr [rcx + 0x1240]
1400232c4: 62 e1 fd 48 10 49 4a        	vmovupd	zmm17, zmmword ptr [rcx + 0x1280]
1400232cb: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
1400232d1: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
1400232d8: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
1400232de: 62 f1 fd 48 10 49 4b        	vmovupd	zmm1, zmmword ptr [rcx + 0x12c0]
1400232e5: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
1400232eb: 62 f1 fd 48 10 41 4f        	vmovupd	zmm0, zmmword ptr [rcx + 0x13c0]
1400232f2: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400232f8: 62 f1 fd 48 10 51 4c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1300]
1400232ff: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023305: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
14002330c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023312: 62 f1 fd 48 10 59 50        	vmovupd	zmm3, zmmword ptr [rcx + 0x1400]
140023319: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
14002331f: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
140023326: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
14002332c: 62 f1 fd 48 10 69 51        	vmovupd	zmm5, zmmword ptr [rcx + 0x1440]
140023333: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023339: 62 f1 fd 48 10 59 53        	vmovupd	zmm3, zmmword ptr [rcx + 0x14c0]
140023340: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023346: 62 f1 fd 48 10 41 54        	vmovupd	zmm0, zmmword ptr [rcx + 0x1500]
14002334d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140023353: 62 e1 fd 48 10 41 55        	vmovupd	zmm16, zmmword ptr [rcx + 0x1540]
14002335a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023360: 62 f1 fd 48 10 49 56        	vmovupd	zmm1, zmmword ptr [rcx + 0x1580]
140023367: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
14002336d: 62 f1 fd 48 10 41 5b        	vmovupd	zmm0, zmmword ptr [rcx + 0x16c0]
140023374: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
14002337a: 62 f1 fd 48 10 51 5a        	vmovupd	zmm2, zmmword ptr [rcx + 0x1680]
140023381: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140023387: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002338d: 62 f1 fd 48 10 49 58        	vmovupd	zmm1, zmmword ptr [rcx + 0x1600]
140023394: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
14002339a: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
1400233a1: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
1400233a7: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
1400233ae: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
1400233b4: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
1400233bb: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
1400233c1: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
1400233c8: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
1400233ce: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
1400233d4: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
1400233da: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
1400233e1: 48 81 c1 00 08 00 00        	add	rcx, 0x800
1400233e8: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
1400233ee: 48 83 fa 1f                 	cmp	rdx, 0x1f
1400233f2: 0f 87 48 fe ff ff           	ja	0x140023240 <replay_w8+0x40>
1400233f8: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
1400233fe: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140023404: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
14002340a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140023411: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140023415: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14002341b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
14002341f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140023424: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023428: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
14002342d: c5 f8 77                    	vzeroupper
140023430: c3                          	ret

0000000140023440 <replay_w16>:
140023440: 4c 89 c0                    	mov	rax, r8
140023443: 4c 89 c2                    	mov	rdx, r8
140023446: 48 c1 ea 03                 	shr	rdx, 0x3
14002344a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140023451: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140023455: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140023459: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002345d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140023461: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14002346a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023475: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023480: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140023487: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002348e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140023495: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002349c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
1400234a3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
1400234aa: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
1400234b0: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
1400234b7: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
1400234bd: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
1400234c4: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
1400234ca: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
1400234d1: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
1400234d7: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
1400234de: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
1400234e4: 62 f1 fd 48 10 69 4d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1340]
1400234eb: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
1400234f1: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
1400234f7: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
1400234fd: 62 e1 fd 48 10 41 49        	vmovupd	zmm16, zmmword ptr [rcx + 0x1240]
140023504: 62 e1 fd 48 10 49 4a        	vmovupd	zmm17, zmmword ptr [rcx + 0x1280]
14002350b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023511: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140023518: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002351e: 62 f1 fd 48 10 49 4b        	vmovupd	zmm1, zmmword ptr [rcx + 0x12c0]
140023525: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
14002352b: 62 f1 fd 48 10 41 4f        	vmovupd	zmm0, zmmword ptr [rcx + 0x13c0]
140023532: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023538: 62 f1 fd 48 10 51 4c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1300]
14002353f: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023545: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
14002354c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023552: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
140023559: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
14002355f: 62 f1 fd 48 10 51 50        	vmovupd	zmm2, zmmword ptr [rcx + 0x1400]
140023566: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
14002356c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140023573: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023579: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140023580: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023586: 62 f1 fd 48 10 41 53        	vmovupd	zmm0, zmmword ptr [rcx + 0x14c0]
14002358d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140023593: 62 e1 fd 48 10 41 5a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1680]
14002359a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
1400235a0: 62 f1 fd 48 10 49 54        	vmovupd	zmm1, zmmword ptr [rcx + 0x1500]
1400235a7: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
1400235ad: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
1400235b4: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400235ba: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
1400235c1: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
1400235c7: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
1400235cd: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
1400235d4: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
1400235da: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
1400235e1: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
1400235e7: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
1400235ee: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
1400235f4: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
1400235fb: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140023601: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140023608: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
14002360e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023614: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
14002361a: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140023621: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140023628: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
14002362e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140023632: 0f 87 48 fe ff ff           	ja	0x140023480 <replay_w16+0x40>
140023638: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
14002363e: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140023644: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
14002364a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140023651: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140023655: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14002365b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
14002365f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140023664: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023668: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
14002366d: c5 f8 77                    	vzeroupper
140023670: c3                          	ret

0000000140023680 <replay_outlier>:
140023680: 4c 89 c0                    	mov	rax, r8
140023683: 4c 89 c2                    	mov	rdx, r8
140023686: 48 c1 ea 03                 	shr	rdx, 0x3
14002368a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140023691: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140023695: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140023699: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002369d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
1400236a1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400236aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400236b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400236c0: 62 f1 fd 48 10 69 40        	vmovupd	zmm5, zmmword ptr [rcx + 0x1000]
1400236c7: 62 e1 fd 48 10 41 41        	vmovupd	zmm16, zmmword ptr [rcx + 0x1040]
1400236ce: 62 f1 fd 48 10 61 42        	vmovupd	zmm4, zmmword ptr [rcx + 0x1080]
1400236d5: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
1400236dc: 62 e1 fd 48 10 51 57        	vmovupd	zmm18, zmmword ptr [rcx + 0x15c0]
1400236e3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
1400236ea: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
1400236f0: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
1400236f7: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
1400236fd: 62 f1 fd 48 10 41 45        	vmovupd	zmm0, zmmword ptr [rcx + 0x1140]
140023704: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
14002370a: 62 f1 fd 48 10 51 46        	vmovupd	zmm2, zmmword ptr [rcx + 0x1180]
140023711: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140023717: 62 f1 fd 48 10 59 47        	vmovupd	zmm3, zmmword ptr [rcx + 0x11c0]
14002371e: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023724: 62 f1 fd 48 10 69 48        	vmovupd	zmm5, zmmword ptr [rcx + 0x1200]
14002372b: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140023731: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140023737: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
14002373d: 62 e1 fd 48 10 41 49        	vmovupd	zmm16, zmmword ptr [rcx + 0x1240]
140023744: 62 e1 fd 48 10 49 4a        	vmovupd	zmm17, zmmword ptr [rcx + 0x1280]
14002374b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023751: 62 f1 fd 48 10 41 4b        	vmovupd	zmm0, zmmword ptr [rcx + 0x12c0]
140023758: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002375e: 62 f1 fd 48 10 49 4c        	vmovupd	zmm1, zmmword ptr [rcx + 0x1300]
140023765: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
14002376b: 62 f1 fd 48 10 41 4d        	vmovupd	zmm0, zmmword ptr [rcx + 0x1340]
140023772: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023778: 62 f1 fd 48 10 51 4e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1380]
14002377f: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023785: 62 f1 fd 48 10 49 4f        	vmovupd	zmm1, zmmword ptr [rcx + 0x13c0]
14002378c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023792: 62 f1 fd 48 10 59 50        	vmovupd	zmm3, zmmword ptr [rcx + 0x1400]
140023799: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
14002379f: 62 f1 fd 48 10 51 51        	vmovupd	zmm2, zmmword ptr [rcx + 0x1440]
1400237a6: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
1400237ac: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
1400237b3: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
1400237b9: 62 f1 fd 48 10 59 53        	vmovupd	zmm3, zmmword ptr [rcx + 0x14c0]
1400237c0: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
1400237c6: 62 f1 fd 48 10 41 54        	vmovupd	zmm0, zmmword ptr [rcx + 0x1500]
1400237cd: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
1400237d3: 62 e1 fd 48 10 41 55        	vmovupd	zmm16, zmmword ptr [rcx + 0x1540]
1400237da: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
1400237e0: 62 f1 fd 48 10 49 56        	vmovupd	zmm1, zmmword ptr [rcx + 0x1580]
1400237e7: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
1400237ed: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
1400237f4: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400237fa: 62 f1 fd 48 10 51 59        	vmovupd	zmm2, zmmword ptr [rcx + 0x1640]
140023801: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140023807: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002380d: 62 f1 fd 48 10 49 5a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1680]
140023814: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
14002381a: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
140023821: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023827: 62 f1 fd 48 10 69 5c        	vmovupd	zmm5, zmmword ptr [rcx + 0x1700]
14002382e: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140023834: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
14002383b: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140023841: 62 f1 fd 48 10 51 5e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1780]
140023848: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
14002384e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023854: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
14002385a: 62 f1 fd 48 10 41 5f        	vmovupd	zmm0, zmmword ptr [rcx + 0x17c0]
140023861: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140023868: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
14002386e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140023872: 0f 87 48 fe ff ff           	ja	0x1400236c0 <replay_outlier+0x40>
140023878: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
14002387e: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140023884: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
14002388a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140023891: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140023895: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14002389b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
14002389f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400238a4: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
1400238a8: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
1400238ad: c5 f8 77                    	vzeroupper
1400238b0: c3                          	ret

00000001400238c0 <replay_minus>:
1400238c0: 4c 89 c0                    	mov	rax, r8
1400238c3: 4c 89 c2                    	mov	rdx, r8
1400238c6: 48 c1 ea 03                 	shr	rdx, 0x3
1400238ca: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
1400238d1: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
1400238d5: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
1400238d9: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
1400238dd: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
1400238e1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400238ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400238f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023900: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140023907: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002390e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140023915: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002391c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
140023923: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002392a: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140023930: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
140023937: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
14002393d: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140023944: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
14002394a: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
140023951: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140023957: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
14002395e: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023964: 62 f1 fd 48 10 69 4d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1340]
14002396b: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140023971: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140023977: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
14002397d: 62 e1 fd 48 10 41 5b        	vmovupd	zmm16, zmmword ptr [rcx + 0x16c0]
140023984: 62 e1 fd 48 10 49 49        	vmovupd	zmm17, zmmword ptr [rcx + 0x1240]
14002398b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023991: 62 f1 fd 48 10 41 4a        	vmovupd	zmm0, zmmword ptr [rcx + 0x1280]
140023998: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
14002399e: 62 f1 fd 48 10 49 4e        	vmovupd	zmm1, zmmword ptr [rcx + 0x1380]
1400239a5: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
1400239ab: 62 f1 fd 48 10 41 4b        	vmovupd	zmm0, zmmword ptr [rcx + 0x12c0]
1400239b2: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400239b8: 62 f1 fd 48 10 51 4f        	vmovupd	zmm2, zmmword ptr [rcx + 0x13c0]
1400239bf: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
1400239c5: 62 f1 fd 48 10 49 4c        	vmovupd	zmm1, zmmword ptr [rcx + 0x1300]
1400239cc: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
1400239d2: 62 f1 fd 48 10 59 50        	vmovupd	zmm3, zmmword ptr [rcx + 0x1400]
1400239d9: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
1400239df: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
1400239e6: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
1400239ec: 62 f1 fd 48 10 69 51        	vmovupd	zmm5, zmmword ptr [rcx + 0x1440]
1400239f3: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
1400239f9: 62 f1 fd 48 10 59 53        	vmovupd	zmm3, zmmword ptr [rcx + 0x14c0]
140023a00: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023a06: 62 f1 fd 48 10 41 5a        	vmovupd	zmm0, zmmword ptr [rcx + 0x1680]
140023a0d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140023a13: 62 e1 fd 48 10 41 54        	vmovupd	zmm16, zmmword ptr [rcx + 0x1500]
140023a1a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023a20: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
140023a27: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
140023a2d: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140023a34: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023a3a: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
140023a41: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140023a47: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023a4d: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140023a54: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023a5a: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
140023a61: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023a67: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140023a6e: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140023a74: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140023a7b: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140023a81: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140023a88: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023a8e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023a94: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
140023a9a: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140023aa1: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140023aa8: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
140023aae: 48 83 fa 1f                 	cmp	rdx, 0x1f
140023ab2: 0f 87 48 fe ff ff           	ja	0x140023900 <replay_minus+0x40>
140023ab8: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
140023abe: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140023ac4: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
140023aca: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140023ad1: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140023ad5: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
140023adb: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023adf: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140023ae4: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023ae8: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
140023aed: c5 f8 77                    	vzeroupper
140023af0: c3                          	ret

0000000140023b00 <replay_seq2>:
140023b00: 4c 89 c0                    	mov	rax, r8
140023b03: 4c 89 c2                    	mov	rdx, r8
140023b06: 48 c1 ea 03                 	shr	rdx, 0x3
140023b0a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140023b11: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140023b15: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140023b19: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
140023b1d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140023b21: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140023b2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023b35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023b40: 62 f1 fd 48 10 69 40        	vmovupd	zmm5, zmmword ptr [rcx + 0x1000]
140023b47: 62 e1 fd 48 10 41 41        	vmovupd	zmm16, zmmword ptr [rcx + 0x1040]
140023b4e: 62 f1 fd 48 10 61 42        	vmovupd	zmm4, zmmword ptr [rcx + 0x1080]
140023b55: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
140023b5c: 62 e1 fd 48 10 51 44        	vmovupd	zmm18, zmmword ptr [rcx + 0x1100]
140023b63: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
140023b6a: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140023b70: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
140023b77: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140023b7d: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140023b84: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
140023b8a: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
140023b91: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140023b97: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
140023b9e: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023ba4: 62 f1 fd 48 10 69 49        	vmovupd	zmm5, zmmword ptr [rcx + 0x1240]
140023bab: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140023bb1: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140023bb7: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023bbd: 62 e1 fd 48 10 41 4a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1280]
140023bc4: 62 e1 fd 48 10 49 4b        	vmovupd	zmm17, zmmword ptr [rcx + 0x12c0]
140023bcb: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023bd1: 62 f1 fd 48 10 41 4c        	vmovupd	zmm0, zmmword ptr [rcx + 0x1300]
140023bd8: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023bde: 62 f1 fd 48 10 49 4d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1340]
140023be5: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140023beb: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140023bf2: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023bf8: 62 f1 fd 48 10 51 4f        	vmovupd	zmm2, zmmword ptr [rcx + 0x13c0]
140023bff: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023c05: 62 f1 fd 48 10 49 50        	vmovupd	zmm1, zmmword ptr [rcx + 0x1400]
140023c0c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023c12: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140023c19: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023c1f: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
140023c26: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023c2c: 62 f1 fd 48 10 69 53        	vmovupd	zmm5, zmmword ptr [rcx + 0x14c0]
140023c33: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023c39: 62 f1 fd 48 10 59 54        	vmovupd	zmm3, zmmword ptr [rcx + 0x1500]
140023c40: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023c46: 62 f1 fd 48 10 41 55        	vmovupd	zmm0, zmmword ptr [rcx + 0x1540]
140023c4d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140023c53: 62 e1 fd 48 10 41 56        	vmovupd	zmm16, zmmword ptr [rcx + 0x1580]
140023c5a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023c60: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
140023c67: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
140023c6d: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140023c74: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023c7a: 62 f1 fd 48 10 51 59        	vmovupd	zmm2, zmmword ptr [rcx + 0x1640]
140023c81: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140023c87: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023c8d: 62 f1 fd 48 10 49 5a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1680]
140023c94: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023c9a: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
140023ca1: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023ca7: 62 f1 fd 48 10 69 5c        	vmovupd	zmm5, zmmword ptr [rcx + 0x1700]
140023cae: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140023cb4: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
140023cbb: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140023cc1: 62 f1 fd 48 10 51 5e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1780]
140023cc8: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023cce: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023cd4: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
140023cda: 62 f1 fd 48 10 41 5f        	vmovupd	zmm0, zmmword ptr [rcx + 0x17c0]
140023ce1: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140023ce8: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
140023cee: 48 83 fa 1f                 	cmp	rdx, 0x1f
140023cf2: 0f 87 48 fe ff ff           	ja	0x140023b40 <replay_seq2+0x40>
140023cf8: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
140023cfe: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140023d04: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
140023d0a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140023d11: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140023d15: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
140023d1b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023d1f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140023d24: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023d28: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
140023d2d: c5 f8 77                    	vzeroupper
140023d30: c3                          	ret

0000000140023d40 <replay_orig2>:
140023d40: 4c 89 c0                    	mov	rax, r8
140023d43: 4c 89 c2                    	mov	rdx, r8
140023d46: 48 c1 ea 03                 	shr	rdx, 0x3
140023d4a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140023d51: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140023d55: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140023d59: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
140023d5d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140023d61: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140023d6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023d75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023d80: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140023d87: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
140023d8e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140023d95: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
140023d9c: 62 e1 fd 48 10 51 57        	vmovupd	zmm18, zmmword ptr [rcx + 0x15c0]
140023da3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
140023daa: 62 f2 d5 48 a8 e9           	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140023db0: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
140023db7: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140023dbd: 62 f1 fd 48 10 41 44        	vmovupd	zmm0, zmmword ptr [rcx + 0x1100]
140023dc4: 62 f2 dd 48 a8 e2           	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
140023dca: 62 f1 fd 48 10 51 46        	vmovupd	zmm2, zmmword ptr [rcx + 0x1180]
140023dd1: 62 e2 f5 40 a8 cb           	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140023dd7: 62 f1 fd 48 10 59 47        	vmovupd	zmm3, zmmword ptr [rcx + 0x11c0]
140023dde: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023de4: 62 f1 fd 48 10 69 48        	vmovupd	zmm5, zmmword ptr [rcx + 0x1200]
140023deb: 62 f2 fd 48 a8 c4           	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140023df1: 62 b2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140023df7: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023dfd: 62 e1 fd 48 10 41 4d        	vmovupd	zmm16, zmmword ptr [rcx + 0x1340]
140023e04: 62 e1 fd 48 10 49 5b        	vmovupd	zmm17, zmmword ptr [rcx + 0x16c0]
140023e0b: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023e11: 62 f1 fd 48 10 41 49        	vmovupd	zmm0, zmmword ptr [rcx + 0x1240]
140023e18: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023e1e: 62 f1 fd 48 10 49 4a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1280]
140023e25: 62 e2 fd 40 a8 c0           	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140023e2b: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140023e32: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023e38: 62 f1 fd 48 10 51 4b        	vmovupd	zmm2, zmmword ptr [rcx + 0x12c0]
140023e3f: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023e45: 62 f1 fd 48 10 49 4f        	vmovupd	zmm1, zmmword ptr [rcx + 0x13c0]
140023e4c: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023e52: 62 f1 fd 48 10 59 4c        	vmovupd	zmm3, zmmword ptr [rcx + 0x1300]
140023e59: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023e5f: 62 f1 fd 48 10 51 50        	vmovupd	zmm2, zmmword ptr [rcx + 0x1400]
140023e66: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023e6c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140023e73: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023e79: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140023e80: 62 f2 d5 48 a8 e8           	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140023e86: 62 f1 fd 48 10 41 53        	vmovupd	zmm0, zmmword ptr [rcx + 0x14c0]
140023e8d: 62 b2 e5 48 a8 d8           	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140023e93: 62 e1 fd 48 10 41 5a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1680]
140023e9a: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023ea0: 62 f1 fd 48 10 49 54        	vmovupd	zmm1, zmmword ptr [rcx + 0x1500]
140023ea7: 62 e2 ed 40 a8 d0           	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
140023ead: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140023eb4: 62 f2 f5 48 a8 ca           	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140023eba: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
140023ec1: 62 a2 f5 40 a8 ca           	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140023ec7: 62 f2 fd 48 a8 c1           	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140023ecd: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140023ed4: 62 f2 ed 48 a8 d3           	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140023eda: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
140023ee1: 62 f2 e5 48 a8 dd           	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140023ee7: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140023eee: 62 e2 fd 40 a8 c3           	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140023ef4: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140023efb: 62 f2 d5 48 a8 ea           	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140023f01: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140023f08: 62 f2 f5 48 a8 cd           	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140023f0e: 62 b2 e5 48 a8 d9           	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140023f14: 62 f2 ed 48 a8 d0           	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
140023f1a: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140023f21: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140023f28: 62 b2 fd 48 a8 c0           	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
140023f2e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140023f32: 0f 87 48 fe ff ff           	ja	0x140023d80 <replay_orig2+0x40>
140023f38: 62 f1 fd 48 58 c2           	vaddpd	zmm0, zmm0, zmm2
140023f3e: 62 f1 e5 48 58 c9           	vaddpd	zmm1, zmm3, zmm1
140023f44: 62 f1 f5 48 58 c0           	vaddpd	zmm0, zmm1, zmm0
140023f4a: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
140023f51: c5 fd 58 c1                 	vaddpd	ymm0, ymm0, ymm1
140023f55: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
140023f5b: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023f5f: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
140023f64: c5 f9 58 c1                 	vaddpd	xmm0, xmm0, xmm1
140023f68: c4 e1 fb 2c c0              	vcvttsd2si	rax, xmm0
140023f6d: c5 f8 77                    	vzeroupper
140023f70: c3                          	ret

0000000140023f80 <loadplay_orig>:
140023f80: 4c 89 c0                    	mov	rax, r8
140023f83: 4c 89 c2                    	mov	rdx, r8
140023f86: 48 c1 ea 03                 	shr	rdx, 0x3
140023f8a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140023f91: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140023f95: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140023f99: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
140023f9d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140023fa1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140023faa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023fb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140023fc0: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140023fc7: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
140023fce: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140023fd5: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
140023fdc: 62 e1 fd 48 10 51 57        	vmovupd	zmm18, zmmword ptr [rcx + 0x15c0]
140023fe3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
140023fea: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
140023ff1: 62 f1 fd 48 10 41 44        	vmovupd	zmm0, zmmword ptr [rcx + 0x1100]
140023ff8: 62 f1 fd 48 10 51 46        	vmovupd	zmm2, zmmword ptr [rcx + 0x1180]
140023fff: 62 f1 fd 48 10 59 47        	vmovupd	zmm3, zmmword ptr [rcx + 0x11c0]
140024006: 62 f1 fd 48 10 69 48        	vmovupd	zmm5, zmmword ptr [rcx + 0x1200]
14002400d: 62 e1 fd 48 10 41 4d        	vmovupd	zmm16, zmmword ptr [rcx + 0x1340]
140024014: 62 e1 fd 48 10 49 5b        	vmovupd	zmm17, zmmword ptr [rcx + 0x16c0]
14002401b: 62 f1 fd 48 10 41 49        	vmovupd	zmm0, zmmword ptr [rcx + 0x1240]
140024022: 62 f1 fd 48 10 49 4a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1280]
140024029: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140024030: 62 f1 fd 48 10 51 4b        	vmovupd	zmm2, zmmword ptr [rcx + 0x12c0]
140024037: 62 f1 fd 48 10 49 4f        	vmovupd	zmm1, zmmword ptr [rcx + 0x13c0]
14002403e: 62 f1 fd 48 10 59 4c        	vmovupd	zmm3, zmmword ptr [rcx + 0x1300]
140024045: 62 f1 fd 48 10 51 50        	vmovupd	zmm2, zmmword ptr [rcx + 0x1400]
14002404c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140024053: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
14002405a: 62 f1 fd 48 10 41 53        	vmovupd	zmm0, zmmword ptr [rcx + 0x14c0]
140024061: 62 e1 fd 48 10 41 5a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1680]
140024068: 62 f1 fd 48 10 49 54        	vmovupd	zmm1, zmmword ptr [rcx + 0x1500]
14002406f: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140024076: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
14002407d: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140024084: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
14002408b: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140024092: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140024099: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
1400240a0: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
1400240a7: 48 81 c1 00 08 00 00        	add	rcx, 0x800
1400240ae: 48 83 fa 1f                 	cmp	rdx, 0x1f
1400240b2: 0f 87 08 ff ff ff           	ja	0x140023fc0 <loadplay_orig+0x40>
1400240b8: c5 f8 77                    	vzeroupper
1400240bb: c3                          	ret

00000001400240c0 <loadplay_seq>:
1400240c0: 4c 89 c0                    	mov	rax, r8
1400240c3: 4c 89 c2                    	mov	rdx, r8
1400240c6: 48 c1 ea 03                 	shr	rdx, 0x3
1400240ca: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
1400240d1: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
1400240d5: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
1400240d9: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
1400240dd: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
1400240e1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400240ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400240f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024100: 62 f1 fd 48 10 69 40        	vmovupd	zmm5, zmmword ptr [rcx + 0x1000]
140024107: 62 e1 fd 48 10 41 41        	vmovupd	zmm16, zmmword ptr [rcx + 0x1040]
14002410e: 62 f1 fd 48 10 61 42        	vmovupd	zmm4, zmmword ptr [rcx + 0x1080]
140024115: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002411c: 62 e1 fd 48 10 51 44        	vmovupd	zmm18, zmmword ptr [rcx + 0x1100]
140024123: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002412a: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
140024131: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140024138: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
14002413f: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
140024146: 62 f1 fd 48 10 69 49        	vmovupd	zmm5, zmmword ptr [rcx + 0x1240]
14002414d: 62 e1 fd 48 10 41 4a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1280]
140024154: 62 e1 fd 48 10 49 4b        	vmovupd	zmm17, zmmword ptr [rcx + 0x12c0]
14002415b: 62 f1 fd 48 10 41 4c        	vmovupd	zmm0, zmmword ptr [rcx + 0x1300]
140024162: 62 f1 fd 48 10 49 4d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1340]
140024169: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140024170: 62 f1 fd 48 10 51 4f        	vmovupd	zmm2, zmmword ptr [rcx + 0x13c0]
140024177: 62 f1 fd 48 10 49 50        	vmovupd	zmm1, zmmword ptr [rcx + 0x1400]
14002417e: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140024185: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
14002418c: 62 f1 fd 48 10 69 53        	vmovupd	zmm5, zmmword ptr [rcx + 0x14c0]
140024193: 62 f1 fd 48 10 59 54        	vmovupd	zmm3, zmmword ptr [rcx + 0x1500]
14002419a: 62 f1 fd 48 10 41 55        	vmovupd	zmm0, zmmword ptr [rcx + 0x1540]
1400241a1: 62 e1 fd 48 10 41 56        	vmovupd	zmm16, zmmword ptr [rcx + 0x1580]
1400241a8: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
1400241af: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
1400241b6: 62 f1 fd 48 10 51 59        	vmovupd	zmm2, zmmword ptr [rcx + 0x1640]
1400241bd: 62 f1 fd 48 10 49 5a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1680]
1400241c4: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
1400241cb: 62 f1 fd 48 10 69 5c        	vmovupd	zmm5, zmmword ptr [rcx + 0x1700]
1400241d2: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
1400241d9: 62 f1 fd 48 10 51 5e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1780]
1400241e0: 62 f1 fd 48 10 41 5f        	vmovupd	zmm0, zmmword ptr [rcx + 0x17c0]
1400241e7: 48 81 c1 00 08 00 00        	add	rcx, 0x800
1400241ee: 48 83 fa 1f                 	cmp	rdx, 0x1f
1400241f2: 0f 87 08 ff ff ff           	ja	0x140024100 <loadplay_seq+0x40>
1400241f8: c5 f8 77                    	vzeroupper
1400241fb: c3                          	ret

0000000140024200 <loadplay_w4>:
140024200: 4c 89 c0                    	mov	rax, r8
140024203: 4c 89 c2                    	mov	rdx, r8
140024206: 48 c1 ea 03                 	shr	rdx, 0x3
14002420a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140024211: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140024215: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140024219: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002421d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140024221: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14002422a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024235: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024240: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140024247: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002424e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140024255: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002425c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
140024263: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002426a: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
140024271: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140024278: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
14002427f: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
140024286: 62 f1 fd 48 10 69 49        	vmovupd	zmm5, zmmword ptr [rcx + 0x1240]
14002428d: 62 e1 fd 48 10 41 4a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1280]
140024294: 62 e1 fd 48 10 49 4b        	vmovupd	zmm17, zmmword ptr [rcx + 0x12c0]
14002429b: 62 f1 fd 48 10 41 4d        	vmovupd	zmm0, zmmword ptr [rcx + 0x1340]
1400242a2: 62 f1 fd 48 10 49 4e        	vmovupd	zmm1, zmmword ptr [rcx + 0x1380]
1400242a9: 62 f1 fd 48 10 41 4f        	vmovupd	zmm0, zmmword ptr [rcx + 0x13c0]
1400242b0: 62 f1 fd 48 10 51 4c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1300]
1400242b7: 62 f1 fd 48 10 49 50        	vmovupd	zmm1, zmmword ptr [rcx + 0x1400]
1400242be: 62 f1 fd 48 10 59 52        	vmovupd	zmm3, zmmword ptr [rcx + 0x1480]
1400242c5: 62 f1 fd 48 10 51 51        	vmovupd	zmm2, zmmword ptr [rcx + 0x1440]
1400242cc: 62 f1 fd 48 10 69 53        	vmovupd	zmm5, zmmword ptr [rcx + 0x14c0]
1400242d3: 62 f1 fd 48 10 59 57        	vmovupd	zmm3, zmmword ptr [rcx + 0x15c0]
1400242da: 62 f1 fd 48 10 41 54        	vmovupd	zmm0, zmmword ptr [rcx + 0x1500]
1400242e1: 62 e1 fd 48 10 41 55        	vmovupd	zmm16, zmmword ptr [rcx + 0x1540]
1400242e8: 62 f1 fd 48 10 49 56        	vmovupd	zmm1, zmmword ptr [rcx + 0x1580]
1400242ef: 62 f1 fd 48 10 41 5b        	vmovupd	zmm0, zmmword ptr [rcx + 0x16c0]
1400242f6: 62 f1 fd 48 10 51 5a        	vmovupd	zmm2, zmmword ptr [rcx + 0x1680]
1400242fd: 62 f1 fd 48 10 49 58        	vmovupd	zmm1, zmmword ptr [rcx + 0x1600]
140024304: 62 f1 fd 48 10 59 59        	vmovupd	zmm3, zmmword ptr [rcx + 0x1640]
14002430b: 62 f1 fd 48 10 69 5d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1740]
140024312: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140024319: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140024320: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140024327: 48 81 c1 00 08 00 00        	add	rcx, 0x800
14002432e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140024332: 0f 87 08 ff ff ff           	ja	0x140024240 <loadplay_w4+0x40>
140024338: c5 f8 77                    	vzeroupper
14002433b: c3                          	ret

0000000140024340 <loadplay_w8>:
140024340: 4c 89 c0                    	mov	rax, r8
140024343: 4c 89 c2                    	mov	rdx, r8
140024346: 48 c1 ea 03                 	shr	rdx, 0x3
14002434a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140024351: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140024355: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140024359: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002435d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140024361: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14002436a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024375: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024380: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140024387: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002438e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140024395: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002439c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
1400243a3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
1400243aa: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
1400243b1: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
1400243b8: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
1400243bf: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
1400243c6: 62 f1 fd 48 10 69 4d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1340]
1400243cd: 62 e1 fd 48 10 41 49        	vmovupd	zmm16, zmmword ptr [rcx + 0x1240]
1400243d4: 62 e1 fd 48 10 49 4a        	vmovupd	zmm17, zmmword ptr [rcx + 0x1280]
1400243db: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
1400243e2: 62 f1 fd 48 10 49 4b        	vmovupd	zmm1, zmmword ptr [rcx + 0x12c0]
1400243e9: 62 f1 fd 48 10 41 4f        	vmovupd	zmm0, zmmword ptr [rcx + 0x13c0]
1400243f0: 62 f1 fd 48 10 51 4c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1300]
1400243f7: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
1400243fe: 62 f1 fd 48 10 59 50        	vmovupd	zmm3, zmmword ptr [rcx + 0x1400]
140024405: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
14002440c: 62 f1 fd 48 10 69 51        	vmovupd	zmm5, zmmword ptr [rcx + 0x1440]
140024413: 62 f1 fd 48 10 59 53        	vmovupd	zmm3, zmmword ptr [rcx + 0x14c0]
14002441a: 62 f1 fd 48 10 41 54        	vmovupd	zmm0, zmmword ptr [rcx + 0x1500]
140024421: 62 e1 fd 48 10 41 55        	vmovupd	zmm16, zmmword ptr [rcx + 0x1540]
140024428: 62 f1 fd 48 10 49 56        	vmovupd	zmm1, zmmword ptr [rcx + 0x1580]
14002442f: 62 f1 fd 48 10 41 5b        	vmovupd	zmm0, zmmword ptr [rcx + 0x16c0]
140024436: 62 f1 fd 48 10 51 5a        	vmovupd	zmm2, zmmword ptr [rcx + 0x1680]
14002443d: 62 f1 fd 48 10 49 58        	vmovupd	zmm1, zmmword ptr [rcx + 0x1600]
140024444: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
14002444b: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140024452: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140024459: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140024460: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140024467: 48 81 c1 00 08 00 00        	add	rcx, 0x800
14002446e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140024472: 0f 87 08 ff ff ff           	ja	0x140024380 <loadplay_w8+0x40>
140024478: c5 f8 77                    	vzeroupper
14002447b: c3                          	ret

0000000140024480 <loadplay_w16>:
140024480: 4c 89 c0                    	mov	rax, r8
140024483: 4c 89 c2                    	mov	rdx, r8
140024486: 48 c1 ea 03                 	shr	rdx, 0x3
14002448a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140024491: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140024495: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140024499: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002449d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
1400244a1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400244aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400244b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400244c0: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
1400244c7: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
1400244ce: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
1400244d5: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
1400244dc: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
1400244e3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
1400244ea: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
1400244f1: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
1400244f8: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
1400244ff: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
140024506: 62 f1 fd 48 10 69 4d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1340]
14002450d: 62 e1 fd 48 10 41 49        	vmovupd	zmm16, zmmword ptr [rcx + 0x1240]
140024514: 62 e1 fd 48 10 49 4a        	vmovupd	zmm17, zmmword ptr [rcx + 0x1280]
14002451b: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140024522: 62 f1 fd 48 10 49 4b        	vmovupd	zmm1, zmmword ptr [rcx + 0x12c0]
140024529: 62 f1 fd 48 10 41 4f        	vmovupd	zmm0, zmmword ptr [rcx + 0x13c0]
140024530: 62 f1 fd 48 10 51 4c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1300]
140024537: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
14002453e: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
140024545: 62 f1 fd 48 10 51 50        	vmovupd	zmm2, zmmword ptr [rcx + 0x1400]
14002454c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140024553: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
14002455a: 62 f1 fd 48 10 41 53        	vmovupd	zmm0, zmmword ptr [rcx + 0x14c0]
140024561: 62 e1 fd 48 10 41 5a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1680]
140024568: 62 f1 fd 48 10 49 54        	vmovupd	zmm1, zmmword ptr [rcx + 0x1500]
14002456f: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140024576: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
14002457d: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140024584: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
14002458b: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140024592: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140024599: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
1400245a0: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
1400245a7: 48 81 c1 00 08 00 00        	add	rcx, 0x800
1400245ae: 48 83 fa 1f                 	cmp	rdx, 0x1f
1400245b2: 0f 87 08 ff ff ff           	ja	0x1400244c0 <loadplay_w16+0x40>
1400245b8: c5 f8 77                    	vzeroupper
1400245bb: c3                          	ret

00000001400245c0 <loadplay_outlier>:
1400245c0: 4c 89 c0                    	mov	rax, r8
1400245c3: 4c 89 c2                    	mov	rdx, r8
1400245c6: 48 c1 ea 03                 	shr	rdx, 0x3
1400245ca: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
1400245d1: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
1400245d5: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
1400245d9: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
1400245dd: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
1400245e1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400245ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400245f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024600: 62 f1 fd 48 10 69 40        	vmovupd	zmm5, zmmword ptr [rcx + 0x1000]
140024607: 62 e1 fd 48 10 41 41        	vmovupd	zmm16, zmmword ptr [rcx + 0x1040]
14002460e: 62 f1 fd 48 10 61 42        	vmovupd	zmm4, zmmword ptr [rcx + 0x1080]
140024615: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002461c: 62 e1 fd 48 10 51 57        	vmovupd	zmm18, zmmword ptr [rcx + 0x15c0]
140024623: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002462a: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
140024631: 62 f1 fd 48 10 41 45        	vmovupd	zmm0, zmmword ptr [rcx + 0x1140]
140024638: 62 f1 fd 48 10 51 46        	vmovupd	zmm2, zmmword ptr [rcx + 0x1180]
14002463f: 62 f1 fd 48 10 59 47        	vmovupd	zmm3, zmmword ptr [rcx + 0x11c0]
140024646: 62 f1 fd 48 10 69 48        	vmovupd	zmm5, zmmword ptr [rcx + 0x1200]
14002464d: 62 e1 fd 48 10 41 49        	vmovupd	zmm16, zmmword ptr [rcx + 0x1240]
140024654: 62 e1 fd 48 10 49 4a        	vmovupd	zmm17, zmmword ptr [rcx + 0x1280]
14002465b: 62 f1 fd 48 10 41 4b        	vmovupd	zmm0, zmmword ptr [rcx + 0x12c0]
140024662: 62 f1 fd 48 10 49 4c        	vmovupd	zmm1, zmmword ptr [rcx + 0x1300]
140024669: 62 f1 fd 48 10 41 4d        	vmovupd	zmm0, zmmword ptr [rcx + 0x1340]
140024670: 62 f1 fd 48 10 51 4e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1380]
140024677: 62 f1 fd 48 10 49 4f        	vmovupd	zmm1, zmmword ptr [rcx + 0x13c0]
14002467e: 62 f1 fd 48 10 59 50        	vmovupd	zmm3, zmmword ptr [rcx + 0x1400]
140024685: 62 f1 fd 48 10 51 51        	vmovupd	zmm2, zmmword ptr [rcx + 0x1440]
14002468c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140024693: 62 f1 fd 48 10 59 53        	vmovupd	zmm3, zmmword ptr [rcx + 0x14c0]
14002469a: 62 f1 fd 48 10 41 54        	vmovupd	zmm0, zmmword ptr [rcx + 0x1500]
1400246a1: 62 e1 fd 48 10 41 55        	vmovupd	zmm16, zmmword ptr [rcx + 0x1540]
1400246a8: 62 f1 fd 48 10 49 56        	vmovupd	zmm1, zmmword ptr [rcx + 0x1580]
1400246af: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
1400246b6: 62 f1 fd 48 10 51 59        	vmovupd	zmm2, zmmword ptr [rcx + 0x1640]
1400246bd: 62 f1 fd 48 10 49 5a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1680]
1400246c4: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
1400246cb: 62 f1 fd 48 10 69 5c        	vmovupd	zmm5, zmmword ptr [rcx + 0x1700]
1400246d2: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
1400246d9: 62 f1 fd 48 10 51 5e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1780]
1400246e0: 62 f1 fd 48 10 41 5f        	vmovupd	zmm0, zmmword ptr [rcx + 0x17c0]
1400246e7: 48 81 c1 00 08 00 00        	add	rcx, 0x800
1400246ee: 48 83 fa 1f                 	cmp	rdx, 0x1f
1400246f2: 0f 87 08 ff ff ff           	ja	0x140024600 <loadplay_outlier+0x40>
1400246f8: c5 f8 77                    	vzeroupper
1400246fb: c3                          	ret

0000000140024700 <loadplay_minus>:
140024700: 4c 89 c0                    	mov	rax, r8
140024703: 4c 89 c2                    	mov	rdx, r8
140024706: 48 c1 ea 03                 	shr	rdx, 0x3
14002470a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140024711: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140024715: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140024719: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002471d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140024721: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14002472a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024735: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024740: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
140024747: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
14002474e: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
140024755: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002475c: 62 e1 fd 48 10 51 45        	vmovupd	zmm18, zmmword ptr [rcx + 0x1140]
140024763: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
14002476a: 62 f1 fd 48 10 49 44        	vmovupd	zmm1, zmmword ptr [rcx + 0x1100]
140024771: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
140024778: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
14002477f: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
140024786: 62 f1 fd 48 10 69 4d        	vmovupd	zmm5, zmmword ptr [rcx + 0x1340]
14002478d: 62 e1 fd 48 10 41 5b        	vmovupd	zmm16, zmmword ptr [rcx + 0x16c0]
140024794: 62 e1 fd 48 10 49 49        	vmovupd	zmm17, zmmword ptr [rcx + 0x1240]
14002479b: 62 f1 fd 48 10 41 4a        	vmovupd	zmm0, zmmword ptr [rcx + 0x1280]
1400247a2: 62 f1 fd 48 10 49 4e        	vmovupd	zmm1, zmmword ptr [rcx + 0x1380]
1400247a9: 62 f1 fd 48 10 41 4b        	vmovupd	zmm0, zmmword ptr [rcx + 0x12c0]
1400247b0: 62 f1 fd 48 10 51 4f        	vmovupd	zmm2, zmmword ptr [rcx + 0x13c0]
1400247b7: 62 f1 fd 48 10 49 4c        	vmovupd	zmm1, zmmword ptr [rcx + 0x1300]
1400247be: 62 f1 fd 48 10 59 50        	vmovupd	zmm3, zmmword ptr [rcx + 0x1400]
1400247c5: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
1400247cc: 62 f1 fd 48 10 69 51        	vmovupd	zmm5, zmmword ptr [rcx + 0x1440]
1400247d3: 62 f1 fd 48 10 59 53        	vmovupd	zmm3, zmmword ptr [rcx + 0x14c0]
1400247da: 62 f1 fd 48 10 41 5a        	vmovupd	zmm0, zmmword ptr [rcx + 0x1680]
1400247e1: 62 e1 fd 48 10 41 54        	vmovupd	zmm16, zmmword ptr [rcx + 0x1500]
1400247e8: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
1400247ef: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
1400247f6: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
1400247fd: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140024804: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
14002480b: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140024812: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140024819: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140024820: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140024827: 48 81 c1 00 08 00 00        	add	rcx, 0x800
14002482e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140024832: 0f 87 08 ff ff ff           	ja	0x140024740 <loadplay_minus+0x40>
140024838: c5 f8 77                    	vzeroupper
14002483b: c3                          	ret

0000000140024840 <loadplay_seq2>:
140024840: 4c 89 c0                    	mov	rax, r8
140024843: 4c 89 c2                    	mov	rdx, r8
140024846: 48 c1 ea 03                 	shr	rdx, 0x3
14002484a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140024851: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140024855: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140024859: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002485d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
140024861: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14002486a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024875: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140024880: 62 f1 fd 48 10 69 40        	vmovupd	zmm5, zmmword ptr [rcx + 0x1000]
140024887: 62 e1 fd 48 10 41 41        	vmovupd	zmm16, zmmword ptr [rcx + 0x1040]
14002488e: 62 f1 fd 48 10 61 42        	vmovupd	zmm4, zmmword ptr [rcx + 0x1080]
140024895: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
14002489c: 62 e1 fd 48 10 51 44        	vmovupd	zmm18, zmmword ptr [rcx + 0x1100]
1400248a3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
1400248aa: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
1400248b1: 62 f1 fd 48 10 41 46        	vmovupd	zmm0, zmmword ptr [rcx + 0x1180]
1400248b8: 62 f1 fd 48 10 51 47        	vmovupd	zmm2, zmmword ptr [rcx + 0x11c0]
1400248bf: 62 f1 fd 48 10 59 48        	vmovupd	zmm3, zmmword ptr [rcx + 0x1200]
1400248c6: 62 f1 fd 48 10 69 49        	vmovupd	zmm5, zmmword ptr [rcx + 0x1240]
1400248cd: 62 e1 fd 48 10 41 4a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1280]
1400248d4: 62 e1 fd 48 10 49 4b        	vmovupd	zmm17, zmmword ptr [rcx + 0x12c0]
1400248db: 62 f1 fd 48 10 41 4c        	vmovupd	zmm0, zmmword ptr [rcx + 0x1300]
1400248e2: 62 f1 fd 48 10 49 4d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1340]
1400248e9: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
1400248f0: 62 f1 fd 48 10 51 4f        	vmovupd	zmm2, zmmword ptr [rcx + 0x13c0]
1400248f7: 62 f1 fd 48 10 49 50        	vmovupd	zmm1, zmmword ptr [rcx + 0x1400]
1400248fe: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140024905: 62 f1 fd 48 10 51 52        	vmovupd	zmm2, zmmword ptr [rcx + 0x1480]
14002490c: 62 f1 fd 48 10 69 53        	vmovupd	zmm5, zmmword ptr [rcx + 0x14c0]
140024913: 62 f1 fd 48 10 59 54        	vmovupd	zmm3, zmmword ptr [rcx + 0x1500]
14002491a: 62 f1 fd 48 10 41 55        	vmovupd	zmm0, zmmword ptr [rcx + 0x1540]
140024921: 62 e1 fd 48 10 41 56        	vmovupd	zmm16, zmmword ptr [rcx + 0x1580]
140024928: 62 f1 fd 48 10 49 57        	vmovupd	zmm1, zmmword ptr [rcx + 0x15c0]
14002492f: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140024936: 62 f1 fd 48 10 51 59        	vmovupd	zmm2, zmmword ptr [rcx + 0x1640]
14002493d: 62 f1 fd 48 10 49 5a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1680]
140024944: 62 f1 fd 48 10 59 5b        	vmovupd	zmm3, zmmword ptr [rcx + 0x16c0]
14002494b: 62 f1 fd 48 10 69 5c        	vmovupd	zmm5, zmmword ptr [rcx + 0x1700]
140024952: 62 f1 fd 48 10 59 5d        	vmovupd	zmm3, zmmword ptr [rcx + 0x1740]
140024959: 62 f1 fd 48 10 51 5e        	vmovupd	zmm2, zmmword ptr [rcx + 0x1780]
140024960: 62 f1 fd 48 10 41 5f        	vmovupd	zmm0, zmmword ptr [rcx + 0x17c0]
140024967: 48 81 c1 00 08 00 00        	add	rcx, 0x800
14002496e: 48 83 fa 1f                 	cmp	rdx, 0x1f
140024972: 0f 87 08 ff ff ff           	ja	0x140024880 <loadplay_seq2+0x40>
140024978: c5 f8 77                    	vzeroupper
14002497b: c3                          	ret

0000000140024980 <loadplay_orig2>:
140024980: 4c 89 c0                    	mov	rax, r8
140024983: 4c 89 c2                    	mov	rdx, r8
140024986: 48 c1 ea 03                 	shr	rdx, 0x3
14002498a: 48 81 e9 00 10 00 00        	sub	rcx, 0x1000
140024991: c5 f9 57 c0                 	vxorpd	xmm0, xmm0, xmm0
140024995: c5 f1 57 c9                 	vxorpd	xmm1, xmm1, xmm1
140024999: c5 e9 57 d2                 	vxorpd	xmm2, xmm2, xmm2
14002499d: c5 e1 57 db                 	vxorpd	xmm3, xmm3, xmm3
1400249a1: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400249aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400249b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400249c0: 62 f1 fd 48 10 69 41        	vmovupd	zmm5, zmmword ptr [rcx + 0x1040]
1400249c7: 62 e1 fd 48 10 41 42        	vmovupd	zmm16, zmmword ptr [rcx + 0x1080]
1400249ce: 62 f1 fd 48 10 61 40        	vmovupd	zmm4, zmmword ptr [rcx + 0x1000]
1400249d5: 62 e1 fd 48 10 49 43        	vmovupd	zmm17, zmmword ptr [rcx + 0x10c0]
1400249dc: 62 e1 fd 48 10 51 57        	vmovupd	zmm18, zmmword ptr [rcx + 0x15c0]
1400249e3: 48 81 c2 00 ff ff ff        	add	rdx, -0x100
1400249ea: 62 f1 fd 48 10 49 45        	vmovupd	zmm1, zmmword ptr [rcx + 0x1140]
1400249f1: 62 f1 fd 48 10 41 44        	vmovupd	zmm0, zmmword ptr [rcx + 0x1100]
1400249f8: 62 f1 fd 48 10 51 46        	vmovupd	zmm2, zmmword ptr [rcx + 0x1180]
1400249ff: 62 f1 fd 48 10 59 47        	vmovupd	zmm3, zmmword ptr [rcx + 0x11c0]
140024a06: 62 f1 fd 48 10 69 48        	vmovupd	zmm5, zmmword ptr [rcx + 0x1200]
140024a0d: 62 e1 fd 48 10 41 4d        	vmovupd	zmm16, zmmword ptr [rcx + 0x1340]
140024a14: 62 e1 fd 48 10 49 5b        	vmovupd	zmm17, zmmword ptr [rcx + 0x16c0]
140024a1b: 62 f1 fd 48 10 41 49        	vmovupd	zmm0, zmmword ptr [rcx + 0x1240]
140024a22: 62 f1 fd 48 10 49 4a        	vmovupd	zmm1, zmmword ptr [rcx + 0x1280]
140024a29: 62 f1 fd 48 10 41 4e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1380]
140024a30: 62 f1 fd 48 10 51 4b        	vmovupd	zmm2, zmmword ptr [rcx + 0x12c0]
140024a37: 62 f1 fd 48 10 49 4f        	vmovupd	zmm1, zmmword ptr [rcx + 0x13c0]
140024a3e: 62 f1 fd 48 10 59 4c        	vmovupd	zmm3, zmmword ptr [rcx + 0x1300]
140024a45: 62 f1 fd 48 10 51 50        	vmovupd	zmm2, zmmword ptr [rcx + 0x1400]
140024a4c: 62 f1 fd 48 10 69 52        	vmovupd	zmm5, zmmword ptr [rcx + 0x1480]
140024a53: 62 f1 fd 48 10 59 51        	vmovupd	zmm3, zmmword ptr [rcx + 0x1440]
140024a5a: 62 f1 fd 48 10 41 53        	vmovupd	zmm0, zmmword ptr [rcx + 0x14c0]
140024a61: 62 e1 fd 48 10 41 5a        	vmovupd	zmm16, zmmword ptr [rcx + 0x1680]
140024a68: 62 f1 fd 48 10 49 54        	vmovupd	zmm1, zmmword ptr [rcx + 0x1500]
140024a6f: 62 f1 fd 48 10 41 58        	vmovupd	zmm0, zmmword ptr [rcx + 0x1600]
140024a76: 62 f1 fd 48 10 51 55        	vmovupd	zmm2, zmmword ptr [rcx + 0x1540]
140024a7d: 62 f1 fd 48 10 49 5d        	vmovupd	zmm1, zmmword ptr [rcx + 0x1740]
140024a84: 62 f1 fd 48 10 59 56        	vmovupd	zmm3, zmmword ptr [rcx + 0x1580]
140024a8b: 62 f1 fd 48 10 69 59        	vmovupd	zmm5, zmmword ptr [rcx + 0x1640]
140024a92: 62 f1 fd 48 10 59 5f        	vmovupd	zmm3, zmmword ptr [rcx + 0x17c0]
140024a99: 62 f1 fd 48 10 51 5c        	vmovupd	zmm2, zmmword ptr [rcx + 0x1700]
140024aa0: 62 f1 fd 48 10 41 5e        	vmovupd	zmm0, zmmword ptr [rcx + 0x1780]
140024aa7: 48 81 c1 00 08 00 00        	add	rcx, 0x800
140024aae: 48 83 fa 1f                 	cmp	rdx, 0x1f
140024ab2: 0f 87 08 ff ff ff           	ja	0x1400249c0 <loadplay_orig2+0x40>
140024ab8: c5 f8 77                    	vzeroupper
140024abb: c3                          	ret

00000001400258c0 <link_free_0_0>:
1400258c0: 49 89 d2                    	mov	r10, rdx
1400258c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400258c9: 31 c0                       	xor	eax, eax
1400258cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400258d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400258df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400258ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400258f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025900: 49 89 d3                    	mov	r11, rdx
140025903: 4c 85 c8                    	test	rax, r9
140025906: 4d 0f 44 da                 	cmove	r11, r10
14002590a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002590f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025916: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002591c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025924: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002592d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025935: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002593e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025946: 48 05 00 01 00 00           	add	rax, 0x100
14002594c: 4c 39 c0                    	cmp	rax, r8
14002594f: 72 af                       	jb	0x140025900 <link_free_0_0+0x40>
140025951: c5 f8 77                    	vzeroupper
140025954: c3                          	ret

0000000140025980 <link_linked_0_0>:
140025980: 49 89 d2                    	mov	r10, rdx
140025983: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025989: 31 c0                       	xor	eax, eax
14002598b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025994: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002599f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400259aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400259b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400259c0: 49 89 d3                    	mov	r11, rdx
1400259c3: 4c 85 c8                    	test	rax, r9
1400259c6: 4d 0f 44 da                 	cmove	r11, r10
1400259ca: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
1400259cf: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400259d6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400259dc: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400259e4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400259ed: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400259f5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400259fe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025a06: 48 05 00 01 00 00           	add	rax, 0x100
140025a0c: 4c 39 c0                    	cmp	rax, r8
140025a0f: 72 af                       	jb	0x1400259c0 <link_linked_0_0+0x40>
140025a11: c5 f8 77                    	vzeroupper
140025a14: c3                          	ret

0000000140025a40 <link_free_1_0>:
140025a40: 49 89 d2                    	mov	r10, rdx
140025a43: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025a49: 31 c0                       	xor	eax, eax
140025a4b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025a54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025a5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025a6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025a75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025a80: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025a85: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025a8c: 49 89 d3                    	mov	r11, rdx
140025a8f: 4c 85 c8                    	test	rax, r9
140025a92: 4d 0f 44 da                 	cmove	r11, r10
140025a96: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025a9c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025aa4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025aad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025ab5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140025abe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025ac6: 48 05 00 01 00 00           	add	rax, 0x100
140025acc: 4c 39 c0                    	cmp	rax, r8
140025acf: 72 af                       	jb	0x140025a80 <link_free_1_0+0x40>
140025ad1: c5 f8 77                    	vzeroupper
140025ad4: c3                          	ret

0000000140025b00 <link_linked_1_0>:
140025b00: 49 89 d2                    	mov	r10, rdx
140025b03: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025b09: 31 c0                       	xor	eax, eax
140025b0b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025b14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025b1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025b2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025b35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025b40: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025b45: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025b4c: 49 89 d3                    	mov	r11, rdx
140025b4f: 4c 85 c8                    	test	rax, r9
140025b52: 4d 0f 44 da                 	cmove	r11, r10
140025b56: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
140025b5c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025b64: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025b6d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025b75: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140025b7e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025b86: 48 05 00 01 00 00           	add	rax, 0x100
140025b8c: 4c 39 c0                    	cmp	rax, r8
140025b8f: 72 af                       	jb	0x140025b40 <link_linked_1_0+0x40>
140025b91: c5 f8 77                    	vzeroupper
140025b94: c3                          	ret

0000000140025bc0 <link_free_2_0>:
140025bc0: 49 89 d2                    	mov	r10, rdx
140025bc3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025bc9: 31 c0                       	xor	eax, eax
140025bcb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025bd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025bdf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025bea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025bf5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025c00: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025c05: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025c0c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025c12: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025c1a: 49 89 d3                    	mov	r11, rdx
140025c1d: 4c 85 c8                    	test	rax, r9
140025c20: 4d 0f 44 da                 	cmove	r11, r10
140025c24: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025c2d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025c35: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140025c3e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025c46: 48 05 00 01 00 00           	add	rax, 0x100
140025c4c: 4c 39 c0                    	cmp	rax, r8
140025c4f: 72 af                       	jb	0x140025c00 <link_free_2_0+0x40>
140025c51: c5 f8 77                    	vzeroupper
140025c54: c3                          	ret

0000000140025c80 <link_linked_2_0>:
140025c80: 49 89 d2                    	mov	r10, rdx
140025c83: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025c89: 31 c0                       	xor	eax, eax
140025c8b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025c94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025c9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025caa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025cb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025cc0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025cc5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025ccc: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025cd2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025cda: 49 89 d3                    	mov	r11, rdx
140025cdd: 4c 85 c8                    	test	rax, r9
140025ce0: 4d 0f 44 da                 	cmove	r11, r10
140025ce4: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
140025ced: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025cf5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140025cfe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025d06: 48 05 00 01 00 00           	add	rax, 0x100
140025d0c: 4c 39 c0                    	cmp	rax, r8
140025d0f: 72 af                       	jb	0x140025cc0 <link_linked_2_0+0x40>
140025d11: c5 f8 77                    	vzeroupper
140025d14: c3                          	ret

0000000140025d40 <link_free_3_0>:
140025d40: 49 89 d2                    	mov	r10, rdx
140025d43: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025d49: 31 c0                       	xor	eax, eax
140025d4b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025d54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025d5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025d6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025d75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025d80: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025d85: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025d8c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025d92: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025d9a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025da3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025dab: 49 89 d3                    	mov	r11, rdx
140025dae: 4c 85 c8                    	test	rax, r9
140025db1: 4d 0f 44 da                 	cmove	r11, r10
140025db5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140025dbe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025dc6: 48 05 00 01 00 00           	add	rax, 0x100
140025dcc: 4c 39 c0                    	cmp	rax, r8
140025dcf: 72 af                       	jb	0x140025d80 <link_free_3_0+0x40>
140025dd1: c5 f8 77                    	vzeroupper
140025dd4: c3                          	ret

0000000140025e00 <link_linked_3_0>:
140025e00: 49 89 d2                    	mov	r10, rdx
140025e03: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025e09: 31 c0                       	xor	eax, eax
140025e0b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025e14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025e1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025e2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025e35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025e40: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025e45: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025e4c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025e52: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025e5a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025e63: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025e6b: 49 89 d3                    	mov	r11, rdx
140025e6e: 4c 85 c8                    	test	rax, r9
140025e71: 4d 0f 44 da                 	cmove	r11, r10
140025e75: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
140025e7e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025e86: 48 05 00 01 00 00           	add	rax, 0x100
140025e8c: 4c 39 c0                    	cmp	rax, r8
140025e8f: 72 af                       	jb	0x140025e40 <link_linked_3_0+0x40>
140025e91: c5 f8 77                    	vzeroupper
140025e94: c3                          	ret

0000000140025ec0 <link_free_0_8>:
140025ec0: 49 89 d2                    	mov	r10, rdx
140025ec3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025ec9: 31 c0                       	xor	eax, eax
140025ecb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025ed4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025edf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025eea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025ef5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025f00: 90                          	nop
140025f01: 90                          	nop
140025f02: 90                          	nop
140025f03: 90                          	nop
140025f04: 90                          	nop
140025f05: 90                          	nop
140025f06: 90                          	nop
140025f07: 90                          	nop
140025f08: 49 89 d3                    	mov	r11, rdx
140025f0b: 4c 85 c8                    	test	rax, r9
140025f0e: 4d 0f 44 da                 	cmove	r11, r10
140025f12: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140025f17: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025f1e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025f24: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025f2c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025f35: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025f3d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140025f46: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140025f4e: 48 05 00 01 00 00           	add	rax, 0x100
140025f54: 4c 39 c0                    	cmp	rax, r8
140025f57: 72 af                       	jb	0x140025f08 <link_free_0_8+0x48>
140025f59: c5 f8 77                    	vzeroupper
140025f5c: c3                          	ret

0000000140025f80 <link_linked_0_8>:
140025f80: 49 89 d2                    	mov	r10, rdx
140025f83: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140025f89: 31 c0                       	xor	eax, eax
140025f8b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140025f94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025f9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025faa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025fb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140025fc0: 90                          	nop
140025fc1: 90                          	nop
140025fc2: 90                          	nop
140025fc3: 90                          	nop
140025fc4: 90                          	nop
140025fc5: 90                          	nop
140025fc6: 90                          	nop
140025fc7: 90                          	nop
140025fc8: 49 89 d3                    	mov	r11, rdx
140025fcb: 4c 85 c8                    	test	rax, r9
140025fce: 4d 0f 44 da                 	cmove	r11, r10
140025fd2: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
140025fd7: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140025fde: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140025fe4: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140025fec: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140025ff5: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140025ffd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026006: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002600e: 48 05 00 01 00 00           	add	rax, 0x100
140026014: 4c 39 c0                    	cmp	rax, r8
140026017: 72 af                       	jb	0x140025fc8 <link_linked_0_8+0x48>
140026019: c5 f8 77                    	vzeroupper
14002601c: c3                          	ret

0000000140026040 <link_free_1_8>:
140026040: 49 89 d2                    	mov	r10, rdx
140026043: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026049: 31 c0                       	xor	eax, eax
14002604b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026054: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002605f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002606a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026075: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026080: 90                          	nop
140026081: 90                          	nop
140026082: 90                          	nop
140026083: 90                          	nop
140026084: 90                          	nop
140026085: 90                          	nop
140026086: 90                          	nop
140026087: 90                          	nop
140026088: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002608d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026094: 49 89 d3                    	mov	r11, rdx
140026097: 4c 85 c8                    	test	rax, r9
14002609a: 4d 0f 44 da                 	cmove	r11, r10
14002609e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400260a4: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400260ac: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400260b5: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400260bd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400260c6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400260ce: 48 05 00 01 00 00           	add	rax, 0x100
1400260d4: 4c 39 c0                    	cmp	rax, r8
1400260d7: 72 af                       	jb	0x140026088 <link_free_1_8+0x48>
1400260d9: c5 f8 77                    	vzeroupper
1400260dc: c3                          	ret

0000000140026100 <link_linked_1_8>:
140026100: 49 89 d2                    	mov	r10, rdx
140026103: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026109: 31 c0                       	xor	eax, eax
14002610b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026114: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002611f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002612a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026135: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026140: 90                          	nop
140026141: 90                          	nop
140026142: 90                          	nop
140026143: 90                          	nop
140026144: 90                          	nop
140026145: 90                          	nop
140026146: 90                          	nop
140026147: 90                          	nop
140026148: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002614d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026154: 49 89 d3                    	mov	r11, rdx
140026157: 4c 85 c8                    	test	rax, r9
14002615a: 4d 0f 44 da                 	cmove	r11, r10
14002615e: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
140026164: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002616c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026175: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002617d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026186: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002618e: 48 05 00 01 00 00           	add	rax, 0x100
140026194: 4c 39 c0                    	cmp	rax, r8
140026197: 72 af                       	jb	0x140026148 <link_linked_1_8+0x48>
140026199: c5 f8 77                    	vzeroupper
14002619c: c3                          	ret

00000001400261c0 <link_free_2_8>:
1400261c0: 49 89 d2                    	mov	r10, rdx
1400261c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400261c9: 31 c0                       	xor	eax, eax
1400261cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400261d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400261df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400261ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400261f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026200: 90                          	nop
140026201: 90                          	nop
140026202: 90                          	nop
140026203: 90                          	nop
140026204: 90                          	nop
140026205: 90                          	nop
140026206: 90                          	nop
140026207: 90                          	nop
140026208: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002620d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026214: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002621a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026222: 49 89 d3                    	mov	r11, rdx
140026225: 4c 85 c8                    	test	rax, r9
140026228: 4d 0f 44 da                 	cmove	r11, r10
14002622c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026235: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002623d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026246: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002624e: 48 05 00 01 00 00           	add	rax, 0x100
140026254: 4c 39 c0                    	cmp	rax, r8
140026257: 72 af                       	jb	0x140026208 <link_free_2_8+0x48>
140026259: c5 f8 77                    	vzeroupper
14002625c: c3                          	ret

0000000140026280 <link_linked_2_8>:
140026280: 49 89 d2                    	mov	r10, rdx
140026283: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026289: 31 c0                       	xor	eax, eax
14002628b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026294: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002629f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400262aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400262b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400262c0: 90                          	nop
1400262c1: 90                          	nop
1400262c2: 90                          	nop
1400262c3: 90                          	nop
1400262c4: 90                          	nop
1400262c5: 90                          	nop
1400262c6: 90                          	nop
1400262c7: 90                          	nop
1400262c8: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
1400262cd: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400262d4: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400262da: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400262e2: 49 89 d3                    	mov	r11, rdx
1400262e5: 4c 85 c8                    	test	rax, r9
1400262e8: 4d 0f 44 da                 	cmove	r11, r10
1400262ec: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
1400262f5: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400262fd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026306: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002630e: 48 05 00 01 00 00           	add	rax, 0x100
140026314: 4c 39 c0                    	cmp	rax, r8
140026317: 72 af                       	jb	0x1400262c8 <link_linked_2_8+0x48>
140026319: c5 f8 77                    	vzeroupper
14002631c: c3                          	ret

0000000140026340 <link_free_3_8>:
140026340: 49 89 d2                    	mov	r10, rdx
140026343: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026349: 31 c0                       	xor	eax, eax
14002634b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026354: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002635f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002636a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026375: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026380: 90                          	nop
140026381: 90                          	nop
140026382: 90                          	nop
140026383: 90                          	nop
140026384: 90                          	nop
140026385: 90                          	nop
140026386: 90                          	nop
140026387: 90                          	nop
140026388: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002638d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026394: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002639a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400263a2: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400263ab: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400263b3: 49 89 d3                    	mov	r11, rdx
1400263b6: 4c 85 c8                    	test	rax, r9
1400263b9: 4d 0f 44 da                 	cmove	r11, r10
1400263bd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400263c6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400263ce: 48 05 00 01 00 00           	add	rax, 0x100
1400263d4: 4c 39 c0                    	cmp	rax, r8
1400263d7: 72 af                       	jb	0x140026388 <link_free_3_8+0x48>
1400263d9: c5 f8 77                    	vzeroupper
1400263dc: c3                          	ret

0000000140026400 <link_linked_3_8>:
140026400: 49 89 d2                    	mov	r10, rdx
140026403: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026409: 31 c0                       	xor	eax, eax
14002640b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026414: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002641f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002642a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026435: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026440: 90                          	nop
140026441: 90                          	nop
140026442: 90                          	nop
140026443: 90                          	nop
140026444: 90                          	nop
140026445: 90                          	nop
140026446: 90                          	nop
140026447: 90                          	nop
140026448: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002644d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026454: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002645a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026462: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002646b: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026473: 49 89 d3                    	mov	r11, rdx
140026476: 4c 85 c8                    	test	rax, r9
140026479: 4d 0f 44 da                 	cmove	r11, r10
14002647d: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
140026486: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002648e: 48 05 00 01 00 00           	add	rax, 0x100
140026494: 4c 39 c0                    	cmp	rax, r8
140026497: 72 af                       	jb	0x140026448 <link_linked_3_8+0x48>
140026499: c5 f8 77                    	vzeroupper
14002649c: c3                          	ret

00000001400264c0 <link_free_0_16>:
1400264c0: 49 89 d2                    	mov	r10, rdx
1400264c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400264c9: 31 c0                       	xor	eax, eax
1400264cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400264d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400264df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400264ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400264f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026500: 90                          	nop
140026501: 90                          	nop
140026502: 90                          	nop
140026503: 90                          	nop
140026504: 90                          	nop
140026505: 90                          	nop
140026506: 90                          	nop
140026507: 90                          	nop
140026508: 90                          	nop
140026509: 90                          	nop
14002650a: 90                          	nop
14002650b: 90                          	nop
14002650c: 90                          	nop
14002650d: 90                          	nop
14002650e: 90                          	nop
14002650f: 90                          	nop
140026510: 49 89 d3                    	mov	r11, rdx
140026513: 4c 85 c8                    	test	rax, r9
140026516: 4d 0f 44 da                 	cmove	r11, r10
14002651a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002651f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026526: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002652c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026534: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002653d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026545: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002654e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026556: 48 05 00 01 00 00           	add	rax, 0x100
14002655c: 4c 39 c0                    	cmp	rax, r8
14002655f: 72 af                       	jb	0x140026510 <link_free_0_16+0x50>
140026561: c5 f8 77                    	vzeroupper
140026564: c3                          	ret

0000000140026580 <link_linked_0_16>:
140026580: 49 89 d2                    	mov	r10, rdx
140026583: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026589: 31 c0                       	xor	eax, eax
14002658b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026594: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002659f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400265aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400265b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400265c0: 90                          	nop
1400265c1: 90                          	nop
1400265c2: 90                          	nop
1400265c3: 90                          	nop
1400265c4: 90                          	nop
1400265c5: 90                          	nop
1400265c6: 90                          	nop
1400265c7: 90                          	nop
1400265c8: 90                          	nop
1400265c9: 90                          	nop
1400265ca: 90                          	nop
1400265cb: 90                          	nop
1400265cc: 90                          	nop
1400265cd: 90                          	nop
1400265ce: 90                          	nop
1400265cf: 90                          	nop
1400265d0: 49 89 d3                    	mov	r11, rdx
1400265d3: 4c 85 c8                    	test	rax, r9
1400265d6: 4d 0f 44 da                 	cmove	r11, r10
1400265da: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
1400265df: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400265e6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400265ec: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400265f4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400265fd: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026605: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002660e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026616: 48 05 00 01 00 00           	add	rax, 0x100
14002661c: 4c 39 c0                    	cmp	rax, r8
14002661f: 72 af                       	jb	0x1400265d0 <link_linked_0_16+0x50>
140026621: c5 f8 77                    	vzeroupper
140026624: c3                          	ret

0000000140026640 <link_free_1_16>:
140026640: 49 89 d2                    	mov	r10, rdx
140026643: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026649: 31 c0                       	xor	eax, eax
14002664b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026654: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002665f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002666a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026675: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026680: 90                          	nop
140026681: 90                          	nop
140026682: 90                          	nop
140026683: 90                          	nop
140026684: 90                          	nop
140026685: 90                          	nop
140026686: 90                          	nop
140026687: 90                          	nop
140026688: 90                          	nop
140026689: 90                          	nop
14002668a: 90                          	nop
14002668b: 90                          	nop
14002668c: 90                          	nop
14002668d: 90                          	nop
14002668e: 90                          	nop
14002668f: 90                          	nop
140026690: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026695: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002669c: 49 89 d3                    	mov	r11, rdx
14002669f: 4c 85 c8                    	test	rax, r9
1400266a2: 4d 0f 44 da                 	cmove	r11, r10
1400266a6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400266ac: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400266b4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400266bd: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400266c5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400266ce: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400266d6: 48 05 00 01 00 00           	add	rax, 0x100
1400266dc: 4c 39 c0                    	cmp	rax, r8
1400266df: 72 af                       	jb	0x140026690 <link_free_1_16+0x50>
1400266e1: c5 f8 77                    	vzeroupper
1400266e4: c3                          	ret

0000000140026700 <link_linked_1_16>:
140026700: 49 89 d2                    	mov	r10, rdx
140026703: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026709: 31 c0                       	xor	eax, eax
14002670b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026714: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002671f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002672a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026735: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026740: 90                          	nop
140026741: 90                          	nop
140026742: 90                          	nop
140026743: 90                          	nop
140026744: 90                          	nop
140026745: 90                          	nop
140026746: 90                          	nop
140026747: 90                          	nop
140026748: 90                          	nop
140026749: 90                          	nop
14002674a: 90                          	nop
14002674b: 90                          	nop
14002674c: 90                          	nop
14002674d: 90                          	nop
14002674e: 90                          	nop
14002674f: 90                          	nop
140026750: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026755: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002675c: 49 89 d3                    	mov	r11, rdx
14002675f: 4c 85 c8                    	test	rax, r9
140026762: 4d 0f 44 da                 	cmove	r11, r10
140026766: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
14002676c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026774: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002677d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026785: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002678e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026796: 48 05 00 01 00 00           	add	rax, 0x100
14002679c: 4c 39 c0                    	cmp	rax, r8
14002679f: 72 af                       	jb	0x140026750 <link_linked_1_16+0x50>
1400267a1: c5 f8 77                    	vzeroupper
1400267a4: c3                          	ret

00000001400267c0 <link_free_2_16>:
1400267c0: 49 89 d2                    	mov	r10, rdx
1400267c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400267c9: 31 c0                       	xor	eax, eax
1400267cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400267d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400267df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400267ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400267f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026800: 90                          	nop
140026801: 90                          	nop
140026802: 90                          	nop
140026803: 90                          	nop
140026804: 90                          	nop
140026805: 90                          	nop
140026806: 90                          	nop
140026807: 90                          	nop
140026808: 90                          	nop
140026809: 90                          	nop
14002680a: 90                          	nop
14002680b: 90                          	nop
14002680c: 90                          	nop
14002680d: 90                          	nop
14002680e: 90                          	nop
14002680f: 90                          	nop
140026810: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026815: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002681c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026822: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002682a: 49 89 d3                    	mov	r11, rdx
14002682d: 4c 85 c8                    	test	rax, r9
140026830: 4d 0f 44 da                 	cmove	r11, r10
140026834: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002683d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026845: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002684e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026856: 48 05 00 01 00 00           	add	rax, 0x100
14002685c: 4c 39 c0                    	cmp	rax, r8
14002685f: 72 af                       	jb	0x140026810 <link_free_2_16+0x50>
140026861: c5 f8 77                    	vzeroupper
140026864: c3                          	ret

0000000140026880 <link_linked_2_16>:
140026880: 49 89 d2                    	mov	r10, rdx
140026883: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026889: 31 c0                       	xor	eax, eax
14002688b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026894: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002689f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400268aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400268b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400268c0: 90                          	nop
1400268c1: 90                          	nop
1400268c2: 90                          	nop
1400268c3: 90                          	nop
1400268c4: 90                          	nop
1400268c5: 90                          	nop
1400268c6: 90                          	nop
1400268c7: 90                          	nop
1400268c8: 90                          	nop
1400268c9: 90                          	nop
1400268ca: 90                          	nop
1400268cb: 90                          	nop
1400268cc: 90                          	nop
1400268cd: 90                          	nop
1400268ce: 90                          	nop
1400268cf: 90                          	nop
1400268d0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
1400268d5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400268dc: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400268e2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400268ea: 49 89 d3                    	mov	r11, rdx
1400268ed: 4c 85 c8                    	test	rax, r9
1400268f0: 4d 0f 44 da                 	cmove	r11, r10
1400268f4: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
1400268fd: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026905: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002690e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026916: 48 05 00 01 00 00           	add	rax, 0x100
14002691c: 4c 39 c0                    	cmp	rax, r8
14002691f: 72 af                       	jb	0x1400268d0 <link_linked_2_16+0x50>
140026921: c5 f8 77                    	vzeroupper
140026924: c3                          	ret

0000000140026940 <link_free_3_16>:
140026940: 49 89 d2                    	mov	r10, rdx
140026943: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026949: 31 c0                       	xor	eax, eax
14002694b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026954: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002695f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002696a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026975: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026980: 90                          	nop
140026981: 90                          	nop
140026982: 90                          	nop
140026983: 90                          	nop
140026984: 90                          	nop
140026985: 90                          	nop
140026986: 90                          	nop
140026987: 90                          	nop
140026988: 90                          	nop
140026989: 90                          	nop
14002698a: 90                          	nop
14002698b: 90                          	nop
14002698c: 90                          	nop
14002698d: 90                          	nop
14002698e: 90                          	nop
14002698f: 90                          	nop
140026990: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026995: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002699c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400269a2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400269aa: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400269b3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400269bb: 49 89 d3                    	mov	r11, rdx
1400269be: 4c 85 c8                    	test	rax, r9
1400269c1: 4d 0f 44 da                 	cmove	r11, r10
1400269c5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400269ce: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400269d6: 48 05 00 01 00 00           	add	rax, 0x100
1400269dc: 4c 39 c0                    	cmp	rax, r8
1400269df: 72 af                       	jb	0x140026990 <link_free_3_16+0x50>
1400269e1: c5 f8 77                    	vzeroupper
1400269e4: c3                          	ret

0000000140026a00 <link_linked_3_16>:
140026a00: 49 89 d2                    	mov	r10, rdx
140026a03: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026a09: 31 c0                       	xor	eax, eax
140026a0b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026a14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026a1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026a2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026a35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026a40: 90                          	nop
140026a41: 90                          	nop
140026a42: 90                          	nop
140026a43: 90                          	nop
140026a44: 90                          	nop
140026a45: 90                          	nop
140026a46: 90                          	nop
140026a47: 90                          	nop
140026a48: 90                          	nop
140026a49: 90                          	nop
140026a4a: 90                          	nop
140026a4b: 90                          	nop
140026a4c: 90                          	nop
140026a4d: 90                          	nop
140026a4e: 90                          	nop
140026a4f: 90                          	nop
140026a50: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026a55: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026a5c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026a62: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026a6a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026a73: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026a7b: 49 89 d3                    	mov	r11, rdx
140026a7e: 4c 85 c8                    	test	rax, r9
140026a81: 4d 0f 44 da                 	cmove	r11, r10
140026a85: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
140026a8e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026a96: 48 05 00 01 00 00           	add	rax, 0x100
140026a9c: 4c 39 c0                    	cmp	rax, r8
140026a9f: 72 af                       	jb	0x140026a50 <link_linked_3_16+0x50>
140026aa1: c5 f8 77                    	vzeroupper
140026aa4: c3                          	ret

0000000140026ac0 <link_free_0_24>:
140026ac0: 49 89 d2                    	mov	r10, rdx
140026ac3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026ac9: 31 c0                       	xor	eax, eax
140026acb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026ad4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026adf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026aea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026af5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026b00: 90                          	nop
140026b01: 90                          	nop
140026b02: 90                          	nop
140026b03: 90                          	nop
140026b04: 90                          	nop
140026b05: 90                          	nop
140026b06: 90                          	nop
140026b07: 90                          	nop
140026b08: 90                          	nop
140026b09: 90                          	nop
140026b0a: 90                          	nop
140026b0b: 90                          	nop
140026b0c: 90                          	nop
140026b0d: 90                          	nop
140026b0e: 90                          	nop
140026b0f: 90                          	nop
140026b10: 90                          	nop
140026b11: 90                          	nop
140026b12: 90                          	nop
140026b13: 90                          	nop
140026b14: 90                          	nop
140026b15: 90                          	nop
140026b16: 90                          	nop
140026b17: 90                          	nop
140026b18: 49 89 d3                    	mov	r11, rdx
140026b1b: 4c 85 c8                    	test	rax, r9
140026b1e: 4d 0f 44 da                 	cmove	r11, r10
140026b22: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026b27: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026b2e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026b34: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026b3c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026b45: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026b4d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026b56: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026b5e: 48 05 00 01 00 00           	add	rax, 0x100
140026b64: 4c 39 c0                    	cmp	rax, r8
140026b67: 72 af                       	jb	0x140026b18 <link_free_0_24+0x58>
140026b69: c5 f8 77                    	vzeroupper
140026b6c: c3                          	ret

0000000140026b80 <link_linked_0_24>:
140026b80: 49 89 d2                    	mov	r10, rdx
140026b83: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026b89: 31 c0                       	xor	eax, eax
140026b8b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026b94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026b9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026baa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026bb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026bc0: 90                          	nop
140026bc1: 90                          	nop
140026bc2: 90                          	nop
140026bc3: 90                          	nop
140026bc4: 90                          	nop
140026bc5: 90                          	nop
140026bc6: 90                          	nop
140026bc7: 90                          	nop
140026bc8: 90                          	nop
140026bc9: 90                          	nop
140026bca: 90                          	nop
140026bcb: 90                          	nop
140026bcc: 90                          	nop
140026bcd: 90                          	nop
140026bce: 90                          	nop
140026bcf: 90                          	nop
140026bd0: 90                          	nop
140026bd1: 90                          	nop
140026bd2: 90                          	nop
140026bd3: 90                          	nop
140026bd4: 90                          	nop
140026bd5: 90                          	nop
140026bd6: 90                          	nop
140026bd7: 90                          	nop
140026bd8: 49 89 d3                    	mov	r11, rdx
140026bdb: 4c 85 c8                    	test	rax, r9
140026bde: 4d 0f 44 da                 	cmove	r11, r10
140026be2: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
140026be7: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026bee: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026bf4: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026bfc: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026c05: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026c0d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026c16: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026c1e: 48 05 00 01 00 00           	add	rax, 0x100
140026c24: 4c 39 c0                    	cmp	rax, r8
140026c27: 72 af                       	jb	0x140026bd8 <link_linked_0_24+0x58>
140026c29: c5 f8 77                    	vzeroupper
140026c2c: c3                          	ret

0000000140026c40 <link_free_1_24>:
140026c40: 49 89 d2                    	mov	r10, rdx
140026c43: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026c49: 31 c0                       	xor	eax, eax
140026c4b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026c54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026c5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026c6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026c75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026c80: 90                          	nop
140026c81: 90                          	nop
140026c82: 90                          	nop
140026c83: 90                          	nop
140026c84: 90                          	nop
140026c85: 90                          	nop
140026c86: 90                          	nop
140026c87: 90                          	nop
140026c88: 90                          	nop
140026c89: 90                          	nop
140026c8a: 90                          	nop
140026c8b: 90                          	nop
140026c8c: 90                          	nop
140026c8d: 90                          	nop
140026c8e: 90                          	nop
140026c8f: 90                          	nop
140026c90: 90                          	nop
140026c91: 90                          	nop
140026c92: 90                          	nop
140026c93: 90                          	nop
140026c94: 90                          	nop
140026c95: 90                          	nop
140026c96: 90                          	nop
140026c97: 90                          	nop
140026c98: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026c9d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026ca4: 49 89 d3                    	mov	r11, rdx
140026ca7: 4c 85 c8                    	test	rax, r9
140026caa: 4d 0f 44 da                 	cmove	r11, r10
140026cae: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026cb4: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026cbc: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026cc5: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026ccd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026cd6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026cde: 48 05 00 01 00 00           	add	rax, 0x100
140026ce4: 4c 39 c0                    	cmp	rax, r8
140026ce7: 72 af                       	jb	0x140026c98 <link_free_1_24+0x58>
140026ce9: c5 f8 77                    	vzeroupper
140026cec: c3                          	ret

0000000140026d00 <link_linked_1_24>:
140026d00: 49 89 d2                    	mov	r10, rdx
140026d03: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026d09: 31 c0                       	xor	eax, eax
140026d0b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026d14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026d1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026d2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026d35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026d40: 90                          	nop
140026d41: 90                          	nop
140026d42: 90                          	nop
140026d43: 90                          	nop
140026d44: 90                          	nop
140026d45: 90                          	nop
140026d46: 90                          	nop
140026d47: 90                          	nop
140026d48: 90                          	nop
140026d49: 90                          	nop
140026d4a: 90                          	nop
140026d4b: 90                          	nop
140026d4c: 90                          	nop
140026d4d: 90                          	nop
140026d4e: 90                          	nop
140026d4f: 90                          	nop
140026d50: 90                          	nop
140026d51: 90                          	nop
140026d52: 90                          	nop
140026d53: 90                          	nop
140026d54: 90                          	nop
140026d55: 90                          	nop
140026d56: 90                          	nop
140026d57: 90                          	nop
140026d58: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026d5d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026d64: 49 89 d3                    	mov	r11, rdx
140026d67: 4c 85 c8                    	test	rax, r9
140026d6a: 4d 0f 44 da                 	cmove	r11, r10
140026d6e: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
140026d74: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026d7c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026d85: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026d8d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026d96: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026d9e: 48 05 00 01 00 00           	add	rax, 0x100
140026da4: 4c 39 c0                    	cmp	rax, r8
140026da7: 72 af                       	jb	0x140026d58 <link_linked_1_24+0x58>
140026da9: c5 f8 77                    	vzeroupper
140026dac: c3                          	ret

0000000140026dc0 <link_free_2_24>:
140026dc0: 49 89 d2                    	mov	r10, rdx
140026dc3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026dc9: 31 c0                       	xor	eax, eax
140026dcb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026dd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026ddf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026dea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026df5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026e00: 90                          	nop
140026e01: 90                          	nop
140026e02: 90                          	nop
140026e03: 90                          	nop
140026e04: 90                          	nop
140026e05: 90                          	nop
140026e06: 90                          	nop
140026e07: 90                          	nop
140026e08: 90                          	nop
140026e09: 90                          	nop
140026e0a: 90                          	nop
140026e0b: 90                          	nop
140026e0c: 90                          	nop
140026e0d: 90                          	nop
140026e0e: 90                          	nop
140026e0f: 90                          	nop
140026e10: 90                          	nop
140026e11: 90                          	nop
140026e12: 90                          	nop
140026e13: 90                          	nop
140026e14: 90                          	nop
140026e15: 90                          	nop
140026e16: 90                          	nop
140026e17: 90                          	nop
140026e18: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026e1d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026e24: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026e2a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026e32: 49 89 d3                    	mov	r11, rdx
140026e35: 4c 85 c8                    	test	rax, r9
140026e38: 4d 0f 44 da                 	cmove	r11, r10
140026e3c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026e45: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026e4d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026e56: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026e5e: 48 05 00 01 00 00           	add	rax, 0x100
140026e64: 4c 39 c0                    	cmp	rax, r8
140026e67: 72 af                       	jb	0x140026e18 <link_free_2_24+0x58>
140026e69: c5 f8 77                    	vzeroupper
140026e6c: c3                          	ret

0000000140026e80 <link_linked_2_24>:
140026e80: 49 89 d2                    	mov	r10, rdx
140026e83: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026e89: 31 c0                       	xor	eax, eax
140026e8b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026e94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026e9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026eaa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026eb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026ec0: 90                          	nop
140026ec1: 90                          	nop
140026ec2: 90                          	nop
140026ec3: 90                          	nop
140026ec4: 90                          	nop
140026ec5: 90                          	nop
140026ec6: 90                          	nop
140026ec7: 90                          	nop
140026ec8: 90                          	nop
140026ec9: 90                          	nop
140026eca: 90                          	nop
140026ecb: 90                          	nop
140026ecc: 90                          	nop
140026ecd: 90                          	nop
140026ece: 90                          	nop
140026ecf: 90                          	nop
140026ed0: 90                          	nop
140026ed1: 90                          	nop
140026ed2: 90                          	nop
140026ed3: 90                          	nop
140026ed4: 90                          	nop
140026ed5: 90                          	nop
140026ed6: 90                          	nop
140026ed7: 90                          	nop
140026ed8: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026edd: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026ee4: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026eea: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026ef2: 49 89 d3                    	mov	r11, rdx
140026ef5: 4c 85 c8                    	test	rax, r9
140026ef8: 4d 0f 44 da                 	cmove	r11, r10
140026efc: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
140026f05: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026f0d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026f16: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026f1e: 48 05 00 01 00 00           	add	rax, 0x100
140026f24: 4c 39 c0                    	cmp	rax, r8
140026f27: 72 af                       	jb	0x140026ed8 <link_linked_2_24+0x58>
140026f29: c5 f8 77                    	vzeroupper
140026f2c: c3                          	ret

0000000140026f40 <link_free_3_24>:
140026f40: 49 89 d2                    	mov	r10, rdx
140026f43: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140026f49: 31 c0                       	xor	eax, eax
140026f4b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140026f54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026f5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026f6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026f75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140026f80: 90                          	nop
140026f81: 90                          	nop
140026f82: 90                          	nop
140026f83: 90                          	nop
140026f84: 90                          	nop
140026f85: 90                          	nop
140026f86: 90                          	nop
140026f87: 90                          	nop
140026f88: 90                          	nop
140026f89: 90                          	nop
140026f8a: 90                          	nop
140026f8b: 90                          	nop
140026f8c: 90                          	nop
140026f8d: 90                          	nop
140026f8e: 90                          	nop
140026f8f: 90                          	nop
140026f90: 90                          	nop
140026f91: 90                          	nop
140026f92: 90                          	nop
140026f93: 90                          	nop
140026f94: 90                          	nop
140026f95: 90                          	nop
140026f96: 90                          	nop
140026f97: 90                          	nop
140026f98: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140026f9d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140026fa4: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140026faa: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140026fb2: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140026fbb: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140026fc3: 49 89 d3                    	mov	r11, rdx
140026fc6: 4c 85 c8                    	test	rax, r9
140026fc9: 4d 0f 44 da                 	cmove	r11, r10
140026fcd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140026fd6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140026fde: 48 05 00 01 00 00           	add	rax, 0x100
140026fe4: 4c 39 c0                    	cmp	rax, r8
140026fe7: 72 af                       	jb	0x140026f98 <link_free_3_24+0x58>
140026fe9: c5 f8 77                    	vzeroupper
140026fec: c3                          	ret

0000000140027000 <link_linked_3_24>:
140027000: 49 89 d2                    	mov	r10, rdx
140027003: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027009: 31 c0                       	xor	eax, eax
14002700b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002701f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002702a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027040: 90                          	nop
140027041: 90                          	nop
140027042: 90                          	nop
140027043: 90                          	nop
140027044: 90                          	nop
140027045: 90                          	nop
140027046: 90                          	nop
140027047: 90                          	nop
140027048: 90                          	nop
140027049: 90                          	nop
14002704a: 90                          	nop
14002704b: 90                          	nop
14002704c: 90                          	nop
14002704d: 90                          	nop
14002704e: 90                          	nop
14002704f: 90                          	nop
140027050: 90                          	nop
140027051: 90                          	nop
140027052: 90                          	nop
140027053: 90                          	nop
140027054: 90                          	nop
140027055: 90                          	nop
140027056: 90                          	nop
140027057: 90                          	nop
140027058: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002705d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027064: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002706a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027072: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002707b: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027083: 49 89 d3                    	mov	r11, rdx
140027086: 4c 85 c8                    	test	rax, r9
140027089: 4d 0f 44 da                 	cmove	r11, r10
14002708d: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
140027096: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002709e: 48 05 00 01 00 00           	add	rax, 0x100
1400270a4: 4c 39 c0                    	cmp	rax, r8
1400270a7: 72 af                       	jb	0x140027058 <link_linked_3_24+0x58>
1400270a9: c5 f8 77                    	vzeroupper
1400270ac: c3                          	ret

00000001400270c0 <link_free_0_32>:
1400270c0: 49 89 d2                    	mov	r10, rdx
1400270c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400270c9: 31 c0                       	xor	eax, eax
1400270cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400270d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400270df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400270ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400270f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027100: 90                          	nop
140027101: 90                          	nop
140027102: 90                          	nop
140027103: 90                          	nop
140027104: 90                          	nop
140027105: 90                          	nop
140027106: 90                          	nop
140027107: 90                          	nop
140027108: 90                          	nop
140027109: 90                          	nop
14002710a: 90                          	nop
14002710b: 90                          	nop
14002710c: 90                          	nop
14002710d: 90                          	nop
14002710e: 90                          	nop
14002710f: 90                          	nop
140027110: 90                          	nop
140027111: 90                          	nop
140027112: 90                          	nop
140027113: 90                          	nop
140027114: 90                          	nop
140027115: 90                          	nop
140027116: 90                          	nop
140027117: 90                          	nop
140027118: 90                          	nop
140027119: 90                          	nop
14002711a: 90                          	nop
14002711b: 90                          	nop
14002711c: 90                          	nop
14002711d: 90                          	nop
14002711e: 90                          	nop
14002711f: 90                          	nop
140027120: 49 89 d3                    	mov	r11, rdx
140027123: 4c 85 c8                    	test	rax, r9
140027126: 4d 0f 44 da                 	cmove	r11, r10
14002712a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002712f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027136: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002713c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027144: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002714d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027155: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002715e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027166: 48 05 00 01 00 00           	add	rax, 0x100
14002716c: 4c 39 c0                    	cmp	rax, r8
14002716f: 72 af                       	jb	0x140027120 <link_free_0_32+0x60>
140027171: c5 f8 77                    	vzeroupper
140027174: c3                          	ret

0000000140027180 <link_linked_0_32>:
140027180: 49 89 d2                    	mov	r10, rdx
140027183: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027189: 31 c0                       	xor	eax, eax
14002718b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027194: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002719f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400271aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400271b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400271c0: 90                          	nop
1400271c1: 90                          	nop
1400271c2: 90                          	nop
1400271c3: 90                          	nop
1400271c4: 90                          	nop
1400271c5: 90                          	nop
1400271c6: 90                          	nop
1400271c7: 90                          	nop
1400271c8: 90                          	nop
1400271c9: 90                          	nop
1400271ca: 90                          	nop
1400271cb: 90                          	nop
1400271cc: 90                          	nop
1400271cd: 90                          	nop
1400271ce: 90                          	nop
1400271cf: 90                          	nop
1400271d0: 90                          	nop
1400271d1: 90                          	nop
1400271d2: 90                          	nop
1400271d3: 90                          	nop
1400271d4: 90                          	nop
1400271d5: 90                          	nop
1400271d6: 90                          	nop
1400271d7: 90                          	nop
1400271d8: 90                          	nop
1400271d9: 90                          	nop
1400271da: 90                          	nop
1400271db: 90                          	nop
1400271dc: 90                          	nop
1400271dd: 90                          	nop
1400271de: 90                          	nop
1400271df: 90                          	nop
1400271e0: 49 89 d3                    	mov	r11, rdx
1400271e3: 4c 85 c8                    	test	rax, r9
1400271e6: 4d 0f 44 da                 	cmove	r11, r10
1400271ea: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
1400271ef: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400271f6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400271fc: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027204: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002720d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027215: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002721e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027226: 48 05 00 01 00 00           	add	rax, 0x100
14002722c: 4c 39 c0                    	cmp	rax, r8
14002722f: 72 af                       	jb	0x1400271e0 <link_linked_0_32+0x60>
140027231: c5 f8 77                    	vzeroupper
140027234: c3                          	ret

0000000140027240 <link_free_1_32>:
140027240: 49 89 d2                    	mov	r10, rdx
140027243: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027249: 31 c0                       	xor	eax, eax
14002724b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002725f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002726a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027280: 90                          	nop
140027281: 90                          	nop
140027282: 90                          	nop
140027283: 90                          	nop
140027284: 90                          	nop
140027285: 90                          	nop
140027286: 90                          	nop
140027287: 90                          	nop
140027288: 90                          	nop
140027289: 90                          	nop
14002728a: 90                          	nop
14002728b: 90                          	nop
14002728c: 90                          	nop
14002728d: 90                          	nop
14002728e: 90                          	nop
14002728f: 90                          	nop
140027290: 90                          	nop
140027291: 90                          	nop
140027292: 90                          	nop
140027293: 90                          	nop
140027294: 90                          	nop
140027295: 90                          	nop
140027296: 90                          	nop
140027297: 90                          	nop
140027298: 90                          	nop
140027299: 90                          	nop
14002729a: 90                          	nop
14002729b: 90                          	nop
14002729c: 90                          	nop
14002729d: 90                          	nop
14002729e: 90                          	nop
14002729f: 90                          	nop
1400272a0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
1400272a5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400272ac: 49 89 d3                    	mov	r11, rdx
1400272af: 4c 85 c8                    	test	rax, r9
1400272b2: 4d 0f 44 da                 	cmove	r11, r10
1400272b6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400272bc: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400272c4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400272cd: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400272d5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400272de: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400272e6: 48 05 00 01 00 00           	add	rax, 0x100
1400272ec: 4c 39 c0                    	cmp	rax, r8
1400272ef: 72 af                       	jb	0x1400272a0 <link_free_1_32+0x60>
1400272f1: c5 f8 77                    	vzeroupper
1400272f4: c3                          	ret

0000000140027300 <link_linked_1_32>:
140027300: 49 89 d2                    	mov	r10, rdx
140027303: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027309: 31 c0                       	xor	eax, eax
14002730b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027314: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002731f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002732a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027335: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027340: 90                          	nop
140027341: 90                          	nop
140027342: 90                          	nop
140027343: 90                          	nop
140027344: 90                          	nop
140027345: 90                          	nop
140027346: 90                          	nop
140027347: 90                          	nop
140027348: 90                          	nop
140027349: 90                          	nop
14002734a: 90                          	nop
14002734b: 90                          	nop
14002734c: 90                          	nop
14002734d: 90                          	nop
14002734e: 90                          	nop
14002734f: 90                          	nop
140027350: 90                          	nop
140027351: 90                          	nop
140027352: 90                          	nop
140027353: 90                          	nop
140027354: 90                          	nop
140027355: 90                          	nop
140027356: 90                          	nop
140027357: 90                          	nop
140027358: 90                          	nop
140027359: 90                          	nop
14002735a: 90                          	nop
14002735b: 90                          	nop
14002735c: 90                          	nop
14002735d: 90                          	nop
14002735e: 90                          	nop
14002735f: 90                          	nop
140027360: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027365: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002736c: 49 89 d3                    	mov	r11, rdx
14002736f: 4c 85 c8                    	test	rax, r9
140027372: 4d 0f 44 da                 	cmove	r11, r10
140027376: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
14002737c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027384: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002738d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027395: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002739e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400273a6: 48 05 00 01 00 00           	add	rax, 0x100
1400273ac: 4c 39 c0                    	cmp	rax, r8
1400273af: 72 af                       	jb	0x140027360 <link_linked_1_32+0x60>
1400273b1: c5 f8 77                    	vzeroupper
1400273b4: c3                          	ret

00000001400273c0 <link_free_2_32>:
1400273c0: 49 89 d2                    	mov	r10, rdx
1400273c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400273c9: 31 c0                       	xor	eax, eax
1400273cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400273d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400273df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400273ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400273f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027400: 90                          	nop
140027401: 90                          	nop
140027402: 90                          	nop
140027403: 90                          	nop
140027404: 90                          	nop
140027405: 90                          	nop
140027406: 90                          	nop
140027407: 90                          	nop
140027408: 90                          	nop
140027409: 90                          	nop
14002740a: 90                          	nop
14002740b: 90                          	nop
14002740c: 90                          	nop
14002740d: 90                          	nop
14002740e: 90                          	nop
14002740f: 90                          	nop
140027410: 90                          	nop
140027411: 90                          	nop
140027412: 90                          	nop
140027413: 90                          	nop
140027414: 90                          	nop
140027415: 90                          	nop
140027416: 90                          	nop
140027417: 90                          	nop
140027418: 90                          	nop
140027419: 90                          	nop
14002741a: 90                          	nop
14002741b: 90                          	nop
14002741c: 90                          	nop
14002741d: 90                          	nop
14002741e: 90                          	nop
14002741f: 90                          	nop
140027420: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027425: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002742c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027432: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002743a: 49 89 d3                    	mov	r11, rdx
14002743d: 4c 85 c8                    	test	rax, r9
140027440: 4d 0f 44 da                 	cmove	r11, r10
140027444: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002744d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027455: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002745e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027466: 48 05 00 01 00 00           	add	rax, 0x100
14002746c: 4c 39 c0                    	cmp	rax, r8
14002746f: 72 af                       	jb	0x140027420 <link_free_2_32+0x60>
140027471: c5 f8 77                    	vzeroupper
140027474: c3                          	ret

0000000140027480 <link_linked_2_32>:
140027480: 49 89 d2                    	mov	r10, rdx
140027483: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027489: 31 c0                       	xor	eax, eax
14002748b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027494: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002749f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400274aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400274b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400274c0: 90                          	nop
1400274c1: 90                          	nop
1400274c2: 90                          	nop
1400274c3: 90                          	nop
1400274c4: 90                          	nop
1400274c5: 90                          	nop
1400274c6: 90                          	nop
1400274c7: 90                          	nop
1400274c8: 90                          	nop
1400274c9: 90                          	nop
1400274ca: 90                          	nop
1400274cb: 90                          	nop
1400274cc: 90                          	nop
1400274cd: 90                          	nop
1400274ce: 90                          	nop
1400274cf: 90                          	nop
1400274d0: 90                          	nop
1400274d1: 90                          	nop
1400274d2: 90                          	nop
1400274d3: 90                          	nop
1400274d4: 90                          	nop
1400274d5: 90                          	nop
1400274d6: 90                          	nop
1400274d7: 90                          	nop
1400274d8: 90                          	nop
1400274d9: 90                          	nop
1400274da: 90                          	nop
1400274db: 90                          	nop
1400274dc: 90                          	nop
1400274dd: 90                          	nop
1400274de: 90                          	nop
1400274df: 90                          	nop
1400274e0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
1400274e5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400274ec: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400274f2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400274fa: 49 89 d3                    	mov	r11, rdx
1400274fd: 4c 85 c8                    	test	rax, r9
140027500: 4d 0f 44 da                 	cmove	r11, r10
140027504: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
14002750d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027515: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002751e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027526: 48 05 00 01 00 00           	add	rax, 0x100
14002752c: 4c 39 c0                    	cmp	rax, r8
14002752f: 72 af                       	jb	0x1400274e0 <link_linked_2_32+0x60>
140027531: c5 f8 77                    	vzeroupper
140027534: c3                          	ret

0000000140027540 <link_free_3_32>:
140027540: 49 89 d2                    	mov	r10, rdx
140027543: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027549: 31 c0                       	xor	eax, eax
14002754b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027554: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002755f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002756a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027575: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027580: 90                          	nop
140027581: 90                          	nop
140027582: 90                          	nop
140027583: 90                          	nop
140027584: 90                          	nop
140027585: 90                          	nop
140027586: 90                          	nop
140027587: 90                          	nop
140027588: 90                          	nop
140027589: 90                          	nop
14002758a: 90                          	nop
14002758b: 90                          	nop
14002758c: 90                          	nop
14002758d: 90                          	nop
14002758e: 90                          	nop
14002758f: 90                          	nop
140027590: 90                          	nop
140027591: 90                          	nop
140027592: 90                          	nop
140027593: 90                          	nop
140027594: 90                          	nop
140027595: 90                          	nop
140027596: 90                          	nop
140027597: 90                          	nop
140027598: 90                          	nop
140027599: 90                          	nop
14002759a: 90                          	nop
14002759b: 90                          	nop
14002759c: 90                          	nop
14002759d: 90                          	nop
14002759e: 90                          	nop
14002759f: 90                          	nop
1400275a0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
1400275a5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400275ac: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400275b2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400275ba: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400275c3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400275cb: 49 89 d3                    	mov	r11, rdx
1400275ce: 4c 85 c8                    	test	rax, r9
1400275d1: 4d 0f 44 da                 	cmove	r11, r10
1400275d5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400275de: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400275e6: 48 05 00 01 00 00           	add	rax, 0x100
1400275ec: 4c 39 c0                    	cmp	rax, r8
1400275ef: 72 af                       	jb	0x1400275a0 <link_free_3_32+0x60>
1400275f1: c5 f8 77                    	vzeroupper
1400275f4: c3                          	ret

0000000140027600 <link_linked_3_32>:
140027600: 49 89 d2                    	mov	r10, rdx
140027603: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027609: 31 c0                       	xor	eax, eax
14002760b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027614: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002761f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002762a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027635: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027640: 90                          	nop
140027641: 90                          	nop
140027642: 90                          	nop
140027643: 90                          	nop
140027644: 90                          	nop
140027645: 90                          	nop
140027646: 90                          	nop
140027647: 90                          	nop
140027648: 90                          	nop
140027649: 90                          	nop
14002764a: 90                          	nop
14002764b: 90                          	nop
14002764c: 90                          	nop
14002764d: 90                          	nop
14002764e: 90                          	nop
14002764f: 90                          	nop
140027650: 90                          	nop
140027651: 90                          	nop
140027652: 90                          	nop
140027653: 90                          	nop
140027654: 90                          	nop
140027655: 90                          	nop
140027656: 90                          	nop
140027657: 90                          	nop
140027658: 90                          	nop
140027659: 90                          	nop
14002765a: 90                          	nop
14002765b: 90                          	nop
14002765c: 90                          	nop
14002765d: 90                          	nop
14002765e: 90                          	nop
14002765f: 90                          	nop
140027660: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027665: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002766c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027672: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002767a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027683: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002768b: 49 89 d3                    	mov	r11, rdx
14002768e: 4c 85 c8                    	test	rax, r9
140027691: 4d 0f 44 da                 	cmove	r11, r10
140027695: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
14002769e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400276a6: 48 05 00 01 00 00           	add	rax, 0x100
1400276ac: 4c 39 c0                    	cmp	rax, r8
1400276af: 72 af                       	jb	0x140027660 <link_linked_3_32+0x60>
1400276b1: c5 f8 77                    	vzeroupper
1400276b4: c3                          	ret

00000001400276c0 <link_free_0_40>:
1400276c0: 49 89 d2                    	mov	r10, rdx
1400276c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400276c9: 31 c0                       	xor	eax, eax
1400276cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400276d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400276df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400276ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400276f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027700: 90                          	nop
140027701: 90                          	nop
140027702: 90                          	nop
140027703: 90                          	nop
140027704: 90                          	nop
140027705: 90                          	nop
140027706: 90                          	nop
140027707: 90                          	nop
140027708: 90                          	nop
140027709: 90                          	nop
14002770a: 90                          	nop
14002770b: 90                          	nop
14002770c: 90                          	nop
14002770d: 90                          	nop
14002770e: 90                          	nop
14002770f: 90                          	nop
140027710: 90                          	nop
140027711: 90                          	nop
140027712: 90                          	nop
140027713: 90                          	nop
140027714: 90                          	nop
140027715: 90                          	nop
140027716: 90                          	nop
140027717: 90                          	nop
140027718: 90                          	nop
140027719: 90                          	nop
14002771a: 90                          	nop
14002771b: 90                          	nop
14002771c: 90                          	nop
14002771d: 90                          	nop
14002771e: 90                          	nop
14002771f: 90                          	nop
140027720: 90                          	nop
140027721: 90                          	nop
140027722: 90                          	nop
140027723: 90                          	nop
140027724: 90                          	nop
140027725: 90                          	nop
140027726: 90                          	nop
140027727: 90                          	nop
140027728: 49 89 d3                    	mov	r11, rdx
14002772b: 4c 85 c8                    	test	rax, r9
14002772e: 4d 0f 44 da                 	cmove	r11, r10
140027732: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027737: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002773e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027744: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002774c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027755: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002775d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027766: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002776e: 48 05 00 01 00 00           	add	rax, 0x100
140027774: 4c 39 c0                    	cmp	rax, r8
140027777: 72 af                       	jb	0x140027728 <link_free_0_40+0x68>
140027779: c5 f8 77                    	vzeroupper
14002777c: c3                          	ret

0000000140027780 <link_linked_0_40>:
140027780: 49 89 d2                    	mov	r10, rdx
140027783: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027789: 31 c0                       	xor	eax, eax
14002778b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027794: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002779f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400277aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400277b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400277c0: 90                          	nop
1400277c1: 90                          	nop
1400277c2: 90                          	nop
1400277c3: 90                          	nop
1400277c4: 90                          	nop
1400277c5: 90                          	nop
1400277c6: 90                          	nop
1400277c7: 90                          	nop
1400277c8: 90                          	nop
1400277c9: 90                          	nop
1400277ca: 90                          	nop
1400277cb: 90                          	nop
1400277cc: 90                          	nop
1400277cd: 90                          	nop
1400277ce: 90                          	nop
1400277cf: 90                          	nop
1400277d0: 90                          	nop
1400277d1: 90                          	nop
1400277d2: 90                          	nop
1400277d3: 90                          	nop
1400277d4: 90                          	nop
1400277d5: 90                          	nop
1400277d6: 90                          	nop
1400277d7: 90                          	nop
1400277d8: 90                          	nop
1400277d9: 90                          	nop
1400277da: 90                          	nop
1400277db: 90                          	nop
1400277dc: 90                          	nop
1400277dd: 90                          	nop
1400277de: 90                          	nop
1400277df: 90                          	nop
1400277e0: 90                          	nop
1400277e1: 90                          	nop
1400277e2: 90                          	nop
1400277e3: 90                          	nop
1400277e4: 90                          	nop
1400277e5: 90                          	nop
1400277e6: 90                          	nop
1400277e7: 90                          	nop
1400277e8: 49 89 d3                    	mov	r11, rdx
1400277eb: 4c 85 c8                    	test	rax, r9
1400277ee: 4d 0f 44 da                 	cmove	r11, r10
1400277f2: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
1400277f7: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400277fe: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027804: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002780c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027815: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002781d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027826: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002782e: 48 05 00 01 00 00           	add	rax, 0x100
140027834: 4c 39 c0                    	cmp	rax, r8
140027837: 72 af                       	jb	0x1400277e8 <link_linked_0_40+0x68>
140027839: c5 f8 77                    	vzeroupper
14002783c: c3                          	ret

0000000140027840 <link_free_1_40>:
140027840: 49 89 d2                    	mov	r10, rdx
140027843: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027849: 31 c0                       	xor	eax, eax
14002784b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027854: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002785f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002786a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027875: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027880: 90                          	nop
140027881: 90                          	nop
140027882: 90                          	nop
140027883: 90                          	nop
140027884: 90                          	nop
140027885: 90                          	nop
140027886: 90                          	nop
140027887: 90                          	nop
140027888: 90                          	nop
140027889: 90                          	nop
14002788a: 90                          	nop
14002788b: 90                          	nop
14002788c: 90                          	nop
14002788d: 90                          	nop
14002788e: 90                          	nop
14002788f: 90                          	nop
140027890: 90                          	nop
140027891: 90                          	nop
140027892: 90                          	nop
140027893: 90                          	nop
140027894: 90                          	nop
140027895: 90                          	nop
140027896: 90                          	nop
140027897: 90                          	nop
140027898: 90                          	nop
140027899: 90                          	nop
14002789a: 90                          	nop
14002789b: 90                          	nop
14002789c: 90                          	nop
14002789d: 90                          	nop
14002789e: 90                          	nop
14002789f: 90                          	nop
1400278a0: 90                          	nop
1400278a1: 90                          	nop
1400278a2: 90                          	nop
1400278a3: 90                          	nop
1400278a4: 90                          	nop
1400278a5: 90                          	nop
1400278a6: 90                          	nop
1400278a7: 90                          	nop
1400278a8: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
1400278ad: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
1400278b4: 49 89 d3                    	mov	r11, rdx
1400278b7: 4c 85 c8                    	test	rax, r9
1400278ba: 4d 0f 44 da                 	cmove	r11, r10
1400278be: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
1400278c4: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400278cc: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400278d5: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400278dd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400278e6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400278ee: 48 05 00 01 00 00           	add	rax, 0x100
1400278f4: 4c 39 c0                    	cmp	rax, r8
1400278f7: 72 af                       	jb	0x1400278a8 <link_free_1_40+0x68>
1400278f9: c5 f8 77                    	vzeroupper
1400278fc: c3                          	ret

0000000140027900 <link_linked_1_40>:
140027900: 49 89 d2                    	mov	r10, rdx
140027903: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027909: 31 c0                       	xor	eax, eax
14002790b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027914: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002791f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002792a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027935: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027940: 90                          	nop
140027941: 90                          	nop
140027942: 90                          	nop
140027943: 90                          	nop
140027944: 90                          	nop
140027945: 90                          	nop
140027946: 90                          	nop
140027947: 90                          	nop
140027948: 90                          	nop
140027949: 90                          	nop
14002794a: 90                          	nop
14002794b: 90                          	nop
14002794c: 90                          	nop
14002794d: 90                          	nop
14002794e: 90                          	nop
14002794f: 90                          	nop
140027950: 90                          	nop
140027951: 90                          	nop
140027952: 90                          	nop
140027953: 90                          	nop
140027954: 90                          	nop
140027955: 90                          	nop
140027956: 90                          	nop
140027957: 90                          	nop
140027958: 90                          	nop
140027959: 90                          	nop
14002795a: 90                          	nop
14002795b: 90                          	nop
14002795c: 90                          	nop
14002795d: 90                          	nop
14002795e: 90                          	nop
14002795f: 90                          	nop
140027960: 90                          	nop
140027961: 90                          	nop
140027962: 90                          	nop
140027963: 90                          	nop
140027964: 90                          	nop
140027965: 90                          	nop
140027966: 90                          	nop
140027967: 90                          	nop
140027968: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002796d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027974: 49 89 d3                    	mov	r11, rdx
140027977: 4c 85 c8                    	test	rax, r9
14002797a: 4d 0f 44 da                 	cmove	r11, r10
14002797e: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
140027984: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002798c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027995: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002799d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400279a6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400279ae: 48 05 00 01 00 00           	add	rax, 0x100
1400279b4: 4c 39 c0                    	cmp	rax, r8
1400279b7: 72 af                       	jb	0x140027968 <link_linked_1_40+0x68>
1400279b9: c5 f8 77                    	vzeroupper
1400279bc: c3                          	ret

00000001400279c0 <link_free_2_40>:
1400279c0: 49 89 d2                    	mov	r10, rdx
1400279c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400279c9: 31 c0                       	xor	eax, eax
1400279cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400279d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400279df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400279ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400279f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027a00: 90                          	nop
140027a01: 90                          	nop
140027a02: 90                          	nop
140027a03: 90                          	nop
140027a04: 90                          	nop
140027a05: 90                          	nop
140027a06: 90                          	nop
140027a07: 90                          	nop
140027a08: 90                          	nop
140027a09: 90                          	nop
140027a0a: 90                          	nop
140027a0b: 90                          	nop
140027a0c: 90                          	nop
140027a0d: 90                          	nop
140027a0e: 90                          	nop
140027a0f: 90                          	nop
140027a10: 90                          	nop
140027a11: 90                          	nop
140027a12: 90                          	nop
140027a13: 90                          	nop
140027a14: 90                          	nop
140027a15: 90                          	nop
140027a16: 90                          	nop
140027a17: 90                          	nop
140027a18: 90                          	nop
140027a19: 90                          	nop
140027a1a: 90                          	nop
140027a1b: 90                          	nop
140027a1c: 90                          	nop
140027a1d: 90                          	nop
140027a1e: 90                          	nop
140027a1f: 90                          	nop
140027a20: 90                          	nop
140027a21: 90                          	nop
140027a22: 90                          	nop
140027a23: 90                          	nop
140027a24: 90                          	nop
140027a25: 90                          	nop
140027a26: 90                          	nop
140027a27: 90                          	nop
140027a28: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027a2d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027a34: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027a3a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027a42: 49 89 d3                    	mov	r11, rdx
140027a45: 4c 85 c8                    	test	rax, r9
140027a48: 4d 0f 44 da                 	cmove	r11, r10
140027a4c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027a55: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027a5d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027a66: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027a6e: 48 05 00 01 00 00           	add	rax, 0x100
140027a74: 4c 39 c0                    	cmp	rax, r8
140027a77: 72 af                       	jb	0x140027a28 <link_free_2_40+0x68>
140027a79: c5 f8 77                    	vzeroupper
140027a7c: c3                          	ret

0000000140027a80 <link_linked_2_40>:
140027a80: 49 89 d2                    	mov	r10, rdx
140027a83: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027a89: 31 c0                       	xor	eax, eax
140027a8b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027a94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027a9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027aaa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027ab5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027ac0: 90                          	nop
140027ac1: 90                          	nop
140027ac2: 90                          	nop
140027ac3: 90                          	nop
140027ac4: 90                          	nop
140027ac5: 90                          	nop
140027ac6: 90                          	nop
140027ac7: 90                          	nop
140027ac8: 90                          	nop
140027ac9: 90                          	nop
140027aca: 90                          	nop
140027acb: 90                          	nop
140027acc: 90                          	nop
140027acd: 90                          	nop
140027ace: 90                          	nop
140027acf: 90                          	nop
140027ad0: 90                          	nop
140027ad1: 90                          	nop
140027ad2: 90                          	nop
140027ad3: 90                          	nop
140027ad4: 90                          	nop
140027ad5: 90                          	nop
140027ad6: 90                          	nop
140027ad7: 90                          	nop
140027ad8: 90                          	nop
140027ad9: 90                          	nop
140027ada: 90                          	nop
140027adb: 90                          	nop
140027adc: 90                          	nop
140027add: 90                          	nop
140027ade: 90                          	nop
140027adf: 90                          	nop
140027ae0: 90                          	nop
140027ae1: 90                          	nop
140027ae2: 90                          	nop
140027ae3: 90                          	nop
140027ae4: 90                          	nop
140027ae5: 90                          	nop
140027ae6: 90                          	nop
140027ae7: 90                          	nop
140027ae8: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027aed: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027af4: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027afa: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027b02: 49 89 d3                    	mov	r11, rdx
140027b05: 4c 85 c8                    	test	rax, r9
140027b08: 4d 0f 44 da                 	cmove	r11, r10
140027b0c: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
140027b15: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027b1d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027b26: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027b2e: 48 05 00 01 00 00           	add	rax, 0x100
140027b34: 4c 39 c0                    	cmp	rax, r8
140027b37: 72 af                       	jb	0x140027ae8 <link_linked_2_40+0x68>
140027b39: c5 f8 77                    	vzeroupper
140027b3c: c3                          	ret

0000000140027b40 <link_free_3_40>:
140027b40: 49 89 d2                    	mov	r10, rdx
140027b43: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027b49: 31 c0                       	xor	eax, eax
140027b4b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027b54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027b5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027b6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027b75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027b80: 90                          	nop
140027b81: 90                          	nop
140027b82: 90                          	nop
140027b83: 90                          	nop
140027b84: 90                          	nop
140027b85: 90                          	nop
140027b86: 90                          	nop
140027b87: 90                          	nop
140027b88: 90                          	nop
140027b89: 90                          	nop
140027b8a: 90                          	nop
140027b8b: 90                          	nop
140027b8c: 90                          	nop
140027b8d: 90                          	nop
140027b8e: 90                          	nop
140027b8f: 90                          	nop
140027b90: 90                          	nop
140027b91: 90                          	nop
140027b92: 90                          	nop
140027b93: 90                          	nop
140027b94: 90                          	nop
140027b95: 90                          	nop
140027b96: 90                          	nop
140027b97: 90                          	nop
140027b98: 90                          	nop
140027b99: 90                          	nop
140027b9a: 90                          	nop
140027b9b: 90                          	nop
140027b9c: 90                          	nop
140027b9d: 90                          	nop
140027b9e: 90                          	nop
140027b9f: 90                          	nop
140027ba0: 90                          	nop
140027ba1: 90                          	nop
140027ba2: 90                          	nop
140027ba3: 90                          	nop
140027ba4: 90                          	nop
140027ba5: 90                          	nop
140027ba6: 90                          	nop
140027ba7: 90                          	nop
140027ba8: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027bad: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027bb4: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027bba: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027bc2: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027bcb: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027bd3: 49 89 d3                    	mov	r11, rdx
140027bd6: 4c 85 c8                    	test	rax, r9
140027bd9: 4d 0f 44 da                 	cmove	r11, r10
140027bdd: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027be6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027bee: 48 05 00 01 00 00           	add	rax, 0x100
140027bf4: 4c 39 c0                    	cmp	rax, r8
140027bf7: 72 af                       	jb	0x140027ba8 <link_free_3_40+0x68>
140027bf9: c5 f8 77                    	vzeroupper
140027bfc: c3                          	ret

0000000140027c00 <link_linked_3_40>:
140027c00: 49 89 d2                    	mov	r10, rdx
140027c03: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027c09: 31 c0                       	xor	eax, eax
140027c0b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027c14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027c1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027c2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027c35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027c40: 90                          	nop
140027c41: 90                          	nop
140027c42: 90                          	nop
140027c43: 90                          	nop
140027c44: 90                          	nop
140027c45: 90                          	nop
140027c46: 90                          	nop
140027c47: 90                          	nop
140027c48: 90                          	nop
140027c49: 90                          	nop
140027c4a: 90                          	nop
140027c4b: 90                          	nop
140027c4c: 90                          	nop
140027c4d: 90                          	nop
140027c4e: 90                          	nop
140027c4f: 90                          	nop
140027c50: 90                          	nop
140027c51: 90                          	nop
140027c52: 90                          	nop
140027c53: 90                          	nop
140027c54: 90                          	nop
140027c55: 90                          	nop
140027c56: 90                          	nop
140027c57: 90                          	nop
140027c58: 90                          	nop
140027c59: 90                          	nop
140027c5a: 90                          	nop
140027c5b: 90                          	nop
140027c5c: 90                          	nop
140027c5d: 90                          	nop
140027c5e: 90                          	nop
140027c5f: 90                          	nop
140027c60: 90                          	nop
140027c61: 90                          	nop
140027c62: 90                          	nop
140027c63: 90                          	nop
140027c64: 90                          	nop
140027c65: 90                          	nop
140027c66: 90                          	nop
140027c67: 90                          	nop
140027c68: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027c6d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027c74: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027c7a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027c82: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027c8b: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027c93: 49 89 d3                    	mov	r11, rdx
140027c96: 4c 85 c8                    	test	rax, r9
140027c99: 4d 0f 44 da                 	cmove	r11, r10
140027c9d: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
140027ca6: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027cae: 48 05 00 01 00 00           	add	rax, 0x100
140027cb4: 4c 39 c0                    	cmp	rax, r8
140027cb7: 72 af                       	jb	0x140027c68 <link_linked_3_40+0x68>
140027cb9: c5 f8 77                    	vzeroupper
140027cbc: c3                          	ret

0000000140027cc0 <link_free_0_48>:
140027cc0: 49 89 d2                    	mov	r10, rdx
140027cc3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027cc9: 31 c0                       	xor	eax, eax
140027ccb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027cd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027cdf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027cea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027cf5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027d00: 90                          	nop
140027d01: 90                          	nop
140027d02: 90                          	nop
140027d03: 90                          	nop
140027d04: 90                          	nop
140027d05: 90                          	nop
140027d06: 90                          	nop
140027d07: 90                          	nop
140027d08: 90                          	nop
140027d09: 90                          	nop
140027d0a: 90                          	nop
140027d0b: 90                          	nop
140027d0c: 90                          	nop
140027d0d: 90                          	nop
140027d0e: 90                          	nop
140027d0f: 90                          	nop
140027d10: 90                          	nop
140027d11: 90                          	nop
140027d12: 90                          	nop
140027d13: 90                          	nop
140027d14: 90                          	nop
140027d15: 90                          	nop
140027d16: 90                          	nop
140027d17: 90                          	nop
140027d18: 90                          	nop
140027d19: 90                          	nop
140027d1a: 90                          	nop
140027d1b: 90                          	nop
140027d1c: 90                          	nop
140027d1d: 90                          	nop
140027d1e: 90                          	nop
140027d1f: 90                          	nop
140027d20: 90                          	nop
140027d21: 90                          	nop
140027d22: 90                          	nop
140027d23: 90                          	nop
140027d24: 90                          	nop
140027d25: 90                          	nop
140027d26: 90                          	nop
140027d27: 90                          	nop
140027d28: 90                          	nop
140027d29: 90                          	nop
140027d2a: 90                          	nop
140027d2b: 90                          	nop
140027d2c: 90                          	nop
140027d2d: 90                          	nop
140027d2e: 90                          	nop
140027d2f: 90                          	nop
140027d30: 49 89 d3                    	mov	r11, rdx
140027d33: 4c 85 c8                    	test	rax, r9
140027d36: 4d 0f 44 da                 	cmove	r11, r10
140027d3a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027d3f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027d46: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027d4c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027d54: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027d5d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027d65: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027d6e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027d76: 48 05 00 01 00 00           	add	rax, 0x100
140027d7c: 4c 39 c0                    	cmp	rax, r8
140027d7f: 72 af                       	jb	0x140027d30 <link_free_0_48+0x70>
140027d81: c5 f8 77                    	vzeroupper
140027d84: c3                          	ret

0000000140027dc0 <link_linked_0_48>:
140027dc0: 49 89 d2                    	mov	r10, rdx
140027dc3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027dc9: 31 c0                       	xor	eax, eax
140027dcb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027dd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027ddf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027dea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027df5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027e00: 90                          	nop
140027e01: 90                          	nop
140027e02: 90                          	nop
140027e03: 90                          	nop
140027e04: 90                          	nop
140027e05: 90                          	nop
140027e06: 90                          	nop
140027e07: 90                          	nop
140027e08: 90                          	nop
140027e09: 90                          	nop
140027e0a: 90                          	nop
140027e0b: 90                          	nop
140027e0c: 90                          	nop
140027e0d: 90                          	nop
140027e0e: 90                          	nop
140027e0f: 90                          	nop
140027e10: 90                          	nop
140027e11: 90                          	nop
140027e12: 90                          	nop
140027e13: 90                          	nop
140027e14: 90                          	nop
140027e15: 90                          	nop
140027e16: 90                          	nop
140027e17: 90                          	nop
140027e18: 90                          	nop
140027e19: 90                          	nop
140027e1a: 90                          	nop
140027e1b: 90                          	nop
140027e1c: 90                          	nop
140027e1d: 90                          	nop
140027e1e: 90                          	nop
140027e1f: 90                          	nop
140027e20: 90                          	nop
140027e21: 90                          	nop
140027e22: 90                          	nop
140027e23: 90                          	nop
140027e24: 90                          	nop
140027e25: 90                          	nop
140027e26: 90                          	nop
140027e27: 90                          	nop
140027e28: 90                          	nop
140027e29: 90                          	nop
140027e2a: 90                          	nop
140027e2b: 90                          	nop
140027e2c: 90                          	nop
140027e2d: 90                          	nop
140027e2e: 90                          	nop
140027e2f: 90                          	nop
140027e30: 49 89 d3                    	mov	r11, rdx
140027e33: 4c 85 c8                    	test	rax, r9
140027e36: 4d 0f 44 da                 	cmove	r11, r10
140027e3a: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
140027e3f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027e46: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027e4c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027e54: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027e5d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027e65: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027e6e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027e76: 48 05 00 01 00 00           	add	rax, 0x100
140027e7c: 4c 39 c0                    	cmp	rax, r8
140027e7f: 72 af                       	jb	0x140027e30 <link_linked_0_48+0x70>
140027e81: c5 f8 77                    	vzeroupper
140027e84: c3                          	ret

0000000140027ec0 <link_free_1_48>:
140027ec0: 49 89 d2                    	mov	r10, rdx
140027ec3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027ec9: 31 c0                       	xor	eax, eax
140027ecb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027ed4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027edf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027eea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027ef5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027f00: 90                          	nop
140027f01: 90                          	nop
140027f02: 90                          	nop
140027f03: 90                          	nop
140027f04: 90                          	nop
140027f05: 90                          	nop
140027f06: 90                          	nop
140027f07: 90                          	nop
140027f08: 90                          	nop
140027f09: 90                          	nop
140027f0a: 90                          	nop
140027f0b: 90                          	nop
140027f0c: 90                          	nop
140027f0d: 90                          	nop
140027f0e: 90                          	nop
140027f0f: 90                          	nop
140027f10: 90                          	nop
140027f11: 90                          	nop
140027f12: 90                          	nop
140027f13: 90                          	nop
140027f14: 90                          	nop
140027f15: 90                          	nop
140027f16: 90                          	nop
140027f17: 90                          	nop
140027f18: 90                          	nop
140027f19: 90                          	nop
140027f1a: 90                          	nop
140027f1b: 90                          	nop
140027f1c: 90                          	nop
140027f1d: 90                          	nop
140027f1e: 90                          	nop
140027f1f: 90                          	nop
140027f20: 90                          	nop
140027f21: 90                          	nop
140027f22: 90                          	nop
140027f23: 90                          	nop
140027f24: 90                          	nop
140027f25: 90                          	nop
140027f26: 90                          	nop
140027f27: 90                          	nop
140027f28: 90                          	nop
140027f29: 90                          	nop
140027f2a: 90                          	nop
140027f2b: 90                          	nop
140027f2c: 90                          	nop
140027f2d: 90                          	nop
140027f2e: 90                          	nop
140027f2f: 90                          	nop
140027f30: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140027f35: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140027f3c: 49 89 d3                    	mov	r11, rdx
140027f3f: 4c 85 c8                    	test	rax, r9
140027f42: 4d 0f 44 da                 	cmove	r11, r10
140027f46: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140027f4c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140027f54: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140027f5d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140027f65: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140027f6e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140027f76: 48 05 00 01 00 00           	add	rax, 0x100
140027f7c: 4c 39 c0                    	cmp	rax, r8
140027f7f: 72 af                       	jb	0x140027f30 <link_free_1_48+0x70>
140027f81: c5 f8 77                    	vzeroupper
140027f84: c3                          	ret

0000000140027fc0 <link_linked_1_48>:
140027fc0: 49 89 d2                    	mov	r10, rdx
140027fc3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140027fc9: 31 c0                       	xor	eax, eax
140027fcb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140027fd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027fdf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027fea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140027ff5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028000: 90                          	nop
140028001: 90                          	nop
140028002: 90                          	nop
140028003: 90                          	nop
140028004: 90                          	nop
140028005: 90                          	nop
140028006: 90                          	nop
140028007: 90                          	nop
140028008: 90                          	nop
140028009: 90                          	nop
14002800a: 90                          	nop
14002800b: 90                          	nop
14002800c: 90                          	nop
14002800d: 90                          	nop
14002800e: 90                          	nop
14002800f: 90                          	nop
140028010: 90                          	nop
140028011: 90                          	nop
140028012: 90                          	nop
140028013: 90                          	nop
140028014: 90                          	nop
140028015: 90                          	nop
140028016: 90                          	nop
140028017: 90                          	nop
140028018: 90                          	nop
140028019: 90                          	nop
14002801a: 90                          	nop
14002801b: 90                          	nop
14002801c: 90                          	nop
14002801d: 90                          	nop
14002801e: 90                          	nop
14002801f: 90                          	nop
140028020: 90                          	nop
140028021: 90                          	nop
140028022: 90                          	nop
140028023: 90                          	nop
140028024: 90                          	nop
140028025: 90                          	nop
140028026: 90                          	nop
140028027: 90                          	nop
140028028: 90                          	nop
140028029: 90                          	nop
14002802a: 90                          	nop
14002802b: 90                          	nop
14002802c: 90                          	nop
14002802d: 90                          	nop
14002802e: 90                          	nop
14002802f: 90                          	nop
140028030: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028035: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002803c: 49 89 d3                    	mov	r11, rdx
14002803f: 4c 85 c8                    	test	rax, r9
140028042: 4d 0f 44 da                 	cmove	r11, r10
140028046: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
14002804c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140028054: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002805d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140028065: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002806e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028076: 48 05 00 01 00 00           	add	rax, 0x100
14002807c: 4c 39 c0                    	cmp	rax, r8
14002807f: 72 af                       	jb	0x140028030 <link_linked_1_48+0x70>
140028081: c5 f8 77                    	vzeroupper
140028084: c3                          	ret

00000001400280c0 <link_free_2_48>:
1400280c0: 49 89 d2                    	mov	r10, rdx
1400280c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400280c9: 31 c0                       	xor	eax, eax
1400280cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400280d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400280df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400280ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400280f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028100: 90                          	nop
140028101: 90                          	nop
140028102: 90                          	nop
140028103: 90                          	nop
140028104: 90                          	nop
140028105: 90                          	nop
140028106: 90                          	nop
140028107: 90                          	nop
140028108: 90                          	nop
140028109: 90                          	nop
14002810a: 90                          	nop
14002810b: 90                          	nop
14002810c: 90                          	nop
14002810d: 90                          	nop
14002810e: 90                          	nop
14002810f: 90                          	nop
140028110: 90                          	nop
140028111: 90                          	nop
140028112: 90                          	nop
140028113: 90                          	nop
140028114: 90                          	nop
140028115: 90                          	nop
140028116: 90                          	nop
140028117: 90                          	nop
140028118: 90                          	nop
140028119: 90                          	nop
14002811a: 90                          	nop
14002811b: 90                          	nop
14002811c: 90                          	nop
14002811d: 90                          	nop
14002811e: 90                          	nop
14002811f: 90                          	nop
140028120: 90                          	nop
140028121: 90                          	nop
140028122: 90                          	nop
140028123: 90                          	nop
140028124: 90                          	nop
140028125: 90                          	nop
140028126: 90                          	nop
140028127: 90                          	nop
140028128: 90                          	nop
140028129: 90                          	nop
14002812a: 90                          	nop
14002812b: 90                          	nop
14002812c: 90                          	nop
14002812d: 90                          	nop
14002812e: 90                          	nop
14002812f: 90                          	nop
140028130: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028135: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002813c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028142: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002814a: 49 89 d3                    	mov	r11, rdx
14002814d: 4c 85 c8                    	test	rax, r9
140028150: 4d 0f 44 da                 	cmove	r11, r10
140028154: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002815d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140028165: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002816e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028176: 48 05 00 01 00 00           	add	rax, 0x100
14002817c: 4c 39 c0                    	cmp	rax, r8
14002817f: 72 af                       	jb	0x140028130 <link_free_2_48+0x70>
140028181: c5 f8 77                    	vzeroupper
140028184: c3                          	ret

00000001400281c0 <link_linked_2_48>:
1400281c0: 49 89 d2                    	mov	r10, rdx
1400281c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400281c9: 31 c0                       	xor	eax, eax
1400281cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400281d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400281df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400281ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400281f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028200: 90                          	nop
140028201: 90                          	nop
140028202: 90                          	nop
140028203: 90                          	nop
140028204: 90                          	nop
140028205: 90                          	nop
140028206: 90                          	nop
140028207: 90                          	nop
140028208: 90                          	nop
140028209: 90                          	nop
14002820a: 90                          	nop
14002820b: 90                          	nop
14002820c: 90                          	nop
14002820d: 90                          	nop
14002820e: 90                          	nop
14002820f: 90                          	nop
140028210: 90                          	nop
140028211: 90                          	nop
140028212: 90                          	nop
140028213: 90                          	nop
140028214: 90                          	nop
140028215: 90                          	nop
140028216: 90                          	nop
140028217: 90                          	nop
140028218: 90                          	nop
140028219: 90                          	nop
14002821a: 90                          	nop
14002821b: 90                          	nop
14002821c: 90                          	nop
14002821d: 90                          	nop
14002821e: 90                          	nop
14002821f: 90                          	nop
140028220: 90                          	nop
140028221: 90                          	nop
140028222: 90                          	nop
140028223: 90                          	nop
140028224: 90                          	nop
140028225: 90                          	nop
140028226: 90                          	nop
140028227: 90                          	nop
140028228: 90                          	nop
140028229: 90                          	nop
14002822a: 90                          	nop
14002822b: 90                          	nop
14002822c: 90                          	nop
14002822d: 90                          	nop
14002822e: 90                          	nop
14002822f: 90                          	nop
140028230: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028235: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002823c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028242: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002824a: 49 89 d3                    	mov	r11, rdx
14002824d: 4c 85 c8                    	test	rax, r9
140028250: 4d 0f 44 da                 	cmove	r11, r10
140028254: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
14002825d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140028265: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002826e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028276: 48 05 00 01 00 00           	add	rax, 0x100
14002827c: 4c 39 c0                    	cmp	rax, r8
14002827f: 72 af                       	jb	0x140028230 <link_linked_2_48+0x70>
140028281: c5 f8 77                    	vzeroupper
140028284: c3                          	ret

00000001400282c0 <link_free_3_48>:
1400282c0: 49 89 d2                    	mov	r10, rdx
1400282c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400282c9: 31 c0                       	xor	eax, eax
1400282cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400282d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400282df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400282ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400282f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028300: 90                          	nop
140028301: 90                          	nop
140028302: 90                          	nop
140028303: 90                          	nop
140028304: 90                          	nop
140028305: 90                          	nop
140028306: 90                          	nop
140028307: 90                          	nop
140028308: 90                          	nop
140028309: 90                          	nop
14002830a: 90                          	nop
14002830b: 90                          	nop
14002830c: 90                          	nop
14002830d: 90                          	nop
14002830e: 90                          	nop
14002830f: 90                          	nop
140028310: 90                          	nop
140028311: 90                          	nop
140028312: 90                          	nop
140028313: 90                          	nop
140028314: 90                          	nop
140028315: 90                          	nop
140028316: 90                          	nop
140028317: 90                          	nop
140028318: 90                          	nop
140028319: 90                          	nop
14002831a: 90                          	nop
14002831b: 90                          	nop
14002831c: 90                          	nop
14002831d: 90                          	nop
14002831e: 90                          	nop
14002831f: 90                          	nop
140028320: 90                          	nop
140028321: 90                          	nop
140028322: 90                          	nop
140028323: 90                          	nop
140028324: 90                          	nop
140028325: 90                          	nop
140028326: 90                          	nop
140028327: 90                          	nop
140028328: 90                          	nop
140028329: 90                          	nop
14002832a: 90                          	nop
14002832b: 90                          	nop
14002832c: 90                          	nop
14002832d: 90                          	nop
14002832e: 90                          	nop
14002832f: 90                          	nop
140028330: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028335: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002833c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028342: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002834a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028353: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002835b: 49 89 d3                    	mov	r11, rdx
14002835e: 4c 85 c8                    	test	rax, r9
140028361: 4d 0f 44 da                 	cmove	r11, r10
140028365: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002836e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028376: 48 05 00 01 00 00           	add	rax, 0x100
14002837c: 4c 39 c0                    	cmp	rax, r8
14002837f: 72 af                       	jb	0x140028330 <link_free_3_48+0x70>
140028381: c5 f8 77                    	vzeroupper
140028384: c3                          	ret

00000001400283c0 <link_linked_3_48>:
1400283c0: 49 89 d2                    	mov	r10, rdx
1400283c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400283c9: 31 c0                       	xor	eax, eax
1400283cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400283d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400283df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400283ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400283f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028400: 90                          	nop
140028401: 90                          	nop
140028402: 90                          	nop
140028403: 90                          	nop
140028404: 90                          	nop
140028405: 90                          	nop
140028406: 90                          	nop
140028407: 90                          	nop
140028408: 90                          	nop
140028409: 90                          	nop
14002840a: 90                          	nop
14002840b: 90                          	nop
14002840c: 90                          	nop
14002840d: 90                          	nop
14002840e: 90                          	nop
14002840f: 90                          	nop
140028410: 90                          	nop
140028411: 90                          	nop
140028412: 90                          	nop
140028413: 90                          	nop
140028414: 90                          	nop
140028415: 90                          	nop
140028416: 90                          	nop
140028417: 90                          	nop
140028418: 90                          	nop
140028419: 90                          	nop
14002841a: 90                          	nop
14002841b: 90                          	nop
14002841c: 90                          	nop
14002841d: 90                          	nop
14002841e: 90                          	nop
14002841f: 90                          	nop
140028420: 90                          	nop
140028421: 90                          	nop
140028422: 90                          	nop
140028423: 90                          	nop
140028424: 90                          	nop
140028425: 90                          	nop
140028426: 90                          	nop
140028427: 90                          	nop
140028428: 90                          	nop
140028429: 90                          	nop
14002842a: 90                          	nop
14002842b: 90                          	nop
14002842c: 90                          	nop
14002842d: 90                          	nop
14002842e: 90                          	nop
14002842f: 90                          	nop
140028430: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028435: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002843c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028442: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002844a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028453: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002845b: 49 89 d3                    	mov	r11, rdx
14002845e: 4c 85 c8                    	test	rax, r9
140028461: 4d 0f 44 da                 	cmove	r11, r10
140028465: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
14002846e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028476: 48 05 00 01 00 00           	add	rax, 0x100
14002847c: 4c 39 c0                    	cmp	rax, r8
14002847f: 72 af                       	jb	0x140028430 <link_linked_3_48+0x70>
140028481: c5 f8 77                    	vzeroupper
140028484: c3                          	ret

00000001400284c0 <link_free_0_56>:
1400284c0: 49 89 d2                    	mov	r10, rdx
1400284c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400284c9: 31 c0                       	xor	eax, eax
1400284cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400284d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400284df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400284ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400284f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028500: 90                          	nop
140028501: 90                          	nop
140028502: 90                          	nop
140028503: 90                          	nop
140028504: 90                          	nop
140028505: 90                          	nop
140028506: 90                          	nop
140028507: 90                          	nop
140028508: 90                          	nop
140028509: 90                          	nop
14002850a: 90                          	nop
14002850b: 90                          	nop
14002850c: 90                          	nop
14002850d: 90                          	nop
14002850e: 90                          	nop
14002850f: 90                          	nop
140028510: 90                          	nop
140028511: 90                          	nop
140028512: 90                          	nop
140028513: 90                          	nop
140028514: 90                          	nop
140028515: 90                          	nop
140028516: 90                          	nop
140028517: 90                          	nop
140028518: 90                          	nop
140028519: 90                          	nop
14002851a: 90                          	nop
14002851b: 90                          	nop
14002851c: 90                          	nop
14002851d: 90                          	nop
14002851e: 90                          	nop
14002851f: 90                          	nop
140028520: 90                          	nop
140028521: 90                          	nop
140028522: 90                          	nop
140028523: 90                          	nop
140028524: 90                          	nop
140028525: 90                          	nop
140028526: 90                          	nop
140028527: 90                          	nop
140028528: 90                          	nop
140028529: 90                          	nop
14002852a: 90                          	nop
14002852b: 90                          	nop
14002852c: 90                          	nop
14002852d: 90                          	nop
14002852e: 90                          	nop
14002852f: 90                          	nop
140028530: 90                          	nop
140028531: 90                          	nop
140028532: 90                          	nop
140028533: 90                          	nop
140028534: 90                          	nop
140028535: 90                          	nop
140028536: 90                          	nop
140028537: 90                          	nop
140028538: 49 89 d3                    	mov	r11, rdx
14002853b: 4c 85 c8                    	test	rax, r9
14002853e: 4d 0f 44 da                 	cmove	r11, r10
140028542: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028547: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002854e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028554: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002855c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028565: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002856d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028576: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002857e: 48 05 00 01 00 00           	add	rax, 0x100
140028584: 4c 39 c0                    	cmp	rax, r8
140028587: 72 af                       	jb	0x140028538 <link_free_0_56+0x78>
140028589: c5 f8 77                    	vzeroupper
14002858c: c3                          	ret

00000001400285c0 <link_linked_0_56>:
1400285c0: 49 89 d2                    	mov	r10, rdx
1400285c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400285c9: 31 c0                       	xor	eax, eax
1400285cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400285d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400285df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400285ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400285f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028600: 90                          	nop
140028601: 90                          	nop
140028602: 90                          	nop
140028603: 90                          	nop
140028604: 90                          	nop
140028605: 90                          	nop
140028606: 90                          	nop
140028607: 90                          	nop
140028608: 90                          	nop
140028609: 90                          	nop
14002860a: 90                          	nop
14002860b: 90                          	nop
14002860c: 90                          	nop
14002860d: 90                          	nop
14002860e: 90                          	nop
14002860f: 90                          	nop
140028610: 90                          	nop
140028611: 90                          	nop
140028612: 90                          	nop
140028613: 90                          	nop
140028614: 90                          	nop
140028615: 90                          	nop
140028616: 90                          	nop
140028617: 90                          	nop
140028618: 90                          	nop
140028619: 90                          	nop
14002861a: 90                          	nop
14002861b: 90                          	nop
14002861c: 90                          	nop
14002861d: 90                          	nop
14002861e: 90                          	nop
14002861f: 90                          	nop
140028620: 90                          	nop
140028621: 90                          	nop
140028622: 90                          	nop
140028623: 90                          	nop
140028624: 90                          	nop
140028625: 90                          	nop
140028626: 90                          	nop
140028627: 90                          	nop
140028628: 90                          	nop
140028629: 90                          	nop
14002862a: 90                          	nop
14002862b: 90                          	nop
14002862c: 90                          	nop
14002862d: 90                          	nop
14002862e: 90                          	nop
14002862f: 90                          	nop
140028630: 90                          	nop
140028631: 90                          	nop
140028632: 90                          	nop
140028633: 90                          	nop
140028634: 90                          	nop
140028635: 90                          	nop
140028636: 90                          	nop
140028637: 90                          	nop
140028638: 49 89 d3                    	mov	r11, rdx
14002863b: 4c 85 c8                    	test	rax, r9
14002863e: 4d 0f 44 da                 	cmove	r11, r10
140028642: 45 0f b6 1c 03              	movzx	r11d, byte ptr [r11 + rax]
140028647: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002864e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028654: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002865c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028665: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002866d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028676: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002867e: 48 05 00 01 00 00           	add	rax, 0x100
140028684: 4c 39 c0                    	cmp	rax, r8
140028687: 72 af                       	jb	0x140028638 <link_linked_0_56+0x78>
140028689: c5 f8 77                    	vzeroupper
14002868c: c3                          	ret

00000001400286c0 <link_free_1_56>:
1400286c0: 49 89 d2                    	mov	r10, rdx
1400286c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400286c9: 31 c0                       	xor	eax, eax
1400286cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400286d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400286df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400286ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400286f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028700: 90                          	nop
140028701: 90                          	nop
140028702: 90                          	nop
140028703: 90                          	nop
140028704: 90                          	nop
140028705: 90                          	nop
140028706: 90                          	nop
140028707: 90                          	nop
140028708: 90                          	nop
140028709: 90                          	nop
14002870a: 90                          	nop
14002870b: 90                          	nop
14002870c: 90                          	nop
14002870d: 90                          	nop
14002870e: 90                          	nop
14002870f: 90                          	nop
140028710: 90                          	nop
140028711: 90                          	nop
140028712: 90                          	nop
140028713: 90                          	nop
140028714: 90                          	nop
140028715: 90                          	nop
140028716: 90                          	nop
140028717: 90                          	nop
140028718: 90                          	nop
140028719: 90                          	nop
14002871a: 90                          	nop
14002871b: 90                          	nop
14002871c: 90                          	nop
14002871d: 90                          	nop
14002871e: 90                          	nop
14002871f: 90                          	nop
140028720: 90                          	nop
140028721: 90                          	nop
140028722: 90                          	nop
140028723: 90                          	nop
140028724: 90                          	nop
140028725: 90                          	nop
140028726: 90                          	nop
140028727: 90                          	nop
140028728: 90                          	nop
140028729: 90                          	nop
14002872a: 90                          	nop
14002872b: 90                          	nop
14002872c: 90                          	nop
14002872d: 90                          	nop
14002872e: 90                          	nop
14002872f: 90                          	nop
140028730: 90                          	nop
140028731: 90                          	nop
140028732: 90                          	nop
140028733: 90                          	nop
140028734: 90                          	nop
140028735: 90                          	nop
140028736: 90                          	nop
140028737: 90                          	nop
140028738: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002873d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140028744: 49 89 d3                    	mov	r11, rdx
140028747: 4c 85 c8                    	test	rax, r9
14002874a: 4d 0f 44 da                 	cmove	r11, r10
14002874e: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028754: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002875c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028765: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002876d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028776: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002877e: 48 05 00 01 00 00           	add	rax, 0x100
140028784: 4c 39 c0                    	cmp	rax, r8
140028787: 72 af                       	jb	0x140028738 <link_free_1_56+0x78>
140028789: c5 f8 77                    	vzeroupper
14002878c: c3                          	ret

00000001400287c0 <link_linked_1_56>:
1400287c0: 49 89 d2                    	mov	r10, rdx
1400287c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400287c9: 31 c0                       	xor	eax, eax
1400287cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400287d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400287df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400287ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400287f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028800: 90                          	nop
140028801: 90                          	nop
140028802: 90                          	nop
140028803: 90                          	nop
140028804: 90                          	nop
140028805: 90                          	nop
140028806: 90                          	nop
140028807: 90                          	nop
140028808: 90                          	nop
140028809: 90                          	nop
14002880a: 90                          	nop
14002880b: 90                          	nop
14002880c: 90                          	nop
14002880d: 90                          	nop
14002880e: 90                          	nop
14002880f: 90                          	nop
140028810: 90                          	nop
140028811: 90                          	nop
140028812: 90                          	nop
140028813: 90                          	nop
140028814: 90                          	nop
140028815: 90                          	nop
140028816: 90                          	nop
140028817: 90                          	nop
140028818: 90                          	nop
140028819: 90                          	nop
14002881a: 90                          	nop
14002881b: 90                          	nop
14002881c: 90                          	nop
14002881d: 90                          	nop
14002881e: 90                          	nop
14002881f: 90                          	nop
140028820: 90                          	nop
140028821: 90                          	nop
140028822: 90                          	nop
140028823: 90                          	nop
140028824: 90                          	nop
140028825: 90                          	nop
140028826: 90                          	nop
140028827: 90                          	nop
140028828: 90                          	nop
140028829: 90                          	nop
14002882a: 90                          	nop
14002882b: 90                          	nop
14002882c: 90                          	nop
14002882d: 90                          	nop
14002882e: 90                          	nop
14002882f: 90                          	nop
140028830: 90                          	nop
140028831: 90                          	nop
140028832: 90                          	nop
140028833: 90                          	nop
140028834: 90                          	nop
140028835: 90                          	nop
140028836: 90                          	nop
140028837: 90                          	nop
140028838: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002883d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140028844: 49 89 d3                    	mov	r11, rdx
140028847: 4c 85 c8                    	test	rax, r9
14002884a: 4d 0f 44 da                 	cmove	r11, r10
14002884e: 45 0f b6 5c 03 40           	movzx	r11d, byte ptr [r11 + rax + 0x40]
140028854: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002885c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028865: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002886d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028876: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002887e: 48 05 00 01 00 00           	add	rax, 0x100
140028884: 4c 39 c0                    	cmp	rax, r8
140028887: 72 af                       	jb	0x140028838 <link_linked_1_56+0x78>
140028889: c5 f8 77                    	vzeroupper
14002888c: c3                          	ret

00000001400288c0 <link_free_2_56>:
1400288c0: 49 89 d2                    	mov	r10, rdx
1400288c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400288c9: 31 c0                       	xor	eax, eax
1400288cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400288d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400288df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400288ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400288f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028900: 90                          	nop
140028901: 90                          	nop
140028902: 90                          	nop
140028903: 90                          	nop
140028904: 90                          	nop
140028905: 90                          	nop
140028906: 90                          	nop
140028907: 90                          	nop
140028908: 90                          	nop
140028909: 90                          	nop
14002890a: 90                          	nop
14002890b: 90                          	nop
14002890c: 90                          	nop
14002890d: 90                          	nop
14002890e: 90                          	nop
14002890f: 90                          	nop
140028910: 90                          	nop
140028911: 90                          	nop
140028912: 90                          	nop
140028913: 90                          	nop
140028914: 90                          	nop
140028915: 90                          	nop
140028916: 90                          	nop
140028917: 90                          	nop
140028918: 90                          	nop
140028919: 90                          	nop
14002891a: 90                          	nop
14002891b: 90                          	nop
14002891c: 90                          	nop
14002891d: 90                          	nop
14002891e: 90                          	nop
14002891f: 90                          	nop
140028920: 90                          	nop
140028921: 90                          	nop
140028922: 90                          	nop
140028923: 90                          	nop
140028924: 90                          	nop
140028925: 90                          	nop
140028926: 90                          	nop
140028927: 90                          	nop
140028928: 90                          	nop
140028929: 90                          	nop
14002892a: 90                          	nop
14002892b: 90                          	nop
14002892c: 90                          	nop
14002892d: 90                          	nop
14002892e: 90                          	nop
14002892f: 90                          	nop
140028930: 90                          	nop
140028931: 90                          	nop
140028932: 90                          	nop
140028933: 90                          	nop
140028934: 90                          	nop
140028935: 90                          	nop
140028936: 90                          	nop
140028937: 90                          	nop
140028938: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002893d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140028944: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002894a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140028952: 49 89 d3                    	mov	r11, rdx
140028955: 4c 85 c8                    	test	rax, r9
140028958: 4d 0f 44 da                 	cmove	r11, r10
14002895c: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028965: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002896d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028976: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002897e: 48 05 00 01 00 00           	add	rax, 0x100
140028984: 4c 39 c0                    	cmp	rax, r8
140028987: 72 af                       	jb	0x140028938 <link_free_2_56+0x78>
140028989: c5 f8 77                    	vzeroupper
14002898c: c3                          	ret

00000001400289c0 <link_linked_2_56>:
1400289c0: 49 89 d2                    	mov	r10, rdx
1400289c3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400289c9: 31 c0                       	xor	eax, eax
1400289cb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
1400289d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400289df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400289ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400289f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028a00: 90                          	nop
140028a01: 90                          	nop
140028a02: 90                          	nop
140028a03: 90                          	nop
140028a04: 90                          	nop
140028a05: 90                          	nop
140028a06: 90                          	nop
140028a07: 90                          	nop
140028a08: 90                          	nop
140028a09: 90                          	nop
140028a0a: 90                          	nop
140028a0b: 90                          	nop
140028a0c: 90                          	nop
140028a0d: 90                          	nop
140028a0e: 90                          	nop
140028a0f: 90                          	nop
140028a10: 90                          	nop
140028a11: 90                          	nop
140028a12: 90                          	nop
140028a13: 90                          	nop
140028a14: 90                          	nop
140028a15: 90                          	nop
140028a16: 90                          	nop
140028a17: 90                          	nop
140028a18: 90                          	nop
140028a19: 90                          	nop
140028a1a: 90                          	nop
140028a1b: 90                          	nop
140028a1c: 90                          	nop
140028a1d: 90                          	nop
140028a1e: 90                          	nop
140028a1f: 90                          	nop
140028a20: 90                          	nop
140028a21: 90                          	nop
140028a22: 90                          	nop
140028a23: 90                          	nop
140028a24: 90                          	nop
140028a25: 90                          	nop
140028a26: 90                          	nop
140028a27: 90                          	nop
140028a28: 90                          	nop
140028a29: 90                          	nop
140028a2a: 90                          	nop
140028a2b: 90                          	nop
140028a2c: 90                          	nop
140028a2d: 90                          	nop
140028a2e: 90                          	nop
140028a2f: 90                          	nop
140028a30: 90                          	nop
140028a31: 90                          	nop
140028a32: 90                          	nop
140028a33: 90                          	nop
140028a34: 90                          	nop
140028a35: 90                          	nop
140028a36: 90                          	nop
140028a37: 90                          	nop
140028a38: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028a3d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140028a44: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028a4a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140028a52: 49 89 d3                    	mov	r11, rdx
140028a55: 4c 85 c8                    	test	rax, r9
140028a58: 4d 0f 44 da                 	cmove	r11, r10
140028a5c: 45 0f b6 9c 03 80 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0x80]
140028a65: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140028a6d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028a76: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028a7e: 48 05 00 01 00 00           	add	rax, 0x100
140028a84: 4c 39 c0                    	cmp	rax, r8
140028a87: 72 af                       	jb	0x140028a38 <link_linked_2_56+0x78>
140028a89: c5 f8 77                    	vzeroupper
140028a8c: c3                          	ret

0000000140028ac0 <link_free_3_56>:
140028ac0: 49 89 d2                    	mov	r10, rdx
140028ac3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140028ac9: 31 c0                       	xor	eax, eax
140028acb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140028ad4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028adf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028aea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028af5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028b00: 90                          	nop
140028b01: 90                          	nop
140028b02: 90                          	nop
140028b03: 90                          	nop
140028b04: 90                          	nop
140028b05: 90                          	nop
140028b06: 90                          	nop
140028b07: 90                          	nop
140028b08: 90                          	nop
140028b09: 90                          	nop
140028b0a: 90                          	nop
140028b0b: 90                          	nop
140028b0c: 90                          	nop
140028b0d: 90                          	nop
140028b0e: 90                          	nop
140028b0f: 90                          	nop
140028b10: 90                          	nop
140028b11: 90                          	nop
140028b12: 90                          	nop
140028b13: 90                          	nop
140028b14: 90                          	nop
140028b15: 90                          	nop
140028b16: 90                          	nop
140028b17: 90                          	nop
140028b18: 90                          	nop
140028b19: 90                          	nop
140028b1a: 90                          	nop
140028b1b: 90                          	nop
140028b1c: 90                          	nop
140028b1d: 90                          	nop
140028b1e: 90                          	nop
140028b1f: 90                          	nop
140028b20: 90                          	nop
140028b21: 90                          	nop
140028b22: 90                          	nop
140028b23: 90                          	nop
140028b24: 90                          	nop
140028b25: 90                          	nop
140028b26: 90                          	nop
140028b27: 90                          	nop
140028b28: 90                          	nop
140028b29: 90                          	nop
140028b2a: 90                          	nop
140028b2b: 90                          	nop
140028b2c: 90                          	nop
140028b2d: 90                          	nop
140028b2e: 90                          	nop
140028b2f: 90                          	nop
140028b30: 90                          	nop
140028b31: 90                          	nop
140028b32: 90                          	nop
140028b33: 90                          	nop
140028b34: 90                          	nop
140028b35: 90                          	nop
140028b36: 90                          	nop
140028b37: 90                          	nop
140028b38: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028b3d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140028b44: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028b4a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140028b52: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028b5b: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140028b63: 49 89 d3                    	mov	r11, rdx
140028b66: 4c 85 c8                    	test	rax, r9
140028b69: 4d 0f 44 da                 	cmove	r11, r10
140028b6d: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140028b76: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028b7e: 48 05 00 01 00 00           	add	rax, 0x100
140028b84: 4c 39 c0                    	cmp	rax, r8
140028b87: 72 af                       	jb	0x140028b38 <link_free_3_56+0x78>
140028b89: c5 f8 77                    	vzeroupper
140028b8c: c3                          	ret

0000000140028bc0 <link_linked_3_56>:
140028bc0: 49 89 d2                    	mov	r10, rdx
140028bc3: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140028bc9: 31 c0                       	xor	eax, eax
140028bcb: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140028bd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028bdf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028bea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028bf5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140028c00: 90                          	nop
140028c01: 90                          	nop
140028c02: 90                          	nop
140028c03: 90                          	nop
140028c04: 90                          	nop
140028c05: 90                          	nop
140028c06: 90                          	nop
140028c07: 90                          	nop
140028c08: 90                          	nop
140028c09: 90                          	nop
140028c0a: 90                          	nop
140028c0b: 90                          	nop
140028c0c: 90                          	nop
140028c0d: 90                          	nop
140028c0e: 90                          	nop
140028c0f: 90                          	nop
140028c10: 90                          	nop
140028c11: 90                          	nop
140028c12: 90                          	nop
140028c13: 90                          	nop
140028c14: 90                          	nop
140028c15: 90                          	nop
140028c16: 90                          	nop
140028c17: 90                          	nop
140028c18: 90                          	nop
140028c19: 90                          	nop
140028c1a: 90                          	nop
140028c1b: 90                          	nop
140028c1c: 90                          	nop
140028c1d: 90                          	nop
140028c1e: 90                          	nop
140028c1f: 90                          	nop
140028c20: 90                          	nop
140028c21: 90                          	nop
140028c22: 90                          	nop
140028c23: 90                          	nop
140028c24: 90                          	nop
140028c25: 90                          	nop
140028c26: 90                          	nop
140028c27: 90                          	nop
140028c28: 90                          	nop
140028c29: 90                          	nop
140028c2a: 90                          	nop
140028c2b: 90                          	nop
140028c2c: 90                          	nop
140028c2d: 90                          	nop
140028c2e: 90                          	nop
140028c2f: 90                          	nop
140028c30: 90                          	nop
140028c31: 90                          	nop
140028c32: 90                          	nop
140028c33: 90                          	nop
140028c34: 90                          	nop
140028c35: 90                          	nop
140028c36: 90                          	nop
140028c37: 90                          	nop
140028c38: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140028c3d: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140028c44: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140028c4a: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140028c52: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140028c5b: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140028c63: 49 89 d3                    	mov	r11, rdx
140028c66: 4c 85 c8                    	test	rax, r9
140028c69: 4d 0f 44 da                 	cmove	r11, r10
140028c6d: 45 0f b6 9c 03 c0 00 00 00  	movzx	r11d, byte ptr [r11 + rax + 0xc0]
140028c76: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140028c7e: 48 05 00 01 00 00           	add	rax, 0x100
140028c84: 4c 39 c0                    	cmp	rax, r8
140028c87: 72 af                       	jb	0x140028c38 <link_linked_3_56+0x78>
140028c89: c5 f8 77                    	vzeroupper
140028c8c: c3                          	ret

0000000140029000 <equal_extra_0_0_0>:
140029000: 31 c0                       	xor	eax, eax
140029002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140029008: 90                          	nop
140029009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140029014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002901f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002902a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140029035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140029040: 49 89 d2                    	mov	r10, rdx
140029043: 4c 85 c8                    	test	rax, r9
140029046: 4c 0f 44 d2                 	cmove	r10, rdx
14002904a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002904f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140029056: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002905c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140029064: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002906d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140029075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002907e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140029086: 48 05 00 01 00 00           	add	rax, 0x100
14002908c: 4c 39 c0                    	cmp	rax, r8
14002908f: 72 af                       	jb	0x140029040 <equal_extra_0_0_0+0x40>
140029091: c5 f8 77                    	vzeroupper
140029094: c3                          	ret

000000014002a000 <equal_extra_0_0_1>:
14002a000: 31 c0                       	xor	eax, eax
14002a002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14002a008: 90                          	nop
14002a009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002a014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002a01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002a02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002a035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002a040: 49 89 d2                    	mov	r10, rdx
14002a043: 4c 85 c8                    	test	rax, r9
14002a046: 4c 0f 44 d2                 	cmove	r10, rdx
14002a04a: 45 0f b6 1c 02              	movzx	r11d, byte ptr [r10 + rax]
14002a04f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002a056: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002a05c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002a064: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002a06d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002a075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002a07e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002a086: 48 05 00 01 00 00           	add	rax, 0x100
14002a08c: 4c 39 c0                    	cmp	rax, r8
14002a08f: 72 af                       	jb	0x14002a040 <equal_extra_0_0_1+0x40>
14002a091: c5 f8 77                    	vzeroupper
14002a094: c3                          	ret

000000014002b000 <equal_extra_0_1_0>:
14002b000: 31 c0                       	xor	eax, eax
14002b002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14002b008: 90                          	nop
14002b009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002b014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002b01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002b02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002b035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002b040: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002b045: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002b04c: 49 89 d2                    	mov	r10, rdx
14002b04f: 4c 85 c8                    	test	rax, r9
14002b052: 4c 0f 44 d2                 	cmove	r10, rdx
14002b056: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002b05c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002b064: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002b06d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002b075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002b07e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002b086: 48 05 00 01 00 00           	add	rax, 0x100
14002b08c: 4c 39 c0                    	cmp	rax, r8
14002b08f: 72 af                       	jb	0x14002b040 <equal_extra_0_1_0+0x40>
14002b091: c5 f8 77                    	vzeroupper
14002b094: c3                          	ret

000000014002c000 <equal_extra_0_1_1>:
14002c000: 31 c0                       	xor	eax, eax
14002c002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14002c008: 90                          	nop
14002c009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002c014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002c01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002c02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002c035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002c040: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002c045: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002c04c: 49 89 d2                    	mov	r10, rdx
14002c04f: 4c 85 c8                    	test	rax, r9
14002c052: 4c 0f 44 d2                 	cmove	r10, rdx
14002c056: 45 0f b6 5c 02 40           	movzx	r11d, byte ptr [r10 + rax + 0x40]
14002c05c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002c064: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002c06d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002c075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002c07e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002c086: 48 05 00 01 00 00           	add	rax, 0x100
14002c08c: 4c 39 c0                    	cmp	rax, r8
14002c08f: 72 af                       	jb	0x14002c040 <equal_extra_0_1_1+0x40>
14002c091: c5 f8 77                    	vzeroupper
14002c094: c3                          	ret

000000014002d000 <equal_extra_0_2_0>:
14002d000: 31 c0                       	xor	eax, eax
14002d002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14002d008: 90                          	nop
14002d009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002d014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002d01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002d02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002d035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002d040: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002d045: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002d04c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002d052: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002d05a: 49 89 d2                    	mov	r10, rdx
14002d05d: 4c 85 c8                    	test	rax, r9
14002d060: 4c 0f 44 d2                 	cmove	r10, rdx
14002d064: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002d06d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002d075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002d07e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002d086: 48 05 00 01 00 00           	add	rax, 0x100
14002d08c: 4c 39 c0                    	cmp	rax, r8
14002d08f: 72 af                       	jb	0x14002d040 <equal_extra_0_2_0+0x40>
14002d091: c5 f8 77                    	vzeroupper
14002d094: c3                          	ret

000000014002e000 <equal_extra_0_2_1>:
14002e000: 31 c0                       	xor	eax, eax
14002e002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14002e008: 90                          	nop
14002e009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002e014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002e01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002e02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002e035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002e040: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002e045: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002e04c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002e052: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002e05a: 49 89 d2                    	mov	r10, rdx
14002e05d: 4c 85 c8                    	test	rax, r9
14002e060: 4c 0f 44 d2                 	cmove	r10, rdx
14002e064: 45 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0x80]
14002e06d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002e075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002e07e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002e086: 48 05 00 01 00 00           	add	rax, 0x100
14002e08c: 4c 39 c0                    	cmp	rax, r8
14002e08f: 72 af                       	jb	0x14002e040 <equal_extra_0_2_1+0x40>
14002e091: c5 f8 77                    	vzeroupper
14002e094: c3                          	ret

000000014002f000 <equal_extra_0_3_0>:
14002f000: 31 c0                       	xor	eax, eax
14002f002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14002f008: 90                          	nop
14002f009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002f014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002f01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002f02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002f035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14002f040: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14002f045: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14002f04c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14002f052: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14002f05a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14002f063: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14002f06b: 49 89 d2                    	mov	r10, rdx
14002f06e: 4c 85 c8                    	test	rax, r9
14002f071: 4c 0f 44 d2                 	cmove	r10, rdx
14002f075: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14002f07e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14002f086: 48 05 00 01 00 00           	add	rax, 0x100
14002f08c: 4c 39 c0                    	cmp	rax, r8
14002f08f: 72 af                       	jb	0x14002f040 <equal_extra_0_3_0+0x40>
14002f091: c5 f8 77                    	vzeroupper
14002f094: c3                          	ret

0000000140030000 <equal_extra_0_3_1>:
140030000: 31 c0                       	xor	eax, eax
140030002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140030008: 90                          	nop
140030009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140030014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003001f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003002a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140030035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140030040: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140030045: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14003004c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140030052: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14003005a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140030063: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14003006b: 49 89 d2                    	mov	r10, rdx
14003006e: 4c 85 c8                    	test	rax, r9
140030071: 4c 0f 44 d2                 	cmove	r10, rdx
140030075: 45 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0xc0]
14003007e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140030086: 48 05 00 01 00 00           	add	rax, 0x100
14003008c: 4c 39 c0                    	cmp	rax, r8
14003008f: 72 af                       	jb	0x140030040 <equal_extra_0_3_1+0x40>
140030091: c5 f8 77                    	vzeroupper
140030094: c3                          	ret

0000000140031000 <equal_z_0_0_0>:
140031000: 31 c0                       	xor	eax, eax
140031002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140031008: 48 89 ca                    	mov	rdx, rcx
14003100b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140031014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003101f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003102a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140031035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140031040: 49 89 d2                    	mov	r10, rdx
140031043: 4c 85 c8                    	test	rax, r9
140031046: 4c 0f 44 d2                 	cmove	r10, rdx
14003104a: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140031051: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
140031059: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140031061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140031069: 48 05 00 01 00 00           	add	rax, 0x100
14003106f: 4c 39 c0                    	cmp	rax, r8
140031072: 72 cc                       	jb	0x140031040 <equal_z_0_0_0+0x40>
140031074: c5 f8 77                    	vzeroupper
140031077: c3                          	ret

0000000140032000 <equal_z_0_0_1>:
140032000: 31 c0                       	xor	eax, eax
140032002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140032008: 48 89 ca                    	mov	rdx, rcx
14003200b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140032014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003201f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003202a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140032035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140032040: 49 89 d2                    	mov	r10, rdx
140032043: 4c 85 c8                    	test	rax, r9
140032046: 4c 0f 44 d2                 	cmove	r10, rdx
14003204a: 62 d1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [r10 + rax]
140032051: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
140032059: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140032061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140032069: 48 05 00 01 00 00           	add	rax, 0x100
14003206f: 4c 39 c0                    	cmp	rax, r8
140032072: 72 cc                       	jb	0x140032040 <equal_z_0_0_1+0x40>
140032074: c5 f8 77                    	vzeroupper
140032077: c3                          	ret

0000000140033000 <equal_z_0_1_0>:
140033000: 31 c0                       	xor	eax, eax
140033002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140033008: 48 89 ca                    	mov	rdx, rcx
14003300b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140033014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003301f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003302a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140033035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140033040: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140033047: 49 89 d2                    	mov	r10, rdx
14003304a: 4c 85 c8                    	test	rax, r9
14003304d: 4c 0f 44 d2                 	cmove	r10, rdx
140033051: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
140033059: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140033061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140033069: 48 05 00 01 00 00           	add	rax, 0x100
14003306f: 4c 39 c0                    	cmp	rax, r8
140033072: 72 cc                       	jb	0x140033040 <equal_z_0_1_0+0x40>
140033074: c5 f8 77                    	vzeroupper
140033077: c3                          	ret

0000000140034000 <equal_z_0_1_1>:
140034000: 31 c0                       	xor	eax, eax
140034002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140034008: 48 89 ca                    	mov	rdx, rcx
14003400b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140034014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003401f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003402a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140034035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140034040: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140034047: 49 89 d2                    	mov	r10, rdx
14003404a: 4c 85 c8                    	test	rax, r9
14003404d: 4c 0f 44 d2                 	cmove	r10, rdx
140034051: 62 d1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [r10 + rax + 0x40]
140034059: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140034061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140034069: 48 05 00 01 00 00           	add	rax, 0x100
14003406f: 4c 39 c0                    	cmp	rax, r8
140034072: 72 cc                       	jb	0x140034040 <equal_z_0_1_1+0x40>
140034074: c5 f8 77                    	vzeroupper
140034077: c3                          	ret

0000000140035000 <equal_z_0_2_0>:
140035000: 31 c0                       	xor	eax, eax
140035002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140035008: 48 89 ca                    	mov	rdx, rcx
14003500b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140035014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003501f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003502a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140035035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140035040: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140035047: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14003504f: 49 89 d2                    	mov	r10, rdx
140035052: 4c 85 c8                    	test	rax, r9
140035055: 4c 0f 44 d2                 	cmove	r10, rdx
140035059: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140035061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140035069: 48 05 00 01 00 00           	add	rax, 0x100
14003506f: 4c 39 c0                    	cmp	rax, r8
140035072: 72 cc                       	jb	0x140035040 <equal_z_0_2_0+0x40>
140035074: c5 f8 77                    	vzeroupper
140035077: c3                          	ret

0000000140036000 <equal_z_0_2_1>:
140036000: 31 c0                       	xor	eax, eax
140036002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140036008: 48 89 ca                    	mov	rdx, rcx
14003600b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140036014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003601f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003602a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140036035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140036040: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140036047: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14003604f: 49 89 d2                    	mov	r10, rdx
140036052: 4c 85 c8                    	test	rax, r9
140036055: 4c 0f 44 d2                 	cmove	r10, rdx
140036059: 62 d1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [r10 + rax + 0x80]
140036061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140036069: 48 05 00 01 00 00           	add	rax, 0x100
14003606f: 4c 39 c0                    	cmp	rax, r8
140036072: 72 cc                       	jb	0x140036040 <equal_z_0_2_1+0x40>
140036074: c5 f8 77                    	vzeroupper
140036077: c3                          	ret

0000000140037000 <equal_z_0_3_0>:
140037000: 31 c0                       	xor	eax, eax
140037002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140037008: 48 89 ca                    	mov	rdx, rcx
14003700b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140037014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003701f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003702a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140037035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140037040: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140037047: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14003704f: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140037057: 49 89 d2                    	mov	r10, rdx
14003705a: 4c 85 c8                    	test	rax, r9
14003705d: 4c 0f 44 d2                 	cmove	r10, rdx
140037061: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
140037069: 48 05 00 01 00 00           	add	rax, 0x100
14003706f: 4c 39 c0                    	cmp	rax, r8
140037072: 72 cc                       	jb	0x140037040 <equal_z_0_3_0+0x40>
140037074: c5 f8 77                    	vzeroupper
140037077: c3                          	ret

0000000140038000 <equal_z_0_3_1>:
140038000: 31 c0                       	xor	eax, eax
140038002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140038008: 48 89 ca                    	mov	rdx, rcx
14003800b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140038014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003801f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003802a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140038035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140038040: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140038047: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14003804f: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140038057: 49 89 d2                    	mov	r10, rdx
14003805a: 4c 85 c8                    	test	rax, r9
14003805d: 4c 0f 44 d2                 	cmove	r10, rdx
140038061: 62 d1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [r10 + rax + 0xc0]
140038069: 48 05 00 01 00 00           	add	rax, 0x100
14003806f: 4c 39 c0                    	cmp	rax, r8
140038072: 72 cc                       	jb	0x140038040 <equal_z_0_3_1+0x40>
140038074: c5 f8 77                    	vzeroupper
140038077: c3                          	ret

0000000140039000 <equal_sum_0_0_0>:
140039000: 31 c0                       	xor	eax, eax
140039002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140039008: 48 89 ca                    	mov	rdx, rcx
14003900b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140039011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140039017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003901d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140039023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140039029: 90                          	nop
14003902a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140039035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140039040: 49 89 d2                    	mov	r10, rdx
140039043: 4c 85 c8                    	test	rax, r9
140039046: 4c 0f 44 d2                 	cmove	r10, rdx
14003904a: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140039051: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
140039057: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14003905f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
140039065: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
14003906d: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
140039073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003907b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
140039081: 48 05 00 01 00 00           	add	rax, 0x100
140039087: 4c 39 c0                    	cmp	rax, r8
14003908a: 72 b4                       	jb	0x140039040 <equal_sum_0_0_0+0x40>
14003908c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
140039092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
140039098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003909e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400390a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400390a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400390af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400390b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400390b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400390bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
1400390c1: c5 f8 77                    	vzeroupper
1400390c4: c3                          	ret

000000014003a000 <equal_sum_0_0_1>:
14003a000: 31 c0                       	xor	eax, eax
14003a002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14003a008: 48 89 ca                    	mov	rdx, rcx
14003a00b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
14003a011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
14003a017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003a01d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
14003a023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
14003a029: 90                          	nop
14003a02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003a035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003a040: 49 89 d2                    	mov	r10, rdx
14003a043: 4c 85 c8                    	test	rax, r9
14003a046: 4c 0f 44 d2                 	cmove	r10, rdx
14003a04a: 62 d1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax]
14003a051: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14003a057: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14003a05f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14003a065: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
14003a06d: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
14003a073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003a07b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
14003a081: 48 05 00 01 00 00           	add	rax, 0x100
14003a087: 4c 39 c0                    	cmp	rax, r8
14003a08a: 72 b4                       	jb	0x14003a040 <equal_sum_0_0_1+0x40>
14003a08c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
14003a092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
14003a098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003a09e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
14003a0a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
14003a0a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14003a0af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003a0b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
14003a0b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003a0bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
14003a0c1: c5 f8 77                    	vzeroupper
14003a0c4: c3                          	ret

000000014003b000 <equal_sum_0_1_0>:
14003b000: 31 c0                       	xor	eax, eax
14003b002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14003b008: 48 89 ca                    	mov	rdx, rcx
14003b00b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
14003b011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
14003b017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003b01d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
14003b023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
14003b029: 90                          	nop
14003b02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003b035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003b040: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
14003b047: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14003b04d: 49 89 d2                    	mov	r10, rdx
14003b050: 4c 85 c8                    	test	rax, r9
14003b053: 4c 0f 44 d2                 	cmove	r10, rdx
14003b057: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14003b05f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14003b065: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
14003b06d: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
14003b073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003b07b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
14003b081: 48 05 00 01 00 00           	add	rax, 0x100
14003b087: 4c 39 c0                    	cmp	rax, r8
14003b08a: 72 b4                       	jb	0x14003b040 <equal_sum_0_1_0+0x40>
14003b08c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
14003b092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
14003b098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003b09e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
14003b0a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
14003b0a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14003b0af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003b0b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
14003b0b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003b0bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
14003b0c1: c5 f8 77                    	vzeroupper
14003b0c4: c3                          	ret

000000014003c000 <equal_sum_0_1_1>:
14003c000: 31 c0                       	xor	eax, eax
14003c002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14003c008: 48 89 ca                    	mov	rdx, rcx
14003c00b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
14003c011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
14003c017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003c01d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
14003c023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
14003c029: 90                          	nop
14003c02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003c035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003c040: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
14003c047: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14003c04d: 49 89 d2                    	mov	r10, rdx
14003c050: 4c 85 c8                    	test	rax, r9
14003c053: 4c 0f 44 d2                 	cmove	r10, rdx
14003c057: 62 d1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax + 0x40]
14003c05f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14003c065: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
14003c06d: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
14003c073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003c07b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
14003c081: 48 05 00 01 00 00           	add	rax, 0x100
14003c087: 4c 39 c0                    	cmp	rax, r8
14003c08a: 72 b4                       	jb	0x14003c040 <equal_sum_0_1_1+0x40>
14003c08c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
14003c092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
14003c098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003c09e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
14003c0a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
14003c0a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14003c0af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003c0b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
14003c0b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003c0bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
14003c0c1: c5 f8 77                    	vzeroupper
14003c0c4: c3                          	ret

000000014003d000 <equal_sum_0_2_0>:
14003d000: 31 c0                       	xor	eax, eax
14003d002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14003d008: 48 89 ca                    	mov	rdx, rcx
14003d00b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
14003d011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
14003d017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003d01d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
14003d023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
14003d029: 90                          	nop
14003d02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003d035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003d040: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
14003d047: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14003d04d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14003d055: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14003d05b: 49 89 d2                    	mov	r10, rdx
14003d05e: 4c 85 c8                    	test	rax, r9
14003d061: 4c 0f 44 d2                 	cmove	r10, rdx
14003d065: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
14003d06d: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
14003d073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003d07b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
14003d081: 48 05 00 01 00 00           	add	rax, 0x100
14003d087: 4c 39 c0                    	cmp	rax, r8
14003d08a: 72 b4                       	jb	0x14003d040 <equal_sum_0_2_0+0x40>
14003d08c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
14003d092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
14003d098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003d09e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
14003d0a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
14003d0a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14003d0af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003d0b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
14003d0b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003d0bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
14003d0c1: c5 f8 77                    	vzeroupper
14003d0c4: c3                          	ret

000000014003e000 <equal_sum_0_2_1>:
14003e000: 31 c0                       	xor	eax, eax
14003e002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14003e008: 48 89 ca                    	mov	rdx, rcx
14003e00b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
14003e011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
14003e017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003e01d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
14003e023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
14003e029: 90                          	nop
14003e02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003e035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003e040: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
14003e047: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14003e04d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14003e055: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14003e05b: 49 89 d2                    	mov	r10, rdx
14003e05e: 4c 85 c8                    	test	rax, r9
14003e061: 4c 0f 44 d2                 	cmove	r10, rdx
14003e065: 62 d1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax + 0x80]
14003e06d: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
14003e073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003e07b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
14003e081: 48 05 00 01 00 00           	add	rax, 0x100
14003e087: 4c 39 c0                    	cmp	rax, r8
14003e08a: 72 b4                       	jb	0x14003e040 <equal_sum_0_2_1+0x40>
14003e08c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
14003e092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
14003e098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003e09e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
14003e0a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
14003e0a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14003e0af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003e0b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
14003e0b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003e0bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
14003e0c1: c5 f8 77                    	vzeroupper
14003e0c4: c3                          	ret

000000014003f000 <equal_sum_0_3_0>:
14003f000: 31 c0                       	xor	eax, eax
14003f002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14003f008: 48 89 ca                    	mov	rdx, rcx
14003f00b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
14003f011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
14003f017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14003f01d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
14003f023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
14003f029: 90                          	nop
14003f02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003f035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14003f040: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
14003f047: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14003f04d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14003f055: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14003f05b: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
14003f063: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
14003f069: 49 89 d2                    	mov	r10, rdx
14003f06c: 4c 85 c8                    	test	rax, r9
14003f06f: 4c 0f 44 d2                 	cmove	r10, rdx
14003f073: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
14003f07b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
14003f081: 48 05 00 01 00 00           	add	rax, 0x100
14003f087: 4c 39 c0                    	cmp	rax, r8
14003f08a: 72 b4                       	jb	0x14003f040 <equal_sum_0_3_0+0x40>
14003f08c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
14003f092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
14003f098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14003f09e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
14003f0a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
14003f0a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
14003f0af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003f0b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
14003f0b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
14003f0bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
14003f0c1: c5 f8 77                    	vzeroupper
14003f0c4: c3                          	ret

0000000140040000 <equal_sum_0_3_1>:
140040000: 31 c0                       	xor	eax, eax
140040002: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140040008: 48 89 ca                    	mov	rdx, rcx
14004000b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140040011: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140040017: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14004001d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140040023: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140040029: 90                          	nop
14004002a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140040035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140040040: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140040047: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14004004d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
140040055: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14004005b: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
140040063: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
140040069: 49 89 d2                    	mov	r10, rdx
14004006c: 4c 85 c8                    	test	rax, r9
14004006f: 4c 0f 44 d2                 	cmove	r10, rdx
140040073: 62 d1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax + 0xc0]
14004007b: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
140040081: 48 05 00 01 00 00           	add	rax, 0x100
140040087: 4c 39 c0                    	cmp	rax, r8
14004008a: 72 b4                       	jb	0x140040040 <equal_sum_0_3_1+0x40>
14004008c: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
140040092: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
140040098: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
14004009e: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400400a5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400400a9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400400af: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400400b3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400400b8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400400bc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
1400400c1: c5 f8 77                    	vzeroupper
1400400c4: c3                          	ret

0000000140041240 <equal_extra_1_0_1>:
140041240: 31 c0                       	xor	eax, eax
140041242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140041248: 90                          	nop
140041249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140041254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004125f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004126a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140041275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140041280: 49 89 d2                    	mov	r10, rdx
140041283: 4c 85 c8                    	test	rax, r9
140041286: 4c 0f 44 d2                 	cmove	r10, rdx
14004128a: 45 0f b6 1c 02              	movzx	r11d, byte ptr [r10 + rax]
14004128f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140041296: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14004129c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400412a4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400412ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400412b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400412be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400412c6: 48 05 00 01 00 00           	add	rax, 0x100
1400412cc: 4c 39 c0                    	cmp	rax, r8
1400412cf: 72 af                       	jb	0x140041280 <equal_extra_1_0_1+0x40>
1400412d1: c5 f8 77                    	vzeroupper
1400412d4: c3                          	ret

0000000140042240 <equal_extra_1_0_0>:
140042240: 31 c0                       	xor	eax, eax
140042242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140042248: 90                          	nop
140042249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140042254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004225f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004226a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140042275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140042280: 49 89 d2                    	mov	r10, rdx
140042283: 4c 85 c8                    	test	rax, r9
140042286: 4c 0f 44 d2                 	cmove	r10, rdx
14004228a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14004228f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140042296: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14004229c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400422a4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400422ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400422b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400422be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400422c6: 48 05 00 01 00 00           	add	rax, 0x100
1400422cc: 4c 39 c0                    	cmp	rax, r8
1400422cf: 72 af                       	jb	0x140042280 <equal_extra_1_0_0+0x40>
1400422d1: c5 f8 77                    	vzeroupper
1400422d4: c3                          	ret

0000000140043240 <equal_extra_1_1_1>:
140043240: 31 c0                       	xor	eax, eax
140043242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140043248: 90                          	nop
140043249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140043254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004325f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004326a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140043275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140043280: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140043285: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004328c: 49 89 d2                    	mov	r10, rdx
14004328f: 4c 85 c8                    	test	rax, r9
140043292: 4c 0f 44 d2                 	cmove	r10, rdx
140043296: 45 0f b6 5c 02 40           	movzx	r11d, byte ptr [r10 + rax + 0x40]
14004329c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400432a4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400432ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400432b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400432be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400432c6: 48 05 00 01 00 00           	add	rax, 0x100
1400432cc: 4c 39 c0                    	cmp	rax, r8
1400432cf: 72 af                       	jb	0x140043280 <equal_extra_1_1_1+0x40>
1400432d1: c5 f8 77                    	vzeroupper
1400432d4: c3                          	ret

0000000140044240 <equal_extra_1_1_0>:
140044240: 31 c0                       	xor	eax, eax
140044242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140044248: 90                          	nop
140044249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140044254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004425f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004426a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140044275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140044280: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140044285: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004428c: 49 89 d2                    	mov	r10, rdx
14004428f: 4c 85 c8                    	test	rax, r9
140044292: 4c 0f 44 d2                 	cmove	r10, rdx
140044296: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14004429c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
1400442a4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400442ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400442b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400442be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400442c6: 48 05 00 01 00 00           	add	rax, 0x100
1400442cc: 4c 39 c0                    	cmp	rax, r8
1400442cf: 72 af                       	jb	0x140044280 <equal_extra_1_1_0+0x40>
1400442d1: c5 f8 77                    	vzeroupper
1400442d4: c3                          	ret

0000000140045240 <equal_extra_1_2_1>:
140045240: 31 c0                       	xor	eax, eax
140045242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140045248: 90                          	nop
140045249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140045254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004525f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004526a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140045275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140045280: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140045285: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004528c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140045292: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004529a: 49 89 d2                    	mov	r10, rdx
14004529d: 4c 85 c8                    	test	rax, r9
1400452a0: 4c 0f 44 d2                 	cmove	r10, rdx
1400452a4: 45 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0x80]
1400452ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400452b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400452be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400452c6: 48 05 00 01 00 00           	add	rax, 0x100
1400452cc: 4c 39 c0                    	cmp	rax, r8
1400452cf: 72 af                       	jb	0x140045280 <equal_extra_1_2_1+0x40>
1400452d1: c5 f8 77                    	vzeroupper
1400452d4: c3                          	ret

0000000140046240 <equal_extra_1_2_0>:
140046240: 31 c0                       	xor	eax, eax
140046242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140046248: 90                          	nop
140046249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140046254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004625f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004626a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140046275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140046280: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140046285: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004628c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140046292: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004629a: 49 89 d2                    	mov	r10, rdx
14004629d: 4c 85 c8                    	test	rax, r9
1400462a0: 4c 0f 44 d2                 	cmove	r10, rdx
1400462a4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400462ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400462b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400462be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400462c6: 48 05 00 01 00 00           	add	rax, 0x100
1400462cc: 4c 39 c0                    	cmp	rax, r8
1400462cf: 72 af                       	jb	0x140046280 <equal_extra_1_2_0+0x40>
1400462d1: c5 f8 77                    	vzeroupper
1400462d4: c3                          	ret

0000000140047240 <equal_extra_1_3_1>:
140047240: 31 c0                       	xor	eax, eax
140047242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140047248: 90                          	nop
140047249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140047254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004725f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004726a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140047275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140047280: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140047285: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004728c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140047292: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004729a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400472a3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400472ab: 49 89 d2                    	mov	r10, rdx
1400472ae: 4c 85 c8                    	test	rax, r9
1400472b1: 4c 0f 44 d2                 	cmove	r10, rdx
1400472b5: 45 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0xc0]
1400472be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400472c6: 48 05 00 01 00 00           	add	rax, 0x100
1400472cc: 4c 39 c0                    	cmp	rax, r8
1400472cf: 72 af                       	jb	0x140047280 <equal_extra_1_3_1+0x40>
1400472d1: c5 f8 77                    	vzeroupper
1400472d4: c3                          	ret

0000000140048240 <equal_extra_1_3_0>:
140048240: 31 c0                       	xor	eax, eax
140048242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140048248: 90                          	nop
140048249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140048254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004825f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004826a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140048275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140048280: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140048285: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14004828c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140048292: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14004829a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400482a3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400482ab: 49 89 d2                    	mov	r10, rdx
1400482ae: 4c 85 c8                    	test	rax, r9
1400482b1: 4c 0f 44 d2                 	cmove	r10, rdx
1400482b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400482be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400482c6: 48 05 00 01 00 00           	add	rax, 0x100
1400482cc: 4c 39 c0                    	cmp	rax, r8
1400482cf: 72 af                       	jb	0x140048280 <equal_extra_1_3_0+0x40>
1400482d1: c5 f8 77                    	vzeroupper
1400482d4: c3                          	ret

0000000140049240 <equal_z_1_0_1>:
140049240: 31 c0                       	xor	eax, eax
140049242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140049248: 48 89 ca                    	mov	rdx, rcx
14004924b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140049254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004925f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004926a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140049275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140049280: 49 89 d2                    	mov	r10, rdx
140049283: 4c 85 c8                    	test	rax, r9
140049286: 4c 0f 44 d2                 	cmove	r10, rdx
14004928a: 62 d1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [r10 + rax]
140049291: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
140049299: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
1400492a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
1400492a9: 48 05 00 01 00 00           	add	rax, 0x100
1400492af: 4c 39 c0                    	cmp	rax, r8
1400492b2: 72 cc                       	jb	0x140049280 <equal_z_1_0_1+0x40>
1400492b4: c5 f8 77                    	vzeroupper
1400492b7: c3                          	ret

000000014004a240 <equal_z_1_0_0>:
14004a240: 31 c0                       	xor	eax, eax
14004a242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14004a248: 48 89 ca                    	mov	rdx, rcx
14004a24b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14004a254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004a25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004a26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004a275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004a280: 49 89 d2                    	mov	r10, rdx
14004a283: 4c 85 c8                    	test	rax, r9
14004a286: 4c 0f 44 d2                 	cmove	r10, rdx
14004a28a: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
14004a291: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14004a299: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
14004a2a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
14004a2a9: 48 05 00 01 00 00           	add	rax, 0x100
14004a2af: 4c 39 c0                    	cmp	rax, r8
14004a2b2: 72 cc                       	jb	0x14004a280 <equal_z_1_0_0+0x40>
14004a2b4: c5 f8 77                    	vzeroupper
14004a2b7: c3                          	ret

000000014004b240 <equal_z_1_1_1>:
14004b240: 31 c0                       	xor	eax, eax
14004b242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14004b248: 48 89 ca                    	mov	rdx, rcx
14004b24b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14004b254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004b25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004b26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004b275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004b280: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
14004b287: 49 89 d2                    	mov	r10, rdx
14004b28a: 4c 85 c8                    	test	rax, r9
14004b28d: 4c 0f 44 d2                 	cmove	r10, rdx
14004b291: 62 d1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [r10 + rax + 0x40]
14004b299: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
14004b2a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
14004b2a9: 48 05 00 01 00 00           	add	rax, 0x100
14004b2af: 4c 39 c0                    	cmp	rax, r8
14004b2b2: 72 cc                       	jb	0x14004b280 <equal_z_1_1_1+0x40>
14004b2b4: c5 f8 77                    	vzeroupper
14004b2b7: c3                          	ret

000000014004c240 <equal_z_1_1_0>:
14004c240: 31 c0                       	xor	eax, eax
14004c242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14004c248: 48 89 ca                    	mov	rdx, rcx
14004c24b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14004c254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004c25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004c26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004c275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004c280: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
14004c287: 49 89 d2                    	mov	r10, rdx
14004c28a: 4c 85 c8                    	test	rax, r9
14004c28d: 4c 0f 44 d2                 	cmove	r10, rdx
14004c291: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14004c299: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
14004c2a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
14004c2a9: 48 05 00 01 00 00           	add	rax, 0x100
14004c2af: 4c 39 c0                    	cmp	rax, r8
14004c2b2: 72 cc                       	jb	0x14004c280 <equal_z_1_1_0+0x40>
14004c2b4: c5 f8 77                    	vzeroupper
14004c2b7: c3                          	ret

000000014004d240 <equal_z_1_2_1>:
14004d240: 31 c0                       	xor	eax, eax
14004d242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14004d248: 48 89 ca                    	mov	rdx, rcx
14004d24b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14004d254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004d25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004d26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004d275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004d280: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
14004d287: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14004d28f: 49 89 d2                    	mov	r10, rdx
14004d292: 4c 85 c8                    	test	rax, r9
14004d295: 4c 0f 44 d2                 	cmove	r10, rdx
14004d299: 62 d1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [r10 + rax + 0x80]
14004d2a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
14004d2a9: 48 05 00 01 00 00           	add	rax, 0x100
14004d2af: 4c 39 c0                    	cmp	rax, r8
14004d2b2: 72 cc                       	jb	0x14004d280 <equal_z_1_2_1+0x40>
14004d2b4: c5 f8 77                    	vzeroupper
14004d2b7: c3                          	ret

000000014004e240 <equal_z_1_2_0>:
14004e240: 31 c0                       	xor	eax, eax
14004e242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14004e248: 48 89 ca                    	mov	rdx, rcx
14004e24b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14004e254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004e25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004e26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004e275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004e280: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
14004e287: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14004e28f: 49 89 d2                    	mov	r10, rdx
14004e292: 4c 85 c8                    	test	rax, r9
14004e295: 4c 0f 44 d2                 	cmove	r10, rdx
14004e299: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
14004e2a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
14004e2a9: 48 05 00 01 00 00           	add	rax, 0x100
14004e2af: 4c 39 c0                    	cmp	rax, r8
14004e2b2: 72 cc                       	jb	0x14004e280 <equal_z_1_2_0+0x40>
14004e2b4: c5 f8 77                    	vzeroupper
14004e2b7: c3                          	ret

000000014004f240 <equal_z_1_3_1>:
14004f240: 31 c0                       	xor	eax, eax
14004f242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
14004f248: 48 89 ca                    	mov	rdx, rcx
14004f24b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
14004f254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004f25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004f26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004f275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14004f280: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
14004f287: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14004f28f: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
14004f297: 49 89 d2                    	mov	r10, rdx
14004f29a: 4c 85 c8                    	test	rax, r9
14004f29d: 4c 0f 44 d2                 	cmove	r10, rdx
14004f2a1: 62 d1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [r10 + rax + 0xc0]
14004f2a9: 48 05 00 01 00 00           	add	rax, 0x100
14004f2af: 4c 39 c0                    	cmp	rax, r8
14004f2b2: 72 cc                       	jb	0x14004f280 <equal_z_1_3_1+0x40>
14004f2b4: c5 f8 77                    	vzeroupper
14004f2b7: c3                          	ret

0000000140050240 <equal_z_1_3_0>:
140050240: 31 c0                       	xor	eax, eax
140050242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140050248: 48 89 ca                    	mov	rdx, rcx
14005024b: 66 0f 1f 84 00 00 00 00 00  	nop	word ptr [rax + rax]
140050254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005025f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005026a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140050275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140050280: 62 f1 fd 48 6f 04 02        	vmovdqa64	zmm0, zmmword ptr [rdx + rax]
140050287: 62 f1 fd 48 6f 44 02 01     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x40]
14005028f: 62 f1 fd 48 6f 44 02 02     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0x80]
140050297: 49 89 d2                    	mov	r10, rdx
14005029a: 4c 85 c8                    	test	rax, r9
14005029d: 4c 0f 44 d2                 	cmove	r10, rdx
1400502a1: 62 f1 fd 48 6f 44 02 03     	vmovdqa64	zmm0, zmmword ptr [rdx + rax + 0xc0]
1400502a9: 48 05 00 01 00 00           	add	rax, 0x100
1400502af: 4c 39 c0                    	cmp	rax, r8
1400502b2: 72 cc                       	jb	0x140050280 <equal_z_1_3_0+0x40>
1400502b4: c5 f8 77                    	vzeroupper
1400502b7: c3                          	ret

0000000140051240 <equal_sum_1_0_1>:
140051240: 31 c0                       	xor	eax, eax
140051242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140051248: 48 89 ca                    	mov	rdx, rcx
14005124b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140051251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140051257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005125d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140051263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140051269: 90                          	nop
14005126a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140051275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140051280: 49 89 d2                    	mov	r10, rdx
140051283: 4c 85 c8                    	test	rax, r9
140051286: 4c 0f 44 d2                 	cmove	r10, rdx
14005128a: 62 d1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax]
140051291: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
140051297: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14005129f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
1400512a5: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400512ad: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400512b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400512bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400512c1: 48 05 00 01 00 00           	add	rax, 0x100
1400512c7: 4c 39 c0                    	cmp	rax, r8
1400512ca: 72 b4                       	jb	0x140051280 <equal_sum_1_0_1+0x40>
1400512cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400512d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400512d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400512de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400512e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400512e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400512ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400512f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400512f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400512fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140051301: c5 f8 77                    	vzeroupper
140051304: c3                          	ret

0000000140052240 <equal_sum_1_0_0>:
140052240: 31 c0                       	xor	eax, eax
140052242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140052248: 48 89 ca                    	mov	rdx, rcx
14005224b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140052251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140052257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005225d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140052263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140052269: 90                          	nop
14005226a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140052275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140052280: 49 89 d2                    	mov	r10, rdx
140052283: 4c 85 c8                    	test	rax, r9
140052286: 4c 0f 44 d2                 	cmove	r10, rdx
14005228a: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140052291: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
140052297: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14005229f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
1400522a5: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400522ad: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400522b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400522bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400522c1: 48 05 00 01 00 00           	add	rax, 0x100
1400522c7: 4c 39 c0                    	cmp	rax, r8
1400522ca: 72 b4                       	jb	0x140052280 <equal_sum_1_0_0+0x40>
1400522cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400522d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400522d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400522de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400522e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400522e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400522ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400522f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400522f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400522fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140052301: c5 f8 77                    	vzeroupper
140052304: c3                          	ret

0000000140053240 <equal_sum_1_1_1>:
140053240: 31 c0                       	xor	eax, eax
140053242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140053248: 48 89 ca                    	mov	rdx, rcx
14005324b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140053251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140053257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005325d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140053263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140053269: 90                          	nop
14005326a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140053275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140053280: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140053287: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14005328d: 49 89 d2                    	mov	r10, rdx
140053290: 4c 85 c8                    	test	rax, r9
140053293: 4c 0f 44 d2                 	cmove	r10, rdx
140053297: 62 d1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax + 0x40]
14005329f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
1400532a5: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400532ad: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400532b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400532bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400532c1: 48 05 00 01 00 00           	add	rax, 0x100
1400532c7: 4c 39 c0                    	cmp	rax, r8
1400532ca: 72 b4                       	jb	0x140053280 <equal_sum_1_1_1+0x40>
1400532cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400532d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400532d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400532de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400532e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400532e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400532ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400532f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400532f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400532fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140053301: c5 f8 77                    	vzeroupper
140053304: c3                          	ret

0000000140054240 <equal_sum_1_1_0>:
140054240: 31 c0                       	xor	eax, eax
140054242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140054248: 48 89 ca                    	mov	rdx, rcx
14005424b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140054251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140054257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005425d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140054263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140054269: 90                          	nop
14005426a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140054275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140054280: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140054287: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14005428d: 49 89 d2                    	mov	r10, rdx
140054290: 4c 85 c8                    	test	rax, r9
140054293: 4c 0f 44 d2                 	cmove	r10, rdx
140054297: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
14005429f: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
1400542a5: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400542ad: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400542b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400542bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400542c1: 48 05 00 01 00 00           	add	rax, 0x100
1400542c7: 4c 39 c0                    	cmp	rax, r8
1400542ca: 72 b4                       	jb	0x140054280 <equal_sum_1_1_0+0x40>
1400542cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400542d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400542d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400542de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400542e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400542e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400542ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400542f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400542f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400542fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140054301: c5 f8 77                    	vzeroupper
140054304: c3                          	ret

0000000140055240 <equal_sum_1_2_1>:
140055240: 31 c0                       	xor	eax, eax
140055242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140055248: 48 89 ca                    	mov	rdx, rcx
14005524b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140055251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140055257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005525d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140055263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140055269: 90                          	nop
14005526a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140055275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140055280: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140055287: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14005528d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
140055295: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14005529b: 49 89 d2                    	mov	r10, rdx
14005529e: 4c 85 c8                    	test	rax, r9
1400552a1: 4c 0f 44 d2                 	cmove	r10, rdx
1400552a5: 62 d1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax + 0x80]
1400552ad: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400552b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400552bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400552c1: 48 05 00 01 00 00           	add	rax, 0x100
1400552c7: 4c 39 c0                    	cmp	rax, r8
1400552ca: 72 b4                       	jb	0x140055280 <equal_sum_1_2_1+0x40>
1400552cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400552d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400552d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400552de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400552e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400552e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400552ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400552f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400552f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400552fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140055301: c5 f8 77                    	vzeroupper
140055304: c3                          	ret

0000000140056240 <equal_sum_1_2_0>:
140056240: 31 c0                       	xor	eax, eax
140056242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140056248: 48 89 ca                    	mov	rdx, rcx
14005624b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140056251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140056257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005625d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140056263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140056269: 90                          	nop
14005626a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140056275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140056280: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140056287: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14005628d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
140056295: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14005629b: 49 89 d2                    	mov	r10, rdx
14005629e: 4c 85 c8                    	test	rax, r9
1400562a1: 4c 0f 44 d2                 	cmove	r10, rdx
1400562a5: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400562ad: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400562b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400562bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400562c1: 48 05 00 01 00 00           	add	rax, 0x100
1400562c7: 4c 39 c0                    	cmp	rax, r8
1400562ca: 72 b4                       	jb	0x140056280 <equal_sum_1_2_0+0x40>
1400562cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400562d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400562d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400562de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400562e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400562e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400562ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400562f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400562f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400562fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140056301: c5 f8 77                    	vzeroupper
140056304: c3                          	ret

0000000140057240 <equal_sum_1_3_1>:
140057240: 31 c0                       	xor	eax, eax
140057242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140057248: 48 89 ca                    	mov	rdx, rcx
14005724b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140057251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140057257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005725d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140057263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140057269: 90                          	nop
14005726a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140057275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140057280: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140057287: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14005728d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
140057295: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14005729b: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400572a3: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400572a9: 49 89 d2                    	mov	r10, rdx
1400572ac: 4c 85 c8                    	test	rax, r9
1400572af: 4c 0f 44 d2                 	cmove	r10, rdx
1400572b3: 62 d1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [r10 + rax + 0xc0]
1400572bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400572c1: 48 05 00 01 00 00           	add	rax, 0x100
1400572c7: 4c 39 c0                    	cmp	rax, r8
1400572ca: 72 b4                       	jb	0x140057280 <equal_sum_1_3_1+0x40>
1400572cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400572d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400572d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400572de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400572e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400572e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400572ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400572f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400572f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400572fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140057301: c5 f8 77                    	vzeroupper
140057304: c3                          	ret

0000000140058240 <equal_sum_1_3_0>:
140058240: 31 c0                       	xor	eax, eax
140058242: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058248: 48 89 ca                    	mov	rdx, rcx
14005824b: 62 f1 7d 48 ef c0           	vpxord	zmm0, zmm0, zmm0
140058251: 62 f1 75 48 ef c9           	vpxord	zmm1, zmm1, zmm1
140058257: 62 f1 6d 48 ef d2           	vpxord	zmm2, zmm2, zmm2
14005825d: 62 f1 65 48 ef db           	vpxord	zmm3, zmm3, zmm3
140058263: 62 f1 5d 48 ef e4           	vpxord	zmm4, zmm4, zmm4
140058269: 90                          	nop
14005826a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058280: 62 f1 5d 48 f6 2c 02        	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax]
140058287: 62 f1 fd 48 d4 c5           	vpaddq	zmm0, zmm0, zmm5
14005828d: 62 f1 5d 48 f6 6c 02 01     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x40]
140058295: 62 f1 f5 48 d4 cd           	vpaddq	zmm1, zmm1, zmm5
14005829b: 62 f1 5d 48 f6 6c 02 02     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0x80]
1400582a3: 62 f1 ed 48 d4 d5           	vpaddq	zmm2, zmm2, zmm5
1400582a9: 49 89 d2                    	mov	r10, rdx
1400582ac: 4c 85 c8                    	test	rax, r9
1400582af: 4c 0f 44 d2                 	cmove	r10, rdx
1400582b3: 62 f1 5d 48 f6 6c 02 03     	vpsadbw	zmm5, zmm4, zmmword ptr [rdx + rax + 0xc0]
1400582bb: 62 f1 e5 48 d4 dd           	vpaddq	zmm3, zmm3, zmm5
1400582c1: 48 05 00 01 00 00           	add	rax, 0x100
1400582c7: 4c 39 c0                    	cmp	rax, r8
1400582ca: 72 b4                       	jb	0x140058280 <equal_sum_1_3_0+0x40>
1400582cc: 62 f1 fd 48 d4 c2           	vpaddq	zmm0, zmm0, zmm2
1400582d2: 62 f1 f5 48 d4 cb           	vpaddq	zmm1, zmm1, zmm3
1400582d8: 62 f1 fd 48 d4 c1           	vpaddq	zmm0, zmm0, zmm1
1400582de: 62 f3 fd 48 3b c1 01        	vextracti64x4	ymm1, zmm0, 0x1
1400582e5: c5 fd d4 c1                 	vpaddq	ymm0, ymm0, ymm1
1400582e9: c4 e3 7d 39 c1 01           	vextracti128	xmm1, ymm0, 0x1
1400582ef: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400582f3: c5 f1 73 d8 08              	vpsrldq	xmm1, xmm0, 0x8         # xmm1 = xmm0[8,9,10,11,12,13,14,15],zero,zero,zero,zero,zero,zero,zero,zero
1400582f8: c5 f9 d4 c1                 	vpaddq	xmm0, xmm0, xmm1
1400582fc: c4 e1 f9 7e c0              	vmovq	rax, xmm0
140058301: c5 f8 77                    	vzeroupper
140058304: c3                          	ret

0000000140058700 <form_index_1_z>:
140058700: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058706: 31 c0                       	xor	eax, eax
140058708: 90                          	nop
140058709: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058714: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005871f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005872a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058735: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058740: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058747: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005874f: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140058757: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005875f: 48 05 00 01 00 00           	add	rax, 0x100
140058765: 4c 39 c0                    	cmp	rax, r8
140058768: 72 d6                       	jb	0x140058740 <form_index_1_z+0x40>
14005876a: c5 f8 77                    	vzeroupper
14005876d: c3                          	ret

0000000140058780 <form_index_1_y>:
140058780: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058786: 31 c0                       	xor	eax, eax
140058788: 90                          	nop
140058789: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058794: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005879f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400587aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400587b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400587c0: c5 fd 6f 04 01              	vmovdqa	ymm0, ymmword ptr [rcx + rax]
1400587c5: c5 fd 6f 44 01 20           	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0x20]
1400587cb: c5 fd 6f 44 01 40           	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0x40]
1400587d1: c5 fd 6f 44 01 60           	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0x60]
1400587d7: c5 fd 6f 84 01 80 00 00 00  	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0x80]
1400587e0: c5 fd 6f 84 01 a0 00 00 00  	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0xa0]
1400587e9: c5 fd 6f 84 01 c0 00 00 00  	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0xc0]
1400587f2: c5 fd 6f 84 01 e0 00 00 00  	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0xe0]
1400587fb: 48 05 00 01 00 00           	add	rax, 0x100
140058801: 4c 39 c0                    	cmp	rax, r8
140058804: 72 ba                       	jb	0x1400587c0 <form_index_1_y+0x40>
140058806: c5 f8 77                    	vzeroupper
140058809: c3                          	ret

0000000140058840 <form_index_1_byte>:
140058840: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058846: 31 c0                       	xor	eax, eax
140058848: 90                          	nop
140058849: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058854: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005885f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005886a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058875: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058880: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140058885: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005888c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140058892: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005889a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
1400588a3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
1400588ab: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400588b4: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
1400588bc: 48 05 00 01 00 00           	add	rax, 0x100
1400588c2: 4c 39 c0                    	cmp	rax, r8
1400588c5: 72 b9                       	jb	0x140058880 <form_index_1_byte+0x40>
1400588c7: c5 f8 77                    	vzeroupper
1400588ca: c3                          	ret

0000000140058900 <form_index_1_late>:
140058900: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058906: 31 c0                       	xor	eax, eax
140058908: 90                          	nop
140058909: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058914: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005891f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005892a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058935: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058940: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058947: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005894c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140058954: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005895a: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140058962: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005896b: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140058973: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005897c: 48 05 00 01 00 00           	add	rax, 0x100
140058982: 4c 39 c0                    	cmp	rax, r8
140058985: 72 b9                       	jb	0x140058940 <form_index_1_late+0x40>
140058987: c5 f8 77                    	vzeroupper
14005898a: c3                          	ret

00000001400589c0 <form_index_1_same>:
1400589c0: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400589c6: 31 c0                       	xor	eax, eax
1400589c8: 90                          	nop
1400589c9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400589d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400589df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400589ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400589f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058a00: 44 0f b6 1c 01              	movzx	r11d, byte ptr [rcx + rax]
140058a05: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058a0c: 44 0f b6 5c 01 40           	movzx	r11d, byte ptr [rcx + rax + 0x40]
140058a12: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140058a1a: 44 0f b6 9c 01 80 00 00 00  	movzx	r11d, byte ptr [rcx + rax + 0x80]
140058a23: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140058a2b: 44 0f b6 9c 01 c0 00 00 00  	movzx	r11d, byte ptr [rcx + rax + 0xc0]
140058a34: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140058a3c: 48 05 00 01 00 00           	add	rax, 0x100
140058a42: 4c 39 c0                    	cmp	rax, r8
140058a45: 72 b9                       	jb	0x140058a00 <form_index_1_same+0x40>
140058a47: c5 f8 77                    	vzeroupper
140058a4a: c3                          	ret

0000000140058a80 <form_index_1_direct>:
140058a80: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058a86: 31 c0                       	xor	eax, eax
140058a88: 90                          	nop
140058a89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058a94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058a9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058aaa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058ab5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058ac0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140058ac5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058acc: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140058ad2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140058ada: 49 89 d2                    	mov	r10, rdx
140058add: 4c 85 c8                    	test	rax, r9
140058ae0: 4c 0f 44 d2                 	cmove	r10, rdx
140058ae4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140058aed: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140058af5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140058afe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140058b06: 48 05 00 01 00 00           	add	rax, 0x100
140058b0c: 4c 39 c0                    	cmp	rax, r8
140058b0f: 72 af                       	jb	0x140058ac0 <form_index_1_direct+0x40>
140058b11: c5 f8 77                    	vzeroupper
140058b14: c3                          	ret

0000000140058b40 <form_index_1_via>:
140058b40: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058b46: 31 c0                       	xor	eax, eax
140058b48: 90                          	nop
140058b49: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058b54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058b5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058b6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058b75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058b80: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140058b85: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058b8c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140058b92: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140058b9a: 49 89 d2                    	mov	r10, rdx
140058b9d: 4c 85 c8                    	test	rax, r9
140058ba0: 4c 0f 44 d2                 	cmove	r10, rdx
140058ba4: 45 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0x80]
140058bad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140058bb5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140058bbe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140058bc6: 48 05 00 01 00 00           	add	rax, 0x100
140058bcc: 4c 39 c0                    	cmp	rax, r8
140058bcf: 72 af                       	jb	0x140058b80 <form_index_1_via+0x40>
140058bd1: c5 f8 77                    	vzeroupper
140058bd4: c3                          	ret

0000000140058c00 <form_index_4_z>:
140058c00: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058c06: 31 c0                       	xor	eax, eax
140058c08: 90                          	nop
140058c09: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c40: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058c47: 62 f1 fd 48 6f 4c 01 01     	vmovdqa64	zmm1, zmmword ptr [rcx + rax + 0x40]
140058c4f: 62 f1 fd 48 6f 54 01 02     	vmovdqa64	zmm2, zmmword ptr [rcx + rax + 0x80]
140058c57: 62 f1 fd 48 6f 5c 01 03     	vmovdqa64	zmm3, zmmword ptr [rcx + rax + 0xc0]
140058c5f: 48 05 00 01 00 00           	add	rax, 0x100
140058c65: 4c 39 c0                    	cmp	rax, r8
140058c68: 72 d6                       	jb	0x140058c40 <form_index_4_z+0x40>
140058c6a: c5 f8 77                    	vzeroupper
140058c6d: c3                          	ret

0000000140058c80 <form_index_4_y>:
140058c80: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058c86: 31 c0                       	xor	eax, eax
140058c88: 90                          	nop
140058c89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058c9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058caa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058cb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058cc0: c5 fd 6f 04 01              	vmovdqa	ymm0, ymmword ptr [rcx + rax]
140058cc5: c5 fd 6f 4c 01 20           	vmovdqa	ymm1, ymmword ptr [rcx + rax + 0x20]
140058ccb: c5 fd 6f 54 01 40           	vmovdqa	ymm2, ymmword ptr [rcx + rax + 0x40]
140058cd1: c5 fd 6f 5c 01 60           	vmovdqa	ymm3, ymmword ptr [rcx + rax + 0x60]
140058cd7: c5 fd 6f 84 01 80 00 00 00  	vmovdqa	ymm0, ymmword ptr [rcx + rax + 0x80]
140058ce0: c5 fd 6f 8c 01 a0 00 00 00  	vmovdqa	ymm1, ymmword ptr [rcx + rax + 0xa0]
140058ce9: c5 fd 6f 94 01 c0 00 00 00  	vmovdqa	ymm2, ymmword ptr [rcx + rax + 0xc0]
140058cf2: c5 fd 6f 9c 01 e0 00 00 00  	vmovdqa	ymm3, ymmword ptr [rcx + rax + 0xe0]
140058cfb: 48 05 00 01 00 00           	add	rax, 0x100
140058d01: 4c 39 c0                    	cmp	rax, r8
140058d04: 72 ba                       	jb	0x140058cc0 <form_index_4_y+0x40>
140058d06: c5 f8 77                    	vzeroupper
140058d09: c3                          	ret

0000000140058d40 <form_index_4_byte>:
140058d40: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058d46: 31 c0                       	xor	eax, eax
140058d48: 90                          	nop
140058d49: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058d54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058d5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058d6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058d75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058d80: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140058d85: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058d8c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140058d92: 62 f1 fd 48 6f 4c 01 01     	vmovdqa64	zmm1, zmmword ptr [rcx + rax + 0x40]
140058d9a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140058da3: 62 f1 fd 48 6f 54 01 02     	vmovdqa64	zmm2, zmmword ptr [rcx + rax + 0x80]
140058dab: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140058db4: 62 f1 fd 48 6f 5c 01 03     	vmovdqa64	zmm3, zmmword ptr [rcx + rax + 0xc0]
140058dbc: 48 05 00 01 00 00           	add	rax, 0x100
140058dc2: 4c 39 c0                    	cmp	rax, r8
140058dc5: 72 b9                       	jb	0x140058d80 <form_index_4_byte+0x40>
140058dc7: c5 f8 77                    	vzeroupper
140058dca: c3                          	ret

0000000140058e00 <form_index_4_late>:
140058e00: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058e06: 31 c0                       	xor	eax, eax
140058e08: 90                          	nop
140058e09: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058e14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058e1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058e2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058e35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058e40: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058e47: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140058e4c: 62 f1 fd 48 6f 4c 01 01     	vmovdqa64	zmm1, zmmword ptr [rcx + rax + 0x40]
140058e54: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140058e5a: 62 f1 fd 48 6f 54 01 02     	vmovdqa64	zmm2, zmmword ptr [rcx + rax + 0x80]
140058e62: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140058e6b: 62 f1 fd 48 6f 5c 01 03     	vmovdqa64	zmm3, zmmword ptr [rcx + rax + 0xc0]
140058e73: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140058e7c: 48 05 00 01 00 00           	add	rax, 0x100
140058e82: 4c 39 c0                    	cmp	rax, r8
140058e85: 72 b9                       	jb	0x140058e40 <form_index_4_late+0x40>
140058e87: c5 f8 77                    	vzeroupper
140058e8a: c3                          	ret

0000000140058ec0 <form_index_4_same>:
140058ec0: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058ec6: 31 c0                       	xor	eax, eax
140058ec8: 90                          	nop
140058ec9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058ed4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058edf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058eea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058ef5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058f00: 44 0f b6 1c 01              	movzx	r11d, byte ptr [rcx + rax]
140058f05: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058f0c: 44 0f b6 5c 01 40           	movzx	r11d, byte ptr [rcx + rax + 0x40]
140058f12: 62 f1 fd 48 6f 4c 01 01     	vmovdqa64	zmm1, zmmword ptr [rcx + rax + 0x40]
140058f1a: 44 0f b6 9c 01 80 00 00 00  	movzx	r11d, byte ptr [rcx + rax + 0x80]
140058f23: 62 f1 fd 48 6f 54 01 02     	vmovdqa64	zmm2, zmmword ptr [rcx + rax + 0x80]
140058f2b: 44 0f b6 9c 01 c0 00 00 00  	movzx	r11d, byte ptr [rcx + rax + 0xc0]
140058f34: 62 f1 fd 48 6f 5c 01 03     	vmovdqa64	zmm3, zmmword ptr [rcx + rax + 0xc0]
140058f3c: 48 05 00 01 00 00           	add	rax, 0x100
140058f42: 4c 39 c0                    	cmp	rax, r8
140058f45: 72 b9                       	jb	0x140058f00 <form_index_4_same+0x40>
140058f47: c5 f8 77                    	vzeroupper
140058f4a: c3                          	ret

0000000140058f80 <form_index_4_direct>:
140058f80: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140058f86: 31 c0                       	xor	eax, eax
140058f88: 90                          	nop
140058f89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058f94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058f9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058faa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058fb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140058fc0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140058fc5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140058fcc: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140058fd2: 62 f1 fd 48 6f 4c 01 01     	vmovdqa64	zmm1, zmmword ptr [rcx + rax + 0x40]
140058fda: 49 89 d2                    	mov	r10, rdx
140058fdd: 4c 85 c8                    	test	rax, r9
140058fe0: 4c 0f 44 d2                 	cmove	r10, rdx
140058fe4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140058fed: 62 f1 fd 48 6f 54 01 02     	vmovdqa64	zmm2, zmmword ptr [rcx + rax + 0x80]
140058ff5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140058ffe: 62 f1 fd 48 6f 5c 01 03     	vmovdqa64	zmm3, zmmword ptr [rcx + rax + 0xc0]
140059006: 48 05 00 01 00 00           	add	rax, 0x100
14005900c: 4c 39 c0                    	cmp	rax, r8
14005900f: 72 af                       	jb	0x140058fc0 <form_index_4_direct+0x40>
140059011: c5 f8 77                    	vzeroupper
140059014: c3                          	ret

0000000140059040 <form_index_4_via>:
140059040: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059046: 31 c0                       	xor	eax, eax
140059048: 90                          	nop
140059049: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059054: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005905f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005906a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059075: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059080: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140059085: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005908c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059092: 62 f1 fd 48 6f 4c 01 01     	vmovdqa64	zmm1, zmmword ptr [rcx + rax + 0x40]
14005909a: 49 89 d2                    	mov	r10, rdx
14005909d: 4c 85 c8                    	test	rax, r9
1400590a0: 4c 0f 44 d2                 	cmove	r10, rdx
1400590a4: 45 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0x80]
1400590ad: 62 f1 fd 48 6f 54 01 02     	vmovdqa64	zmm2, zmmword ptr [rcx + rax + 0x80]
1400590b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
1400590be: 62 f1 fd 48 6f 5c 01 03     	vmovdqa64	zmm3, zmmword ptr [rcx + rax + 0xc0]
1400590c6: 48 05 00 01 00 00           	add	rax, 0x100
1400590cc: 4c 39 c0                    	cmp	rax, r8
1400590cf: 72 af                       	jb	0x140059080 <form_index_4_via+0x40>
1400590d1: c5 f8 77                    	vzeroupper
1400590d4: c3                          	ret

0000000140059100 <form_pointer_1_z>:
140059100: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059106: 4c 89 c0                    	mov	rax, r8
140059109: 49 01 c8                    	add	r8, rcx
14005910c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059114: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005911f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005912a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059135: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059140: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
140059146: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005914d: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
140059154: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005915b: 48 81 c1 00 01 00 00        	add	rcx, 0x100
140059162: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059169: 4c 39 c1                    	cmp	rcx, r8
14005916c: 72 d2                       	jb	0x140059140 <form_pointer_1_z+0x40>
14005916e: c5 f8 77                    	vzeroupper
140059171: c3                          	ret

0000000140059180 <form_pointer_1_y>:
140059180: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059186: 4c 89 c0                    	mov	rax, r8
140059189: 49 01 c8                    	add	r8, rcx
14005918c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059194: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005919f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400591aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400591b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400591c0: c5 fd 6f 01                 	vmovdqa	ymm0, ymmword ptr [rcx]
1400591c4: c5 fd 6f 41 20              	vmovdqa	ymm0, ymmword ptr [rcx + 0x20]
1400591c9: c5 fd 6f 41 40              	vmovdqa	ymm0, ymmword ptr [rcx + 0x40]
1400591ce: c5 fd 6f 41 60              	vmovdqa	ymm0, ymmword ptr [rcx + 0x60]
1400591d3: c5 fd 6f 81 80 00 00 00     	vmovdqa	ymm0, ymmword ptr [rcx + 0x80]
1400591db: c5 fd 6f 81 a0 00 00 00     	vmovdqa	ymm0, ymmword ptr [rcx + 0xa0]
1400591e3: c5 fd 6f 81 c0 00 00 00     	vmovdqa	ymm0, ymmword ptr [rcx + 0xc0]
1400591eb: c5 fd 6f 81 e0 00 00 00     	vmovdqa	ymm0, ymmword ptr [rcx + 0xe0]
1400591f3: 48 81 c1 00 01 00 00        	add	rcx, 0x100
1400591fa: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059201: 4c 39 c1                    	cmp	rcx, r8
140059204: 72 ba                       	jb	0x1400591c0 <form_pointer_1_y+0x40>
140059206: c5 f8 77                    	vzeroupper
140059209: c3                          	ret

0000000140059240 <form_pointer_1_byte>:
140059240: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059246: 4c 89 c0                    	mov	rax, r8
140059249: 49 01 c8                    	add	r8, rcx
14005924c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005925f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005926a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059280: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
140059284: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005928a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005928f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
140059296: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005929e: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
1400592a5: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
1400592ad: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
1400592b4: 48 81 c1 00 01 00 00        	add	rcx, 0x100
1400592bb: 48 81 c2 00 01 00 00        	add	rdx, 0x100
1400592c2: 4c 39 c1                    	cmp	rcx, r8
1400592c5: 72 b9                       	jb	0x140059280 <form_pointer_1_byte+0x40>
1400592c7: c5 f8 77                    	vzeroupper
1400592ca: c3                          	ret

0000000140059300 <form_pointer_1_late>:
140059300: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059306: 4c 89 c0                    	mov	rax, r8
140059309: 49 01 c8                    	add	r8, rcx
14005930c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059314: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005931f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005932a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059335: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059340: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
140059346: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005934a: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
140059351: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
140059356: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005935d: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
140059365: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005936c: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
140059374: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005937b: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059382: 4c 39 c1                    	cmp	rcx, r8
140059385: 72 b9                       	jb	0x140059340 <form_pointer_1_late+0x40>
140059387: c5 f8 77                    	vzeroupper
14005938a: c3                          	ret

00000001400593c0 <form_pointer_1_same>:
1400593c0: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400593c6: 4c 89 c0                    	mov	rax, r8
1400593c9: 49 01 c8                    	add	r8, rcx
1400593cc: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
1400593d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400593df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400593ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400593f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059400: 44 0f b6 19                 	movzx	r11d, byte ptr [rcx]
140059404: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005940a: 44 0f b6 59 40              	movzx	r11d, byte ptr [rcx + 0x40]
14005940f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
140059416: 44 0f b6 99 80 00 00 00     	movzx	r11d, byte ptr [rcx + 0x80]
14005941e: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
140059425: 44 0f b6 99 c0 00 00 00     	movzx	r11d, byte ptr [rcx + 0xc0]
14005942d: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
140059434: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005943b: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059442: 4c 39 c1                    	cmp	rcx, r8
140059445: 72 b9                       	jb	0x140059400 <form_pointer_1_same+0x40>
140059447: c5 f8 77                    	vzeroupper
14005944a: c3                          	ret

0000000140059480 <form_pointer_1_direct>:
140059480: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059486: 4c 89 c0                    	mov	rax, r8
140059489: 49 01 c8                    	add	r8, rcx
14005948c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059494: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005949f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400594aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400594b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400594c0: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
1400594c4: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
1400594ca: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
1400594cf: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
1400594d6: 49 89 d2                    	mov	r10, rdx
1400594d9: 4c 85 c9                    	test	rcx, r9
1400594dc: 4c 0f 44 d2                 	cmove	r10, rdx
1400594e0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
1400594e8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
1400594ef: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
1400594f7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
1400594fe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
140059505: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005950c: 4c 39 c1                    	cmp	rcx, r8
14005950f: 72 af                       	jb	0x1400594c0 <form_pointer_1_direct+0x40>
140059511: c5 f8 77                    	vzeroupper
140059514: c3                          	ret

0000000140059540 <form_pointer_1_via>:
140059540: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059546: 4c 89 c0                    	mov	rax, r8
140059549: 49 01 c8                    	add	r8, rcx
14005954c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059554: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005955f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005956a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059575: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059580: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
140059584: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005958a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005958f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
140059596: 49 89 d2                    	mov	r10, rdx
140059599: 4c 85 c9                    	test	rcx, r9
14005959c: 4c 0f 44 d2                 	cmove	r10, rdx
1400595a0: 45 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [r10 + 0x80]
1400595a8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
1400595af: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
1400595b7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
1400595be: 48 81 c1 00 01 00 00        	add	rcx, 0x100
1400595c5: 48 81 c2 00 01 00 00        	add	rdx, 0x100
1400595cc: 4c 39 c1                    	cmp	rcx, r8
1400595cf: 72 af                       	jb	0x140059580 <form_pointer_1_via+0x40>
1400595d1: c5 f8 77                    	vzeroupper
1400595d4: c3                          	ret

0000000140059600 <form_pointer_4_z>:
140059600: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059606: 4c 89 c0                    	mov	rax, r8
140059609: 49 01 c8                    	add	r8, rcx
14005960c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059614: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005961f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005962a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059635: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059640: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
140059646: 62 f1 fd 48 6f 49 01        	vmovdqa64	zmm1, zmmword ptr [rcx + 0x40]
14005964d: 62 f1 fd 48 6f 51 02        	vmovdqa64	zmm2, zmmword ptr [rcx + 0x80]
140059654: 62 f1 fd 48 6f 59 03        	vmovdqa64	zmm3, zmmword ptr [rcx + 0xc0]
14005965b: 48 81 c1 00 01 00 00        	add	rcx, 0x100
140059662: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059669: 4c 39 c1                    	cmp	rcx, r8
14005966c: 72 d2                       	jb	0x140059640 <form_pointer_4_z+0x40>
14005966e: c5 f8 77                    	vzeroupper
140059671: c3                          	ret

0000000140059680 <form_pointer_4_y>:
140059680: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059686: 4c 89 c0                    	mov	rax, r8
140059689: 49 01 c8                    	add	r8, rcx
14005968c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059694: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005969f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400596aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400596b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400596c0: c5 fd 6f 01                 	vmovdqa	ymm0, ymmword ptr [rcx]
1400596c4: c5 fd 6f 49 20              	vmovdqa	ymm1, ymmword ptr [rcx + 0x20]
1400596c9: c5 fd 6f 51 40              	vmovdqa	ymm2, ymmword ptr [rcx + 0x40]
1400596ce: c5 fd 6f 59 60              	vmovdqa	ymm3, ymmword ptr [rcx + 0x60]
1400596d3: c5 fd 6f 81 80 00 00 00     	vmovdqa	ymm0, ymmword ptr [rcx + 0x80]
1400596db: c5 fd 6f 89 a0 00 00 00     	vmovdqa	ymm1, ymmword ptr [rcx + 0xa0]
1400596e3: c5 fd 6f 91 c0 00 00 00     	vmovdqa	ymm2, ymmword ptr [rcx + 0xc0]
1400596eb: c5 fd 6f 99 e0 00 00 00     	vmovdqa	ymm3, ymmword ptr [rcx + 0xe0]
1400596f3: 48 81 c1 00 01 00 00        	add	rcx, 0x100
1400596fa: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059701: 4c 39 c1                    	cmp	rcx, r8
140059704: 72 ba                       	jb	0x1400596c0 <form_pointer_4_y+0x40>
140059706: c5 f8 77                    	vzeroupper
140059709: c3                          	ret

0000000140059740 <form_pointer_4_byte>:
140059740: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059746: 4c 89 c0                    	mov	rax, r8
140059749: 49 01 c8                    	add	r8, rcx
14005974c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059754: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005975f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005976a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059775: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059780: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
140059784: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005978a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005978f: 62 f1 fd 48 6f 49 01        	vmovdqa64	zmm1, zmmword ptr [rcx + 0x40]
140059796: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005979e: 62 f1 fd 48 6f 51 02        	vmovdqa64	zmm2, zmmword ptr [rcx + 0x80]
1400597a5: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
1400597ad: 62 f1 fd 48 6f 59 03        	vmovdqa64	zmm3, zmmword ptr [rcx + 0xc0]
1400597b4: 48 81 c1 00 01 00 00        	add	rcx, 0x100
1400597bb: 48 81 c2 00 01 00 00        	add	rdx, 0x100
1400597c2: 4c 39 c1                    	cmp	rcx, r8
1400597c5: 72 b9                       	jb	0x140059780 <form_pointer_4_byte+0x40>
1400597c7: c5 f8 77                    	vzeroupper
1400597ca: c3                          	ret

0000000140059800 <form_pointer_4_late>:
140059800: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059806: 4c 89 c0                    	mov	rax, r8
140059809: 49 01 c8                    	add	r8, rcx
14005980c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059814: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005981f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005982a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059835: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059840: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
140059846: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005984a: 62 f1 fd 48 6f 49 01        	vmovdqa64	zmm1, zmmword ptr [rcx + 0x40]
140059851: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
140059856: 62 f1 fd 48 6f 51 02        	vmovdqa64	zmm2, zmmword ptr [rcx + 0x80]
14005985d: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
140059865: 62 f1 fd 48 6f 59 03        	vmovdqa64	zmm3, zmmword ptr [rcx + 0xc0]
14005986c: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
140059874: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005987b: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059882: 4c 39 c1                    	cmp	rcx, r8
140059885: 72 b9                       	jb	0x140059840 <form_pointer_4_late+0x40>
140059887: c5 f8 77                    	vzeroupper
14005988a: c3                          	ret

00000001400598c0 <form_pointer_4_same>:
1400598c0: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
1400598c6: 4c 89 c0                    	mov	rax, r8
1400598c9: 49 01 c8                    	add	r8, rcx
1400598cc: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
1400598d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400598df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400598ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400598f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059900: 44 0f b6 19                 	movzx	r11d, byte ptr [rcx]
140059904: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005990a: 44 0f b6 59 40              	movzx	r11d, byte ptr [rcx + 0x40]
14005990f: 62 f1 fd 48 6f 49 01        	vmovdqa64	zmm1, zmmword ptr [rcx + 0x40]
140059916: 44 0f b6 99 80 00 00 00     	movzx	r11d, byte ptr [rcx + 0x80]
14005991e: 62 f1 fd 48 6f 51 02        	vmovdqa64	zmm2, zmmword ptr [rcx + 0x80]
140059925: 44 0f b6 99 c0 00 00 00     	movzx	r11d, byte ptr [rcx + 0xc0]
14005992d: 62 f1 fd 48 6f 59 03        	vmovdqa64	zmm3, zmmword ptr [rcx + 0xc0]
140059934: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005993b: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059942: 4c 39 c1                    	cmp	rcx, r8
140059945: 72 b9                       	jb	0x140059900 <form_pointer_4_same+0x40>
140059947: c5 f8 77                    	vzeroupper
14005994a: c3                          	ret

0000000140059980 <form_pointer_4_direct>:
140059980: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059986: 4c 89 c0                    	mov	rax, r8
140059989: 49 01 c8                    	add	r8, rcx
14005998c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059994: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005999f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400599aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400599b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
1400599c0: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
1400599c4: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
1400599ca: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
1400599cf: 62 f1 fd 48 6f 49 01        	vmovdqa64	zmm1, zmmword ptr [rcx + 0x40]
1400599d6: 49 89 d2                    	mov	r10, rdx
1400599d9: 4c 85 c9                    	test	rcx, r9
1400599dc: 4c 0f 44 d2                 	cmove	r10, rdx
1400599e0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
1400599e8: 62 f1 fd 48 6f 51 02        	vmovdqa64	zmm2, zmmword ptr [rcx + 0x80]
1400599ef: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
1400599f7: 62 f1 fd 48 6f 59 03        	vmovdqa64	zmm3, zmmword ptr [rcx + 0xc0]
1400599fe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
140059a05: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059a0c: 4c 39 c1                    	cmp	rcx, r8
140059a0f: 72 af                       	jb	0x1400599c0 <form_pointer_4_direct+0x40>
140059a11: c5 f8 77                    	vzeroupper
140059a14: c3                          	ret

0000000140059a40 <form_pointer_4_via>:
140059a40: 41 b9 ff 0f 00 00           	mov	r9d, 0xfff
140059a46: 4c 89 c0                    	mov	rax, r8
140059a49: 49 01 c8                    	add	r8, rcx
140059a4c: 0f 1f 84 00 00 00 00 00     	nop	dword ptr [rax + rax]
140059a54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059a5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059a6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059a75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059a80: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
140059a84: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
140059a8a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
140059a8f: 62 f1 fd 48 6f 49 01        	vmovdqa64	zmm1, zmmword ptr [rcx + 0x40]
140059a96: 49 89 d2                    	mov	r10, rdx
140059a99: 4c 85 c9                    	test	rcx, r9
140059a9c: 4c 0f 44 d2                 	cmove	r10, rdx
140059aa0: 45 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [r10 + 0x80]
140059aa8: 62 f1 fd 48 6f 51 02        	vmovdqa64	zmm2, zmmword ptr [rcx + 0x80]
140059aaf: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
140059ab7: 62 f1 fd 48 6f 59 03        	vmovdqa64	zmm3, zmmword ptr [rcx + 0xc0]
140059abe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
140059ac5: 48 81 c2 00 01 00 00        	add	rdx, 0x100
140059acc: 4c 39 c1                    	cmp	rcx, r8
140059acf: 72 af                       	jb	0x140059a80 <form_pointer_4_via+0x40>
140059ad1: c5 f8 77                    	vzeroupper
140059ad4: c3                          	ret

0000000140059b00 <flag_index_0_fixed_direct>:
140059b00: 31 c0                       	xor	eax, eax
140059b02: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059b09: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059b14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059b1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059b2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059b35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059b40: 49 89 d2                    	mov	r10, rdx
140059b43: 4d 85 c8                    	test	r8, r9
140059b46: 4c 0f 44 d2                 	cmove	r10, rdx
140059b4a: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140059b4f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059b56: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059b5c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059b64: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059b6d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059b75: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059b7e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140059b86: 48 05 00 01 00 00           	add	rax, 0x100
140059b8c: 4c 39 c0                    	cmp	rax, r8
140059b8f: 72 af                       	jb	0x140059b40 <flag_index_0_fixed_direct+0x40>
140059b91: c5 f8 77                    	vzeroupper
140059b94: c3                          	ret

0000000140059bc0 <flag_index_0_fixed_via>:
140059bc0: 31 c0                       	xor	eax, eax
140059bc2: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059bc9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059bd4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059bdf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059bea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059bf5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059c00: 49 89 d2                    	mov	r10, rdx
140059c03: 4d 85 c8                    	test	r8, r9
140059c06: 4c 0f 44 d2                 	cmove	r10, rdx
140059c0a: 45 0f b6 1c 02              	movzx	r11d, byte ptr [r10 + rax]
140059c0f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059c16: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059c1c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059c24: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059c2d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059c35: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059c3e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140059c46: 48 05 00 01 00 00           	add	rax, 0x100
140059c4c: 4c 39 c0                    	cmp	rax, r8
140059c4f: 72 af                       	jb	0x140059c00 <flag_index_0_fixed_via+0x40>
140059c51: c5 f8 77                    	vzeroupper
140059c54: c3                          	ret

0000000140059c80 <flag_index_0_moving_direct>:
140059c80: 31 c0                       	xor	eax, eax
140059c82: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059c89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059c94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059c9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059caa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059cb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059cc0: 49 89 d2                    	mov	r10, rdx
140059cc3: 4c 85 c8                    	test	rax, r9
140059cc6: 4c 0f 44 d2                 	cmove	r10, rdx
140059cca: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140059ccf: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059cd6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059cdc: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059ce4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059ced: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059cf5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059cfe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140059d06: 48 05 00 01 00 00           	add	rax, 0x100
140059d0c: 4c 39 c0                    	cmp	rax, r8
140059d0f: 72 af                       	jb	0x140059cc0 <flag_index_0_moving_direct+0x40>
140059d11: c5 f8 77                    	vzeroupper
140059d14: c3                          	ret

0000000140059d40 <flag_index_0_moving_via>:
140059d40: 31 c0                       	xor	eax, eax
140059d42: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059d49: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059d54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059d5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059d6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059d75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059d80: 49 89 d2                    	mov	r10, rdx
140059d83: 4c 85 c8                    	test	rax, r9
140059d86: 4c 0f 44 d2                 	cmove	r10, rdx
140059d8a: 45 0f b6 1c 02              	movzx	r11d, byte ptr [r10 + rax]
140059d8f: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059d96: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059d9c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059da4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059dad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059db5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059dbe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140059dc6: 48 05 00 01 00 00           	add	rax, 0x100
140059dcc: 4c 39 c0                    	cmp	rax, r8
140059dcf: 72 af                       	jb	0x140059d80 <flag_index_0_moving_via+0x40>
140059dd1: c5 f8 77                    	vzeroupper
140059dd4: c3                          	ret

0000000140059e00 <flag_index_1_fixed_direct>:
140059e00: 31 c0                       	xor	eax, eax
140059e02: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059e09: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059e14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059e1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059e2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059e35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059e40: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140059e45: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059e4c: 49 89 d2                    	mov	r10, rdx
140059e4f: 4d 85 c8                    	test	r8, r9
140059e52: 4c 0f 44 d2                 	cmove	r10, rdx
140059e56: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059e5c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059e64: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059e6d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059e75: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059e7e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140059e86: 48 05 00 01 00 00           	add	rax, 0x100
140059e8c: 4c 39 c0                    	cmp	rax, r8
140059e8f: 72 af                       	jb	0x140059e40 <flag_index_1_fixed_direct+0x40>
140059e91: c5 f8 77                    	vzeroupper
140059e94: c3                          	ret

0000000140059ec0 <flag_index_1_fixed_via>:
140059ec0: 31 c0                       	xor	eax, eax
140059ec2: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059ec9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059ed4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059edf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059eea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059ef5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059f00: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140059f05: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059f0c: 49 89 d2                    	mov	r10, rdx
140059f0f: 4d 85 c8                    	test	r8, r9
140059f12: 4c 0f 44 d2                 	cmove	r10, rdx
140059f16: 45 0f b6 5c 02 40           	movzx	r11d, byte ptr [r10 + rax + 0x40]
140059f1c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059f24: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059f2d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059f35: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059f3e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
140059f46: 48 05 00 01 00 00           	add	rax, 0x100
140059f4c: 4c 39 c0                    	cmp	rax, r8
140059f4f: 72 af                       	jb	0x140059f00 <flag_index_1_fixed_via+0x40>
140059f51: c5 f8 77                    	vzeroupper
140059f54: c3                          	ret

0000000140059f80 <flag_index_1_moving_direct>:
140059f80: 31 c0                       	xor	eax, eax
140059f82: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
140059f89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059f94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059f9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059faa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059fb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
140059fc0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
140059fc5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
140059fcc: 49 89 d2                    	mov	r10, rdx
140059fcf: 4c 85 c8                    	test	rax, r9
140059fd2: 4c 0f 44 d2                 	cmove	r10, rdx
140059fd6: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
140059fdc: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
140059fe4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
140059fed: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
140059ff5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
140059ffe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a006: 48 05 00 01 00 00           	add	rax, 0x100
14005a00c: 4c 39 c0                    	cmp	rax, r8
14005a00f: 72 af                       	jb	0x140059fc0 <flag_index_1_moving_direct+0x40>
14005a011: c5 f8 77                    	vzeroupper
14005a014: c3                          	ret

000000014005a040 <flag_index_1_moving_via>:
14005a040: 31 c0                       	xor	eax, eax
14005a042: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a049: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a054: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a05f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a06a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a075: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a080: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a085: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a08c: 49 89 d2                    	mov	r10, rdx
14005a08f: 4c 85 c8                    	test	rax, r9
14005a092: 4c 0f 44 d2                 	cmove	r10, rdx
14005a096: 45 0f b6 5c 02 40           	movzx	r11d, byte ptr [r10 + rax + 0x40]
14005a09c: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a0a4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a0ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a0b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a0be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a0c6: 48 05 00 01 00 00           	add	rax, 0x100
14005a0cc: 4c 39 c0                    	cmp	rax, r8
14005a0cf: 72 af                       	jb	0x14005a080 <flag_index_1_moving_via+0x40>
14005a0d1: c5 f8 77                    	vzeroupper
14005a0d4: c3                          	ret

000000014005a100 <flag_index_2_fixed_direct>:
14005a100: 31 c0                       	xor	eax, eax
14005a102: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a109: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a114: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a11f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a12a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a135: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a140: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a145: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a14c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a152: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a15a: 49 89 d2                    	mov	r10, rdx
14005a15d: 4d 85 c8                    	test	r8, r9
14005a160: 4c 0f 44 d2                 	cmove	r10, rdx
14005a164: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a16d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a175: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a17e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a186: 48 05 00 01 00 00           	add	rax, 0x100
14005a18c: 4c 39 c0                    	cmp	rax, r8
14005a18f: 72 af                       	jb	0x14005a140 <flag_index_2_fixed_direct+0x40>
14005a191: c5 f8 77                    	vzeroupper
14005a194: c3                          	ret

000000014005a1c0 <flag_index_2_fixed_via>:
14005a1c0: 31 c0                       	xor	eax, eax
14005a1c2: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a1c9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a1d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a1df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a1ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a1f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a200: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a205: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a20c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a212: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a21a: 49 89 d2                    	mov	r10, rdx
14005a21d: 4d 85 c8                    	test	r8, r9
14005a220: 4c 0f 44 d2                 	cmove	r10, rdx
14005a224: 45 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0x80]
14005a22d: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a235: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a23e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a246: 48 05 00 01 00 00           	add	rax, 0x100
14005a24c: 4c 39 c0                    	cmp	rax, r8
14005a24f: 72 af                       	jb	0x14005a200 <flag_index_2_fixed_via+0x40>
14005a251: c5 f8 77                    	vzeroupper
14005a254: c3                          	ret

000000014005a280 <flag_index_2_moving_direct>:
14005a280: 31 c0                       	xor	eax, eax
14005a282: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a289: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a294: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a29f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a2aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a2b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a2c0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a2c5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a2cc: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a2d2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a2da: 49 89 d2                    	mov	r10, rdx
14005a2dd: 4c 85 c8                    	test	rax, r9
14005a2e0: 4c 0f 44 d2                 	cmove	r10, rdx
14005a2e4: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a2ed: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a2f5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a2fe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a306: 48 05 00 01 00 00           	add	rax, 0x100
14005a30c: 4c 39 c0                    	cmp	rax, r8
14005a30f: 72 af                       	jb	0x14005a2c0 <flag_index_2_moving_direct+0x40>
14005a311: c5 f8 77                    	vzeroupper
14005a314: c3                          	ret

000000014005a340 <flag_index_2_moving_via>:
14005a340: 31 c0                       	xor	eax, eax
14005a342: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a349: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a354: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a35f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a36a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a375: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a380: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a385: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a38c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a392: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a39a: 49 89 d2                    	mov	r10, rdx
14005a39d: 4c 85 c8                    	test	rax, r9
14005a3a0: 4c 0f 44 d2                 	cmove	r10, rdx
14005a3a4: 45 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0x80]
14005a3ad: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a3b5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a3be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a3c6: 48 05 00 01 00 00           	add	rax, 0x100
14005a3cc: 4c 39 c0                    	cmp	rax, r8
14005a3cf: 72 af                       	jb	0x14005a380 <flag_index_2_moving_via+0x40>
14005a3d1: c5 f8 77                    	vzeroupper
14005a3d4: c3                          	ret

000000014005a400 <flag_index_3_fixed_direct>:
14005a400: 31 c0                       	xor	eax, eax
14005a402: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a409: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a414: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a41f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a42a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a435: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a440: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a445: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a44c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a452: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a45a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a463: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a46b: 49 89 d2                    	mov	r10, rdx
14005a46e: 4d 85 c8                    	test	r8, r9
14005a471: 4c 0f 44 d2                 	cmove	r10, rdx
14005a475: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a47e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a486: 48 05 00 01 00 00           	add	rax, 0x100
14005a48c: 4c 39 c0                    	cmp	rax, r8
14005a48f: 72 af                       	jb	0x14005a440 <flag_index_3_fixed_direct+0x40>
14005a491: c5 f8 77                    	vzeroupper
14005a494: c3                          	ret

000000014005a4c0 <flag_index_3_fixed_via>:
14005a4c0: 31 c0                       	xor	eax, eax
14005a4c2: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a4c9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a4d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a4df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a4ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a4f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a500: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a505: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a50c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a512: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a51a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a523: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a52b: 49 89 d2                    	mov	r10, rdx
14005a52e: 4d 85 c8                    	test	r8, r9
14005a531: 4c 0f 44 d2                 	cmove	r10, rdx
14005a535: 45 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0xc0]
14005a53e: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a546: 48 05 00 01 00 00           	add	rax, 0x100
14005a54c: 4c 39 c0                    	cmp	rax, r8
14005a54f: 72 af                       	jb	0x14005a500 <flag_index_3_fixed_via+0x40>
14005a551: c5 f8 77                    	vzeroupper
14005a554: c3                          	ret

000000014005a580 <flag_index_3_moving_direct>:
14005a580: 31 c0                       	xor	eax, eax
14005a582: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a589: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a594: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a59f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a5aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a5b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a5c0: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a5c5: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a5cc: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a5d2: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a5da: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a5e3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a5eb: 49 89 d2                    	mov	r10, rdx
14005a5ee: 4c 85 c8                    	test	rax, r9
14005a5f1: 4c 0f 44 d2                 	cmove	r10, rdx
14005a5f5: 44 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0xc0]
14005a5fe: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a606: 48 05 00 01 00 00           	add	rax, 0x100
14005a60c: 4c 39 c0                    	cmp	rax, r8
14005a60f: 72 af                       	jb	0x14005a5c0 <flag_index_3_moving_direct+0x40>
14005a611: c5 f8 77                    	vzeroupper
14005a614: c3                          	ret

000000014005a640 <flag_index_3_moving_via>:
14005a640: 31 c0                       	xor	eax, eax
14005a642: 0f 1f 80 00 00 00 00        	nop	dword ptr [rax]
14005a649: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a654: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a65f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a66a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a675: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a680: 44 0f b6 1c 02              	movzx	r11d, byte ptr [rdx + rax]
14005a685: 62 f1 fd 48 6f 04 01        	vmovdqa64	zmm0, zmmword ptr [rcx + rax]
14005a68c: 44 0f b6 5c 02 40           	movzx	r11d, byte ptr [rdx + rax + 0x40]
14005a692: 62 f1 fd 48 6f 44 01 01     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x40]
14005a69a: 44 0f b6 9c 02 80 00 00 00  	movzx	r11d, byte ptr [rdx + rax + 0x80]
14005a6a3: 62 f1 fd 48 6f 44 01 02     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0x80]
14005a6ab: 49 89 d2                    	mov	r10, rdx
14005a6ae: 4c 85 c8                    	test	rax, r9
14005a6b1: 4c 0f 44 d2                 	cmove	r10, rdx
14005a6b5: 45 0f b6 9c 02 c0 00 00 00  	movzx	r11d, byte ptr [r10 + rax + 0xc0]
14005a6be: 62 f1 fd 48 6f 44 01 03     	vmovdqa64	zmm0, zmmword ptr [rcx + rax + 0xc0]
14005a6c6: 48 05 00 01 00 00           	add	rax, 0x100
14005a6cc: 4c 39 c0                    	cmp	rax, r8
14005a6cf: 72 af                       	jb	0x14005a680 <flag_index_3_moving_via+0x40>
14005a6d1: c5 f8 77                    	vzeroupper
14005a6d4: c3                          	ret

000000014005a700 <flag_pointer_0_fixed_direct>:
14005a700: 4c 89 c0                    	mov	rax, r8
14005a703: 49 01 c8                    	add	r8, rcx
14005a706: 0f 1f 00                    	nop	dword ptr [rax]
14005a709: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a714: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a71f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a72a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a735: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a740: 49 89 d2                    	mov	r10, rdx
14005a743: 4d 85 c8                    	test	r8, r9
14005a746: 4c 0f 44 d2                 	cmove	r10, rdx
14005a74a: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005a74e: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005a754: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005a759: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005a760: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005a768: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005a76f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005a777: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005a77e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005a785: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005a78c: 4c 39 c1                    	cmp	rcx, r8
14005a78f: 72 af                       	jb	0x14005a740 <flag_pointer_0_fixed_direct+0x40>
14005a791: c5 f8 77                    	vzeroupper
14005a794: c3                          	ret

000000014005a7c0 <flag_pointer_0_fixed_via>:
14005a7c0: 4c 89 c0                    	mov	rax, r8
14005a7c3: 49 01 c8                    	add	r8, rcx
14005a7c6: 0f 1f 00                    	nop	dword ptr [rax]
14005a7c9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a7d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a7df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a7ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a7f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a800: 49 89 d2                    	mov	r10, rdx
14005a803: 4d 85 c8                    	test	r8, r9
14005a806: 4c 0f 44 d2                 	cmove	r10, rdx
14005a80a: 45 0f b6 1a                 	movzx	r11d, byte ptr [r10]
14005a80e: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005a814: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005a819: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005a820: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005a828: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005a82f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005a837: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005a83e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005a845: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005a84c: 4c 39 c1                    	cmp	rcx, r8
14005a84f: 72 af                       	jb	0x14005a800 <flag_pointer_0_fixed_via+0x40>
14005a851: c5 f8 77                    	vzeroupper
14005a854: c3                          	ret

000000014005a880 <flag_pointer_0_moving_direct>:
14005a880: 4c 89 c0                    	mov	rax, r8
14005a883: 49 01 c8                    	add	r8, rcx
14005a886: 0f 1f 00                    	nop	dword ptr [rax]
14005a889: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a894: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a89f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a8aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a8b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a8c0: 49 89 d2                    	mov	r10, rdx
14005a8c3: 4c 85 c9                    	test	rcx, r9
14005a8c6: 4c 0f 44 d2                 	cmove	r10, rdx
14005a8ca: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005a8ce: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005a8d4: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005a8d9: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005a8e0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005a8e8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005a8ef: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005a8f7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005a8fe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005a905: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005a90c: 4c 39 c1                    	cmp	rcx, r8
14005a90f: 72 af                       	jb	0x14005a8c0 <flag_pointer_0_moving_direct+0x40>
14005a911: c5 f8 77                    	vzeroupper
14005a914: c3                          	ret

000000014005a940 <flag_pointer_0_moving_via>:
14005a940: 4c 89 c0                    	mov	rax, r8
14005a943: 49 01 c8                    	add	r8, rcx
14005a946: 0f 1f 00                    	nop	dword ptr [rax]
14005a949: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a954: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a95f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a96a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a975: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005a980: 49 89 d2                    	mov	r10, rdx
14005a983: 4c 85 c9                    	test	rcx, r9
14005a986: 4c 0f 44 d2                 	cmove	r10, rdx
14005a98a: 45 0f b6 1a                 	movzx	r11d, byte ptr [r10]
14005a98e: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005a994: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005a999: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005a9a0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005a9a8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005a9af: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005a9b7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005a9be: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005a9c5: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005a9cc: 4c 39 c1                    	cmp	rcx, r8
14005a9cf: 72 af                       	jb	0x14005a980 <flag_pointer_0_moving_via+0x40>
14005a9d1: c5 f8 77                    	vzeroupper
14005a9d4: c3                          	ret

000000014005aa00 <flag_pointer_1_fixed_direct>:
14005aa00: 4c 89 c0                    	mov	rax, r8
14005aa03: 49 01 c8                    	add	r8, rcx
14005aa06: 0f 1f 00                    	nop	dword ptr [rax]
14005aa09: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aa14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aa1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aa2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aa35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aa40: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005aa44: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005aa4a: 49 89 d2                    	mov	r10, rdx
14005aa4d: 4d 85 c8                    	test	r8, r9
14005aa50: 4c 0f 44 d2                 	cmove	r10, rdx
14005aa54: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005aa59: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005aa60: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005aa68: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005aa6f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005aa77: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005aa7e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005aa85: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005aa8c: 4c 39 c1                    	cmp	rcx, r8
14005aa8f: 72 af                       	jb	0x14005aa40 <flag_pointer_1_fixed_direct+0x40>
14005aa91: c5 f8 77                    	vzeroupper
14005aa94: c3                          	ret

000000014005aac0 <flag_pointer_1_fixed_via>:
14005aac0: 4c 89 c0                    	mov	rax, r8
14005aac3: 49 01 c8                    	add	r8, rcx
14005aac6: 0f 1f 00                    	nop	dword ptr [rax]
14005aac9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aad4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aadf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aaea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aaf5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ab00: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005ab04: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005ab0a: 49 89 d2                    	mov	r10, rdx
14005ab0d: 4d 85 c8                    	test	r8, r9
14005ab10: 4c 0f 44 d2                 	cmove	r10, rdx
14005ab14: 45 0f b6 5a 40              	movzx	r11d, byte ptr [r10 + 0x40]
14005ab19: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005ab20: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005ab28: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005ab2f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005ab37: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005ab3e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005ab45: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005ab4c: 4c 39 c1                    	cmp	rcx, r8
14005ab4f: 72 af                       	jb	0x14005ab00 <flag_pointer_1_fixed_via+0x40>
14005ab51: c5 f8 77                    	vzeroupper
14005ab54: c3                          	ret

000000014005ab80 <flag_pointer_1_moving_direct>:
14005ab80: 4c 89 c0                    	mov	rax, r8
14005ab83: 49 01 c8                    	add	r8, rcx
14005ab86: 0f 1f 00                    	nop	dword ptr [rax]
14005ab89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ab94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ab9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005abaa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005abb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005abc0: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005abc4: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005abca: 49 89 d2                    	mov	r10, rdx
14005abcd: 4c 85 c9                    	test	rcx, r9
14005abd0: 4c 0f 44 d2                 	cmove	r10, rdx
14005abd4: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005abd9: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005abe0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005abe8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005abef: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005abf7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005abfe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005ac05: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005ac0c: 4c 39 c1                    	cmp	rcx, r8
14005ac0f: 72 af                       	jb	0x14005abc0 <flag_pointer_1_moving_direct+0x40>
14005ac11: c5 f8 77                    	vzeroupper
14005ac14: c3                          	ret

000000014005ac40 <flag_pointer_1_moving_via>:
14005ac40: 4c 89 c0                    	mov	rax, r8
14005ac43: 49 01 c8                    	add	r8, rcx
14005ac46: 0f 1f 00                    	nop	dword ptr [rax]
14005ac49: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ac54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ac5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ac6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ac75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ac80: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005ac84: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005ac8a: 49 89 d2                    	mov	r10, rdx
14005ac8d: 4c 85 c9                    	test	rcx, r9
14005ac90: 4c 0f 44 d2                 	cmove	r10, rdx
14005ac94: 45 0f b6 5a 40              	movzx	r11d, byte ptr [r10 + 0x40]
14005ac99: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005aca0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005aca8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005acaf: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005acb7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005acbe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005acc5: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005accc: 4c 39 c1                    	cmp	rcx, r8
14005accf: 72 af                       	jb	0x14005ac80 <flag_pointer_1_moving_via+0x40>
14005acd1: c5 f8 77                    	vzeroupper
14005acd4: c3                          	ret

000000014005ad00 <flag_pointer_2_fixed_direct>:
14005ad00: 4c 89 c0                    	mov	rax, r8
14005ad03: 49 01 c8                    	add	r8, rcx
14005ad06: 0f 1f 00                    	nop	dword ptr [rax]
14005ad09: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ad14: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ad1f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ad2a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ad35: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ad40: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005ad44: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005ad4a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005ad4f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005ad56: 49 89 d2                    	mov	r10, rdx
14005ad59: 4d 85 c8                    	test	r8, r9
14005ad5c: 4c 0f 44 d2                 	cmove	r10, rdx
14005ad60: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005ad68: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005ad6f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005ad77: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005ad7e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005ad85: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005ad8c: 4c 39 c1                    	cmp	rcx, r8
14005ad8f: 72 af                       	jb	0x14005ad40 <flag_pointer_2_fixed_direct+0x40>
14005ad91: c5 f8 77                    	vzeroupper
14005ad94: c3                          	ret

000000014005adc0 <flag_pointer_2_fixed_via>:
14005adc0: 4c 89 c0                    	mov	rax, r8
14005adc3: 49 01 c8                    	add	r8, rcx
14005adc6: 0f 1f 00                    	nop	dword ptr [rax]
14005adc9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005add4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005addf: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005adea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005adf5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ae00: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005ae04: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005ae0a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005ae0f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005ae16: 49 89 d2                    	mov	r10, rdx
14005ae19: 4d 85 c8                    	test	r8, r9
14005ae1c: 4c 0f 44 d2                 	cmove	r10, rdx
14005ae20: 45 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [r10 + 0x80]
14005ae28: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005ae2f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005ae37: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005ae3e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005ae45: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005ae4c: 4c 39 c1                    	cmp	rcx, r8
14005ae4f: 72 af                       	jb	0x14005ae00 <flag_pointer_2_fixed_via+0x40>
14005ae51: c5 f8 77                    	vzeroupper
14005ae54: c3                          	ret

000000014005ae80 <flag_pointer_2_moving_direct>:
14005ae80: 4c 89 c0                    	mov	rax, r8
14005ae83: 49 01 c8                    	add	r8, rcx
14005ae86: 0f 1f 00                    	nop	dword ptr [rax]
14005ae89: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ae94: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005ae9f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aeaa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aeb5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005aec0: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005aec4: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005aeca: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005aecf: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005aed6: 49 89 d2                    	mov	r10, rdx
14005aed9: 4c 85 c9                    	test	rcx, r9
14005aedc: 4c 0f 44 d2                 	cmove	r10, rdx
14005aee0: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005aee8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005aeef: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005aef7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005aefe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005af05: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005af0c: 4c 39 c1                    	cmp	rcx, r8
14005af0f: 72 af                       	jb	0x14005aec0 <flag_pointer_2_moving_direct+0x40>
14005af11: c5 f8 77                    	vzeroupper
14005af14: c3                          	ret

000000014005af40 <flag_pointer_2_moving_via>:
14005af40: 4c 89 c0                    	mov	rax, r8
14005af43: 49 01 c8                    	add	r8, rcx
14005af46: 0f 1f 00                    	nop	dword ptr [rax]
14005af49: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005af54: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005af5f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005af6a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005af75: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005af80: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005af84: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005af8a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005af8f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005af96: 49 89 d2                    	mov	r10, rdx
14005af99: 4c 85 c9                    	test	rcx, r9
14005af9c: 4c 0f 44 d2                 	cmove	r10, rdx
14005afa0: 45 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [r10 + 0x80]
14005afa8: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005afaf: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005afb7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005afbe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005afc5: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005afcc: 4c 39 c1                    	cmp	rcx, r8
14005afcf: 72 af                       	jb	0x14005af80 <flag_pointer_2_moving_via+0x40>
14005afd1: c5 f8 77                    	vzeroupper
14005afd4: c3                          	ret

000000014005b000 <flag_pointer_3_fixed_direct>:
14005b000: 4c 89 c0                    	mov	rax, r8
14005b003: 49 01 c8                    	add	r8, rcx
14005b006: 0f 1f 00                    	nop	dword ptr [rax]
14005b009: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b014: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b01f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b02a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b035: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b040: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005b044: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005b04a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005b04f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005b056: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005b05e: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005b065: 49 89 d2                    	mov	r10, rdx
14005b068: 4d 85 c8                    	test	r8, r9
14005b06b: 4c 0f 44 d2                 	cmove	r10, rdx
14005b06f: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005b077: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005b07e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005b085: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005b08c: 4c 39 c1                    	cmp	rcx, r8
14005b08f: 72 af                       	jb	0x14005b040 <flag_pointer_3_fixed_direct+0x40>
14005b091: c5 f8 77                    	vzeroupper
14005b094: c3                          	ret

000000014005b0c0 <flag_pointer_3_fixed_via>:
14005b0c0: 4c 89 c0                    	mov	rax, r8
14005b0c3: 49 01 c8                    	add	r8, rcx
14005b0c6: 0f 1f 00                    	nop	dword ptr [rax]
14005b0c9: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b0d4: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b0df: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b0ea: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b0f5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b100: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005b104: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005b10a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005b10f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005b116: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005b11e: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005b125: 49 89 d2                    	mov	r10, rdx
14005b128: 4d 85 c8                    	test	r8, r9
14005b12b: 4c 0f 44 d2                 	cmove	r10, rdx
14005b12f: 45 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [r10 + 0xc0]
14005b137: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005b13e: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005b145: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005b14c: 4c 39 c1                    	cmp	rcx, r8
14005b14f: 72 af                       	jb	0x14005b100 <flag_pointer_3_fixed_via+0x40>
14005b151: c5 f8 77                    	vzeroupper
14005b154: c3                          	ret

000000014005b180 <flag_pointer_3_moving_direct>:
14005b180: 4c 89 c0                    	mov	rax, r8
14005b183: 49 01 c8                    	add	r8, rcx
14005b186: 0f 1f 00                    	nop	dword ptr [rax]
14005b189: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b194: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b19f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b1aa: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b1b5: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b1c0: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005b1c4: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005b1ca: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005b1cf: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005b1d6: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005b1de: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005b1e5: 49 89 d2                    	mov	r10, rdx
14005b1e8: 4c 85 c9                    	test	rcx, r9
14005b1eb: 4c 0f 44 d2                 	cmove	r10, rdx
14005b1ef: 44 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [rdx + 0xc0]
14005b1f7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005b1fe: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005b205: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005b20c: 4c 39 c1                    	cmp	rcx, r8
14005b20f: 72 af                       	jb	0x14005b1c0 <flag_pointer_3_moving_direct+0x40>
14005b211: c5 f8 77                    	vzeroupper
14005b214: c3                          	ret

000000014005b240 <flag_pointer_3_moving_via>:
14005b240: 4c 89 c0                    	mov	rax, r8
14005b243: 49 01 c8                    	add	r8, rcx
14005b246: 0f 1f 00                    	nop	dword ptr [rax]
14005b249: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b254: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b25f: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b26a: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b275: 66 66 2e 0f 1f 84 00 00 00 00 00    	nop	word ptr cs:[rax + rax]
14005b280: 44 0f b6 1a                 	movzx	r11d, byte ptr [rdx]
14005b284: 62 f1 fd 48 6f 01           	vmovdqa64	zmm0, zmmword ptr [rcx]
14005b28a: 44 0f b6 5a 40              	movzx	r11d, byte ptr [rdx + 0x40]
14005b28f: 62 f1 fd 48 6f 41 01        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x40]
14005b296: 44 0f b6 9a 80 00 00 00     	movzx	r11d, byte ptr [rdx + 0x80]
14005b29e: 62 f1 fd 48 6f 41 02        	vmovdqa64	zmm0, zmmword ptr [rcx + 0x80]
14005b2a5: 49 89 d2                    	mov	r10, rdx
14005b2a8: 4c 85 c9                    	test	rcx, r9
14005b2ab: 4c 0f 44 d2                 	cmove	r10, rdx
14005b2af: 45 0f b6 9a c0 00 00 00     	movzx	r11d, byte ptr [r10 + 0xc0]
14005b2b7: 62 f1 fd 48 6f 41 03        	vmovdqa64	zmm0, zmmword ptr [rcx + 0xc0]
14005b2be: 48 81 c1 00 01 00 00        	add	rcx, 0x100
14005b2c5: 48 81 c2 00 01 00 00        	add	rdx, 0x100
14005b2cc: 4c 39 c1                    	cmp	rcx, r8
14005b2cf: 72 af                       	jb	0x14005b280 <flag_pointer_3_moving_via+0x40>
14005b2d1: c5 f8 77                    	vzeroupper
14005b2d4: c3                          	ret

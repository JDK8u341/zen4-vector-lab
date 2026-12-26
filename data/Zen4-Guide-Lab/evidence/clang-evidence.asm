140017d20:     	vmovupd	zmm5, zmmword ptr [rcx + 0x40]
140017d27:     	vmovupd	zmm16, zmmword ptr [rcx + 0x80]
140017d2e:     	vmovupd	zmm4, zmmword ptr [rcx]
140017d34:     	vmovupd	zmm17, zmmword ptr [rcx + 0xc0]
140017d3b:     	vmovupd	zmm18, zmmword ptr [rcx + 0x5c0]
140017d42:     	add	rdx, -0x100
140017d49:     	vfmadd213pd	zmm5, zmm5, zmm1 # zmm5 = (zmm5 * zmm5) + zmm1
140017d4f:     	vmovupd	zmm1, zmmword ptr [rcx + 0x140]
140017d56:     	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140017d5c:     	vmovupd	zmm0, zmmword ptr [rcx + 0x100]
140017d63:     	vfmadd213pd	zmm4, zmm4, zmm2 # zmm4 = (zmm4 * zmm4) + zmm2
140017d69:     	vmovupd	zmm2, zmmword ptr [rcx + 0x180]
140017d70:     	vfmadd213pd	zmm17, zmm17, zmm3 # zmm17 = (zmm17 * zmm17) + zmm3
140017d76:     	vmovupd	zmm3, zmmword ptr [rcx + 0x1c0]
140017d7d:     	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140017d83:     	vmovupd	zmm5, zmmword ptr [rcx + 0x200]
140017d8a:     	vfmadd213pd	zmm0, zmm0, zmm4 # zmm0 = (zmm0 * zmm0) + zmm4
140017d90:     	vfmadd213pd	zmm2, zmm2, zmm16 # zmm2 = (zmm2 * zmm2) + zmm16
140017d96:     	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140017d9c:     	vmovupd	zmm16, zmmword ptr [rcx + 0x340]
140017da3:     	vmovupd	zmm17, zmmword ptr [rcx + 0x6c0]
140017daa:     	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140017db0:     	vmovupd	zmm0, zmmword ptr [rcx + 0x240]
140017db7:     	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140017dbd:     	vmovupd	zmm1, zmmword ptr [rcx + 0x280]
140017dc4:     	vfmadd213pd	zmm16, zmm16, zmm0 # zmm16 = (zmm16 * zmm16) + zmm0
140017dca:     	vmovupd	zmm0, zmmword ptr [rcx + 0x380]
140017dd1:     	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140017dd7:     	vmovupd	zmm2, zmmword ptr [rcx + 0x2c0]
140017dde:     	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140017de4:     	vmovupd	zmm1, zmmword ptr [rcx + 0x3c0]
140017deb:     	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140017df1:     	vmovupd	zmm3, zmmword ptr [rcx + 0x300]
140017df8:     	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140017dfe:     	vmovupd	zmm2, zmmword ptr [rcx + 0x400]
140017e05:     	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140017e0b:     	vmovupd	zmm5, zmmword ptr [rcx + 0x480]
140017e12:     	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140017e18:     	vmovupd	zmm3, zmmword ptr [rcx + 0x440]
140017e1f:     	vfmadd213pd	zmm5, zmm5, zmm0 # zmm5 = (zmm5 * zmm5) + zmm0
140017e25:     	vmovupd	zmm0, zmmword ptr [rcx + 0x4c0]
140017e2c:     	vfmadd213pd	zmm3, zmm3, zmm16 # zmm3 = (zmm3 * zmm3) + zmm16
140017e32:     	vmovupd	zmm16, zmmword ptr [rcx + 0x680]
140017e39:     	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140017e3f:     	vmovupd	zmm1, zmmword ptr [rcx + 0x500]
140017e46:     	vfmadd213pd	zmm18, zmm18, zmm0 # zmm18 = (zmm18 * zmm18) + zmm0
140017e4c:     	vmovupd	zmm0, zmmword ptr [rcx + 0x600]
140017e53:     	vfmadd213pd	zmm1, zmm1, zmm2 # zmm1 = (zmm1 * zmm1) + zmm2
140017e59:     	vmovupd	zmm2, zmmword ptr [rcx + 0x540]
140017e60:     	vfmadd213pd	zmm17, zmm17, zmm18 # zmm17 = (zmm17 * zmm17) + zmm18
140017e66:     	vfmadd213pd	zmm0, zmm0, zmm1 # zmm0 = (zmm0 * zmm0) + zmm1
140017e6c:     	vmovupd	zmm1, zmmword ptr [rcx + 0x740]
140017e73:     	vfmadd213pd	zmm2, zmm2, zmm3 # zmm2 = (zmm2 * zmm2) + zmm3
140017e79:     	vmovupd	zmm3, zmmword ptr [rcx + 0x580]
140017e80:     	vfmadd213pd	zmm3, zmm3, zmm5 # zmm3 = (zmm3 * zmm3) + zmm5
140017e86:     	vmovupd	zmm5, zmmword ptr [rcx + 0x640]
140017e8d:     	vfmadd213pd	zmm16, zmm16, zmm3 # zmm16 = (zmm16 * zmm16) + zmm3
140017e93:     	vmovupd	zmm3, zmmword ptr [rcx + 0x7c0]
140017e9a:     	vfmadd213pd	zmm5, zmm5, zmm2 # zmm5 = (zmm5 * zmm5) + zmm2
140017ea0:     	vmovupd	zmm2, zmmword ptr [rcx + 0x700]
140017ea7:     	vfmadd213pd	zmm1, zmm1, zmm5 # zmm1 = (zmm1 * zmm1) + zmm5
140017ead:     	vfmadd213pd	zmm3, zmm3, zmm17 # zmm3 = (zmm3 * zmm3) + zmm17
140017eb3:     	vfmadd213pd	zmm2, zmm2, zmm0 # zmm2 = (zmm2 * zmm2) + zmm0
140017eb9:     	vmovupd	zmm0, zmmword ptr [rcx + 0x780]
140017ec0:     	add	rcx, 0x800
140017ec7:     	vfmadd213pd	zmm0, zmm0, zmm16 # zmm0 = (zmm0 * zmm0) + zmm16
140017ecd:     	cmp	rdx, 0x1f
140017ed1:     	ja	0x140017d20 <.text+0x16d20>

1400190e0:     	vmovupd	zmm4, zmmword ptr [rcx]
1400190e6:     	vmovupd	zmm5, zmmword ptr [rcx + 0x40]
1400190ed:     	vmovupd	zmm16, zmmword ptr [rcx + 0x80]
1400190f4:     	vmovupd	zmm17, zmmword ptr [rcx + 0xc0]
1400190fb:     	add	rcx, 0x100
140019102:     	add	rdx, -0x20
140019106:     	vfmadd231pd	zmm2, zmm4, zmm4 # zmm2 = (zmm4 * zmm4) + zmm2
14001910c:     	vfmadd231pd	zmm1, zmm5, zmm5 # zmm1 = (zmm5 * zmm5) + zmm1
140019112:     	vfmadd231pd	zmm0, zmm16, zmm16 # zmm0 = (zmm16 * zmm16) + zmm0
140019118:     	vfmadd231pd	zmm3, zmm17, zmm17 # zmm3 = (zmm17 * zmm17) + zmm3
14001911e:     	cmp	rdx, 0x1f
140019122:     	ja	0x1400190e0 <.text+0x180e0>

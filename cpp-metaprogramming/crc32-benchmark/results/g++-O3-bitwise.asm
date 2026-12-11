
g++-O3-bitwise:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401e10 <update_crc>:
  401e10:	48 85 d2             	test   rdx,rdx
  401e13:	0f 84 9d 00 00 00    	je     401eb6 <update_crc+0xa6>
  401e19:	48 89 f1             	mov    rcx,rsi
  401e1c:	48 8d 34 16          	lea    rsi,[rsi+rdx*1]
  401e20:	0f b6 01             	movzx  eax,BYTE PTR [rcx]
  401e23:	31 f8                	xor    eax,edi
  401e25:	89 c2                	mov    edx,eax
  401e27:	83 e0 01             	and    eax,0x1
  401e2a:	f7 d8                	neg    eax
  401e2c:	d1 ea                	shr    edx,1
  401e2e:	25 20 83 b8 ed       	and    eax,0xedb88320
  401e33:	31 c2                	xor    edx,eax
  401e35:	89 d0                	mov    eax,edx
  401e37:	83 e2 01             	and    edx,0x1
  401e3a:	f7 da                	neg    edx
  401e3c:	d1 e8                	shr    eax,1
  401e3e:	81 e2 20 83 b8 ed    	and    edx,0xedb88320
  401e44:	31 d0                	xor    eax,edx
  401e46:	89 c2                	mov    edx,eax
  401e48:	83 e0 01             	and    eax,0x1
  401e4b:	f7 d8                	neg    eax
  401e4d:	d1 ea                	shr    edx,1
  401e4f:	25 20 83 b8 ed       	and    eax,0xedb88320
  401e54:	31 c2                	xor    edx,eax
  401e56:	89 d0                	mov    eax,edx
  401e58:	83 e2 01             	and    edx,0x1
  401e5b:	f7 da                	neg    edx
  401e5d:	d1 e8                	shr    eax,1
  401e5f:	81 e2 20 83 b8 ed    	and    edx,0xedb88320
  401e65:	31 d0                	xor    eax,edx
  401e67:	89 c2                	mov    edx,eax
  401e69:	83 e0 01             	and    eax,0x1
  401e6c:	f7 d8                	neg    eax
  401e6e:	d1 ea                	shr    edx,1
  401e70:	25 20 83 b8 ed       	and    eax,0xedb88320
  401e75:	31 c2                	xor    edx,eax
  401e77:	89 d0                	mov    eax,edx
  401e79:	83 e2 01             	and    edx,0x1
  401e7c:	f7 da                	neg    edx
  401e7e:	d1 e8                	shr    eax,1
  401e80:	81 e2 20 83 b8 ed    	and    edx,0xedb88320
  401e86:	31 d0                	xor    eax,edx
  401e88:	89 c2                	mov    edx,eax
  401e8a:	d1 ea                	shr    edx,1
  401e8c:	83 e0 01             	and    eax,0x1
  401e8f:	48 83 c1 01          	add    rcx,0x1
  401e93:	f7 d8                	neg    eax
  401e95:	25 20 83 b8 ed       	and    eax,0xedb88320
  401e9a:	31 c2                	xor    edx,eax
  401e9c:	89 d7                	mov    edi,edx
  401e9e:	83 e2 01             	and    edx,0x1
  401ea1:	f7 da                	neg    edx
  401ea3:	d1 ef                	shr    edi,1
  401ea5:	81 e2 20 83 b8 ed    	and    edx,0xedb88320
  401eab:	31 d7                	xor    edi,edx
  401ead:	48 39 f1             	cmp    rcx,rsi
  401eb0:	0f 85 6a ff ff ff    	jne    401e20 <update_crc+0x10>
  401eb6:	89 f8                	mov    eax,edi
  401eb8:	c3                   	ret

Disassembly of section .fini:


g++-O3-bitwise:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401e00 <prepare_crc>:
  401e00:	31 c0                	xor    eax,eax
  401e02:	c3                   	ret

Disassembly of section .fini:

0000000000401e00 0000000000000003 T prepare_crc
0000000000401e10 00000000000000a9 T update_crc
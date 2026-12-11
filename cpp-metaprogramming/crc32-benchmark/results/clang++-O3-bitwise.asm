
clang++-O3-bitwise:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401df0 <update_crc>:
  401df0:	89 f8                	mov    eax,edi
  401df2:	48 85 d2             	test   rdx,rdx
  401df5:	0f 84 a1 00 00 00    	je     401e9c <update_crc+0xac>
  401dfb:	31 c9                	xor    ecx,ecx
  401dfd:	66 0f 6f 05 9b 10 00 	movdqa xmm0,XMMWORD PTR [rip+0x109b]        # 402ea0 <_ZNSt8__detail31__from_chars_alnum_to_val_tableILb0EE5valueE+0x104>
  401e04:	00 
  401e05:	66 0f 6f 0d a3 10 00 	movdqa xmm1,XMMWORD PTR [rip+0x10a3]        # 402eb0 <_ZNSt8__detail31__from_chars_alnum_to_val_tableILb0EE5valueE+0x114>
  401e0c:	00 
  401e0d:	0f 1f 00             	nop    DWORD PTR [rax]
  401e10:	0f b6 3c 0e          	movzx  edi,BYTE PTR [rsi+rcx*1]
  401e14:	31 c7                	xor    edi,eax
  401e16:	41 89 f8             	mov    r8d,edi
  401e19:	41 d1 e8             	shr    r8d,1
  401e1c:	89 f8                	mov    eax,edi
  401e1e:	83 e0 01             	and    eax,0x1
  401e21:	f7 d8                	neg    eax
  401e23:	25 20 83 b8 ed       	and    eax,0xedb88320
  401e28:	44 31 c0             	xor    eax,r8d
  401e2b:	41 89 c0             	mov    r8d,eax
  401e2e:	41 d1 e8             	shr    r8d,1
  401e31:	66 0f 6e d7          	movd   xmm2,edi
  401e35:	c1 e7 1e             	shl    edi,0x1e
  401e38:	c1 ff 1f             	sar    edi,0x1f
  401e3b:	81 e7 20 83 b8 ed    	and    edi,0xedb88320
  401e41:	44 31 c7             	xor    edi,r8d
  401e44:	41 89 f8             	mov    r8d,edi
  401e47:	41 c1 e8 06          	shr    r8d,0x6
  401e4b:	66 0f 70 d2 00       	pshufd xmm2,xmm2,0x0
  401e50:	66 0f db d0          	pand   xmm2,xmm0
  401e54:	66 0f 76 d0          	pcmpeqd xmm2,xmm0
  401e58:	66 0f db d1          	pand   xmm2,xmm1
  401e5c:	c1 e0 1a             	shl    eax,0x1a
  401e5f:	c1 f8 1f             	sar    eax,0x1f
  401e62:	25 90 41 dc 76       	and    eax,0x76dc4190
  401e67:	c1 e7 1a             	shl    edi,0x1a
  401e6a:	c1 ff 1f             	sar    edi,0x1f
  401e6d:	81 e7 20 83 b8 ed    	and    edi,0xedb88320
  401e73:	44 31 c7             	xor    edi,r8d
  401e76:	31 c7                	xor    edi,eax
  401e78:	66 0f 70 da ee       	pshufd xmm3,xmm2,0xee
  401e7d:	66 0f ef da          	pxor   xmm3,xmm2
  401e81:	66 0f 70 d3 55       	pshufd xmm2,xmm3,0x55
  401e86:	66 0f ef d3          	pxor   xmm2,xmm3
  401e8a:	66 0f 7e d0          	movd   eax,xmm2
  401e8e:	31 f8                	xor    eax,edi
  401e90:	48 ff c1             	inc    rcx
  401e93:	48 39 ca             	cmp    rdx,rcx
  401e96:	0f 85 74 ff ff ff    	jne    401e10 <update_crc+0x20>
  401e9c:	c3                   	ret

Disassembly of section .fini:


clang++-O3-bitwise:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401de0 <prepare_crc>:
  401de0:	31 c0                	xor    eax,eax
  401de2:	c3                   	ret

Disassembly of section .fini:

0000000000401de0 0000000000000003 T prepare_crc
0000000000401df0 00000000000000ad T update_crc

g++-O3-runtime_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401fe0 <update_crc>:
  401fe0:	49 89 c8             	mov    r8,rcx
  401fe3:	48 85 d2             	test   rdx,rdx
  401fe6:	74 38                	je     402020 <update_crc+0x40>
  401fe8:	48 01 f2             	add    rdx,rsi
  401feb:	89 f8                	mov    eax,edi
  401fed:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  401ff4:	00 
  401ff5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  401ffc:	00 00 00 00 
  402000:	89 c1                	mov    ecx,eax
  402002:	32 06                	xor    al,BYTE PTR [rsi]
  402004:	48 83 c6 01          	add    rsi,0x1
  402008:	0f b6 c0             	movzx  eax,al
  40200b:	c1 e9 08             	shr    ecx,0x8
  40200e:	41 33 0c 80          	xor    ecx,DWORD PTR [r8+rax*4]
  402012:	89 c8                	mov    eax,ecx
  402014:	48 39 f2             	cmp    rdx,rsi
  402017:	75 e7                	jne    402000 <update_crc+0x20>
  402019:	c3                   	ret
  40201a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  402020:	89 f8                	mov    eax,edi
  402022:	c3                   	ret

Disassembly of section .fini:


g++-O3-runtime_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401e00 <prepare_crc>:
  401e00:	66 0f 6e f6          	movd   xmm6,esi
  401e04:	66 0f 76 db          	pcmpeqd xmm3,xmm3
  401e08:	b9 04 00 00 00       	mov    ecx,0x4
  401e0d:	48 89 f8             	mov    rax,rdi
  401e10:	66 0f 70 d6 00       	pshufd xmm2,xmm6,0x0
  401e15:	66 0f 6f e2          	movdqa xmm4,xmm2
  401e19:	66 0f 6e f1          	movd   xmm6,ecx
  401e1d:	66 0f 6f 2d 1b 21 00 	movdqa xmm5,XMMWORD PTR [rip+0x211b]        # 403f40 <_ZNSt8__detail31__from_chars_alnum_to_val_tableILb0EE5valueE+0x100>
  401e24:	00 
  401e25:	66 0f 73 d4 20       	psrlq  xmm4,0x20
  401e2a:	66 0f 72 d3 1f       	psrld  xmm3,0x1f
  401e2f:	66 0f 70 f6 00       	pshufd xmm6,xmm6,0x0
  401e34:	48 8d 97 00 04 00 00 	lea    rdx,[rdi+0x400]
  401e3b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  401e40:	66 0f 6f cd          	movdqa xmm1,xmm5
  401e44:	48 83 c0 10          	add    rax,0x10
  401e48:	66 0f db cb          	pand   xmm1,xmm3
  401e4c:	66 0f 6f c1          	movdqa xmm0,xmm1
  401e50:	66 0f 73 d1 20       	psrlq  xmm1,0x20
  401e55:	66 0f f4 c2          	pmuludq xmm0,xmm2
  401e59:	66 0f f4 cc          	pmuludq xmm1,xmm4
  401e5d:	66 0f 70 c0 08       	pshufd xmm0,xmm0,0x8
  401e62:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
  401e67:	66 0f 62 c1          	punpckldq xmm0,xmm1
  401e6b:	66 0f 6f cd          	movdqa xmm1,xmm5
  401e6f:	66 0f fe ee          	paddd  xmm5,xmm6
  401e73:	66 0f 72 d1 01       	psrld  xmm1,0x1
  401e78:	66 0f ef c1          	pxor   xmm0,xmm1
  401e7c:	66 0f 6f f8          	movdqa xmm7,xmm0
  401e80:	66 0f 72 d0 01       	psrld  xmm0,0x1
  401e85:	66 0f db fb          	pand   xmm7,xmm3
  401e89:	66 0f 6f cf          	movdqa xmm1,xmm7
  401e8d:	66 0f 73 d7 20       	psrlq  xmm7,0x20
  401e92:	66 0f f4 ca          	pmuludq xmm1,xmm2
  401e96:	66 0f f4 fc          	pmuludq xmm7,xmm4
  401e9a:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
  401e9f:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401ea4:	66 0f 62 cf          	punpckldq xmm1,xmm7
  401ea8:	66 0f ef c8          	pxor   xmm1,xmm0
  401eac:	66 0f 6f f9          	movdqa xmm7,xmm1
  401eb0:	66 0f 72 d1 01       	psrld  xmm1,0x1
  401eb5:	66 0f db fb          	pand   xmm7,xmm3
  401eb9:	66 0f 6f c7          	movdqa xmm0,xmm7
  401ebd:	66 0f 73 d7 20       	psrlq  xmm7,0x20
  401ec2:	66 0f f4 c2          	pmuludq xmm0,xmm2
  401ec6:	66 0f f4 fc          	pmuludq xmm7,xmm4
  401eca:	66 0f 70 c0 08       	pshufd xmm0,xmm0,0x8
  401ecf:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401ed4:	66 0f 62 c7          	punpckldq xmm0,xmm7
  401ed8:	66 0f ef c1          	pxor   xmm0,xmm1
  401edc:	66 0f 6f f8          	movdqa xmm7,xmm0
  401ee0:	66 0f 72 d0 01       	psrld  xmm0,0x1
  401ee5:	66 0f db fb          	pand   xmm7,xmm3
  401ee9:	66 0f 6f cf          	movdqa xmm1,xmm7
  401eed:	66 0f 73 d7 20       	psrlq  xmm7,0x20
  401ef2:	66 0f f4 ca          	pmuludq xmm1,xmm2
  401ef6:	66 0f f4 fc          	pmuludq xmm7,xmm4
  401efa:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
  401eff:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401f04:	66 0f 62 cf          	punpckldq xmm1,xmm7
  401f08:	66 0f ef c8          	pxor   xmm1,xmm0
  401f0c:	66 0f 6f f9          	movdqa xmm7,xmm1
  401f10:	66 0f 72 d1 01       	psrld  xmm1,0x1
  401f15:	66 0f db fb          	pand   xmm7,xmm3
  401f19:	66 0f 6f c7          	movdqa xmm0,xmm7
  401f1d:	66 0f 73 d7 20       	psrlq  xmm7,0x20
  401f22:	66 0f f4 c2          	pmuludq xmm0,xmm2
  401f26:	66 0f f4 fc          	pmuludq xmm7,xmm4
  401f2a:	66 0f 70 c0 08       	pshufd xmm0,xmm0,0x8
  401f2f:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401f34:	66 0f 62 c7          	punpckldq xmm0,xmm7
  401f38:	66 0f ef c1          	pxor   xmm0,xmm1
  401f3c:	66 0f 6f f8          	movdqa xmm7,xmm0
  401f40:	66 0f 72 d0 01       	psrld  xmm0,0x1
  401f45:	66 0f db fb          	pand   xmm7,xmm3
  401f49:	66 0f 6f cf          	movdqa xmm1,xmm7
  401f4d:	66 0f 73 d7 20       	psrlq  xmm7,0x20
  401f52:	66 0f f4 ca          	pmuludq xmm1,xmm2
  401f56:	66 0f f4 fc          	pmuludq xmm7,xmm4
  401f5a:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
  401f5f:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401f64:	66 0f 62 cf          	punpckldq xmm1,xmm7
  401f68:	66 0f ef c8          	pxor   xmm1,xmm0
  401f6c:	66 0f 6f f9          	movdqa xmm7,xmm1
  401f70:	66 0f 72 d1 01       	psrld  xmm1,0x1
  401f75:	66 0f db fb          	pand   xmm7,xmm3
  401f79:	66 0f 6f c7          	movdqa xmm0,xmm7
  401f7d:	66 0f 73 d7 20       	psrlq  xmm7,0x20
  401f82:	66 0f f4 c2          	pmuludq xmm0,xmm2
  401f86:	66 0f f4 fc          	pmuludq xmm7,xmm4
  401f8a:	66 0f 70 c0 08       	pshufd xmm0,xmm0,0x8
  401f8f:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401f94:	66 0f 62 c7          	punpckldq xmm0,xmm7
  401f98:	66 0f ef c1          	pxor   xmm0,xmm1
  401f9c:	66 0f 6f c8          	movdqa xmm1,xmm0
  401fa0:	66 0f 72 d0 01       	psrld  xmm0,0x1
  401fa5:	66 0f db cb          	pand   xmm1,xmm3
  401fa9:	66 0f 6f f9          	movdqa xmm7,xmm1
  401fad:	66 0f 73 d1 20       	psrlq  xmm1,0x20
  401fb2:	66 0f f4 fa          	pmuludq xmm7,xmm2
  401fb6:	66 0f f4 cc          	pmuludq xmm1,xmm4
  401fba:	66 0f 70 ff 08       	pshufd xmm7,xmm7,0x8
  401fbf:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
  401fc4:	66 0f 62 f9          	punpckldq xmm7,xmm1
  401fc8:	66 0f ef c7          	pxor   xmm0,xmm7
  401fcc:	0f 11 40 f0          	movups XMMWORD PTR [rax-0x10],xmm0
  401fd0:	48 39 d0             	cmp    rax,rdx
  401fd3:	0f 85 67 fe ff ff    	jne    401e40 <prepare_crc+0x40>
  401fd9:	48 89 f8             	mov    rax,rdi
  401fdc:	c3                   	ret

Disassembly of section .fini:

0000000000401e00 00000000000001dd T prepare_crc
0000000000401fe0 0000000000000043 T update_crc
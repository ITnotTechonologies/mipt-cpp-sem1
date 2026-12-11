
clang++-O3-runtime_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401f00 <update_crc>:
  401f00:	89 f8                	mov    eax,edi
  401f02:	48 85 d2             	test   rdx,rdx
  401f05:	74 5b                	je     401f62 <update_crc+0x62>
  401f07:	48 83 fa 01          	cmp    rdx,0x1
  401f0b:	75 04                	jne    401f11 <update_crc+0x11>
  401f0d:	31 ff                	xor    edi,edi
  401f0f:	eb 41                	jmp    401f52 <update_crc+0x52>
  401f11:	49 89 d0             	mov    r8,rdx
  401f14:	49 83 e0 fe          	and    r8,0xfffffffffffffffe
  401f18:	31 ff                	xor    edi,edi
  401f1a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401f20:	41 89 c1             	mov    r9d,eax
  401f23:	41 c1 e9 08          	shr    r9d,0x8
  401f27:	32 04 3e             	xor    al,BYTE PTR [rsi+rdi*1]
  401f2a:	0f b6 c0             	movzx  eax,al
  401f2d:	44 33 0c 81          	xor    r9d,DWORD PTR [rcx+rax*4]
  401f31:	44 89 c8             	mov    eax,r9d
  401f34:	c1 e8 08             	shr    eax,0x8
  401f37:	44 32 4c 3e 01       	xor    r9b,BYTE PTR [rsi+rdi*1+0x1]
  401f3c:	45 0f b6 c9          	movzx  r9d,r9b
  401f40:	42 33 04 89          	xor    eax,DWORD PTR [rcx+r9*4]
  401f44:	48 83 c7 02          	add    rdi,0x2
  401f48:	49 39 f8             	cmp    r8,rdi
  401f4b:	75 d3                	jne    401f20 <update_crc+0x20>
  401f4d:	f6 c2 01             	test   dl,0x1
  401f50:	74 10                	je     401f62 <update_crc+0x62>
  401f52:	89 c2                	mov    edx,eax
  401f54:	c1 ea 08             	shr    edx,0x8
  401f57:	32 04 3e             	xor    al,BYTE PTR [rsi+rdi*1]
  401f5a:	0f b6 c0             	movzx  eax,al
  401f5d:	33 14 81             	xor    edx,DWORD PTR [rcx+rax*4]
  401f60:	89 d0                	mov    eax,edx
  401f62:	c3                   	ret

Disassembly of section .fini:


clang++-O3-runtime_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401de0 <prepare_crc>:
  401de0:	48 89 f8             	mov    rax,rdi
  401de3:	66 0f 6e c6          	movd   xmm0,esi
  401de7:	66 0f 70 c0 00       	pshufd xmm0,xmm0,0x0
  401dec:	66 0f 6f 0d ac 10 00 	movdqa xmm1,XMMWORD PTR [rip+0x10ac]        # 402ea0 <_ZNSt8__detail31__from_chars_alnum_to_val_tableILb0EE5valueE+0x104>
  401df3:	00 
  401df4:	31 c9                	xor    ecx,ecx
  401df6:	66 0f 6f 15 b2 10 00 	movdqa xmm2,XMMWORD PTR [rip+0x10b2]        # 402eb0 <_ZNSt8__detail31__from_chars_alnum_to_val_tableILb0EE5valueE+0x114>
  401dfd:	00 
  401dfe:	66 90                	xchg   ax,ax
  401e00:	66 0f 6f e1          	movdqa xmm4,xmm1
  401e04:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401e09:	66 0f 6f d9          	movdqa xmm3,xmm1
  401e0d:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401e12:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401e17:	66 0f db d8          	pand   xmm3,xmm0
  401e1b:	66 0f ef dc          	pxor   xmm3,xmm4
  401e1f:	66 0f 6f e3          	movdqa xmm4,xmm3
  401e23:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401e28:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401e2d:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401e32:	66 0f db d8          	pand   xmm3,xmm0
  401e36:	66 0f ef dc          	pxor   xmm3,xmm4
  401e3a:	66 0f 6f e3          	movdqa xmm4,xmm3
  401e3e:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401e43:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401e48:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401e4d:	66 0f db d8          	pand   xmm3,xmm0
  401e51:	66 0f ef dc          	pxor   xmm3,xmm4
  401e55:	66 0f 6f e3          	movdqa xmm4,xmm3
  401e59:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401e5e:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401e63:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401e68:	66 0f db d8          	pand   xmm3,xmm0
  401e6c:	66 0f ef dc          	pxor   xmm3,xmm4
  401e70:	66 0f 6f e3          	movdqa xmm4,xmm3
  401e74:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401e79:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401e7e:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401e83:	66 0f db d8          	pand   xmm3,xmm0
  401e87:	66 0f ef dc          	pxor   xmm3,xmm4
  401e8b:	66 0f 6f e3          	movdqa xmm4,xmm3
  401e8f:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401e94:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401e99:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401e9e:	66 0f db d8          	pand   xmm3,xmm0
  401ea2:	66 0f ef dc          	pxor   xmm3,xmm4
  401ea6:	66 0f 6f e3          	movdqa xmm4,xmm3
  401eaa:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401eaf:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401eb4:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401eb9:	66 0f db d8          	pand   xmm3,xmm0
  401ebd:	66 0f ef dc          	pxor   xmm3,xmm4
  401ec1:	66 0f 6f e3          	movdqa xmm4,xmm3
  401ec5:	66 0f 72 d4 01       	psrld  xmm4,0x1
  401eca:	66 0f 72 f3 1f       	pslld  xmm3,0x1f
  401ecf:	66 0f 72 e3 1f       	psrad  xmm3,0x1f
  401ed4:	66 0f db d8          	pand   xmm3,xmm0
  401ed8:	66 0f ef dc          	pxor   xmm3,xmm4
  401edc:	f3 0f 7f 1c 88       	movdqu XMMWORD PTR [rax+rcx*4],xmm3
  401ee1:	48 83 c1 04          	add    rcx,0x4
  401ee5:	66 0f fe ca          	paddd  xmm1,xmm2
  401ee9:	48 81 f9 00 01 00 00 	cmp    rcx,0x100
  401ef0:	0f 85 0a ff ff ff    	jne    401e00 <prepare_crc+0x20>
  401ef6:	c3                   	ret

Disassembly of section .fini:

0000000000401de0 0000000000000117 T prepare_crc
0000000000401f00 0000000000000063 T update_crc
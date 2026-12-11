
g++-O2-runtime_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401990 <update_crc>:
  401990:	49 89 c8             	mov    r8,rcx
  401993:	48 85 d2             	test   rdx,rdx
  401996:	74 28                	je     4019c0 <update_crc+0x30>
  401998:	48 01 f2             	add    rdx,rsi
  40199b:	89 f8                	mov    eax,edi
  40199d:	0f 1f 00             	nop    DWORD PTR [rax]
  4019a0:	89 c1                	mov    ecx,eax
  4019a2:	32 06                	xor    al,BYTE PTR [rsi]
  4019a4:	48 83 c6 01          	add    rsi,0x1
  4019a8:	0f b6 c0             	movzx  eax,al
  4019ab:	c1 e9 08             	shr    ecx,0x8
  4019ae:	41 33 0c 80          	xor    ecx,DWORD PTR [r8+rax*4]
  4019b2:	89 c8                	mov    eax,ecx
  4019b4:	48 39 f2             	cmp    rdx,rsi
  4019b7:	75 e7                	jne    4019a0 <update_crc+0x10>
  4019b9:	c3                   	ret
  4019ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4019c0:	89 f8                	mov    eax,edi
  4019c2:	c3                   	ret

Disassembly of section .fini:


g++-O2-runtime_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

00000000004018c0 <prepare_crc>:
  4018c0:	66 0f 6e fe          	movd   xmm7,esi
  4018c4:	66 0f 76 e4          	pcmpeqd xmm4,xmm4
  4018c8:	b8 04 00 00 00       	mov    eax,0x4
  4018cd:	48 89 fa             	mov    rdx,rdi
  4018d0:	66 0f 70 df 00       	pshufd xmm3,xmm7,0x0
  4018d5:	66 0f 6f eb          	movdqa xmm5,xmm3
  4018d9:	66 0f 6e f8          	movd   xmm7,eax
  4018dd:	66 0f 6f 35 5b 16 00 	movdqa xmm6,XMMWORD PTR [rip+0x165b]        # 402f40 <_ZNSt8__detail31__from_chars_alnum_to_val_tableILb0EE5valueE+0x100>
  4018e4:	00 
  4018e5:	66 0f 73 d5 20       	psrlq  xmm5,0x20
  4018ea:	66 0f 72 d4 1f       	psrld  xmm4,0x1f
  4018ef:	66 0f 70 ff 00       	pshufd xmm7,xmm7,0x0
  4018f4:	48 8d 8f 00 04 00 00 	lea    rcx,[rdi+0x400]
  4018fb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  401900:	66 0f 6f d6          	movdqa xmm2,xmm6
  401904:	b8 08 00 00 00       	mov    eax,0x8
  401909:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  401910:	00 00 00 00 
  401914:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  40191b:	00 00 00 00 
  40191f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  401926:	00 00 00 00 
  40192a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  401931:	00 00 00 00 
  401935:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  40193c:	00 00 00 00 
  401940:	66 0f 6f c2          	movdqa xmm0,xmm2
  401944:	66 0f 72 d2 01       	psrld  xmm2,0x1
  401949:	66 0f db c4          	pand   xmm0,xmm4
  40194d:	66 0f 6f c8          	movdqa xmm1,xmm0
  401951:	66 0f 73 d0 20       	psrlq  xmm0,0x20
  401956:	66 0f f4 cb          	pmuludq xmm1,xmm3
  40195a:	66 0f f4 c5          	pmuludq xmm0,xmm5
  40195e:	66 0f 70 c9 08       	pshufd xmm1,xmm1,0x8
  401963:	66 0f 70 c0 08       	pshufd xmm0,xmm0,0x8
  401968:	66 0f 62 c8          	punpckldq xmm1,xmm0
  40196c:	66 0f ef d1          	pxor   xmm2,xmm1
  401970:	83 e8 01             	sub    eax,0x1
  401973:	75 cb                	jne    401940 <prepare_crc+0x80>
  401975:	0f 11 12             	movups XMMWORD PTR [rdx],xmm2
  401978:	48 83 c2 10          	add    rdx,0x10
  40197c:	66 0f fe f7          	paddd  xmm6,xmm7
  401980:	48 39 d1             	cmp    rcx,rdx
  401983:	0f 85 77 ff ff ff    	jne    401900 <prepare_crc+0x40>
  401989:	48 89 f8             	mov    rax,rdi
  40198c:	c3                   	ret

Disassembly of section .fini:

00000000004018c0 00000000000000cd T prepare_crc
0000000000401990 0000000000000033 T update_crc
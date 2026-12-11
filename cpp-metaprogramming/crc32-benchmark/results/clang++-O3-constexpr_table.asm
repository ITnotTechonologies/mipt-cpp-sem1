
clang++-O3-constexpr_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401df0 <update_crc>:
  401df0:	89 f8                	mov    eax,edi
  401df2:	48 85 d2             	test   rdx,rdx
  401df5:	74 5b                	je     401e52 <update_crc+0x62>
  401df7:	48 83 fa 01          	cmp    rdx,0x1
  401dfb:	75 04                	jne    401e01 <update_crc+0x11>
  401dfd:	31 ff                	xor    edi,edi
  401dff:	eb 41                	jmp    401e42 <update_crc+0x52>
  401e01:	49 89 d0             	mov    r8,rdx
  401e04:	49 83 e0 fe          	and    r8,0xfffffffffffffffe
  401e08:	31 ff                	xor    edi,edi
  401e0a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401e10:	41 89 c1             	mov    r9d,eax
  401e13:	41 c1 e9 08          	shr    r9d,0x8
  401e17:	32 04 3e             	xor    al,BYTE PTR [rsi+rdi*1]
  401e1a:	0f b6 c0             	movzx  eax,al
  401e1d:	44 33 0c 81          	xor    r9d,DWORD PTR [rcx+rax*4]
  401e21:	44 89 c8             	mov    eax,r9d
  401e24:	c1 e8 08             	shr    eax,0x8
  401e27:	44 32 4c 3e 01       	xor    r9b,BYTE PTR [rsi+rdi*1+0x1]
  401e2c:	45 0f b6 c9          	movzx  r9d,r9b
  401e30:	42 33 04 89          	xor    eax,DWORD PTR [rcx+r9*4]
  401e34:	48 83 c7 02          	add    rdi,0x2
  401e38:	49 39 f8             	cmp    r8,rdi
  401e3b:	75 d3                	jne    401e10 <update_crc+0x20>
  401e3d:	f6 c2 01             	test   dl,0x1
  401e40:	74 10                	je     401e52 <update_crc+0x62>
  401e42:	89 c2                	mov    edx,eax
  401e44:	c1 ea 08             	shr    edx,0x8
  401e47:	32 04 3e             	xor    al,BYTE PTR [rsi+rdi*1]
  401e4a:	0f b6 c0             	movzx  eax,al
  401e4d:	33 14 81             	xor    edx,DWORD PTR [rcx+rax*4]
  401e50:	89 d0                	mov    eax,edx
  401e52:	c3                   	ret

Disassembly of section .fini:


clang++-O3-constexpr_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401de0 <prepare_crc>:
  401de0:	b8 9c 2e 40 00       	mov    eax,0x402e9c
  401de5:	c3                   	ret

Disassembly of section .fini:

0000000000402e9c 0000000000000400 r lookup
0000000000401de0 0000000000000006 T prepare_crc
0000000000401df0 0000000000000063 T update_crc
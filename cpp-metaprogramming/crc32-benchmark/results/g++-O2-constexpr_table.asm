
g++-O2-constexpr_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

00000000004018b0 <update_crc>:
  4018b0:	49 89 c8             	mov    r8,rcx
  4018b3:	48 85 d2             	test   rdx,rdx
  4018b6:	74 28                	je     4018e0 <update_crc+0x30>
  4018b8:	48 01 f2             	add    rdx,rsi
  4018bb:	89 f8                	mov    eax,edi
  4018bd:	0f 1f 00             	nop    DWORD PTR [rax]
  4018c0:	89 c1                	mov    ecx,eax
  4018c2:	32 06                	xor    al,BYTE PTR [rsi]
  4018c4:	48 83 c6 01          	add    rsi,0x1
  4018c8:	0f b6 c0             	movzx  eax,al
  4018cb:	c1 e9 08             	shr    ecx,0x8
  4018ce:	41 33 0c 80          	xor    ecx,DWORD PTR [r8+rax*4]
  4018d2:	89 c8                	mov    eax,ecx
  4018d4:	48 39 f2             	cmp    rdx,rsi
  4018d7:	75 e7                	jne    4018c0 <update_crc+0x10>
  4018d9:	c3                   	ret
  4018da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4018e0:	89 f8                	mov    eax,edi
  4018e2:	c3                   	ret

Disassembly of section .fini:


g++-O2-constexpr_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

00000000004018a0 <prepare_crc>:
  4018a0:	b8 40 2f 40 00       	mov    eax,0x402f40
  4018a5:	c3                   	ret

Disassembly of section .fini:

0000000000402f40 0000000000000400 r lookup
00000000004018a0 0000000000000006 T prepare_crc
00000000004018b0 0000000000000033 T update_crc
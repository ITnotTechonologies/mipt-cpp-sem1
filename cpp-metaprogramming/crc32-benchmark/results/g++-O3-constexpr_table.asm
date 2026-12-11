
g++-O3-constexpr_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401e10 <update_crc>:
  401e10:	49 89 c8             	mov    r8,rcx
  401e13:	48 85 d2             	test   rdx,rdx
  401e16:	74 28                	je     401e40 <update_crc+0x30>
  401e18:	48 01 f2             	add    rdx,rsi
  401e1b:	89 f8                	mov    eax,edi
  401e1d:	0f 1f 00             	nop    DWORD PTR [rax]
  401e20:	89 c1                	mov    ecx,eax
  401e22:	32 06                	xor    al,BYTE PTR [rsi]
  401e24:	48 83 c6 01          	add    rsi,0x1
  401e28:	0f b6 c0             	movzx  eax,al
  401e2b:	c1 e9 08             	shr    ecx,0x8
  401e2e:	41 33 0c 80          	xor    ecx,DWORD PTR [r8+rax*4]
  401e32:	89 c8                	mov    eax,ecx
  401e34:	48 39 f2             	cmp    rdx,rsi
  401e37:	75 e7                	jne    401e20 <update_crc+0x10>
  401e39:	c3                   	ret
  401e3a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401e40:	89 f8                	mov    eax,edi
  401e42:	c3                   	ret

Disassembly of section .fini:


g++-O3-constexpr_table:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401e00 <prepare_crc>:
  401e00:	b8 40 2f 40 00       	mov    eax,0x402f40
  401e05:	c3                   	ret

Disassembly of section .fini:

0000000000402f40 0000000000000400 r lookup
0000000000401e00 0000000000000006 T prepare_crc
0000000000401e10 0000000000000033 T update_crc
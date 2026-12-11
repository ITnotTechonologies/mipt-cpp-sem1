
g++-O2-bitwise:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

00000000004018b0 <update_crc>:
  4018b0:	89 f8                	mov    eax,edi
  4018b2:	48 85 d2             	test   rdx,rdx
  4018b5:	74 47                	je     4018fe <update_crc+0x4e>
  4018b7:	48 8d 3c 16          	lea    rdi,[rsi+rdx*1]
  4018bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4018c0:	0f b6 16             	movzx  edx,BYTE PTR [rsi]
  4018c3:	31 d0                	xor    eax,edx
  4018c5:	ba 08 00 00 00       	mov    edx,0x8
  4018ca:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  4018d1:	00 00 00 00 
  4018d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  4018dc:	00 00 00 00 
  4018e0:	89 c1                	mov    ecx,eax
  4018e2:	83 e0 01             	and    eax,0x1
  4018e5:	f7 d8                	neg    eax
  4018e7:	d1 e9                	shr    ecx,1
  4018e9:	25 20 83 b8 ed       	and    eax,0xedb88320
  4018ee:	31 c8                	xor    eax,ecx
  4018f0:	83 ea 01             	sub    edx,0x1
  4018f3:	75 eb                	jne    4018e0 <update_crc+0x30>
  4018f5:	48 83 c6 01          	add    rsi,0x1
  4018f9:	48 39 fe             	cmp    rsi,rdi
  4018fc:	75 c2                	jne    4018c0 <update_crc+0x10>
  4018fe:	c3                   	ret

Disassembly of section .fini:


g++-O2-bitwise:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

00000000004018a0 <prepare_crc>:
  4018a0:	31 c0                	xor    eax,eax
  4018a2:	c3                   	ret

Disassembly of section .fini:

00000000004018a0 0000000000000003 T prepare_crc
00000000004018b0 000000000000004f T update_crc
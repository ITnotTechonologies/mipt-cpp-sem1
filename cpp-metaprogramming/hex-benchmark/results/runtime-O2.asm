
runtime-O2:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400bc0 <decode_block>:
  400bc0:	85 f6                	test   esi,esi
  400bc2:	74 5c                	je     400c20 <decode_block+0x60>
  400bc4:	89 f6                	mov    esi,esi
  400bc6:	31 d2                	xor    edx,edx
  400bc8:	48 01 fe             	add    rsi,rdi
  400bcb:	eb 21                	jmp    400bee <decode_block+0x2e>
  400bcd:	0f 1f 00             	nop    DWORD PTR [rax]
  400bd0:	8d 48 bf             	lea    ecx,[rax-0x41]
  400bd3:	83 f9 05             	cmp    ecx,0x5
  400bd6:	76 38                	jbe    400c10 <decode_block+0x50>
  400bd8:	8d 48 9f             	lea    ecx,[rax-0x61]
  400bdb:	8d 44 10 aa          	lea    eax,[rax+rdx*1-0x56]
  400bdf:	83 f9 05             	cmp    ecx,0x5
  400be2:	0f 46 d0             	cmovbe edx,eax
  400be5:	48 83 c7 01          	add    rdi,0x1
  400be9:	48 39 fe             	cmp    rsi,rdi
  400bec:	74 18                	je     400c06 <decode_block+0x46>
  400bee:	0f b6 07             	movzx  eax,BYTE PTR [rdi]
  400bf1:	8d 48 d0             	lea    ecx,[rax-0x30]
  400bf4:	83 f9 09             	cmp    ecx,0x9
  400bf7:	77 d7                	ja     400bd0 <decode_block+0x10>
  400bf9:	48 83 c7 01          	add    rdi,0x1
  400bfd:	8d 54 10 d1          	lea    edx,[rax+rdx*1-0x2f]
  400c01:	48 39 fe             	cmp    rsi,rdi
  400c04:	75 e8                	jne    400bee <decode_block+0x2e>
  400c06:	89 d0                	mov    eax,edx
  400c08:	c3                   	ret
  400c09:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400c10:	8d 54 10 ca          	lea    edx,[rax+rdx*1-0x36]
  400c14:	eb cf                	jmp    400be5 <decode_block+0x25>
  400c16:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  400c1d:	00 00 00 
  400c20:	31 d2                	xor    edx,edx
  400c22:	89 d0                	mov    eax,edx
  400c24:	c3                   	ret

Disassembly of section .fini:


runtime-O2:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400c30 <control_block>:
  400c30:	85 f6                	test   esi,esi
  400c32:	0f 84 c0 00 00 00    	je     400cf8 <control_block+0xc8>
  400c38:	8d 46 ff             	lea    eax,[rsi-0x1]
  400c3b:	83 f8 0e             	cmp    eax,0xe
  400c3e:	0f 86 b7 00 00 00    	jbe    400cfb <control_block+0xcb>
  400c44:	89 f1                	mov    ecx,esi
  400c46:	66 0f ef db          	pxor   xmm3,xmm3
  400c4a:	48 89 f8             	mov    rax,rdi
  400c4d:	c1 e9 04             	shr    ecx,0x4
  400c50:	66 0f 6f d3          	movdqa xmm2,xmm3
  400c54:	66 0f 6f e3          	movdqa xmm4,xmm3
  400c58:	89 ca                	mov    edx,ecx
  400c5a:	48 c1 e2 04          	shl    rdx,0x4
  400c5e:	48 01 fa             	add    rdx,rdi
  400c61:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  400c65:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  400c6c:	00 00 00 00 
  400c70:	f3 0f 6f 00          	movdqu xmm0,XMMWORD PTR [rax]
  400c74:	48 83 c0 10          	add    rax,0x10
  400c78:	66 0f 6f c8          	movdqa xmm1,xmm0
  400c7c:	66 0f 68 c4          	punpckhbw xmm0,xmm4
  400c80:	66 0f 6f e8          	movdqa xmm5,xmm0
  400c84:	66 0f 60 cc          	punpcklbw xmm1,xmm4
  400c88:	66 0f 69 c3          	punpckhwd xmm0,xmm3
  400c8c:	66 0f 61 eb          	punpcklwd xmm5,xmm3
  400c90:	66 0f fe c5          	paddd  xmm0,xmm5
  400c94:	66 0f 6f e9          	movdqa xmm5,xmm1
  400c98:	66 0f 69 cb          	punpckhwd xmm1,xmm3
  400c9c:	66 0f 61 eb          	punpcklwd xmm5,xmm3
  400ca0:	66 0f fe cd          	paddd  xmm1,xmm5
  400ca4:	66 0f fe c1          	paddd  xmm0,xmm1
  400ca8:	66 0f fe d0          	paddd  xmm2,xmm0
  400cac:	48 39 d0             	cmp    rax,rdx
  400caf:	75 bf                	jne    400c70 <control_block+0x40>
  400cb1:	66 0f 6f c2          	movdqa xmm0,xmm2
  400cb5:	c1 e1 04             	shl    ecx,0x4
  400cb8:	66 0f 73 d8 08       	psrldq xmm0,0x8
  400cbd:	66 0f fe d0          	paddd  xmm2,xmm0
  400cc1:	66 0f 6f c2          	movdqa xmm0,xmm2
  400cc5:	66 0f 73 d8 04       	psrldq xmm0,0x4
  400cca:	66 0f fe d0          	paddd  xmm2,xmm0
  400cce:	66 0f 7e d0          	movd   eax,xmm2
  400cd2:	39 ce                	cmp    esi,ecx
  400cd4:	74 2b                	je     400d01 <control_block+0xd1>
  400cd6:	89 ca                	mov    edx,ecx
  400cd8:	48 01 d7             	add    rdi,rdx
  400cdb:	29 f9                	sub    ecx,edi
  400cdd:	0f 1f 00             	nop    DWORD PTR [rax]
  400ce0:	0f b6 17             	movzx  edx,BYTE PTR [rdi]
  400ce3:	48 83 c7 01          	add    rdi,0x1
  400ce7:	01 d0                	add    eax,edx
  400ce9:	8d 14 39             	lea    edx,[rcx+rdi*1]
  400cec:	39 f2                	cmp    edx,esi
  400cee:	72 f0                	jb     400ce0 <control_block+0xb0>
  400cf0:	c3                   	ret
  400cf1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400cf8:	31 c0                	xor    eax,eax
  400cfa:	c3                   	ret
  400cfb:	31 c9                	xor    ecx,ecx
  400cfd:	31 c0                	xor    eax,eax
  400cff:	eb d5                	jmp    400cd6 <control_block+0xa6>
  400d01:	c3                   	ret

Disassembly of section .fini:

runtime-O2  :
section                 size      addr
.note.gnu.build-id        36   4195096
.init                     27   4195132
.plt                     384   4195168
.text                   3254   4195584
.fini                     13   4198840
.interp                   28   4202496
.gnu.hash                 60   4202528
.dynsym                  744   4202592
.dynstr                  835   4203336
.gnu.version              62   4204172
.gnu.version_r           208   4204240
.rela.dyn                144   4204448
.rela.plt                552   4204592
.rodata                  158   4205144
.eh_frame_hdr            124   4205304
.eh_frame                604   4205432
.gcc_except_table        120   4206036
.note.gnu.property        64   4206160
.note.ABI-tag             32   4206224
.init_array                8   4210080
.fini_array                8   4210088
.data.rel.ro              40   4210096
.dynamic                 512   4210136
.got                      16   4210648
.got.plt                 208   4210664
.data                      4   4210872
.bss                     568   4210880
.comment                  92         0
.annobin.notes           335         0
.gnu.build.attributes    324   4219640
Total                   9564



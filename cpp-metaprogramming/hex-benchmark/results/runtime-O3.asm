
runtime-O3:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400b40 <decode_block>:
  400b40:	85 f6                	test   esi,esi
  400b42:	74 5c                	je     400ba0 <decode_block+0x60>
  400b44:	89 f6                	mov    esi,esi
  400b46:	31 d2                	xor    edx,edx
  400b48:	48 01 fe             	add    rsi,rdi
  400b4b:	eb 21                	jmp    400b6e <decode_block+0x2e>
  400b4d:	0f 1f 00             	nop    DWORD PTR [rax]
  400b50:	8d 48 bf             	lea    ecx,[rax-0x41]
  400b53:	83 f9 05             	cmp    ecx,0x5
  400b56:	76 38                	jbe    400b90 <decode_block+0x50>
  400b58:	8d 48 9f             	lea    ecx,[rax-0x61]
  400b5b:	8d 44 10 aa          	lea    eax,[rax+rdx*1-0x56]
  400b5f:	83 f9 05             	cmp    ecx,0x5
  400b62:	0f 46 d0             	cmovbe edx,eax
  400b65:	48 83 c7 01          	add    rdi,0x1
  400b69:	48 39 fe             	cmp    rsi,rdi
  400b6c:	74 18                	je     400b86 <decode_block+0x46>
  400b6e:	0f b6 07             	movzx  eax,BYTE PTR [rdi]
  400b71:	8d 48 d0             	lea    ecx,[rax-0x30]
  400b74:	83 f9 09             	cmp    ecx,0x9
  400b77:	77 d7                	ja     400b50 <decode_block+0x10>
  400b79:	48 83 c7 01          	add    rdi,0x1
  400b7d:	8d 54 10 d1          	lea    edx,[rax+rdx*1-0x2f]
  400b81:	48 39 fe             	cmp    rsi,rdi
  400b84:	75 e8                	jne    400b6e <decode_block+0x2e>
  400b86:	89 d0                	mov    eax,edx
  400b88:	c3                   	ret
  400b89:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400b90:	8d 54 10 ca          	lea    edx,[rax+rdx*1-0x36]
  400b94:	eb cf                	jmp    400b65 <decode_block+0x25>
  400b96:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  400b9d:	00 00 00 
  400ba0:	31 d2                	xor    edx,edx
  400ba2:	89 d0                	mov    eax,edx
  400ba4:	c3                   	ret

Disassembly of section .fini:


runtime-O3:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400bb0 <control_block>:
  400bb0:	85 f6                	test   esi,esi
  400bb2:	0f 84 88 01 00 00    	je     400d40 <control_block+0x190>
  400bb8:	8d 46 ff             	lea    eax,[rsi-0x1]
  400bbb:	66 0f ef ed          	pxor   xmm5,xmm5
  400bbf:	83 f8 0e             	cmp    eax,0xe
  400bc2:	0f 86 7b 01 00 00    	jbe    400d43 <control_block+0x193>
  400bc8:	89 f1                	mov    ecx,esi
  400bca:	66 0f 6f f5          	movdqa xmm6,xmm5
  400bce:	66 0f 6f dd          	movdqa xmm3,xmm5
  400bd2:	48 89 f8             	mov    rax,rdi
  400bd5:	c1 e9 04             	shr    ecx,0x4
  400bd8:	66 0f 6f d5          	movdqa xmm2,xmm5
  400bdc:	89 ca                	mov    edx,ecx
  400bde:	48 c1 e2 04          	shl    rdx,0x4
  400be2:	48 01 fa             	add    rdx,rdi
  400be5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  400bec:	00 00 00 00 
  400bf0:	f3 0f 6f 00          	movdqu xmm0,XMMWORD PTR [rax]
  400bf4:	48 83 c0 10          	add    rax,0x10
  400bf8:	66 0f 6f c8          	movdqa xmm1,xmm0
  400bfc:	66 0f 68 c3          	punpckhbw xmm0,xmm3
  400c00:	66 0f 6f e0          	movdqa xmm4,xmm0
  400c04:	66 0f 60 cb          	punpcklbw xmm1,xmm3
  400c08:	66 0f 69 c2          	punpckhwd xmm0,xmm2
  400c0c:	66 0f 61 e2          	punpcklwd xmm4,xmm2
  400c10:	66 0f fe c4          	paddd  xmm0,xmm4
  400c14:	66 0f 6f e1          	movdqa xmm4,xmm1
  400c18:	66 0f 69 ca          	punpckhwd xmm1,xmm2
  400c1c:	66 0f 61 e2          	punpcklwd xmm4,xmm2
  400c20:	66 0f fe cc          	paddd  xmm1,xmm4
  400c24:	66 0f fe c1          	paddd  xmm0,xmm1
  400c28:	66 0f fe f0          	paddd  xmm6,xmm0
  400c2c:	48 39 c2             	cmp    rdx,rax
  400c2f:	75 bf                	jne    400bf0 <control_block+0x40>
  400c31:	66 0f 6f ce          	movdqa xmm1,xmm6
  400c35:	89 ca                	mov    edx,ecx
  400c37:	66 0f 73 d9 08       	psrldq xmm1,0x8
  400c3c:	c1 e2 04             	shl    edx,0x4
  400c3f:	66 0f fe ce          	paddd  xmm1,xmm6
  400c43:	66 0f 6f c1          	movdqa xmm0,xmm1
  400c47:	66 0f 73 d8 04       	psrldq xmm0,0x4
  400c4c:	66 0f fe c8          	paddd  xmm1,xmm0
  400c50:	66 0f 7e c8          	movd   eax,xmm1
  400c54:	39 d6                	cmp    esi,edx
  400c56:	0f 84 e6 00 00 00    	je     400d42 <control_block+0x192>
  400c5c:	66 0f 6f de          	movdqa xmm3,xmm6
  400c60:	66 0f 73 de 08       	psrldq xmm6,0x8
  400c65:	66 0f fe de          	paddd  xmm3,xmm6
  400c69:	89 f1                	mov    ecx,esi
  400c6b:	29 d1                	sub    ecx,edx
  400c6d:	44 8d 41 ff          	lea    r8d,[rcx-0x1]
  400c71:	41 83 f8 06          	cmp    r8d,0x6
  400c75:	76 6e                	jbe    400ce5 <control_block+0x135>
  400c77:	89 d0                	mov    eax,edx
  400c79:	41 89 c8             	mov    r8d,ecx
  400c7c:	f3 0f 7e 14 07       	movq   xmm2,QWORD PTR [rdi+rax*1]
  400c81:	41 83 e0 f8          	and    r8d,0xfffffff8
  400c85:	83 e1 07             	and    ecx,0x7
  400c88:	66 0f 6f ca          	movdqa xmm1,xmm2
  400c8c:	66 0f 60 d5          	punpcklbw xmm2,xmm5
  400c90:	66 0f 60 cd          	punpcklbw xmm1,xmm5
  400c94:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
  400c99:	66 0f 6f c1          	movdqa xmm0,xmm1
  400c9d:	66 0f 6f e1          	movdqa xmm4,xmm1
  400ca1:	66 0f 6f ca          	movdqa xmm1,xmm2
  400ca5:	66 0f 61 c5          	punpcklwd xmm0,xmm5
  400ca9:	66 0f 61 e5          	punpcklwd xmm4,xmm5
  400cad:	66 0f 61 d5          	punpcklwd xmm2,xmm5
  400cb1:	66 0f 70 c0 4e       	pshufd xmm0,xmm0,0x4e
  400cb6:	66 0f 61 cd          	punpcklwd xmm1,xmm5
  400cba:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
  400cbf:	66 0f fe c4          	paddd  xmm0,xmm4
  400cc3:	66 0f fe d1          	paddd  xmm2,xmm1
  400cc7:	66 0f fe c3          	paddd  xmm0,xmm3
  400ccb:	66 0f fe c2          	paddd  xmm0,xmm2
  400ccf:	66 0f 6f c8          	movdqa xmm1,xmm0
  400cd3:	66 0f 73 d1 20       	psrlq  xmm1,0x20
  400cd8:	66 0f fe c1          	paddd  xmm0,xmm1
  400cdc:	66 0f 7e c0          	movd   eax,xmm0
  400ce0:	74 60                	je     400d42 <control_block+0x192>
  400ce2:	44 01 c2             	add    edx,r8d
  400ce5:	89 d1                	mov    ecx,edx
  400ce7:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400ceb:	01 c8                	add    eax,ecx
  400ced:	8d 4a 01             	lea    ecx,[rdx+0x1]
  400cf0:	39 f1                	cmp    ecx,esi
  400cf2:	73 4e                	jae    400d42 <control_block+0x192>
  400cf4:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400cf8:	01 c8                	add    eax,ecx
  400cfa:	8d 4a 02             	lea    ecx,[rdx+0x2]
  400cfd:	39 f1                	cmp    ecx,esi
  400cff:	73 41                	jae    400d42 <control_block+0x192>
  400d01:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400d05:	01 c8                	add    eax,ecx
  400d07:	8d 4a 03             	lea    ecx,[rdx+0x3]
  400d0a:	39 f1                	cmp    ecx,esi
  400d0c:	73 34                	jae    400d42 <control_block+0x192>
  400d0e:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400d12:	01 c8                	add    eax,ecx
  400d14:	8d 4a 04             	lea    ecx,[rdx+0x4]
  400d17:	39 f1                	cmp    ecx,esi
  400d19:	73 27                	jae    400d42 <control_block+0x192>
  400d1b:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400d1f:	01 c8                	add    eax,ecx
  400d21:	8d 4a 05             	lea    ecx,[rdx+0x5]
  400d24:	39 f1                	cmp    ecx,esi
  400d26:	73 1a                	jae    400d42 <control_block+0x192>
  400d28:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400d2c:	83 c2 06             	add    edx,0x6
  400d2f:	01 c8                	add    eax,ecx
  400d31:	39 f2                	cmp    edx,esi
  400d33:	73 0d                	jae    400d42 <control_block+0x192>
  400d35:	0f b6 14 17          	movzx  edx,BYTE PTR [rdi+rdx*1]
  400d39:	01 d0                	add    eax,edx
  400d3b:	c3                   	ret
  400d3c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  400d40:	31 c0                	xor    eax,eax
  400d42:	c3                   	ret
  400d43:	66 0f 6f dd          	movdqa xmm3,xmm5
  400d47:	31 d2                	xor    edx,edx
  400d49:	31 c0                	xor    eax,eax
  400d4b:	e9 19 ff ff ff       	jmp    400c69 <control_block+0xb9>

Disassembly of section .fini:

runtime-O3  :
section                 size      addr
.note.gnu.build-id        36   4195096
.init                     27   4195132
.plt                     384   4195168
.text                   3247   4195584
.fini                     13   4198832
.interp                   28   4202496
.gnu.hash                 60   4202528
.dynsym                  744   4202592
.dynstr                  835   4203336
.gnu.version              62   4204172
.gnu.version_r           208   4204240
.rela.dyn                144   4204448
.rela.plt                552   4204592
.rodata                  158   4205144
.eh_frame_hdr            116   4205304
.eh_frame                576   4205424
.gcc_except_table        120   4206000
.note.gnu.property        64   4206120
.note.ABI-tag             32   4206184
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
Total                   9521




compile_time-O3:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400b40 <decode_block>:
  400b40:	85 f6                	test   esi,esi
  400b42:	74 3c                	je     400b80 <decode_block+0x40>
  400b44:	89 f6                	mov    esi,esi
  400b46:	31 d2                	xor    edx,edx
  400b48:	48 01 fe             	add    rsi,rdi
  400b4b:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  400b52:	00 00 00 
  400b55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  400b5c:	00 00 00 00 
  400b60:	0f b6 07             	movzx  eax,BYTE PTR [rdi]
  400b63:	84 c0                	test   al,al
  400b65:	78 0b                	js     400b72 <decode_block+0x32>
  400b67:	8b 04 85 00 2b 40 00 	mov    eax,DWORD PTR [rax*4+0x402b00]
  400b6e:	8d 54 02 01          	lea    edx,[rdx+rax*1+0x1]
  400b72:	48 83 c7 01          	add    rdi,0x1
  400b76:	48 39 fe             	cmp    rsi,rdi
  400b79:	75 e5                	jne    400b60 <decode_block+0x20>
  400b7b:	89 d0                	mov    eax,edx
  400b7d:	c3                   	ret
  400b7e:	66 90                	xchg   ax,ax
  400b80:	31 d2                	xor    edx,edx
  400b82:	89 d0                	mov    eax,edx
  400b84:	c3                   	ret

Disassembly of section .fini:


compile_time-O3:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400b90 <control_block>:
  400b90:	85 f6                	test   esi,esi
  400b92:	0f 84 88 01 00 00    	je     400d20 <control_block+0x190>
  400b98:	8d 46 ff             	lea    eax,[rsi-0x1]
  400b9b:	66 0f ef ed          	pxor   xmm5,xmm5
  400b9f:	83 f8 0e             	cmp    eax,0xe
  400ba2:	0f 86 7b 01 00 00    	jbe    400d23 <control_block+0x193>
  400ba8:	89 f1                	mov    ecx,esi
  400baa:	66 0f 6f f5          	movdqa xmm6,xmm5
  400bae:	66 0f 6f dd          	movdqa xmm3,xmm5
  400bb2:	48 89 f8             	mov    rax,rdi
  400bb5:	c1 e9 04             	shr    ecx,0x4
  400bb8:	66 0f 6f d5          	movdqa xmm2,xmm5
  400bbc:	89 ca                	mov    edx,ecx
  400bbe:	48 c1 e2 04          	shl    rdx,0x4
  400bc2:	48 01 fa             	add    rdx,rdi
  400bc5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  400bcc:	00 00 00 00 
  400bd0:	f3 0f 6f 00          	movdqu xmm0,XMMWORD PTR [rax]
  400bd4:	48 83 c0 10          	add    rax,0x10
  400bd8:	66 0f 6f c8          	movdqa xmm1,xmm0
  400bdc:	66 0f 68 c3          	punpckhbw xmm0,xmm3
  400be0:	66 0f 6f e0          	movdqa xmm4,xmm0
  400be4:	66 0f 60 cb          	punpcklbw xmm1,xmm3
  400be8:	66 0f 69 c2          	punpckhwd xmm0,xmm2
  400bec:	66 0f 61 e2          	punpcklwd xmm4,xmm2
  400bf0:	66 0f fe c4          	paddd  xmm0,xmm4
  400bf4:	66 0f 6f e1          	movdqa xmm4,xmm1
  400bf8:	66 0f 69 ca          	punpckhwd xmm1,xmm2
  400bfc:	66 0f 61 e2          	punpcklwd xmm4,xmm2
  400c00:	66 0f fe cc          	paddd  xmm1,xmm4
  400c04:	66 0f fe c1          	paddd  xmm0,xmm1
  400c08:	66 0f fe f0          	paddd  xmm6,xmm0
  400c0c:	48 39 c2             	cmp    rdx,rax
  400c0f:	75 bf                	jne    400bd0 <control_block+0x40>
  400c11:	66 0f 6f ce          	movdqa xmm1,xmm6
  400c15:	89 ca                	mov    edx,ecx
  400c17:	66 0f 73 d9 08       	psrldq xmm1,0x8
  400c1c:	c1 e2 04             	shl    edx,0x4
  400c1f:	66 0f fe ce          	paddd  xmm1,xmm6
  400c23:	66 0f 6f c1          	movdqa xmm0,xmm1
  400c27:	66 0f 73 d8 04       	psrldq xmm0,0x4
  400c2c:	66 0f fe c8          	paddd  xmm1,xmm0
  400c30:	66 0f 7e c8          	movd   eax,xmm1
  400c34:	39 d6                	cmp    esi,edx
  400c36:	0f 84 e6 00 00 00    	je     400d22 <control_block+0x192>
  400c3c:	66 0f 6f de          	movdqa xmm3,xmm6
  400c40:	66 0f 73 de 08       	psrldq xmm6,0x8
  400c45:	66 0f fe de          	paddd  xmm3,xmm6
  400c49:	89 f1                	mov    ecx,esi
  400c4b:	29 d1                	sub    ecx,edx
  400c4d:	44 8d 41 ff          	lea    r8d,[rcx-0x1]
  400c51:	41 83 f8 06          	cmp    r8d,0x6
  400c55:	76 6e                	jbe    400cc5 <control_block+0x135>
  400c57:	89 d0                	mov    eax,edx
  400c59:	41 89 c8             	mov    r8d,ecx
  400c5c:	f3 0f 7e 14 07       	movq   xmm2,QWORD PTR [rdi+rax*1]
  400c61:	41 83 e0 f8          	and    r8d,0xfffffff8
  400c65:	83 e1 07             	and    ecx,0x7
  400c68:	66 0f 6f ca          	movdqa xmm1,xmm2
  400c6c:	66 0f 60 d5          	punpcklbw xmm2,xmm5
  400c70:	66 0f 60 cd          	punpcklbw xmm1,xmm5
  400c74:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
  400c79:	66 0f 6f c1          	movdqa xmm0,xmm1
  400c7d:	66 0f 6f e1          	movdqa xmm4,xmm1
  400c81:	66 0f 6f ca          	movdqa xmm1,xmm2
  400c85:	66 0f 61 c5          	punpcklwd xmm0,xmm5
  400c89:	66 0f 61 e5          	punpcklwd xmm4,xmm5
  400c8d:	66 0f 61 d5          	punpcklwd xmm2,xmm5
  400c91:	66 0f 70 c0 4e       	pshufd xmm0,xmm0,0x4e
  400c96:	66 0f 61 cd          	punpcklwd xmm1,xmm5
  400c9a:	66 0f 70 d2 4e       	pshufd xmm2,xmm2,0x4e
  400c9f:	66 0f fe c4          	paddd  xmm0,xmm4
  400ca3:	66 0f fe d1          	paddd  xmm2,xmm1
  400ca7:	66 0f fe c3          	paddd  xmm0,xmm3
  400cab:	66 0f fe c2          	paddd  xmm0,xmm2
  400caf:	66 0f 6f c8          	movdqa xmm1,xmm0
  400cb3:	66 0f 73 d1 20       	psrlq  xmm1,0x20
  400cb8:	66 0f fe c1          	paddd  xmm0,xmm1
  400cbc:	66 0f 7e c0          	movd   eax,xmm0
  400cc0:	74 60                	je     400d22 <control_block+0x192>
  400cc2:	44 01 c2             	add    edx,r8d
  400cc5:	89 d1                	mov    ecx,edx
  400cc7:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400ccb:	01 c8                	add    eax,ecx
  400ccd:	8d 4a 01             	lea    ecx,[rdx+0x1]
  400cd0:	39 f1                	cmp    ecx,esi
  400cd2:	73 4e                	jae    400d22 <control_block+0x192>
  400cd4:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400cd8:	01 c8                	add    eax,ecx
  400cda:	8d 4a 02             	lea    ecx,[rdx+0x2]
  400cdd:	39 f1                	cmp    ecx,esi
  400cdf:	73 41                	jae    400d22 <control_block+0x192>
  400ce1:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400ce5:	01 c8                	add    eax,ecx
  400ce7:	8d 4a 03             	lea    ecx,[rdx+0x3]
  400cea:	39 f1                	cmp    ecx,esi
  400cec:	73 34                	jae    400d22 <control_block+0x192>
  400cee:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400cf2:	01 c8                	add    eax,ecx
  400cf4:	8d 4a 04             	lea    ecx,[rdx+0x4]
  400cf7:	39 f1                	cmp    ecx,esi
  400cf9:	73 27                	jae    400d22 <control_block+0x192>
  400cfb:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400cff:	01 c8                	add    eax,ecx
  400d01:	8d 4a 05             	lea    ecx,[rdx+0x5]
  400d04:	39 f1                	cmp    ecx,esi
  400d06:	73 1a                	jae    400d22 <control_block+0x192>
  400d08:	0f b6 0c 0f          	movzx  ecx,BYTE PTR [rdi+rcx*1]
  400d0c:	83 c2 06             	add    edx,0x6
  400d0f:	01 c8                	add    eax,ecx
  400d11:	39 f2                	cmp    edx,esi
  400d13:	73 0d                	jae    400d22 <control_block+0x192>
  400d15:	0f b6 14 17          	movzx  edx,BYTE PTR [rdi+rdx*1]
  400d19:	01 d0                	add    eax,edx
  400d1b:	c3                   	ret
  400d1c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  400d20:	31 c0                	xor    eax,eax
  400d22:	c3                   	ret
  400d23:	66 0f 6f dd          	movdqa xmm3,xmm5
  400d27:	31 d2                	xor    edx,edx
  400d29:	31 c0                	xor    eax,eax
  400d2b:	e9 19 ff ff ff       	jmp    400c49 <control_block+0xb9>

Disassembly of section .fini:

compile_time-O3  :
section                 size      addr
.note.gnu.build-id        36   4195096
.init                     27   4195132
.plt                     384   4195168
.text                   3199   4195584
.fini                     13   4198784
.interp                   28   4202496
.gnu.hash                 60   4202528
.dynsym                  744   4202592
.dynstr                  835   4203336
.gnu.version              62   4204172
.gnu.version_r           208   4204240
.rela.dyn                144   4204448
.rela.plt                552   4204592
.rodata                  672   4205152
.eh_frame_hdr            116   4205824
.eh_frame                576   4205944
.gcc_except_table        120   4206520
.note.gnu.property        64   4206640
.note.ABI-tag             32   4206704
.init_array                8   4214176
.fini_array                8   4214184
.data.rel.ro              40   4214192
.dynamic                 512   4214232
.got                      16   4214744
.got.plt                 208   4214760
.data                      4   4214968
.bss                     568   4214976
.comment                  92         0
.annobin.notes           335         0
.gnu.build.attributes    324   4223736
Total                   9987



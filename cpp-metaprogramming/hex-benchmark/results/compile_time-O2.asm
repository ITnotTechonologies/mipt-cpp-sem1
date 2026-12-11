
compile_time-O2:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400bc0 <decode_block>:
  400bc0:	85 f6                	test   esi,esi
  400bc2:	74 3c                	je     400c00 <decode_block+0x40>
  400bc4:	89 f6                	mov    esi,esi
  400bc6:	31 d2                	xor    edx,edx
  400bc8:	48 01 fe             	add    rsi,rdi
  400bcb:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  400bd2:	00 00 00 
  400bd5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  400bdc:	00 00 00 00 
  400be0:	0f b6 07             	movzx  eax,BYTE PTR [rdi]
  400be3:	84 c0                	test   al,al
  400be5:	78 0b                	js     400bf2 <decode_block+0x32>
  400be7:	8b 04 85 00 2b 40 00 	mov    eax,DWORD PTR [rax*4+0x402b00]
  400bee:	8d 54 02 01          	lea    edx,[rdx+rax*1+0x1]
  400bf2:	48 83 c7 01          	add    rdi,0x1
  400bf6:	48 39 f7             	cmp    rdi,rsi
  400bf9:	75 e5                	jne    400be0 <decode_block+0x20>
  400bfb:	89 d0                	mov    eax,edx
  400bfd:	c3                   	ret
  400bfe:	66 90                	xchg   ax,ax
  400c00:	31 d2                	xor    edx,edx
  400c02:	89 d0                	mov    eax,edx
  400c04:	c3                   	ret

Disassembly of section .fini:


compile_time-O2:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000400c10 <control_block>:
  400c10:	85 f6                	test   esi,esi
  400c12:	0f 84 c0 00 00 00    	je     400cd8 <control_block+0xc8>
  400c18:	8d 46 ff             	lea    eax,[rsi-0x1]
  400c1b:	83 f8 0e             	cmp    eax,0xe
  400c1e:	0f 86 b7 00 00 00    	jbe    400cdb <control_block+0xcb>
  400c24:	89 f1                	mov    ecx,esi
  400c26:	66 0f ef db          	pxor   xmm3,xmm3
  400c2a:	48 89 f8             	mov    rax,rdi
  400c2d:	c1 e9 04             	shr    ecx,0x4
  400c30:	66 0f 6f d3          	movdqa xmm2,xmm3
  400c34:	66 0f 6f e3          	movdqa xmm4,xmm3
  400c38:	89 ca                	mov    edx,ecx
  400c3a:	48 c1 e2 04          	shl    rdx,0x4
  400c3e:	48 01 fa             	add    rdx,rdi
  400c41:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  400c45:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
  400c4c:	00 00 00 00 
  400c50:	f3 0f 6f 00          	movdqu xmm0,XMMWORD PTR [rax]
  400c54:	48 83 c0 10          	add    rax,0x10
  400c58:	66 0f 6f c8          	movdqa xmm1,xmm0
  400c5c:	66 0f 68 c4          	punpckhbw xmm0,xmm4
  400c60:	66 0f 6f e8          	movdqa xmm5,xmm0
  400c64:	66 0f 60 cc          	punpcklbw xmm1,xmm4
  400c68:	66 0f 69 c3          	punpckhwd xmm0,xmm3
  400c6c:	66 0f 61 eb          	punpcklwd xmm5,xmm3
  400c70:	66 0f fe c5          	paddd  xmm0,xmm5
  400c74:	66 0f 6f e9          	movdqa xmm5,xmm1
  400c78:	66 0f 69 cb          	punpckhwd xmm1,xmm3
  400c7c:	66 0f 61 eb          	punpcklwd xmm5,xmm3
  400c80:	66 0f fe cd          	paddd  xmm1,xmm5
  400c84:	66 0f fe c1          	paddd  xmm0,xmm1
  400c88:	66 0f fe d0          	paddd  xmm2,xmm0
  400c8c:	48 39 d0             	cmp    rax,rdx
  400c8f:	75 bf                	jne    400c50 <control_block+0x40>
  400c91:	66 0f 6f c2          	movdqa xmm0,xmm2
  400c95:	c1 e1 04             	shl    ecx,0x4
  400c98:	66 0f 73 d8 08       	psrldq xmm0,0x8
  400c9d:	66 0f fe d0          	paddd  xmm2,xmm0
  400ca1:	66 0f 6f c2          	movdqa xmm0,xmm2
  400ca5:	66 0f 73 d8 04       	psrldq xmm0,0x4
  400caa:	66 0f fe d0          	paddd  xmm2,xmm0
  400cae:	66 0f 7e d0          	movd   eax,xmm2
  400cb2:	39 ce                	cmp    esi,ecx
  400cb4:	74 2b                	je     400ce1 <control_block+0xd1>
  400cb6:	89 ca                	mov    edx,ecx
  400cb8:	48 01 d7             	add    rdi,rdx
  400cbb:	29 f9                	sub    ecx,edi
  400cbd:	0f 1f 00             	nop    DWORD PTR [rax]
  400cc0:	0f b6 17             	movzx  edx,BYTE PTR [rdi]
  400cc3:	48 83 c7 01          	add    rdi,0x1
  400cc7:	01 d0                	add    eax,edx
  400cc9:	8d 14 39             	lea    edx,[rcx+rdi*1]
  400ccc:	39 f2                	cmp    edx,esi
  400cce:	72 f0                	jb     400cc0 <control_block+0xb0>
  400cd0:	c3                   	ret
  400cd1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400cd8:	31 c0                	xor    eax,eax
  400cda:	c3                   	ret
  400cdb:	31 c9                	xor    ecx,ecx
  400cdd:	31 c0                	xor    eax,eax
  400cdf:	eb d5                	jmp    400cb6 <control_block+0xa6>
  400ce1:	c3                   	ret

Disassembly of section .fini:

compile_time-O2  :
section                  size      addr
.note.gnu.build-id         36   4195096
.init                      27   4195132
.plt                      384   4195168
.text                    3206   4195584
.fini                      13   4198792
.interp                    28   4202496
.gnu.hash                  60   4202528
.dynsym                   744   4202592
.dynstr                   835   4203336
.gnu.version               62   4204172
.gnu.version_r            208   4204240
.rela.dyn                 144   4204448
.rela.plt                 552   4204592
.rodata                   672   4205152
.eh_frame_hdr             124   4205824
.eh_frame                 604   4205952
.gcc_except_table         120   4206556
.note.gnu.property         64   4206680
.note.ABI-tag              32   4206744
.init_array                 8   4214176
.fini_array                 8   4214184
.data.rel.ro               40   4214192
.dynamic                  512   4214232
.got                       16   4214744
.got.plt                  208   4214760
.data                       4   4214968
.bss                      568   4214976
.comment                   92         0
.annobin.notes            335         0
.gnu.build.attributes     324   4223736
Total                   10030



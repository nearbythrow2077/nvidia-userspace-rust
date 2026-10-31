
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000b6c50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b0e0>:
   b6c50:	55                   	push   rbp
   b6c51:	48 89 e5             	mov    rbp,rsp
   b6c54:	41 57                	push   r15
   b6c56:	41 89 d7             	mov    r15d,edx
   b6c59:	41 56                	push   r14
   b6c5b:	41 55                	push   r13
   b6c5d:	49 89 fd             	mov    r13,rdi
   b6c60:	41 54                	push   r12
   b6c62:	53                   	push   rbx
   b6c63:	48 89 f3             	mov    rbx,rsi
   b6c66:	48 83 ec 58          	sub    rsp,0x58
   b6c6a:	48 8d 05 f7 89 17 00 	lea    rax,[rip+0x1789f7]        # 22f668 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x193af8>
   b6c71:	48 89 4d 88          	mov    QWORD PTR [rbp-0x78],rcx
   b6c75:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   b6c78:	45 85 c0             	test   r8d,r8d
   b6c7b:	0f 84 57 01 00 00    	je     b6dd8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b268>
   b6c81:	4c 8d 75 a0          	lea    r14,[rbp-0x60]
   b6c85:	ba 0a 00 00 00       	mov    edx,0xa
   b6c8a:	48 89 df             	mov    rdi,rbx
   b6c8d:	c7 45 a0 00 00 00 00 	mov    DWORD PTR [rbp-0x60],0x0
   b6c94:	4c 89 f6             	mov    rsi,r14
   b6c97:	e8 84 f5 ff ff       	call   b6220 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1a6b0>
   b6c9c:	85 c0                	test   eax,eax
   b6c9e:	0f 85 34 01 00 00    	jne    b6dd8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b268>
   b6ca4:	8b 7d a0             	mov    edi,DWORD PTR [rbp-0x60]
   b6ca7:	85 ff                	test   edi,edi
   b6ca9:	0f 84 29 01 00 00    	je     b6dd8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b268>
   b6caf:	48 85 db             	test   rbx,rbx
   b6cb2:	74 12                	je     b6cc6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b156>
   b6cb4:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   b6cb7:	3c 01                	cmp    al,0x1
   b6cb9:	74 0b                	je     b6cc6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b156>
   b6cbb:	48 83 7b 20 00       	cmp    QWORD PTR [rbx+0x20],0x0
   b6cc0:	0f 84 dc 02 00 00    	je     b6fa2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b432>
   b6cc6:	48 8b bb d8 56 02 00 	mov    rdi,QWORD PTR [rbx+0x256d8]
   b6ccd:	c6 45 9c 00          	mov    BYTE PTR [rbp-0x64],0x0
   b6cd1:	48 85 ff             	test   rdi,rdi
   b6cd4:	0f 84 7e 02 00 00    	je     b6f58 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b3e8>
   b6cda:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
   b6cde:	48 85 c0             	test   rax,rax
   b6ce1:	0f 84 71 02 00 00    	je     b6f58 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b3e8>
   b6ce7:	48 8b 80 80 00 00 00 	mov    rax,QWORD PTR [rax+0x80]
   b6cee:	48 85 c0             	test   rax,rax
   b6cf1:	0f 84 61 02 00 00    	je     b6f58 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b3e8>
   b6cf7:	48 8d 4d 9c          	lea    rcx,[rbp-0x64]
   b6cfb:	48 89 de             	mov    rsi,rbx
   b6cfe:	48 89 4d 80          	mov    QWORD PTR [rbp-0x80],rcx
   b6d02:	48 89 ca             	mov    rdx,rcx
   b6d05:	ff d0                	call   rax
   b6d07:	80 7d 9c 00          	cmp    BYTE PTR [rbp-0x64],0x0
   b6d0b:	0f 84 3c 02 00 00    	je     b6f4d <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b3dd>
   b6d11:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   b6d14:	48 8b 4d 80          	mov    rcx,QWORD PTR [rbp-0x80]
   b6d18:	66 0f ef c0          	pxor   xmm0,xmm0
   b6d1c:	48 c7 45 c0 00 00 00 	mov    QWORD PTR [rbp-0x40],0x0
   b6d23:	00 
   b6d24:	c7 45 c8 00 00 00 00 	mov    DWORD PTR [rbp-0x38],0x0
   b6d2b:	0f 11 45 a0          	movups XMMWORD PTR [rbp-0x60],xmm0
   b6d2f:	0f 11 45 b0          	movups XMMWORD PTR [rbp-0x50],xmm0
   b6d33:	3c 01                	cmp    al,0x1
   b6d35:	0f 85 d4 00 00 00    	jne    b6e0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b29f>
   b6d3b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   b6d40:	44 89 fa             	mov    edx,r15d
   b6d43:	48 89 de             	mov    rsi,rbx
   b6d46:	4c 89 ef             	mov    rdi,r13
   b6d49:	41 bf 05 00 00 00    	mov    r15d,0x5
   b6d4f:	e8 7c e5 ff ff       	call   b52d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19760>
   b6d54:	4c 8d 75 a0          	lea    r14,[rbp-0x60]
   b6d58:	41 89 c4             	mov    r12d,eax
   b6d5b:	85 c0                	test   eax,eax
   b6d5d:	0f 85 6d 01 00 00    	jne    b6ed0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b360>
   b6d63:	66 0f ef c0          	pxor   xmm0,xmm0
   b6d67:	8b 45 9c             	mov    eax,DWORD PTR [rbp-0x64]
   b6d6a:	49 8b 7d 10          	mov    rdi,QWORD PTR [r13+0x10]
   b6d6e:	4c 89 f2             	mov    rdx,r14
   b6d71:	49 c7 46 20 00 00 00 	mov    QWORD PTR [r14+0x20],0x0
   b6d78:	00 
   b6d79:	48 89 de             	mov    rsi,rbx
   b6d7c:	41 c7 46 28 00 00 00 	mov    DWORD PTR [r14+0x28],0x0
   b6d83:	00 
   b6d84:	41 0f 11 06          	movups XMMWORD PTR [r14],xmm0
   b6d88:	41 0f 11 46 10       	movups XMMWORD PTR [r14+0x10],xmm0
   b6d8d:	c7 45 a8 00 15 00 00 	mov    DWORD PTR [rbp-0x58],0x1500
   b6d94:	89 45 ac             	mov    DWORD PTR [rbp-0x54],eax
   b6d97:	e8 d4 c2 ff ff       	call   b3070 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17500>
   b6d9c:	41 89 c4             	mov    r12d,eax
   b6d9f:	85 c0                	test   eax,eax
   b6da1:	75 7d                	jne    b6e20 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b2b0>
   b6da3:	44 8b 4d b0          	mov    r9d,DWORD PTR [rbp-0x50]
   b6da7:	45 85 c9             	test   r9d,r9d
   b6daa:	7e 7d                	jle    b6e29 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b2b9>
   b6dac:	48 8b 45 88          	mov    rax,QWORD PTR [rbp-0x78]
   b6db0:	44 89 08             	mov    DWORD PTR [rax],r9d
   b6db3:	41 81 f9 fa 00 00 00 	cmp    r9d,0xfa
   b6dba:	0f 8f 00 02 00 00    	jg     b6fc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b450>
   b6dc0:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   b6dc4:	44 89 e0             	mov    eax,r12d
   b6dc7:	5b                   	pop    rbx
   b6dc8:	41 5c                	pop    r12
   b6dca:	41 5d                	pop    r13
   b6dcc:	41 5e                	pop    r14
   b6dce:	41 5f                	pop    r15
   b6dd0:	5d                   	pop    rbp
   b6dd1:	c3                   	ret
   b6dd2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   b6dd8:	66 0f ef c0          	pxor   xmm0,xmm0
   b6ddc:	48 c7 45 c0 00 00 00 	mov    QWORD PTR [rbp-0x40],0x0
   b6de3:	00 
   b6de4:	48 8d 4d 9c          	lea    rcx,[rbp-0x64]
   b6de8:	c7 45 c8 00 00 00 00 	mov    DWORD PTR [rbp-0x38],0x0
   b6def:	0f 11 45 a0          	movups XMMWORD PTR [rbp-0x60],xmm0
   b6df3:	0f 11 45 b0          	movups XMMWORD PTR [rbp-0x50],xmm0
   b6df7:	48 85 db             	test   rbx,rbx
   b6dfa:	0f 84 40 ff ff ff    	je     b6d40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b1d0>
   b6e00:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   b6e03:	48 8d 4d 9c          	lea    rcx,[rbp-0x64]
   b6e07:	3c 01                	cmp    al,0x1
   b6e09:	0f 84 31 ff ff ff    	je     b6d40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b1d0>
   b6e0f:	8b 43 14             	mov    eax,DWORD PTR [rbx+0x14]
   b6e12:	e9 29 ff ff ff       	jmp    b6d40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b1d0>
   b6e17:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   b6e1e:	00 00 
   b6e20:	83 f8 0f             	cmp    eax,0xf
   b6e23:	0f 84 87 01 00 00    	je     b6fb0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b440>
   b6e29:	bf 0a 00 00 00       	mov    edi,0xa
   b6e2e:	e8 dd c0 0d 00       	call   192f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf73a0>
   b6e33:	41 83 ef 01          	sub    r15d,0x1
   b6e37:	0f 85 26 ff ff ff    	jne    b6d63 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b1f3>
   b6e3d:	48 8d 1d 34 fc 05 01 	lea    rbx,[rip+0x105fc34]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b6e44:	8b 03                	mov    eax,DWORD PTR [rbx]
   b6e46:	83 f8 04             	cmp    eax,0x4
   b6e49:	0f 8f 29 02 00 00    	jg     b7078 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b508>
   b6e4f:	41 bc e7 03 00 00    	mov    r12d,0x3e7
   b6e55:	83 f8 01             	cmp    eax,0x1
   b6e58:	0f 8e 62 ff ff ff    	jle    b6dc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b250>
   b6e5e:	48 8d 3d fb fb 05 01 	lea    rdi,[rip+0x105fbfb]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b6e65:	e8 56 a9 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b6e6a:	bf ba 00 00 00       	mov    edi,0xba
   b6e6f:	31 c0                	xor    eax,eax
   b6e71:	f3 0f 11 45 88       	movss  DWORD PTR [rbp-0x78],xmm0
   b6e76:	e8 35 88 f6 ff       	call   1f6b0 <syscall@plt>
   b6e7b:	f3 0f 10 45 88       	movss  xmm0,DWORD PTR [rbp-0x78]
   b6e80:	41 54                	push   r12
   b6e82:	4c 8d 0d 67 da 0f 00 	lea    r9,[rip+0xfda67]        # 1b48f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118d80>
   b6e89:	f3 0f 59 05 b7 16 0e 	mulss  xmm0,DWORD PTR [rip+0xe16b7]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b6e90:	00 
   b6e91:	68 4f 01 00 00       	push   0x14f
   b6e96:	48 89 c2             	mov    rdx,rax
   b6e99:	41 b8 4f 01 00 00    	mov    r8d,0x14f
   b6e9f:	48 8d 0d 00 bb 0f 00 	lea    rcx,[rip+0xfbb00]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b6ea6:	48 8d 35 62 ee 12 00 	lea    rsi,[rip+0x12ee62]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b6ead:	b8 01 00 00 00       	mov    eax,0x1
   b6eb2:	48 8d 3d a7 17 0e 00 	lea    rdi,[rip+0xe17a7]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   b6eb9:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b6ebd:	e8 3e d2 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b6ec2:	58                   	pop    rax
   b6ec3:	5a                   	pop    rdx
   b6ec4:	e9 f7 fe ff ff       	jmp    b6dc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b250>
   b6ec9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   b6ed0:	48 8d 1d a1 fb 05 01 	lea    rbx,[rip+0x105fba1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b6ed7:	83 3b 01             	cmp    DWORD PTR [rbx],0x1
   b6eda:	0f 8e e0 fe ff ff    	jle    b6dc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b250>
   b6ee0:	48 8d 3d 79 fb 05 01 	lea    rdi,[rip+0x105fb79]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b6ee7:	e8 d4 a8 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b6eec:	bf ba 00 00 00       	mov    edi,0xba
   b6ef1:	31 c0                	xor    eax,eax
   b6ef3:	f3 0f 11 45 88       	movss  DWORD PTR [rbp-0x78],xmm0
   b6ef8:	e8 b3 87 f6 ff       	call   1f6b0 <syscall@plt>
   b6efd:	f3 0f 10 45 88       	movss  xmm0,DWORD PTR [rbp-0x78]
   b6f02:	41 54                	push   r12
   b6f04:	48 8d 0d 9b ba 0f 00 	lea    rcx,[rip+0xfba9b]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b6f0b:	f3 0f 59 05 35 16 0e 	mulss  xmm0,DWORD PTR [rip+0xe1635]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b6f12:	00 
   b6f13:	68 12 01 00 00       	push   0x112
   b6f18:	48 89 c2             	mov    rdx,rax
   b6f1b:	48 8d 35 ed ed 12 00 	lea    rsi,[rip+0x12eded]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b6f22:	4c 8d 0d a7 d9 0f 00 	lea    r9,[rip+0xfd9a7]        # 1b48d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118d60>
   b6f29:	41 b8 12 01 00 00    	mov    r8d,0x112
   b6f2f:	b8 01 00 00 00       	mov    eax,0x1
   b6f34:	48 8d 3d 25 17 0e 00 	lea    rdi,[rip+0xe1725]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   b6f3b:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b6f3f:	e8 bc d1 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b6f44:	59                   	pop    rcx
   b6f45:	8b 03                	mov    eax,DWORD PTR [rbx]
   b6f47:	5e                   	pop    rsi
   b6f48:	e9 08 ff ff ff       	jmp    b6e55 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b2e5>
   b6f4d:	48 8b bb d8 56 02 00 	mov    rdi,QWORD PTR [rbx+0x256d8]
   b6f54:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   b6f58:	c6 45 9c 00          	mov    BYTE PTR [rbp-0x64],0x0
   b6f5c:	48 85 ff             	test   rdi,rdi
   b6f5f:	74 3e                	je     b6f9f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b42f>
   b6f61:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
   b6f65:	48 85 c0             	test   rax,rax
   b6f68:	0f 85 d2 00 00 00    	jne    b7040 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b4d0>
   b6f6e:	48 85 ff             	test   rdi,rdi
   b6f71:	74 2c                	je     b6f9f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b42f>
   b6f73:	48 8b 87 20 01 00 00 	mov    rax,QWORD PTR [rdi+0x120]
   b6f7a:	48 85 c0             	test   rax,rax
   b6f7d:	74 20                	je     b6f9f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b42f>
   b6f7f:	48 8b 40 40          	mov    rax,QWORD PTR [rax+0x40]
   b6f83:	48 85 c0             	test   rax,rax
   b6f86:	74 17                	je     b6f9f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b42f>
   b6f88:	48 8b 4d 88          	mov    rcx,QWORD PTR [rbp-0x78]
   b6f8c:	44 89 fa             	mov    edx,r15d
   b6f8f:	48 89 de             	mov    rsi,rbx
   b6f92:	ff d0                	call   rax
   b6f94:	41 89 c4             	mov    r12d,eax
   b6f97:	85 c0                	test   eax,eax
   b6f99:	0f 84 21 fe ff ff    	je     b6dc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b250>
   b6f9f:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   b6fa2:	48 8d 4d 9c          	lea    rcx,[rbp-0x64]
   b6fa6:	e9 6d fd ff ff       	jmp    b6d18 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b1a8>
   b6fab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   b6fb0:	48 8d 05 c1 fa 05 01 	lea    rax,[rip+0x105fac1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b6fb7:	8b 00                	mov    eax,DWORD PTR [rax]
   b6fb9:	e9 97 fe ff ff       	jmp    b6e55 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b2e5>
   b6fbe:	66 90                	xchg   ax,ax
   b6fc0:	48 8d 1d b1 fa 05 01 	lea    rbx,[rip+0x105fab1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b6fc7:	41 bc e7 03 00 00    	mov    r12d,0x3e7
   b6fcd:	83 3b 01             	cmp    DWORD PTR [rbx],0x1
   b6fd0:	0f 8e ea fd ff ff    	jle    b6dc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b250>
   b6fd6:	48 8d 3d 83 fa 05 01 	lea    rdi,[rip+0x105fa83]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b6fdd:	44 89 4d 80          	mov    DWORD PTR [rbp-0x80],r9d
   b6fe1:	e8 da a7 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b6fe6:	bf ba 00 00 00       	mov    edi,0xba
   b6feb:	31 c0                	xor    eax,eax
   b6fed:	f3 0f 11 45 88       	movss  DWORD PTR [rbp-0x78],xmm0
   b6ff2:	e8 b9 86 f6 ff       	call   1f6b0 <syscall@plt>
   b6ff7:	f3 0f 10 45 88       	movss  xmm0,DWORD PTR [rbp-0x78]
   b6ffc:	44 8b 4d 80          	mov    r9d,DWORD PTR [rbp-0x80]
   b7000:	41 b8 43 01 00 00    	mov    r8d,0x143
   b7006:	f3 0f 59 05 3a 15 0e 	mulss  xmm0,DWORD PTR [rip+0xe153a]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b700d:	00 
   b700e:	48 89 c2             	mov    rdx,rax
   b7011:	48 8d 0d 8e b9 0f 00 	lea    rcx,[rip+0xfb98e]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b7018:	b8 01 00 00 00       	mov    eax,0x1
   b701d:	48 8d 35 eb ec 12 00 	lea    rsi,[rip+0x12eceb]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b7024:	48 8d 3d 95 18 0e 00 	lea    rdi,[rip+0xe1895]        # 1988c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcd50>
   b702b:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b702f:	e8 cc d0 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b7034:	8b 03                	mov    eax,DWORD PTR [rbx]
   b7036:	e9 14 fe ff ff       	jmp    b6e4f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b2df>
   b703b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   b7040:	48 8b 80 88 00 00 00 	mov    rax,QWORD PTR [rax+0x88]
   b7047:	48 85 c0             	test   rax,rax
   b704a:	0f 84 1e ff ff ff    	je     b6f6e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b3fe>
   b7050:	48 8d 4d 9c          	lea    rcx,[rbp-0x64]
   b7054:	48 89 de             	mov    rsi,rbx
   b7057:	48 89 4d 80          	mov    QWORD PTR [rbp-0x80],rcx
   b705b:	48 89 ca             	mov    rdx,rcx
   b705e:	ff d0                	call   rax
   b7060:	80 7d 9c 00          	cmp    BYTE PTR [rbp-0x64],0x0
   b7064:	48 8b 4d 80          	mov    rcx,QWORD PTR [rbp-0x80]
   b7068:	74 71                	je     b70db <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b56b>
   b706a:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   b706d:	e9 a6 fc ff ff       	jmp    b6d18 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b1a8>
   b7072:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   b7078:	48 8d 3d e1 f9 05 01 	lea    rdi,[rip+0x105f9e1]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b707f:	41 bc e7 03 00 00    	mov    r12d,0x3e7
   b7085:	e8 36 a7 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b708a:	bf ba 00 00 00       	mov    edi,0xba
   b708f:	31 c0                	xor    eax,eax
   b7091:	f3 0f 11 45 88       	movss  DWORD PTR [rbp-0x78],xmm0
   b7096:	e8 15 86 f6 ff       	call   1f6b0 <syscall@plt>
   b709b:	f3 0f 10 45 88       	movss  xmm0,DWORD PTR [rbp-0x78]
   b70a0:	f3 0f 59 05 a0 14 0e 	mulss  xmm0,DWORD PTR [rip+0xe14a0]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b70a7:	00 
   b70a8:	41 b8 3a 01 00 00    	mov    r8d,0x13a
   b70ae:	48 89 c2             	mov    rdx,rax
   b70b1:	48 8d 0d ee b8 0f 00 	lea    rcx,[rip+0xfb8ee]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b70b8:	48 8d 35 d2 12 0e 00 	lea    rsi,[rip+0xe12d2]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   b70bf:	b8 01 00 00 00       	mov    eax,0x1
   b70c4:	48 8d 3d 45 13 0e 00 	lea    rdi,[rip+0xe1345]        # 198410 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8a0>
   b70cb:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b70cf:	e8 2c d0 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b70d4:	8b 03                	mov    eax,DWORD PTR [rbx]
   b70d6:	e9 7a fd ff ff       	jmp    b6e55 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b2e5>
   b70db:	48 8b bb d8 56 02 00 	mov    rdi,QWORD PTR [rbx+0x256d8]
   b70e2:	e9 87 fe ff ff       	jmp    b6f6e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1b3fe>
   b70e7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   b70ee:	00 00 
   b70f0:	55                   	push   rbp
   b70f1:	48 89 e5             	mov    rbp,rsp
   b70f4:	41 57                	push   r15
   b70f6:	49 89 cf             	mov    r15,rcx
   b70f9:	41 56                	push   r14
   b70fb:	49 89 fe             	mov    r14,rdi
   b70fe:	41 55                	push   r13
   b7100:	49 89 f5             	mov    r13,rsi
   b7103:	48 8d 75 cc          	lea    rsi,[rbp-0x34]
   b7107:	41 54                	push   r12
   b7109:	4c 89 ef             	mov    rdi,r13
   b710c:	53                   	push   rbx
   b710d:	89 d3                	mov    ebx,edx
   b710f:	ba 07 00 00 00       	mov    edx,0x7
   b7114:	48 83 ec 28          	sub    rsp,0x28
   b7118:	4c 89 45 b8          	mov    QWORD PTR [rbp-0x48],r8
   b711c:	c7                   	.byte 0xc7
   b711d:	45 cc                	rex.RB int3
	...

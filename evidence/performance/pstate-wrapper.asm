
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000093c20 <nvmlDeviceGetDetailedEccErrors@@Base+0x2b0>:
   93c20:	55                   	push   rbp
   93c21:	48 89 e5             	mov    rbp,rsp
   93c24:	41 57                	push   r15
   93c26:	41 56                	push   r14
   93c28:	41 55                	push   r13
   93c2a:	41 54                	push   r12
   93c2c:	53                   	push   rbx
   93c2d:	48 83 ec 18          	sub    rsp,0x18
   93c31:	48 85 ff             	test   rdi,rdi
   93c34:	0f 84 be 01 00 00    	je     93df8 <nvmlDeviceGetDetailedEccErrors@@Base+0x488>
   93c3a:	80 3f 01             	cmp    BYTE PTR [rdi],0x1
   93c3d:	49 89 fc             	mov    r12,rdi
   93c40:	48 89 f3             	mov    rbx,rsi
   93c43:	74 25                	je     93c6a <nvmlDeviceGetDetailedEccErrors@@Base+0x2fa>
   93c45:	8b 47 14             	mov    eax,DWORD PTR [rdi+0x14]
   93c48:	41 bd 02 00 00 00    	mov    r13d,0x2
   93c4e:	85 c0                	test   eax,eax
   93c50:	74 62                	je     93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93c52:	8b 7f 1c             	mov    edi,DWORD PTR [rdi+0x1c]
   93c55:	85 ff                	test   edi,edi
   93c57:	75 5b                	jne    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93c59:	41 8b 74 24 10       	mov    esi,DWORD PTR [r12+0x10]
   93c5e:	85 f6                	test   esi,esi
   93c60:	74 52                	je     93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93c62:	49 83 7c 24 20 00    	cmp    QWORD PTR [r12+0x20],0x0
   93c68:	74 4a                	je     93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93c6a:	48 85 db             	test   rbx,rbx
   93c6d:	0f 84 85 01 00 00    	je     93df8 <nvmlDeviceGetDetailedEccErrors@@Base+0x488>
   93c73:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
   93c7a:	00 
   93c7b:	48 85 ff             	test   rdi,rdi
   93c7e:	74 50                	je     93cd0 <nvmlDeviceGetDetailedEccErrors@@Base+0x360>
   93c80:	48 8b 87 70 01 00 00 	mov    rax,QWORD PTR [rdi+0x170]
   93c87:	48 85 c0             	test   rax,rax
   93c8a:	74 44                	je     93cd0 <nvmlDeviceGetDetailedEccErrors@@Base+0x360>
   93c8c:	48 8b 40 48          	mov    rax,QWORD PTR [rax+0x48]
   93c90:	48 85 c0             	test   rax,rax
   93c93:	74 3b                	je     93cd0 <nvmlDeviceGetDetailedEccErrors@@Base+0x360>
   93c95:	48 89 da             	mov    rdx,rbx
   93c98:	4c 89 e6             	mov    rsi,r12
   93c9b:	ff d0                	call   rax
   93c9d:	41 89 c5             	mov    r13d,eax
   93ca0:	85 c0                	test   eax,eax
   93ca2:	0f 84 a8 00 00 00    	je     93d50 <nvmlDeviceGetDetailedEccErrors@@Base+0x3e0>
   93ca8:	48 8d 05 c9 2d 08 01 	lea    rax,[rip+0x1082dc9]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   93caf:	83 38 01             	cmp    DWORD PTR [rax],0x1
   93cb2:	7f 2e                	jg     93ce2 <nvmlDeviceGetDetailedEccErrors@@Base+0x372>
   93cb4:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   93cb8:	44 89 e8             	mov    eax,r13d
   93cbb:	5b                   	pop    rbx
   93cbc:	41 5c                	pop    r12
   93cbe:	41 5d                	pop    r13
   93cc0:	41 5e                	pop    r14
   93cc2:	41 5f                	pop    r15
   93cc4:	5d                   	pop    rbp
   93cc5:	c3                   	ret
   93cc6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   93ccd:	00 00 00 
   93cd0:	48 8d 05 a1 2d 08 01 	lea    rax,[rip+0x1082da1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   93cd7:	41 bd 03 00 00 00    	mov    r13d,0x3
   93cdd:	83 38 01             	cmp    DWORD PTR [rax],0x1
   93ce0:	7e d2                	jle    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93ce2:	48 8d 3d 77 2d 08 01 	lea    rdi,[rip+0x1082d77]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93ce9:	e8 d2 da 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93cee:	bf ba 00 00 00       	mov    edi,0xba
   93cf3:	31 c0                	xor    eax,eax
   93cf5:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
   93cfa:	e8 b1 b9 f8 ff       	call   1f6b0 <syscall@plt>
   93cff:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
   93d04:	41 55                	push   r13
   93d06:	48 8d 0d 03 7d 10 00 	lea    rcx,[rip+0x107d03]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   93d0d:	f3 0f 59 05 33 48 10 	mulss  xmm0,DWORD PTR [rip+0x104833]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   93d14:	00 
   93d15:	68 92 0d 00 00       	push   0xd92
   93d1a:	48 89 c2             	mov    rdx,rax
   93d1d:	4c 8d 0d 8c 39 11 00 	lea    r9,[rip+0x11398c]        # 1a76b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bb40>
   93d24:	41 b8 92 0d 00 00    	mov    r8d,0xd92
   93d2a:	48 8d 35 de 1f 15 00 	lea    rsi,[rip+0x151fde]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   93d31:	b8 01 00 00 00       	mov    eax,0x1
   93d36:	48 8d 3d 23 49 10 00 	lea    rdi,[rip+0x104923]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   93d3d:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   93d41:	e8 ba 03 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   93d46:	5a                   	pop    rdx
   93d47:	59                   	pop    rcx
   93d48:	e9 67 ff ff ff       	jmp    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93d4d:	0f 1f 00             	nop    DWORD PTR [rax]
   93d50:	4c 89 e7             	mov    rdi,r12
   93d53:	e8 08 fe ff ff       	call   93b60 <nvmlDeviceGetDetailedEccErrors@@Base+0x1f0>
   93d58:	85 c0                	test   eax,eax
   93d5a:	0f 84 54 ff ff ff    	je     93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93d60:	4c 8d 35 11 2d 08 01 	lea    r14,[rip+0x1082d11]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   93d67:	41 83 3e 04          	cmp    DWORD PTR [r14],0x4
   93d6b:	0f 8f 97 00 00 00    	jg     93e08 <nvmlDeviceGetDetailedEccErrors@@Base+0x498>
   93d71:	8b 03                	mov    eax,DWORD PTR [rbx]
   93d73:	85 c0                	test   eax,eax
   93d75:	0f 85 39 ff ff ff    	jne    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93d7b:	48 89 de             	mov    rsi,rbx
   93d7e:	4c 89 e7             	mov    rdi,r12
   93d81:	e8 1a 48 fa ff       	call   385a0 <nvmlInternalGetExportTable@@Base+0x17350>
   93d86:	41 83 3e 04          	cmp    DWORD PTR [r14],0x4
   93d8a:	41 89 c5             	mov    r13d,eax
   93d8d:	0f 8e 21 ff ff ff    	jle    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93d93:	48 8d 3d c6 2c 08 01 	lea    rdi,[rip+0x1082cc6]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93d9a:	8b 1b                	mov    ebx,DWORD PTR [rbx]
   93d9c:	e8 1f da 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93da1:	bf ba 00 00 00       	mov    edi,0xba
   93da6:	31 c0                	xor    eax,eax
   93da8:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
   93dad:	e8 fe b8 f8 ff       	call   1f6b0 <syscall@plt>
   93db2:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
   93db7:	41 89 d9             	mov    r9d,ebx
   93dba:	41 b8 9b 0d 00 00    	mov    r8d,0xd9b
   93dc0:	f3 0f 59 05 80 47 10 	mulss  xmm0,DWORD PTR [rip+0x104780]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   93dc7:	00 
   93dc8:	48 89 c2             	mov    rdx,rax
   93dcb:	48 8d 0d 3e 7c 10 00 	lea    rcx,[rip+0x107c3e]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   93dd2:	b8 01 00 00 00       	mov    eax,0x1
   93dd7:	48 8d 35 b3 45 10 00 	lea    rsi,[rip+0x1045b3]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   93dde:	48 8d 3d 7b 46 10 00 	lea    rdi,[rip+0x10467b]        # 198460 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8f0>
   93de5:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   93de9:	e8 12 03 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   93dee:	e9 c1 fe ff ff       	jmp    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93df3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   93df8:	41 bd 02 00 00 00    	mov    r13d,0x2
   93dfe:	e9 b1 fe ff ff       	jmp    93cb4 <nvmlDeviceGetDetailedEccErrors@@Base+0x344>
   93e03:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   93e08:	48 8d 3d 51 2c 08 01 	lea    rdi,[rip+0x1082c51]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93e0f:	44 8b 3b             	mov    r15d,DWORD PTR [rbx]
   93e12:	e8 a9 d9 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93e17:	bf ba 00 00 00       	mov    edi,0xba
   93e1c:	31 c0                	xor    eax,eax
   93e1e:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
   93e23:	e8 88 b8 f8 ff       	call   1f6b0 <syscall@plt>
   93e28:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
   93e2d:	45 89 f9             	mov    r9d,r15d
   93e30:	41 b8 96 0d 00 00    	mov    r8d,0xd96
   93e36:	f3 0f 59 05 0a 47 10 	mulss  xmm0,DWORD PTR [rip+0x10470a]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   93e3d:	00 
   93e3e:	48 89 c2             	mov    rdx,rax
   93e41:	48 8d 0d c8 7b 10 00 	lea    rcx,[rip+0x107bc8]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   93e48:	b8 01 00 00 00       	mov    eax,0x1
   93e4d:	48 8d 35 3d 45 10 00 	lea    rsi,[rip+0x10453d]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   93e54:	48 8d 3d 05 46 10 00 	lea    rdi,[rip+0x104605]        # 198460 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8f0>
   93e5b:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   93e5f:	e8 9c 02 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   93e64:	e9 08 ff ff ff       	jmp    93d71 <nvmlDeviceGetDetailedEccErrors@@Base+0x401>
   93e69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

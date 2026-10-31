
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000116f30 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b3c0>:
  116f30:	55                   	push   rbp
  116f31:	48 89 e5             	mov    rbp,rsp
  116f34:	41 55                	push   r13
  116f36:	49 89 d5             	mov    r13,rdx
  116f39:	41 54                	push   r12
  116f3b:	48 83 ec 20          	sub    rsp,0x20
  116f3f:	48 85 f6             	test   rsi,rsi
  116f42:	74 08                	je     116f4c <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b3dc>
  116f44:	80 3e 01             	cmp    BYTE PTR [rsi],0x1
  116f47:	74 03                	je     116f4c <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b3dc>
  116f49:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
  116f4c:	48 8b be d8 56 02 00 	mov    rdi,QWORD PTR [rsi+0x256d8]
  116f53:	48 85 ff             	test   rdi,rdi
  116f56:	74 78                	je     116fd0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b460>
  116f58:	48 8b 47 50          	mov    rax,QWORD PTR [rdi+0x50]
  116f5c:	48 85 c0             	test   rax,rax
  116f5f:	74 6f                	je     116fd0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b460>
  116f61:	48 8b 00             	mov    rax,QWORD PTR [rax]
  116f64:	48 85 c0             	test   rax,rax
  116f67:	74 67                	je     116fd0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b460>
  116f69:	48 8d 4d ec          	lea    rcx,[rbp-0x14]
  116f6d:	ba 80 20 00 00       	mov    edx,0x2080
  116f72:	ff d0                	call   rax
  116f74:	41 89 c4             	mov    r12d,eax
  116f77:	85 c0                	test   eax,eax
  116f79:	75 5b                	jne    116fd6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b466>
  116f7b:	48 8d 05 7e 98 16 00 	lea    rax,[rip+0x16987e]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
  116f82:	48 8b b8 a0 5c e9 00 	mov    rdi,QWORD PTR [rax+0xe95ca0]
  116f89:	48 85 ff             	test   rdi,rdi
  116f8c:	0f 84 c6 00 00 00    	je     117058 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b4e8>
  116f92:	48 8b 57 68          	mov    rdx,QWORD PTR [rdi+0x68]
  116f96:	48 85 d2             	test   rdx,rdx
  116f99:	0f 84 b9 00 00 00    	je     117058 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b4e8>
  116f9f:	4c 8b 42 28          	mov    r8,QWORD PTR [rdx+0x28]
  116fa3:	4d 85 c0             	test   r8,r8
  116fa6:	0f 84 ac 00 00 00    	je     117058 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b4e8>
  116fac:	8b b0 8c 00 00 00    	mov    esi,DWORD PTR [rax+0x8c]
  116fb2:	8b 55 ec             	mov    edx,DWORD PTR [rbp-0x14]
  116fb5:	4c 89 e9             	mov    rcx,r13
  116fb8:	41 ff d0             	call   r8
  116fbb:	41 89 c4             	mov    r12d,eax
  116fbe:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
  116fc2:	44 89 e0             	mov    eax,r12d
  116fc5:	41 5c                	pop    r12
  116fc7:	41 5d                	pop    r13
  116fc9:	5d                   	pop    rbp
  116fca:	c3                   	ret
  116fcb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  116fd0:	41 bc 03 00 00 00    	mov    r12d,0x3
  116fd6:	48 8d 05 9b fa ff 00 	lea    rax,[rip+0xfffa9b]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  116fdd:	83 38 01             	cmp    DWORD PTR [rax],0x1
  116fe0:	7e dc                	jle    116fbe <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7b44e>
  116fe2:	48 8d 3d 77 fa ff 00 	lea    rdi,[rip+0xfffa77]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  116fe9:	e8 d2 a7 07 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  116fee:	bf ba 00 00 00       	mov    edi,0xba
  116ff3:	31 c0                	xor    eax,eax
  116ff5:	f3 0f 11 45 dc       	movss  DWORD PTR [rbp-0x24],xmm0
  116ffa:	e8 b1 86 f0 ff       	call   1f6b0 <syscall@plt>
  116fff:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [rbp-0x24]
  117004:	41 54                	push   r12
  117006:	4c 8d 0d e3 ae 0b 00 	lea    r9,[rip+0xbaee3]        # 1d1ef0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x136380>
  11700d:	f3 0f 59 05 33 15 08 	mulss  xmm0,DWORD PTR [rip+0x81533]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  117014:	00 
  117015:	6a 57                	push   0x57
  117017:	48 89 c2             	mov    rdx,rax
  11701a:	41 b8 57 00 00 00    	mov    r8d,0x57
  117020:	48 8d 0d e2 a0 0b 00 	lea    rcx,[rip+0xba0e2]        # 1d1109 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x135599>
  117027:	48 8d 35 e1 ec 0c 00 	lea    rsi,[rip+0xcece1]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  11702e:	b8 01 00 00 00       	mov    eax,0x1
  117033:	48 8d 3d 26 16 08 00 	lea    rdi,[rip+0x81626]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  11703a:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  11703e:	e8 bd d0 01 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  117043:	58                   	pop    rax
  117044:	5a                   	pop    rdx
  117045:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
  117049:	44 89 e0             	mov    eax,r12d
  11704c:	41 5c                	pop    r12
  11704e:	41 5d                	pop    r13
  117050:	5d                   	pop    rbp
  117051:	c3                   	ret
  117052:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  117058:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
  11705c:	41 bc 03 00 00 00    	mov    r12d,0x3
  117062:	44 89 e0             	mov    eax,r12d
  117065:	41 5c                	pop    r12
  117067:	41 5d                	pop    r13
  117069:	5d                   	pop    rbp
  11706a:	c3                   	ret
  11706b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

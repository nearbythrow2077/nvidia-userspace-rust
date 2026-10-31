
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000087f40 <nvmlDeviceGetSamples@@Base+0x4d0>:
   87f40:	55                   	push   rbp
   87f41:	48 89 e5             	mov    rbp,rsp
   87f44:	41 56                	push   r14
   87f46:	49 89 f6             	mov    r14,rsi
   87f49:	41 55                	push   r13
   87f4b:	48 8d 75 dc          	lea    rsi,[rbp-0x24]
   87f4f:	49 89 fd             	mov    r13,rdi
   87f52:	41 54                	push   r12
   87f54:	48 83 ec 28          	sub    rsp,0x28
   87f58:	e8 73 dc fe ff       	call   75bd0 <nvmlGpmSetStreamingEnabled@@Base+0x1e0>
   87f5d:	41 89 c4             	mov    r12d,eax
   87f60:	83 f8 02             	cmp    eax,0x2
   87f63:	74 0f                	je     87f74 <nvmlDeviceGetSamples@@Base+0x504>
   87f65:	83 f8 0f             	cmp    eax,0xf
   87f68:	74 0a                	je     87f74 <nvmlDeviceGetSamples@@Base+0x504>
   87f6a:	85 c0                	test   eax,eax
   87f6c:	74 1a                	je     87f88 <nvmlDeviceGetSamples@@Base+0x518>
   87f6e:	41 bc e7 03 00 00    	mov    r12d,0x3e7
   87f74:	48 83 c4 28          	add    rsp,0x28
   87f78:	44 89 e0             	mov    eax,r12d
   87f7b:	41 5c                	pop    r12
   87f7d:	41 5d                	pop    r13
   87f7f:	41 5e                	pop    r14
   87f81:	5d                   	pop    rbp
   87f82:	c3                   	ret
   87f83:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   87f88:	8b 4d dc             	mov    ecx,DWORD PTR [rbp-0x24]
   87f8b:	85 c9                	test   ecx,ecx
   87f8d:	0f 84 8d 00 00 00    	je     88020 <nvmlDeviceGetSamples@@Base+0x5b0>
   87f93:	4d 85 ed             	test   r13,r13
   87f96:	0f 84 fc 00 00 00    	je     88098 <nvmlDeviceGetSamples@@Base+0x628>
   87f9c:	4d 85 f6             	test   r14,r14
   87f9f:	0f 84 f3 00 00 00    	je     88098 <nvmlDeviceGetSamples@@Base+0x628>
   87fa5:	41 80 7d 00 01       	cmp    BYTE PTR [r13+0x0],0x1
   87faa:	74 2f                	je     87fdb <nvmlDeviceGetSamples@@Base+0x56b>
   87fac:	49 83 7d 20 00       	cmp    QWORD PTR [r13+0x20],0x0
   87fb1:	0f 84 04 01 00 00    	je     880bb <nvmlDeviceGetSamples@@Base+0x64b>
   87fb7:	41 8b 45 14          	mov    eax,DWORD PTR [r13+0x14]
   87fbb:	85 c0                	test   eax,eax
   87fbd:	0f 84 d5 00 00 00    	je     88098 <nvmlDeviceGetSamples@@Base+0x628>
   87fc3:	41 8b 55 1c          	mov    edx,DWORD PTR [r13+0x1c]
   87fc7:	85 d2                	test   edx,edx
   87fc9:	0f 85 c9 00 00 00    	jne    88098 <nvmlDeviceGetSamples@@Base+0x628>
   87fcf:	41 8b 45 10          	mov    eax,DWORD PTR [r13+0x10]
   87fd3:	85 c0                	test   eax,eax
   87fd5:	0f 84 bd 00 00 00    	je     88098 <nvmlDeviceGetSamples@@Base+0x628>
   87fdb:	49 8b bd d8 56 02 00 	mov    rdi,QWORD PTR [r13+0x256d8]
   87fe2:	48 85 ff             	test   rdi,rdi
   87fe5:	0f 84 c5 00 00 00    	je     880b0 <nvmlDeviceGetSamples@@Base+0x640>
   87feb:	48 8b 47 68          	mov    rax,QWORD PTR [rdi+0x68]
   87fef:	48 85 c0             	test   rax,rax
   87ff2:	0f 84 b8 00 00 00    	je     880b0 <nvmlDeviceGetSamples@@Base+0x640>
   87ff8:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   87ffc:	48 85 c0             	test   rax,rax
   87fff:	0f 84 ab 00 00 00    	je     880b0 <nvmlDeviceGetSamples@@Base+0x640>
   88005:	48 83 c4 28          	add    rsp,0x28
   88009:	4c 89 f2             	mov    rdx,r14
   8800c:	4c 89 ee             	mov    rsi,r13
   8800f:	41 5c                	pop    r12
   88011:	41 5d                	pop    r13
   88013:	41 5e                	pop    r14
   88015:	5d                   	pop    rbp
   88016:	ff e0                	jmp    rax
   88018:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   8801f:	00 
   88020:	48 8d 05 51 ea 08 01 	lea    rax,[rip+0x108ea51]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   88027:	41 bc 03 00 00 00    	mov    r12d,0x3
   8802d:	83 38 03             	cmp    DWORD PTR [rax],0x3
   88030:	0f 8e 3e ff ff ff    	jle    87f74 <nvmlDeviceGetSamples@@Base+0x504>
   88036:	48 8d 3d 23 ea 08 01 	lea    rdi,[rip+0x108ea23]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   8803d:	e8 7e 97 10 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   88042:	bf ba 00 00 00       	mov    edi,0xba
   88047:	31 c0                	xor    eax,eax
   88049:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
   8804e:	e8 5d 76 f9 ff       	call   1f6b0 <syscall@plt>
   88053:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
   88058:	f3 0f 59 05 e8 04 11 	mulss  xmm0,DWORD PTR [rip+0x1104e8]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   8805f:	00 
   88060:	41 b8 4c 20 00 00    	mov    r8d,0x204c
   88066:	48 89 c2             	mov    rdx,rax
   88069:	48 8d 0d a0 39 11 00 	lea    rcx,[rip+0x1139a0]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   88070:	48 8d 35 4b 03 11 00 	lea    rsi,[rip+0x11034b]        # 1983c2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc852>
   88077:	b8 01 00 00 00       	mov    eax,0x1
   8807c:	48 8d 3d 8d 03 11 00 	lea    rdi,[rip+0x11038d]        # 198410 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8a0>
   88083:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   88087:	e8 74 c0 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   8808c:	e9 e3 fe ff ff       	jmp    87f74 <nvmlDeviceGetSamples@@Base+0x504>
   88091:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   88098:	48 83 c4 28          	add    rsp,0x28
   8809c:	41 bc 02 00 00 00    	mov    r12d,0x2
   880a2:	44 89 e0             	mov    eax,r12d
   880a5:	41 5c                	pop    r12
   880a7:	41 5d                	pop    r13
   880a9:	41 5e                	pop    r14
   880ab:	5d                   	pop    rbp
   880ac:	c3                   	ret
   880ad:	0f 1f 00             	nop    DWORD PTR [rax]
   880b0:	41 bc 03 00 00 00    	mov    r12d,0x3
   880b6:	e9 b9 fe ff ff       	jmp    87f74 <nvmlDeviceGetSamples@@Base+0x504>
   880bb:	48 83 c4 28          	add    rsp,0x28
   880bf:	4c 89 f6             	mov    rsi,r14
   880c2:	4c 89 ef             	mov    rdi,r13
   880c5:	41 5c                	pop    r12
   880c7:	41 5d                	pop    r13
   880c9:	41 5e                	pop    r14
   880cb:	5d                   	pop    rbp
   880cc:	e9 1f fb fa ff       	jmp    37bf0 <nvmlInternalGetExportTable@@Base+0x169a0>
   880d1:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   880d8:	00 00 00 
   880db:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

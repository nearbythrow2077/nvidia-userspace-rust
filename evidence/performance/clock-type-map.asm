
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000010d130 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x715c0>:
  10d130:	55                   	push   rbp
  10d131:	48 89 e5             	mov    rbp,rsp
  10d134:	41 56                	push   r14
  10d136:	41 55                	push   r13
  10d138:	41 89 d5             	mov    r13d,edx
  10d13b:	41 54                	push   r12
  10d13d:	53                   	push   rbx
  10d13e:	48 89 f3             	mov    rbx,rsi
  10d141:	48 83 ec 10          	sub    rsp,0x10
  10d145:	8b 86 bc 52 02 00    	mov    eax,DWORD PTR [rsi+0x252bc]
  10d14b:	85 c0                	test   eax,eax
  10d14d:	75 42                	jne    10d191 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x71621>
  10d14f:	49 89 fe             	mov    r14,rdi
  10d152:	4c 8d a6 c0 52 02 00 	lea    r12,[rsi+0x252c0]
  10d159:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  10d160:	31 d2                	xor    edx,edx
  10d162:	be 01 00 00 00       	mov    esi,0x1
  10d167:	4c 89 e7             	mov    rdi,r12
  10d16a:	e8 c1 46 08 00       	call   191830 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cc0>
  10d16f:	85 c0                	test   eax,eax
  10d171:	75 ed                	jne    10d160 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x715f0>
  10d173:	8b 83 bc 52 02 00    	mov    eax,DWORD PTR [rbx+0x252bc]
  10d179:	85 c0                	test   eax,eax
  10d17b:	0f 84 df 00 00 00    	je     10d260 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x716f0>
  10d181:	31 f6                	xor    esi,esi
  10d183:	4c 89 e7             	mov    rdi,r12
  10d186:	8b 83 c0 52 02 00    	mov    eax,DWORD PTR [rbx+0x252c0]
  10d18c:	e8 af 46 08 00       	call   191840 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cd0>
  10d191:	44 8b a3 c4 52 02 00 	mov    r12d,DWORD PTR [rbx+0x252c4]
  10d198:	48 8d 83 5c 52 02 00 	lea    rax,[rbx+0x2525c]
  10d19f:	45 85 e4             	test   r12d,r12d
  10d1a2:	75 34                	jne    10d1d8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x71668>
  10d1a4:	44 39 28             	cmp    DWORD PTR [rax],r13d
  10d1a7:	0f 84 d3 00 00 00    	je     10d280 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x71710>
  10d1ad:	41 83 c4 01          	add    r12d,0x1
  10d1b1:	48 83 c0 18          	add    rax,0x18
  10d1b5:	41 83 fc 04          	cmp    r12d,0x4
  10d1b9:	75 e9                	jne    10d1a4 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x71634>
  10d1bb:	41 bc 03 00 00 00    	mov    r12d,0x3
  10d1c1:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
  10d1c5:	44 89 e0             	mov    eax,r12d
  10d1c8:	5b                   	pop    rbx
  10d1c9:	41 5c                	pop    r12
  10d1cb:	41 5d                	pop    r13
  10d1cd:	41 5e                	pop    r14
  10d1cf:	5d                   	pop    rbp
  10d1d0:	c3                   	ret
  10d1d1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  10d1d8:	48 8d 05 99 98 00 01 	lea    rax,[rip+0x1009899]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10d1df:	83 38 01             	cmp    DWORD PTR [rax],0x1
  10d1e2:	7e dd                	jle    10d1c1 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x71651>
  10d1e4:	48 8d 3d 75 98 00 01 	lea    rdi,[rip+0x1009875]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10d1eb:	e8 d0 45 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10d1f0:	bf ba 00 00 00       	mov    edi,0xba
  10d1f5:	31 c0                	xor    eax,eax
  10d1f7:	f3 0f 11 45 dc       	movss  DWORD PTR [rbp-0x24],xmm0
  10d1fc:	e8 af 24 f1 ff       	call   1f6b0 <syscall@plt>
  10d201:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [rbp-0x24]
  10d206:	41 54                	push   r12
  10d208:	4c 8d 0d c1 38 0c 00 	lea    r9,[rip+0xc38c1]        # 1d0ad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x134f60>
  10d20f:	f3 0f 59 05 31 b3 08 	mulss  xmm0,DWORD PTR [rip+0x8b331]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10d216:	00 
  10d217:	68 5c 0c 00 00       	push   0xc5c
  10d21c:	48 89 c2             	mov    rdx,rax
  10d21f:	41 b8 5c 0c 00 00    	mov    r8d,0xc5c
  10d225:	48 8d 0d a4 d8 0b 00 	lea    rcx,[rip+0xbd8a4]        # 1caad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x12ef60>
  10d22c:	48 8d 35 dc 8a 0d 00 	lea    rsi,[rip+0xd8adc]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  10d233:	b8 01 00 00 00       	mov    eax,0x1
  10d238:	48 8d 3d 21 b4 08 00 	lea    rdi,[rip+0x8b421]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  10d23f:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10d243:	e8 b8 6e 02 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  10d248:	58                   	pop    rax
  10d249:	5a                   	pop    rdx
  10d24a:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
  10d24e:	44 89 e0             	mov    eax,r12d
  10d251:	5b                   	pop    rbx
  10d252:	41 5c                	pop    r12
  10d254:	41 5d                	pop    r13
  10d256:	41 5e                	pop    r14
  10d258:	5d                   	pop    rbp
  10d259:	c3                   	ret
  10d25a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

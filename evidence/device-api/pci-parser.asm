
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000003a210 <nvmlDeviceGetCudaComputeCapability@@Base+0x1d0>:
   3a210:	48 85 ff             	test   rdi,rdi
   3a213:	0f 84 17 01 00 00    	je     3a330 <nvmlDeviceGetCudaComputeCapability@@Base+0x2f0>
   3a219:	55                   	push   rbp
   3a21a:	48 89 e5             	mov    rbp,rsp
   3a21d:	41 57                	push   r15
   3a21f:	41 56                	push   r14
   3a221:	41 55                	push   r13
   3a223:	41 54                	push   r12
   3a225:	53                   	push   rbx
   3a226:	48 89 f3             	mov    rbx,rsi
   3a229:	48 83 ec 28          	sub    rsp,0x28
   3a22d:	48 85 f6             	test   rsi,rsi
   3a230:	0f 84 ca 00 00 00    	je     3a300 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c0>
   3a236:	48 85 d2             	test   rdx,rdx
   3a239:	49 89 d5             	mov    r13,rdx
   3a23c:	49 89 ce             	mov    r14,rcx
   3a23f:	0f 94 c2             	sete   dl
   3a242:	48 85 c9             	test   rcx,rcx
   3a245:	0f 94 c0             	sete   al
   3a248:	08 c2                	or     dl,al
   3a24a:	0f 85 b0 00 00 00    	jne    3a300 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c0>
   3a250:	4d 89 c7             	mov    r15,r8
   3a253:	4d 85 c0             	test   r8,r8
   3a256:	0f 84 a4 00 00 00    	je     3a300 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c0>
   3a25c:	48 83 ec 08          	sub    rsp,0x8
   3a260:	4c 8d 5d cf          	lea    r11,[rbp-0x31]
   3a264:	48 89 f2             	mov    rdx,rsi
   3a267:	4d 89 c1             	mov    r9,r8
   3a26a:	41 53                	push   r11
   3a26c:	49 89 c8             	mov    r8,rcx
   3a26f:	48 8d 35 b8 19 16 00 	lea    rsi,[rip+0x1619b8]        # 19bc2e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1000be>
   3a276:	4c 89 e9             	mov    rcx,r13
   3a279:	31 c0                	xor    eax,eax
   3a27b:	4c 89 5d b8          	mov    QWORD PTR [rbp-0x48],r11
   3a27f:	49 89 fc             	mov    r12,rdi
   3a282:	e8 b9 55 fe ff       	call   1f840 <__isoc99_sscanf@plt>
   3a287:	5a                   	pop    rdx
   3a288:	45 31 d2             	xor    r10d,r10d
   3a28b:	59                   	pop    rcx
   3a28c:	83 f8 04             	cmp    eax,0x4
   3a28f:	74 75                	je     3a306 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c6>
   3a291:	4c 8b 5d b8          	mov    r11,QWORD PTR [rbp-0x48]
   3a295:	31 c0                	xor    eax,eax
   3a297:	4d 89 f0             	mov    r8,r14
   3a29a:	4c 89 e9             	mov    rcx,r13
   3a29d:	48 89 da             	mov    rdx,rbx
   3a2a0:	48 8d 35 95 19 16 00 	lea    rsi,[rip+0x161995]        # 19bc3c <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1000cc>
   3a2a7:	4c 89 e7             	mov    rdi,r12
   3a2aa:	44 89 55 b4          	mov    DWORD PTR [rbp-0x4c],r10d
   3a2ae:	4d 89 d9             	mov    r9,r11
   3a2b1:	e8 8a 55 fe ff       	call   1f840 <__isoc99_sscanf@plt>
   3a2b6:	4c 8b 5d b8          	mov    r11,QWORD PTR [rbp-0x48]
   3a2ba:	44 8b 55 b4          	mov    r10d,DWORD PTR [rbp-0x4c]
   3a2be:	83 f8 03             	cmp    eax,0x3
   3a2c1:	74 5d                	je     3a320 <nvmlDeviceGetCudaComputeCapability@@Base+0x2e0>
   3a2c3:	4d 89 d9             	mov    r9,r11
   3a2c6:	4d 89 f8             	mov    r8,r15
   3a2c9:	4c 89 f1             	mov    rcx,r14
   3a2cc:	4c 89 ea             	mov    rdx,r13
   3a2cf:	48 8d 35 5b 19 16 00 	lea    rsi,[rip+0x16195b]        # 19bc31 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1000c1>
   3a2d6:	4c 89 e7             	mov    rdi,r12
   3a2d9:	31 c0                	xor    eax,eax
   3a2db:	e8 60 55 fe ff       	call   1f840 <__isoc99_sscanf@plt>
   3a2e0:	41 ba 02 00 00 00    	mov    r10d,0x2
   3a2e6:	83 f8 03             	cmp    eax,0x3
   3a2e9:	75 1b                	jne    3a306 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c6>
   3a2eb:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
   3a2f1:	45 31 d2             	xor    r10d,r10d
   3a2f4:	eb 10                	jmp    3a306 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c6>
   3a2f6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3a2fd:	00 00 00 
   3a300:	41 ba 02 00 00 00    	mov    r10d,0x2
   3a306:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   3a30a:	44 89 d0             	mov    eax,r10d
   3a30d:	5b                   	pop    rbx
   3a30e:	41 5c                	pop    r12
   3a310:	41 5d                	pop    r13
   3a312:	41 5e                	pop    r14
   3a314:	41 5f                	pop    r15
   3a316:	5d                   	pop    rbp
   3a317:	c3                   	ret
   3a318:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   3a31f:	00 
   3a320:	41 c7 07 00 00 00 00 	mov    DWORD PTR [r15],0x0
   3a327:	eb dd                	jmp    3a306 <nvmlDeviceGetCudaComputeCapability@@Base+0x2c6>
   3a329:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   3a330:	41 ba 02 00 00 00    	mov    r10d,0x2
   3a336:	44 89 d0             	mov    eax,r10d
   3a339:	c3                   	ret
   3a33a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

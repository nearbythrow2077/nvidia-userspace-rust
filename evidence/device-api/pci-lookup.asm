
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000003a4a0 <nvmlDeviceGetCudaComputeCapability@@Base+0x460>:
   3a4a0:	55                   	push   rbp
   3a4a1:	48 89 e5             	mov    rbp,rsp
   3a4a4:	41 55                	push   r13
   3a4a6:	41 54                	push   r12
   3a4a8:	53                   	push   rbx
   3a4a9:	48 83 ec 28          	sub    rsp,0x28
   3a4ad:	48 85 ff             	test   rdi,rdi
   3a4b0:	0f 84 da 00 00 00    	je     3a590 <nvmlDeviceGetCudaComputeCapability@@Base+0x550>
   3a4b6:	48 89 f3             	mov    rbx,rsi
   3a4b9:	48 85 f6             	test   rsi,rsi
   3a4bc:	0f 84 ce 00 00 00    	je     3a590 <nvmlDeviceGetCudaComputeCapability@@Base+0x550>
   3a4c2:	48 8d 4d d8          	lea    rcx,[rbp-0x28]
   3a4c6:	48 8d 55 d0          	lea    rdx,[rbp-0x30]
   3a4ca:	48 8d 75 d4          	lea    rsi,[rbp-0x2c]
   3a4ce:	4c 8d 45 dc          	lea    r8,[rbp-0x24]
   3a4d2:	e8 39 fd ff ff       	call   3a210 <nvmlDeviceGetCudaComputeCapability@@Base+0x1d0>
   3a4d7:	41 89 c4             	mov    r12d,eax
   3a4da:	85 c0                	test   eax,eax
   3a4dc:	0f 85 97 00 00 00    	jne    3a579 <nvmlDeviceGetCudaComputeCapability@@Base+0x539>
   3a4e2:	8b 4d dc             	mov    ecx,DWORD PTR [rbp-0x24]
   3a4e5:	41 bc 02 00 00 00    	mov    r12d,0x2
   3a4eb:	85 c9                	test   ecx,ecx
   3a4ed:	0f 85 86 00 00 00    	jne    3a579 <nvmlDeviceGetCudaComputeCapability@@Base+0x539>
   3a4f3:	4c 8d 2d 06 63 24 00 	lea    r13,[rip+0x246306]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
   3a4fa:	49 8b bd a0 5c e9 00 	mov    rdi,QWORD PTR [r13+0xe95ca0]
   3a501:	48 85 ff             	test   rdi,rdi
   3a504:	0f 84 9e 00 00 00    	je     3a5a8 <nvmlDeviceGetCudaComputeCapability@@Base+0x568>
   3a50a:	48 8b 47 20          	mov    rax,QWORD PTR [rdi+0x20]
   3a50e:	48 85 c0             	test   rax,rax
   3a511:	0f 84 91 00 00 00    	je     3a5a8 <nvmlDeviceGetCudaComputeCapability@@Base+0x568>
   3a517:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   3a51b:	48 85 c0             	test   rax,rax
   3a51e:	0f 84 84 00 00 00    	je     3a5a8 <nvmlDeviceGetCudaComputeCapability@@Base+0x568>
   3a524:	0f b7 4d d8          	movzx  ecx,WORD PTR [rbp-0x28]
   3a528:	0f b7 55 d0          	movzx  edx,WORD PTR [rbp-0x30]
   3a52c:	49 89 d8             	mov    r8,rbx
   3a52f:	8b 75 d4             	mov    esi,DWORD PTR [rbp-0x2c]
   3a532:	ff d0                	call   rax
   3a534:	41 89 c4             	mov    r12d,eax
   3a537:	85 c0                	test   eax,eax
   3a539:	75 73                	jne    3a5ae <nvmlDeviceGetCudaComputeCapability@@Base+0x56e>
   3a53b:	49 8b bd a0 5c e9 00 	mov    rdi,QWORD PTR [r13+0xe95ca0]
   3a542:	48 85 ff             	test   rdi,rdi
   3a545:	0f 84 dd 00 00 00    	je     3a628 <nvmlDeviceGetCudaComputeCapability@@Base+0x5e8>
   3a54b:	48 8b 47 20          	mov    rax,QWORD PTR [rdi+0x20]
   3a54f:	48 85 c0             	test   rax,rax
   3a552:	0f 84 d0 00 00 00    	je     3a628 <nvmlDeviceGetCudaComputeCapability@@Base+0x5e8>
   3a558:	48 8b 80 b8 00 00 00 	mov    rax,QWORD PTR [rax+0xb8]
   3a55f:	48 85 c0             	test   rax,rax
   3a562:	0f 84 c0 00 00 00    	je     3a628 <nvmlDeviceGetCudaComputeCapability@@Base+0x5e8>
   3a568:	48 8b 33             	mov    rsi,QWORD PTR [rbx]
   3a56b:	ff d0                	call   rax
   3a56d:	41 89 c4             	mov    r12d,eax
   3a570:	83 f8 09             	cmp    eax,0x9
   3a573:	0f 84 bf 00 00 00    	je     3a638 <nvmlDeviceGetCudaComputeCapability@@Base+0x5f8>
   3a579:	48 8d 65 e8          	lea    rsp,[rbp-0x18]
   3a57d:	44 89 e0             	mov    eax,r12d
   3a580:	5b                   	pop    rbx
   3a581:	41 5c                	pop    r12
   3a583:	41 5d                	pop    r13
   3a585:	5d                   	pop    rbp
   3a586:	c3                   	ret
   3a587:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   3a58e:	00 00 
   3a590:	48 8d 65 e8          	lea    rsp,[rbp-0x18]
   3a594:	41 bc 02 00 00 00    	mov    r12d,0x2
   3a59a:	5b                   	pop    rbx
   3a59b:	44 89 e0             	mov    eax,r12d
   3a59e:	41 5c                	pop    r12
   3a5a0:	41 5d                	pop    r13
   3a5a2:	5d                   	pop    rbp
   3a5a3:	c3                   	ret
   3a5a4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   3a5a8:	41 bc 03 00 00 00    	mov    r12d,0x3
   3a5ae:	48 8d 05 c3 c4 0d 01 	lea    rax,[rip+0x10dc4c3]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   3a5b5:	83 38 01             	cmp    DWORD PTR [rax],0x1
   3a5b8:	7e bf                	jle    3a579 <nvmlDeviceGetCudaComputeCapability@@Base+0x539>
   3a5ba:	48 8d 3d 9f c4 0d 01 	lea    rdi,[rip+0x10dc49f]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3a5c1:	e8 fa 71 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3a5c6:	bf ba 00 00 00       	mov    edi,0xba
   3a5cb:	31 c0                	xor    eax,eax
   3a5cd:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
   3a5d2:	e8 d9 50 fe ff       	call   1f6b0 <syscall@plt>
   3a5d7:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
   3a5dc:	41 54                	push   r12
   3a5de:	4c 8d 0d 1b d4 16 00 	lea    r9,[rip+0x16d41b]        # 1a7a00 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10be90>
   3a5e5:	f3 0f 59 05 5b df 15 	mulss  xmm0,DWORD PTR [rip+0x15df5b]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3a5ec:	00 
   3a5ed:	68 c9 05 00 00       	push   0x5c9
   3a5f2:	48 89 c2             	mov    rdx,rax
   3a5f5:	41 b8 c9 05 00 00    	mov    r8d,0x5c9
   3a5fb:	48 8d 0d 0e 14 16 00 	lea    rcx,[rip+0x16140e]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   3a602:	48 8d 35 06 b7 1a 00 	lea    rsi,[rip+0x1ab706]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   3a609:	b8 01 00 00 00       	mov    eax,0x1
   3a60e:	48 8d 3d 4b e0 15 00 	lea    rdi,[rip+0x15e04b]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   3a615:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   3a619:	e8 e2 9a 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3a61e:	58                   	pop    rax
   3a61f:	5a                   	pop    rdx

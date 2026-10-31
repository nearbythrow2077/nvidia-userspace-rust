
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000433b0 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1a60>:
   433b0:	55                   	push   rbp
   433b1:	48 89 e5             	mov    rbp,rsp
   433b4:	41 54                	push   r12
   433b6:	53                   	push   rbx
   433b7:	48 83 ec 20          	sub    rsp,0x20
   433bb:	48 85 ff             	test   rdi,rdi
   433be:	0f 84 94 00 00 00    	je     43458 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b08>
   433c4:	80 3f 01             	cmp    BYTE PTR [rdi],0x1
   433c7:	48 89 d3             	mov    rbx,rdx
   433ca:	74 26                	je     433f2 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1aa2>
   433cc:	8b 47 14             	mov    eax,DWORD PTR [rdi+0x14]
   433cf:	41 bc 02 00 00 00    	mov    r12d,0x2
   433d5:	85 c0                	test   eax,eax
   433d7:	74 6c                	je     43445 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1af5>
   433d9:	44 8b 4f 1c          	mov    r9d,DWORD PTR [rdi+0x1c]
   433dd:	45 85 c9             	test   r9d,r9d
   433e0:	75 63                	jne    43445 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1af5>
   433e2:	44 8b 47 10          	mov    r8d,DWORD PTR [rdi+0x10]
   433e6:	45 85 c0             	test   r8d,r8d
   433e9:	74 5a                	je     43445 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1af5>
   433eb:	48 83 7f 20 00       	cmp    QWORD PTR [rdi+0x20],0x0
   433f0:	74 53                	je     43445 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1af5>
   433f2:	48 85 db             	test   rbx,rbx
   433f5:	74 61                	je     43458 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b08>
   433f7:	85 f6                	test   esi,esi
   433f9:	75 5d                	jne    43458 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b08>
   433fb:	4c 8b 87 d8 56 02 00 	mov    r8,QWORD PTR [rdi+0x256d8]
   43402:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [rbp-0x14],0x0
   43409:	4d 85 c0             	test   r8,r8
   4340c:	74 62                	je     43470 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b20>
   4340e:	49 8b 80 18 01 00 00 	mov    rax,QWORD PTR [r8+0x118]
   43415:	48 85 c0             	test   rax,rax
   43418:	74 56                	je     43470 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b20>
   4341a:	48 8b 00             	mov    rax,QWORD PTR [rax]
   4341d:	48 85 c0             	test   rax,rax
   43420:	74 4e                	je     43470 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b20>
   43422:	48 89 fe             	mov    rsi,rdi
   43425:	48 8d 4d ec          	lea    rcx,[rbp-0x14]
   43429:	31 d2                	xor    edx,edx
   4342b:	4c 89 c7             	mov    rdi,r8
   4342e:	ff d0                	call   rax
   43430:	41 89 c4             	mov    r12d,eax
   43433:	85 c0                	test   eax,eax
   43435:	75 3f                	jne    43476 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1b26>
   43437:	8b 45 ec             	mov    eax,DWORD PTR [rbp-0x14]
   4343a:	85 c0                	test   eax,eax
   4343c:	44 89 e0             	mov    eax,r12d
   4343f:	0f 49 45 ec          	cmovns eax,DWORD PTR [rbp-0x14]
   43443:	89 03                	mov    DWORD PTR [rbx],eax
   43445:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   43449:	44 89 e0             	mov    eax,r12d
   4344c:	5b                   	pop    rbx
   4344d:	41 5c                	pop    r12
   4344f:	5d                   	pop    rbp
   43450:	c3                   	ret
   43451:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   43458:	48 8d 65 f0          	lea    rsp,[rbp-0x10]
   4345c:	41 bc 02 00 00 00    	mov    r12d,0x2
   43462:	44 89 e0             	mov    eax,r12d
   43465:	5b                   	pop    rbx
   43466:	41 5c                	pop    r12
   43468:	5d                   	pop    rbp
   43469:	c3                   	ret
   4346a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   43470:	41 bc 03 00 00 00    	mov    r12d,0x3
   43476:	48 8d 05 fb 35 0d 01 	lea    rax,[rip+0x10d35fb]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   4347d:	83 38 01             	cmp    DWORD PTR [rax],0x1
   43480:	7e c3                	jle    43445 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1af5>
   43482:	48 8d 3d d7 35 0d 01 	lea    rdi,[rip+0x10d35d7]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   43489:	e8 32 e3 14 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   4348e:	bf ba 00 00 00       	mov    edi,0xba
   43493:	31 c0                	xor    eax,eax
   43495:	f3 0f 11 45 dc       	movss  DWORD PTR [rbp-0x24],xmm0
   4349a:	e8 11 c2 fd ff       	call   1f6b0 <syscall@plt>
   4349f:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [rbp-0x24]
   434a4:	41 54                	push   r12
   434a6:	48 8d 0d 63 85 15 00 	lea    rcx,[rip+0x158563]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   434ad:	f3 0f 59 05 93 50 15 	mulss  xmm0,DWORD PTR [rip+0x155093]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   434b4:	00 
   434b5:	68 6e 10 00 00       	push   0x106e
   434ba:	48 89 c2             	mov    rdx,rax
   434bd:	4c 8d 0d 8c 41 16 00 	lea    r9,[rip+0x16418c]        # 1a7650 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bae0>
   434c4:	41 b8 6e 10 00 00    	mov    r8d,0x106e
   434ca:	48 8d 35 3e 28 1a 00 	lea    rsi,[rip+0x1a283e]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   434d1:	b8 01 00 00 00       	mov    eax,0x1
   434d6:	48 8d 3d 83 51 15 00 	lea    rdi,[rip+0x155183]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   434dd:	f3                   	repz
   434de:	0f                   	.byte 0xf
   434df:	5a                   	pop    rdx

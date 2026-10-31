
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000b52d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19760>:
   b52d0:	55                   	push   rbp
   b52d1:	48 89 e5             	mov    rbp,rsp
   b52d4:	41 57                	push   r15
   b52d6:	49 89 f7             	mov    r15,rsi
   b52d9:	41 56                	push   r14
   b52db:	41 55                	push   r13
   b52dd:	49 89 fd             	mov    r13,rdi
   b52e0:	41 54                	push   r12
   b52e2:	53                   	push   rbx
   b52e3:	89 d3                	mov    ebx,edx
   b52e5:	48 83 ec 58          	sub    rsp,0x58
   b52e9:	48 89 4d 88          	mov    QWORD PTR [rbp-0x78],rcx
   b52ed:	48 85 f6             	test   rsi,rsi
   b52f0:	74 08                	je     b52fa <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1978a>
   b52f2:	80 3e 01             	cmp    BYTE PTR [rsi],0x1
   b52f5:	74 03                	je     b52fa <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1978a>
   b52f7:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
   b52fa:	41 8b 87 e0 06 00 00 	mov    eax,DWORD PTR [r15+0x6e0]
   b5301:	85 c0                	test   eax,eax
   b5303:	75 3e                	jne    b5343 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x197d3>
   b5305:	4d 8d a7 e4 06 00 00 	lea    r12,[r15+0x6e4]
   b530c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   b5310:	31 d2                	xor    edx,edx
   b5312:	be 01 00 00 00       	mov    esi,0x1
   b5317:	4c 89 e7             	mov    rdi,r12
   b531a:	e8 11 c5 0d 00       	call   191830 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cc0>
   b531f:	85 c0                	test   eax,eax
   b5321:	75 ed                	jne    b5310 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x197a0>
   b5323:	41 8b 87 e0 06 00 00 	mov    eax,DWORD PTR [r15+0x6e0]
   b532a:	85 c0                	test   eax,eax
   b532c:	0f 84 76 01 00 00    	je     b54a8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19938>
   b5332:	31 f6                	xor    esi,esi
   b5334:	4c 89 e7             	mov    rdi,r12
   b5337:	41 8b 87 e4 06 00 00 	mov    eax,DWORD PTR [r15+0x6e4]
   b533e:	e8 fd c4 0d 00       	call   191840 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cd0>
   b5343:	45 8b a7 e8 06 00 00 	mov    r12d,DWORD PTR [r15+0x6e8]
   b534a:	45 85 e4             	test   r12d,r12d
   b534d:	75 69                	jne    b53b8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19848>
   b534f:	49 8b b7 f0 06 00 00 	mov    rsi,QWORD PTR [r15+0x6f0]
   b5356:	49 8d 97 8c 06 00 00 	lea    rdx,[r15+0x68c]
   b535d:	31 c0                	xor    eax,eax
   b535f:	48 85 f6             	test   rsi,rsi
   b5362:	75 1d                	jne    b5381 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19811>
   b5364:	e9 c7 00 00 00       	jmp    b5430 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x198c0>
   b5369:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   b5370:	48 83 c0 01          	add    rax,0x1
   b5374:	48 83 c2 0c          	add    rdx,0xc
   b5378:	48 39 c6             	cmp    rsi,rax
   b537b:	0f 84 af 00 00 00    	je     b5430 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x198c0>
   b5381:	89 c1                	mov    ecx,eax
   b5383:	39 1a                	cmp    DWORD PTR [rdx],ebx
   b5385:	75 e9                	jne    b5370 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19800>
   b5387:	41 80 3f 01          	cmp    BYTE PTR [r15],0x1
   b538b:	74 04                	je     b5391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19821>
   b538d:	41 8b 47 14          	mov    eax,DWORD PTR [r15+0x14]
   b5391:	48 8d 04 49          	lea    rax,[rcx+rcx*2]
   b5395:	48 8b 5d 88          	mov    rbx,QWORD PTR [rbp-0x78]
   b5399:	41 8b 84 87 94 06 00 	mov    eax,DWORD PTR [r15+rax*4+0x694]
   b53a0:	00 
   b53a1:	89 03                	mov    DWORD PTR [rbx],eax
   b53a3:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   b53a7:	44 89 e0             	mov    eax,r12d
   b53aa:	5b                   	pop    rbx
   b53ab:	41 5c                	pop    r12
   b53ad:	41 5d                	pop    r13
   b53af:	41 5e                	pop    r14
   b53b1:	41 5f                	pop    r15
   b53b3:	5d                   	pop    rbp
   b53b4:	c3                   	ret
   b53b5:	0f 1f 00             	nop    DWORD PTR [rax]
   b53b8:	48 8d 05 b9 16 06 01 	lea    rax,[rip+0x10616b9]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b53bf:	83 38 01             	cmp    DWORD PTR [rax],0x1
   b53c2:	7e df                	jle    b53a3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19833>
   b53c4:	48 8d 3d 95 16 06 01 	lea    rdi,[rip+0x1061695]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b53cb:	e8 f0 c3 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b53d0:	bf ba 00 00 00       	mov    edi,0xba
   b53d5:	31 c0                	xor    eax,eax
   b53d7:	f3 0f 11 45 98       	movss  DWORD PTR [rbp-0x68],xmm0
   b53dc:	e8 cf a2 f6 ff       	call   1f6b0 <syscall@plt>
   b53e1:	f3 0f 10 45 98       	movss  xmm0,DWORD PTR [rbp-0x68]
   b53e6:	41 54                	push   r12
   b53e8:	4c 8d 0d 71 f7 0f 00 	lea    r9,[rip+0xff771]        # 1b4b60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118ff0>
   b53ef:	f3 0f 59 05 51 31 0e 	mulss  xmm0,DWORD PTR [rip+0xe3151]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b53f6:	00 
   b53f7:	68 ef 00 00 00       	push   0xef
   b53fc:	48 89 c2             	mov    rdx,rax
   b53ff:	41 b8 ef 00 00 00    	mov    r8d,0xef
   b5405:	48 8d 0d 9a d5 0f 00 	lea    rcx,[rip+0xfd59a]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b540c:	48 8d 35 fc 08 13 00 	lea    rsi,[rip+0x1308fc]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b5413:	b8 01 00 00 00       	mov    eax,0x1
   b5418:	48 8d 3d 41 32 0e 00 	lea    rdi,[rip+0xe3241]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   b541f:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b5423:	e8 d8 ec 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b5428:	58                   	pop    rax
   b5429:	5a                   	pop    rdx
   b542a:	e9 74 ff ff ff       	jmp    b53a3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19833>
   b542f:	90                   	nop
   b5430:	48 8d 05 41 16 06 01 	lea    rax,[rip+0x1061641]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b5437:	41 bc 03 00 00 00    	mov    r12d,0x3
   b543d:	83 38 04             	cmp    DWORD PTR [rax],0x4
   b5440:	0f 8e 5d ff ff ff    	jle    b53a3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19833>
   b5446:	48 8d 3d 13 16 06 01 	lea    rdi,[rip+0x1061613]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b544d:	e8 6e c3 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b5452:	bf ba 00 00 00       	mov    edi,0xba
   b5457:	31 c0                	xor    eax,eax
   b5459:	f3 0f 11 45 98       	movss  DWORD PTR [rbp-0x68],xmm0
   b545e:	e8 4d a2 f6 ff       	call   1f6b0 <syscall@plt>
   b5463:	f3 0f 10 45 98       	movss  xmm0,DWORD PTR [rbp-0x68]
   b5468:	41 89 d9             	mov    r9d,ebx
   b546b:	41 b8 00 01 00 00    	mov    r8d,0x100
   b5471:	f3 0f 59 05 cf 30 0e 	mulss  xmm0,DWORD PTR [rip+0xe30cf]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b5478:	00 
   b5479:	48 89 c2             	mov    rdx,rax
   b547c:	48 8d 0d 23 d5 0f 00 	lea    rcx,[rip+0xfd523]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b5483:	b8 01 00 00 00       	mov    eax,0x1
   b5488:	48 8d 35 02 2f 0e 00 	lea    rsi,[rip+0xe2f02]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   b548f:	48 8d 3d 2a 34 0e 00 	lea    rdi,[rip+0xe342a]        # 1988c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcd50>
   b5496:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b549a:	e8 61 ec 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b549f:	e9 ff fe ff ff       	jmp    b53a3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19833>
   b54a4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   b54a8:	66 0f ef c0          	pxor   xmm0,xmm0
   b54ac:	41 80 3f 01          	cmp    BYTE PTR [r15],0x1
   b54b0:	48 c7 45 c0 00 00 00 	mov    QWORD PTR [rbp-0x40],0x0
   b54b7:	00 
   b54b8:	c7 45 c8 00 00 00 00 	mov    DWORD PTR [rbp-0x38],0x0
   b54bf:	0f 11 45 a0          	movups XMMWORD PTR [rbp-0x60],xmm0
   b54c3:	0f 11 45 b0          	movups XMMWORD PTR [rbp-0x50],xmm0
   b54c7:	74 04                	je     b54cd <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1995d>
   b54c9:	41 8b 47 14          	mov    eax,DWORD PTR [r15+0x14]
   b54cd:	48 8d 55 a0          	lea    rdx,[rbp-0x60]
   b54d1:	4c 89 fe             	mov    rsi,r15
   b54d4:	49 c7 87 f0 06 00 00 	mov    QWORD PTR [r15+0x6f0],0x0
   b54db:	00 00 00 00 
   b54df:	49 8b 7d 10          	mov    rdi,QWORD PTR [r13+0x10]
   b54e3:	48 89 55 98          	mov    QWORD PTR [rbp-0x68],rdx
   b54e7:	c7 45 a8 00 01 00 00 	mov    DWORD PTR [rbp-0x58],0x100
   b54ee:	e8 7d db ff ff       	call   b3070 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17500>
   b54f3:	48 8b 55 98          	mov    rdx,QWORD PTR [rbp-0x68]
   b54f7:	85 c0                	test   eax,eax
   b54f9:	89 45 80             	mov    DWORD PTR [rbp-0x80],eax
   b54fc:	0f 85 57 01 00 00    	jne    b5659 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19ae9>
   b5502:	8b 45 ac             	mov    eax,DWORD PTR [rbp-0x54]
   b5505:	89 45 84             	mov    DWORD PTR [rbp-0x7c],eax
   b5508:	85 c0                	test   eax,eax
   b550a:	0f 84 ea 00 00 00    	je     b55fa <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a8a>
   b5510:	4d 8d 87 8c 06 00 00 	lea    r8,[r15+0x68c]
   b5517:	45 31 f6             	xor    r14d,r14d
   b551a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   b5520:	66 0f ef c0          	pxor   xmm0,xmm0
   b5524:	49 8b 7d 10          	mov    rdi,QWORD PTR [r13+0x10]
   b5528:	4c 89 fe             	mov    rsi,r15
   b552b:	4c 89 45 90          	mov    QWORD PTR [rbp-0x70],r8
   b552f:	48 c7 42 20 00 00 00 	mov    QWORD PTR [rdx+0x20],0x0
   b5536:	00 
   b5537:	c7 42 28 00 00 00 00 	mov    DWORD PTR [rdx+0x28],0x0
   b553e:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
   b5541:	0f 11 42 10          	movups XMMWORD PTR [rdx+0x10],xmm0
   b5545:	48 89 55 98          	mov    QWORD PTR [rbp-0x68],rdx
   b5549:	c7 45 a8 01 01 00 00 	mov    DWORD PTR [rbp-0x58],0x101
   b5550:	44 89 75 ac          	mov    DWORD PTR [rbp-0x54],r14d
   b5554:	e8 17 db ff ff       	call   b3070 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17500>
   b5559:	48 8b 55 98          	mov    rdx,QWORD PTR [rbp-0x68]
   b555d:	4c 8b 45 90          	mov    r8,QWORD PTR [rbp-0x70]
   b5561:	85 c0                	test   eax,eax
   b5563:	0f 85 6d 01 00 00    	jne    b56d6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19b66>
   b5569:	41 80 3f 01          	cmp    BYTE PTR [r15],0x1
   b556d:	8b 45 b0             	mov    eax,DWORD PTR [rbp-0x50]
   b5570:	74 04                	je     b5576 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a06>
   b5572:	41 8b 77 14          	mov    esi,DWORD PTR [r15+0x14]
   b5576:	83 f8 20             	cmp    eax,0x20
   b5579:	0f 87 b1 00 00 00    	ja     b5630 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19ac0>
   b557f:	85 c0                	test   eax,eax
   b5581:	74 1d                	je     b55a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a30>
   b5583:	83 f8 20             	cmp    eax,0x20
   b5586:	77 18                	ja     b55a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a30>
   b5588:	48 8d 0d dd e9 0f 00 	lea    rcx,[rip+0xfe9dd]        # 1b3f6c <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1183fc>
   b558f:	89 c6                	mov    esi,eax
   b5591:	48 63 34 b1          	movsxd rsi,DWORD PTR [rcx+rsi*4]
   b5595:	48 01 ce             	add    rsi,rcx
   b5598:	ff e6                	jmp    rsi
   b559a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   b55a0:	48 8d 05 d1 14 06 01 	lea    rax,[rip+0x10614d1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b55a7:	c7 45 80 02 00 00 00 	mov    DWORD PTR [rbp-0x80],0x2
   b55ae:	83 38 01             	cmp    DWORD PTR [rax],0x1
   b55b1:	0f 8f 7f 01 00 00    	jg     b5736 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19bc6>
   b55b7:	41 c7 87 e0 06 00 00 	mov    DWORD PTR [r15+0x6e0],0x1
   b55be:	01 00 00 00 
   b55c2:	8b 45 80             	mov    eax,DWORD PTR [rbp-0x80]
   b55c5:	41 89 87 e8 06 00 00 	mov    DWORD PTR [r15+0x6e8],eax
   b55cc:	e9 61 fd ff ff       	jmp    b5332 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x197c2>
   b55d1:	41 c7 00 04 00 00 00 	mov    DWORD PTR [r8],0x4
   b55d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   b55df:	00 
   b55e0:	45 89 70 08          	mov    DWORD PTR [r8+0x8],r14d
   b55e4:	41 83 c6 01          	add    r14d,0x1
   b55e8:	49 83 c0 0c          	add    r8,0xc
   b55ec:	41 89 40 f8          	mov    DWORD PTR [r8-0x8],eax
   b55f0:	44 39 75 84          	cmp    DWORD PTR [rbp-0x7c],r14d
   b55f4:	0f 85 26 ff ff ff    	jne    b5520 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x199b0>
   b55fa:	8b 45 84             	mov    eax,DWORD PTR [rbp-0x7c]
   b55fd:	49 89 87 f0 06 00 00 	mov    QWORD PTR [r15+0x6f0],rax
   b5604:	eb b1                	jmp    b55b7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a47>
   b5606:	41 c7 00 03 00 00 00 	mov    DWORD PTR [r8],0x3
   b560d:	eb d1                	jmp    b55e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a70>
   b560f:	41 c7 00 02 00 00 00 	mov    DWORD PTR [r8],0x2
   b5616:	eb c8                	jmp    b55e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a70>
   b5618:	41 c7 00 01 00 00 00 	mov    DWORD PTR [r8],0x1
   b561f:	eb bf                	jmp    b55e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a70>
   b5621:	41 c7 00 00 00 00 00 	mov    DWORD PTR [r8],0x0
   b5628:	eb b6                	jmp    b55e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a70>
   b562a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   b5630:	83 f8 40             	cmp    eax,0x40
   b5633:	74 1b                	je     b5650 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19ae0>
   b5635:	3d 80 00 00 00       	cmp    eax,0x80
   b563a:	0f 85 60 ff ff ff    	jne    b55a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a30>
   b5640:	41 c7 00 06 00 00 00 	mov    DWORD PTR [r8],0x6
   b5647:	eb 97                	jmp    b55e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a70>
   b5649:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   b5650:	41 c7 00 05 00 00 00 	mov    DWORD PTR [r8],0x5
   b5657:	eb 87                	jmp    b55e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a70>
   b5659:	48 8d 05 18 14 06 01 	lea    rax,[rip+0x1061418]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b5660:	83 38 01             	cmp    DWORD PTR [rax],0x1
   b5663:	0f 8e 4e ff ff ff    	jle    b55b7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a47>
   b5669:	48 8d 3d f0 13 06 01 	lea    rdi,[rip+0x10613f0]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b5670:	e8 4b c1 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b5675:	bf ba 00 00 00       	mov    edi,0xba
   b567a:	31 c0                	xor    eax,eax
   b567c:	f3 0f 11 45 98       	movss  DWORD PTR [rbp-0x68],xmm0
   b5681:	e8 2a a0 f6 ff       	call   1f6b0 <syscall@plt>
   b5686:	f3 0f 10 45 98       	movss  xmm0,DWORD PTR [rbp-0x68]
   b568b:	f3 0f 59 05 b5 2e 0e 	mulss  xmm0,DWORD PTR [rip+0xe2eb5]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b5692:	00 
   b5693:	4c 8d 0d 86 f4 0f 00 	lea    r9,[rip+0xff486]        # 1b4b20 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118fb0>
   b569a:	48 89 c2             	mov    rdx,rax
   b569d:	8b 45 80             	mov    eax,DWORD PTR [rbp-0x80]
   b56a0:	41 b8 c5 00 00 00    	mov    r8d,0xc5
   b56a6:	50                   	push   rax
   b56a7:	68 c5 00 00 00       	push   0xc5
   b56ac:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b56b0:	48 8d 0d ef d2 0f 00 	lea    rcx,[rip+0xfd2ef]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b56b7:	48 8d 35 51 06 13 00 	lea    rsi,[rip+0x130651]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b56be:	b8 01 00 00 00       	mov    eax,0x1
   b56c3:	48 8d 3d 96 2f 0e 00 	lea    rdi,[rip+0xe2f96]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   b56ca:	e8 31 ea 07 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b56cf:	59                   	pop    rcx
   b56d0:	5e                   	pop    rsi
   b56d1:	e9 e1 fe ff ff       	jmp    b55b7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a47>
   b56d6:	89 45 80             	mov    DWORD PTR [rbp-0x80],eax
   b56d9:	41 89 c6             	mov    r14d,eax
   b56dc:	48 8d 05 95 13 06 01 	lea    rax,[rip+0x1061395]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b56e3:	83 38 01             	cmp    DWORD PTR [rax],0x1
   b56e6:	0f 8e cb fe ff ff    	jle    b55b7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19a47>
   b56ec:	48 8d 3d 6d 13 06 01 	lea    rdi,[rip+0x106136d]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b56f3:	e8 c8 c0 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b56f8:	bf ba 00 00 00       	mov    edi,0xba
   b56fd:	31 c0                	xor    eax,eax
   b56ff:	f3 0f 11 45 98       	movss  DWORD PTR [rbp-0x68],xmm0
   b5704:	e8 a7 9f f6 ff       	call   1f6b0 <syscall@plt>
   b5709:	f3 0f 10 45 98       	movss  xmm0,DWORD PTR [rbp-0x68]
   b570e:	41 56                	push   r14
   b5710:	4c 8d 0d 09 f4 0f 00 	lea    r9,[rip+0xff409]        # 1b4b20 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118fb0>
   b5717:	f3 0f 59 05 29 2e 0e 	mulss  xmm0,DWORD PTR [rip+0xe2e29]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b571e:	00 
   b571f:	68 d1 00 00 00       	push   0xd1
   b5724:	48 89 c2             	mov    rdx,rax
   b5727:	41 b8 d1 00 00 00    	mov    r8d,0xd1
   b572d:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b5731:	e9 7a ff ff ff       	jmp    b56b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19b40>
   b5736:	48 8d 3d 23 13 06 01 	lea    rdi,[rip+0x1061323]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b573d:	e8 7e c0 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b5742:	bf ba 00 00 00       	mov    edi,0xba
   b5747:	31 c0                	xor    eax,eax
   b5749:	f3 0f 11 45 98       	movss  DWORD PTR [rbp-0x68],xmm0
   b574e:	e8 5d 9f f6 ff       	call   1f6b0 <syscall@plt>
   b5753:	f3 0f 10 45 98       	movss  xmm0,DWORD PTR [rbp-0x68]
   b5758:	6a 02                	push   0x2
   b575a:	4c 8d 0d bf f3 0f 00 	lea    r9,[rip+0xff3bf]        # 1b4b20 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118fb0>
   b5761:	f3 0f 59 05 df 2d 0e 	mulss  xmm0,DWORD PTR [rip+0xe2ddf]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b5768:	00 
   b5769:	68 d7 00 00 00       	push   0xd7
   b576e:	48 89 c2             	mov    rdx,rax
   b5771:	41 b8 d7 00 00 00    	mov    r8d,0xd7
   b5777:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b577b:	e9 30 ff ff ff       	jmp    b56b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x19b40>
   b5780:	55                   	push   rbp
   b5781:	66 0f ef c0          	pxor   xmm0,xmm0
   b5785:	48 89 e5             	mov    rbp,rsp
   b5788:	41 57                	push   r15
   b578a:	41 56                	push   r14
   b578c:	49 89 fe             	mov    r14,rdi
   b578f:	41 55                	push   r13
   b5791:	49 89 f5             	mov    r13,rsi
   b5794:	41 54                	push   r12
   b5796:	53                   	push   rbx
   b5797:	48 89 cb             	mov    rbx,rcx
   b579a:	48 83 ec 58          	sub    rsp,0x58
   b579e:	48 c7 45 c0 00 00 00 	mov    QWORD PTR [rbp-0x40],0x0
   b57a5:	00 
   b57a6:	c7 45 c8 00 00 00 00 	mov    DWORD PTR [rbp-0x38],0x0
   b57ad:	0f                   	.byte 0xf
   b57ae:	11                   	.byte 0x11
   b57af:	45                   	rex.RB

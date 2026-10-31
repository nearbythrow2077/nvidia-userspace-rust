
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

00000000000434f0 <nvmlDeviceGetTemperature@@Base>:
   434f0:	55                   	push   %rbp
   434f1:	48 89 e5             	mov    %rsp,%rbp
   434f4:	41 57                	push   %r15
   434f6:	49 89 d7             	mov    %rdx,%r15
   434f9:	41 56                	push   %r14
   434fb:	41 89 f6             	mov    %esi,%r14d
   434fe:	41 55                	push   %r13
   43500:	49 89 fd             	mov    %rdi,%r13
   43503:	41 54                	push   %r12
   43505:	53                   	push   %rbx
   43506:	48 83 ec 18          	sub    $0x18,%rsp
   4350a:	48 8d 1d 67 35 0d 01 	lea    0x10d3567(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   43511:	83 3b 04             	cmpl   $0x4,(%rbx)
   43514:	0f 8f be 00 00 00    	jg     435d8 <nvmlDeviceGetTemperature@@Base+0xe8>
   4351a:	e8 81 c9 fd ff       	call   1fea0 <socket@plt+0x1e0>
   4351f:	41 89 c4             	mov    %eax,%r12d
   43522:	85 c0                	test   %eax,%eax
   43524:	74 22                	je     43548 <nvmlDeviceGetTemperature@@Base+0x58>
   43526:	83 3b 04             	cmpl   $0x4,(%rbx)
   43529:	0f 8f 21 01 00 00    	jg     43650 <nvmlDeviceGetTemperature@@Base+0x160>
   4352f:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
   43533:	44 89 e0             	mov    %r12d,%eax
   43536:	5b                   	pop    %rbx
   43537:	41 5c                	pop    %r12
   43539:	41 5d                	pop    %r13
   4353b:	41 5e                	pop    %r14
   4353d:	41 5f                	pop    %r15
   4353f:	5d                   	pop    %rbp
   43540:	c3                   	ret
   43541:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
   43548:	4c 89 fa             	mov    %r15,%rdx
   4354b:	44 89 f6             	mov    %r14d,%esi
   4354e:	4c 89 ef             	mov    %r13,%rdi
   43551:	e8 5a fe ff ff       	call   433b0 <nvmlDeviceGetDynamicPstatesInfo@@Base+0x1a60>
   43556:	41 89 c4             	mov    %eax,%r12d
   43559:	e8 c2 c9 fd ff       	call   1ff20 <socket@plt+0x260>
   4355e:	83 3b 04             	cmpl   $0x4,(%rbx)
   43561:	7e cc                	jle    4352f <nvmlDeviceGetTemperature@@Base+0x3f>
   43563:	44 89 e7             	mov    %r12d,%edi
   43566:	e8 35 c5 fd ff       	call   1faa0 <nvmlErrorString@plt>
   4356b:	48 8d 3d ee 34 0d 01 	lea    0x10d34ee(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   43572:	48 89 c3             	mov    %rax,%rbx
   43575:	e8 46 e2 14 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   4357a:	bf ba 00 00 00       	mov    $0xba,%edi
   4357f:	31 c0                	xor    %eax,%eax
   43581:	f3 0f 11 45 cc       	movss  %xmm0,-0x34(%rbp)
   43586:	e8 25 c1 fd ff       	call   1f6b0 <syscall@plt>
   4358b:	f3 0f 10 45 cc       	movss  -0x34(%rbp),%xmm0
   43590:	48 83 ec 08          	sub    $0x8,%rsp
   43594:	45 89 e1             	mov    %r12d,%r9d
   43597:	f3 0f 59 05 a9 4f 15 	mulss  0x154fa9(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   4359e:	00 
   4359f:	53                   	push   %rbx
   435a0:	48 89 c2             	mov    %rax,%rdx
   435a3:	41 b8 0f 01 00 00    	mov    $0x10f,%r8d
   435a9:	48 8d 0d c6 84 15 00 	lea    0x1584c6(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   435b0:	48 8d 35 da 4d 15 00 	lea    0x154dda(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   435b7:	b8 01 00 00 00       	mov    $0x1,%eax
   435bc:	48 8d 3d ed 4e 15 00 	lea    0x154eed(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   435c3:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   435c7:	e8 34 0b 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   435cc:	58                   	pop    %rax
   435cd:	5a                   	pop    %rdx
   435ce:	e9 5c ff ff ff       	jmp    4352f <nvmlDeviceGetTemperature@@Base+0x3f>
   435d3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   435d8:	48 8d 3d 81 34 0d 01 	lea    0x10d3481(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   435df:	e8 dc e1 14 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   435e4:	bf ba 00 00 00       	mov    $0xba,%edi
   435e9:	31 c0                	xor    %eax,%eax
   435eb:	f3 0f 11 45 cc       	movss  %xmm0,-0x34(%rbp)
   435f0:	e8 bb c0 fd ff       	call   1f6b0 <syscall@plt>
   435f5:	f3 0f 10 45 cc       	movss  -0x34(%rbp),%xmm0
   435fa:	41 57                	push   %r15
   435fc:	4c 8d 0d 4d 95 15 00 	lea    0x15954d(%rip),%r9        # 19cb50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100fe0>
   43603:	f3 0f 59 05 3d 4f 15 	mulss  0x154f3d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   4360a:	00 
   4360b:	48 89 c2             	mov    %rax,%rdx
   4360e:	41 56                	push   %r14
   43610:	48 8d 05 59 95 15 00 	lea    0x159559(%rip),%rax        # 19cb70 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x101000>
   43617:	41 55                	push   %r13
   43619:	41 b8 0f 01 00 00    	mov    $0x10f,%r8d
   4361f:	48 8d 0d 50 84 15 00 	lea    0x158450(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   43626:	48 8d 35 64 4d 15 00 	lea    0x154d64(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   4362d:	50                   	push   %rax
   4362e:	48 8d 3d 53 8d 15 00 	lea    0x158d53(%rip),%rdi        # 19c388 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100818>
   43635:	b8 01 00 00 00       	mov    $0x1,%eax
   4363a:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   4363e:	e8 bd 0a 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   43643:	48 83 c4 20          	add    $0x20,%rsp
   43647:	e9 ce fe ff ff       	jmp    4351a <nvmlDeviceGetTemperature@@Base+0x2a>
   4364c:	0f 1f 40 00          	nopl   0x0(%rax)
   43650:	89 c7                	mov    %eax,%edi
   43652:	e8 49 c4 fd ff       	call   1faa0 <nvmlErrorString@plt>
   43657:	48 8d 3d 02 34 0d 01 	lea    0x10d3402(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   4365e:	48 89 c3             	mov    %rax,%rbx
   43661:	e8 5a e1 14 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   43666:	bf ba 00 00 00       	mov    $0xba,%edi
   4366b:	31 c0                	xor    %eax,%eax
   4366d:	f3 0f 11 45 cc       	movss  %xmm0,-0x34(%rbp)
   43672:	e8 39 c0 fd ff       	call   1f6b0 <syscall@plt>
   43677:	f3 0f 10 45 cc       	movss  -0x34(%rbp),%xmm0
   4367c:	48 83 ec 08          	sub    $0x8,%rsp
   43680:	48 8d 0d ef 83 15 00 	lea    0x1583ef(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   43687:	f3 0f 59 05 b9 4e 15 	mulss  0x154eb9(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   4368e:	00 
   4368f:	53                   	push   %rbx
   43690:	48 89 c2             	mov    %rax,%rdx
   43693:	45 89 e1             	mov    %r12d,%r9d
   43696:	48 8d 35 f4 4c 15 00 	lea    0x154cf4(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   4369d:	41 b8 0f 01 00 00    	mov    $0x10f,%r8d
   436a3:	b8 01 00 00 00       	mov    $0x1,%eax
   436a8:	48 8d 3d 41 84 15 00 	lea    0x158441(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   436af:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   436b3:	e8 48 0a 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   436b8:	59                   	pop    %rcx
   436b9:	5e                   	pop    %rsi
   436ba:	e9 70 fe ff ff       	jmp    4352f <nvmlDeviceGetTemperature@@Base+0x3f>

Disassembly of section .fini:

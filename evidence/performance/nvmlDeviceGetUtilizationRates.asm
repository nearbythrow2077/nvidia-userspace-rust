
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

000000000007d4a0 <nvmlDeviceGetUtilizationRates@@Base>:
   7d4a0:	55                   	push   %rbp
   7d4a1:	48 89 e5             	mov    %rsp,%rbp
   7d4a4:	41 56                	push   %r14
   7d4a6:	49 89 f6             	mov    %rsi,%r14
   7d4a9:	41 55                	push   %r13
   7d4ab:	49 89 fd             	mov    %rdi,%r13
   7d4ae:	41 54                	push   %r12
   7d4b0:	53                   	push   %rbx
   7d4b1:	48 83 ec 10          	sub    $0x10,%rsp
   7d4b5:	48 8d 1d bc 95 09 01 	lea    0x10995bc(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   7d4bc:	83 3b 04             	cmpl   $0x4,(%rbx)
   7d4bf:	0f 8f c3 00 00 00    	jg     7d588 <nvmlDeviceGetUtilizationRates@@Base+0xe8>
   7d4c5:	e8 d6 29 fa ff       	call   1fea0 <socket@plt+0x1e0>
   7d4ca:	41 89 c4             	mov    %eax,%r12d
   7d4cd:	85 c0                	test   %eax,%eax
   7d4cf:	74 1f                	je     7d4f0 <nvmlDeviceGetUtilizationRates@@Base+0x50>
   7d4d1:	83 3b 04             	cmpl   $0x4,(%rbx)
   7d4d4:	0f 8f 26 01 00 00    	jg     7d600 <nvmlDeviceGetUtilizationRates@@Base+0x160>
   7d4da:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   7d4de:	44 89 e0             	mov    %r12d,%eax
   7d4e1:	5b                   	pop    %rbx
   7d4e2:	41 5c                	pop    %r12
   7d4e4:	41 5d                	pop    %r13
   7d4e6:	41 5e                	pop    %r14
   7d4e8:	5d                   	pop    %rbp
   7d4e9:	c3                   	ret
   7d4ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   7d4f0:	4c 89 f6             	mov    %r14,%rsi
   7d4f3:	4c 89 ef             	mov    %r13,%rdi
   7d4f6:	e8 75 fe ff ff       	call   7d370 <nvmlDeviceSetTemperatureThreshold@@Base+0x1d0>
   7d4fb:	41 89 c4             	mov    %eax,%r12d
   7d4fe:	e8 1d 2a fa ff       	call   1ff20 <socket@plt+0x260>
   7d503:	83 3b 04             	cmpl   $0x4,(%rbx)
   7d506:	7e d2                	jle    7d4da <nvmlDeviceGetUtilizationRates@@Base+0x3a>
   7d508:	44 89 e7             	mov    %r12d,%edi
   7d50b:	e8 90 25 fa ff       	call   1faa0 <nvmlErrorString@plt>
   7d510:	48 8d 3d 49 95 09 01 	lea    0x1099549(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   7d517:	48 89 c3             	mov    %rax,%rbx
   7d51a:	e8 a1 42 11 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   7d51f:	bf ba 00 00 00       	mov    $0xba,%edi
   7d524:	31 c0                	xor    %eax,%eax
   7d526:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   7d52b:	e8 80 21 fa ff       	call   1f6b0 <syscall@plt>
   7d530:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   7d535:	48 83 ec 08          	sub    $0x8,%rsp
   7d539:	45 89 e1             	mov    %r12d,%r9d
   7d53c:	f3 0f 59 05 04 b0 11 	mulss  0x11b004(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   7d543:	00 
   7d544:	53                   	push   %rbx
   7d545:	48 89 c2             	mov    %rax,%rdx
   7d548:	41 b8 3b 01 00 00    	mov    $0x13b,%r8d
   7d54e:	48 8d 0d 21 e5 11 00 	lea    0x11e521(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   7d555:	48 8d 35 35 ae 11 00 	lea    0x11ae35(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   7d55c:	b8 01 00 00 00       	mov    $0x1,%eax
   7d561:	48 8d 3d 48 af 11 00 	lea    0x11af48(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   7d568:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   7d56c:	e8 8f 6b 0b 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   7d571:	58                   	pop    %rax
   7d572:	5a                   	pop    %rdx
   7d573:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   7d577:	44 89 e0             	mov    %r12d,%eax
   7d57a:	5b                   	pop    %rbx
   7d57b:	41 5c                	pop    %r12
   7d57d:	41 5d                	pop    %r13
   7d57f:	41 5e                	pop    %r14
   7d581:	5d                   	pop    %rbp
   7d582:	c3                   	ret
   7d583:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   7d588:	48 8d 3d d1 94 09 01 	lea    0x10994d1(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   7d58f:	e8 2c 42 11 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   7d594:	bf ba 00 00 00       	mov    $0xba,%edi
   7d599:	31 c0                	xor    %eax,%eax
   7d59b:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   7d5a0:	e8 0b 21 fa ff       	call   1f6b0 <syscall@plt>
   7d5a5:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   7d5aa:	48 83 ec 08          	sub    $0x8,%rsp
   7d5ae:	4c 8d 0d 77 67 12 00 	lea    0x126777(%rip),%r9        # 1a3d2c <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1081bc>
   7d5b5:	f3 0f 59 05 8b af 11 	mulss  0x11af8b(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   7d5bc:	00 
   7d5bd:	48 89 c2             	mov    %rax,%rdx
   7d5c0:	41 56                	push   %r14
   7d5c2:	48 8d 05 87 67 12 00 	lea    0x126787(%rip),%rax        # 1a3d50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1081e0>
   7d5c9:	41 55                	push   %r13
   7d5cb:	41 b8 3b 01 00 00    	mov    $0x13b,%r8d
   7d5d1:	48 8d 0d 9e e4 11 00 	lea    0x11e49e(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   7d5d8:	48 8d 35 b2 ad 11 00 	lea    0x11adb2(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   7d5df:	50                   	push   %rax
   7d5e0:	48 8d 3d a1 e4 11 00 	lea    0x11e4a1(%rip),%rdi        # 19ba88 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff18>
   7d5e7:	b8 01 00 00 00       	mov    $0x1,%eax
   7d5ec:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   7d5f0:	e8 0b 6b 0b 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   7d5f5:	48 83 c4 20          	add    $0x20,%rsp
   7d5f9:	e9 c7 fe ff ff       	jmp    7d4c5 <nvmlDeviceGetUtilizationRates@@Base+0x25>
   7d5fe:	66 90                	xchg   %ax,%ax
   7d600:	89 c7                	mov    %eax,%edi
   7d602:	e8 99 24 fa ff       	call   1faa0 <nvmlErrorString@plt>
   7d607:	48 8d 3d 52 94 09 01 	lea    0x1099452(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   7d60e:	48 89 c3             	mov    %rax,%rbx
   7d611:	e8 aa 41 11 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   7d616:	bf ba 00 00 00       	mov    $0xba,%edi
   7d61b:	31 c0                	xor    %eax,%eax
   7d61d:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   7d622:	e8 89 20 fa ff       	call   1f6b0 <syscall@plt>
   7d627:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   7d62c:	48 83 ec 08          	sub    $0x8,%rsp
   7d630:	45 89 e1             	mov    %r12d,%r9d
   7d633:	f3 0f 59 05 0d af 11 	mulss  0x11af0d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   7d63a:	00 
   7d63b:	53                   	push   %rbx
   7d63c:	48 89 c2             	mov    %rax,%rdx
   7d63f:	48 8d 0d 30 e4 11 00 	lea    0x11e430(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   7d646:	48 8d 35 44 ad 11 00 	lea    0x11ad44(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   7d64d:	41 b8 3b 01 00 00    	mov    $0x13b,%r8d
   7d653:	b8 01 00 00 00       	mov    $0x1,%eax
   7d658:	48 8d 3d 91 e4 11 00 	lea    0x11e491(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   7d65f:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   7d663:	e8 98 6a 0b 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   7d668:	59                   	pop    %rcx
   7d669:	5e                   	pop    %rsi
   7d66a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   7d66e:	44 89 e0             	mov    %r12d,%eax
   7d671:	5b                   	pop    %rbx
   7d672:	41 5c                	pop    %r12
   7d674:	41 5d                	pop    %r13
   7d676:	41 5e                	pop    %r14
   7d678:	5d                   	pop    %rbp
   7d679:	c3                   	ret

Disassembly of section .fini:

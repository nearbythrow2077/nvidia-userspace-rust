
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

000000000003e620 <nvmlDeviceGetMemoryInfo_v2@@Base>:
   3e620:	55                   	push   %rbp
   3e621:	48 89 e5             	mov    %rsp,%rbp
   3e624:	41 56                	push   %r14
   3e626:	49 89 f6             	mov    %rsi,%r14
   3e629:	41 55                	push   %r13
   3e62b:	49 89 fd             	mov    %rdi,%r13
   3e62e:	41 54                	push   %r12
   3e630:	53                   	push   %rbx
   3e631:	48 83 ec 10          	sub    $0x10,%rsp
   3e635:	48 8d 1d 3c 84 0d 01 	lea    0x10d843c(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   3e63c:	83 3b 04             	cmpl   $0x4,(%rbx)
   3e63f:	0f 8f c3 00 00 00    	jg     3e708 <nvmlDeviceGetMemoryInfo_v2@@Base+0xe8>
   3e645:	e8 56 18 fe ff       	call   1fea0 <socket@plt+0x1e0>
   3e64a:	41 89 c4             	mov    %eax,%r12d
   3e64d:	85 c0                	test   %eax,%eax
   3e64f:	74 1f                	je     3e670 <nvmlDeviceGetMemoryInfo_v2@@Base+0x50>
   3e651:	83 3b 04             	cmpl   $0x4,(%rbx)
   3e654:	0f 8f 26 01 00 00    	jg     3e780 <nvmlDeviceGetMemoryInfo_v2@@Base+0x160>
   3e65a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   3e65e:	44 89 e0             	mov    %r12d,%eax
   3e661:	5b                   	pop    %rbx
   3e662:	41 5c                	pop    %r12
   3e664:	41 5d                	pop    %r13
   3e666:	41 5e                	pop    %r14
   3e668:	5d                   	pop    %rbp
   3e669:	c3                   	ret
   3e66a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   3e670:	4c 89 f6             	mov    %r14,%rsi
   3e673:	4c 89 ef             	mov    %r13,%rdi
   3e676:	e8 25 ff ff ff       	call   3e5a0 <nvmlDeviceGetUUID@@Base+0x1d0>
   3e67b:	41 89 c4             	mov    %eax,%r12d
   3e67e:	e8 9d 18 fe ff       	call   1ff20 <socket@plt+0x260>
   3e683:	83 3b 04             	cmpl   $0x4,(%rbx)
   3e686:	7e d2                	jle    3e65a <nvmlDeviceGetMemoryInfo_v2@@Base+0x3a>
   3e688:	44 89 e7             	mov    %r12d,%edi
   3e68b:	e8 10 14 fe ff       	call   1faa0 <nvmlErrorString@plt>
   3e690:	48 8d 3d c9 83 0d 01 	lea    0x10d83c9(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3e697:	48 89 c3             	mov    %rax,%rbx
   3e69a:	e8 21 31 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3e69f:	bf ba 00 00 00       	mov    $0xba,%edi
   3e6a4:	31 c0                	xor    %eax,%eax
   3e6a6:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   3e6ab:	e8 00 10 fe ff       	call   1f6b0 <syscall@plt>
   3e6b0:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   3e6b5:	48 83 ec 08          	sub    $0x8,%rsp
   3e6b9:	45 89 e1             	mov    %r12d,%r9d
   3e6bc:	f3 0f 59 05 84 9e 15 	mulss  0x159e84(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3e6c3:	00 
   3e6c4:	53                   	push   %rbx
   3e6c5:	48 89 c2             	mov    %rax,%rdx
   3e6c8:	41 b8 b1 00 00 00    	mov    $0xb1,%r8d
   3e6ce:	48 8d 0d a1 d3 15 00 	lea    0x15d3a1(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   3e6d5:	48 8d 35 b5 9c 15 00 	lea    0x159cb5(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   3e6dc:	b8 01 00 00 00       	mov    $0x1,%eax
   3e6e1:	48 8d 3d c8 9d 15 00 	lea    0x159dc8(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   3e6e8:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   3e6ec:	e8 0f 5a 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3e6f1:	58                   	pop    %rax
   3e6f2:	5a                   	pop    %rdx
   3e6f3:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   3e6f7:	44 89 e0             	mov    %r12d,%eax
   3e6fa:	5b                   	pop    %rbx
   3e6fb:	41 5c                	pop    %r12
   3e6fd:	41 5d                	pop    %r13
   3e6ff:	41 5e                	pop    %r14
   3e701:	5d                   	pop    %rbp
   3e702:	c3                   	ret
   3e703:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   3e708:	48 8d 3d 51 83 0d 01 	lea    0x10d8351(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3e70f:	e8 ac 30 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3e714:	bf ba 00 00 00       	mov    $0xba,%edi
   3e719:	31 c0                	xor    %eax,%eax
   3e71b:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   3e720:	e8 8b 0f fe ff       	call   1f6b0 <syscall@plt>
   3e725:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   3e72a:	48 83 ec 08          	sub    $0x8,%rsp
   3e72e:	4c 8d 0d c2 df 15 00 	lea    0x15dfc2(%rip),%r9        # 19c6f7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100b87>
   3e735:	f3 0f 59 05 0b 9e 15 	mulss  0x159e0b(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3e73c:	00 
   3e73d:	48 89 c2             	mov    %rax,%rdx
   3e740:	41 56                	push   %r14
   3e742:	48 8d 05 cf df 15 00 	lea    0x15dfcf(%rip),%rax        # 19c718 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100ba8>
   3e749:	41 55                	push   %r13
   3e74b:	41 b8 b1 00 00 00    	mov    $0xb1,%r8d
   3e751:	48 8d 0d 1e d3 15 00 	lea    0x15d31e(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   3e758:	48 8d 35 32 9c 15 00 	lea    0x159c32(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   3e75f:	50                   	push   %rax
   3e760:	48 8d 3d 21 d3 15 00 	lea    0x15d321(%rip),%rdi        # 19ba88 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff18>
   3e767:	b8 01 00 00 00       	mov    $0x1,%eax
   3e76c:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   3e770:	e8 8b 59 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3e775:	48 83 c4 20          	add    $0x20,%rsp
   3e779:	e9 c7 fe ff ff       	jmp    3e645 <nvmlDeviceGetMemoryInfo_v2@@Base+0x25>
   3e77e:	66 90                	xchg   %ax,%ax
   3e780:	89 c7                	mov    %eax,%edi
   3e782:	e8 19 13 fe ff       	call   1faa0 <nvmlErrorString@plt>
   3e787:	48 8d 3d d2 82 0d 01 	lea    0x10d82d2(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3e78e:	48 89 c3             	mov    %rax,%rbx
   3e791:	e8 2a 30 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3e796:	bf ba 00 00 00       	mov    $0xba,%edi
   3e79b:	31 c0                	xor    %eax,%eax
   3e79d:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   3e7a2:	e8 09 0f fe ff       	call   1f6b0 <syscall@plt>
   3e7a7:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   3e7ac:	48 83 ec 08          	sub    $0x8,%rsp
   3e7b0:	45 89 e1             	mov    %r12d,%r9d
   3e7b3:	f3 0f 59 05 8d 9d 15 	mulss  0x159d8d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3e7ba:	00 
   3e7bb:	53                   	push   %rbx
   3e7bc:	48 89 c2             	mov    %rax,%rdx
   3e7bf:	48 8d 0d b0 d2 15 00 	lea    0x15d2b0(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   3e7c6:	48 8d 35 c4 9b 15 00 	lea    0x159bc4(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   3e7cd:	41 b8 b1 00 00 00    	mov    $0xb1,%r8d
   3e7d3:	b8 01 00 00 00       	mov    $0x1,%eax
   3e7d8:	48 8d 3d 11 d3 15 00 	lea    0x15d311(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   3e7df:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   3e7e3:	e8 18 59 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3e7e8:	59                   	pop    %rcx
   3e7e9:	5e                   	pop    %rsi
   3e7ea:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   3e7ee:	44 89 e0             	mov    %r12d,%eax
   3e7f1:	5b                   	pop    %rbx
   3e7f2:	41 5c                	pop    %r12
   3e7f4:	41 5d                	pop    %r13
   3e7f6:	41 5e                	pop    %r14
   3e7f8:	5d                   	pop    %rbp
   3e7f9:	c3                   	ret

Disassembly of section .fini:

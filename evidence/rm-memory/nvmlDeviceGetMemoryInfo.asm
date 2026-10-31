
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

000000000003e860 <nvmlDeviceGetMemoryInfo@@Base>:
   3e860:	55                   	push   %rbp
   3e861:	48 89 e5             	mov    %rsp,%rbp
   3e864:	41 56                	push   %r14
   3e866:	49 89 f6             	mov    %rsi,%r14
   3e869:	41 55                	push   %r13
   3e86b:	49 89 fd             	mov    %rdi,%r13
   3e86e:	41 54                	push   %r12
   3e870:	53                   	push   %rbx
   3e871:	48 83 ec 10          	sub    $0x10,%rsp
   3e875:	48 8d 1d fc 81 0d 01 	lea    0x10d81fc(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   3e87c:	83 3b 04             	cmpl   $0x4,(%rbx)
   3e87f:	0f 8f c3 00 00 00    	jg     3e948 <nvmlDeviceGetMemoryInfo@@Base+0xe8>
   3e885:	e8 16 16 fe ff       	call   1fea0 <socket@plt+0x1e0>
   3e88a:	41 89 c4             	mov    %eax,%r12d
   3e88d:	85 c0                	test   %eax,%eax
   3e88f:	74 1f                	je     3e8b0 <nvmlDeviceGetMemoryInfo@@Base+0x50>
   3e891:	83 3b 04             	cmpl   $0x4,(%rbx)
   3e894:	0f 8f 26 01 00 00    	jg     3e9c0 <nvmlDeviceGetMemoryInfo@@Base+0x160>
   3e89a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   3e89e:	44 89 e0             	mov    %r12d,%eax
   3e8a1:	5b                   	pop    %rbx
   3e8a2:	41 5c                	pop    %r12
   3e8a4:	41 5d                	pop    %r13
   3e8a6:	41 5e                	pop    %r14
   3e8a8:	5d                   	pop    %rbp
   3e8a9:	c3                   	ret
   3e8aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   3e8b0:	4c 89 f6             	mov    %r14,%rsi
   3e8b3:	4c 89 ef             	mov    %r13,%rdi
   3e8b6:	e8 45 ff ff ff       	call   3e800 <nvmlDeviceGetMemoryInfo_v2@@Base+0x1e0>
   3e8bb:	41 89 c4             	mov    %eax,%r12d
   3e8be:	e8 5d 16 fe ff       	call   1ff20 <socket@plt+0x260>
   3e8c3:	83 3b 04             	cmpl   $0x4,(%rbx)
   3e8c6:	7e d2                	jle    3e89a <nvmlDeviceGetMemoryInfo@@Base+0x3a>
   3e8c8:	44 89 e7             	mov    %r12d,%edi
   3e8cb:	e8 d0 11 fe ff       	call   1faa0 <nvmlErrorString@plt>
   3e8d0:	48 8d 3d 89 81 0d 01 	lea    0x10d8189(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3e8d7:	48 89 c3             	mov    %rax,%rbx
   3e8da:	e8 e1 2e 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3e8df:	bf ba 00 00 00       	mov    $0xba,%edi
   3e8e4:	31 c0                	xor    %eax,%eax
   3e8e6:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   3e8eb:	e8 c0 0d fe ff       	call   1f6b0 <syscall@plt>
   3e8f0:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   3e8f5:	48 83 ec 08          	sub    $0x8,%rsp
   3e8f9:	45 89 e1             	mov    %r12d,%r9d
   3e8fc:	f3 0f 59 05 44 9c 15 	mulss  0x159c44(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3e903:	00 
   3e904:	53                   	push   %rbx
   3e905:	48 89 c2             	mov    %rax,%rdx
   3e908:	41 b8 ad 00 00 00    	mov    $0xad,%r8d
   3e90e:	48 8d 0d 61 d1 15 00 	lea    0x15d161(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   3e915:	48 8d 35 75 9a 15 00 	lea    0x159a75(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   3e91c:	b8 01 00 00 00       	mov    $0x1,%eax
   3e921:	48 8d 3d 88 9b 15 00 	lea    0x159b88(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   3e928:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   3e92c:	e8 cf 57 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3e931:	58                   	pop    %rax
   3e932:	5a                   	pop    %rdx
   3e933:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   3e937:	44 89 e0             	mov    %r12d,%eax
   3e93a:	5b                   	pop    %rbx
   3e93b:	41 5c                	pop    %r12
   3e93d:	41 5d                	pop    %r13
   3e93f:	41 5e                	pop    %r14
   3e941:	5d                   	pop    %rbp
   3e942:	c3                   	ret
   3e943:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   3e948:	48 8d 3d 11 81 0d 01 	lea    0x10d8111(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3e94f:	e8 6c 2e 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3e954:	bf ba 00 00 00       	mov    $0xba,%edi
   3e959:	31 c0                	xor    %eax,%eax
   3e95b:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   3e960:	e8 4b 0d fe ff       	call   1f6b0 <syscall@plt>
   3e965:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   3e96a:	48 83 ec 08          	sub    $0x8,%rsp
   3e96e:	4c 8d 0d d2 dd 15 00 	lea    0x15ddd2(%rip),%r9        # 19c747 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100bd7>
   3e975:	f3 0f 59 05 cb 9b 15 	mulss  0x159bcb(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3e97c:	00 
   3e97d:	48 89 c2             	mov    %rax,%rdx
   3e980:	41 56                	push   %r14
   3e982:	48 8d 05 d7 dd 15 00 	lea    0x15ddd7(%rip),%rax        # 19c760 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100bf0>
   3e989:	41 55                	push   %r13
   3e98b:	41 b8 ad 00 00 00    	mov    $0xad,%r8d
   3e991:	48 8d 0d de d0 15 00 	lea    0x15d0de(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   3e998:	48 8d 35 f2 99 15 00 	lea    0x1599f2(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   3e99f:	50                   	push   %rax
   3e9a0:	48 8d 3d e1 d0 15 00 	lea    0x15d0e1(%rip),%rdi        # 19ba88 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff18>
   3e9a7:	b8 01 00 00 00       	mov    $0x1,%eax
   3e9ac:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   3e9b0:	e8 4b 57 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3e9b5:	48 83 c4 20          	add    $0x20,%rsp
   3e9b9:	e9 c7 fe ff ff       	jmp    3e885 <nvmlDeviceGetMemoryInfo@@Base+0x25>
   3e9be:	66 90                	xchg   %ax,%ax
   3e9c0:	89 c7                	mov    %eax,%edi
   3e9c2:	e8 d9 10 fe ff       	call   1faa0 <nvmlErrorString@plt>
   3e9c7:	48 8d 3d 92 80 0d 01 	lea    0x10d8092(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   3e9ce:	48 89 c3             	mov    %rax,%rbx
   3e9d1:	e8 ea 2d 15 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   3e9d6:	bf ba 00 00 00       	mov    $0xba,%edi
   3e9db:	31 c0                	xor    %eax,%eax
   3e9dd:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   3e9e2:	e8 c9 0c fe ff       	call   1f6b0 <syscall@plt>
   3e9e7:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   3e9ec:	48 83 ec 08          	sub    $0x8,%rsp
   3e9f0:	45 89 e1             	mov    %r12d,%r9d
   3e9f3:	f3 0f 59 05 4d 9b 15 	mulss  0x159b4d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   3e9fa:	00 
   3e9fb:	53                   	push   %rbx
   3e9fc:	48 89 c2             	mov    %rax,%rdx
   3e9ff:	48 8d 0d 70 d0 15 00 	lea    0x15d070(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   3ea06:	48 8d 35 84 99 15 00 	lea    0x159984(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   3ea0d:	41 b8 ad 00 00 00    	mov    $0xad,%r8d
   3ea13:	b8 01 00 00 00       	mov    $0x1,%eax
   3ea18:	48 8d 3d d1 d0 15 00 	lea    0x15d0d1(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   3ea1f:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   3ea23:	e8 d8 56 0f 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   3ea28:	59                   	pop    %rcx
   3ea29:	5e                   	pop    %rsi
   3ea2a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   3ea2e:	44 89 e0             	mov    %r12d,%eax
   3ea31:	5b                   	pop    %rbx
   3ea32:	41 5c                	pop    %r12
   3ea34:	41 5d                	pop    %r13
   3ea36:	41 5e                	pop    %r14
   3ea38:	5d                   	pop    %rbp
   3ea39:	c3                   	ret

Disassembly of section .fini:

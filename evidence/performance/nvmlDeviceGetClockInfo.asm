
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

0000000000075e00 <nvmlDeviceGetClockInfo@@Base>:
   75e00:	55                   	push   %rbp
   75e01:	48 89 e5             	mov    %rsp,%rbp
   75e04:	41 57                	push   %r15
   75e06:	49 89 d7             	mov    %rdx,%r15
   75e09:	41 56                	push   %r14
   75e0b:	41 89 f6             	mov    %esi,%r14d
   75e0e:	41 55                	push   %r13
   75e10:	49 89 fd             	mov    %rdi,%r13
   75e13:	41 54                	push   %r12
   75e15:	53                   	push   %rbx
   75e16:	48 83 ec 18          	sub    $0x18,%rsp
   75e1a:	48 8d 1d 57 0c 0a 01 	lea    0x10a0c57(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   75e21:	83 3b 04             	cmpl   $0x4,(%rbx)
   75e24:	0f 8f be 00 00 00    	jg     75ee8 <nvmlDeviceGetClockInfo@@Base+0xe8>
   75e2a:	e8 71 a0 fa ff       	call   1fea0 <socket@plt+0x1e0>
   75e2f:	41 89 c4             	mov    %eax,%r12d
   75e32:	85 c0                	test   %eax,%eax
   75e34:	74 22                	je     75e58 <nvmlDeviceGetClockInfo@@Base+0x58>
   75e36:	83 3b 04             	cmpl   $0x4,(%rbx)
   75e39:	0f 8f 21 01 00 00    	jg     75f60 <nvmlDeviceGetClockInfo@@Base+0x160>
   75e3f:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
   75e43:	44 89 e0             	mov    %r12d,%eax
   75e46:	5b                   	pop    %rbx
   75e47:	41 5c                	pop    %r12
   75e49:	41 5d                	pop    %r13
   75e4b:	41 5e                	pop    %r14
   75e4d:	41 5f                	pop    %r15
   75e4f:	5d                   	pop    %rbp
   75e50:	c3                   	ret
   75e51:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
   75e58:	4c 89 fa             	mov    %r15,%rdx
   75e5b:	44 89 f6             	mov    %r14d,%esi
   75e5e:	4c 89 ef             	mov    %r13,%rdi
   75e61:	e8 5a fe ff ff       	call   75cc0 <nvmlGpmSetStreamingEnabled@@Base+0x2d0>
   75e66:	41 89 c4             	mov    %eax,%r12d
   75e69:	e8 b2 a0 fa ff       	call   1ff20 <socket@plt+0x260>
   75e6e:	83 3b 04             	cmpl   $0x4,(%rbx)
   75e71:	7e cc                	jle    75e3f <nvmlDeviceGetClockInfo@@Base+0x3f>
   75e73:	44 89 e7             	mov    %r12d,%edi
   75e76:	e8 25 9c fa ff       	call   1faa0 <nvmlErrorString@plt>
   75e7b:	48 8d 3d de 0b 0a 01 	lea    0x10a0bde(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   75e82:	48 89 c3             	mov    %rax,%rbx
   75e85:	e8 36 b9 11 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   75e8a:	bf ba 00 00 00       	mov    $0xba,%edi
   75e8f:	31 c0                	xor    %eax,%eax
   75e91:	f3 0f 11 45 cc       	movss  %xmm0,-0x34(%rbp)
   75e96:	e8 15 98 fa ff       	call   1f6b0 <syscall@plt>
   75e9b:	f3 0f 10 45 cc       	movss  -0x34(%rbp),%xmm0
   75ea0:	48 83 ec 08          	sub    $0x8,%rsp
   75ea4:	45 89 e1             	mov    %r12d,%r9d
   75ea7:	f3 0f 59 05 99 26 12 	mulss  0x122699(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   75eae:	00 
   75eaf:	53                   	push   %rbx
   75eb0:	48 89 c2             	mov    %rax,%rdx
   75eb3:	41 b8 09 00 00 00    	mov    $0x9,%r8d
   75eb9:	48 8d 0d b6 5b 12 00 	lea    0x125bb6(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   75ec0:	48 8d 35 ca 24 12 00 	lea    0x1224ca(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   75ec7:	b8 01 00 00 00       	mov    $0x1,%eax
   75ecc:	48 8d 3d dd 25 12 00 	lea    0x1225dd(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   75ed3:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   75ed7:	e8 24 e2 0b 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   75edc:	58                   	pop    %rax
   75edd:	5a                   	pop    %rdx
   75ede:	e9 5c ff ff ff       	jmp    75e3f <nvmlDeviceGetClockInfo@@Base+0x3f>
   75ee3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   75ee8:	48 8d 3d 71 0b 0a 01 	lea    0x10a0b71(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   75eef:	e8 cc b8 11 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   75ef4:	bf ba 00 00 00       	mov    $0xba,%edi
   75ef9:	31 c0                	xor    %eax,%eax
   75efb:	f3 0f 11 45 cc       	movss  %xmm0,-0x34(%rbp)
   75f00:	e8 ab 97 fa ff       	call   1f6b0 <syscall@plt>
   75f05:	f3 0f 10 45 cc       	movss  -0x34(%rbp),%xmm0
   75f0a:	41 57                	push   %r15
   75f0c:	4c 8d 0d c7 d3 12 00 	lea    0x12d3c7(%rip),%r9        # 1a32da <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10776a>
   75f13:	f3 0f 59 05 2d 26 12 	mulss  0x12262d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   75f1a:	00 
   75f1b:	48 89 c2             	mov    %rax,%rdx
   75f1e:	41 56                	push   %r14
   75f20:	48 8d 05 d1 d3 12 00 	lea    0x12d3d1(%rip),%rax        # 1a32f8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107788>
   75f27:	41 55                	push   %r13
   75f29:	41 b8 09 00 00 00    	mov    $0x9,%r8d
   75f2f:	48 8d 0d 40 5b 12 00 	lea    0x125b40(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   75f36:	48 8d 35 54 24 12 00 	lea    0x122454(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   75f3d:	50                   	push   %rax
   75f3e:	48 8d 3d 43 64 12 00 	lea    0x126443(%rip),%rdi        # 19c388 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100818>
   75f45:	b8 01 00 00 00       	mov    $0x1,%eax
   75f4a:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   75f4e:	e8 ad e1 0b 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   75f53:	48 83 c4 20          	add    $0x20,%rsp
   75f57:	e9 ce fe ff ff       	jmp    75e2a <nvmlDeviceGetClockInfo@@Base+0x2a>
   75f5c:	0f 1f 40 00          	nopl   0x0(%rax)
   75f60:	89 c7                	mov    %eax,%edi
   75f62:	e8 39 9b fa ff       	call   1faa0 <nvmlErrorString@plt>
   75f67:	48 8d 3d f2 0a 0a 01 	lea    0x10a0af2(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   75f6e:	48 89 c3             	mov    %rax,%rbx
   75f71:	e8 4a b8 11 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   75f76:	bf ba 00 00 00       	mov    $0xba,%edi
   75f7b:	31 c0                	xor    %eax,%eax
   75f7d:	f3 0f 11 45 cc       	movss  %xmm0,-0x34(%rbp)
   75f82:	e8 29 97 fa ff       	call   1f6b0 <syscall@plt>
   75f87:	f3 0f 10 45 cc       	movss  -0x34(%rbp),%xmm0
   75f8c:	48 83 ec 08          	sub    $0x8,%rsp
   75f90:	48 8d 0d df 5a 12 00 	lea    0x125adf(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   75f97:	f3 0f 59 05 a9 25 12 	mulss  0x1225a9(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   75f9e:	00 
   75f9f:	53                   	push   %rbx
   75fa0:	48 89 c2             	mov    %rax,%rdx
   75fa3:	45 89 e1             	mov    %r12d,%r9d
   75fa6:	48 8d 35 e4 23 12 00 	lea    0x1223e4(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   75fad:	41 b8 09 00 00 00    	mov    $0x9,%r8d
   75fb3:	b8 01 00 00 00       	mov    $0x1,%eax
   75fb8:	48 8d 3d 31 5b 12 00 	lea    0x125b31(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   75fbf:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   75fc3:	e8 38 e1 0b 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   75fc8:	59                   	pop    %rcx
   75fc9:	5e                   	pop    %rsi
   75fca:	e9 70 fe ff ff       	jmp    75e3f <nvmlDeviceGetClockInfo@@Base+0x3f>

Disassembly of section .fini:


/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

0000000000093e70 <nvmlDeviceGetPowerState@@Base>:
   93e70:	55                   	push   %rbp
   93e71:	48 89 e5             	mov    %rsp,%rbp
   93e74:	41 56                	push   %r14
   93e76:	49 89 f6             	mov    %rsi,%r14
   93e79:	41 55                	push   %r13
   93e7b:	49 89 fd             	mov    %rdi,%r13
   93e7e:	41 54                	push   %r12
   93e80:	53                   	push   %rbx
   93e81:	48 83 ec 10          	sub    $0x10,%rsp
   93e85:	48 8d 1d ec 2b 08 01 	lea    0x1082bec(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   93e8c:	83 3b 04             	cmpl   $0x4,(%rbx)
   93e8f:	0f 8f c3 00 00 00    	jg     93f58 <nvmlDeviceGetPowerState@@Base+0xe8>
   93e95:	e8 06 c0 f8 ff       	call   1fea0 <socket@plt+0x1e0>
   93e9a:	41 89 c4             	mov    %eax,%r12d
   93e9d:	85 c0                	test   %eax,%eax
   93e9f:	74 1f                	je     93ec0 <nvmlDeviceGetPowerState@@Base+0x50>
   93ea1:	83 3b 04             	cmpl   $0x4,(%rbx)
   93ea4:	0f 8f 26 01 00 00    	jg     93fd0 <nvmlDeviceGetPowerState@@Base+0x160>
   93eaa:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   93eae:	44 89 e0             	mov    %r12d,%eax
   93eb1:	5b                   	pop    %rbx
   93eb2:	41 5c                	pop    %r12
   93eb4:	41 5d                	pop    %r13
   93eb6:	41 5e                	pop    %r14
   93eb8:	5d                   	pop    %rbp
   93eb9:	c3                   	ret
   93eba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   93ec0:	4c 89 f6             	mov    %r14,%rsi
   93ec3:	4c 89 ef             	mov    %r13,%rdi
   93ec6:	e8 55 fd ff ff       	call   93c20 <nvmlDeviceGetDetailedEccErrors@@Base+0x2b0>
   93ecb:	41 89 c4             	mov    %eax,%r12d
   93ece:	e8 4d c0 f8 ff       	call   1ff20 <socket@plt+0x260>
   93ed3:	83 3b 04             	cmpl   $0x4,(%rbx)
   93ed6:	7e d2                	jle    93eaa <nvmlDeviceGetPowerState@@Base+0x3a>
   93ed8:	44 89 e7             	mov    %r12d,%edi
   93edb:	e8 c0 bb f8 ff       	call   1faa0 <nvmlErrorString@plt>
   93ee0:	48 8d 3d 79 2b 08 01 	lea    0x1082b79(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93ee7:	48 89 c3             	mov    %rax,%rbx
   93eea:	e8 d1 d8 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93eef:	bf ba 00 00 00       	mov    $0xba,%edi
   93ef4:	31 c0                	xor    %eax,%eax
   93ef6:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   93efb:	e8 b0 b7 f8 ff       	call   1f6b0 <syscall@plt>
   93f00:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   93f05:	48 83 ec 08          	sub    $0x8,%rsp
   93f09:	45 89 e1             	mov    %r12d,%r9d
   93f0c:	f3 0f 59 05 34 46 10 	mulss  0x104634(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   93f13:	00 
   93f14:	53                   	push   %rbx
   93f15:	48 89 c2             	mov    %rax,%rdx
   93f18:	41 b8 d9 00 00 00    	mov    $0xd9,%r8d
   93f1e:	48 8d 0d 51 7b 10 00 	lea    0x107b51(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   93f25:	48 8d 35 65 44 10 00 	lea    0x104465(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   93f2c:	b8 01 00 00 00       	mov    $0x1,%eax
   93f31:	48 8d 3d 78 45 10 00 	lea    0x104578(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   93f38:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   93f3c:	e8 bf 01 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   93f41:	58                   	pop    %rax
   93f42:	5a                   	pop    %rdx
   93f43:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   93f47:	44 89 e0             	mov    %r12d,%eax
   93f4a:	5b                   	pop    %rbx
   93f4b:	41 5c                	pop    %r12
   93f4d:	41 5d                	pop    %r13
   93f4f:	41 5e                	pop    %r14
   93f51:	5d                   	pop    %rbp
   93f52:	c3                   	ret
   93f53:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   93f58:	48 8d 3d 01 2b 08 01 	lea    0x1082b01(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93f5f:	e8 5c d8 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93f64:	bf ba 00 00 00       	mov    $0xba,%edi
   93f69:	31 c0                	xor    %eax,%eax
   93f6b:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   93f70:	e8 3b b7 f8 ff       	call   1f6b0 <syscall@plt>
   93f75:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   93f7a:	48 83 ec 08          	sub    $0x8,%rsp
   93f7e:	4c 8d 0d 8d 21 11 00 	lea    0x11218d(%rip),%r9        # 1a6112 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10a5a2>
   93f85:	f3 0f 59 05 bb 45 10 	mulss  0x1045bb(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   93f8c:	00 
   93f8d:	48 89 c2             	mov    %rax,%rdx
   93f90:	41 56                	push   %r14
   93f92:	48 8d 05 97 21 11 00 	lea    0x112197(%rip),%rax        # 1a6130 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10a5c0>
   93f99:	41 55                	push   %r13
   93f9b:	41 b8 d9 00 00 00    	mov    $0xd9,%r8d
   93fa1:	48 8d 0d ce 7a 10 00 	lea    0x107ace(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   93fa8:	48 8d 35 e2 43 10 00 	lea    0x1043e2(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   93faf:	50                   	push   %rax
   93fb0:	48 8d 3d d1 7a 10 00 	lea    0x107ad1(%rip),%rdi        # 19ba88 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff18>
   93fb7:	b8 01 00 00 00       	mov    $0x1,%eax
   93fbc:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   93fc0:	e8 3b 01 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   93fc5:	48 83 c4 20          	add    $0x20,%rsp
   93fc9:	e9 c7 fe ff ff       	jmp    93e95 <nvmlDeviceGetPowerState@@Base+0x25>
   93fce:	66 90                	xchg   %ax,%ax
   93fd0:	89 c7                	mov    %eax,%edi
   93fd2:	e8 c9 ba f8 ff       	call   1faa0 <nvmlErrorString@plt>
   93fd7:	48 8d 3d 82 2a 08 01 	lea    0x1082a82(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93fde:	48 89 c3             	mov    %rax,%rbx
   93fe1:	e8 da d7 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93fe6:	bf ba 00 00 00       	mov    $0xba,%edi
   93feb:	31 c0                	xor    %eax,%eax
   93fed:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   93ff2:	e8 b9 b6 f8 ff       	call   1f6b0 <syscall@plt>
   93ff7:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   93ffc:	48 83 ec 08          	sub    $0x8,%rsp
   94000:	45 89 e1             	mov    %r12d,%r9d
   94003:	f3 0f 59 05 3d 45 10 	mulss  0x10453d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   9400a:	00 
   9400b:	53                   	push   %rbx
   9400c:	48 89 c2             	mov    %rax,%rdx
   9400f:	48 8d 0d 60 7a 10 00 	lea    0x107a60(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   94016:	48 8d 35 74 43 10 00 	lea    0x104374(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   9401d:	41 b8 d9 00 00 00    	mov    $0xd9,%r8d
   94023:	b8 01 00 00 00       	mov    $0x1,%eax
   94028:	48 8d 3d c1 7a 10 00 	lea    0x107ac1(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   9402f:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   94033:	e8 c8 00 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   94038:	59                   	pop    %rcx
   94039:	5e                   	pop    %rsi
   9403a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   9403e:	44 89 e0             	mov    %r12d,%eax
   94041:	5b                   	pop    %rbx
   94042:	41 5c                	pop    %r12
   94044:	41 5d                	pop    %r13
   94046:	41 5e                	pop    %r14
   94048:	5d                   	pop    %rbp
   94049:	c3                   	ret

Disassembly of section .fini:

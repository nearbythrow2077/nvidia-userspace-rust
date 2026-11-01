
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

0000000000094050 <nvmlDeviceGetPerformanceState@@Base>:
   94050:	55                   	push   %rbp
   94051:	48 89 e5             	mov    %rsp,%rbp
   94054:	41 56                	push   %r14
   94056:	49 89 f6             	mov    %rsi,%r14
   94059:	41 55                	push   %r13
   9405b:	49 89 fd             	mov    %rdi,%r13
   9405e:	41 54                	push   %r12
   94060:	53                   	push   %rbx
   94061:	48 83 ec 10          	sub    $0x10,%rsp
   94065:	48 8d 1d 0c 2a 08 01 	lea    0x1082a0c(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   9406c:	83 3b 04             	cmpl   $0x4,(%rbx)
   9406f:	0f 8f c3 00 00 00    	jg     94138 <nvmlDeviceGetPerformanceState@@Base+0xe8>
   94075:	e8 26 be f8 ff       	call   1fea0 <socket@plt+0x1e0>
   9407a:	41 89 c4             	mov    %eax,%r12d
   9407d:	85 c0                	test   %eax,%eax
   9407f:	74 1f                	je     940a0 <nvmlDeviceGetPerformanceState@@Base+0x50>
   94081:	83 3b 04             	cmpl   $0x4,(%rbx)
   94084:	0f 8f 26 01 00 00    	jg     941b0 <nvmlDeviceGetPerformanceState@@Base+0x160>
   9408a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   9408e:	44 89 e0             	mov    %r12d,%eax
   94091:	5b                   	pop    %rbx
   94092:	41 5c                	pop    %r12
   94094:	41 5d                	pop    %r13
   94096:	41 5e                	pop    %r14
   94098:	5d                   	pop    %rbp
   94099:	c3                   	ret
   9409a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   940a0:	4c 89 f6             	mov    %r14,%rsi
   940a3:	4c 89 ef             	mov    %r13,%rdi
   940a6:	e8 75 fb ff ff       	call   93c20 <nvmlDeviceGetDetailedEccErrors@@Base+0x2b0>
   940ab:	41 89 c4             	mov    %eax,%r12d
   940ae:	e8 6d be f8 ff       	call   1ff20 <socket@plt+0x260>
   940b3:	83 3b 04             	cmpl   $0x4,(%rbx)
   940b6:	7e d2                	jle    9408a <nvmlDeviceGetPerformanceState@@Base+0x3a>
   940b8:	44 89 e7             	mov    %r12d,%edi
   940bb:	e8 e0 b9 f8 ff       	call   1faa0 <nvmlErrorString@plt>
   940c0:	48 8d 3d 99 29 08 01 	lea    0x1082999(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   940c7:	48 89 c3             	mov    %rax,%rbx
   940ca:	e8 f1 d6 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   940cf:	bf ba 00 00 00       	mov    $0xba,%edi
   940d4:	31 c0                	xor    %eax,%eax
   940d6:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   940db:	e8 d0 b5 f8 ff       	call   1f6b0 <syscall@plt>
   940e0:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   940e5:	48 83 ec 08          	sub    $0x8,%rsp
   940e9:	45 89 e1             	mov    %r12d,%r9d
   940ec:	f3 0f 59 05 54 44 10 	mulss  0x104454(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   940f3:	00 
   940f4:	53                   	push   %rbx
   940f5:	48 89 c2             	mov    %rax,%rdx
   940f8:	41 b8 dd 00 00 00    	mov    $0xdd,%r8d
   940fe:	48 8d 0d 71 79 10 00 	lea    0x107971(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   94105:	48 8d 35 85 42 10 00 	lea    0x104285(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   9410c:	b8 01 00 00 00       	mov    $0x1,%eax
   94111:	48 8d 3d 98 43 10 00 	lea    0x104398(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   94118:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   9411c:	e8 df ff 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   94121:	58                   	pop    %rax
   94122:	5a                   	pop    %rdx
   94123:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   94127:	44 89 e0             	mov    %r12d,%eax
   9412a:	5b                   	pop    %rbx
   9412b:	41 5c                	pop    %r12
   9412d:	41 5d                	pop    %r13
   9412f:	41 5e                	pop    %r14
   94131:	5d                   	pop    %rbp
   94132:	c3                   	ret
   94133:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   94138:	48 8d 3d 21 29 08 01 	lea    0x1082921(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   9413f:	e8 7c d6 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   94144:	bf ba 00 00 00       	mov    $0xba,%edi
   94149:	31 c0                	xor    %eax,%eax
   9414b:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   94150:	e8 5b b5 f8 ff       	call   1f6b0 <syscall@plt>
   94155:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   9415a:	48 83 ec 08          	sub    $0x8,%rsp
   9415e:	4c 8d 0d f8 1f 11 00 	lea    0x111ff8(%rip),%r9        # 1a615d <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10a5ed>
   94165:	f3 0f 59 05 db 43 10 	mulss  0x1043db(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   9416c:	00 
   9416d:	48 89 c2             	mov    %rax,%rdx
   94170:	41 56                	push   %r14
   94172:	48 8d 05 b7 1f 11 00 	lea    0x111fb7(%rip),%rax        # 1a6130 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10a5c0>
   94179:	41 55                	push   %r13
   9417b:	41 b8 dd 00 00 00    	mov    $0xdd,%r8d
   94181:	48 8d 0d ee 78 10 00 	lea    0x1078ee(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   94188:	48 8d 35 02 42 10 00 	lea    0x104202(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   9418f:	50                   	push   %rax
   94190:	48 8d 3d f1 78 10 00 	lea    0x1078f1(%rip),%rdi        # 19ba88 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff18>
   94197:	b8 01 00 00 00       	mov    $0x1,%eax
   9419c:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   941a0:	e8 5b ff 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   941a5:	48 83 c4 20          	add    $0x20,%rsp
   941a9:	e9 c7 fe ff ff       	jmp    94075 <nvmlDeviceGetPerformanceState@@Base+0x25>
   941ae:	66 90                	xchg   %ax,%ax
   941b0:	89 c7                	mov    %eax,%edi
   941b2:	e8 e9 b8 f8 ff       	call   1faa0 <nvmlErrorString@plt>
   941b7:	48 8d 3d a2 28 08 01 	lea    0x10828a2(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   941be:	48 89 c3             	mov    %rax,%rbx
   941c1:	e8 fa d5 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   941c6:	bf ba 00 00 00       	mov    $0xba,%edi
   941cb:	31 c0                	xor    %eax,%eax
   941cd:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   941d2:	e8 d9 b4 f8 ff       	call   1f6b0 <syscall@plt>
   941d7:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   941dc:	48 83 ec 08          	sub    $0x8,%rsp
   941e0:	45 89 e1             	mov    %r12d,%r9d
   941e3:	f3 0f 59 05 5d 43 10 	mulss  0x10435d(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   941ea:	00 
   941eb:	53                   	push   %rbx
   941ec:	48 89 c2             	mov    %rax,%rdx
   941ef:	48 8d 0d 80 78 10 00 	lea    0x107880(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   941f6:	48 8d 35 94 41 10 00 	lea    0x104194(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   941fd:	41 b8 dd 00 00 00    	mov    $0xdd,%r8d
   94203:	b8 01 00 00 00       	mov    $0x1,%eax
   94208:	48 8d 3d e1 78 10 00 	lea    0x1078e1(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   9420f:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   94213:	e8 e8 fe 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   94218:	59                   	pop    %rcx
   94219:	5e                   	pop    %rsi
   9421a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   9421e:	44 89 e0             	mov    %r12d,%eax
   94221:	5b                   	pop    %rbx
   94222:	41 5c                	pop    %r12
   94224:	41 5d                	pop    %r13
   94226:	41 5e                	pop    %r14
   94228:	5d                   	pop    %rbp
   94229:	c3                   	ret

Disassembly of section .fini:

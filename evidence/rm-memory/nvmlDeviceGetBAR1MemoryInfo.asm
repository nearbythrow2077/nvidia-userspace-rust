
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .text:

00000000000880e0 <nvmlDeviceGetBAR1MemoryInfo@@Base>:
   880e0:	55                   	push   %rbp
   880e1:	48 89 e5             	mov    %rsp,%rbp
   880e4:	41 56                	push   %r14
   880e6:	49 89 f6             	mov    %rsi,%r14
   880e9:	41 55                	push   %r13
   880eb:	49 89 fd             	mov    %rdi,%r13
   880ee:	41 54                	push   %r12
   880f0:	53                   	push   %rbx
   880f1:	48 83 ec 10          	sub    $0x10,%rsp
   880f5:	48 8d 1d 7c e9 08 01 	lea    0x108e97c(%rip),%rbx        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   880fc:	83 3b 04             	cmpl   $0x4,(%rbx)
   880ff:	0f 8f c3 00 00 00    	jg     881c8 <nvmlDeviceGetBAR1MemoryInfo@@Base+0xe8>
   88105:	e8 96 7d f9 ff       	call   1fea0 <socket@plt+0x1e0>
   8810a:	41 89 c4             	mov    %eax,%r12d
   8810d:	85 c0                	test   %eax,%eax
   8810f:	74 1f                	je     88130 <nvmlDeviceGetBAR1MemoryInfo@@Base+0x50>
   88111:	83 3b 04             	cmpl   $0x4,(%rbx)
   88114:	0f 8f 26 01 00 00    	jg     88240 <nvmlDeviceGetBAR1MemoryInfo@@Base+0x160>
   8811a:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   8811e:	44 89 e0             	mov    %r12d,%eax
   88121:	5b                   	pop    %rbx
   88122:	41 5c                	pop    %r12
   88124:	41 5d                	pop    %r13
   88126:	41 5e                	pop    %r14
   88128:	5d                   	pop    %rbp
   88129:	c3                   	ret
   8812a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   88130:	4c 89 f6             	mov    %r14,%rsi
   88133:	4c 89 ef             	mov    %r13,%rdi
   88136:	e8 05 fe ff ff       	call   87f40 <nvmlDeviceGetSamples@@Base+0x4d0>
   8813b:	41 89 c4             	mov    %eax,%r12d
   8813e:	e8 dd 7d f9 ff       	call   1ff20 <socket@plt+0x260>
   88143:	83 3b 04             	cmpl   $0x4,(%rbx)
   88146:	7e d2                	jle    8811a <nvmlDeviceGetBAR1MemoryInfo@@Base+0x3a>
   88148:	44 89 e7             	mov    %r12d,%edi
   8814b:	e8 50 79 f9 ff       	call   1faa0 <nvmlErrorString@plt>
   88150:	48 8d 3d 09 e9 08 01 	lea    0x108e909(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   88157:	48 89 c3             	mov    %rax,%rbx
   8815a:	e8 61 96 10 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   8815f:	bf ba 00 00 00       	mov    $0xba,%edi
   88164:	31 c0                	xor    %eax,%eax
   88166:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   8816b:	e8 40 75 f9 ff       	call   1f6b0 <syscall@plt>
   88170:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   88175:	48 83 ec 08          	sub    $0x8,%rsp
   88179:	45 89 e1             	mov    %r12d,%r9d
   8817c:	f3 0f 59 05 c4 03 11 	mulss  0x1103c4(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   88183:	00 
   88184:	53                   	push   %rbx
   88185:	48 89 c2             	mov    %rax,%rdx
   88188:	41 b8 cf 00 00 00    	mov    $0xcf,%r8d
   8818e:	48 8d 0d e1 38 11 00 	lea    0x1138e1(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   88195:	48 8d 35 f5 01 11 00 	lea    0x1101f5(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   8819c:	b8 01 00 00 00       	mov    $0x1,%eax
   881a1:	48 8d 3d 08 03 11 00 	lea    0x110308(%rip),%rdi        # 1984b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc940>
   881a8:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   881ac:	e8 4f bf 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   881b1:	58                   	pop    %rax
   881b2:	5a                   	pop    %rdx
   881b3:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   881b7:	44 89 e0             	mov    %r12d,%eax
   881ba:	5b                   	pop    %rbx
   881bb:	41 5c                	pop    %r12
   881bd:	41 5d                	pop    %r13
   881bf:	41 5e                	pop    %r14
   881c1:	5d                   	pop    %rbp
   881c2:	c3                   	ret
   881c3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   881c8:	48 8d 3d 91 e8 08 01 	lea    0x108e891(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   881cf:	e8 ec 95 10 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   881d4:	bf ba 00 00 00       	mov    $0xba,%edi
   881d9:	31 c0                	xor    %eax,%eax
   881db:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   881e0:	e8 cb 74 f9 ff       	call   1f6b0 <syscall@plt>
   881e5:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   881ea:	48 83 ec 08          	sub    $0x8,%rsp
   881ee:	4c 8d 0d 0b cd 11 00 	lea    0x11cd0b(%rip),%r9        # 1a4f00 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x109390>
   881f5:	f3 0f 59 05 4b 03 11 	mulss  0x11034b(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   881fc:	00 
   881fd:	48 89 c2             	mov    %rax,%rdx
   88200:	41 56                	push   %r14
   88202:	48 8d 05 17 cd 11 00 	lea    0x11cd17(%rip),%rax        # 1a4f20 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1093b0>
   88209:	41 55                	push   %r13
   8820b:	41 b8 cf 00 00 00    	mov    $0xcf,%r8d
   88211:	48 8d 0d 5e 38 11 00 	lea    0x11385e(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   88218:	48 8d 35 72 01 11 00 	lea    0x110172(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   8821f:	50                   	push   %rax
   88220:	48 8d 3d a9 48 11 00 	lea    0x1148a9(%rip),%rdi        # 19cad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x100f60>
   88227:	b8 01 00 00 00       	mov    $0x1,%eax
   8822c:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   88230:	e8 cb be 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   88235:	48 83 c4 20          	add    $0x20,%rsp
   88239:	e9 c7 fe ff ff       	jmp    88105 <nvmlDeviceGetBAR1MemoryInfo@@Base+0x25>
   8823e:	66 90                	xchg   %ax,%ax
   88240:	89 c7                	mov    %eax,%edi
   88242:	e8 59 78 f9 ff       	call   1faa0 <nvmlErrorString@plt>
   88247:	48 8d 3d 12 e8 08 01 	lea    0x108e812(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   8824e:	48 89 c3             	mov    %rax,%rbx
   88251:	e8 6a 95 10 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   88256:	bf ba 00 00 00       	mov    $0xba,%edi
   8825b:	31 c0                	xor    %eax,%eax
   8825d:	f3 0f 11 45 dc       	movss  %xmm0,-0x24(%rbp)
   88262:	e8 49 74 f9 ff       	call   1f6b0 <syscall@plt>
   88267:	f3 0f 10 45 dc       	movss  -0x24(%rbp),%xmm0
   8826c:	48 83 ec 08          	sub    $0x8,%rsp
   88270:	45 89 e1             	mov    %r12d,%r9d
   88273:	f3 0f 59 05 cd 02 11 	mulss  0x1102cd(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   8827a:	00 
   8827b:	53                   	push   %rbx
   8827c:	48 89 c2             	mov    %rax,%rdx
   8827f:	48 8d 0d f0 37 11 00 	lea    0x1137f0(%rip),%rcx        # 19ba76 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff06>
   88286:	48 8d 35 04 01 11 00 	lea    0x110104(%rip),%rsi        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   8828d:	41 b8 cf 00 00 00    	mov    $0xcf,%r8d
   88293:	b8 01 00 00 00       	mov    $0x1,%eax
   88298:	48 8d 3d 51 38 11 00 	lea    0x113851(%rip),%rdi        # 19baf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfff80>
   8829f:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   882a3:	e8 58 be 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   882a8:	59                   	pop    %rcx
   882a9:	5e                   	pop    %rsi
   882aa:	48 8d 65 e0          	lea    -0x20(%rbp),%rsp
   882ae:	44 89 e0             	mov    %r12d,%eax
   882b1:	5b                   	pop    %rbx
   882b2:	41 5c                	pop    %r12
   882b4:	41 5d                	pop    %r13
   882b6:	41 5e                	pop    %r14
   882b8:	5d                   	pop    %rbp
   882b9:	c3                   	ret

Disassembly of section .fini:

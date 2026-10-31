
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000a7f70 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc400>:
   a7f70:	55                   	push   %rbp
   a7f71:	48 89 e5             	mov    %rsp,%rbp
   a7f74:	41 57                	push   %r15
   a7f76:	41 56                	push   %r14
   a7f78:	49 89 fe             	mov    %rdi,%r14
   a7f7b:	41 55                	push   %r13
   a7f7d:	41 89 d5             	mov    %edx,%r13d
   a7f80:	41 54                	push   %r12
   a7f82:	53                   	push   %rbx
   a7f83:	48 89 f3             	mov    %rsi,%rbx
   a7f86:	48 8d 35 dc df 14 00 	lea    0x14dfdc(%rip),%rsi        # 1f5f69 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x15a3f9>
   a7f8d:	48 81 ec 18 04 00 00 	sub    $0x418,%rsp
   a7f94:	e8 d7 7a f7 ff       	call   1fa70 <fopen@plt>
   a7f99:	48 85 c0             	test   %rax,%rax
   a7f9c:	74 72                	je     a8010 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc4a0>
   a7f9e:	49 89 c4             	mov    %rax,%r12
   a7fa1:	48 89 df             	mov    %rbx,%rdi
   a7fa4:	44 89 ea             	mov    %r13d,%edx
   a7fa7:	48 89 c1             	mov    %rax,%rcx
   a7faa:	be 01 00 00 00       	mov    $0x1,%esi
   a7faf:	e8 ec 71 f7 ff       	call   1f1a0 <fread@plt>
   a7fb4:	4c 89 e7             	mov    %r12,%rdi
   a7fb7:	49 89 c6             	mov    %rax,%r14
   a7fba:	e8 c1 71 f7 ff       	call   1f180 <ferror@plt>
   a7fbf:	85 c0                	test   %eax,%eax
   a7fc1:	0f 85 89 00 00 00    	jne    a8050 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc4e0>
   a7fc7:	4c 89 e7             	mov    %r12,%rdi
   a7fca:	e8 c1 72 f7 ff       	call   1f290 <fclose@plt>
   a7fcf:	b8 15 00 00 00       	mov    $0x15,%eax
   a7fd4:	45 85 f6             	test   %r14d,%r14d
   a7fd7:	74 22                	je     a7ffb <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc48b>
   a7fd9:	41 8d 56 ff          	lea    -0x1(%r14),%edx
   a7fdd:	48 01 da             	add    %rbx,%rdx
   a7fe0:	45 39 f5             	cmp    %r14d,%r13d
   a7fe3:	0f 84 ff 00 00 00    	je     a80e8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc578>
   a7fe9:	45 89 f6             	mov    %r14d,%r14d
   a7fec:	31 c0                	xor    %eax,%eax
   a7fee:	42 c6 04 33 00       	movb   $0x0,(%rbx,%r14,1)
   a7ff3:	80 3a 0a             	cmpb   $0xa,(%rdx)
   a7ff6:	75 03                	jne    a7ffb <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc48b>
   a7ff8:	c6 02 00             	movb   $0x0,(%rdx)
   a7ffb:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
   a7fff:	5b                   	pop    %rbx
   a8000:	41 5c                	pop    %r12
   a8002:	41 5d                	pop    %r13
   a8004:	41 5e                	pop    %r14
   a8006:	41 5f                	pop    %r15
   a8008:	5d                   	pop    %rbp
   a8009:	c3                   	ret
   a800a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   a8010:	e8 bb 70 f7 ff       	call   1f0d0 <__errno_location@plt>
   a8015:	4c 8d 25 5c ea 06 01 	lea    0x106ea5c(%rip),%r12        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   a801c:	8b 18                	mov    (%rax),%ebx
   a801e:	41 83 3c 24 01       	cmpl   $0x1,(%r12)
   a8023:	0f 8f cf 00 00 00    	jg     a80f8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc588>
   a8029:	83 fb 02             	cmp    $0x2,%ebx
   a802c:	b8 06 00 00 00       	mov    $0x6,%eax
   a8031:	ba e7 03 00 00       	mov    $0x3e7,%edx
   a8036:	0f 45 c2             	cmovne %edx,%eax
   a8039:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
   a803d:	5b                   	pop    %rbx
   a803e:	41 5c                	pop    %r12
   a8040:	41 5d                	pop    %r13
   a8042:	41 5e                	pop    %r14
   a8044:	41 5f                	pop    %r15
   a8046:	5d                   	pop    %rbp
   a8047:	c3                   	ret
   a8048:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
   a804f:	00 
   a8050:	48 8d 05 21 ea 06 01 	lea    0x106ea21(%rip),%rax        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   a8057:	83 38 01             	cmpl   $0x1,(%rax)
   a805a:	7e 69                	jle    a80c5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc555>
   a805c:	4c 89 e7             	mov    %r12,%rdi
   a805f:	e8 1c 71 f7 ff       	call   1f180 <ferror@plt>
   a8064:	48 8d 3d f5 e9 06 01 	lea    0x106e9f5(%rip),%rdi        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   a806b:	89 c3                	mov    %eax,%ebx
   a806d:	e8 4e 97 0e 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   a8072:	bf ba 00 00 00       	mov    $0xba,%edi
   a8077:	31 c0                	xor    %eax,%eax
   a8079:	f3 0f 11 85 cc fb ff 	movss  %xmm0,-0x434(%rbp)
   a8080:	ff 
   a8081:	e8 2a 76 f7 ff       	call   1f6b0 <syscall@plt>
   a8086:	f3 0f 10 85 cc fb ff 	movss  -0x434(%rbp),%xmm0
   a808d:	ff 
   a808e:	41 89 d9             	mov    %ebx,%r9d
   a8091:	41 b8 35 03 00 00    	mov    $0x335,%r8d
   a8097:	f3 0f 59 05 a9 04 0f 	mulss  0xf04a9(%rip),%xmm0        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   a809e:	00 
   a809f:	48 89 c2             	mov    %rax,%rdx
   a80a2:	48 8d 0d 03 5b 10 00 	lea    0x105b03(%rip),%rcx        # 1adbac <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x11203c>
   a80a9:	b8 01 00 00 00       	mov    $0x1,%eax
   a80ae:	48 8d 35 5a dc 13 00 	lea    0x13dc5a(%rip),%rsi        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   a80b5:	48 8d 3d a4 03 0f 00 	lea    0xf03a4(%rip),%rdi        # 198460 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8f0>
   a80bc:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   a80c0:	e8 3b c0 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   a80c5:	4c 89 e7             	mov    %r12,%rdi
   a80c8:	e8 c3 71 f7 ff       	call   1f290 <fclose@plt>
   a80cd:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
   a80d1:	b8 e7 03 00 00       	mov    $0x3e7,%eax
   a80d6:	5b                   	pop    %rbx
   a80d7:	41 5c                	pop    %r12
   a80d9:	41 5d                	pop    %r13
   a80db:	41 5e                	pop    %r14
   a80dd:	41 5f                	pop    %r15
   a80df:	5d                   	pop    %rbp
   a80e0:	c3                   	ret
   a80e1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
   a80e8:	c6 02 00             	movb   $0x0,(%rdx)
   a80eb:	31 c0                	xor    %eax,%eax
   a80ed:	e9 09 ff ff ff       	jmp    a7ffb <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc48b>
   a80f2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
   a80f8:	4c 8d ad d0 fb ff ff 	lea    -0x430(%rbp),%r13
   a80ff:	ba 00 04 00 00       	mov    $0x400,%edx
   a8104:	89 df                	mov    %ebx,%edi
   a8106:	4c 89 ee             	mov    %r13,%rsi
   a8109:	e8 52 bf 08 00       	call   134060 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x984f0>
   a810e:	85 c0                	test   %eax,%eax
   a8110:	0f 85 8a 00 00 00    	jne    a81a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc630>
   a8116:	41 83 3c 24 01       	cmpl   $0x1,(%r12)
   a811b:	0f 8e 08 ff ff ff    	jle    a8029 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc4b9>
   a8121:	4c 8d 3d 38 e9 06 01 	lea    0x106e938(%rip),%r15        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   a8128:	4c 89 ff             	mov    %r15,%rdi
   a812b:	e8 90 96 0e 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   a8130:	bf ba 00 00 00       	mov    $0xba,%edi
   a8135:	31 c0                	xor    %eax,%eax
   a8137:	f3 0f 11 85 cc fb ff 	movss  %xmm0,-0x434(%rbp)
   a813e:	ff 
   a813f:	e8 6c 75 f7 ff       	call   1f6b0 <syscall@plt>
   a8144:	f3 0f 10 15 fc 03 0f 	movss  0xf03fc(%rip),%xmm2        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   a814b:	00 
   a814c:	48 83 ec 08          	sub    $0x8,%rsp
   a8150:	41 89 d9             	mov    %ebx,%r9d
   a8153:	f3 0f 10 85 cc fb ff 	movss  -0x434(%rbp),%xmm0
   a815a:	ff 
   a815b:	41 55                	push   %r13
   a815d:	48 89 c2             	mov    %rax,%rdx
   a8160:	41 b8 17 03 00 00    	mov    $0x317,%r8d
   a8166:	48 8d 0d 3f 5a 10 00 	lea    0x105a3f(%rip),%rcx        # 1adbac <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x11203c>
   a816d:	48 8d 35 9b db 13 00 	lea    0x13db9b(%rip),%rsi        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   a8174:	b8 01 00 00 00       	mov    $0x1,%eax
   a8179:	f3 0f 11 95 c8 fb ff 	movss  %xmm2,-0x438(%rbp)
   a8180:	ff 
   a8181:	f3 0f 59 c2          	mulss  %xmm2,%xmm0
   a8185:	48 8d 3d 3c 5a 10 00 	lea    0x105a3c(%rip),%rdi        # 1adbc8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x112058>
   a818c:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   a8190:	e8 6b bf 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   a8195:	58                   	pop    %rax
   a8196:	5a                   	pop    %rdx
   a8197:	e9 7d 00 00 00       	jmp    a8219 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc6a9>
   a819c:	0f 1f 40 00          	nopl   0x0(%rax)
   a81a0:	41 83 3c 24 01       	cmpl   $0x1,(%r12)
   a81a5:	0f 8e 7e fe ff ff    	jle    a8029 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc4b9>
   a81ab:	4c 8d 3d ae e8 06 01 	lea    0x106e8ae(%rip),%r15        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   a81b2:	4c 89 ff             	mov    %r15,%rdi
   a81b5:	e8 06 96 0e 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   a81ba:	bf ba 00 00 00       	mov    $0xba,%edi
   a81bf:	31 c0                	xor    %eax,%eax
   a81c1:	f3 0f 11 85 cc fb ff 	movss  %xmm0,-0x434(%rbp)
   a81c8:	ff 
   a81c9:	e8 e2 74 f7 ff       	call   1f6b0 <syscall@plt>
   a81ce:	f3 0f 10 1d 72 03 0f 	movss  0xf0372(%rip),%xmm3        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   a81d5:	00 
   a81d6:	41 89 d9             	mov    %ebx,%r9d
   a81d9:	f3 0f 10 85 cc fb ff 	movss  -0x434(%rbp),%xmm0
   a81e0:	ff 
   a81e1:	48 89 c2             	mov    %rax,%rdx
   a81e4:	41 b8 17 03 00 00    	mov    $0x317,%r8d
   a81ea:	48 8d 0d bb 59 10 00 	lea    0x1059bb(%rip),%rcx        # 1adbac <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x11203c>
   a81f1:	b8 01 00 00 00       	mov    $0x1,%eax
   a81f6:	f3 0f 59 c3          	mulss  %xmm3,%xmm0
   a81fa:	48 8d 35 0e db 13 00 	lea    0x13db0e(%rip),%rsi        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   a8201:	48 8d 3d f8 59 10 00 	lea    0x1059f8(%rip),%rdi        # 1adc00 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x112090>
   a8208:	f3 0f 11 9d c8 fb ff 	movss  %xmm3,-0x438(%rbp)
   a820f:	ff 
   a8210:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   a8214:	e8 e7 be 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   a8219:	41 83 3c 24 01       	cmpl   $0x1,(%r12)
   a821e:	0f 8e 05 fe ff ff    	jle    a8029 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc4b9>
   a8224:	4c 89 ff             	mov    %r15,%rdi
   a8227:	e8 94 95 0e 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   a822c:	bf ba 00 00 00       	mov    $0xba,%edi
   a8231:	31 c0                	xor    %eax,%eax
   a8233:	f3 0f 11 85 cc fb ff 	movss  %xmm0,-0x434(%rbp)
   a823a:	ff 
   a823b:	e8 70 74 f7 ff       	call   1f6b0 <syscall@plt>
   a8240:	f3 0f 10 85 cc fb ff 	movss  -0x434(%rbp),%xmm0
   a8247:	ff 
   a8248:	4d 89 f1             	mov    %r14,%r9
   a824b:	41 b8 17 03 00 00    	mov    $0x317,%r8d
   a8251:	f3 0f 59 85 c8 fb ff 	mulss  -0x438(%rbp),%xmm0
   a8258:	ff 
   a8259:	48 89 c2             	mov    %rax,%rdx
   a825c:	48 8d 0d 49 59 10 00 	lea    0x105949(%rip),%rcx        # 1adbac <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x11203c>
   a8263:	b8 01 00 00 00       	mov    $0x1,%eax
   a8268:	48 8d 35 a0 da 13 00 	lea    0x13daa0(%rip),%rsi        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   a826f:	48 8d 3d ba 59 10 00 	lea    0x1059ba(%rip),%rdi        # 1adc30 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1120c0>
   a8276:	f3 0f 5a c0          	cvtss2sd %xmm0,%xmm0
   a827a:	e8 81 be 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   a827f:	e9 a5 fd ff ff       	jmp    a8029 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc4b9>
   a8284:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
   a828b:	00 00 00 
   a828e:	66 90                	xchg   %ax,%ax
   a8290:	55                   	push   %rbp
   a8291:	31 c0                	xor    %eax,%eax
   a8293:	48 89 e5             	mov    %rsp,%rbp
   a8296:	41 56                	push   %r14
   a8298:	41 55                	push   %r13
   a829a:	4c 8d b5 60 ff ff ff 	lea    -0xa0(%rbp),%r14
   a82a1:	41 89 cd             	mov    %ecx,%r13d
   a82a4:	89 f1                	mov    %esi,%ecx
   a82a6:	41 54                	push   %r12
   a82a8:	4c 89 f7             	mov    %r14,%rdi
   a82ab:	49 89 d4             	mov    %rdx,%r12
   a82ae:	be 80 00 00 00       	mov    $0x80,%esi
   a82b3:	48 8d 15 9c 59 10 00 	lea    0x10599c(%rip),%rdx        # 1adc56 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1120e6>
   a82ba:	48 81 ec 88 00 00 00 	sub    $0x88,%rsp
   a82c1:	e8 2a 71 f7 ff       	call   1f3f0 <snprintf@plt>
   a82c6:	44 89 ea             	mov    %r13d,%edx
   a82c9:	4c 89 e6             	mov    %r12,%rsi
   a82cc:	4c 89 f7             	mov    %r14,%rdi
   a82cf:	e8 9c fc ff ff       	call   a7f70 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc400>
   a82d4:	48 81 c4 88 00 00 00 	add    $0x88,%rsp
   a82db:	41 5c                	pop    %r12
   a82dd:	41 5d                	pop    %r13
   a82df:	41 5e                	pop    %r14
   a82e1:	5d                   	pop    %rbp
   a82e2:	c3                   	ret

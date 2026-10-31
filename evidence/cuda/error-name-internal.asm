
/usr/lib/x86_64-linux-gnu/libcuda.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000003114b0 <cuGetErrorString@@Base+0x17bd0>:
  3114b0:	55                   	push   %rbp
  3114b1:	48 89 e5             	mov    %rsp,%rbp
  3114b4:	41 56                	push   %r14
  3114b6:	41 55                	push   %r13
  3114b8:	41 54                	push   %r12
  3114ba:	41 89 fc             	mov    %edi,%r12d
  3114bd:	53                   	push   %rbx
  3114be:	48 89 f3             	mov    %rsi,%rbx
  3114c1:	48 81 ec a0 00 00 00 	sub    $0xa0,%rsp
  3114c8:	8b 05 86 50 43 05    	mov    0x5435086(%rip),%eax        # 5746554 <cudbgInitiateDebuggerAttachProcedureFd@@Base+0x5b74>
  3114ce:	c7 85 40 ff ff ff e7 	movl   $0x3e7,-0xc0(%rbp)
  3114d5:	03 00 00 
  3114d8:	48 c7 85 50 ff ff ff 	movq   $0x0,-0xb0(%rbp)
  3114df:	00 00 00 00 
  3114e3:	48 c7 85 48 ff ff ff 	movq   $0x0,-0xb8(%rbp)
  3114ea:	00 00 00 00 
  3114ee:	85 c0                	test   %eax,%eax
  3114f0:	74 14                	je     311506 <cuGetErrorString@@Base+0x17c26>
  3114f2:	48 8d bd 50 ff ff ff 	lea    -0xb0(%rbp),%rdi
  3114f9:	e8 d2 dd fc ff       	call   2df2d0 <cuEGLApiInit@@Base+0x996c0>
  3114fe:	85 c0                	test   %eax,%eax
  311500:	0f 84 8a 00 00 00    	je     311590 <cuGetErrorString@@Base+0x17cb0>
  311506:	b9 65 00 00 00       	mov    $0x65,%ecx
  31150b:	31 f6                	xor    %esi,%esi
  31150d:	48 8d 3d cc c3 2f 05 	lea    0x52fc3cc(%rip),%rdi        # 560d8e0 <cuVDPAUCtxCreate@@Base+0x5276250>
  311514:	48 85 db             	test   %rbx,%rbx
  311517:	75 0e                	jne    311527 <cuGetErrorString@@Base+0x17c47>
  311519:	e9 a2 01 00 00       	jmp    3116c0 <cuGetErrorString@@Base+0x17de0>
  31151e:	66 90                	xchg   %ax,%ax
  311520:	8d 48 ff             	lea    -0x1(%rax),%ecx
  311523:	39 f1                	cmp    %esi,%ecx
  311525:	72 1d                	jb     311544 <cuGetErrorString@@Base+0x17c64>
  311527:	8d 04 31             	lea    (%rcx,%rsi,1),%eax
  31152a:	d1 e8                	shr    $1,%eax
  31152c:	89 c2                	mov    %eax,%edx
  31152e:	48 8d 14 52          	lea    (%rdx,%rdx,2),%rdx
  311532:	48 8d 14 d7          	lea    (%rdi,%rdx,8),%rdx
  311536:	44 3b 22             	cmp    (%rdx),%r12d
  311539:	72 e5                	jb     311520 <cuGetErrorString@@Base+0x17c40>
  31153b:	76 33                	jbe    311570 <cuGetErrorString@@Base+0x17c90>
  31153d:	8d 70 01             	lea    0x1(%rax),%esi
  311540:	39 f1                	cmp    %esi,%ecx
  311542:	73 e3                	jae    311527 <cuGetErrorString@@Base+0x17c47>
  311544:	31 c0                	xor    %eax,%eax
  311546:	44 89 e1             	mov    %r12d,%ecx
  311549:	48 8d 15 28 13 ff 00 	lea    0xff1328(%rip),%rdx        # 1302878 <cuVDPAUCtxCreate@@Base+0xf6b1e8>
  311550:	31 f6                	xor    %esi,%esi
  311552:	48 8d 3d eb fe f4 00 	lea    0xf4feeb(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  311559:	e8 f2 4a e6 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  31155e:	48 c7 03 00 00 00 00 	movq   $0x0,(%rbx)
  311565:	b8 01 00 00 00       	mov    $0x1,%eax
  31156a:	eb 0d                	jmp    311579 <cuGetErrorString@@Base+0x17c99>
  31156c:	0f 1f 40 00          	nopl   0x0(%rax)
  311570:	48 8b 42 08          	mov    0x8(%rdx),%rax
  311574:	48 89 03             	mov    %rax,(%rbx)
  311577:	31 c0                	xor    %eax,%eax
  311579:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
  311580:	5b                   	pop    %rbx
  311581:	41 5c                	pop    %r12
  311583:	41 5d                	pop    %r13
  311585:	41 5e                	pop    %r14
  311587:	5d                   	pop    %rbp
  311588:	c3                   	ret
  311589:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  311590:	48 8b bd 50 ff ff ff 	mov    -0xb0(%rbp),%rdi
  311597:	48 8d b5 48 ff ff ff 	lea    -0xb8(%rbp),%rsi
  31159e:	e8 0d 4f e6 00       	call   11764b0 <cuVDPAUCtxCreate@@Base+0xddee20>
  3115a3:	85 c0                	test   %eax,%eax
  3115a5:	0f 85 5b ff ff ff    	jne    311506 <cuGetErrorString@@Base+0x17c26>
  3115ab:	48 8b 85 48 ff ff ff 	mov    -0xb8(%rbp),%rax
  3115b2:	44 89 a5 60 ff ff ff 	mov    %r12d,-0xa0(%rbp)
  3115b9:	31 d2                	xor    %edx,%edx
  3115bb:	48 c7 85 58 ff ff ff 	movq   $0x0,-0xa8(%rbp)
  3115c2:	00 00 00 00 
  3115c6:	c7 85 44 ff ff ff 00 	movl   $0x0,-0xbc(%rbp)
  3115cd:	00 00 00 
  3115d0:	48 89 9d 68 ff ff ff 	mov    %rbx,-0x98(%rbp)
  3115d7:	c7 85 70 ff ff ff 68 	movl   $0x68,-0x90(%rbp)
  3115de:	00 00 00 
  3115e1:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
  3115e5:	48 85 c0             	test   %rax,%rax
  3115e8:	74 03                	je     3115ed <cuGetErrorString@@Base+0x17d0d>
  3115ea:	8b 50 60             	mov    0x60(%rax),%edx
  3115ed:	48 8d 85 58 ff ff ff 	lea    -0xa8(%rbp),%rax
  3115f4:	48 8d 1d 65 b8 e1 04 	lea    0x4e1b865(%rip),%rbx        # 512ce60 <cuVDPAUCtxCreate@@Base+0x4d957d0>
  3115fb:	48 89 95 78 ff ff ff 	mov    %rdx,-0x88(%rbp)
  311602:	be 75 01 00 00       	mov    $0x175,%esi
  311607:	66 48 0f 6e c0       	movq   %rax,%xmm0
  31160c:	48 8d 85 40 ff ff ff 	lea    -0xc0(%rbp),%rax
  311613:	4c 8d a5 70 ff ff ff 	lea    -0x90(%rbp),%r12
  31161a:	bf 06 00 00 00       	mov    $0x6,%edi
  31161f:	66 48 0f 6e c8       	movq   %rax,%xmm1
  311624:	48 8d 85 60 ff ff ff 	lea    -0xa0(%rbp),%rax
  31162b:	4c 89 e2             	mov    %r12,%rdx
  31162e:	48 c7 45 80 00 00 00 	movq   $0x0,-0x80(%rbp)
  311635:	00 
  311636:	66 0f 6c c1          	punpcklqdq %xmm1,%xmm0
  31163a:	66 48 0f 6e d0       	movq   %rax,%xmm2
  31163f:	48 8b 05 4a 22 e2 04 	mov    0x4e2224a(%rip),%rax        # 5133890 <cuVDPAUCtxCreate@@Base+0x4d9c200>
  311646:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
  31164d:	00 
  31164e:	0f 29 45 90          	movaps %xmm0,-0x70(%rbp)
  311652:	66 48 0f 6e c3       	movq   %rbx,%xmm0
  311657:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  31165b:	66 0f 6c c2          	punpcklqdq %xmm2,%xmm0
  31165f:	48 8d 85 44 ff ff ff 	lea    -0xbc(%rbp),%rax
  311666:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  31166a:	0f 29 45 a0          	movaps %xmm0,-0x60(%rbp)
  31166e:	e8 bd 64 14 00       	call   457b30 <cuVDPAUCtxCreate@@Base+0xc04a0>
  311673:	8b 9d 44 ff ff ff    	mov    -0xbc(%rbp),%ebx
  311679:	85 db                	test   %ebx,%ebx
  31167b:	74 6d                	je     3116ea <cuGetErrorString@@Base+0x17e0a>
  31167d:	48 8b 85 48 ff ff ff 	mov    -0xb8(%rbp),%rax
  311684:	31 d2                	xor    %edx,%edx
  311686:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
  31168a:	48 85 c0             	test   %rax,%rax
  31168d:	74 03                	je     311692 <cuGetErrorString@@Base+0x17db2>
  31168f:	8b 50 60             	mov    0x60(%rax),%edx
  311692:	48 89 95 78 ff ff ff 	mov    %rdx,-0x88(%rbp)
  311699:	be 75 01 00 00       	mov    $0x175,%esi
  31169e:	4c 89 e2             	mov    %r12,%rdx
  3116a1:	bf 06 00 00 00       	mov    $0x6,%edi
  3116a6:	c7 45 c4 01 00 00 00 	movl   $0x1,-0x3c(%rbp)
  3116ad:	e8 7e 64 14 00       	call   457b30 <cuVDPAUCtxCreate@@Base+0xc04a0>
  3116b2:	8b 85 40 ff ff ff    	mov    -0xc0(%rbp),%eax
  3116b8:	e9 bc fe ff ff       	jmp    311579 <cuGetErrorString@@Base+0x17c99>
  3116bd:	0f 1f 00             	nopl   (%rax)
  3116c0:	31 c0                	xor    %eax,%eax
  3116c2:	48 8d 15 7f 11 ff 00 	lea    0xff117f(%rip),%rdx        # 1302848 <cuVDPAUCtxCreate@@Base+0xf6b1b8>
  3116c9:	48 8d 3d 74 fd f4 00 	lea    0xf4fd74(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  3116d0:	e8 7b 49 e6 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  3116d5:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
  3116dc:	b8 01 00 00 00       	mov    $0x1,%eax
  3116e1:	5b                   	pop    %rbx
  3116e2:	41 5c                	pop    %r12
  3116e4:	41 5d                	pop    %r13
  3116e6:	41 5e                	pop    %r14
  3116e8:	5d                   	pop    %rbp
  3116e9:	c3                   	ret
  3116ea:	4c 8b ad 68 ff ff ff 	mov    -0x98(%rbp),%r13
  3116f1:	4d 85 ed             	test   %r13,%r13
  3116f4:	74 27                	je     31171d <cuGetErrorString@@Base+0x17e3d>
  3116f6:	44 8b b5 60 ff ff ff 	mov    -0xa0(%rbp),%r14d
  3116fd:	44 89 f7             	mov    %r14d,%edi
  311700:	e8 7b 13 f5 ff       	call   262a80 <cuEGLApiInit@@Base+0x1ce70>
  311705:	48 85 c0             	test   %rax,%rax
  311708:	74 31                	je     31173b <cuGetErrorString@@Base+0x17e5b>
  31170a:	48 8b 40 08          	mov    0x8(%rax),%rax
  31170e:	49 89 45 00          	mov    %rax,0x0(%r13)
  311712:	89 9d 40 ff ff ff    	mov    %ebx,-0xc0(%rbp)
  311718:	e9 60 ff ff ff       	jmp    31167d <cuGetErrorString@@Base+0x17d9d>
  31171d:	48 8d 15 24 11 ff 00 	lea    0xff1124(%rip),%rdx        # 1302848 <cuVDPAUCtxCreate@@Base+0xf6b1b8>
  311724:	31 f6                	xor    %esi,%esi
  311726:	31 c0                	xor    %eax,%eax
  311728:	bb 01 00 00 00       	mov    $0x1,%ebx
  31172d:	48 8d 3d 10 fd f4 00 	lea    0xf4fd10(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  311734:	e8 17 49 e6 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  311739:	eb d7                	jmp    311712 <cuGetErrorString@@Base+0x17e32>
  31173b:	44 89 f1             	mov    %r14d,%ecx
  31173e:	48 8d 15 33 11 ff 00 	lea    0xff1133(%rip),%rdx        # 1302878 <cuVDPAUCtxCreate@@Base+0xf6b1e8>
  311745:	31 f6                	xor    %esi,%esi
  311747:	bb 01 00 00 00       	mov    $0x1,%ebx
  31174c:	48 8d 3d f1 fc f4 00 	lea    0xf4fcf1(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  311753:	e8 f8 48 e6 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  311758:	49 c7 45 00 00 00 00 	movq   $0x0,0x0(%r13)
  31175f:	00 
  311760:	eb b0                	jmp    311712 <cuGetErrorString@@Base+0x17e32>
  311762:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  311769:	00 00 00 
  31176c:	0f 1f 40 00          	nopl   0x0(%rax)

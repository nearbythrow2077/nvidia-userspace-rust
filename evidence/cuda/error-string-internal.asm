
/usr/lib/x86_64-linux-gnu/libcuda.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000002f9620 <cuEGLApiInit@@Base+0xb3a10>:
  2f9620:	55                   	push   %rbp
  2f9621:	48 89 e5             	mov    %rsp,%rbp
  2f9624:	41 56                	push   %r14
  2f9626:	41 55                	push   %r13
  2f9628:	41 54                	push   %r12
  2f962a:	41 89 fc             	mov    %edi,%r12d
  2f962d:	53                   	push   %rbx
  2f962e:	48 89 f3             	mov    %rsi,%rbx
  2f9631:	48 81 ec a0 00 00 00 	sub    $0xa0,%rsp
  2f9638:	8b 05 12 cf 44 05    	mov    0x544cf12(%rip),%eax        # 5746550 <cudbgInitiateDebuggerAttachProcedureFd@@Base+0x5b70>
  2f963e:	c7 85 40 ff ff ff e7 	movl   $0x3e7,-0xc0(%rbp)
  2f9645:	03 00 00 
  2f9648:	48 c7 85 50 ff ff ff 	movq   $0x0,-0xb0(%rbp)
  2f964f:	00 00 00 00 
  2f9653:	48 c7 85 48 ff ff ff 	movq   $0x0,-0xb8(%rbp)
  2f965a:	00 00 00 00 
  2f965e:	85 c0                	test   %eax,%eax
  2f9660:	74 14                	je     2f9676 <cuEGLApiInit@@Base+0xb3a66>
  2f9662:	48 8d bd 50 ff ff ff 	lea    -0xb0(%rbp),%rdi
  2f9669:	e8 62 5c fe ff       	call   2df2d0 <cuEGLApiInit@@Base+0x996c0>
  2f966e:	85 c0                	test   %eax,%eax
  2f9670:	0f 84 8a 00 00 00    	je     2f9700 <cuEGLApiInit@@Base+0xb3af0>
  2f9676:	b9 65 00 00 00       	mov    $0x65,%ecx
  2f967b:	31 f6                	xor    %esi,%esi
  2f967d:	48 8d 3d 5c 42 31 05 	lea    0x531425c(%rip),%rdi        # 560d8e0 <cuVDPAUCtxCreate@@Base+0x5276250>
  2f9684:	48 85 db             	test   %rbx,%rbx
  2f9687:	75 0e                	jne    2f9697 <cuEGLApiInit@@Base+0xb3a87>
  2f9689:	e9 a2 01 00 00       	jmp    2f9830 <cuEGLApiInit@@Base+0xb3c20>
  2f968e:	66 90                	xchg   %ax,%ax
  2f9690:	8d 48 ff             	lea    -0x1(%rax),%ecx
  2f9693:	39 f1                	cmp    %esi,%ecx
  2f9695:	72 1d                	jb     2f96b4 <cuEGLApiInit@@Base+0xb3aa4>
  2f9697:	8d 04 31             	lea    (%rcx,%rsi,1),%eax
  2f969a:	d1 e8                	shr    $1,%eax
  2f969c:	89 c2                	mov    %eax,%edx
  2f969e:	48 8d 14 52          	lea    (%rdx,%rdx,2),%rdx
  2f96a2:	48 8d 14 d7          	lea    (%rdi,%rdx,8),%rdx
  2f96a6:	44 3b 22             	cmp    (%rdx),%r12d
  2f96a9:	72 e5                	jb     2f9690 <cuEGLApiInit@@Base+0xb3a80>
  2f96ab:	76 33                	jbe    2f96e0 <cuEGLApiInit@@Base+0xb3ad0>
  2f96ad:	8d 70 01             	lea    0x1(%rax),%esi
  2f96b0:	39 f1                	cmp    %esi,%ecx
  2f96b2:	73 e3                	jae    2f9697 <cuEGLApiInit@@Base+0xb3a87>
  2f96b4:	31 c0                	xor    %eax,%eax
  2f96b6:	44 89 e1             	mov    %r12d,%ecx
  2f96b9:	48 8d 15 b8 91 00 01 	lea    0x10091b8(%rip),%rdx        # 1302878 <cuVDPAUCtxCreate@@Base+0xf6b1e8>
  2f96c0:	31 f6                	xor    %esi,%esi
  2f96c2:	48 8d 3d 7b 7d f6 00 	lea    0xf67d7b(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  2f96c9:	e8 82 c9 e7 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  2f96ce:	48 c7 03 00 00 00 00 	movq   $0x0,(%rbx)
  2f96d5:	b8 01 00 00 00       	mov    $0x1,%eax
  2f96da:	eb 0d                	jmp    2f96e9 <cuEGLApiInit@@Base+0xb3ad9>
  2f96dc:	0f 1f 40 00          	nopl   0x0(%rax)
  2f96e0:	48 8b 42 10          	mov    0x10(%rdx),%rax
  2f96e4:	48 89 03             	mov    %rax,(%rbx)
  2f96e7:	31 c0                	xor    %eax,%eax
  2f96e9:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
  2f96f0:	5b                   	pop    %rbx
  2f96f1:	41 5c                	pop    %r12
  2f96f3:	41 5d                	pop    %r13
  2f96f5:	41 5e                	pop    %r14
  2f96f7:	5d                   	pop    %rbp
  2f96f8:	c3                   	ret
  2f96f9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  2f9700:	48 8b bd 50 ff ff ff 	mov    -0xb0(%rbp),%rdi
  2f9707:	48 8d b5 48 ff ff ff 	lea    -0xb8(%rbp),%rsi
  2f970e:	e8 9d cd e7 00       	call   11764b0 <cuVDPAUCtxCreate@@Base+0xddee20>
  2f9713:	85 c0                	test   %eax,%eax
  2f9715:	0f 85 5b ff ff ff    	jne    2f9676 <cuEGLApiInit@@Base+0xb3a66>
  2f971b:	48 8b 85 48 ff ff ff 	mov    -0xb8(%rbp),%rax
  2f9722:	44 89 a5 60 ff ff ff 	mov    %r12d,-0xa0(%rbp)
  2f9729:	31 d2                	xor    %edx,%edx
  2f972b:	48 c7 85 58 ff ff ff 	movq   $0x0,-0xa8(%rbp)
  2f9732:	00 00 00 00 
  2f9736:	c7 85 44 ff ff ff 00 	movl   $0x0,-0xbc(%rbp)
  2f973d:	00 00 00 
  2f9740:	48 89 9d 68 ff ff ff 	mov    %rbx,-0x98(%rbp)
  2f9747:	c7 85 70 ff ff ff 68 	movl   $0x68,-0x90(%rbp)
  2f974e:	00 00 00 
  2f9751:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
  2f9755:	48 85 c0             	test   %rax,%rax
  2f9758:	74 03                	je     2f975d <cuEGLApiInit@@Base+0xb3b4d>
  2f975a:	8b 50 60             	mov    0x60(%rax),%edx
  2f975d:	48 8d 85 58 ff ff ff 	lea    -0xa8(%rbp),%rax
  2f9764:	48 8d 1d 4c 1d e3 04 	lea    0x4e31d4c(%rip),%rbx        # 512b4b7 <cuVDPAUCtxCreate@@Base+0x4d93e27>
  2f976b:	48 89 95 78 ff ff ff 	mov    %rdx,-0x88(%rbp)
  2f9772:	be 74 01 00 00       	mov    $0x174,%esi
  2f9777:	66 48 0f 6e c0       	movq   %rax,%xmm0
  2f977c:	48 8d 85 40 ff ff ff 	lea    -0xc0(%rbp),%rax
  2f9783:	4c 8d a5 70 ff ff ff 	lea    -0x90(%rbp),%r12
  2f978a:	bf 06 00 00 00       	mov    $0x6,%edi
  2f978f:	66 48 0f 6e c8       	movq   %rax,%xmm1
  2f9794:	48 8d 85 60 ff ff ff 	lea    -0xa0(%rbp),%rax
  2f979b:	4c 89 e2             	mov    %r12,%rdx
  2f979e:	48 c7 45 80 00 00 00 	movq   $0x0,-0x80(%rbp)
  2f97a5:	00 
  2f97a6:	66 0f 6c c1          	punpcklqdq %xmm1,%xmm0
  2f97aa:	66 48 0f 6e d0       	movq   %rax,%xmm2
  2f97af:	48 8b 05 52 6c e3 04 	mov    0x4e36c52(%rip),%rax        # 5130408 <cuVDPAUCtxCreate@@Base+0x4d98d78>
  2f97b6:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
  2f97bd:	00 
  2f97be:	0f 29 45 90          	movaps %xmm0,-0x70(%rbp)
  2f97c2:	66 48 0f 6e c3       	movq   %rbx,%xmm0
  2f97c7:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  2f97cb:	66 0f 6c c2          	punpcklqdq %xmm2,%xmm0
  2f97cf:	48 8d 85 44 ff ff ff 	lea    -0xbc(%rbp),%rax
  2f97d6:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  2f97da:	0f 29 45 a0          	movaps %xmm0,-0x60(%rbp)
  2f97de:	e8 4d e3 15 00       	call   457b30 <cuVDPAUCtxCreate@@Base+0xc04a0>
  2f97e3:	8b 9d 44 ff ff ff    	mov    -0xbc(%rbp),%ebx
  2f97e9:	85 db                	test   %ebx,%ebx
  2f97eb:	74 6d                	je     2f985a <cuEGLApiInit@@Base+0xb3c4a>
  2f97ed:	48 8b 85 48 ff ff ff 	mov    -0xb8(%rbp),%rax
  2f97f4:	31 d2                	xor    %edx,%edx
  2f97f6:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
  2f97fa:	48 85 c0             	test   %rax,%rax
  2f97fd:	74 03                	je     2f9802 <cuEGLApiInit@@Base+0xb3bf2>
  2f97ff:	8b 50 60             	mov    0x60(%rax),%edx
  2f9802:	48 89 95 78 ff ff ff 	mov    %rdx,-0x88(%rbp)
  2f9809:	be 74 01 00 00       	mov    $0x174,%esi
  2f980e:	4c 89 e2             	mov    %r12,%rdx
  2f9811:	bf 06 00 00 00       	mov    $0x6,%edi
  2f9816:	c7 45 c4 01 00 00 00 	movl   $0x1,-0x3c(%rbp)
  2f981d:	e8 0e e3 15 00       	call   457b30 <cuVDPAUCtxCreate@@Base+0xc04a0>
  2f9822:	8b 85 40 ff ff ff    	mov    -0xc0(%rbp),%eax
  2f9828:	e9 bc fe ff ff       	jmp    2f96e9 <cuEGLApiInit@@Base+0xb3ad9>
  2f982d:	0f 1f 00             	nopl   (%rax)
  2f9830:	31 c0                	xor    %eax,%eax
  2f9832:	48 8d 15 0f 90 00 01 	lea    0x100900f(%rip),%rdx        # 1302848 <cuVDPAUCtxCreate@@Base+0xf6b1b8>
  2f9839:	48 8d 3d 04 7c f6 00 	lea    0xf67c04(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  2f9840:	e8 0b c8 e7 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  2f9845:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
  2f984c:	b8 01 00 00 00       	mov    $0x1,%eax
  2f9851:	5b                   	pop    %rbx
  2f9852:	41 5c                	pop    %r12
  2f9854:	41 5d                	pop    %r13
  2f9856:	41 5e                	pop    %r14
  2f9858:	5d                   	pop    %rbp
  2f9859:	c3                   	ret
  2f985a:	4c 8b ad 68 ff ff ff 	mov    -0x98(%rbp),%r13
  2f9861:	4d 85 ed             	test   %r13,%r13
  2f9864:	74 27                	je     2f988d <cuEGLApiInit@@Base+0xb3c7d>
  2f9866:	44 8b b5 60 ff ff ff 	mov    -0xa0(%rbp),%r14d
  2f986d:	44 89 f7             	mov    %r14d,%edi
  2f9870:	e8 0b 92 f6 ff       	call   262a80 <cuEGLApiInit@@Base+0x1ce70>
  2f9875:	48 85 c0             	test   %rax,%rax
  2f9878:	74 31                	je     2f98ab <cuEGLApiInit@@Base+0xb3c9b>
  2f987a:	48 8b 40 10          	mov    0x10(%rax),%rax
  2f987e:	49 89 45 00          	mov    %rax,0x0(%r13)
  2f9882:	89 9d 40 ff ff ff    	mov    %ebx,-0xc0(%rbp)
  2f9888:	e9 60 ff ff ff       	jmp    2f97ed <cuEGLApiInit@@Base+0xb3bdd>
  2f988d:	48 8d 15 b4 8f 00 01 	lea    0x1008fb4(%rip),%rdx        # 1302848 <cuVDPAUCtxCreate@@Base+0xf6b1b8>
  2f9894:	31 f6                	xor    %esi,%esi
  2f9896:	31 c0                	xor    %eax,%eax
  2f9898:	bb 01 00 00 00       	mov    $0x1,%ebx
  2f989d:	48 8d 3d a0 7b f6 00 	lea    0xf67ba0(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  2f98a4:	e8 a7 c7 e7 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  2f98a9:	eb d7                	jmp    2f9882 <cuEGLApiInit@@Base+0xb3c72>
  2f98ab:	44 89 f1             	mov    %r14d,%ecx
  2f98ae:	48 8d 15 c3 8f 00 01 	lea    0x1008fc3(%rip),%rdx        # 1302878 <cuVDPAUCtxCreate@@Base+0xf6b1e8>
  2f98b5:	31 f6                	xor    %esi,%esi
  2f98b7:	bb 01 00 00 00       	mov    $0x1,%ebx
  2f98bc:	48 8d 3d 81 7b f6 00 	lea    0xf67b81(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  2f98c3:	e8 88 c7 e7 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  2f98c8:	49 c7 45 00 00 00 00 	movq   $0x0,0x0(%r13)
  2f98cf:	00 
  2f98d0:	eb b0                	jmp    2f9882 <cuEGLApiInit@@Base+0xb3c72>
  2f98d2:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  2f98d9:	00 00 00 
  2f98dc:	0f 1f 40 00          	nopl   0x0(%rax)

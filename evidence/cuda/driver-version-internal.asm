
/usr/lib/x86_64-linux-gnu/libcuda.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000311770 <cuGetErrorString@@Base+0x17e90>:
  311770:	55                   	push   %rbp
  311771:	48 89 e5             	mov    %rsp,%rbp
  311774:	41 54                	push   %r12
  311776:	53                   	push   %rbx
  311777:	48 89 fb             	mov    %rdi,%rbx
  31177a:	48 81 ec a0 00 00 00 	sub    $0xa0,%rsp
  311781:	8b 05 01 48 43 05    	mov    0x5434801(%rip),%eax        # 5745f88 <cudbgInitiateDebuggerAttachProcedureFd@@Base+0x55a8>
  311787:	c7 85 58 ff ff ff e7 	movl   $0x3e7,-0xa8(%rbp)
  31178e:	03 00 00 
  311791:	48 c7 85 68 ff ff ff 	movq   $0x0,-0x98(%rbp)
  311798:	00 00 00 00 
  31179c:	48 c7 85 60 ff ff ff 	movq   $0x0,-0xa0(%rbp)
  3117a3:	00 00 00 00 
  3117a7:	85 c0                	test   %eax,%eax
  3117a9:	74 10                	je     3117bb <cuGetErrorString@@Base+0x17edb>
  3117ab:	48 8d bd 68 ff ff ff 	lea    -0x98(%rbp),%rdi
  3117b2:	e8 19 db fc ff       	call   2df2d0 <cuEGLApiInit@@Base+0x996c0>
  3117b7:	85 c0                	test   %eax,%eax
  3117b9:	74 25                	je     3117e0 <cuGetErrorString@@Base+0x17f00>
  3117bb:	48 85 db             	test   %rbx,%rbx
  3117be:	0f 84 3c 01 00 00    	je     311900 <cuGetErrorString@@Base+0x18020>
  3117c4:	c7 03 dc 32 00 00    	movl   $0x32dc,(%rbx)
  3117ca:	31 c0                	xor    %eax,%eax
  3117cc:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
  3117d3:	5b                   	pop    %rbx
  3117d4:	41 5c                	pop    %r12
  3117d6:	5d                   	pop    %rbp
  3117d7:	c3                   	ret
  3117d8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  3117df:	00 
  3117e0:	48 8b bd 68 ff ff ff 	mov    -0x98(%rbp),%rdi
  3117e7:	48 8d b5 60 ff ff ff 	lea    -0xa0(%rbp),%rsi
  3117ee:	e8 bd 4c e6 00       	call   11764b0 <cuVDPAUCtxCreate@@Base+0xddee20>
  3117f3:	85 c0                	test   %eax,%eax
  3117f5:	75 c4                	jne    3117bb <cuGetErrorString@@Base+0x17edb>
  3117f7:	48 8b 85 60 ff ff ff 	mov    -0xa0(%rbp),%rax
  3117fe:	48 89 9d 70 ff ff ff 	mov    %rbx,-0x90(%rbp)
  311805:	31 d2                	xor    %edx,%edx
  311807:	48 c7 85 78 ff ff ff 	movq   $0x0,-0x88(%rbp)
  31180e:	00 00 00 00 
  311812:	c7 85 5c ff ff ff 00 	movl   $0x0,-0xa4(%rbp)
  311819:	00 00 00 
  31181c:	c7 45 80 68 00 00 00 	movl   $0x68,-0x80(%rbp)
  311823:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  311827:	48 85 c0             	test   %rax,%rax
  31182a:	74 03                	je     31182f <cuGetErrorString@@Base+0x17f4f>
  31182c:	8b 50 60             	mov    0x60(%rax),%edx
  31182f:	48 8d 85 78 ff ff ff 	lea    -0x88(%rbp),%rax
  311836:	48 8d 0d 4d a7 e1 04 	lea    0x4e1a74d(%rip),%rcx        # 512bf8a <cuVDPAUCtxCreate@@Base+0x4d948fa>
  31183d:	48 89 55 88          	mov    %rdx,-0x78(%rbp)
  311841:	be 02 00 00 00       	mov    $0x2,%esi
  311846:	66 48 0f 6e c0       	movq   %rax,%xmm0
  31184b:	48 8d 85 58 ff ff ff 	lea    -0xa8(%rbp),%rax
  311852:	4c 8d 65 80          	lea    -0x80(%rbp),%r12
  311856:	bf 06 00 00 00       	mov    $0x6,%edi
  31185b:	66 48 0f 6e c8       	movq   %rax,%xmm1
  311860:	48 8d 85 70 ff ff ff 	lea    -0x90(%rbp),%rax
  311867:	4c 89 e2             	mov    %r12,%rdx
  31186a:	48 c7 45 90 00 00 00 	movq   $0x0,-0x70(%rbp)
  311871:	00 
  311872:	66 0f 6c c1          	punpcklqdq %xmm1,%xmm0
  311876:	66 48 0f 6e d0       	movq   %rax,%xmm2
  31187b:	48 8b 05 16 20 e2 04 	mov    0x4e22016(%rip),%rax        # 5133898 <cuVDPAUCtxCreate@@Base+0x4d9c208>
  311882:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
  311889:	00 
  31188a:	0f 29 45 a0          	movaps %xmm0,-0x60(%rbp)
  31188e:	66 48 0f 6e c1       	movq   %rcx,%xmm0
  311893:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
  311897:	66 0f 6c c2          	punpcklqdq %xmm2,%xmm0
  31189b:	48 8d 85 5c ff ff ff 	lea    -0xa4(%rbp),%rax
  3118a2:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
  3118a6:	0f 29 45 b0          	movaps %xmm0,-0x50(%rbp)
  3118aa:	e8 81 62 14 00       	call   457b30 <cuVDPAUCtxCreate@@Base+0xc04a0>
  3118af:	8b 85 5c ff ff ff    	mov    -0xa4(%rbp),%eax
  3118b5:	85 c0                	test   %eax,%eax
  3118b7:	74 77                	je     311930 <cuGetErrorString@@Base+0x18050>
  3118b9:	48 8b 85 60 ff ff ff 	mov    -0xa0(%rbp),%rax
  3118c0:	31 d2                	xor    %edx,%edx
  3118c2:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  3118c6:	48 85 c0             	test   %rax,%rax
  3118c9:	74 03                	je     3118ce <cuGetErrorString@@Base+0x17fee>
  3118cb:	8b 50 60             	mov    0x60(%rax),%edx
  3118ce:	48 89 55 88          	mov    %rdx,-0x78(%rbp)
  3118d2:	be 02 00 00 00       	mov    $0x2,%esi
  3118d7:	4c 89 e2             	mov    %r12,%rdx
  3118da:	bf 06 00 00 00       	mov    $0x6,%edi
  3118df:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%rbp)
  3118e6:	e8 45 62 14 00       	call   457b30 <cuVDPAUCtxCreate@@Base+0xc04a0>
  3118eb:	8b 85 58 ff ff ff    	mov    -0xa8(%rbp),%eax
  3118f1:	e9 d6 fe ff ff       	jmp    3117cc <cuGetErrorString@@Base+0x17eec>
  3118f6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  3118fd:	00 00 00 
  311900:	31 c0                	xor    %eax,%eax
  311902:	48 8d 15 b7 0e ff 00 	lea    0xff0eb7(%rip),%rdx        # 13027c0 <cuVDPAUCtxCreate@@Base+0xf6b130>
  311909:	31 f6                	xor    %esi,%esi
  31190b:	48 8d 3d 32 fb f4 00 	lea    0xf4fb32(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  311912:	e8 39 47 e6 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  311917:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
  31191e:	b8 01 00 00 00       	mov    $0x1,%eax
  311923:	5b                   	pop    %rbx
  311924:	41 5c                	pop    %r12
  311926:	5d                   	pop    %rbp
  311927:	c3                   	ret
  311928:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  31192f:	00 
  311930:	48 8b 95 70 ff ff ff 	mov    -0x90(%rbp),%rdx
  311937:	48 85 d2             	test   %rdx,%rdx
  31193a:	74 11                	je     31194d <cuGetErrorString@@Base+0x1806d>
  31193c:	c7 02 dc 32 00 00    	movl   $0x32dc,(%rdx)
  311942:	89 85 58 ff ff ff    	mov    %eax,-0xa8(%rbp)
  311948:	e9 6c ff ff ff       	jmp    3118b9 <cuGetErrorString@@Base+0x17fd9>
  31194d:	48 8d 15 6c 0e ff 00 	lea    0xff0e6c(%rip),%rdx        # 13027c0 <cuVDPAUCtxCreate@@Base+0xf6b130>
  311954:	31 f6                	xor    %esi,%esi
  311956:	48 8d 3d e7 fa f4 00 	lea    0xf4fae7(%rip),%rdi        # 1261444 <cuVDPAUCtxCreate@@Base+0xec9db4>
  31195d:	e8 ee 46 e6 00       	call   1176050 <cuVDPAUCtxCreate@@Base+0xdde9c0>
  311962:	b8 01 00 00 00       	mov    $0x1,%eax
  311967:	eb d9                	jmp    311942 <cuGetErrorString@@Base+0x18062>
  311969:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

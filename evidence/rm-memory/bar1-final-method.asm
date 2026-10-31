
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000001176f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bb80>:
  1176f0:	55                   	push   rbp
  1176f1:	31 c0                	xor    eax,eax
  1176f3:	41 b9 04 04 00 00    	mov    r9d,0x404
  1176f9:	48 89 e5             	mov    rbp,rsp
  1176fc:	53                   	push   rbx
  1176fd:	48 89 cb             	mov    rbx,rcx
  117700:	b9 80 00 00 00       	mov    ecx,0x80
  117705:	4c 8d 85 e0 fb ff ff 	lea    r8,[rbp-0x420]
  11770c:	48 81 ec 20 04 00 00 	sub    rsp,0x420
  117713:	4c 8b 57 10          	mov    r10,QWORD PTR [rdi+0x10]
  117717:	48 8d bd e0 fb ff ff 	lea    rdi,[rbp-0x420]
  11771e:	f3 48 ab             	rep stos QWORD PTR es:[rdi],rax
  117721:	b9 03 13 80 20       	mov    ecx,0x20801303
  117726:	48 b8 02 00 00 00 05 	movabs rax,0x500000002
  11772d:	00 00 00 
  117730:	c7 85 ec fb ff ff 1d 	mov    DWORD PTR [rbp-0x414],0x1d
  117737:	00 00 00 
  11773a:	48 89 85 e0 fb ff ff 	mov    QWORD PTR [rbp-0x420],rax
  117741:	c7 07 00 00 00 00    	mov    DWORD PTR [rdi],0x0
  117747:	4c 89 d7             	mov    rdi,r10
  11774a:	6a 00                	push   0x0
  11774c:	e8 2f 50 f8 ff       	call   9c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>
  117751:	5a                   	pop    rdx
  117752:	59                   	pop    rcx
  117753:	83 f8 40             	cmp    eax,0x40
  117756:	74 18                	je     117770 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc00>
  117758:	83 f8 66             	cmp    eax,0x66
  11775b:	77 23                	ja     117780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc10>
  11775d:	48 8d 35 fc 9c 0b 00 	lea    rsi,[rip+0xb9cfc]        # 1d1460 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1358f0>
  117764:	89 c1                	mov    ecx,eax
  117766:	48 63 14 8e          	movsxd rdx,DWORD PTR [rsi+rcx*4]
  11776a:	48 01 f2             	add    rdx,rsi
  11776d:	ff e2                	jmp    rdx
  11776f:	90                   	nop
  117770:	b8 03 00 00 00       	mov    eax,0x3
  117775:	48 8b 5d f8          	mov    rbx,QWORD PTR [rbp-0x8]
  117779:	c9                   	leave
  11777a:	c3                   	ret
  11777b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  117780:	b8 e7 03 00 00       	mov    eax,0x3e7
  117785:	eb ee                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  117787:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  11778e:	00 00 
  117790:	48 8b 5d f8          	mov    rbx,QWORD PTR [rbp-0x8]
  117794:	b8 02 00 00 00       	mov    eax,0x2
  117799:	c9                   	leave
  11779a:	c3                   	ret
  11779b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  1177a0:	b8 13 00 00 00       	mov    eax,0x13
  1177a5:	eb ce                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  1177ae:	00 00 
  1177b0:	b8 0a 00 00 00       	mov    eax,0xa
  1177b5:	eb be                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177b7:	8b 95 e8 fb ff ff    	mov    edx,DWORD PTR [rbp-0x418]
  1177bd:	8b 8d f0 fb ff ff    	mov    ecx,DWORD PTR [rbp-0x410]
  1177c3:	48 c1 e2 0a          	shl    rdx,0xa
  1177c7:	48 c1 e1 0a          	shl    rcx,0xa
  1177cb:	48 89 13             	mov    QWORD PTR [rbx],rdx
  1177ce:	48 29 ca             	sub    rdx,rcx
  1177d1:	48 89 4b 08          	mov    QWORD PTR [rbx+0x8],rcx
  1177d5:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
  1177d9:	eb 9a                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177db:	b8 04 00 00 00       	mov    eax,0x4
  1177e0:	eb 93                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177e2:	b8 17 00 00 00       	mov    eax,0x17
  1177e7:	eb 8c                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177e9:	b8 11 00 00 00       	mov    eax,0x11
  1177ee:	eb 85                	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177f0:	b8 1b 00 00 00       	mov    eax,0x1b
  1177f5:	e9 7b ff ff ff       	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  1177fa:	b8 14 00 00 00       	mov    eax,0x14
  1177ff:	e9 71 ff ff ff       	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  117804:	b8 10 00 00 00       	mov    eax,0x10
  117809:	e9 67 ff ff ff       	jmp    117775 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bc05>
  11780e:	66 90                	xchg   ax,ax

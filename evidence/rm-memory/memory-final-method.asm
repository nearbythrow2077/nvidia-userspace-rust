
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000117810 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bca0>:
  117810:	55                   	push   rbp
  117811:	31 c0                	xor    eax,eax
  117813:	48 89 e5             	mov    rbp,rsp
  117816:	53                   	push   rbx
  117817:	48 89 cb             	mov    rbx,rcx
  11781a:	b9 80 00 00 00       	mov    ecx,0x80
  11781f:	4c 8d 85 e0 fb ff ff 	lea    r8,[rbp-0x420]
  117826:	48 81 ec 18 04 00 00 	sub    rsp,0x418
  11782d:	4c 8b 57 10          	mov    r10,QWORD PTR [rdi+0x10]
  117831:	4c 89 c7             	mov    rdi,r8
  117834:	81 3b 28 00 00 02    	cmp    DWORD PTR [rbx],0x2000028
  11783a:	f3 48 ab             	rep stos QWORD PTR es:[rdi],rax
  11783d:	b8 0d 00 00 00       	mov    eax,0xd
  117842:	c7 07 00 00 00 00    	mov    DWORD PTR [rdi],0x0
  117848:	74 06                	je     117850 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bce0>
  11784a:	48 8b 5d f8          	mov    rbx,QWORD PTR [rbp-0x8]
  11784e:	c9                   	leave
  11784f:	c3                   	ret
  117850:	48 83 ec 08          	sub    rsp,0x8
  117854:	b9 03 13 80 20       	mov    ecx,0x20801303
  117859:	41 b9 04 04 00 00    	mov    r9d,0x404
  11785f:	4c 89 d7             	mov    rdi,r10
  117862:	48 b8 03 00 00 00 16 	movabs rax,0x1600000003
  117869:	00 00 00 
  11786c:	6a 00                	push   0x0
  11786e:	48 89 85 e0 fb ff ff 	mov    QWORD PTR [rbp-0x420],rax
  117875:	c7 85 ec fb ff ff 08 	mov    DWORD PTR [rbp-0x414],0x8
  11787c:	00 00 00 
  11787f:	c7 85 f4 fb ff ff 09 	mov    DWORD PTR [rbp-0x40c],0x9
  117886:	00 00 00 
  117889:	e8 f2 4e f8 ff       	call   9c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>
  11788e:	5a                   	pop    rdx
  11788f:	59                   	pop    rcx
  117890:	83 f8 66             	cmp    eax,0x66
  117893:	77 2b                	ja     1178c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bd50>
  117895:	48 8d 35 60 9d 0b 00 	lea    rsi,[rip+0xb9d60]        # 1d15fc <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x135a8c>
  11789c:	89 c1                	mov    ecx,eax
  11789e:	48 63 14 8e          	movsxd rdx,DWORD PTR [rsi+rcx*4]
  1178a2:	48 01 f2             	add    rdx,rsi
  1178a5:	ff e2                	jmp    rdx
  1178a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  1178ae:	00 00 
  1178b0:	b8 02 00 00 00       	mov    eax,0x2
  1178b5:	eb 93                	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  1178b7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  1178be:	00 00 
  1178c0:	b8 e7 03 00 00       	mov    eax,0x3e7
  1178c5:	eb 83                	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  1178c7:	b8 0a 00 00 00       	mov    eax,0xa
  1178cc:	e9 79 ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  1178d1:	b8 13 00 00 00       	mov    eax,0x13
  1178d6:	e9 6f ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  1178db:	8b 95 f0 fb ff ff    	mov    edx,DWORD PTR [rbp-0x410]
  1178e1:	48 c1 e2 0a          	shl    rdx,0xa
  1178e5:	48 89 53 08          	mov    QWORD PTR [rbx+0x8],rdx
  1178e9:	74 65                	je     117950 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bde0>
  1178eb:	8b b5 e8 fb ff ff    	mov    esi,DWORD PTR [rbp-0x418]
  1178f1:	8b 8d f8 fb ff ff    	mov    ecx,DWORD PTR [rbp-0x408]
  1178f7:	48 c1 e6 0a          	shl    rsi,0xa
  1178fb:	48 c1 e1 0a          	shl    rcx,0xa
  1178ff:	48 29 ca             	sub    rdx,rcx
  117902:	48 29 f1             	sub    rcx,rsi
  117905:	48 89 73 18          	mov    QWORD PTR [rbx+0x18],rsi
  117909:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
  11790d:	48 89 4b 20          	mov    QWORD PTR [rbx+0x20],rcx
  117911:	e9 34 ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  117916:	b8 17 00 00 00       	mov    eax,0x17
  11791b:	e9 2a ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  117920:	b8 14 00 00 00       	mov    eax,0x14
  117925:	e9 20 ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  11792a:	b8 1b 00 00 00       	mov    eax,0x1b
  11792f:	e9 16 ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  117934:	b8 04 00 00 00       	mov    eax,0x4
  117939:	e9 0c ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  11793e:	b8 11 00 00 00       	mov    eax,0x11
  117943:	e9 02 ff ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  117948:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  11794f:	00 
  117950:	b8 03 00 00 00       	mov    eax,0x3
  117955:	e9 f0 fe ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  11795a:	b8 10 00 00 00       	mov    eax,0x10
  11795f:	e9 e6 fe ff ff       	jmp    11784a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7bcda>
  117964:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  11796b:	00 00 00 
  11796e:	66 90                	xchg   ax,ax


/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000010e930 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72dc0>:
  10e930:	55                   	push   rbp
  10e931:	48 89 e5             	mov    rbp,rsp
  10e934:	41 57                	push   r15
  10e936:	49 89 cf             	mov    r15,rcx
  10e939:	41 56                	push   r14
  10e93b:	41 55                	push   r13
  10e93d:	41 89 d5             	mov    r13d,edx
  10e940:	41 54                	push   r12
  10e942:	49 89 f4             	mov    r12,rsi
  10e945:	53                   	push   rbx
  10e946:	48 89 fb             	mov    rbx,rdi
  10e949:	48 83 ec 28          	sub    rsp,0x28
  10e94d:	e8 de e7 ff ff       	call   10d130 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x715c0>
  10e952:	41 89 c6             	mov    r14d,eax
  10e955:	85 c0                	test   eax,eax
  10e957:	0f 85 23 01 00 00    	jne    10ea80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72f10>
  10e95d:	48 8d 05 04 0d 12 00 	lea    rax,[rip+0x120d04]        # 22f668 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x193af8>
  10e964:	8b 30                	mov    esi,DWORD PTR [rax]
  10e966:	85 f6                	test   esi,esi
  10e968:	0f 84 82 00 00 00    	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10e96e:	48 8d 75 cc          	lea    rsi,[rbp-0x34]
  10e972:	ba 0a 00 00 00       	mov    edx,0xa
  10e977:	4c 89 e7             	mov    rdi,r12
  10e97a:	c7 45 cc 00 00 00 00 	mov    DWORD PTR [rbp-0x34],0x0
  10e981:	e8 8a eb ff ff       	call   10d510 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x719a0>
  10e986:	85 c0                	test   eax,eax
  10e988:	75 66                	jne    10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10e98a:	8b 4d cc             	mov    ecx,DWORD PTR [rbp-0x34]
  10e98d:	85 c9                	test   ecx,ecx
  10e98f:	74 5f                	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10e991:	4d 85 e4             	test   r12,r12
  10e994:	74 0f                	je     10e9a5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e35>
  10e996:	41 80 3c 24 01       	cmp    BYTE PTR [r12],0x1
  10e99b:	74 08                	je     10e9a5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e35>
  10e99d:	49 83 7c 24 20 00    	cmp    QWORD PTR [r12+0x20],0x0
  10e9a3:	74 4b                	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10e9a5:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  10e9ac:	00 
  10e9ad:	c6 45 cb 00          	mov    BYTE PTR [rbp-0x35],0x0
  10e9b1:	48 85 ff             	test   rdi,rdi
  10e9b4:	0f 84 4e 01 00 00    	je     10eb08 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72f98>
  10e9ba:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
  10e9be:	48 85 c0             	test   rax,rax
  10e9c1:	0f 84 41 01 00 00    	je     10eb08 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72f98>
  10e9c7:	48 8b 80 80 00 00 00 	mov    rax,QWORD PTR [rax+0x80]
  10e9ce:	48 85 c0             	test   rax,rax
  10e9d1:	0f 84 31 01 00 00    	je     10eb08 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72f98>
  10e9d7:	48 8d 55 cb          	lea    rdx,[rbp-0x35]
  10e9db:	4c 89 e6             	mov    rsi,r12
  10e9de:	ff d0                	call   rax
  10e9e0:	80 7d cb 00          	cmp    BYTE PTR [rbp-0x35],0x0
  10e9e4:	0f 84 11 01 00 00    	je     10eafb <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72f8b>
  10e9ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  10e9f0:	4c 89 f9             	mov    rcx,r15
  10e9f3:	44 89 ea             	mov    edx,r13d
  10e9f6:	4c 89 e6             	mov    rsi,r12
  10e9f9:	48 89 df             	mov    rdi,rbx
  10e9fc:	e8 af 96 ff ff       	call   1080b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x6c540>
  10ea01:	85 c0                	test   eax,eax
  10ea03:	75 1b                	jne    10ea20 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72eb0>
  10ea05:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  10ea09:	44 89 f0             	mov    eax,r14d
  10ea0c:	5b                   	pop    rbx
  10ea0d:	41 5c                	pop    r12
  10ea0f:	41 5d                	pop    r13
  10ea11:	41 5e                	pop    r14
  10ea13:	41 5f                	pop    r15
  10ea15:	5d                   	pop    rbp
  10ea16:	c3                   	ret
  10ea17:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  10ea1e:	00 00 
  10ea20:	41 89 c6             	mov    r14d,eax
  10ea23:	48 8d 05 4e 80 00 01 	lea    rax,[rip+0x100804e]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10ea2a:	83 38 01             	cmp    DWORD PTR [rax],0x1
  10ea2d:	7e d6                	jle    10ea05 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e95>
  10ea2f:	48 8d 3d 2a 80 00 01 	lea    rdi,[rip+0x100802a]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10ea36:	e8 85 2d 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10ea3b:	bf ba 00 00 00       	mov    edi,0xba
  10ea40:	31 c0                	xor    eax,eax
  10ea42:	f3 0f 11 45 bc       	movss  DWORD PTR [rbp-0x44],xmm0
  10ea47:	e8 64 0c f1 ff       	call   1f6b0 <syscall@plt>
  10ea4c:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [rbp-0x44]
  10ea51:	41 56                	push   r14
  10ea53:	4c 8d 0d 36 15 0c 00 	lea    r9,[rip+0xc1536]        # 1cff90 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x134420>
  10ea5a:	f3 0f 59 05 e6 9a 08 	mulss  xmm0,DWORD PTR [rip+0x89ae6]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10ea61:	00 
  10ea62:	68 97 0c 00 00       	push   0xc97
  10ea67:	48 89 c2             	mov    rdx,rax
  10ea6a:	41 b8 97 0c 00 00    	mov    r8d,0xc97
  10ea70:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10ea74:	eb 5f                	jmp    10ead5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72f65>
  10ea76:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  10ea7d:	00 00 00 
  10ea80:	48 8d 05 f1 7f 00 01 	lea    rax,[rip+0x1007ff1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10ea87:	83 38 01             	cmp    DWORD PTR [rax],0x1
  10ea8a:	0f 8e 75 ff ff ff    	jle    10ea05 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e95>
  10ea90:	48 8d 3d c9 7f 00 01 	lea    rdi,[rip+0x1007fc9]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10ea97:	e8 24 2d 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10ea9c:	bf ba 00 00 00       	mov    edi,0xba
  10eaa1:	31 c0                	xor    eax,eax
  10eaa3:	f3 0f 11 45 bc       	movss  DWORD PTR [rbp-0x44],xmm0
  10eaa8:	e8 03 0c f1 ff       	call   1f6b0 <syscall@plt>
  10eaad:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [rbp-0x44]
  10eab2:	41 56                	push   r14
  10eab4:	4c 8d 0d d5 14 0c 00 	lea    r9,[rip+0xc14d5]        # 1cff90 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x134420>
  10eabb:	f3 0f 59 05 85 9a 08 	mulss  xmm0,DWORD PTR [rip+0x89a85]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10eac2:	00 
  10eac3:	68 95 0c 00 00       	push   0xc95
  10eac8:	48 89 c2             	mov    rdx,rax
  10eacb:	41 b8 95 0c 00 00    	mov    r8d,0xc95
  10ead1:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10ead5:	48 8d 0d f4 bf 0b 00 	lea    rcx,[rip+0xbbff4]        # 1caad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x12ef60>
  10eadc:	48 8d 35 2c 72 0d 00 	lea    rsi,[rip+0xd722c]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  10eae3:	b8 01 00 00 00       	mov    eax,0x1
  10eae8:	48 8d 3d 71 9b 08 00 	lea    rdi,[rip+0x89b71]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  10eaef:	e8 0c 56 02 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  10eaf4:	58                   	pop    rax
  10eaf5:	5a                   	pop    rdx
  10eaf6:	e9 0a ff ff ff       	jmp    10ea05 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e95>
  10eafb:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  10eb02:	00 
  10eb03:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  10eb08:	c6 45 cb 00          	mov    BYTE PTR [rbp-0x35],0x0
  10eb0c:	48 85 ff             	test   rdi,rdi
  10eb0f:	0f 84 db fe ff ff    	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10eb15:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
  10eb19:	48 85 c0             	test   rax,rax
  10eb1c:	74 2a                	je     10eb48 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72fd8>
  10eb1e:	48 8b 80 88 00 00 00 	mov    rax,QWORD PTR [rax+0x88]
  10eb25:	48 85 c0             	test   rax,rax
  10eb28:	74 1e                	je     10eb48 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72fd8>
  10eb2a:	48 8d 55 cb          	lea    rdx,[rbp-0x35]
  10eb2e:	4c 89 e6             	mov    rsi,r12
  10eb31:	ff d0                	call   rax
  10eb33:	80 7d cb 00          	cmp    BYTE PTR [rbp-0x35],0x0
  10eb37:	0f 85 b3 fe ff ff    	jne    10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10eb3d:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  10eb44:	00 
  10eb45:	0f 1f 00             	nop    DWORD PTR [rax]
  10eb48:	48 85 ff             	test   rdi,rdi
  10eb4b:	0f 84 9f fe ff ff    	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10eb51:	48 8b 87 20 01 00 00 	mov    rax,QWORD PTR [rdi+0x120]
  10eb58:	48 85 c0             	test   rax,rax
  10eb5b:	0f 84 8f fe ff ff    	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10eb61:	48 8b 00             	mov    rax,QWORD PTR [rax]
  10eb64:	48 85 c0             	test   rax,rax
  10eb67:	0f 84 83 fe ff ff    	je     10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10eb6d:	4c 89 f9             	mov    rcx,r15
  10eb70:	44 89 ea             	mov    edx,r13d
  10eb73:	4c 89 e6             	mov    rsi,r12
  10eb76:	ff d0                	call   rax
  10eb78:	85 c0                	test   eax,eax
  10eb7a:	0f 84 85 fe ff ff    	je     10ea05 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e95>
  10eb80:	e9 6b fe ff ff       	jmp    10e9f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x72e80>
  10eb85:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  10eb8c:	00 00 00 
  10eb8f:	90                   	nop
  10eb90:	55                   	push   rbp
  10eb91:	b9 41 00 00 00       	mov    ecx,0x41
  10eb96:	31 c0                	xor    eax,eax
  10eb98:	48 89 e5             	mov    rbp,rsp
  10eb9b:	41 57                	push   r15
  10eb9d:	49 89 f7             	mov    r15,rsi
  10eba0:	41 56                	push   r14
  10eba2:	4c 8d b5 c0 fd ff ff 	lea    r14,[rbp-0x240]
  10eba9:	41 55                	push   r13
  10ebab:	49 89 d5             	mov    r13,rdx
  10ebae:	41 54                	push   r12
  10ebb0:	53                   	push   rbx
  10ebb1:	48 89 fb             	mov    rbx,rdi
  10ebb4:	4c 89 f7             	mov    rdi,r14
  10ebb7:	48 81 ec 38 02 00 00 	sub    rsp,0x238
  10ebbe:	c7 85 bc fd ff ff 00 	mov    DWORD PTR [rbp-0x244],0x0
  10ebc5:	00 00 00 
  10ebc8:	f3 48 ab             	rep stos QWORD PTR es:[rdi],rax
  10ebcb:	48 85 f6             	test   rsi,rsi
  10ebce:	74 08                	je     10ebd8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73068>
  10ebd0:	80 3e 01             	cmp    BYTE PTR [rsi],0x1
  10ebd3:	74 03                	je     10ebd8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73068>
  10ebd5:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
  10ebd8:	48 8d b5 bc fd ff ff 	lea    rsi,[rbp-0x244]
  10ebdf:	ba 0a 00 00 00       	mov    edx,0xa
  10ebe4:	4c 89 ff             	mov    rdi,r15
  10ebe7:	e8 24 e9 ff ff       	call   10d510 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x719a0>
  10ebec:	41 89 c4             	mov    r12d,eax
  10ebef:	85 c0                	test   eax,eax
  10ebf1:	0f 85 09 01 00 00    	jne    10ed00 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73190>
  10ebf7:	8b bd bc fd ff ff    	mov    edi,DWORD PTR [rbp-0x244]
  10ebfd:	85 ff                	test   edi,edi
  10ebff:	0f 84 db 00 00 00    	je     10ece0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73170>
  10ec05:	48 8d 95 b7 fd ff ff 	lea    rdx,[rbp-0x249]
  10ec0c:	4c 89 fe             	mov    rsi,r15
  10ec0f:	48 89 df             	mov    rdi,rbx
  10ec12:	e8 39 99 ff ff       	call   108550 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x6c9e0>
  10ec17:	41 89 c4             	mov    r12d,eax
  10ec1a:	85 c0                	test   eax,eax
  10ec1c:	0f 85 ce 01 00 00    	jne    10edf0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73280>
  10ec22:	80 bd b7 fd ff ff 00 	cmp    BYTE PTR [rbp-0x249],0x0
  10ec29:	0f 84 a1 00 00 00    	je     10ecd0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73160>
  10ec2f:	49 8b bf d8 56 02 00 	mov    rdi,QWORD PTR [r15+0x256d8]
  10ec36:	48 85 ff             	test   rdi,rdi
  10ec39:	0f 84 41 01 00 00    	je     10ed80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73210>
  10ec3f:	48 8b 47 50          	mov    rax,QWORD PTR [rdi+0x50]
  10ec43:	48 85 c0             	test   rax,rax
  10ec46:	0f 84 34 01 00 00    	je     10ed80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73210>
  10ec4c:	48 8b 00             	mov    rax,QWORD PTR [rax]
  10ec4f:	48 85 c0             	test   rax,rax
  10ec52:	0f 84 28 01 00 00    	je     10ed80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73210>
  10ec58:	48 8d 8d b8 fd ff ff 	lea    rcx,[rbp-0x248]
  10ec5f:	ba 80 20 00 00       	mov    edx,0x2080
  10ec64:	4c 89 fe             	mov    rsi,r15
  10ec67:	ff d0                	call   rax
  10ec69:	41 89 c4             	mov    r12d,eax
  10ec6c:	85 c0                	test   eax,eax
  10ec6e:	0f 85 12 01 00 00    	jne    10ed86 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73216>
  10ec74:	48 83 ec 08          	sub    rsp,0x8
  10ec78:	48 8b 7b 10          	mov    rdi,QWORD PTR [rbx+0x10]
  10ec7c:	4d 89 f0             	mov    r8,r14
  10ec7f:	b9 67 90 80 20       	mov    ecx,0x20809067
  10ec84:	48 8d 05 75 1b 17 00 	lea    rax,[rip+0x171b75]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
  10ec8b:	8b 95 b8 fd ff ff    	mov    edx,DWORD PTR [rbp-0x248]
  10ec91:	41 b9 08 02 00 00    	mov    r9d,0x208
  10ec97:	8b b0 8c 00 00 00    	mov    esi,DWORD PTR [rax+0x8c]
  10ec9d:	6a 00                	push   0x0
  10ec9f:	e8 dc da f8 ff       	call   9c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>
  10eca4:	41 89 c4             	mov    r12d,eax
  10eca7:	58                   	pop    rax
  10eca8:	5a                   	pop    rdx
  10eca9:	41 83 fc 66          	cmp    r12d,0x66
  10ecad:	0f 87 9d 01 00 00    	ja     10ee50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x732e0>
  10ecb3:	48 8d 0d be fd 0b 00 	lea    rcx,[rip+0xbfdbe]        # 1cea78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x132f08>
  10ecba:	44 89 e2             	mov    edx,r12d
  10ecbd:	48 63 04 91          	movsxd rax,DWORD PTR [rcx+rdx*4]
  10ecc1:	48 01 c8             	add    rax,rcx
  10ecc4:	ff e0                	jmp    rax
  10ecc6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  10eccd:	00 00 00 
  10ecd0:	48 8d 05 a1 7d 00 01 	lea    rax,[rip+0x1007da1]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10ecd7:	83 38 04             	cmp    DWORD PTR [rax],0x4
  10ecda:	0f 8f 80 01 00 00    	jg     10ee60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x732f0>
  10ece0:	41 bc 03 00 00 00    	mov    r12d,0x3
  10ece6:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  10ecea:	44 89 e0             	mov    eax,r12d
  10eced:	5b                   	pop    rbx
  10ecee:	41 5c                	pop    r12
  10ecf0:	41 5d                	pop    r13
  10ecf2:	41 5e                	pop    r14
  10ecf4:	41 5f                	pop    r15
  10ecf6:	5d                   	pop    rbp
  10ecf7:	c3                   	ret
  10ecf8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  10ecff:	00 
  10ed00:	48 8d 05 71 7d 00 01 	lea    rax,[rip+0x1007d71]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10ed07:	83 38 01             	cmp    DWORD PTR [rax],0x1
  10ed0a:	7e da                	jle    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10ed0c:	48 8d 3d 4d 7d 00 01 	lea    rdi,[rip+0x1007d4d]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10ed13:	e8 a8 2a 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10ed18:	bf ba 00 00 00       	mov    edi,0xba
  10ed1d:	31 c0                	xor    eax,eax
  10ed1f:	f3 0f 11 85 ac fd ff 	movss  DWORD PTR [rbp-0x254],xmm0
  10ed26:	ff 
  10ed27:	e8 84 09 f1 ff       	call   1f6b0 <syscall@plt>
  10ed2c:	f3 0f 10 85 ac fd ff 	movss  xmm0,DWORD PTR [rbp-0x254]
  10ed33:	ff 
  10ed34:	41 54                	push   r12
  10ed36:	4c 8d 0d d3 11 0c 00 	lea    r9,[rip+0xc11d3]        # 1cff10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1343a0>
  10ed3d:	f3 0f 59 05 03 98 08 	mulss  xmm0,DWORD PTR [rip+0x89803]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10ed44:	00 
  10ed45:	68 ad 0b 00 00       	push   0xbad
  10ed4a:	48 89 c2             	mov    rdx,rax
  10ed4d:	41 b8 ad 0b 00 00    	mov    r8d,0xbad
  10ed53:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10ed57:	48 8d 0d 72 bd 0b 00 	lea    rcx,[rip+0xbbd72]        # 1caad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x12ef60>
  10ed5e:	48 8d 35 aa 6f 0d 00 	lea    rsi,[rip+0xd6faa]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  10ed65:	b8 01 00 00 00       	mov    eax,0x1
  10ed6a:	48 8d 3d ef 98 08 00 	lea    rdi,[rip+0x898ef]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  10ed71:	e8 8a 53 02 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  10ed76:	59                   	pop    rcx
  10ed77:	5e                   	pop    rsi
  10ed78:	e9 69 ff ff ff       	jmp    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10ed7d:	0f 1f 00             	nop    DWORD PTR [rax]
  10ed80:	41 bc 03 00 00 00    	mov    r12d,0x3
  10ed86:	48 8d 05 eb 7c 00 01 	lea    rax,[rip+0x1007ceb]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10ed8d:	83 38 01             	cmp    DWORD PTR [rax],0x1
  10ed90:	0f 8e 50 ff ff ff    	jle    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10ed96:	48 8d 3d c3 7c 00 01 	lea    rdi,[rip+0x1007cc3]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10ed9d:	e8 1e 2a 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10eda2:	bf ba 00 00 00       	mov    edi,0xba
  10eda7:	31 c0                	xor    eax,eax
  10eda9:	f3 0f 11 85 ac fd ff 	movss  DWORD PTR [rbp-0x254],xmm0
  10edb0:	ff 
  10edb1:	e8 fa 08 f1 ff       	call   1f6b0 <syscall@plt>
  10edb6:	f3 0f 10 85 ac fd ff 	movss  xmm0,DWORD PTR [rbp-0x254]
  10edbd:	ff 
  10edbe:	41 54                	push   r12
  10edc0:	4c 8d 0d 49 11 0c 00 	lea    r9,[rip+0xc1149]        # 1cff10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1343a0>
  10edc7:	f3 0f 59 05 79 97 08 	mulss  xmm0,DWORD PTR [rip+0x89779]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10edce:	00 
  10edcf:	68 be 0b 00 00       	push   0xbbe
  10edd4:	48 89 c2             	mov    rdx,rax
  10edd7:	41 b8 be 0b 00 00    	mov    r8d,0xbbe
  10eddd:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10ede1:	e9 71 ff ff ff       	jmp    10ed57 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x731e7>
  10ede6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  10eded:	00 00 00 
  10edf0:	48 8d 05 81 7c 00 01 	lea    rax,[rip+0x1007c81]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  10edf7:	83 38 01             	cmp    DWORD PTR [rax],0x1
  10edfa:	0f 8e e6 fe ff ff    	jle    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10ee00:	48 8d 3d 59 7c 00 01 	lea    rdi,[rip+0x1007c59]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10ee07:	e8 b4 29 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10ee0c:	bf ba 00 00 00       	mov    edi,0xba
  10ee11:	31 c0                	xor    eax,eax
  10ee13:	f3 0f 11 85 ac fd ff 	movss  DWORD PTR [rbp-0x254],xmm0
  10ee1a:	ff 
  10ee1b:	e8 90 08 f1 ff       	call   1f6b0 <syscall@plt>
  10ee20:	f3 0f 10 85 ac fd ff 	movss  xmm0,DWORD PTR [rbp-0x254]
  10ee27:	ff 
  10ee28:	41 54                	push   r12
  10ee2a:	4c 8d 0d df 10 0c 00 	lea    r9,[rip+0xc10df]        # 1cff10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1343a0>
  10ee31:	f3 0f 59 05 0f 97 08 	mulss  xmm0,DWORD PTR [rip+0x8970f]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10ee38:	00 
  10ee39:	68 b5 0b 00 00       	push   0xbb5
  10ee3e:	48 89 c2             	mov    rdx,rax
  10ee41:	41 b8 b5 0b 00 00    	mov    r8d,0xbb5
  10ee47:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10ee4b:	e9 07 ff ff ff       	jmp    10ed57 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x731e7>
  10ee50:	41 bc e7 03 00 00    	mov    r12d,0x3e7
  10ee56:	e9 8b fe ff ff       	jmp    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10ee5b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  10ee60:	48 8d 3d f9 7b 00 01 	lea    rdi,[rip+0x1007bf9]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  10ee67:	41 bc 03 00 00 00    	mov    r12d,0x3
  10ee6d:	e8 4e 29 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  10ee72:	bf ba 00 00 00       	mov    edi,0xba
  10ee77:	31 c0                	xor    eax,eax
  10ee79:	f3 0f 11 85 ac fd ff 	movss  DWORD PTR [rbp-0x254],xmm0
  10ee80:	ff 
  10ee81:	e8 2a 08 f1 ff       	call   1f6b0 <syscall@plt>
  10ee86:	f3 0f 10 85 ac fd ff 	movss  xmm0,DWORD PTR [rbp-0x254]
  10ee8d:	ff 
  10ee8e:	f3 0f 59 05 b2 96 08 	mulss  xmm0,DWORD PTR [rip+0x896b2]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  10ee95:	00 
  10ee96:	41 b8 b9 0b 00 00    	mov    r8d,0xbb9
  10ee9c:	48 89 c2             	mov    rdx,rax
  10ee9f:	48 8d 0d 2a bc 0b 00 	lea    rcx,[rip+0xbbc2a]        # 1caad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x12ef60>
  10eea6:	48 8d 35 e4 94 08 00 	lea    rsi,[rip+0x894e4]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
  10eead:	b8 01 00 00 00       	mov    eax,0x1
  10eeb2:	48 8d 3d 57 95 08 00 	lea    rdi,[rip+0x89557]        # 198410 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8a0>
  10eeb9:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  10eebd:	e8 3e 52 02 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  10eec2:	e9 1f fe ff ff       	jmp    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10eec7:	41 bc 02 00 00 00    	mov    r12d,0x2
  10eecd:	e9 14 fe ff ff       	jmp    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10eed2:	41 bc 13 00 00 00    	mov    r12d,0x13
  10eed8:	e9 09 fe ff ff       	jmp    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10eedd:	41 bc 0a 00 00 00    	mov    r12d,0xa
  10eee3:	e9 fe fd ff ff       	jmp    10ece6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73176>
  10eee8:	0f b6 95 c0 fd ff ff 	movzx  edx,BYTE PTR [rbp-0x240]
  10eeef:	41 89 55 00          	mov    DWORD PTR [r13+0x0],edx
  10eef3:	84 d2                	test   dl,dl
  10eef5:	0f 84 96 00 00 00    	je     10ef91 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x73421>
  10eefb:	8b                   	.byte 0x8b
  10eefc:	95                   	xchg   ebp,eax
  10eefd:	c4                   	.byte 0xc4
  10eefe:	fd                   	std
  10eeff:	ff                   	.byte 0xff

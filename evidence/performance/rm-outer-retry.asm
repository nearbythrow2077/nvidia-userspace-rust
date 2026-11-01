
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000009c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>:
   9c780:	55                   	push   rbp
   9c781:	48 89 e5             	mov    rbp,rsp
   9c784:	41 57                	push   r15
   9c786:	45 89 cf             	mov    r15d,r9d
   9c789:	41 56                	push   r14
   9c78b:	4d 89 c6             	mov    r14,r8
   9c78e:	41 55                	push   r13
   9c790:	41 89 cd             	mov    r13d,ecx
   9c793:	41 54                	push   r12
   9c795:	41 89 d4             	mov    r12d,edx
   9c798:	53                   	push   rbx
   9c799:	48 83 ec 28          	sub    rsp,0x28
   9c79d:	48 8d 05 5c 40 1e 00 	lea    rax,[rip+0x1e405c]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
   9c7a4:	48 89 7d c8          	mov    QWORD PTR [rbp-0x38],rdi
   9c7a8:	89 75 c4             	mov    DWORD PTR [rbp-0x3c],esi
   9c7ab:	44 8b 88 d8 40 e9 00 	mov    r9d,DWORD PTR [rax+0xe940d8]
   9c7b2:	45 85 c9             	test   r9d,r9d
   9c7b5:	74 1d                	je     9c7d4 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc64>
   9c7b7:	8b 90 dc 40 e9 00    	mov    edx,DWORD PTR [rax+0xe940dc]
   9c7bd:	41 ba 0f 00 00 00    	mov    r10d,0xf
   9c7c3:	85 d2                	test   edx,edx
   9c7c5:	0f 84 de 00 00 00    	je     9c8a9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xd39>
   9c7cb:	83 ea 01             	sub    edx,0x1
   9c7ce:	89 90 dc 40 e9 00    	mov    DWORD PTR [rax+0xe940dc],edx
   9c7d4:	48 8d 1d 9d a2 07 01 	lea    rbx,[rip+0x107a29d]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   9c7db:	c7 45 c0 03 00 00 00 	mov    DWORD PTR [rbp-0x40],0x3
   9c7e2:	83 3b 04             	cmp    DWORD PTR [rbx],0x4
   9c7e5:	7f 52                	jg     9c839 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xcc9>
   9c7e7:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
   9c7eb:	8b 7d c4             	mov    edi,DWORD PTR [rbp-0x3c]
   9c7ee:	45 89 f8             	mov    r8d,r15d
   9c7f1:	4c 89 f1             	mov    rcx,r14
   9c7f4:	44 89 ea             	mov    edx,r13d
   9c7f7:	44 89 e6             	mov    esi,r12d
   9c7fa:	ff 50 20             	call   QWORD PTR [rax+0x20]
   9c7fd:	83 3b 04             	cmp    DWORD PTR [rbx],0x4
   9c800:	41 89 c2             	mov    r10d,eax
   9c803:	0f 8f b7 00 00 00    	jg     9c8c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xd50>
   9c809:	41 83 fa 03          	cmp    r10d,0x3
   9c80d:	74 0a                	je     9c819 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xca9>
   9c80f:	41 83 fa 66          	cmp    r10d,0x66
   9c813:	0f 85 90 00 00 00    	jne    9c8a9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xd39>
   9c819:	83 6d c0 01          	sub    DWORD PTR [rbp-0x40],0x1
   9c81d:	8b 03                	mov    eax,DWORD PTR [rbx]
   9c81f:	74 7f                	je     9c8a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xd30>
   9c821:	83 f8 02             	cmp    eax,0x2
   9c824:	0f 8f 76 01 00 00    	jg     9c9a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xe30>
   9c82a:	bf 64 00 00 00       	mov    edi,0x64
   9c82f:	e8 dc 66 0f 00       	call   192f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf73a0>
   9c834:	83 3b 04             	cmp    DWORD PTR [rbx],0x4
   9c837:	7e ae                	jle    9c7e7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc77>
   9c839:	48 8d 3d 20 a2 07 01 	lea    rdi,[rip+0x107a220]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   9c840:	e8 7b 4f 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   9c845:	bf ba 00 00 00       	mov    edi,0xba
   9c84a:	31 c0                	xor    eax,eax
   9c84c:	f3 0f 11 45 bc       	movss  DWORD PTR [rbp-0x44],xmm0
   9c851:	e8 5a 2e f8 ff       	call   1f6b0 <syscall@plt>
   9c856:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [rbp-0x44]
   9c85b:	48 83 ec 08          	sub    rsp,0x8
   9c85f:	41 b8 30 00 00 00    	mov    r8d,0x30
   9c865:	f3 0f 59 05 db bc 0f 	mulss  xmm0,DWORD PTR [rip+0xfbcdb]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   9c86c:	00 
   9c86d:	41 55                	push   r13
   9c86f:	48 89 c2             	mov    rdx,rax
   9c872:	45 89 e1             	mov    r9d,r12d
   9c875:	48 8d 3d 94 b2 10 00 	lea    rdi,[rip+0x10b294]        # 1a7b10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bfa0>
   9c87c:	48 8d 0d 70 b2 10 00 	lea    rcx,[rip+0x10b270]        # 1a7af3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bf83>
   9c883:	b8 01 00 00 00       	mov    eax,0x1
   9c888:	48 8d 35 02 bb 0f 00 	lea    rsi,[rip+0xfbb02]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   9c88f:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   9c893:	e8 68 78 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   9c898:	5f                   	pop    rdi
   9c899:	41 58                	pop    r8
   9c89b:	e9 47 ff ff ff       	jmp    9c7e7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc77>
   9c8a0:	83 f8 01             	cmp    eax,0x1
   9c8a3:	0f 8f 8f 00 00 00    	jg     9c938 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xdc8>
   9c8a9:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
   9c8ad:	44 89 d0             	mov    eax,r10d
   9c8b0:	5b                   	pop    rbx
   9c8b1:	41 5c                	pop    r12
   9c8b3:	41 5d                	pop    r13
   9c8b5:	41 5e                	pop    r14
   9c8b7:	41 5f                	pop    r15
   9c8b9:	5d                   	pop    rbp
   9c8ba:	c3                   	ret
   9c8bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   9c8c0:	48 8d 3d 99 a1 07 01 	lea    rdi,[rip+0x107a199]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   9c8c7:	89 45 b8             	mov    DWORD PTR [rbp-0x48],eax
   9c8ca:	e8 f1 4e 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   9c8cf:	bf ba 00 00 00       	mov    edi,0xba
   9c8d4:	31 c0                	xor    eax,eax
   9c8d6:	f3 0f 11 45 bc       	movss  DWORD PTR [rbp-0x44],xmm0
   9c8db:	e8 d0 2d f8 ff       	call   1f6b0 <syscall@plt>
   9c8e0:	44 8b 55 b8          	mov    r10d,DWORD PTR [rbp-0x48]
   9c8e4:	45 89 e1             	mov    r9d,r12d
   9c8e7:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [rbp-0x44]
   9c8ec:	48 89 c2             	mov    rdx,rax
   9c8ef:	48 8d 0d fd b1 10 00 	lea    rcx,[rip+0x10b1fd]        # 1a7af3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bf83>
   9c8f6:	48 8d 35 94 ba 0f 00 	lea    rsi,[rip+0xfba94]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   9c8fd:	41 b8 32 00 00 00    	mov    r8d,0x32
   9c903:	f3 0f 59 05 3d bc 0f 	mulss  xmm0,DWORD PTR [rip+0xfbc3d]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   9c90a:	00 
   9c90b:	41 52                	push   r10
   9c90d:	48 8d 3d 2c b2 10 00 	lea    rdi,[rip+0x10b22c]        # 1a7b40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bfd0>
   9c914:	b8 01 00 00 00       	mov    eax,0x1
   9c919:	41 55                	push   r13
   9c91b:	44 89 55 bc          	mov    DWORD PTR [rbp-0x44],r10d
   9c91f:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   9c923:	e8 d8 77 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   9c928:	59                   	pop    rcx
   9c929:	44 8b 55 bc          	mov    r10d,DWORD PTR [rbp-0x44]
   9c92d:	5e                   	pop    rsi
   9c92e:	e9 d6 fe ff ff       	jmp    9c809 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc99>
   9c933:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   9c938:	48 8d 3d 21 a1 07 01 	lea    rdi,[rip+0x107a121]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   9c93f:	44 89 55 c4          	mov    DWORD PTR [rbp-0x3c],r10d
   9c943:	e8 78 4e 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   9c948:	bf ba 00 00 00       	mov    edi,0xba
   9c94d:	31 c0                	xor    eax,eax
   9c94f:	f3 0f 11 45 c8       	movss  DWORD PTR [rbp-0x38],xmm0
   9c954:	e8 57 2d f8 ff       	call   1f6b0 <syscall@plt>
   9c959:	f3 0f 10 45 c8       	movss  xmm0,DWORD PTR [rbp-0x38]
   9c95e:	4c 8b 4d 10          	mov    r9,QWORD PTR [rbp+0x10]
   9c962:	41 b8 46 00 00 00    	mov    r8d,0x46
   9c968:	f3 0f 59 05 d8 bb 0f 	mulss  xmm0,DWORD PTR [rip+0xfbbd8]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   9c96f:	00 
   9c970:	48 89 c2             	mov    rdx,rax
   9c973:	48 8d 0d 79 b1 10 00 	lea    rcx,[rip+0x10b179]        # 1a7af3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bf83>
   9c97a:	b8 01 00 00 00       	mov    eax,0x1
   9c97f:	48 8d 35 89 93 14 00 	lea    rsi,[rip+0x149389]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   9c986:	48 8d 3d 13 b2 10 00 	lea    rdi,[rip+0x10b213]        # 1a7ba0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10c030>
   9c98d:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   9c991:	e8 6a 77 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   9c996:	44 8b 55 c4          	mov    r10d,DWORD PTR [rbp-0x3c]
   9c99a:	e9 0a ff ff ff       	jmp    9c8a9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xd39>
   9c99f:	90                   	nop
   9c9a0:	48 8d 3d b9 a0 07 01 	lea    rdi,[rip+0x107a0b9]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   9c9a7:	44 89 55 b8          	mov    DWORD PTR [rbp-0x48],r10d
   9c9ab:	e8 10 4e 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   9c9b0:	bf ba 00 00 00       	mov    edi,0xba
   9c9b5:	31 c0                	xor    eax,eax
   9c9b7:	f3 0f 11 45 bc       	movss  DWORD PTR [rbp-0x44],xmm0
   9c9bc:	e8 ef 2c f8 ff       	call   1f6b0 <syscall@plt>
   9c9c1:	f3 0f 10 45 bc       	movss  xmm0,DWORD PTR [rbp-0x44]
   9c9c6:	44 8b 55 b8          	mov    r10d,DWORD PTR [rbp-0x48]
   9c9ca:	48 83 ec 08          	sub    rsp,0x8
   9c9ce:	f3 0f 59 05 72 bb 0f 	mulss  xmm0,DWORD PTR [rip+0xfbb72]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   9c9d5:	00 
   9c9d6:	4c 8b 4d 10          	mov    r9,QWORD PTR [rbp+0x10]
   9c9da:	48 89 c2             	mov    rdx,rax
   9c9dd:	41 b8 3b 00 00 00    	mov    r8d,0x3b
   9c9e3:	41 52                	push   r10
   9c9e5:	48 8d 0d 07 b1 10 00 	lea    rcx,[rip+0x10b107]        # 1a7af3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10bf83>
   9c9ec:	48 8d 35 0c bd 0f 00 	lea    rsi,[rip+0xfbd0c]        # 1986ff <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcb8f>
   9c9f3:	b8 01 00 00 00       	mov    eax,0x1
   9c9f8:	48 8d 3d 79 b1 10 00 	lea    rdi,[rip+0x10b179]        # 1a7b78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x10c008>
   9c9ff:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   9ca03:	e8 f8 76 09 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   9ca08:	58                   	pop    rax
   9ca09:	5a                   	pop    rdx
   9ca0a:	e9 1b fe ff ff       	jmp    9c82a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xcba>
   9ca0f:	90                   	nop
   9ca10:	55                   	push   rbp
   9ca11:	31 c0                	xor    eax,eax
   9ca13:	b9 30 00 00 00       	mov    ecx,0x30
   9ca18:	ba 80 21 00 00       	mov    edx,0x2180
   9ca1d:	31 f6                	xor    esi,esi
   9ca1f:	48                   	rex.W

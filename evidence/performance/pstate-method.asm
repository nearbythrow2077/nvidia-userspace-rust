
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000001108a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74d30>:
  1108a0:	55                   	push   rbp
  1108a1:	48 89 e5             	mov    rbp,rsp
  1108a4:	41 56                	push   r14
  1108a6:	49 89 d6             	mov    r14,rdx
  1108a9:	41 55                	push   r13
  1108ab:	41 54                	push   r12
  1108ad:	49 89 f4             	mov    r12,rsi
  1108b0:	53                   	push   rbx
  1108b1:	48 89 fb             	mov    rbx,rdi
  1108b4:	48 83 ec 20          	sub    rsp,0x20
  1108b8:	48 8d 05 a9 ed 11 00 	lea    rax,[rip+0x11eda9]        # 22f668 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x193af8>
  1108bf:	44 8b 10             	mov    r10d,DWORD PTR [rax]
  1108c2:	45 85 d2             	test   r10d,r10d
  1108c5:	0f 84 f5 00 00 00    	je     1109c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e50>
  1108cb:	48 8d 75 dc          	lea    rsi,[rbp-0x24]
  1108cf:	ba 0a 00 00 00       	mov    edx,0xa
  1108d4:	4c 89 e7             	mov    rdi,r12
  1108d7:	c7 45 dc 00 00 00 00 	mov    DWORD PTR [rbp-0x24],0x0
  1108de:	e8 2d cc ff ff       	call   10d510 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x719a0>
  1108e3:	85 c0                	test   eax,eax
  1108e5:	0f 85 d5 00 00 00    	jne    1109c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e50>
  1108eb:	44 8b 4d dc          	mov    r9d,DWORD PTR [rbp-0x24]
  1108ef:	45 85 c9             	test   r9d,r9d
  1108f2:	0f 84 c8 00 00 00    	je     1109c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e50>
  1108f8:	41 0f b6 04 24       	movzx  eax,BYTE PTR [r12]
  1108fd:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  110904:	00 
  110905:	3c 01                	cmp    al,0x1
  110907:	74 08                	je     110911 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74da1>
  110909:	49 83 7c 24 20 00    	cmp    QWORD PTR [r12+0x20],0x0
  11090f:	74 4a                	je     11095b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74deb>
  110911:	c6 45 d8 00          	mov    BYTE PTR [rbp-0x28],0x0
  110915:	48 85 ff             	test   rdi,rdi
  110918:	0f 84 22 02 00 00    	je     110b40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74fd0>
  11091e:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
  110922:	48 85 c0             	test   rax,rax
  110925:	0f 84 15 02 00 00    	je     110b40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74fd0>
  11092b:	48 8b 80 80 00 00 00 	mov    rax,QWORD PTR [rax+0x80]
  110932:	48 85 c0             	test   rax,rax
  110935:	0f 84 05 02 00 00    	je     110b40 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74fd0>
  11093b:	48 8d 55 d8          	lea    rdx,[rbp-0x28]
  11093f:	4c 89 e6             	mov    rsi,r12
  110942:	ff d0                	call   rax
  110944:	80 7d d8 00          	cmp    BYTE PTR [rbp-0x28],0x0
  110948:	0f 84 e0 01 00 00    	je     110b2e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74fbe>
  11094e:	41 0f b6 04 24       	movzx  eax,BYTE PTR [r12]
  110953:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  11095a:	00 
  11095b:	c7 45 d8 00 00 00 00 	mov    DWORD PTR [rbp-0x28],0x0
  110962:	3c 01                	cmp    al,0x1
  110964:	74 05                	je     11096b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74dfb>
  110966:	41 8b 44 24 14       	mov    eax,DWORD PTR [r12+0x14]
  11096b:	48 85 ff             	test   rdi,rdi
  11096e:	74 70                	je     1109e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e70>
  110970:	48 8b 47 50          	mov    rax,QWORD PTR [rdi+0x50]
  110974:	48 85 c0             	test   rax,rax
  110977:	74 67                	je     1109e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e70>
  110979:	48 8b 00             	mov    rax,QWORD PTR [rax]
  11097c:	48 85 c0             	test   rax,rax
  11097f:	74 5f                	je     1109e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e70>
  110981:	48 8d 4d dc          	lea    rcx,[rbp-0x24]
  110985:	ba 80 20 00 00       	mov    edx,0x2080
  11098a:	4c 89 e6             	mov    rsi,r12
  11098d:	ff d0                	call   rax
  11098f:	41 89 c5             	mov    r13d,eax
  110992:	85 c0                	test   eax,eax
  110994:	0f 84 46 01 00 00    	je     110ae0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74f70>
  11099a:	48 8d 1d d7 60 00 01 	lea    rbx,[rip+0x10060d7]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  1109a1:	83 3b 01             	cmp    DWORD PTR [rbx],0x1
  1109a4:	7f 4c                	jg     1109f2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e82>
  1109a6:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
  1109aa:	44 89 e8             	mov    eax,r13d
  1109ad:	5b                   	pop    rbx
  1109ae:	41 5c                	pop    r12
  1109b0:	41 5d                	pop    r13
  1109b2:	41 5e                	pop    r14
  1109b4:	5d                   	pop    rbp
  1109b5:	c3                   	ret
  1109b6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  1109bd:	00 00 00 
  1109c0:	41 0f b6 04 24       	movzx  eax,BYTE PTR [r12]
  1109c5:	c7 45 d8 00 00 00 00 	mov    DWORD PTR [rbp-0x28],0x0
  1109cc:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  1109d3:	00 
  1109d4:	3c 01                	cmp    al,0x1
  1109d6:	74 93                	je     11096b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74dfb>
  1109d8:	41 8b 44 24 14       	mov    eax,DWORD PTR [r12+0x14]
  1109dd:	eb 8c                	jmp    11096b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74dfb>
  1109df:	90                   	nop
  1109e0:	48 8d 1d 91 60 00 01 	lea    rbx,[rip+0x1006091]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  1109e7:	41 bd 03 00 00 00    	mov    r13d,0x3
  1109ed:	83 3b 01             	cmp    DWORD PTR [rbx],0x1
  1109f0:	7e b4                	jle    1109a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e36>
  1109f2:	48 8d 3d 67 60 00 01 	lea    rdi,[rip+0x1006067]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  1109f9:	e8 c2 0d 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  1109fe:	bf ba 00 00 00       	mov    edi,0xba
  110a03:	31 c0                	xor    eax,eax
  110a05:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  110a0a:	e8 a1 ec f0 ff       	call   1f6b0 <syscall@plt>
  110a0f:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  110a14:	41 55                	push   r13
  110a16:	41 b8 cc 0e 00 00    	mov    r8d,0xecc
  110a1c:	f3 0f 59 05 24 7b 08 	mulss  xmm0,DWORD PTR [rip+0x87b24]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  110a23:	00 
  110a24:	68 cc 0e 00 00       	push   0xecc
  110a29:	48 89 c2             	mov    rdx,rax
  110a2c:	48 8d 3d 2d 7c 08 00 	lea    rdi,[rip+0x87c2d]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  110a33:	4c 8d 0d 46 f6 0b 00 	lea    r9,[rip+0xbf646]        # 1d0080 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x134510>
  110a3a:	48 8d 0d 8f a0 0b 00 	lea    rcx,[rip+0xba08f]        # 1caad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x12ef60>
  110a41:	b8 01 00 00 00       	mov    eax,0x1
  110a46:	48 8d 35 c2 52 0d 00 	lea    rsi,[rip+0xd52c2]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  110a4d:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  110a51:	e8 aa 36 02 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  110a56:	8b 03                	mov    eax,DWORD PTR [rbx]
  110a58:	5f                   	pop    rdi
  110a59:	41 58                	pop    r8
  110a5b:	83 e8 01             	sub    eax,0x1
  110a5e:	0f 8e 42 ff ff ff    	jle    1109a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e36>
  110a64:	48 8d 3d f5 5f 00 01 	lea    rdi,[rip+0x1005ff5]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  110a6b:	e8 50 0d 08 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  110a70:	bf ba 00 00 00       	mov    edi,0xba
  110a75:	31 c0                	xor    eax,eax
  110a77:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  110a7c:	e8 2f ec f0 ff       	call   1f6b0 <syscall@plt>
  110a81:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  110a86:	41 55                	push   r13
  110a88:	4c 8d 0d 11 f6 0b 00 	lea    r9,[rip+0xbf611]        # 1d00a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x134530>
  110a8f:	f3 0f 59 05 b1 7a 08 	mulss  xmm0,DWORD PTR [rip+0x87ab1]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  110a96:	00 
  110a97:	68 dc 0e 00 00       	push   0xedc
  110a9c:	48 89 c2             	mov    rdx,rax
  110a9f:	41 b8 dc 0e 00 00    	mov    r8d,0xedc
  110aa5:	48 8d 0d 24 a0 0b 00 	lea    rcx,[rip+0xba024]        # 1caad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x12ef60>
  110aac:	48 8d 35 5c 52 0d 00 	lea    rsi,[rip+0xd525c]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  110ab3:	b8 01 00 00 00       	mov    eax,0x1
  110ab8:	48 8d 3d a1 7b 08 00 	lea    rdi,[rip+0x87ba1]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  110abf:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  110ac3:	e8 38 36 02 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  110ac8:	58                   	pop    rax
  110ac9:	5a                   	pop    rdx
  110aca:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
  110ace:	44 89 e8             	mov    eax,r13d
  110ad1:	5b                   	pop    rbx
  110ad2:	41 5c                	pop    r12
  110ad4:	41 5d                	pop    r13
  110ad6:	41 5e                	pop    r14
  110ad8:	5d                   	pop    rbp
  110ad9:	c3                   	ret
  110ada:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  110ae0:	48 83 ec 08          	sub    rsp,0x8
  110ae4:	48 8b 7b 10          	mov    rdi,QWORD PTR [rbx+0x10]
  110ae8:	8b 55 dc             	mov    edx,DWORD PTR [rbp-0x24]
  110aeb:	b9 68 20 80 20       	mov    ecx,0x20802068
  110af0:	48 8d 05 09 fd 16 00 	lea    rax,[rip+0x16fd09]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
  110af7:	41 b9 04 00 00 00    	mov    r9d,0x4
  110afd:	4c 8d 45 d8          	lea    r8,[rbp-0x28]
  110b01:	8b b0 8c 00 00 00    	mov    esi,DWORD PTR [rax+0x8c]
  110b07:	6a 00                	push   0x0
  110b09:	e8 72 bc f8 ff       	call   9c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>
  110b0e:	59                   	pop    rcx
  110b0f:	5e                   	pop    rsi
  110b10:	41 89 c5             	mov    r13d,eax
  110b13:	83 f8 66             	cmp    eax,0x66
  110b16:	0f 87 ac 00 00 00    	ja     110bc8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75058>
  110b1c:	48 8d 0d 01 e6 0b 00 	lea    rcx,[rip+0xbe601]        # 1cf124 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1335b4>
  110b23:	89 c2                	mov    edx,eax
  110b25:	48 63 04 91          	movsxd rax,DWORD PTR [rcx+rdx*4]
  110b29:	48 01 c8             	add    rax,rcx
  110b2c:	ff e0                	jmp    rax
  110b2e:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  110b35:	00 
  110b36:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  110b3d:	00 00 00 
  110b40:	c6 45 d8 00          	mov    BYTE PTR [rbp-0x28],0x0
  110b44:	48 85 ff             	test   rdi,rdi
  110b47:	74 6f                	je     110bb8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75048>
  110b49:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
  110b4d:	48 85 c0             	test   rax,rax
  110b50:	74 2e                	je     110b80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75010>
  110b52:	48 8b 80 88 00 00 00 	mov    rax,QWORD PTR [rax+0x88]
  110b59:	48 85 c0             	test   rax,rax
  110b5c:	74 22                	je     110b80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75010>
  110b5e:	48 8d 55 d8          	lea    rdx,[rbp-0x28]
  110b62:	4c 89 e6             	mov    rsi,r12
  110b65:	ff d0                	call   rax
  110b67:	80 7d d8 00          	cmp    BYTE PTR [rbp-0x28],0x0
  110b6b:	0f 85 dd fd ff ff    	jne    11094e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74dde>
  110b71:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  110b78:	00 
  110b79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  110b80:	48 85 ff             	test   rdi,rdi
  110b83:	74 33                	je     110bb8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75048>
  110b85:	48 8b 87 20 01 00 00 	mov    rax,QWORD PTR [rdi+0x120]
  110b8c:	48 85 c0             	test   rax,rax
  110b8f:	74 27                	je     110bb8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75048>
  110b91:	48 8b 40 30          	mov    rax,QWORD PTR [rax+0x30]
  110b95:	48 85 c0             	test   rax,rax
  110b98:	74 1e                	je     110bb8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75048>
  110b9a:	4c 89 f2             	mov    rdx,r14
  110b9d:	4c 89 e6             	mov    rsi,r12
  110ba0:	ff d0                	call   rax
  110ba2:	41 89 c5             	mov    r13d,eax
  110ba5:	85 c0                	test   eax,eax
  110ba7:	0f 84 f9 fd ff ff    	je     1109a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e36>
  110bad:	e9 9c fd ff ff       	jmp    11094e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74dde>
  110bb2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  110bb8:	41 0f b6 04 24       	movzx  eax,BYTE PTR [r12]
  110bbd:	e9 99 fd ff ff       	jmp    11095b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74deb>
  110bc2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  110bc8:	48 8d 05 a9 5e 00 01 	lea    rax,[rip+0x1005ea9]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110bcf:	41 bd e7 03 00 00    	mov    r13d,0x3e7
  110bd5:	8b 00                	mov    eax,DWORD PTR [rax]
  110bd7:	e9 7f fe ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110bdc:	48 8d 05 95 5e 00 01 	lea    rax,[rip+0x1005e95]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110be3:	41 bd 02 00 00 00    	mov    r13d,0x2
  110be9:	8b 00                	mov    eax,DWORD PTR [rax]
  110beb:	e9 6b fe ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110bf0:	48 8d 05 81 5e 00 01 	lea    rax,[rip+0x1005e81]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110bf7:	41 bd 13 00 00 00    	mov    r13d,0x13
  110bfd:	8b 00                	mov    eax,DWORD PTR [rax]
  110bff:	e9 57 fe ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c04:	48 8d 05 6d 5e 00 01 	lea    rax,[rip+0x1005e6d]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c0b:	41 bd 0a 00 00 00    	mov    r13d,0xa
  110c11:	8b 00                	mov    eax,DWORD PTR [rax]
  110c13:	e9 43 fe ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c18:	8b 7d d8             	mov    edi,DWORD PTR [rbp-0x28]
  110c1b:	e8 10 2c f2 ff       	call   33830 <nvmlInternalGetExportTable@@Base+0x125e0>
  110c20:	41 89 06             	mov    DWORD PTR [r14],eax
  110c23:	e9 7e fd ff ff       	jmp    1109a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74e36>
  110c28:	48 8d 05 49 5e 00 01 	lea    rax,[rip+0x1005e49]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c2f:	41 bd 04 00 00 00    	mov    r13d,0x4
  110c35:	8b 00                	mov    eax,DWORD PTR [rax]
  110c37:	e9 1f fe ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c3c:	48 8d 05 35 5e 00 01 	lea    rax,[rip+0x1005e35]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c43:	41 bd 17 00 00 00    	mov    r13d,0x17
  110c49:	8b 00                	mov    eax,DWORD PTR [rax]
  110c4b:	e9 0b fe ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c50:	48 8d 05 21 5e 00 01 	lea    rax,[rip+0x1005e21]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c57:	8b 00                	mov    eax,DWORD PTR [rax]
  110c59:	e9 fd fd ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c5e:	48 8d 05 13 5e 00 01 	lea    rax,[rip+0x1005e13]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c65:	41 bd 11 00 00 00    	mov    r13d,0x11
  110c6b:	8b 00                	mov    eax,DWORD PTR [rax]
  110c6d:	e9 e9 fd ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c72:	48 8d 05 ff 5d 00 01 	lea    rax,[rip+0x1005dff]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c79:	41 bd 03 00 00 00    	mov    r13d,0x3
  110c7f:	8b 00                	mov    eax,DWORD PTR [rax]
  110c81:	e9 d5 fd ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c86:	48 8d 05 eb 5d 00 01 	lea    rax,[rip+0x1005deb]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110c8d:	41 bd 1b 00 00 00    	mov    r13d,0x1b
  110c93:	8b 00                	mov    eax,DWORD PTR [rax]
  110c95:	e9 c1 fd ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110c9a:	48 8d 05 d7 5d 00 01 	lea    rax,[rip+0x1005dd7]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110ca1:	41 bd 10 00 00 00    	mov    r13d,0x10
  110ca7:	8b 00                	mov    eax,DWORD PTR [rax]
  110ca9:	e9 ad fd ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110cae:	48 8d 05 c3 5d 00 01 	lea    rax,[rip+0x1005dc3]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  110cb5:	41 bd 14 00 00 00    	mov    r13d,0x14
  110cbb:	8b 00                	mov    eax,DWORD PTR [rax]
  110cbd:	e9 99 fd ff ff       	jmp    110a5b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x74eeb>
  110cc2:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  110cc9:	00 00 00 
  110ccc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  110cd0:	55                   	push   rbp
  110cd1:	48 89 e5             	mov    rbp,rsp
  110cd4:	41 57                	push   r15
  110cd6:	41 56                	push   r14
  110cd8:	4c 8d bd 40 a5 ff ff 	lea    r15,[rbp-0x5ac0]
  110cdf:	41 55                	push   r13
  110ce1:	49 89 f5             	mov    r13,rsi
  110ce4:	31 f6                	xor    esi,esi
  110ce6:	41 54                	push   r12
  110ce8:	53                   	push   rbx
  110ce9:	48 81 ec e8 5a 00 00 	sub    rsp,0x5ae8
  110cf0:	48 89 bd 18 a5 ff ff 	mov    QWORD PTR [rbp-0x5ae8],rdi
  110cf7:	4c 89 ff             	mov    rdi,r15
  110cfa:	48 89 95 10 a5 ff ff 	mov    QWORD PTR [rbp-0x5af0],rdx
  110d01:	ba 8c 5a 00 00       	mov    edx,0x5a8c
  110d06:	48 89 8d 08 a5 ff ff 	mov    QWORD PTR [rbp-0x5af8],rcx
  110d0d:	44 89 85 24 a5 ff ff 	mov    DWORD PTR [rbp-0x5adc],r8d
  110d14:	44 89 8d 20 a5 ff ff 	mov    DWORD PTR [rbp-0x5ae0],r9d
  110d1b:	e8 80 e7 f0 ff       	call   1f4a0 <memset@plt>
  110d20:	8b 7d 10             	mov    edi,DWORD PTR [rbp+0x10]
  110d23:	48 8d b5 34 a5 ff ff 	lea    rsi,[rbp-0x5acc]
  110d2a:	e8 41 2b f2 ff       	call   33870 <nvmlInternalGetExportTable@@Base+0x12620>
  110d2f:	85 c0                	test   eax,eax
  110d31:	0f 85 51 02 00 00    	jne    110f88 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75418>
  110d37:	41 8b 85 b8 53 01 00 	mov    eax,DWORD PTR [r13+0x153b8]
  110d3e:	85 c0                	test   eax,eax
  110d40:	75 7a                	jne    110dbc <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7524c>
  110d42:	4d 8d a5 bc 53 01 00 	lea    r12,[r13+0x153bc]
  110d49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  110d50:	31 d2                	xor    edx,edx
  110d52:	be 01 00 00 00       	mov    esi,0x1
  110d57:	4c 89 e7             	mov    rdi,r12
  110d5a:	e8 d1 0a 08 00       	call   191830 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cc0>
  110d5f:	85 c0                	test   eax,eax
  110d61:	75 ed                	jne    110d50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x751e0>
  110d63:	41 8b 85 b8 53 01 00 	mov    eax,DWORD PTR [r13+0x153b8]
  110d6a:	85 c0                	test   eax,eax
  110d6c:	75 3d                	jne    110dab <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7523b>
  110d6e:	49 8b bd d8 56 02 00 	mov    rdi,QWORD PTR [r13+0x256d8]
  110d75:	b8 03 00 00 00       	mov    eax,0x3
  110d7a:	48 85 ff             	test   rdi,rdi
  110d7d:	74 1a                	je     110d99 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75229>
  110d7f:	48 8b 97 70 01 00 00 	mov    rdx,QWORD PTR [rdi+0x170]
  110d86:	48 85 d2             	test   rdx,rdx
  110d89:	74 0e                	je     110d99 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75229>
  110d8b:	48 8b 52 08          	mov    rdx,QWORD PTR [rdx+0x8]
  110d8f:	48 85 d2             	test   rdx,rdx
  110d92:	74 05                	je     110d99 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x75229>
  110d94:	4c 89 ee             	mov    rsi,r13
  110d97:	ff d2                	call   rdx
  110d99:	41 89 85 c0 53 01 00 	mov    DWORD PTR [r13+0x153c0],eax
  110da0:	41 c7 85 b8 53 01 00 	mov    DWORD PTR [r13+0x153b8],0x1
  110da7:	01 00 00 00 
  110dab:	31 f6                	xor    esi,esi
  110dad:	4c 89 e7             	mov    rdi,r12
  110db0:	41 8b 85 bc 53 01 00 	mov    eax,DWORD PTR [r13+0x153bc]
  110db7:	e8 84 0a 08 00       	call   191840 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cd0>
  110dbc:	45                   	rex.RB
  110dbd:	8b                   	.byte 0x8b
  110dbe:	b5 c0                	mov    ch,0xc0

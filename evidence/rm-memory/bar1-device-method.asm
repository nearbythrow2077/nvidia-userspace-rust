
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000117dd0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c260>:
  117dd0:	55                   	push   rbp
  117dd1:	48 89 e5             	mov    rbp,rsp
  117dd4:	41 56                	push   r14
  117dd6:	41 55                	push   r13
  117dd8:	41 54                	push   r12
  117dda:	49 89 f4             	mov    r12,rsi
  117ddd:	53                   	push   rbx
  117dde:	48 89 d3             	mov    rbx,rdx
  117de1:	48 83 ec 20          	sub    rsp,0x20
  117de5:	48 85 f6             	test   rsi,rsi
  117de8:	0f 84 22 01 00 00    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117dee:	48 8d 05 73 78 11 00 	lea    rax,[rip+0x117873]        # 22f668 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x193af8>
  117df5:	80 3e 01             	cmp    BYTE PTR [rsi],0x1
  117df8:	8b 00                	mov    eax,DWORD PTR [rax]
  117dfa:	0f 84 c0 01 00 00    	je     117fc0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c450>
  117e00:	8b 56 14             	mov    edx,DWORD PTR [rsi+0x14]
  117e03:	85 c0                	test   eax,eax
  117e05:	0f 84 05 01 00 00    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117e0b:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
  117e0e:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
  117e11:	85 c0                	test   eax,eax
  117e13:	0f 84 f7 00 00 00    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117e19:	44 8b 56 1c          	mov    r10d,DWORD PTR [rsi+0x1c]
  117e1d:	45 85 d2             	test   r10d,r10d
  117e20:	0f 85 ea 00 00 00    	jne    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117e26:	44 8b 4e 10          	mov    r9d,DWORD PTR [rsi+0x10]
  117e2a:	45 85 c9             	test   r9d,r9d
  117e2d:	0f 84 dd 00 00 00    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117e33:	48 83 7e 20 00       	cmp    QWORD PTR [rsi+0x20],0x0
  117e38:	0f 84 d2 00 00 00    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117e3e:	41 8b 84 24 1c 07 00 	mov    eax,DWORD PTR [r12+0x71c]
  117e45:	00 
  117e46:	85 c0                	test   eax,eax
  117e48:	0f 85 8b 00 00 00    	jne    117ed9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c369>
  117e4e:	4d 8d ac 24 20 07 00 	lea    r13,[r12+0x720]
  117e55:	00 
  117e56:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  117e5d:	00 00 00 
  117e60:	31 d2                	xor    edx,edx
  117e62:	be 01 00 00 00       	mov    esi,0x1
  117e67:	4c 89 ef             	mov    rdi,r13
  117e6a:	e8 c1 99 07 00       	call   191830 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cc0>
  117e6f:	85 c0                	test   eax,eax
  117e71:	75 ed                	jne    117e60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c2f0>
  117e73:	41 8b 84 24 1c 07 00 	mov    eax,DWORD PTR [r12+0x71c]
  117e7a:	00 
  117e7b:	85 c0                	test   eax,eax
  117e7d:	75 48                	jne    117ec7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c357>
  117e7f:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  117e86:	00 
  117e87:	b8 03 00 00 00       	mov    eax,0x3
  117e8c:	48 85 ff             	test   rdi,rdi
  117e8f:	74 22                	je     117eb3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c343>
  117e91:	48 8b 57 20          	mov    rdx,QWORD PTR [rdi+0x20]
  117e95:	48 85 d2             	test   rdx,rdx
  117e98:	74 19                	je     117eb3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c343>
  117e9a:	48 8b 8a 98 00 00 00 	mov    rcx,QWORD PTR [rdx+0x98]
  117ea1:	48 85 c9             	test   rcx,rcx
  117ea4:	74 0d                	je     117eb3 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c343>
  117ea6:	49 8d 94 24 08 07 00 	lea    rdx,[r12+0x708]
  117ead:	00 
  117eae:	4c 89 e6             	mov    rsi,r12
  117eb1:	ff d1                	call   rcx
  117eb3:	41 89 84 24 24 07 00 	mov    DWORD PTR [r12+0x724],eax
  117eba:	00 
  117ebb:	41 c7 84 24 1c 07 00 	mov    DWORD PTR [r12+0x71c],0x1
  117ec2:	00 01 00 00 00 
  117ec7:	31 f6                	xor    esi,esi
  117ec9:	4c 89 ef             	mov    rdi,r13
  117ecc:	41 8b 84 24 20 07 00 	mov    eax,DWORD PTR [r12+0x720]
  117ed3:	00 
  117ed4:	e8 67 99 07 00       	call   191840 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5cd0>
  117ed9:	4c 8d 2d 98 eb ff 00 	lea    r13,[rip+0xffeb98]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  117ee0:	41 8b 84 24 24 07 00 	mov    eax,DWORD PTR [r12+0x724]
  117ee7:	00 
  117ee8:	41 8b 55 00          	mov    edx,DWORD PTR [r13+0x0]
  117eec:	85 c0                	test   eax,eax
  117eee:	0f 84 6c 02 00 00    	je     118160 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c5f0>
  117ef4:	83 f8 0f             	cmp    eax,0xf
  117ef7:	0f 84 f3 01 00 00    	je     1180f0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c580>
  117efd:	83 fa 01             	cmp    edx,0x1
  117f00:	0f 8f 62 03 00 00    	jg     118268 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c6f8>
  117f06:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
  117f0d:	00 00 00 
  117f10:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  117f17:	00 
  117f18:	48 85 ff             	test   rdi,rdi
  117f1b:	0f 84 bf 00 00 00    	je     117fe0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c470>
  117f21:	48 8b 47 50          	mov    rax,QWORD PTR [rdi+0x50]
  117f25:	48 85 c0             	test   rax,rax
  117f28:	0f 84 b2 00 00 00    	je     117fe0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c470>
  117f2e:	48 8b 00             	mov    rax,QWORD PTR [rax]
  117f31:	48 85 c0             	test   rax,rax
  117f34:	0f 84 a6 00 00 00    	je     117fe0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c470>
  117f3a:	4c 89 e6             	mov    rsi,r12
  117f3d:	48 8d 4d dc          	lea    rcx,[rbp-0x24]
  117f41:	ba 80 20 00 00       	mov    edx,0x2080
  117f46:	ff d0                	call   rax
  117f48:	41 89 c4             	mov    r12d,eax
  117f4b:	85 c0                	test   eax,eax
  117f4d:	0f 85 8d 01 00 00    	jne    1180e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c570>
  117f53:	48 8d 05 a6 88 16 00 	lea    rax,[rip+0x1688a6]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
  117f5a:	48 8b b8 a0 5c e9 00 	mov    rdi,QWORD PTR [rax+0xe95ca0]
  117f61:	48 85 ff             	test   rdi,rdi
  117f64:	0f 84 e6 02 00 00    	je     118250 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c6e0>
  117f6a:	48 8b 57 68          	mov    rdx,QWORD PTR [rdi+0x68]
  117f6e:	48 85 d2             	test   rdx,rdx
  117f71:	0f 84 d9 02 00 00    	je     118250 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c6e0>
  117f77:	4c 8b 42 30          	mov    r8,QWORD PTR [rdx+0x30]
  117f7b:	4d 85 c0             	test   r8,r8
  117f7e:	0f 84 cc 02 00 00    	je     118250 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c6e0>
  117f84:	8b b0 8c 00 00 00    	mov    esi,DWORD PTR [rax+0x8c]
  117f8a:	8b 55 dc             	mov    edx,DWORD PTR [rbp-0x24]
  117f8d:	48 89 d9             	mov    rcx,rbx
  117f90:	41 ff d0             	call   r8
  117f93:	41 89 c4             	mov    r12d,eax
  117f96:	85 c0                	test   eax,eax
  117f98:	0f 85 9c 03 00 00    	jne    11833a <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c7ca>
  117f9e:	48 83 3b 01          	cmp    QWORD PTR [rbx],0x1
  117fa2:	45 19 e4             	sbb    r12d,r12d
  117fa5:	41 83 e4 03          	and    r12d,0x3
  117fa9:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
  117fad:	44 89 e0             	mov    eax,r12d
  117fb0:	5b                   	pop    rbx
  117fb1:	41 5c                	pop    r12
  117fb3:	41 5d                	pop    r13
  117fb5:	41 5e                	pop    r14
  117fb7:	5d                   	pop    rbp
  117fb8:	c3                   	ret
  117fb9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  117fc0:	85 c0                	test   eax,eax
  117fc2:	0f 84 48 ff ff ff    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  117fc8:	41 8b 84 24 1c 07 00 	mov    eax,DWORD PTR [r12+0x71c]
  117fcf:	00 
  117fd0:	85 c0                	test   eax,eax
  117fd2:	0f 84 76 fe ff ff    	je     117e4e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c2de>
  117fd8:	e9 fc fe ff ff       	jmp    117ed9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c369>
  117fdd:	0f 1f 00             	nop    DWORD PTR [rax]
  117fe0:	4c 8d 2d 91 ea ff 00 	lea    r13,[rip+0xffea91]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  117fe7:	41 bc 03 00 00 00    	mov    r12d,0x3
  117fed:	41 83 7d 00 01       	cmp    DWORD PTR [r13+0x0],0x1
  117ff2:	7e b5                	jle    117fa9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c439>
  117ff4:	48 8d 3d 65 ea ff 00 	lea    rdi,[rip+0xffea65]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  117ffb:	e8 c0 97 07 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  118000:	bf ba 00 00 00       	mov    edi,0xba
  118005:	31 c0                	xor    eax,eax
  118007:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  11800c:	e8 9f 76 f0 ff       	call   1f6b0 <syscall@plt>
  118011:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  118016:	41 54                	push   r12
  118018:	48 8d 0d ea 90 0b 00 	lea    rcx,[rip+0xb90ea]        # 1d1109 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x135599>
  11801f:	f3 0f 59 05 21 05 08 	mulss  xmm0,DWORD PTR [rip+0x80521]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  118026:	00 
  118027:	68 81 00 00 00       	push   0x81
  11802c:	48 89 c2             	mov    rdx,rax
  11802f:	48 8d 35 d9 dc 0c 00 	lea    rsi,[rip+0xcdcd9]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  118036:	4c 8d 0d f3 9e 0b 00 	lea    r9,[rip+0xb9ef3]        # 1d1f30 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1363c0>
  11803d:	41 b8 81 00 00 00    	mov    r8d,0x81
  118043:	b8 01 00 00 00       	mov    eax,0x1
  118048:	48 8d 3d 11 06 08 00 	lea    rdi,[rip+0x80611]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  11804f:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  118053:	e8 a8 c0 01 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  118058:	41 8b 45 00          	mov    eax,DWORD PTR [r13+0x0]
  11805c:	59                   	pop    rcx
  11805d:	5e                   	pop    rsi
  11805e:	83 e8 01             	sub    eax,0x1
  118061:	0f 8e 42 ff ff ff    	jle    117fa9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c439>
  118067:	48 8d 3d f2 e9 ff 00 	lea    rdi,[rip+0xffe9f2]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  11806e:	e8 4d 97 07 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  118073:	bf ba 00 00 00       	mov    edi,0xba
  118078:	31 c0                	xor    eax,eax
  11807a:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  11807f:	e8 2c 76 f0 ff       	call   1f6b0 <syscall@plt>
  118084:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  118089:	41 54                	push   r12
  11808b:	4c 8d 0d be 9e 0b 00 	lea    r9,[rip+0xb9ebe]        # 1d1f50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1363e0>
  118092:	f3 0f 59 05 ae 04 08 	mulss  xmm0,DWORD PTR [rip+0x804ae]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  118099:	00 
  11809a:	68 92 00 00 00       	push   0x92
  11809f:	48 89 c2             	mov    rdx,rax
  1180a2:	41 b8 92 00 00 00    	mov    r8d,0x92
  1180a8:	48 8d 0d 5a 90 0b 00 	lea    rcx,[rip+0xb905a]        # 1d1109 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x135599>
  1180af:	48 8d 35 59 dc 0c 00 	lea    rsi,[rip+0xcdc59]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  1180b6:	b8 01 00 00 00       	mov    eax,0x1
  1180bb:	48 8d 3d 9e 05 08 00 	lea    rdi,[rip+0x8059e]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
  1180c2:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  1180c6:	e8 35 c0 01 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  1180cb:	58                   	pop    rax
  1180cc:	5a                   	pop    rdx
  1180cd:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
  1180d1:	44 89 e0             	mov    eax,r12d
  1180d4:	5b                   	pop    rbx
  1180d5:	41 5c                	pop    r12
  1180d7:	41 5d                	pop    r13
  1180d9:	41 5e                	pop    r14
  1180db:	5d                   	pop    rbp
  1180dc:	c3                   	ret
  1180dd:	0f 1f 00             	nop    DWORD PTR [rax]
  1180e0:	4c 8d 2d 91 e9 ff 00 	lea    r13,[rip+0xffe991]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  1180e7:	e9 01 ff ff ff       	jmp    117fed <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c47d>
  1180ec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  1180f0:	83 fa 04             	cmp    edx,0x4
  1180f3:	0f 8e 17 fe ff ff    	jle    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  1180f9:	48 8d 3d 60 e9 ff 00 	lea    rdi,[rip+0xffe960]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  118100:	e8 bb 96 07 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  118105:	bf ba 00 00 00       	mov    edi,0xba
  11810a:	31 c0                	xor    eax,eax
  11810c:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  118111:	e8 9a 75 f0 ff       	call   1f6b0 <syscall@plt>
  118116:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  11811b:	f3 0f 59 05 25 04 08 	mulss  xmm0,DWORD PTR [rip+0x80425]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  118122:	00 
  118123:	41 b9 0a 00 00 00    	mov    r9d,0xa
  118129:	48 89 c2             	mov    rdx,rax
  11812c:	41 b8 42 00 00 00    	mov    r8d,0x42
  118132:	48 8d 0d 6f 06 08 00 	lea    rcx,[rip+0x8066f]        # 1987a8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcc38>
  118139:	b8 01 00 00 00       	mov    eax,0x1
  11813e:	48 8d 35 4c 02 08 00 	lea    rsi,[rip+0x8024c]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
  118145:	48 8d 3d dc 06 08 00 	lea    rdi,[rip+0x806dc]        # 198828 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfccb8>
  11814c:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  118150:	e8 ab bf 01 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  118155:	e9 b6 fd ff ff       	jmp    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  11815a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  118160:	83 fa 04             	cmp    edx,0x4
  118163:	0f 8f 5f 01 00 00    	jg     1182c8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c758>
  118169:	41 83 bc 24 08 07 00 	cmp    DWORD PTR [r12+0x708],0x9
  118170:	00 09 
  118172:	0f 86 98 fd ff ff    	jbe    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  118178:	41 80 3c 24 01       	cmp    BYTE PTR [r12],0x1
  11817d:	74 0c                	je     11818b <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c61b>
  11817f:	49 83 7c 24 20 00    	cmp    QWORD PTR [r12+0x20],0x0
  118185:	0f 84 85 fd ff ff    	je     117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  11818b:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  118192:	00 
  118193:	c6 45 dc 00          	mov    BYTE PTR [rbp-0x24],0x0
  118197:	48 85 ff             	test   rdi,rdi
  11819a:	74 34                	je     1181d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c660>
  11819c:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
  1181a0:	48 85 c0             	test   rax,rax
  1181a3:	74 2b                	je     1181d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c660>
  1181a5:	48 8b 80 80 00 00 00 	mov    rax,QWORD PTR [rax+0x80]
  1181ac:	48 85 c0             	test   rax,rax
  1181af:	74 1f                	je     1181d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c660>
  1181b1:	48 8d 55 dc          	lea    rdx,[rbp-0x24]
  1181b5:	4c 89 e6             	mov    rsi,r12
  1181b8:	ff d0                	call   rax
  1181ba:	80 7d dc 00          	cmp    BYTE PTR [rbp-0x24],0x0
  1181be:	0f 85 4c fd ff ff    	jne    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  1181c4:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  1181cb:	00 
  1181cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  1181d0:	c6 45 dc 00          	mov    BYTE PTR [rbp-0x24],0x0
  1181d4:	48 85 ff             	test   rdi,rdi
  1181d7:	0f 84 0a fe ff ff    	je     117fe7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c477>
  1181dd:	48 8b 47 38          	mov    rax,QWORD PTR [rdi+0x38]
  1181e1:	48 85 c0             	test   rax,rax
  1181e4:	74 2a                	je     118210 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c6a0>
  1181e6:	48 8b 80 88 00 00 00 	mov    rax,QWORD PTR [rax+0x88]
  1181ed:	48 85 c0             	test   rax,rax
  1181f0:	74 1e                	je     118210 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c6a0>
  1181f2:	48 8d 55 dc          	lea    rdx,[rbp-0x24]
  1181f6:	4c 89 e6             	mov    rsi,r12
  1181f9:	ff d0                	call   rax
  1181fb:	80 7d dc 00          	cmp    BYTE PTR [rbp-0x24],0x0
  1181ff:	0f 85 0b fd ff ff    	jne    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  118205:	49 8b bc 24 d8 56 02 	mov    rdi,QWORD PTR [r12+0x256d8]
  11820c:	00 
  11820d:	0f 1f 00             	nop    DWORD PTR [rax]
  118210:	48 85 ff             	test   rdi,rdi
  118213:	0f 84 ce fd ff ff    	je     117fe7 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c477>
  118219:	48 8b 87 20 01 00 00 	mov    rax,QWORD PTR [rdi+0x120]
  118220:	48 85 c0             	test   rax,rax
  118223:	0f 84 f8 fc ff ff    	je     117f21 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3b1>
  118229:	48 8b 40 18          	mov    rax,QWORD PTR [rax+0x18]
  11822d:	48 85 c0             	test   rax,rax
  118230:	0f 84 eb fc ff ff    	je     117f21 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3b1>
  118236:	48 89 da             	mov    rdx,rbx
  118239:	4c 89 e6             	mov    rsi,r12
  11823c:	ff d0                	call   rax
  11823e:	85 c0                	test   eax,eax
  118240:	0f 84 58 fd ff ff    	je     117f9e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c42e>
  118246:	e9 c5 fc ff ff       	jmp    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  11824b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  118250:	48 8d 05 21 e8 ff 00 	lea    rax,[rip+0xffe821]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  118257:	41 bc 03 00 00 00    	mov    r12d,0x3
  11825d:	8b 00                	mov    eax,DWORD PTR [rax]
  11825f:	e9 fa fd ff ff       	jmp    11805e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c4ee>
  118264:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  118268:	48 8d 3d f1 e7 ff 00 	lea    rdi,[rip+0xffe7f1]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  11826f:	e8 4c 95 07 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  118274:	bf ba 00 00 00       	mov    edi,0xba
  118279:	31 c0                	xor    eax,eax
  11827b:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  118280:	e8 2b 74 f0 ff       	call   1f6b0 <syscall@plt>
  118285:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  11828a:	f3 0f 59 05 b6 02 08 	mulss  xmm0,DWORD PTR [rip+0x802b6]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  118291:	00 
  118292:	41 b8 46 00 00 00    	mov    r8d,0x46
  118298:	48 89 c2             	mov    rdx,rax
  11829b:	48 8d 0d 06 05 08 00 	lea    rcx,[rip+0x80506]        # 1987a8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcc38>
  1182a2:	48 8d 35 66 da 0c 00 	lea    rsi,[rip+0xcda66]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
  1182a9:	b8 01 00 00 00       	mov    eax,0x1
  1182ae:	48 8d 3d b3 05 08 00 	lea    rdi,[rip+0x805b3]        # 198868 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfccf8>
  1182b5:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  1182b9:	e8 42 be 01 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  1182be:	e9 4d fc ff ff       	jmp    117f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c3a0>
  1182c3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  1182c8:	48 8d 3d 91 e7 ff 00 	lea    rdi,[rip+0xffe791]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
  1182cf:	45 8b b4 24 08 07 00 	mov    r14d,DWORD PTR [r12+0x708]
  1182d6:	00 
  1182d7:	e8 e4 94 07 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
  1182dc:	bf ba 00 00 00       	mov    edi,0xba
  1182e1:	31 c0                	xor    eax,eax
  1182e3:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
  1182e8:	e8 c3 73 f0 ff       	call   1f6b0 <syscall@plt>
  1182ed:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
  1182f2:	48 83 ec 08          	sub    rsp,0x8
  1182f6:	41 b8 3d 00 00 00    	mov    r8d,0x3d
  1182fc:	f3 0f 59 05 44 02 08 	mulss  xmm0,DWORD PTR [rip+0x80244]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
  118303:	00 
  118304:	41 56                	push   r14
  118306:	48 89 c2             	mov    rdx,rax
  118309:	48 8d 3d d8 04 08 00 	lea    rdi,[rip+0x804d8]        # 1987e8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcc78>
  118310:	41 b9 0a 00 00 00    	mov    r9d,0xa
  118316:	48 8d 0d 8b 04 08 00 	lea    rcx,[rip+0x8048b]        # 1987a8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcc38>
  11831d:	b8 01 00 00 00       	mov    eax,0x1
  118322:	48 8d 35 68 00 08 00 	lea    rsi,[rip+0x80068]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
  118329:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
  11832d:	e8 ce bd 01 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
  118332:	5f                   	pop    rdi
  118333:	41 58                	pop    r8
  118335:	e9 2f fe ff ff       	jmp    118169 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c5f9>
  11833a:	48 8d 05 37 e7 ff 00 	lea    rax,[rip+0xffe737]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
  118341:	8b 00                	mov    eax,DWORD PTR [rax]
  118343:	e9 16 fd ff ff       	jmp    11805e <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c4ee>
  118348:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  11834f:	00 
  118350:	55                   	push   rbp
  118351:	49 89 fa             	mov    r10,rdi
  118354:	31 c0                	xor    eax,eax
  118356:	41 b9 04 04 00 00    	mov    r9d,0x404
  11835c:	48 89 e5             	mov    rbp,rsp
  11835f:	53                   	push   rbx
  118360:	48 89 cb             	mov    rbx,rcx
  118363:	b9 80 00 00 00       	mov    ecx,0x80
  118368:	48 8d bd e0 fb ff ff 	lea    rdi,[rbp-0x420]
  11836f:	4c 8d 85 e0 fb ff ff 	lea    r8,[rbp-0x420]
  118376:	48 81 ec 20 04 00 00 	sub    rsp,0x420
  11837d:	f3 48 ab             	rep stos QWORD PTR es:[rdi],rax
  118380:	b9 03 13 80 20       	mov    ecx,0x20801303
  118385:	48 b8 02 00 00 00 34 	movabs rax,0x3400000002
  11838c:	00 00 00 
  11838f:	c7 85 ec fb ff ff 33 	mov    DWORD PTR [rbp-0x414],0x33
  118396:	00 00 00 
  118399:	48 89 85 e0 fb ff ff 	mov    QWORD PTR [rbp-0x420],rax
  1183a0:	c7 07 00 00 00 00    	mov    DWORD PTR [rdi],0x0
  1183a6:	4c 89 d7             	mov    rdi,r10
  1183a9:	6a 00                	push   0x0
  1183ab:	e8 d0 43 f8 ff       	call   9c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>
  1183b0:	5a                   	pop    rdx
  1183b1:	59                   	pop    rcx
  1183b2:	83 f8 66             	cmp    eax,0x66
  1183b5:	77 29                	ja     1183e0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c870>
  1183b7:	48 8d 35 12 97 0b 00 	lea    rsi,[rip+0xb9712]        # 1d1ad0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x135f60>
  1183be:	89 c1                	mov    ecx,eax
  1183c0:	48 63 14 8e          	movsxd rdx,DWORD PTR [rsi+rcx*4]
  1183c4:	48 01 f2             	add    rdx,rsi
  1183c7:	ff e2                	jmp    rdx
  1183c9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  1183d0:	b8 02 00 00 00       	mov    eax,0x2
  1183d5:	48 8b 5d f8          	mov    rbx,QWORD PTR [rbp-0x8]
  1183d9:	c9                   	leave
  1183da:	c3                   	ret
  1183db:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  1183e0:	b8 e7 03 00 00       	mov    eax,0x3e7
  1183e5:	eb ee                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  1183e7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  1183ee:	00 00 
  1183f0:	b8 13 00 00 00       	mov    eax,0x13
  1183f5:	eb de                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  1183f7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  1183fe:	00 00 
  118400:	b8 0a 00 00 00       	mov    eax,0xa
  118405:	eb ce                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  118407:	b8 17 00 00 00       	mov    eax,0x17
  11840c:	eb c7                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  11840e:	b8 14 00 00 00       	mov    eax,0x14
  118413:	eb c0                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  118415:	b8 1b 00 00 00       	mov    eax,0x1b
  11841a:	eb b9                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  11841c:	b8 04 00 00 00       	mov    eax,0x4
  118421:	eb b2                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  118423:	b8 11 00 00 00       	mov    eax,0x11
  118428:	eb ab                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  11842a:	8b 8d e8 fb ff ff    	mov    ecx,DWORD PTR [rbp-0x418]
  118430:	8b 95 f0 fb ff ff    	mov    edx,DWORD PTR [rbp-0x410]
  118436:	48 c1 e1 0a          	shl    rcx,0xa
  11843a:	48 c1 e2 0a          	shl    rdx,0xa
  11843e:	48 89 13             	mov    QWORD PTR [rbx],rdx
  118441:	48 29 ca             	sub    rdx,rcx
  118444:	48 89 4b 08          	mov    QWORD PTR [rbx+0x8],rcx
  118448:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
  11844c:	eb 87                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  11844e:	b8 03 00 00 00       	mov    eax,0x3
  118453:	eb 80                	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  118455:	b8 10 00 00 00       	mov    eax,0x10
  11845a:	e9 76 ff ff ff       	jmp    1183d5 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x7c865>
  11845f:	90                   	nop

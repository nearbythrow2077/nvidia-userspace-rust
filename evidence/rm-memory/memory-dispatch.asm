
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000003e5a0 <nvmlDeviceGetUUID@@Base+0x1d0>:
   3e5a0:	48 85 ff             	test   rdi,rdi
   3e5a3:	74 53                	je     3e5f8 <nvmlDeviceGetUUID@@Base+0x228>
   3e5a5:	48 85 f6             	test   rsi,rsi
   3e5a8:	74 4e                	je     3e5f8 <nvmlDeviceGetUUID@@Base+0x228>
   3e5aa:	80 3f 01             	cmp    BYTE PTR [rdi],0x1
   3e5ad:	74 1c                	je     3e5cb <nvmlDeviceGetUUID@@Base+0x1fb>
   3e5af:	48 83 7f 20 00       	cmp    QWORD PTR [rdi+0x20],0x0
   3e5b4:	74 5a                	je     3e610 <nvmlDeviceGetUUID@@Base+0x240>
   3e5b6:	8b 47 14             	mov    eax,DWORD PTR [rdi+0x14]
   3e5b9:	85 c0                	test   eax,eax
   3e5bb:	74 3b                	je     3e5f8 <nvmlDeviceGetUUID@@Base+0x228>
   3e5bd:	8b 57 1c             	mov    edx,DWORD PTR [rdi+0x1c]
   3e5c0:	85 d2                	test   edx,edx
   3e5c2:	75 34                	jne    3e5f8 <nvmlDeviceGetUUID@@Base+0x228>
   3e5c4:	8b 47 10             	mov    eax,DWORD PTR [rdi+0x10]
   3e5c7:	85 c0                	test   eax,eax
   3e5c9:	74 2d                	je     3e5f8 <nvmlDeviceGetUUID@@Base+0x228>
   3e5cb:	4c 8b 87 d8 56 02 00 	mov    r8,QWORD PTR [rdi+0x256d8]
   3e5d2:	4d 85 c0             	test   r8,r8
   3e5d5:	74 29                	je     3e600 <nvmlDeviceGetUUID@@Base+0x230>
   3e5d7:	49 8b 40 68          	mov    rax,QWORD PTR [r8+0x68]
   3e5db:	48 85 c0             	test   rax,rax
   3e5de:	74 20                	je     3e600 <nvmlDeviceGetUUID@@Base+0x230>
   3e5e0:	48 8b 00             	mov    rax,QWORD PTR [rax]
   3e5e3:	48 85 c0             	test   rax,rax
   3e5e6:	74 18                	je     3e600 <nvmlDeviceGetUUID@@Base+0x230>
   3e5e8:	48 89 f2             	mov    rdx,rsi
   3e5eb:	48 89 fe             	mov    rsi,rdi
   3e5ee:	4c 89 c7             	mov    rdi,r8
   3e5f1:	ff e0                	jmp    rax
   3e5f3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   3e5f8:	b8 02 00 00 00       	mov    eax,0x2
   3e5fd:	c3                   	ret
   3e5fe:	66 90                	xchg   ax,ax
   3e600:	b8 03 00 00 00       	mov    eax,0x3
   3e605:	c3                   	ret
   3e606:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3e60d:	00 00 00 
   3e610:	e9 cb 90 ff ff       	jmp    376e0 <nvmlInternalGetExportTable@@Base+0x16490>
   3e615:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3e61c:	00 00 00 
   3e61f:	90                   	nop

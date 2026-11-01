
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000192f10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf73a0>:
  192f10:	89 f8                	mov    eax,edi
  192f12:	55                   	push   rbp
  192f13:	48 69 c0 d3 4d 62 10 	imul   rax,rax,0x10624dd3
  192f1a:	48 89 e5             	mov    rbp,rsp
  192f1d:	41 55                	push   r13
  192f1f:	48 c1 e8 26          	shr    rax,0x26
  192f23:	41 54                	push   r12
  192f25:	4c 8d 6d d0          	lea    r13,[rbp-0x30]
  192f29:	4c 8d 65 c0          	lea    r12,[rbp-0x40]
  192f2d:	89 c2                	mov    edx,eax
  192f2f:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
  192f35:	53                   	push   rbx
  192f36:	4c 89 ee             	mov    rsi,r13
  192f39:	29 c7                	sub    edi,eax
  192f3b:	48 83 ec 28          	sub    rsp,0x28
  192f3f:	48 89 55 c0          	mov    QWORD PTR [rbp-0x40],rdx
  192f43:	69 c7 40 42 0f 00    	imul   eax,edi,0xf4240
  192f49:	4c 89 e7             	mov    rdi,r12
  192f4c:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
  192f50:	e8 bb c4 e8 ff       	call   1f410 <nanosleep@plt>
  192f55:	85 c0                	test   eax,eax
  192f57:	74 2c                	je     192f85 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf7415>
  192f59:	e8 72 c1 e8 ff       	call   1f0d0 <__errno_location@plt>
  192f5e:	48 89 c3             	mov    rbx,rax
  192f61:	eb 1d                	jmp    192f80 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf7410>
  192f63:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  192f68:	f3 0f 6f 45 d0       	movdqu xmm0,XMMWORD PTR [rbp-0x30]
  192f6d:	4c 89 ee             	mov    rsi,r13
  192f70:	4c 89 e7             	mov    rdi,r12
  192f73:	0f 11 45 c0          	movups XMMWORD PTR [rbp-0x40],xmm0
  192f77:	e8 94 c4 e8 ff       	call   1f410 <nanosleep@plt>
  192f7c:	85 c0                	test   eax,eax
  192f7e:	74 05                	je     192f85 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf7415>
  192f80:	83 3b 04             	cmp    DWORD PTR [rbx],0x4
  192f83:	74 e3                	je     192f68 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf73f8>
  192f85:	48 83 c4 28          	add    rsp,0x28
  192f89:	5b                   	pop    rbx
  192f8a:	41 5c                	pop    r12
  192f8c:	41 5d                	pop    r13
  192f8e:	5d                   	pop    rbp
  192f8f:	c3                   	ret

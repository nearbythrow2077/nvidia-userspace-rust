
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000003e800 <nvmlDeviceGetMemoryInfo_v2@@Base+0x1e0>:
   3e800:	48 85 ff             	test   rdi,rdi
   3e803:	74 4b                	je     3e850 <nvmlDeviceGetMemoryInfo_v2@@Base+0x230>
   3e805:	55                   	push   rbp
   3e806:	b8 02 00 00 00       	mov    eax,0x2
   3e80b:	48 89 e5             	mov    rbp,rsp
   3e80e:	53                   	push   rbx
   3e80f:	48 89 f3             	mov    rbx,rsi
   3e812:	48 83 ec 38          	sub    rsp,0x38
   3e816:	48 85 f6             	test   rsi,rsi
   3e819:	74 2f                	je     3e84a <nvmlDeviceGetMemoryInfo_v2@@Base+0x22a>
   3e81b:	48 8d 75 c0          	lea    rsi,[rbp-0x40]
   3e81f:	c7 45 c0 28 00 00 02 	mov    DWORD PTR [rbp-0x40],0x2000028
   3e826:	e8 75 fd ff ff       	call   3e5a0 <nvmlDeviceGetUUID@@Base+0x1d0>
   3e82b:	85 c0                	test   eax,eax
   3e82d:	75 1b                	jne    3e84a <nvmlDeviceGetMemoryInfo_v2@@Base+0x22a>
   3e82f:	48 8b 55 c8          	mov    rdx,QWORD PTR [rbp-0x38]
   3e833:	48 89 13             	mov    QWORD PTR [rbx],rdx
   3e836:	48 8b 55 d8          	mov    rdx,QWORD PTR [rbp-0x28]
   3e83a:	48 89 53 08          	mov    QWORD PTR [rbx+0x8],rdx
   3e83e:	48 8b 55 d0          	mov    rdx,QWORD PTR [rbp-0x30]
   3e842:	48 03 55 e0          	add    rdx,QWORD PTR [rbp-0x20]
   3e846:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
   3e84a:	48 8b 5d f8          	mov    rbx,QWORD PTR [rbp-0x8]
   3e84e:	c9                   	leave
   3e84f:	c3                   	ret
   3e850:	b8 02 00 00 00       	mov    eax,0x2
   3e855:	c3                   	ret
   3e856:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   3e85d:	00 00 00 

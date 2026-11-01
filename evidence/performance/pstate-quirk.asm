
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000093b60 <nvmlDeviceGetDetailedEccErrors@@Base+0x1f0>:
   93b60:	48 85 ff             	test   rdi,rdi
   93b63:	74 08                	je     93b6d <nvmlDeviceGetDetailedEccErrors@@Base+0x1fd>
   93b65:	80 3f 01             	cmp    BYTE PTR [rdi],0x1
   93b68:	74 03                	je     93b6d <nvmlDeviceGetDetailedEccErrors@@Base+0x1fd>
   93b6a:	8b 47 14             	mov    eax,DWORD PTR [rdi+0x14]
   93b6d:	48 8d 05 40 cc 1e 00 	lea    rax,[rip+0x1ecc40]        # 2807b4 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c44>
   93b74:	8b 00                	mov    eax,DWORD PTR [rax]
   93b76:	85 c0                	test   eax,eax
   93b78:	75 06                	jne    93b80 <nvmlDeviceGetDetailedEccErrors@@Base+0x210>
   93b7a:	31 c0                	xor    eax,eax
   93b7c:	c3                   	ret
   93b7d:	0f 1f 00             	nop    DWORD PTR [rax]
   93b80:	55                   	push   rbp
   93b81:	48 89 e5             	mov    rbp,rsp
   93b84:	48 83 ec 20          	sub    rsp,0x20
   93b88:	48 8d 75 fc          	lea    rsi,[rbp-0x4]
   93b8c:	e8 af ed ff ff       	call   92940 <nvmlDeviceGetHandleBySerial@@Base+0x1e0>
   93b91:	85 c0                	test   eax,eax
   93b93:	75 1c                	jne    93bb1 <nvmlDeviceGetDetailedEccErrors@@Base+0x241>
   93b95:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   93b98:	8d 50 fe             	lea    edx,[rax-0x2]
   93b9b:	b8 01 00 00 00       	mov    eax,0x1
   93ba0:	83 fa 03             	cmp    edx,0x3
   93ba3:	76 0e                	jbe    93bb3 <nvmlDeviceGetDetailedEccErrors@@Base+0x243>
   93ba5:	48 8d 05 cc 2e 08 01 	lea    rax,[rip+0x1082ecc]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   93bac:	83 38 02             	cmp    DWORD PTR [rax],0x2
   93baf:	7f 07                	jg     93bb8 <nvmlDeviceGetDetailedEccErrors@@Base+0x248>
   93bb1:	31 c0                	xor    eax,eax
   93bb3:	c9                   	leave
   93bb4:	c3                   	ret
   93bb5:	0f 1f 00             	nop    DWORD PTR [rax]
   93bb8:	48 8d 3d a1 2e 08 01 	lea    rdi,[rip+0x1082ea1]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   93bbf:	e8 fc db 0f 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   93bc4:	bf ba 00 00 00       	mov    edi,0xba
   93bc9:	31 c0                	xor    eax,eax
   93bcb:	f3 0f 11 45 ec       	movss  DWORD PTR [rbp-0x14],xmm0
   93bd0:	e8 db ba f8 ff       	call   1f6b0 <syscall@plt>
   93bd5:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [rbp-0x14]
   93bda:	f3 0f 59 05 66 49 10 	mulss  xmm0,DWORD PTR [rip+0x104966]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   93be1:	00 
   93be2:	41 b8 e1 00 00 00    	mov    r8d,0xe1
   93be8:	48 89 c2             	mov    rdx,rax
   93beb:	48 8d 0d 1e 7e 10 00 	lea    rcx,[rip+0x107e1e]        # 19ba10 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xffea0>
   93bf2:	48 8d 35 06 4b 10 00 	lea    rsi,[rip+0x104b06]        # 1986ff <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcb8f>
   93bf9:	b8 01 00 00 00       	mov    eax,0x1
   93bfe:	48 8d 3d 0b 48 10 00 	lea    rdi,[rip+0x10480b]        # 198410 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc8a0>
   93c05:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   93c09:	e8 f2 04 0a 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   93c0e:	31 c0                	xor    eax,eax
   93c10:	eb a1                	jmp    93bb3 <nvmlDeviceGetDetailedEccErrors@@Base+0x243>
   93c12:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   93c19:	00 00 00 
   93c1c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]


/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

0000000000033830 <nvmlInternalGetExportTable@@Base+0x125e0>:
   33830:	48 8d 15 79 0d 1f 00 	lea    rdx,[rip+0x1f0d79]        # 2245b0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x188a40>
   33837:	b9 01 00 00 00       	mov    ecx,0x1
   3383c:	31 c0                	xor    eax,eax
   3383e:	eb 06                	jmp    33846 <nvmlInternalGetExportTable@@Base+0x125f6>
   33840:	8b 0a                	mov    ecx,DWORD PTR [rdx]
   33842:	48 83 c2 10          	add    rdx,0x10
   33846:	39 f9                	cmp    ecx,edi
   33848:	74 16                	je     33860 <nvmlInternalGetExportTable@@Base+0x12610>
   3384a:	83 c0 01             	add    eax,0x1
   3384d:	83 f8 10             	cmp    eax,0x10
   33850:	75 ee                	jne    33840 <nvmlInternalGetExportTable@@Base+0x125f0>
   33852:	b8 20 00 00 00       	mov    eax,0x20
   33857:	c3                   	ret
   33858:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   3385f:	00 
   33860:	48 c1 e0 04          	shl    rax,0x4
   33864:	48 8d 15 35 0d 1f 00 	lea    rdx,[rip+0x1f0d35]        # 2245a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x188a30>
   3386b:	8b 44 02 04          	mov    eax,DWORD PTR [rdx+rax*1+0x4]
   3386f:	c3                   	ret


/usr/lib/x86_64-linux-gnu/libnvidia-encode.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000001c7b0 <NvEncodeAPICreateInstance@@Base-0x7df0>:
   1c7b0:	89 f8                	mov    %edi,%eax
   1c7b2:	c1 e8 18             	shr    $0x18,%eax
   1c7b5:	83 e0 0f             	and    $0xf,%eax
   1c7b8:	89 c2                	mov    %eax,%edx
   1c7ba:	89 f8                	mov    %edi,%eax
   1c7bc:	c1 e8 1c             	shr    $0x1c,%eax
   1c7bf:	83 e0 07             	and    $0x7,%eax
   1c7c2:	74 1c                	je     1c7e0 <__cxa_finalize@plt+0x185f0>
   1c7c4:	83 f8 06             	cmp    $0x6,%eax
   1c7c7:	74 17                	je     1c7e0 <__cxa_finalize@plt+0x185f0>
   1c7c9:	83 f8 05             	cmp    $0x5,%eax
   1c7cc:	77 2a                	ja     1c7f8 <__cxa_finalize@plt+0x18608>
   1c7ce:	c1 e0 04             	shl    $0x4,%eax
   1c7d1:	b9 01 00 00 00       	mov    $0x1,%ecx
   1c7d6:	eb 0f                	jmp    1c7e7 <__cxa_finalize@plt+0x185f7>
   1c7d8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
   1c7df:	00 
   1c7e0:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
   1c7e5:	31 c9                	xor    %ecx,%ecx
   1c7e7:	48 85 f6             	test   %rsi,%rsi
   1c7ea:	74 02                	je     1c7ee <__cxa_finalize@plt+0x185fe>
   1c7ec:	89 0e                	mov    %ecx,(%rsi)
   1c7ee:	09 d0                	or     %edx,%eax
   1c7f0:	c3                   	ret
   1c7f1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
   1c7f8:	c1 e7 04             	shl    $0x4,%edi
   1c7fb:	b9 01 00 00 00       	mov    $0x1,%ecx
   1c800:	89 f8                	mov    %edi,%eax
   1c802:	25 f0 ff 0f 00       	and    $0xffff0,%eax
   1c807:	eb de                	jmp    1c7e7 <__cxa_finalize@plt+0x185f7>


/usr/lib/x86_64-linux-gnu/libnvidia-encode.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000255a0 <NvEncodeAPICreateInstance@@Base+0x1000>:
   255a0:	48 85 ff             	test   %rdi,%rdi
   255a3:	74 1b                	je     255c0 <NvEncodeAPICreateInstance@@Base+0x1020>
   255a5:	53                   	push   %rbx
   255a6:	31 f6                	xor    %esi,%esi
   255a8:	48 89 fb             	mov    %rdi,%rbx
   255ab:	bf 0d 00 02 70       	mov    $0x7002000d,%edi
   255b0:	e8 fb 71 ff ff       	call   1c7b0 <__cxa_finalize@plt+0x185c0>
   255b5:	89 03                	mov    %eax,(%rbx)
   255b7:	31 c0                	xor    %eax,%eax
   255b9:	5b                   	pop    %rbx
   255ba:	c3                   	ret
   255bb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   255c0:	b8 06 00 00 00       	mov    $0x6,%eax
   255c5:	c3                   	ret

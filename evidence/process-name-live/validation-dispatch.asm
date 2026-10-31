
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000004b0f0 <nvmlEventSetFree@@Base+0x1d0>:
   4b0f0:	89 d1                	mov    %edx,%ecx
   4b0f2:	48 85 f6             	test   %rsi,%rsi
   4b0f5:	74 49                	je     4b140 <nvmlEventSetFree@@Base+0x220>
   4b0f7:	85 d2                	test   %edx,%edx
   4b0f9:	74 45                	je     4b140 <nvmlEventSetFree@@Base+0x220>
   4b0fb:	48 8d 05 fe 56 23 00 	lea    0x2356fe(%rip),%rax        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
   4b102:	4c 8b 88 a0 5c e9 00 	mov    0xe95ca0(%rax),%r9
   4b109:	4d 85 c9             	test   %r9,%r9
   4b10c:	74 22                	je     4b130 <nvmlEventSetFree@@Base+0x210>
   4b10e:	49 8b 81 c0 00 00 00 	mov    0xc0(%r9),%rax
   4b115:	48 85 c0             	test   %rax,%rax
   4b118:	74 16                	je     4b130 <nvmlEventSetFree@@Base+0x210>
   4b11a:	48 8b 40 10          	mov    0x10(%rax),%rax
   4b11e:	48 85 c0             	test   %rax,%rax
   4b121:	74 0d                	je     4b130 <nvmlEventSetFree@@Base+0x210>
   4b123:	48 89 f2             	mov    %rsi,%rdx
   4b126:	89 fe                	mov    %edi,%esi
   4b128:	4c 89 cf             	mov    %r9,%rdi
   4b12b:	ff e0                	jmp    *%rax
   4b12d:	0f 1f 00             	nopl   (%rax)
   4b130:	b8 03 00 00 00       	mov    $0x3,%eax
   4b135:	c3                   	ret
   4b136:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
   4b13d:	00 00 00 
   4b140:	b8 02 00 00 00       	mov    $0x2,%eax
   4b145:	c3                   	ret
   4b146:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
   4b14d:	00 00 00 

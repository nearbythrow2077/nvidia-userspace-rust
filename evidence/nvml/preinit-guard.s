
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

000000000001fea0 <nvmlSystemGetNVMLVersion@@Base-0xb0>:
   1fea0:	55                   	push   %rbp
   1fea1:	48 89 e5             	mov    %rsp,%rbp
   1fea4:	41 54                	push   %r12
   1fea6:	53                   	push   %rbx
   1fea7:	e8 64 33 17 00       	call   193210 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf76a0>
   1feac:	4c 8d 25 0d 09 26 00 	lea    0x26090d(%rip),%r12        # 2807c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c50>
   1feb3:	89 c3                	mov    %eax,%ebx
   1feb5:	b8 01 00 00 00       	mov    $0x1,%eax
   1feba:	49 83 7c 24 08 00    	cmpq   $0x0,0x8(%r12)
   1fec0:	74 38                	je     1fefa <socket@plt+0x23a>
   1fec2:	49 8d 7c 24 08       	lea    0x8(%r12),%rdi
   1fec7:	e8 94 36 17 00       	call   193560 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf79f0>
   1fecc:	48 8d 05 2d 09 26 00 	lea    0x26092d(%rip),%rax        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
   1fed3:	8b 90 d4 40 e9 00    	mov    0xe940d4(%rax),%edx
   1fed9:	85 d2                	test   %edx,%edx
   1fedb:	74 0e                	je     1feeb <socket@plt+0x22b>
   1fedd:	8b 80 88 00 00 00    	mov    0x88(%rax),%eax
   1fee3:	39 d8                	cmp    %ebx,%eax
   1fee5:	75 04                	jne    1feeb <socket@plt+0x22b>
   1fee7:	85 c0                	test   %eax,%eax
   1fee9:	75 15                	jne    1ff00 <socket@plt+0x240>
   1feeb:	49 8d 7c 24 08       	lea    0x8(%r12),%rdi
   1fef0:	e8 9b 36 17 00       	call   193590 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf7a20>
   1fef5:	b8 01 00 00 00       	mov    $0x1,%eax
   1fefa:	5b                   	pop    %rbx
   1fefb:	41 5c                	pop    %r12
   1fefd:	5d                   	pop    %rbp
   1fefe:	c3                   	ret
   1feff:	90                   	nop
   1ff00:	49 8d 7c 24 10       	lea    0x10(%r12),%rdi
   1ff05:	e8 46 19 17 00       	call   191850 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5ce0>
   1ff0a:	5b                   	pop    %rbx
   1ff0b:	31 c0                	xor    %eax,%eax
   1ff0d:	41 5c                	pop    %r12
   1ff0f:	5d                   	pop    %rbp
   1ff10:	c3                   	ret
   1ff11:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
   1ff18:	00 00 00 
   1ff1b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

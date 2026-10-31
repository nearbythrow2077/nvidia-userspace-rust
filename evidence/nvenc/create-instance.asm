
/usr/lib/x86_64-linux-gnu/libnvidia-encode.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000245a0 <NvEncodeAPICreateInstance@@Base>:
   245a0:	48 85 ff             	test   %rdi,%rdi
   245a3:	0f 84 6f 02 00 00    	je     24818 <NvEncodeAPICreateInstance@@Base+0x278>
   245a9:	53                   	push   %rbx
   245aa:	48 89 fb             	mov    %rdi,%rbx
   245ad:	48 83 ec 10          	sub    $0x10,%rsp
   245b1:	8b 3f                	mov    (%rdi),%edi
   245b3:	48 8d 74 24 0c       	lea    0xc(%rsp),%rsi
   245b8:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   245bf:	00 
   245c0:	e8 eb 81 ff ff       	call   1c7b0 <__cxa_finalize@plt+0x185c0>
   245c5:	48 8d 15 24 2d 02 00 	lea    0x22d24(%rip),%rdx        # 472f0 <NvEncodeAPIGetMaxSupportedVersion@@Base+0xe440>
   245cc:	89 02                	mov    %eax,(%rdx)
   245ce:	8b 54 24 0c          	mov    0xc(%rsp),%edx
   245d2:	b8 0f 00 00 00       	mov    $0xf,%eax
   245d7:	85 d2                	test   %edx,%edx
   245d9:	0f 84 2f 02 00 00    	je     2480e <NvEncodeAPICreateInstance@@Base+0x26e>
   245df:	48 8d 05 7a 29 01 00 	lea    0x1297a(%rip),%rax        # 36f60 <NvToolGetApiNames@@Base+0x40>
   245e6:	48 89 43 08          	mov    %rax,0x8(%rbx)
   245ea:	48 8d 05 3f 2a 01 00 	lea    0x12a3f(%rip),%rax        # 37030 <NvToolGetApiNames@@Base+0x110>
   245f1:	48 89 43 10          	mov    %rax,0x10(%rbx)
   245f5:	48 8d 05 e4 2a 01 00 	lea    0x12ae4(%rip),%rax        # 370e0 <NvToolGetApiNames@@Base+0x1c0>
   245fc:	48 89 43 28          	mov    %rax,0x28(%rbx)
   24600:	48 8d 05 89 2d 01 00 	lea    0x12d89(%rip),%rax        # 37390 <NvToolGetApiNames@@Base+0x470>
   24607:	48 89 43 30          	mov    %rax,0x30(%rbx)
   2460b:	48 8d 05 4e 2e 01 00 	lea    0x12e4e(%rip),%rax        # 37460 <NvToolGetApiNames@@Base+0x540>
   24612:	48 89 43 38          	mov    %rax,0x38(%rbx)
   24616:	48 8d 05 53 2f 01 00 	lea    0x12f53(%rip),%rax        # 37570 <NvToolGetApiNames@@Base+0x650>
   2461d:	48 89 43 40          	mov    %rax,0x40(%rbx)
   24621:	48 8d 05 38 30 01 00 	lea    0x13038(%rip),%rax        # 37660 <NvToolGetApiNames@@Base+0x740>
   24628:	48 89 43 48          	mov    %rax,0x48(%rbx)
   2462c:	48 8d 05 fd 30 01 00 	lea    0x130fd(%rip),%rax        # 37730 <NvToolGetApiNames@@Base+0x810>
   24633:	48 89 43 50          	mov    %rax,0x50(%rbx)
   24637:	48 8d 05 02 32 01 00 	lea    0x13202(%rip),%rax        # 37840 <NvToolGetApiNames@@Base+0x920>
   2463e:	48 89 43 58          	mov    %rax,0x58(%rbx)
   24642:	48 8d 05 07 33 01 00 	lea    0x13307(%rip),%rax        # 37950 <NvToolGetApiNames@@Base+0xa30>
   24649:	48 89 83 40 01 00 00 	mov    %rax,0x140(%rbx)
   24650:	48 8d 05 29 34 01 00 	lea    0x13429(%rip),%rax        # 37a80 <NvToolGetApiNames@@Base+0xb60>
   24657:	48 89 83 10 01 00 00 	mov    %rax,0x110(%rbx)
   2465e:	48 8d 05 cb 34 01 00 	lea    0x134cb(%rip),%rax        # 37b30 <NvToolGetApiNames@@Base+0xc10>
   24665:	48 89 43 60          	mov    %rax,0x60(%rbx)
   24669:	48 8d 05 70 35 01 00 	lea    0x13570(%rip),%rax        # 37be0 <NvToolGetApiNames@@Base+0xcc0>
   24670:	48 89 43 68          	mov    %rax,0x68(%rbx)
   24674:	48 8d 05 15 36 01 00 	lea    0x13615(%rip),%rax        # 37c90 <NvToolGetApiNames@@Base+0xd70>
   2467b:	48 89 43 70          	mov    %rax,0x70(%rbx)
   2467f:	48 8d 05 8a 37 01 00 	lea    0x1378a(%rip),%rax        # 37e10 <NvToolGetApiNames@@Base+0xef0>
   24686:	48 89 43 78          	mov    %rax,0x78(%rbx)
   2468a:	48 8d 05 2f 38 01 00 	lea    0x1382f(%rip),%rax        # 37ec0 <NvToolGetApiNames@@Base+0xfa0>
   24691:	48 89 83 80 00 00 00 	mov    %rax,0x80(%rbx)
   24698:	48 8d 05 d1 38 01 00 	lea    0x138d1(%rip),%rax        # 37f70 <NvToolGetApiNames@@Base+0x1050>
   2469f:	48 89 83 88 00 00 00 	mov    %rax,0x88(%rbx)
   246a6:	48 8d 05 73 39 01 00 	lea    0x13973(%rip),%rax        # 38020 <NvToolGetApiNames@@Base+0x1100>
   246ad:	48 89 83 90 00 00 00 	mov    %rax,0x90(%rbx)
   246b4:	48 8d 05 15 3a 01 00 	lea    0x13a15(%rip),%rax        # 380d0 <NvToolGetApiNames@@Base+0x11b0>
   246bb:	48 89 83 98 00 00 00 	mov    %rax,0x98(%rbx)
   246c2:	48 8d 05 67 3b 01 00 	lea    0x13b67(%rip),%rax        # 38230 <NvToolGetApiNames@@Base+0x1310>
   246c9:	48 89 83 a0 00 00 00 	mov    %rax,0xa0(%rbx)
   246d0:	48 8d 05 09 3c 01 00 	lea    0x13c09(%rip),%rax        # 382e0 <NvToolGetApiNames@@Base+0x13c0>
   246d7:	48 89 83 a8 00 00 00 	mov    %rax,0xa8(%rbx)
   246de:	48 8d 05 ab 3c 01 00 	lea    0x13cab(%rip),%rax        # 38390 <NvToolGetApiNames@@Base+0x1470>
   246e5:	48 89 83 b0 00 00 00 	mov    %rax,0xb0(%rbx)
   246ec:	48 8d 05 4d 3d 01 00 	lea    0x13d4d(%rip),%rax        # 38440 <NvToolGetApiNames@@Base+0x1520>
   246f3:	48 89 83 b8 00 00 00 	mov    %rax,0xb8(%rbx)
   246fa:	48 8d 05 bf 3e 01 00 	lea    0x13ebf(%rip),%rax        # 385c0 <NvToolGetApiNames@@Base+0x16a0>
   24701:	48 89 83 c0 00 00 00 	mov    %rax,0xc0(%rbx)
   24708:	48 8d 05 61 3f 01 00 	lea    0x13f61(%rip),%rax        # 38670 <NvToolGetApiNames@@Base+0x1750>
   2470f:	48 89 83 c8 00 00 00 	mov    %rax,0xc8(%rbx)
   24716:	48 8d 05 63 41 01 00 	lea    0x14163(%rip),%rax        # 38880 <NvToolGetApiNames@@Base+0x1960>
   2471d:	48 89 83 e0 00 00 00 	mov    %rax,0xe0(%rbx)
   24724:	48 8d 05 f5 3f 01 00 	lea    0x13ff5(%rip),%rax        # 38720 <NvToolGetApiNames@@Base+0x1800>
   2472b:	48 89 83 d0 00 00 00 	mov    %rax,0xd0(%rbx)
   24732:	48 8d 05 97 40 01 00 	lea    0x14097(%rip),%rax        # 387d0 <NvToolGetApiNames@@Base+0x18b0>
   24739:	48 89 83 d8 00 00 00 	mov    %rax,0xd8(%rbx)
   24740:	48 8d 05 69 2a 01 00 	lea    0x12a69(%rip),%rax        # 371b0 <NvToolGetApiNames@@Base+0x290>
   24747:	48 89 43 18          	mov    %rax,0x18(%rbx)
   2474b:	48 8d 05 2e 2b 01 00 	lea    0x12b2e(%rip),%rax        # 37280 <NvToolGetApiNames@@Base+0x360>
   24752:	48 89 43 20          	mov    %rax,0x20(%rbx)
   24756:	48 8d 05 d3 41 01 00 	lea    0x141d3(%rip),%rax        # 38930 <NvToolGetApiNames@@Base+0x1a10>
   2475d:	48 89 83 e8 00 00 00 	mov    %rax,0xe8(%rbx)
   24764:	48 8d 05 75 42 01 00 	lea    0x14275(%rip),%rax        # 389e0 <NvToolGetApiNames@@Base+0x1ac0>
   2476b:	48 89 83 f0 00 00 00 	mov    %rax,0xf0(%rbx)
   24772:	48 8d 05 17 43 01 00 	lea    0x14317(%rip),%rax        # 38a90 <NvToolGetApiNames@@Base+0x1b70>
   24779:	48 89 83 f8 00 00 00 	mov    %rax,0xf8(%rbx)
   24780:	48 8d 05 b9 43 01 00 	lea    0x143b9(%rip),%rax        # 38b40 <NvToolGetApiNames@@Base+0x1c20>
   24787:	48 89 83 00 01 00 00 	mov    %rax,0x100(%rbx)
   2478e:	48 8d 05 5b 44 01 00 	lea    0x1445b(%rip),%rax        # 38bf0 <NvToolGetApiNames@@Base+0x1cd0>
   24795:	48 89 83 08 01 00 00 	mov    %rax,0x108(%rbx)
   2479c:	48 8d 05 fd 44 01 00 	lea    0x144fd(%rip),%rax        # 38ca0 <NvToolGetApiNames@@Base+0x1d80>
   247a3:	48 89 83 18 01 00 00 	mov    %rax,0x118(%rbx)
   247aa:	48 8d 05 9f 45 01 00 	lea    0x1459f(%rip),%rax        # 38d50 <NvToolGetApiNames@@Base+0x1e30>
   247b1:	48 89 83 20 01 00 00 	mov    %rax,0x120(%rbx)
   247b8:	48 8d 05 41 46 01 00 	lea    0x14641(%rip),%rax        # 38e00 <NvToolGetApiNames@@Base+0x1ee0>
   247bf:	48 89 83 28 01 00 00 	mov    %rax,0x128(%rbx)
   247c6:	48 8d 05 93 47 01 00 	lea    0x14793(%rip),%rax        # 38f60 <NvEncodeAPIGetMaxSupportedVersion@@Base+0xb0>
   247cd:	48 89 83 30 01 00 00 	mov    %rax,0x130(%rbx)
   247d4:	48 8d 05 65 35 01 00 	lea    0x13565(%rip),%rax        # 37d40 <NvToolGetApiNames@@Base+0xe20>
   247db:	48 89 83 38 01 00 00 	mov    %rax,0x138(%rbx)
   247e2:	48 8d 05 07 3d 01 00 	lea    0x13d07(%rip),%rax        # 384f0 <NvToolGetApiNames@@Base+0x15d0>
   247e9:	48 89 83 48 01 00 00 	mov    %rax,0x148(%rbx)
   247f0:	48 8d 05 89 39 01 00 	lea    0x13989(%rip),%rax        # 38180 <NvToolGetApiNames@@Base+0x1260>
   247f7:	48 89 83 50 01 00 00 	mov    %rax,0x150(%rbx)
   247fe:	48 8d 05 0b 48 01 00 	lea    0x1480b(%rip),%rax        # 39010 <NvEncodeAPIGetMaxSupportedVersion@@Base+0x160>
   24805:	48 89 83 58 01 00 00 	mov    %rax,0x158(%rbx)
   2480c:	31 c0                	xor    %eax,%eax
   2480e:	48 83 c4 10          	add    $0x10,%rsp
   24812:	5b                   	pop    %rbx
   24813:	c3                   	ret
   24814:	0f 1f 40 00          	nopl   0x0(%rax)
   24818:	b8 06 00 00 00       	mov    $0x6,%eax
   2481d:	c3                   	ret

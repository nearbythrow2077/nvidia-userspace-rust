
/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02:     file format elf64-x86-64


Disassembly of section .text:

00000000000b3070 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17500>:
   b3070:	55                   	push   rbp
   b3071:	b9 b3 00 00 00       	mov    ecx,0xb3
   b3076:	31 c0                	xor    eax,eax
   b3078:	48 89 e5             	mov    rbp,rsp
   b307b:	41 56                	push   r14
   b307d:	41 55                	push   r13
   b307f:	4c 8d b5 40 fa ff ff 	lea    r14,[rbp-0x5c0]
   b3086:	49 89 fd             	mov    r13,rdi
   b3089:	41 54                	push   r12
   b308b:	4c 89 f7             	mov    rdi,r14
   b308e:	53                   	push   rbx
   b308f:	48 89 d3             	mov    rbx,rdx
   b3092:	48 81 ec c0 05 00 00 	sub    rsp,0x5c0
   b3099:	f3 48 ab             	rep stos QWORD PTR es:[rdi],rax
   b309c:	48 85 f6             	test   rsi,rsi
   b309f:	74 08                	je     b30a9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17539>
   b30a1:	80 3e 01             	cmp    BYTE PTR [rsi],0x1
   b30a4:	74 03                	je     b30a9 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17539>
   b30a6:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
   b30a9:	48 8b be d8 56 02 00 	mov    rdi,QWORD PTR [rsi+0x256d8]
   b30b0:	48 85 ff             	test   rdi,rdi
   b30b3:	0f 84 d7 00 00 00    	je     b3190 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17620>
   b30b9:	48 8b 47 50          	mov    rax,QWORD PTR [rdi+0x50]
   b30bd:	48 85 c0             	test   rax,rax
   b30c0:	0f 84 ca 00 00 00    	je     b3190 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17620>
   b30c6:	48 8b 00             	mov    rax,QWORD PTR [rax]
   b30c9:	48 85 c0             	test   rax,rax
   b30cc:	0f 84 be 00 00 00    	je     b3190 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17620>
   b30d2:	48 8d 8d 3c fa ff ff 	lea    rcx,[rbp-0x5c4]
   b30d9:	ba 80 20 00 00       	mov    edx,0x2080
   b30de:	ff d0                	call   rax
   b30e0:	41 89 c4             	mov    r12d,eax
   b30e3:	85 c0                	test   eax,eax
   b30e5:	0f 85 ab 00 00 00    	jne    b3196 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17626>
   b30eb:	48 83 ec 08          	sub    rsp,0x8
   b30ef:	f3 0f 6f 0b          	movdqu xmm1,XMMWORD PTR [rbx]
   b30f3:	f3 0f 6f 53 10       	movdqu xmm2,XMMWORD PTR [rbx+0x10]
   b30f8:	4d 89 f0             	mov    r8,r14
   b30fb:	8b 95 3c fa ff ff    	mov    edx,DWORD PTR [rbp-0x5c4]
   b3101:	b9 13 05 80 20       	mov    ecx,0x20800513
   b3106:	41 b9 98 05 00 00    	mov    r9d,0x598
   b310c:	4c 89 ef             	mov    rdi,r13
   b310f:	48 b8 2c 00 00 00 03 	movabs rax,0x30000002c
   b3116:	00 00 00 
   b3119:	0f 11 8d 58 fa ff ff 	movups XMMWORD PTR [rbp-0x5a8],xmm1
   b3120:	48 89 85 48 fa ff ff 	mov    QWORD PTR [rbp-0x5b8],rax
   b3127:	48 8b 43 20          	mov    rax,QWORD PTR [rbx+0x20]
   b312b:	48 c7 85 40 fa ff ff 	mov    QWORD PTR [rbp-0x5c0],0x1
   b3132:	01 00 00 00 
   b3136:	48 89 85 78 fa ff ff 	mov    QWORD PTR [rbp-0x588],rax
   b313d:	8b 43 28             	mov    eax,DWORD PTR [rbx+0x28]
   b3140:	c7 85 54 fa ff ff 01 	mov    DWORD PTR [rbp-0x5ac],0x1
   b3147:	00 00 00 
   b314a:	89 85 80 fa ff ff    	mov    DWORD PTR [rbp-0x580],eax
   b3150:	48 8d 05 a9 d6 1c 00 	lea    rax,[rip+0x1cd6a9]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
   b3157:	0f 11 95 68 fa ff ff 	movups XMMWORD PTR [rbp-0x598],xmm2
   b315e:	8b b0 8c 00 00 00    	mov    esi,DWORD PTR [rax+0x8c]
   b3164:	6a 00                	push   0x0
   b3166:	e8 15 96 fe ff       	call   9c780 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xc10>
   b316b:	5a                   	pop    rdx
   b316c:	59                   	pop    rcx
   b316d:	41 89 c4             	mov    r12d,eax
   b3170:	83 f8 66             	cmp    eax,0x66
   b3173:	0f 87 bf 00 00 00    	ja     b3238 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x176c8>
   b3179:	48 8d 0d 20 02 10 00 	lea    rcx,[rip+0x100220]        # 1b33a0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x117830>
   b3180:	89 c2                	mov    edx,eax
   b3182:	48 63 04 91          	movsxd rax,DWORD PTR [rcx+rdx*4]
   b3186:	48 01 c8             	add    rax,rcx
   b3189:	ff e0                	jmp    rax
   b318b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   b3190:	41 bc 03 00 00 00    	mov    r12d,0x3
   b3196:	48 8d 05 db 38 06 01 	lea    rax,[rip+0x10638db]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b319d:	83 38 01             	cmp    DWORD PTR [rax],0x1
   b31a0:	7f 16                	jg     b31b8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17648>
   b31a2:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
   b31a6:	44 89 e0             	mov    eax,r12d
   b31a9:	5b                   	pop    rbx
   b31aa:	41 5c                	pop    r12
   b31ac:	41 5d                	pop    r13
   b31ae:	41 5e                	pop    r14
   b31b0:	5d                   	pop    rbp
   b31b1:	c3                   	ret
   b31b2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   b31b8:	48 8d 3d a1 38 06 01 	lea    rdi,[rip+0x10638a1]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b31bf:	e8 fc e5 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b31c4:	bf ba 00 00 00       	mov    edi,0xba
   b31c9:	31 c0                	xor    eax,eax
   b31cb:	f3 0f 11 85 2c fa ff 	movss  DWORD PTR [rbp-0x5d4],xmm0
   b31d2:	ff 
   b31d3:	e8 d8 c4 f6 ff       	call   1f6b0 <syscall@plt>
   b31d8:	f3 0f 10 85 2c fa ff 	movss  xmm0,DWORD PTR [rbp-0x5d4]
   b31df:	ff 
   b31e0:	41 54                	push   r12
   b31e2:	48 8d 35 26 2b 13 00 	lea    rsi,[rip+0x132b26]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b31e9:	f3 0f 59 05 57 53 0e 	mulss  xmm0,DWORD PTR [rip+0xe5357]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b31f0:	00 
   b31f1:	6a 28                	push   0x28
   b31f3:	48 89 c2             	mov    rdx,rax
   b31f6:	48 8d 3d 63 54 0e 00 	lea    rdi,[rip+0xe5463]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   b31fd:	4c 8d 0d dc 18 10 00 	lea    r9,[rip+0x1018dc]        # 1b4ae0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x118f70>
   b3204:	41 b8 28 00 00 00    	mov    r8d,0x28
   b320a:	b8 01 00 00 00       	mov    eax,0x1
   b320f:	48 8d 0d 90 f7 0f 00 	lea    rcx,[rip+0xff790]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b3216:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b321a:	e8 e1 0e 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b321f:	5e                   	pop    rsi
   b3220:	5f                   	pop    rdi
   b3221:	48 8d 65 e0          	lea    rsp,[rbp-0x20]
   b3225:	44 89 e0             	mov    eax,r12d
   b3228:	5b                   	pop    rbx
   b3229:	41 5c                	pop    r12
   b322b:	41 5d                	pop    r13
   b322d:	41 5e                	pop    r14
   b322f:	5d                   	pop    rbp
   b3230:	c3                   	ret
   b3231:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   b3238:	41 bc e7 03 00 00    	mov    r12d,0x3e7
   b323e:	e9 5f ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b3243:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   b3248:	41 bc 02 00 00 00    	mov    r12d,0x2
   b324e:	e9 4f ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b3253:	41 bc 13 00 00 00    	mov    r12d,0x13
   b3259:	e9 44 ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b325e:	41 bc 0a 00 00 00    	mov    r12d,0xa
   b3264:	e9 39 ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b3269:	41 bc 17 00 00 00    	mov    r12d,0x17
   b326f:	e9 2e ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b3274:	41 bc 14 00 00 00    	mov    r12d,0x14
   b327a:	e9 23 ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b327f:	41 bc 1b 00 00 00    	mov    r12d,0x1b
   b3285:	e9 18 ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b328a:	41 bc 04 00 00 00    	mov    r12d,0x4
   b3290:	e9 0d ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b3295:	41 bc 11 00 00 00    	mov    r12d,0x11
   b329b:	e9 02 ff ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b32a0:	48 8b 85 78 fa ff ff 	mov    rax,QWORD PTR [rbp-0x588]
   b32a7:	f3 0f 6f 9d 58 fa ff 	movdqu xmm3,XMMWORD PTR [rbp-0x5a8]
   b32ae:	ff 
   b32af:	f3 0f 6f a5 68 fa ff 	movdqu xmm4,XMMWORD PTR [rbp-0x598]
   b32b6:	ff 
   b32b7:	48 89 43 20          	mov    QWORD PTR [rbx+0x20],rax
   b32bb:	8b 85 80 fa ff ff    	mov    eax,DWORD PTR [rbp-0x580]
   b32c1:	0f 11 1b             	movups XMMWORD PTR [rbx],xmm3
   b32c4:	44 8b 73 04          	mov    r14d,DWORD PTR [rbx+0x4]
   b32c8:	89 43 28             	mov    DWORD PTR [rbx+0x28],eax
   b32cb:	0f 11 63 10          	movups XMMWORD PTR [rbx+0x10],xmm4
   b32cf:	45 85 f6             	test   r14d,r14d
   b32d2:	74 3b                	je     b330f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1779f>
   b32d4:	44 8b 2b             	mov    r13d,DWORD PTR [rbx]
   b32d7:	45 89 ec             	mov    r12d,r13d
   b32da:	45 85 ed             	test   r13d,r13d
   b32dd:	0f 84 bf fe ff ff    	je     b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b32e3:	48 8d 05 8e 37 06 01 	lea    rax,[rip+0x106378e]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b32ea:	83 38 04             	cmp    DWORD PTR [rax],0x4
   b32ed:	7f 33                	jg     b3322 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x177b2>
   b32ef:	41 83 fc 56          	cmp    r12d,0x56
   b32f3:	0f 85 3f ff ff ff    	jne    b3238 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x176c8>
   b32f9:	41 bc 03 00 00 00    	mov    r12d,0x3
   b32ff:	e9 9e fe ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b3304:	41 bc 10 00 00 00    	mov    r12d,0x10
   b330a:	e9 93 fe ff ff       	jmp    b31a2 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17632>
   b330f:	48 8d 05 62 37 06 01 	lea    rax,[rip+0x1063762]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b3316:	83 38 04             	cmp    DWORD PTR [rax],0x4
   b3319:	0f 8e 19 ff ff ff    	jle    b3238 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x176c8>
   b331f:	44 8b 2b             	mov    r13d,DWORD PTR [rbx]
   b3322:	48 8d 3d 37 37 06 01 	lea    rdi,[rip+0x1063737]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b3329:	44 8b 63 08          	mov    r12d,DWORD PTR [rbx+0x8]
   b332d:	e8 8e e4 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b3332:	bf ba 00 00 00       	mov    edi,0xba
   b3337:	31 c0                	xor    eax,eax
   b3339:	f3 0f 11 85 2c fa ff 	movss  DWORD PTR [rbp-0x5d4],xmm0
   b3340:	ff 
   b3341:	e8 6a c3 f6 ff       	call   1f6b0 <syscall@plt>
   b3346:	f3 0f 10 85 2c fa ff 	movss  xmm0,DWORD PTR [rbp-0x5d4]
   b334d:	ff 
   b334e:	48 83 ec 08          	sub    rsp,0x8
   b3352:	45 31 c9             	xor    r9d,r9d
   b3355:	f3 0f 59 05 eb 51 0e 	mulss  xmm0,DWORD PTR [rip+0xe51eb]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b335c:	00 
   b335d:	41 55                	push   r13
   b335f:	48 89 c2             	mov    rdx,rax
   b3362:	41 b8 48 00 00 00    	mov    r8d,0x48
   b3368:	41 56                	push   r14
   b336a:	48 8d 0d 35 f6 0f 00 	lea    rcx,[rip+0xff635]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b3371:	48 8d 35 19 50 0e 00 	lea    rsi,[rip+0xe5019]        # 198391 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc821>
   b3378:	b8 01 00 00 00       	mov    eax,0x1
   b337d:	41 54                	push   r12
   b337f:	48 8d 3d ea ff 0f 00 	lea    rdi,[rip+0xfffea]        # 1b3370 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x117800>
   b3386:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b338a:	e8 71 0d 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b338f:	8b 43 04             	mov    eax,DWORD PTR [rbx+0x4]
   b3392:	48 83 c4 20          	add    rsp,0x20
   b3396:	85 c0                	test   eax,eax
   b3398:	0f 84 9a fe ff ff    	je     b3238 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x176c8>
   b339e:	44 8b 23             	mov    r12d,DWORD PTR [rbx]
   b33a1:	e9 49 ff ff ff       	jmp    b32ef <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1777f>
   b33a6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   b33ad:	00 00 00 
   b33b0:	55                   	push   rbp
   b33b1:	48 89 e5             	mov    rbp,rsp
   b33b4:	41 55                	push   r13
   b33b6:	49 89 fd             	mov    r13,rdi
   b33b9:	41 54                	push   r12
   b33bb:	53                   	push   rbx
   b33bc:	48 89 d3             	mov    rbx,rdx
   b33bf:	48 83 ec 28          	sub    rsp,0x28
   b33c3:	48 85 f6             	test   rsi,rsi
   b33c6:	74 08                	je     b33d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17860>
   b33c8:	80 3e 01             	cmp    BYTE PTR [rsi],0x1
   b33cb:	74 03                	je     b33d0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17860>
   b33cd:	8b 46 14             	mov    eax,DWORD PTR [rsi+0x14]
   b33d0:	48 8b be d8 56 02 00 	mov    rdi,QWORD PTR [rsi+0x256d8]
   b33d7:	48 85 ff             	test   rdi,rdi
   b33da:	0f 84 28 01 00 00    	je     b3508 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17998>
   b33e0:	48 8b 47 50          	mov    rax,QWORD PTR [rdi+0x50]
   b33e4:	48 85 c0             	test   rax,rax
   b33e7:	0f 84 1b 01 00 00    	je     b3508 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17998>
   b33ed:	48 8b 00             	mov    rax,QWORD PTR [rax]
   b33f0:	48 85 c0             	test   rax,rax
   b33f3:	0f 84 0f 01 00 00    	je     b3508 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17998>
   b33f9:	48 8d 4d dc          	lea    rcx,[rbp-0x24]
   b33fd:	ba 80 20 00 00       	mov    edx,0x2080
   b3402:	ff d0                	call   rax
   b3404:	41 89 c4             	mov    r12d,eax
   b3407:	85 c0                	test   eax,eax
   b3409:	0f 84 99 00 00 00    	je     b34a8 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x17938>
   b340f:	48 8d 05 62 36 06 01 	lea    rax,[rip+0x1063662]        # 1116a78 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107af08>
   b3416:	83 38 01             	cmp    DWORD PTR [rax],0x1
   b3419:	7f 15                	jg     b3430 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x178c0>
   b341b:	48 8d 65 e8          	lea    rsp,[rbp-0x18]
   b341f:	44 89 e0             	mov    eax,r12d
   b3422:	5b                   	pop    rbx
   b3423:	41 5c                	pop    r12
   b3425:	41 5d                	pop    r13
   b3427:	5d                   	pop    rbp
   b3428:	c3                   	ret
   b3429:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   b3430:	48 8d 3d 29 36 06 01 	lea    rdi,[rip+0x1063629]        # 1116a60 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x107aef0>
   b3437:	e8 84 e3 0d 00       	call   1917c0 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xf5c50>
   b343c:	bf ba 00 00 00       	mov    edi,0xba
   b3441:	31 c0                	xor    eax,eax
   b3443:	f3 0f 11 45 cc       	movss  DWORD PTR [rbp-0x34],xmm0
   b3448:	e8 63 c2 f6 ff       	call   1f6b0 <syscall@plt>
   b344d:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [rbp-0x34]
   b3452:	41 54                	push   r12
   b3454:	48 8d 35 b4 28 13 00 	lea    rsi,[rip+0x1328b4]        # 1e5d0f <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x14a19f>
   b345b:	f3 0f 59 05 e5 50 0e 	mulss  xmm0,DWORD PTR [rip+0xe50e5]        # 198548 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfc9d8>
   b3462:	00 
   b3463:	68 a1 05 00 00       	push   0x5a1
   b3468:	48 89 c2             	mov    rdx,rax
   b346b:	48 8d 3d ee 51 0e 00 	lea    rdi,[rip+0xe51ee]        # 198660 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0xfcaf0>
   b3472:	4c 8d 0d d7 17 10 00 	lea    r9,[rip+0x1017d7]        # 1b4c50 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1190e0>
   b3479:	41 b8 a1 05 00 00    	mov    r8d,0x5a1
   b347f:	b8 01 00 00 00       	mov    eax,0x1
   b3484:	48 8d 0d 1b f5 0f 00 	lea    rcx,[rip+0xff51b]        # 1b29a6 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x116e36>
   b348b:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   b348f:	e8 6c 0c 08 00       	call   134100 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x98590>
   b3494:	5e                   	pop    rsi
   b3495:	5f                   	pop    rdi
   b3496:	48 8d 65 e8          	lea    rsp,[rbp-0x18]
   b349a:	44 89 e0             	mov    eax,r12d
   b349d:	5b                   	pop    rbx
   b349e:	41 5c                	pop    r12
   b34a0:	41 5d                	pop    r13
   b34a2:	5d                   	pop    rbp
   b34a3:	c3                   	ret
   b34a4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   b34a8:	48 8d 05 51 d3 1c 00 	lea    rax,[rip+0x1cd351]        # 280800 <nvmlDeviceGetUnrepairableMemoryFlag_v1@@Base+0x1e4c90>
   b34af:	8b 55 dc             	mov    edx,DWORD PTR [rbp-0x24]
   b34b2:	49 89 d8             	mov    r8,rbx
   b34b5:	4c 89 ef             	mov    rdi,r13
   b34b8:	48 83 ec 08          	sub    rsp,0x8
   b34bc:	b9 2f 85 80 20       	mov    ecx,0x2080852f
   b34c1:	41 b9 4c 03 00 00    	mov    r9d,0x34c
   b34c7:	41 bc e7 03 00 00    	mov    r12d,0x3e7
   b34cd:	8b                   	.byte 0x8b
   b34ce:	b0 8c                	mov    al,0x8c

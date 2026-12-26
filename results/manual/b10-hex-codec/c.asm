hex_c:
(__TEXT,__text) section
_main:
100000460:	ff 43 01 d1	sub	sp, sp, #0x50
100000464:	e9 23 01 6d	stp	d9, d8, [sp, #0x10]
100000468:	f6 57 02 a9	stp	x22, x21, [sp, #0x20]
10000046c:	f4 4f 03 a9	stp	x20, x19, [sp, #0x30]
100000470:	fd 7b 04 a9	stp	x29, x30, [sp, #0x40]
100000474:	fd 03 01 91	add	x29, sp, #0x40
100000478:	20 47 80 52	mov	w0, #0x239
10000047c:	c2 00 00 94	bl	0x100000784 ; symbol stub for: _malloc
100000480:	f3 03 00 aa	mov	x19, x0
100000484:	08 00 00 90	adrp	x8, 0 ; 0x100000000
100000488:	08 71 1e 91	add	x8, x8, #0x79c ; literal pool for: "The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP"
10000048c:	00 05 41 ad	ldp	q0, q1, [x8, #0x20]
100000490:	00 04 01 ad	stp	q0, q1, [x0, #0x20]
100000494:	09 f1 43 f8	ldur	x9, [x8, #0x3f]
100000498:	09 f0 03 f8	stur	x9, [x0, #0x3f]
10000049c:	03 09 40 ad	ldp	q3, q2, [x8]
1000004a0:	03 08 00 ad	stp	q3, q2, [x0]
1000004a4:	02 70 85 3c	stur	q2, [x0, #0x57]
1000004a8:	00 70 86 3c	stur	q0, [x0, #0x67]
1000004ac:	01 70 87 3c	stur	q1, [x0, #0x77]
1000004b0:	09 60 08 f8	stur	x9, [x0, #0x86]
1000004b4:	03 70 84 3c	stur	q3, [x0, #0x47]
1000004b8:	00 e0 8a 3c	stur	q0, [x0, #0xae]
1000004bc:	02 e0 89 3c	stur	q2, [x0, #0x9e]
1000004c0:	01 e0 8b 3c	stur	q1, [x0, #0xbe]
1000004c4:	03 e0 88 3c	stur	q3, [x0, #0x8e]
1000004c8:	09 d0 0c f8	stur	x9, [x0, #0xcd]
1000004cc:	08 54 03 91	add	x8, x0, #0xd5
1000004d0:	02 50 8e 3c	stur	q2, [x0, #0xe5]
1000004d4:	00 50 8f 3c	stur	q0, [x0, #0xf5]
1000004d8:	01 0d 80 3d	str	q1, [x8, #0x30]
1000004dc:	09 f1 03 f8	stur	x9, [x8, #0x3f]
1000004e0:	03 50 8d 3c	stur	q3, [x0, #0xd5]
1000004e4:	08 70 04 91	add	x8, x0, #0x11c
1000004e8:	00 05 01 ad	stp	q0, q1, [x8, #0x20]
1000004ec:	09 f1 03 f8	stur	x9, [x8, #0x3f]
1000004f0:	03 09 00 ad	stp	q3, q2, [x8]
1000004f4:	08 8c 05 91	add	x8, x0, #0x163
1000004f8:	09 f1 03 f8	stur	x9, [x8, #0x3f]
1000004fc:	00 05 01 ad	stp	q0, q1, [x8, #0x20]
100000500:	03 09 00 ad	stp	q3, q2, [x8]
100000504:	08 a8 06 91	add	x8, x0, #0x1aa
100000508:	09 f1 03 f8	stur	x9, [x8, #0x3f]
10000050c:	00 05 01 ad	stp	q0, q1, [x8, #0x20]
100000510:	03 09 00 ad	stp	q3, q2, [x8]
100000514:	08 c4 07 91	add	x8, x0, #0x1f1
100000518:	09 18 01 f9	str	x9, [x0, #0x230]
10000051c:	00 05 01 ad	stp	q0, q1, [x8, #0x20]
100000520:	03 09 00 ad	stp	q3, q2, [x8]
100000524:	1f e0 08 39	strb	wzr, [x0, #0x238]
100000528:	20 8e 80 52	mov	w0, #0x471
10000052c:	96 00 00 94	bl	0x100000784 ; symbol stub for: _malloc
100000530:	f4 03 00 aa	mov	x20, x0
100000534:	16 0c 00 91	add	x22, x0, #0x3
100000538:	20 47 80 52	mov	w0, #0x239
10000053c:	92 00 00 94	bl	0x100000784 ; symbol stub for: _malloc
100000540:	f5 03 00 aa	mov	x21, x0
100000544:	08 00 80 d2	mov	x8, #0x0
100000548:	09 00 80 52	mov	w9, #0x0
10000054c:	00 e6 06 4f	movi.16b	v0, #0xd0
100000550:	41 e5 00 4f	movi.16b	v1, #0xa
100000554:	e2 e7 04 4f	movi.16b	v2, #0x9f
100000558:	c3 e4 00 4f	movi.16b	v3, #0x6
10000055c:	8a 82 11 91	add	x10, x20, #0x460
100000560:	e4 e7 05 4f	movi.16b	v4, #0xbf
100000564:	25 e5 00 4f	movi.16b	v5, #0x9
100000568:	0b 00 00 90	adrp	x11, 0 ; 0x100000000
10000056c:	6b 91 1f 91	add	x11, x11, #0x7e4 ; literal pool for: "0123456789abcdef"
100000570:	e6 e5 00 4f	movi.16b	v6, #0xf
100000574:	27 e5 06 4f	movi.16b	v7, #0xc9
100000578:	30 e5 05 4f	movi.16b	v16, #0xa9
10000057c:	11 e6 06 0f	movi.8b	v17, #0xd0
100000580:	52 e5 00 0f	movi.8b	v18, #0xa
100000584:	f3 e7 04 0f	movi.8b	v19, #0x9f
100000588:	d4 e4 00 0f	movi.8b	v20, #0x6
10000058c:	f5 e7 05 0f	movi.8b	v21, #0xbf
100000590:	36 e5 00 0f	movi.8b	v22, #0x9
100000594:	f7 e5 00 0f	movi.8b	v23, #0xf
100000598:	38 e5 06 0f	movi.8b	v24, #0xc9
10000059c:	0c 35 8c 52	mov	w12, #0x61a8
1000005a0:	39 e5 05 0f	movi.8b	v25, #0xa9
1000005a4:	04 00 00 14	b	0x1000005b4
1000005a8:	29 05 00 11	add	w9, w9, #0x1
1000005ac:	3f 01 0c 6b	cmp	w9, w12
1000005b0:	20 0c 00 54	b.eq	0x100000734
1000005b4:	0d 00 80 d2	mov	x13, #0x0
1000005b8:	ee 03 16 aa	mov	x14, x22
1000005bc:	6f 02 0d 8b	add	x15, x19, x13
1000005c0:	f0 01 40 39	ldrb	w16, [x15]
1000005c4:	ef 05 40 39	ldrb	w15, [x15, #0x1]
1000005c8:	11 fe 44 d3	lsr	x17, x16, #4
1000005cc:	e0 fd 44 d3	lsr	x0, x15, #4
1000005d0:	71 69 71 38	ldrb	w17, [x11, x17]
1000005d4:	60 69 60 38	ldrb	w0, [x11, x0]
1000005d8:	d1 d1 1f 38	sturb	w17, [x14, #-0x3]
1000005dc:	10 0e 40 92	and	x16, x16, #0xf
1000005e0:	ef 0d 40 92	and	x15, x15, #0xf
1000005e4:	70 69 70 38	ldrb	w16, [x11, x16]
1000005e8:	6f 69 6f 38	ldrb	w15, [x11, x15]
1000005ec:	c0 f1 1f 38	sturb	w0, [x14, #-0x1]
1000005f0:	d0 e1 1f 38	sturb	w16, [x14, #-0x2]
1000005f4:	cf 45 00 38	strb	w15, [x14], #0x4
1000005f8:	ad 09 00 91	add	x13, x13, #0x2
1000005fc:	bf e1 08 f1	cmp	x13, #0x238
100000600:	e1 fd ff 54	b.ne	0x1000005bc
100000604:	0d 00 80 d2	mov	x13, #0x0
100000608:	9f c2 11 39	strb	wzr, [x20, #0x470]
10000060c:	ee 03 14 aa	mov	x14, x20
100000610:	da 81 df 4c	ld2.16b	{ v26, v27 }, [x14], #32
100000614:	5c 87 20 4e	add.16b	v28, v26, v0
100000618:	9d 3f 21 6e	cmhs.16b	v29, v28, v1
10000061c:	3c 34 3c 6e	cmhi.16b	v28, v1, v28
100000620:	5e 87 22 4e	add.16b	v30, v26, v2
100000624:	7e 34 3e 6e	cmhi.16b	v30, v3, v30
100000628:	9c 1f be 4e	orr.16b	v28, v28, v30
10000062c:	5f 87 24 4e	add.16b	v31, v26, v4
100000630:	7f 34 3f 6e	cmhi.16b	v31, v3, v31
100000634:	48 87 25 4e	add.16b	v8, v26, v5
100000638:	1f 1d 66 6e	bsl.16b	v31, v8, v6
10000063c:	bd 1f 3e 4e	and.16b	v29, v29, v30
100000640:	bd 57 0f 4f	shl.16b	v29, v29, #0x7
100000644:	bd ab 20 4e	cmlt.16b	v29, v29, #0
100000648:	1d 1d 7a 6e	bsl.16b	v29, v8, v26
10000064c:	bc 1f 7f 6e	bsl.16b	v28, v29, v31
100000650:	7d 87 20 4e	add.16b	v29, v27, v0
100000654:	3e 34 3d 6e	cmhi.16b	v30, v1, v29
100000658:	7f 87 22 4e	add.16b	v31, v27, v2
10000065c:	7f 34 3f 6e	cmhi.16b	v31, v3, v31
100000660:	68 87 24 4e	add.16b	v8, v27, v4
100000664:	69 87 27 4e	add.16b	v9, v27, v7
100000668:	08 3d 23 6e	cmhs.16b	v8, v8, v3
10000066c:	08 1d a9 4e	orr.16b	v8, v8, v9
100000670:	7a 87 30 4e	add.16b	v26, v27, v16
100000674:	db 1f be 4e	mov.16b	v27, v30
100000678:	bb 1f 68 6e	bsl.16b	v27, v29, v8
10000067c:	7a 1f ff 6e	bif.16b	v26, v27, v31
100000680:	9b 57 0c 4f	shl.16b	v27, v28, #0x4
100000684:	5a 1f bb 4e	orr.16b	v26, v26, v27
100000688:	ba 6a ad 3c	str	q26, [x21, x13]
10000068c:	ad 41 00 91	add	x13, x13, #0x10
100000690:	bf c1 08 f1	cmp	x13, #0x230
100000694:	e1 fb ff 54	b.ne	0x100000610
100000698:	5a 81 40 0c	ld2.8b	{ v26, v27 }, [x10]
10000069c:	5c 87 31 0e	add.8b	v28, v26, v17
1000006a0:	9d 3f 32 2e	cmhs.8b	v29, v28, v18
1000006a4:	5c 36 3c 2e	cmhi.8b	v28, v18, v28
1000006a8:	5e 87 33 0e	add.8b	v30, v26, v19
1000006ac:	9e 36 3e 2e	cmhi.8b	v30, v20, v30
1000006b0:	9c 1f be 0e	orr.8b	v28, v28, v30
1000006b4:	5f 87 35 0e	add.8b	v31, v26, v21
1000006b8:	9f 36 3f 2e	cmhi.8b	v31, v20, v31
1000006bc:	48 87 36 0e	add.8b	v8, v26, v22
1000006c0:	1f 1d 77 2e	bsl.8b	v31, v8, v23
1000006c4:	bd 1f 3e 0e	and.8b	v29, v29, v30
1000006c8:	bd 57 0f 0f	shl.8b	v29, v29, #0x7
1000006cc:	bd ab 20 0e	cmlt.8b	v29, v29, #0
1000006d0:	1d 1d 7a 2e	bsl.8b	v29, v8, v26
1000006d4:	bc 1f 7f 2e	bsl.8b	v28, v29, v31
1000006d8:	7d 87 31 0e	add.8b	v29, v27, v17
1000006dc:	5e 36 3d 2e	cmhi.8b	v30, v18, v29
1000006e0:	7f 87 33 0e	add.8b	v31, v27, v19
1000006e4:	9f 36 3f 2e	cmhi.8b	v31, v20, v31
1000006e8:	68 87 35 0e	add.8b	v8, v27, v21
1000006ec:	69 87 38 0e	add.8b	v9, v27, v24
1000006f0:	08 3d 34 2e	cmhs.8b	v8, v8, v20
1000006f4:	08 1d a9 0e	orr.8b	v8, v8, v9
1000006f8:	7a 87 39 0e	add.8b	v26, v27, v25
1000006fc:	db 1f be 0e	mov.8b	v27, v30
100000700:	bb 1f 68 2e	bsl.8b	v27, v29, v8
100000704:	7a 1f ff 2e	bif.8b	v26, v27, v31
100000708:	9b 57 0c 0f	shl.8b	v27, v28, #0x4
10000070c:	5a 1f bb 0e	orr.8b	v26, v26, v27
100000710:	ba 1a 01 fd	str	d26, [x21, #0x230]
100000714:	bf e2 08 39	strb	wzr, [x21, #0x238]
100000718:	08 a1 1a 91	add	x8, x8, #0x6a8
10000071c:	69 f4 ff 35	cbnz	w9, 0x1000005a8
100000720:	ad 02 40 39	ldrb	w13, [x21]
100000724:	ae de 48 39	ldrb	w14, [x21, #0x237]
100000728:	08 01 0d 8b	add	x8, x8, x13
10000072c:	08 01 0e 8b	add	x8, x8, x14
100000730:	9e ff ff 17	b	0x1000005a8
100000734:	e8 03 00 f9	str	x8, [sp]
100000738:	00 00 00 90	adrp	x0, 0 ; 0x100000000
10000073c:	00 d4 1f 91	add	x0, x0, #0x7f5 ; literal pool for: "%lld\n"
100000740:	14 00 00 94	bl	0x100000790 ; symbol stub for: _printf
100000744:	e0 03 13 aa	mov	x0, x19
100000748:	0c 00 00 94	bl	0x100000778 ; symbol stub for: _free
10000074c:	e0 03 14 aa	mov	x0, x20
100000750:	0a 00 00 94	bl	0x100000778 ; symbol stub for: _free
100000754:	e0 03 15 aa	mov	x0, x21
100000758:	08 00 00 94	bl	0x100000778 ; symbol stub for: _free
10000075c:	00 00 80 52	mov	w0, #0x0
100000760:	fd 7b 44 a9	ldp	x29, x30, [sp, #0x40]
100000764:	f4 4f 43 a9	ldp	x20, x19, [sp, #0x30]
100000768:	f6 57 42 a9	ldp	x22, x21, [sp, #0x20]
10000076c:	e9 23 41 6d	ldp	d9, d8, [sp, #0x10]
100000770:	ff 43 01 91	add	sp, sp, #0x50
100000774:	c0 03 5f d6	ret

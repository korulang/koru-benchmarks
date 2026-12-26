
a.out:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001000006c8 <_main>:
1000006c8: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
1000006cc: a90157f6    	stp	x22, x21, [sp, #0x10]
1000006d0: a9024ff4    	stp	x20, x19, [sp, #0x20]
1000006d4: a9037bfd    	stp	x29, x30, [sp, #0x30]
1000006d8: 9100c3fd    	add	x29, sp, #0x30
1000006dc: d14043ff    	sub	sp, sp, #0x10, lsl #12  ; =0x10000
1000006e0: d10243ff    	sub	sp, sp, #0x90
1000006e4: d2800008    	mov	x8, #0x0                ; =0
1000006e8: d102e3b4    	sub	x20, x29, #0xb8
1000006ec: f8687849    	ldr	x9, [x2, x8, lsl #3]
1000006f0: 91000508    	add	x8, x8, #0x1
1000006f4: b5ffffc9    	cbnz	x9, 0x1000006ec <_main+0x24>
1000006f8: 2a0003e9    	mov	w9, w0
1000006fc: 9000006a    	adrp	x10, 0x10000c000 <_output_emitted.main_module.__koru_grid_enc+0x1c20>
100000700: 911da14a    	add	x10, x10, #0x768
100000704: a9002541    	stp	x1, x9, [x10]
100000708: d1000508    	sub	x8, x8, #0x1
10000070c: a9012142    	stp	x2, x8, [x10, #0x10]
100000710: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000714: 9134d108    	add	x8, x8, #0xd34
100000718: f90007e8    	str	x8, [sp, #0x8]
10000071c: d10263a0    	sub	x0, x29, #0x98
100000720: 94000258    	bl	0x100001080 <dyld_stub_binder+0x100001080>
100000724: 3100041f    	cmn	w0, #0x1
100000728: 54000041    	b.ne	0x100000730 <_main+0x68>
10000072c: 9400025e    	bl	0x1000010a4 <dyld_stub_binder+0x1000010a4>
100000730: b9402288    	ldr	w8, [x20, #0x20]
100000734: 29027fe8    	stp	w8, wzr, [sp, #0x10]
100000738: 910023e1    	add	x1, sp, #0x8
10000073c: 528001a0    	mov	w0, #0xd                ; =13
100000740: d2800002    	mov	x2, #0x0                ; =0
100000744: 9400024c    	bl	0x100001074 <dyld_stub_binder+0x100001074>
100000748: 3100041f    	cmn	w0, #0x1
10000074c: 54000041    	b.ne	0x100000754 <_main+0x8c>
100000750: 94000255    	bl	0x1000010a4 <dyld_stub_binder+0x1000010a4>
100000754: d2800008    	mov	x8, #0x0                ; =0
100000758: b0000009    	adrp	x9, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000075c: 3dc04920    	ldr	q0, [x9, #0x120]
100000760: 90000069    	adrp	x9, 0x10000c000 <_output_emitted.main_module.__koru_grid_enc+0x1c20>
100000764: 911e4129    	add	x9, x9, #0x790
100000768: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000076c: 3dc04d41    	ldr	q1, [x10, #0x130]
100000770: ad000520    	stp	q0, q1, [x9]
100000774: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000778: 3dc05140    	ldr	q0, [x10, #0x140]
10000077c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000780: 3dc05541    	ldr	q1, [x10, #0x150]
100000784: ad010520    	stp	q0, q1, [x9, #0x20]
100000788: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000078c: 3dc05940    	ldr	q0, [x10, #0x160]
100000790: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000794: 3dc05d41    	ldr	q1, [x10, #0x170]
100000798: ad020520    	stp	q0, q1, [x9, #0x40]
10000079c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007a0: 3dc06140    	ldr	q0, [x10, #0x180]
1000007a4: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007a8: 3dc06541    	ldr	q1, [x10, #0x190]
1000007ac: ad030520    	stp	q0, q1, [x9, #0x60]
1000007b0: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007b4: 3dc06940    	ldr	q0, [x10, #0x1a0]
1000007b8: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007bc: 3dc06d41    	ldr	q1, [x10, #0x1b0]
1000007c0: ad040520    	stp	q0, q1, [x9, #0x80]
1000007c4: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007c8: 3dc07140    	ldr	q0, [x10, #0x1c0]
1000007cc: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007d0: 3dc07541    	ldr	q1, [x10, #0x1d0]
1000007d4: ad050520    	stp	q0, q1, [x9, #0xa0]
1000007d8: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007dc: 3dc07940    	ldr	q0, [x10, #0x1e0]
1000007e0: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007e4: 3dc07d41    	ldr	q1, [x10, #0x1f0]
1000007e8: ad060520    	stp	q0, q1, [x9, #0xc0]
1000007ec: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007f0: 3dc08140    	ldr	q0, [x10, #0x200]
1000007f4: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000007f8: 3dc08541    	ldr	q1, [x10, #0x210]
1000007fc: ad070520    	stp	q0, q1, [x9, #0xe0]
100000800: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000804: 3dc08940    	ldr	q0, [x10, #0x220]
100000808: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000080c: 3dc08d41    	ldr	q1, [x10, #0x230]
100000810: ad080520    	stp	q0, q1, [x9, #0x100]
100000814: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000818: 3dc09140    	ldr	q0, [x10, #0x240]
10000081c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000820: 3dc09541    	ldr	q1, [x10, #0x250]
100000824: ad090520    	stp	q0, q1, [x9, #0x120]
100000828: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000082c: 3dc09940    	ldr	q0, [x10, #0x260]
100000830: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000834: 3dc09d41    	ldr	q1, [x10, #0x270]
100000838: ad0a0520    	stp	q0, q1, [x9, #0x140]
10000083c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000840: 3dc0a140    	ldr	q0, [x10, #0x280]
100000844: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000848: 3dc0a541    	ldr	q1, [x10, #0x290]
10000084c: ad0b0520    	stp	q0, q1, [x9, #0x160]
100000850: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000854: 3dc0a940    	ldr	q0, [x10, #0x2a0]
100000858: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000085c: 3dc0ad41    	ldr	q1, [x10, #0x2b0]
100000860: ad0c0520    	stp	q0, q1, [x9, #0x180]
100000864: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000868: 3dc0b140    	ldr	q0, [x10, #0x2c0]
10000086c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000870: 3dc0b541    	ldr	q1, [x10, #0x2d0]
100000874: ad0d0520    	stp	q0, q1, [x9, #0x1a0]
100000878: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000087c: 3dc0b940    	ldr	q0, [x10, #0x2e0]
100000880: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000884: 3dc0bd41    	ldr	q1, [x10, #0x2f0]
100000888: ad0e0520    	stp	q0, q1, [x9, #0x1c0]
10000088c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000890: 3dc0c140    	ldr	q0, [x10, #0x300]
100000894: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000898: 3dc0c541    	ldr	q1, [x10, #0x310]
10000089c: ad0f0520    	stp	q0, q1, [x9, #0x1e0]
1000008a0: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000008a4: 3dc0c940    	ldr	q0, [x10, #0x320]
1000008a8: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000008ac: 3dc0cd41    	ldr	q1, [x10, #0x330]
1000008b0: ad100520    	stp	q0, q1, [x9, #0x200]
1000008b4: 52800a0a    	mov	w10, #0x50              ; =80
1000008b8: b000000b    	adrp	x11, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
1000008bc: 3dc0d160    	ldr	q0, [x11, #0x340]
1000008c0: f901192a    	str	x10, [x9, #0x230]
1000008c4: b000004a    	adrp	x10, 0x100009000 <_output_emitted.main_module.__koru_grid_dec+0xfa0>
1000008c8: 9108c14a    	add	x10, x10, #0x230
1000008cc: 529cd86b    	mov	w11, #0xe6c3            ; =59075
1000008d0: 528008ec    	mov	w12, #0x47              ; =71
1000008d4: 3d808920    	str	q0, [x9, #0x220]
1000008d8: 3200010d    	orr	w13, w8, #0x1
1000008dc: 321f010e    	orr	w14, w8, #0x2
1000008e0: 3200050f    	orr	w15, w8, #0x3
1000008e4: 12003d10    	and	w16, w8, #0xffff
1000008e8: 1b0b7e10    	mul	w16, w16, w11
1000008ec: 53167e10    	lsr	w16, w16, #22
1000008f0: 1b0ca210    	msub	w16, w16, w12, w8
1000008f4: 12003db1    	and	w17, w13, #0xffff
1000008f8: 1b0b7e31    	mul	w17, w17, w11
1000008fc: 53167e31    	lsr	w17, w17, #22
100000900: 1b0cb62d    	msub	w13, w17, w12, w13
100000904: 12003dd1    	and	w17, w14, #0xffff
100000908: 1b0b7e31    	mul	w17, w17, w11
10000090c: 53167e31    	lsr	w17, w17, #22
100000910: 1b0cba2e    	msub	w14, w17, w12, w14
100000914: 12003df1    	and	w17, w15, #0xffff
100000918: 1b0b7e31    	mul	w17, w17, w11
10000091c: 53167e31    	lsr	w17, w17, #22
100000920: 1b0cbe2f    	msub	w15, w17, w12, w15
100000924: 92403e10    	and	x16, x16, #0xffff
100000928: 92403dad    	and	x13, x13, #0xffff
10000092c: 92403dce    	and	x14, x14, #0xffff
100000930: f8707930    	ldr	x16, [x9, x16, lsl #3]
100000934: f86d792d    	ldr	x13, [x9, x13, lsl #3]
100000938: 92403def    	and	x15, x15, #0xffff
10000093c: f86e792e    	ldr	x14, [x9, x14, lsl #3]
100000940: f86f792f    	ldr	x15, [x9, x15, lsl #3]
100000944: a93f3550    	stp	x16, x13, [x10, #-0x10]
100000948: a8823d4e    	stp	x14, x15, [x10], #0x20
10000094c: 91001108    	add	x8, x8, #0x4
100000950: f108e11f    	cmp	x8, #0x238
100000954: 54fffc21    	b.ne	0x1000008d8 <_main+0x210>
100000958: d280000a    	mov	x10, #0x0               ; =0
10000095c: 90000069    	adrp	x9, 0x10000c000 <_output_emitted.main_module.__koru_grid_enc+0x1c20>
100000960: f943b128    	ldr	x8, [x9, #0x760]
100000964: 928001ed    	mov	x13, #-0x10             ; =-16
100000968: b000004b    	adrp	x11, 0x100009000 <_output_emitted.main_module.__koru_grid_dec+0xfa0>
10000096c: 9108816b    	add	x11, x11, #0x220
100000970: d000004c    	adrp	x12, 0x10000a000 <_output_emitted.main_module.__koru_grid_pay+0xde0>
100000974: 910f818c    	add	x12, x12, #0x3e0
100000978: 4e080da0    	dup.2d	v0, x13
10000097c: 528013ed    	mov	w13, #0x9f              ; =159
100000980: 4e080da1    	dup.2d	v1, x13
100000984: 528004ed    	mov	w13, #0x27              ; =39
100000988: 4e080da2    	dup.2d	v2, x13
10000098c: 5280060d    	mov	w13, #0x30              ; =48
100000990: 4e080da3    	dup.2d	v3, x13
100000994: 5280012d    	mov	w13, #0x9               ; =9
100000998: 4e080da4    	dup.2d	v4, x13
10000099c: 9000004d    	adrp	x13, 0x100008000 <dyld_stub_binder+0x100008000>
1000009a0: 910201ad    	add	x13, x13, #0x80
1000009a4: d000004e    	adrp	x14, 0x10000a000 <_output_emitted.main_module.__koru_grid_pay+0xde0>
1000009a8: 911081ce    	add	x14, x14, #0x420
1000009ac: 52800c0f    	mov	w15, #0x60              ; =96
1000009b0: 4e080de5    	dup.2d	v5, x15
1000009b4: 928005ef    	mov	x15, #-0x30             ; =-48
1000009b8: 4e080de6    	dup.2d	v6, x15
1000009bc: 92800acf    	mov	x15, #-0x57             ; =-87
1000009c0: 4e080de7    	dup.2d	v7, x15
1000009c4: 9000004f    	adrp	x15, 0x100008000 <dyld_stub_binder+0x100008000>
1000009c8: 910181ef    	add	x15, x15, #0x60
1000009cc: 528c3510    	mov	w16, #0x61a8            ; =25000
1000009d0: 52804711    	mov	w17, #0x238             ; =568
1000009d4: aa0c03e0    	mov	x0, x12
1000009d8: aa0b03e1    	mov	x1, x11
1000009dc: 3cc10430    	ldr	q16, [x1], #0x10
1000009e0: 4ee0aa11    	cmlt.2d	v17, v16, #0
1000009e4: 4eb01e12    	mov.16b	v18, v16
1000009e8: 6f441632    	usra.2d	v18, v17, #0x3c
1000009ec: 4e201e51    	and.16b	v17, v18, v0
1000009f0: 6ef18611    	sub.2d	v17, v16, v17
1000009f4: 4ee13610    	cmgt.2d	v16, v16, v1
1000009f8: 4e221e10    	and.16b	v16, v16, v2
1000009fc: 4f7c1650    	ssra.2d	v16, v18, #0x4
100000a00: 4ee38612    	add.2d	v18, v16, v3
100000a04: 4ee43630    	cmgt.2d	v16, v17, v4
100000a08: 4e221e10    	and.16b	v16, v16, v2
100000a0c: 4ee38631    	add.2d	v17, v17, v3
100000a10: 4ef08633    	add.2d	v19, v17, v16
100000a14: 4c9f8c12    	st2.2d	{ v18, v19 }, [x0], #32
100000a18: f1000a31    	subs	x17, x17, #0x2
100000a1c: 54fffe01    	b.ne	0x1000009dc <_main+0x314>
100000a20: aa0e03f1    	mov	x17, x14
100000a24: aa0d03e0    	mov	x0, x13
100000a28: 52804701    	mov	w1, #0x238              ; =568
100000a2c: d1010222    	sub	x2, x17, #0x40
100000a30: 4c408c50    	ld2.2d	{ v16, v17 }, [x2]
100000a34: d1008222    	sub	x2, x17, #0x20
100000a38: 4c408c52    	ld2.2d	{ v18, v19 }, [x2]
100000a3c: aa1103e2    	mov	x2, x17
100000a40: 4cdf8c54    	ld2.2d	{ v20, v21 }, [x2], #32
100000a44: 4c408c56    	ld2.2d	{ v22, v23 }, [x2]
100000a48: 4ee53618    	cmgt.2d	v24, v16, v5
100000a4c: 4ee53659    	cmgt.2d	v25, v18, v5
100000a50: 4ee5369a    	cmgt.2d	v26, v20, v5
100000a54: 4ee536db    	cmgt.2d	v27, v22, v5
100000a58: 6e661cf8    	bsl.16b	v24, v7, v6
100000a5c: 6e661cf9    	bsl.16b	v25, v7, v6
100000a60: 6e661cfa    	bsl.16b	v26, v7, v6
100000a64: 6e661cfb    	bsl.16b	v27, v7, v6
100000a68: 4ef08718    	add.2d	v24, v24, v16
100000a6c: 4ef28739    	add.2d	v25, v25, v18
100000a70: 4ef4875a    	add.2d	v26, v26, v20
100000a74: 4ef6877b    	add.2d	v27, v27, v22
100000a78: 4ee5363c    	cmgt.2d	v28, v17, v5
100000a7c: 4ee5367d    	cmgt.2d	v29, v19, v5
100000a80: 4ee536be    	cmgt.2d	v30, v21, v5
100000a84: 4ee536ff    	cmgt.2d	v31, v23, v5
100000a88: 6e661cfc    	bsl.16b	v28, v7, v6
100000a8c: 6e661cfd    	bsl.16b	v29, v7, v6
100000a90: 6e661cfe    	bsl.16b	v30, v7, v6
100000a94: 6e661cff    	bsl.16b	v31, v7, v6
100000a98: 4ef18790    	add.2d	v16, v28, v17
100000a9c: 4ef387b1    	add.2d	v17, v29, v19
100000aa0: 4ef587d2    	add.2d	v18, v30, v21
100000aa4: 4ef787f3    	add.2d	v19, v31, v23
100000aa8: 4f445714    	shl.2d	v20, v24, #0x4
100000aac: 4f445735    	shl.2d	v21, v25, #0x4
100000ab0: 4f445756    	shl.2d	v22, v26, #0x4
100000ab4: 4f445777    	shl.2d	v23, v27, #0x4
100000ab8: 4ef48610    	add.2d	v16, v16, v20
100000abc: 4ef58631    	add.2d	v17, v17, v21
100000ac0: 4ef68652    	add.2d	v18, v18, v22
100000ac4: ad3f4410    	stp	q16, q17, [x0, #-0x20]
100000ac8: 4ef78670    	add.2d	v16, v19, v23
100000acc: ac824012    	stp	q18, q16, [x0], #0x40
100000ad0: 91020231    	add	x17, x17, #0x80
100000ad4: f1002021    	subs	x1, x1, #0x8
100000ad8: 54fffaa1    	b.ne	0x100000a2c <_main+0x364>
100000adc: 911aa111    	add	x17, x8, #0x6a8
100000ae0: f94001e8    	ldr	x8, [x15]
100000ae4: f948dde0    	ldr	x0, [x15, #0x11b8]
100000ae8: 8b110108    	add	x8, x8, x17
100000aec: 8b000108    	add	x8, x8, x0
100000af0: f100015f    	cmp	x10, #0x0
100000af4: 9a910108    	csel	x8, x8, x17, eq
100000af8: 9100054a    	add	x10, x10, #0x1
100000afc: eb10015f    	cmp	x10, x16
100000b00: 54fff681    	b.ne	0x1000009d0 <_main+0x308>
100000b04: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000b08: 9100c14a    	add	x10, x10, #0x30
100000b0c: f903b131    	str	x17, [x9, #0x760]
100000b10: 910023e9    	add	x9, sp, #0x8
100000b14: a900268a    	stp	x10, x9, [x20]
100000b18: b0000009    	adrp	x9, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000b1c: 3dc0d520    	ldr	q0, [x9, #0x350]
100000b20: 3d800680    	str	q0, [x20, #0x10]
100000b24: f100023f    	cmp	x17, #0x0
100000b28: da915629    	cneg	x9, x17, mi
100000b2c: b000000a    	adrp	x10, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000b30: 9112dd4a    	add	x10, x10, #0x4b7
100000b34: f101913f    	cmp	x9, #0x64
100000b38: 540003c3    	b.lo	0x100000bb0 <_main+0x4e8>
100000b3c: 528007eb    	mov	w11, #0x3f              ; =63
100000b40: d29eb86c    	mov	x12, #0xf5c3            ; =62915
100000b44: f2ab850c    	movk	x12, #0x5c28, lsl #16
100000b48: f2d851ec    	movk	x12, #0xc28f, lsl #32
100000b4c: f2e51eac    	movk	x12, #0x28f5, lsl #48
100000b50: 52800c8d    	mov	w13, #0x64              ; =100
100000b54: d10263ae    	sub	x14, x29, #0x98
100000b58: aa0903ef    	mov	x15, x9
100000b5c: d342fd29    	lsr	x9, x9, #2
100000b60: 9bcc7d29    	umulh	x9, x9, x12
100000b64: d342fd29    	lsr	x9, x9, #2
100000b68: 9b0dbd30    	msub	x16, x9, x13, x15
100000b6c: 78707950    	ldrh	w16, [x10, x16, lsl #1]
100000b70: 782b69d0    	strh	w16, [x14, x11]
100000b74: d100096b    	sub	x11, x11, #0x2
100000b78: d344fdef    	lsr	x15, x15, #4
100000b7c: f109c1ff    	cmp	x15, #0x270
100000b80: 54fffec8    	b.hi	0x100000b58 <_main+0x490>
100000b84: 9100096b    	add	x11, x11, #0x2
100000b88: f100253f    	cmp	x9, #0x9
100000b8c: 54000189    	b.ls	0x100000bbc <_main+0x4f4>
100000b90: d100096b    	sub	x11, x11, #0x2
100000b94: 78697949    	ldrh	w9, [x10, x9, lsl #1]
100000b98: d10263aa    	sub	x10, x29, #0x98
100000b9c: 782b6949    	strh	w9, [x10, x11]
100000ba0: b7f80188    	tbnz	x8, #0x3f, 0x100000bd0 <_main+0x508>
100000ba4: f101057f    	cmp	x11, #0x41
100000ba8: 54000200    	b.eq	0x100000be8 <_main+0x520>
100000bac: 14000039    	b	0x100000c90 <_main+0x5c8>
100000bb0: 5280082b    	mov	w11, #0x41              ; =65
100000bb4: f100253f    	cmp	x9, #0x9
100000bb8: 54fffec8    	b.hi	0x100000b90 <_main+0x4c8>
100000bbc: d100056b    	sub	x11, x11, #0x1
100000bc0: 321c0529    	orr	w9, w9, #0x30
100000bc4: d10263aa    	sub	x10, x29, #0x98
100000bc8: 382b6949    	strb	w9, [x10, x11]
100000bcc: b6fffec8    	tbz	x8, #0x3f, 0x100000ba4 <_main+0x4dc>
100000bd0: d100056b    	sub	x11, x11, #0x1
100000bd4: d10263a8    	sub	x8, x29, #0x98
100000bd8: 528005a9    	mov	w9, #0x2d               ; =45
100000bdc: 382b6909    	strb	w9, [x8, x11]
100000be0: f101057f    	cmp	x11, #0x41
100000be4: 54000561    	b.ne	0x100000c90 <_main+0x5c8>
100000be8: b0000013    	adrp	x19, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000bec: 9112da73    	add	x19, x19, #0x4b6
100000bf0: 52800035    	mov	w21, #0x1               ; =1
100000bf4: a9412289    	ldp	x9, x8, [x20, #0x10]
100000bf8: eb09011f    	cmp	x8, x9
100000bfc: 54000203    	b.lo	0x100000c3c <_main+0x574>
100000c00: f9400288    	ldr	x8, [x20]
100000c04: f9400109    	ldr	x9, [x8]
100000c08: a907d693    	stp	x19, x21, [x20, #0x78]
100000c0c: d10263a8    	sub	x8, x29, #0x98
100000c10: d102e3a0    	sub	x0, x29, #0xb8
100000c14: d10103a1    	sub	x1, x29, #0x40
100000c18: 52800022    	mov	w2, #0x1                ; =1
100000c1c: 52800023    	mov	w3, #0x1                ; =1
100000c20: d63f0120    	blr	x9
100000c24: 79405288    	ldrh	w8, [x20, #0x28]
100000c28: 35000808    	cbnz	w8, 0x100000d28 <_main+0x660>
100000c2c: f9401288    	ldr	x8, [x20, #0x20]
100000c30: b4fffe28    	cbz	x8, 0x100000bf4 <_main+0x52c>
100000c34: f9400e83    	ldr	x3, [x20, #0x18]
100000c38: 14000006    	b	0x100000c50 <_main+0x588>
100000c3c: f9400689    	ldr	x9, [x20, #0x8]
100000c40: 5280014a    	mov	w10, #0xa               ; =10
100000c44: 3828692a    	strb	w10, [x9, x8]
100000c48: f9400e88    	ldr	x8, [x20, #0x18]
100000c4c: 91000503    	add	x3, x8, #0x1
100000c50: f9400682    	ldr	x2, [x20, #0x8]
100000c54: d10263a0    	sub	x0, x29, #0x98
100000c58: 52800021    	mov	w1, #0x1                ; =1
100000c5c: 9400003a    	bl	0x100000d44 <_posix.write>
100000c60: 79405288    	ldrh	w8, [x20, #0x28]
100000c64: f9401289    	ldr	x9, [x20, #0x20]
100000c68: 7100011f    	cmp	w8, #0x0
100000c6c: 9a9f0128    	csel	x8, x9, xzr, eq
100000c70: 52800000    	mov	w0, #0x0                ; =0
100000c74: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
100000c78: 910243ff    	add	sp, sp, #0x90
100000c7c: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000c80: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000c84: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000c88: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100000c8c: d65f03c0    	ret
100000c90: d2800015    	mov	x21, #0x0               ; =0
100000c94: d10263a8    	sub	x8, x29, #0x98
100000c98: 8b0b0116    	add	x22, x8, x11
100000c9c: 52800828    	mov	w8, #0x41               ; =65
100000ca0: cb0b0117    	sub	x23, x8, x11
100000ca4: 8b1502c1    	add	x1, x22, x21
100000ca8: a9412289    	ldp	x9, x8, [x20, #0x10]
100000cac: cb1502f3    	sub	x19, x23, x21
100000cb0: 8b13010a    	add	x10, x8, x19
100000cb4: eb09015f    	cmp	x10, x9
100000cb8: 54000188    	b.hi	0x100000ce8 <_main+0x620>
100000cbc: f9400689    	ldr	x9, [x20, #0x8]
100000cc0: 8b080120    	add	x0, x9, x8
100000cc4: aa1303e2    	mov	x2, x19
100000cc8: 940000f1    	bl	0x10000108c <dyld_stub_binder+0x10000108c>
100000ccc: f9400e88    	ldr	x8, [x20, #0x18]
100000cd0: 8b130108    	add	x8, x8, x19
100000cd4: f9000e88    	str	x8, [x20, #0x18]
100000cd8: 8b150275    	add	x21, x19, x21
100000cdc: eb1702bf    	cmp	x21, x23
100000ce0: 54fffe23    	b.lo	0x100000ca4 <_main+0x5dc>
100000ce4: 17ffffc1    	b	0x100000be8 <_main+0x520>
100000ce8: f9400288    	ldr	x8, [x20]
100000cec: f9400109    	ldr	x9, [x8]
100000cf0: a906ce81    	stp	x1, x19, [x20, #0x68]
100000cf4: d10103a8    	sub	x8, x29, #0x40
100000cf8: d102e3a0    	sub	x0, x29, #0xb8
100000cfc: d10143a1    	sub	x1, x29, #0x50
100000d00: 52800022    	mov	w2, #0x1                ; =1
100000d04: 52800023    	mov	w3, #0x1                ; =1
100000d08: d63f0120    	blr	x9
100000d0c: 79410288    	ldrh	w8, [x20, #0x80]
100000d10: 350000c8    	cbnz	w8, 0x100000d28 <_main+0x660>
100000d14: f9403e93    	ldr	x19, [x20, #0x78]
100000d18: 8b150275    	add	x21, x19, x21
100000d1c: eb1702bf    	cmp	x21, x23
100000d20: 54fffc23    	b.lo	0x100000ca4 <_main+0x5dc>
100000d24: 17ffffb1    	b	0x100000be8 <_main+0x520>
100000d28: d2800003    	mov	x3, #0x0                ; =0
100000d2c: 910023e2    	add	x2, sp, #0x8
100000d30: 17ffffc9    	b	0x100000c54 <_main+0x58c>

0000000100000d34 <_start.noopSigHandler>:
100000d34: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000d38: 910003fd    	mov	x29, sp
100000d3c: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000d40: d65f03c0    	ret

0000000100000d44 <_posix.write>:
100000d44: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100000d48: a90157f6    	stp	x22, x21, [sp, #0x10]
100000d4c: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000d50: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000d54: 9100c3fd    	add	x29, sp, #0x30
100000d58: aa0003f3    	mov	x19, x0
100000d5c: b4000363    	cbz	x3, 0x100000dc8 <_posix.write+0x84>
100000d60: aa0203f4    	mov	x20, x2
100000d64: aa0103f5    	mov	x21, x1
100000d68: 12b00008    	mov	w8, #0x7fffffff         ; =2147483647
100000d6c: eb08007f    	cmp	x3, x8
100000d70: 9a883076    	csel	x22, x3, x8, lo
100000d74: b0000018    	adrp	x24, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000d78: 9111c318    	add	x24, x24, #0x470
100000d7c: aa1503e0    	mov	x0, x21
100000d80: aa1403e1    	mov	x1, x20
100000d84: aa1603e2    	mov	x2, x22
100000d88: 940000ca    	bl	0x1000010b0 <dyld_stub_binder+0x1000010b0>
100000d8c: aa0003f7    	mov	x23, x0
100000d90: b100041f    	cmn	x0, #0x1
100000d94: 54000141    	b.ne	0x100000dbc <_posix.write+0x78>
100000d98: 940000c3    	bl	0x1000010a4 <dyld_stub_binder+0x1000010a4>
100000d9c: b9400008    	ldr	w8, [x0]
100000da0: 12003d09    	and	w9, w8, #0xffff
100000da4: 7101153f    	cmp	w9, #0x45
100000da8: 540007a8    	b.hi	0x100000e9c <_posix.write+0x158>
100000dac: 10fffe89    	adr	x9, 0x100000d7c <_posix.write+0x38>
100000db0: 38686b0a    	ldrb	w10, [x24, x8]
100000db4: 8b0a0929    	add	x9, x9, x10, lsl #2
100000db8: d61f0120    	br	x9
100000dbc: 7900127f    	strh	wzr, [x19, #0x8]
100000dc0: f9000277    	str	x23, [x19]
100000dc4: 14000038    	b	0x100000ea4 <_posix.write+0x160>
100000dc8: a9007e7f    	stp	xzr, xzr, [x19]
100000dcc: 1400002f    	b	0x100000e88 <_posix.write+0x144>
100000dd0: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000dd4: 910ec108    	add	x8, x8, #0x3b0
100000dd8: 1400002a    	b	0x100000e80 <_posix.write+0x13c>
100000ddc: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000de0: 9110c108    	add	x8, x8, #0x430
100000de4: 14000027    	b	0x100000e80 <_posix.write+0x13c>
100000de8: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000dec: 910f4108    	add	x8, x8, #0x3d0
100000df0: 14000024    	b	0x100000e80 <_posix.write+0x13c>
100000df4: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000df8: 910e4108    	add	x8, x8, #0x390
100000dfc: 14000021    	b	0x100000e80 <_posix.write+0x13c>
100000e00: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e04: 910d8108    	add	x8, x8, #0x360
100000e08: 1400001e    	b	0x100000e80 <_posix.write+0x13c>
100000e0c: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e10: 910f0108    	add	x8, x8, #0x3c0
100000e14: 1400001b    	b	0x100000e80 <_posix.write+0x13c>
100000e18: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e1c: 910f8108    	add	x8, x8, #0x3e0
100000e20: 14000018    	b	0x100000e80 <_posix.write+0x13c>
100000e24: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e28: 910fc108    	add	x8, x8, #0x3f0
100000e2c: 14000015    	b	0x100000e80 <_posix.write+0x13c>
100000e30: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e34: 91100108    	add	x8, x8, #0x400
100000e38: 14000012    	b	0x100000e80 <_posix.write+0x13c>
100000e3c: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e40: 91110108    	add	x8, x8, #0x440
100000e44: 1400000f    	b	0x100000e80 <_posix.write+0x13c>
100000e48: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e4c: 910dc108    	add	x8, x8, #0x370
100000e50: 1400000c    	b	0x100000e80 <_posix.write+0x13c>
100000e54: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e58: 910e8108    	add	x8, x8, #0x3a0
100000e5c: 14000009    	b	0x100000e80 <_posix.write+0x13c>
100000e60: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e64: 91108108    	add	x8, x8, #0x420
100000e68: 14000006    	b	0x100000e80 <_posix.write+0x13c>
100000e6c: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e70: 91104108    	add	x8, x8, #0x410
100000e74: 14000003    	b	0x100000e80 <_posix.write+0x13c>
100000e78: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000e7c: 910e0108    	add	x8, x8, #0x380
100000e80: 3dc00100    	ldr	q0, [x8]
100000e84: 3d800260    	str	q0, [x19]
100000e88: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000e8c: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000e90: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000e94: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100000e98: d65f03c0    	ret
100000e9c: 52800288    	mov	w8, #0x14               ; =20
100000ea0: 79001268    	strh	w8, [x19, #0x8]
100000ea4: 17fffff9    	b	0x100000e88 <_posix.write+0x144>

0000000100000ea8 <_Io.Writer.fixedDrain>:
100000ea8: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100000eac: a90167fa    	stp	x26, x25, [sp, #0x10]
100000eb0: a9025ff8    	stp	x24, x23, [sp, #0x20]
100000eb4: a90357f6    	stp	x22, x21, [sp, #0x30]
100000eb8: a9044ff4    	stp	x20, x19, [sp, #0x40]
100000ebc: a9057bfd    	stp	x29, x30, [sp, #0x50]
100000ec0: 910143fd    	add	x29, sp, #0x50
100000ec4: aa0803f3    	mov	x19, x8
100000ec8: b40007e2    	cbz	x2, 0x100000fc4 <_Io.Writer.fixedDrain+0x11c>
100000ecc: aa0103f5    	mov	x21, x1
100000ed0: aa0003f4    	mov	x20, x0
100000ed4: f1000457    	subs	x23, x2, #0x1
100000ed8: 540006e0    	b.eq	0x100000fb4 <_Io.Writer.fixedDrain+0x10c>
100000edc: f9400e88    	ldr	x8, [x20, #0x18]
100000ee0: 910022b8    	add	x24, x21, #0x8
100000ee4: aa1703f9    	mov	x25, x23
100000ee8: a97feb01    	ldp	x1, x26, [x24, #-0x8]
100000eec: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000ef0: cb08015b    	sub	x27, x10, x8
100000ef4: eb1b035f    	cmp	x26, x27
100000ef8: 9a9b3356    	csel	x22, x26, x27, lo
100000efc: 8b080120    	add	x0, x9, x8
100000f00: aa1603e2    	mov	x2, x22
100000f04: 94000062    	bl	0x10000108c <dyld_stub_binder+0x10000108c>
100000f08: f9400e88    	ldr	x8, [x20, #0x18]
100000f0c: 8b160108    	add	x8, x8, x22
100000f10: f9000e88    	str	x8, [x20, #0x18]
100000f14: eb1b035f    	cmp	x26, x27
100000f18: 54000448    	b.hi	0x100000fa0 <_Io.Writer.fixedDrain+0xf8>
100000f1c: 91004318    	add	x24, x24, #0x10
100000f20: f1000739    	subs	x25, x25, #0x1
100000f24: 54fffe21    	b.ne	0x100000ee8 <_Io.Writer.fixedDrain+0x40>
100000f28: 8b1712a9    	add	x9, x21, x23, lsl #4
100000f2c: f9400538    	ldr	x24, [x9, #0x8]
100000f30: b40004b8    	cbz	x24, 0x100000fc4 <_Io.Writer.fixedDrain+0x11c>
100000f34: f9400135    	ldr	x21, [x9]
100000f38: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000f3c: 8b080136    	add	x22, x9, x8
100000f40: cb080157    	sub	x23, x10, x8
100000f44: f100071f    	cmp	x24, #0x1
100000f48: 54000121    	b.ne	0x100000f6c <_Io.Writer.fixedDrain+0xc4>
100000f4c: 394002a1    	ldrb	w1, [x21]
100000f50: aa1603e0    	mov	x0, x22
100000f54: aa1703e2    	mov	x2, x23
100000f58: 94000050    	bl	0x100001098 <dyld_stub_binder+0x100001098>
100000f5c: f9400e88    	ldr	x8, [x20, #0x18]
100000f60: 8b170108    	add	x8, x8, x23
100000f64: f9000e88    	str	x8, [x20, #0x18]
100000f68: 1400000e    	b	0x100000fa0 <_Io.Writer.fixedDrain+0xf8>
100000f6c: eb1802f9    	subs	x25, x23, x24
100000f70: 9a978317    	csel	x23, x24, x23, hi
100000f74: aa1603e0    	mov	x0, x22
100000f78: aa1503e1    	mov	x1, x21
100000f7c: aa1703e2    	mov	x2, x23
100000f80: 94000043    	bl	0x10000108c <dyld_stub_binder+0x10000108c>
100000f84: f9400e88    	ldr	x8, [x20, #0x18]
100000f88: 8b170108    	add	x8, x8, x23
100000f8c: f9000e88    	str	x8, [x20, #0x18]
100000f90: 8b1802d6    	add	x22, x22, x24
100000f94: aa1903f7    	mov	x23, x25
100000f98: ab19031f    	cmn	x24, x25
100000f9c: 54fffe83    	b.lo	0x100000f6c <_Io.Writer.fixedDrain+0xc4>
100000fa0: b0000008    	adrp	x8, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000fa4: 91118108    	add	x8, x8, #0x460
100000fa8: 3dc00100    	ldr	q0, [x8]
100000fac: 3d800260    	str	q0, [x19]
100000fb0: 14000006    	b	0x100000fc8 <_Io.Writer.fixedDrain+0x120>
100000fb4: f9400e88    	ldr	x8, [x20, #0x18]
100000fb8: 8b1712a9    	add	x9, x21, x23, lsl #4
100000fbc: f9400538    	ldr	x24, [x9, #0x8]
100000fc0: b5fffbb8    	cbnz	x24, 0x100000f34 <_Io.Writer.fixedDrain+0x8c>
100000fc4: a9007e7f    	stp	xzr, xzr, [x19]
100000fc8: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100000fcc: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100000fd0: a94357f6    	ldp	x22, x21, [sp, #0x30]
100000fd4: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100000fd8: a94167fa    	ldp	x26, x25, [sp, #0x10]
100000fdc: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100000fe0: d65f03c0    	ret

0000000100000fe4 <_Io.Writer.unimplementedSendFile>:
100000fe4: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000fe8: 910003fd    	mov	x29, sp
100000fec: b0000009    	adrp	x9, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100000ff0: 91114129    	add	x9, x9, #0x450
100000ff4: 3dc00120    	ldr	q0, [x9]
100000ff8: 3d800100    	str	q0, [x8]
100000ffc: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100001000: d65f03c0    	ret

0000000100001004 <_Io.Writer.noopFlush>:
100001004: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001008: 910003fd    	mov	x29, sp
10000100c: 52800000    	mov	w0, #0x0                ; =0
100001010: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100001014: d65f03c0    	ret

0000000100001018 <_Io.Writer.failingRebase>:
100001018: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
10000101c: 910003fd    	mov	x29, sp
100001020: 52800040    	mov	w0, #0x2                ; =2
100001024: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100001028: d65f03c0    	ret

000000010000102c <_sigemptyset__thunk>:
10000102c: 90000010    	adrp	x16, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100001030: 91020210    	add	x16, x16, #0x80
100001034: d61f0200    	br	x16

0000000100001038 <___error__thunk>:
100001038: 90000010    	adrp	x16, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000103c: 91029210    	add	x16, x16, #0xa4
100001040: d61f0200    	br	x16

0000000100001044 <_sigaction__thunk>:
100001044: 90000010    	adrp	x16, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100001048: 9101d210    	add	x16, x16, #0x74
10000104c: d61f0200    	br	x16

0000000100001050 <_memcpy__thunk>:
100001050: 90000010    	adrp	x16, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100001054: 91023210    	add	x16, x16, #0x8c
100001058: d61f0200    	br	x16

000000010000105c <_write__thunk>:
10000105c: 90000010    	adrp	x16, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
100001060: 9102c210    	add	x16, x16, #0xb0
100001064: d61f0200    	br	x16

0000000100001068 <_memset__thunk>:
100001068: 90000010    	adrp	x16, 0x100001000 <_Io.Writer.unimplementedSendFile+0x1c>
10000106c: 91026210    	add	x16, x16, #0x98
100001070: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100001074 <__stubs>:
100001074: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001078: f9400210    	ldr	x16, [x16]
10000107c: d61f0200    	br	x16
100001080: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001084: f9400610    	ldr	x16, [x16, #0x8]
100001088: d61f0200    	br	x16
10000108c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001090: f9400a10    	ldr	x16, [x16, #0x10]
100001094: d61f0200    	br	x16
100001098: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
10000109c: f9400e10    	ldr	x16, [x16, #0x18]
1000010a0: d61f0200    	br	x16
1000010a4: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
1000010a8: f9401210    	ldr	x16, [x16, #0x20]
1000010ac: d61f0200    	br	x16
1000010b0: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
1000010b4: f9401610    	ldr	x16, [x16, #0x28]
1000010b8: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

00000001000010bc <__stub_helper>:
1000010bc: f0000031    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
1000010c0: 91014231    	add	x17, x17, #0x50
1000010c4: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
1000010c8: f0000010    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
1000010cc: f9400210    	ldr	x16, [x16]
1000010d0: d61f0200    	br	x16
1000010d4: 18000050    	ldr	w16, 0x1000010dc <__stub_helper+0x20>
1000010d8: 17fffff9    	b	0x1000010bc <__stub_helper>
1000010dc: 00000000    	udf	#0x0
1000010e0: 18000050    	ldr	w16, 0x1000010e8 <__stub_helper+0x2c>
1000010e4: 17fffff6    	b	0x1000010bc <__stub_helper>
1000010e8: 00000000    	udf	#0x0
1000010ec: 18000050    	ldr	w16, 0x1000010f4 <__stub_helper+0x38>
1000010f0: 17fffff3    	b	0x1000010bc <__stub_helper>
1000010f4: 00000000    	udf	#0x0
1000010f8: 18000050    	ldr	w16, 0x100001100 <__stub_helper+0x44>
1000010fc: 17fffff0    	b	0x1000010bc <__stub_helper>
100001100: 00000000    	udf	#0x0
100001104: 18000050    	ldr	w16, 0x10000110c <__stub_helper+0x50>
100001108: 17ffffed    	b	0x1000010bc <__stub_helper>
10000110c: 00000000    	udf	#0x0
100001110: 18000050    	ldr	w16, 0x100001118 <__stub_helper+0x5c>
100001114: 17ffffea    	b	0x1000010bc <__stub_helper>
100001118: 00000000    	udf	#0x0

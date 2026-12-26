
a.out:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001000006c8 <_main>:
1000006c8: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
1000006cc: a90167fa    	stp	x26, x25, [sp, #0x10]
1000006d0: a9025ff8    	stp	x24, x23, [sp, #0x20]
1000006d4: a90357f6    	stp	x22, x21, [sp, #0x30]
1000006d8: a9044ff4    	stp	x20, x19, [sp, #0x40]
1000006dc: a9057bfd    	stp	x29, x30, [sp, #0x50]
1000006e0: 910143fd    	add	x29, sp, #0x50
1000006e4: d14043ff    	sub	sp, sp, #0x10, lsl #12  ; =0x10000
1000006e8: d100c3ff    	sub	sp, sp, #0x30
1000006ec: d2800008    	mov	x8, #0x0                ; =0
1000006f0: d10203b3    	sub	x19, x29, #0x80
1000006f4: f8687849    	ldr	x9, [x2, x8, lsl #3]
1000006f8: 91000508    	add	x8, x8, #0x1
1000006fc: b5ffffc9    	cbnz	x9, 0x1000006f4 <_main+0x2c>
100000700: 2a0003e9    	mov	w9, w0
100000704: b0000054    	adrp	x20, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000708: 91220294    	add	x20, x20, #0x880
10000070c: a9002681    	stp	x1, x9, [x20]
100000710: d1000508    	sub	x8, x8, #0x1
100000714: a9012282    	stp	x2, x8, [x20, #0x10]
100000718: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
10000071c: 912e9108    	add	x8, x8, #0xba4
100000720: f90003e8    	str	x8, [sp]
100000724: d10203a0    	sub	x0, x29, #0x80
100000728: 940002c7    	bl	0x100001244 <dyld_stub_binder+0x100001244>
10000072c: 3100041f    	cmn	w0, #0x1
100000730: 54000041    	b.ne	0x100000738 <_main+0x70>
100000734: 940002cd    	bl	0x100001268 <dyld_stub_binder+0x100001268>
100000738: b9400268    	ldr	w8, [x19]
10000073c: 29017fe8    	stp	w8, wzr, [sp, #0x8]
100000740: 910003e1    	mov	x1, sp
100000744: 528001a0    	mov	w0, #0xd                ; =13
100000748: d2800002    	mov	x2, #0x0                ; =0
10000074c: 940002bb    	bl	0x100001238 <dyld_stub_binder+0x100001238>
100000750: 3100041f    	cmn	w0, #0x1
100000754: 54000041    	b.ne	0x10000075c <_main+0x94>
100000758: 940002c4    	bl	0x100001268 <dyld_stub_binder+0x100001268>
10000075c: d2800008    	mov	x8, #0x0                ; =0
100000760: d2800002    	mov	x2, #0x0                ; =0
100000764: d280000b    	mov	x11, #0x0               ; =0
100000768: 5289cda9    	mov	w9, #0x4e6d             ; =20077
10000076c: 72a838c9    	movk	w9, #0x41c6, lsl #16
100000770: b000004a    	adrp	x10, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000774: 9122a14a    	add	x10, x10, #0x8a8
100000778: a9007d5f    	stp	xzr, xzr, [x10]
10000077c: 528d162d    	mov	w13, #0x68b1            ; =26801
100000780: 72a75bcd    	movk	w13, #0x3ade, lsl #16
100000784: 5286072c    	mov	w12, #0x3039            ; =12345
100000788: 52800c8f    	mov	w15, #0x64              ; =100
10000078c: 529999b0    	mov	w16, #0xcccd            ; =52429
100000790: 72b99990    	movk	w16, #0xcccc, lsl #16
100000794: 52866691    	mov	w17, #0x3334            ; =13108
100000798: 72a66671    	movk	w17, #0x3333, lsl #16
10000079c: b0000040    	adrp	x0, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
1000007a0: 91020000    	add	x0, x0, #0x80
1000007a4: 52800104    	mov	w4, #0x8                ; =8
1000007a8: 52800041    	mov	w1, #0x2                ; =2
1000007ac: 4e080c20    	dup.2d	v0, x1
1000007b0: 52800081    	mov	w1, #0x4                ; =4
1000007b4: 4e080c21    	dup.2d	v1, x1
1000007b8: 528000c1    	mov	w1, #0x6                ; =6
1000007bc: 4e080c22    	dup.2d	v2, x1
1000007c0: b0000001    	adrp	x1, 0x100001000 <_posix.write+0x110>
1000007c4: 3dc0c423    	ldr	q3, [x1, #0x310]
1000007c8: 90000056    	adrp	x22, 0x100008000 <dyld_stub_binder+0x100008000>
1000007cc: 910202d6    	add	x22, x22, #0x80
1000007d0: 14000018    	b	0x100000830 <_main+0x168>
1000007d4: d37802ee    	ubfiz	x14, x23, #8, #1
1000007d8: aa1801ce    	orr	x14, x14, x24
1000007dc: f86e7ace    	ldr	x14, [x22, x14, lsl #3]
1000007e0: f900115a    	str	x26, [x10, #0x20]
1000007e4: 8b0201c2    	add	x2, x14, x2
1000007e8: 52884861    	mov	w1, #0x4243             ; =16963
1000007ec: 72a001e1    	movk	w1, #0xf, lsl #16
1000007f0: 9b01396b    	madd	x11, x11, x1, x14
1000007f4: d291fcae    	mov	x14, #0x8fe5            ; =36837
1000007f8: f2a2544e    	movk	x14, #0x12a2, lsl #16
1000007fc: f2cbe62e    	movk	x14, #0x5f31, lsl #32
100000800: f2f12e0e    	movk	x14, #0x8970, lsl #48
100000804: 9b4e7d6e    	smulh	x14, x11, x14
100000808: 8b0b01ce    	add	x14, x14, x11
10000080c: 935dfdc1    	asr	x1, x14, #29
100000810: 8b4efc2e    	add	x14, x1, x14, lsr #63
100000814: 529940e1    	mov	w1, #0xca07             ; =51719
100000818: 72a77341    	movk	w1, #0x3b9a, lsl #16
10000081c: 9b01adcb    	msub	x11, x14, x1, x11
100000820: a9002d42    	stp	x2, x11, [x10]
100000824: 91000508    	add	x8, x8, #0x1
100000828: f106411f    	cmp	x8, #0x190
10000082c: 54001120    	b.eq	0x100000a50 <_main+0x388>
100000830: d2800019    	mov	x25, #0x0               ; =0
100000834: 1b0931ad    	madd	w13, w13, w9, w12
100000838: 120079a1    	and	w1, w13, #0x7fffffff
10000083c: 5290a3ee    	mov	w14, #0x851f            ; =34079
100000840: 72aa3d6e    	movk	w14, #0x51eb, lsl #16
100000844: 9bae7c23    	umull	x3, w1, w14
100000848: d365fc63    	lsr	x3, x3, #37
10000084c: 1b0f8461    	msub	w1, w3, w15, w1
100000850: 1101e037    	add	w23, w1, #0x78
100000854: 1b0931ad    	madd	w13, w13, w9, w12
100000858: 924079ad    	and	x13, x13, #0x7fffffff
10000085c: 9bae7da1    	umull	x1, w13, w14
100000860: d365fc21    	lsr	x1, x1, #37
100000864: 1b0fb421    	msub	w1, w1, w15, w13
100000868: 1101e038    	add	w24, w1, #0x78
10000086c: d37d7ee1    	ubfiz	x1, x23, #3, #32
100000870: 9b0931a3    	madd	x3, x13, x9, x12
100000874: 9240786d    	and	x13, x3, #0x7fffffff
100000878: f120033f    	cmp	x25, #0x800
10000087c: 54001660    	b.eq	0x100000b48 <_main+0x480>
100000880: d3504863    	ubfx	x3, x3, #16, #3
100000884: 91018463    	add	x3, x3, #0x61
100000888: 8b190285    	add	x5, x20, x25
10000088c: f90030a3    	str	x3, [x5, #0x60]
100000890: 91002339    	add	x25, x25, #0x8
100000894: eb19003f    	cmp	x1, x25
100000898: 54fffec1    	b.ne	0x100000870 <_main+0x1a8>
10000089c: d2800001    	mov	x1, #0x0                ; =0
1000008a0: 14000009    	b	0x1000008c4 <_main+0x1fc>
1000008a4: f104003f    	cmp	x1, #0x100
1000008a8: 540016e2    	b.hs	0x100000b84 <_main+0x4bc>
1000008ac: d3504863    	ubfx	x3, x3, #16, #3
1000008b0: 91018463    	add	x3, x3, #0x61
1000008b4: f8217803    	str	x3, [x0, x1, lsl #3]
1000008b8: 91000421    	add	x1, x1, #0x1
1000008bc: eb01031f    	cmp	x24, x1
1000008c0: 540001c0    	b.eq	0x1000008f8 <_main+0x230>
1000008c4: 9b0931a3    	madd	x3, x13, x9, x12
1000008c8: 9240786d    	and	x13, x3, #0x7fffffff
1000008cc: eb17003f    	cmp	x1, x23
1000008d0: 54fffea2    	b.hs	0x1000008a4 <_main+0x1dc>
1000008d4: 1b107da5    	mul	w5, w13, w16
1000008d8: 6b1100bf    	cmp	w5, w17
1000008dc: 54fffe82    	b.hs	0x1000008ac <_main+0x1e4>
1000008e0: 8b010e83    	add	x3, x20, x1, lsl #3
1000008e4: f9403063    	ldr	x3, [x3, #0x60]
1000008e8: f8217803    	str	x3, [x0, x1, lsl #3]
1000008ec: 91000421    	add	x1, x1, #0x1
1000008f0: eb01031f    	cmp	x24, x1
1000008f4: 54fffe81    	b.ne	0x1000008c4 <_main+0x1fc>
1000008f8: b000004e    	adrp	x14, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
1000008fc: f90451cd    	str	x13, [x14, #0x8a0]
100000900: d1000701    	sub	x1, x24, #0x1
100000904: f108003f    	cmp	x1, #0x200
100000908: 5280400e    	mov	w14, #0x200             ; =512
10000090c: 9a8e3023    	csel	x3, x1, x14, lo
100000910: 91000461    	add	x1, x3, #0x1
100000914: f2400825    	ands	x5, x1, #0x7
100000918: 9a850085    	csel	x5, x4, x5, eq
10000091c: cb050021    	sub	x1, x1, x5
100000920: aa2303e3    	mvn	x3, x3
100000924: 8b050063    	add	x3, x3, x5
100000928: 90000045    	adrp	x5, 0x100008000 <dyld_stub_binder+0x100008000>
10000092c: 910280a5    	add	x5, x5, #0xa0
100000930: 4ea31c64    	mov.16b	v4, v3
100000934: 4ee08485    	add.2d	v5, v4, v0
100000938: 4ee18486    	add.2d	v6, v4, v1
10000093c: 4ee28487    	add.2d	v7, v4, v2
100000940: ad3f14a4    	stp	q4, q5, [x5, #-0x20]
100000944: ac821ca6    	stp	q6, q7, [x5], #0x40
100000948: 4e080c85    	dup.2d	v5, x4
10000094c: 4ee58484    	add.2d	v4, v4, v5
100000950: b1002063    	adds	x3, x3, #0x8
100000954: 54ffff01    	b.ne	0x100000934 <_main+0x26c>
100000958: f108003f    	cmp	x1, #0x200
10000095c: 54001060    	b.eq	0x100000b68 <_main+0x4a0>
100000960: f8217ac1    	str	x1, [x22, x1, lsl #3]
100000964: 91000421    	add	x1, x1, #0x1
100000968: eb01031f    	cmp	x24, x1
10000096c: 54ffff61    	b.ne	0x100000958 <_main+0x290>
100000970: d280001b    	mov	x27, #0x0               ; =0
100000974: d37df319    	lsl	x25, x24, #3
100000978: f8396ad8    	str	x24, [x22, x25]
10000097c: 52800021    	mov	w1, #0x1                ; =1
100000980: d280001c    	mov	x28, #0x0               ; =0
100000984: d280001e    	mov	x30, #0x0               ; =0
100000988: 8b1b0e85    	add	x5, x20, x27, lsl #3
10000098c: aa0103fb    	mov	x27, x1
100000990: d3750023    	ubfiz	x3, x1, #11, #1
100000994: cb0302c1    	sub	x1, x22, x3
100000998: 91200033    	add	x19, x1, #0x800
10000099c: 5280ff01    	mov	w1, #0x7f8              ; =2040
1000009a0: b3750361    	bfi	x1, x27, #11, #1
1000009a4: 8b0302c3    	add	x3, x22, x3
1000009a8: 91002063    	add	x3, x3, #0x8
1000009ac: f94030ba    	ldr	x26, [x5, #0x60]
1000009b0: d3780365    	ubfiz	x5, x27, #8, #1
1000009b4: f8257adb    	str	x27, [x22, x5, lsl #3]
1000009b8: eb1c003f    	cmp	x1, x28
1000009bc: 54000a60    	b.eq	0x100000b08 <_main+0x440>
1000009c0: f120039f    	cmp	x28, #0x800
1000009c4: 54000b20    	b.eq	0x100000b28 <_main+0x460>
1000009c8: ca0503c6    	eor	x6, x30, x5
1000009cc: f107fcdf    	cmp	x6, #0x1ff
1000009d0: 540009c0    	b.eq	0x100000b08 <_main+0x440>
1000009d4: 8b1c0266    	add	x6, x19, x28
1000009d8: f94004c6    	ldr	x6, [x6, #0x8]
1000009dc: 8b1c0067    	add	x7, x3, x28
1000009e0: f85f80e7    	ldur	x7, [x7, #-0x8]
1000009e4: f87c6a75    	ldr	x21, [x19, x28]
1000009e8: f87c680e    	ldr	x14, [x0, x28]
1000009ec: eb0700df    	cmp	x6, x7
1000009f0: 9a87b0c6    	csel	x6, x6, x7, lt
1000009f4: 910004c7    	add	x7, x6, #0x1
1000009f8: eb0e035f    	cmp	x26, x14
1000009fc: 9a9506ae    	cinc	x14, x21, ne
100000a00: eb0e00ff    	cmp	x7, x14
100000a04: 9a86a5ce    	csinc	x14, x14, x6, ge
100000a08: f83c686e    	str	x14, [x3, x28]
100000a0c: 9100239c    	add	x28, x28, #0x8
100000a10: 910007de    	add	x30, x30, #0x1
100000a14: eb1c033f    	cmp	x25, x28
100000a18: 54fffd01    	b.ne	0x1000009b8 <_main+0x2f0>
100000a1c: eb17037f    	cmp	x27, x23
100000a20: 54ffeda0    	b.eq	0x1000007d4 <_main+0x10c>
100000a24: 91000761    	add	x1, x27, #0x1
100000a28: f104043f    	cmp	x1, #0x101
100000a2c: 54fffaa1    	b.ne	0x100000980 <_main+0x2b8>
100000a30: b0000048    	adrp	x8, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000a34: 9122e108    	add	x8, x8, #0x8b8
100000a38: a9006117    	stp	x23, x24, [x8]
100000a3c: f900091a    	str	x26, [x8, #0x10]
100000a40: b0000000    	adrp	x0, 0x100001000 <_posix.write+0x110>
100000a44: 91124400    	add	x0, x0, #0x491
100000a48: 52801121    	mov	w1, #0x89               ; =137
100000a4c: 9400005a    	bl	0x100000bb4 <_debug.simple_panic.call>
100000a50: b0000053    	adrp	x19, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000a54: 9122c273    	add	x19, x19, #0x8b0
100000a58: a900e277    	stp	x23, x24, [x19, #0x8]
100000a5c: 910003f4    	mov	x20, sp
100000a60: d10203a0    	sub	x0, x29, #0x80
100000a64: 910003e1    	mov	x1, sp
100000a68: 9400005e    	bl	0x100000be0 <_fmt.bufPrint__anon_2864>
100000a6c: d10203b5    	sub	x21, x29, #0x80
100000a70: 794022a8    	ldrh	w8, [x21, #0x10]
100000a74: a9402aa9    	ldp	x9, x10, [x21]
100000a78: 7100011f    	cmp	w8, #0x0
100000a7c: 9a940122    	csel	x2, x9, x20, eq
100000a80: 9a9f0143    	csel	x3, x10, xzr, eq
100000a84: d101a3a0    	sub	x0, x29, #0x68
100000a88: 52800021    	mov	w1, #0x1                ; =1
100000a8c: 94000119    	bl	0x100000ef0 <_posix.write>
100000a90: 794042a8    	ldrh	w8, [x21, #0x20]
100000a94: f9400ea9    	ldr	x9, [x21, #0x18]
100000a98: 7100011f    	cmp	w8, #0x0
100000a9c: 9a9f0128    	csel	x8, x9, xzr, eq
100000aa0: f9400262    	ldr	x2, [x19]
100000aa4: d10203a0    	sub	x0, x29, #0x80
100000aa8: 910003e1    	mov	x1, sp
100000aac: 9400004d    	bl	0x100000be0 <_fmt.bufPrint__anon_2864>
100000ab0: 794022a8    	ldrh	w8, [x21, #0x10]
100000ab4: a9402aa9    	ldp	x9, x10, [x21]
100000ab8: 7100011f    	cmp	w8, #0x0
100000abc: 9a940122    	csel	x2, x9, x20, eq
100000ac0: 9a9f0143    	csel	x3, x10, xzr, eq
100000ac4: d101a3a0    	sub	x0, x29, #0x68
100000ac8: 52800021    	mov	w1, #0x1                ; =1
100000acc: 94000109    	bl	0x100000ef0 <_posix.write>
100000ad0: 794042a8    	ldrh	w8, [x21, #0x20]
100000ad4: f9400ea9    	ldr	x9, [x21, #0x18]
100000ad8: 7100011f    	cmp	w8, #0x0
100000adc: 9a9f0128    	csel	x8, x9, xzr, eq
100000ae0: 52800000    	mov	w0, #0x0                ; =0
100000ae4: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
100000ae8: 9100c3ff    	add	sp, sp, #0x30
100000aec: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100000af0: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100000af4: a94357f6    	ldp	x22, x21, [sp, #0x30]
100000af8: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100000afc: a94167fa    	ldp	x26, x25, [sp, #0x10]
100000b00: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100000b04: d65f03c0    	ret
100000b08: b0000048    	adrp	x8, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000b0c: 9122e108    	add	x8, x8, #0x8b8
100000b10: a9006117    	stp	x23, x24, [x8]
100000b14: f900091a    	str	x26, [x8, #0x10]
100000b18: b0000000    	adrp	x0, 0x100001000 <_posix.write+0x110>
100000b1c: 91146c00    	add	x0, x0, #0x51b
100000b20: 52801141    	mov	w1, #0x8a               ; =138
100000b24: 94000024    	bl	0x100000bb4 <_debug.simple_panic.call>
100000b28: b0000048    	adrp	x8, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000b2c: 9122e108    	add	x8, x8, #0x8b8
100000b30: a9006117    	stp	x23, x24, [x8]
100000b34: f900091a    	str	x26, [x8, #0x10]
100000b38: b0000000    	adrp	x0, 0x100001000 <_posix.write+0x110>
100000b3c: 9119bc00    	add	x0, x0, #0x66f
100000b40: 52801141    	mov	w1, #0x8a               ; =138
100000b44: 9400001c    	bl	0x100000bb4 <_debug.simple_panic.call>
100000b48: b0000048    	adrp	x8, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000b4c: 91228108    	add	x8, x8, #0x8a0
100000b50: a901e117    	stp	x23, x24, [x8, #0x18]
100000b54: f900010d    	str	x13, [x8]
100000b58: b0000000    	adrp	x0, 0x100001000 <_posix.write+0x110>
100000b5c: 91124400    	add	x0, x0, #0x491
100000b60: 52801121    	mov	w1, #0x89               ; =137
100000b64: 94000014    	bl	0x100000bb4 <_debug.simple_panic.call>
100000b68: b0000048    	adrp	x8, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000b6c: 9122e108    	add	x8, x8, #0x8b8
100000b70: a9006117    	stp	x23, x24, [x8]
100000b74: b0000000    	adrp	x0, 0x100001000 <_posix.write+0x110>
100000b78: 91146c00    	add	x0, x0, #0x51b
100000b7c: 52801141    	mov	w1, #0x8a               ; =138
100000b80: 9400000d    	bl	0x100000bb4 <_debug.simple_panic.call>
100000b84: b0000048    	adrp	x8, 0x100009000 <_output_emitted.main_module.__koru_grid_DP+0xf80>
100000b88: 91228108    	add	x8, x8, #0x8a0
100000b8c: a901e117    	stp	x23, x24, [x8, #0x18]
100000b90: f900010d    	str	x13, [x8]
100000b94: b0000000    	adrp	x0, 0x100001000 <_posix.write+0x110>
100000b98: 9119bc00    	add	x0, x0, #0x66f
100000b9c: 52801141    	mov	w1, #0x8a               ; =138
100000ba0: 94000005    	bl	0x100000bb4 <_debug.simple_panic.call>

0000000100000ba4 <_start.noopSigHandler>:
100000ba4: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000ba8: 910003fd    	mov	x29, sp
100000bac: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000bb0: d65f03c0    	ret

0000000100000bb4 <_debug.simple_panic.call>:
100000bb4: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100000bb8: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000bbc: 910043fd    	add	x29, sp, #0x10
100000bc0: aa0103f3    	mov	x19, x1
100000bc4: aa0003f4    	mov	x20, x0
100000bc8: 94000094    	bl	0x100000e18 <_debug.lockStdErr>
100000bcc: 52800040    	mov	w0, #0x2                ; =2
100000bd0: aa1403e1    	mov	x1, x20
100000bd4: aa1303e2    	mov	x2, x19
100000bd8: 940000ad    	bl	0x100000e8c <_fs.File.writeAll>
100000bdc: d4200020    	brk	#0x1

0000000100000be0 <_fmt.bufPrint__anon_2864>:
100000be0: d10343ff    	sub	sp, sp, #0xd0
100000be4: a9095ff8    	stp	x24, x23, [sp, #0x90]
100000be8: a90a57f6    	stp	x22, x21, [sp, #0xa0]
100000bec: a90b4ff4    	stp	x20, x19, [sp, #0xb0]
100000bf0: a90c7bfd    	stp	x29, x30, [sp, #0xc0]
100000bf4: 910303fd    	add	x29, sp, #0xc0
100000bf8: aa0003f3    	mov	x19, x0
100000bfc: 90000048    	adrp	x8, 0x100008000 <dyld_stub_binder+0x100008000>
100000c00: 91010108    	add	x8, x8, #0x40
100000c04: a90087e8    	stp	x8, x1, [sp, #0x8]
100000c08: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000c0c: 3dc0c900    	ldr	q0, [x8, #0x320]
100000c10: 3c8183e0    	stur	q0, [sp, #0x18]
100000c14: f100005f    	cmp	x2, #0x0
100000c18: da825448    	cneg	x8, x2, mi
100000c1c: b0000009    	adrp	x9, 0x100001000 <_posix.write+0x110>
100000c20: 91169929    	add	x9, x9, #0x5a6
100000c24: f101911f    	cmp	x8, #0x64
100000c28: 540003c3    	b.lo	0x100000ca0 <_fmt.bufPrint__anon_2864+0xc0>
100000c2c: 528007ea    	mov	w10, #0x3f              ; =63
100000c30: d29eb86b    	mov	x11, #0xf5c3            ; =62915
100000c34: f2ab850b    	movk	x11, #0x5c28, lsl #16
100000c38: f2d851eb    	movk	x11, #0xc28f, lsl #32
100000c3c: f2e51eab    	movk	x11, #0x28f5, lsl #48
100000c40: 52800c8c    	mov	w12, #0x64              ; =100
100000c44: 9100a3ed    	add	x13, sp, #0x28
100000c48: aa0803ee    	mov	x14, x8
100000c4c: d342fd08    	lsr	x8, x8, #2
100000c50: 9bcb7d08    	umulh	x8, x8, x11
100000c54: d342fd08    	lsr	x8, x8, #2
100000c58: 9b0cb90f    	msub	x15, x8, x12, x14
100000c5c: 786f792f    	ldrh	w15, [x9, x15, lsl #1]
100000c60: 782a69af    	strh	w15, [x13, x10]
100000c64: d100094a    	sub	x10, x10, #0x2
100000c68: d344fdce    	lsr	x14, x14, #4
100000c6c: f109c1df    	cmp	x14, #0x270
100000c70: 54fffec8    	b.hi	0x100000c48 <_fmt.bufPrint__anon_2864+0x68>
100000c74: 9100094a    	add	x10, x10, #0x2
100000c78: f100251f    	cmp	x8, #0x9
100000c7c: 54000189    	b.ls	0x100000cac <_fmt.bufPrint__anon_2864+0xcc>
100000c80: d100094a    	sub	x10, x10, #0x2
100000c84: 78687928    	ldrh	w8, [x9, x8, lsl #1]
100000c88: 9100a3e9    	add	x9, sp, #0x28
100000c8c: 782a6928    	strh	w8, [x9, x10]
100000c90: b7f80182    	tbnz	x2, #0x3f, 0x100000cc0 <_fmt.bufPrint__anon_2864+0xe0>
100000c94: f101055f    	cmp	x10, #0x41
100000c98: 54000200    	b.eq	0x100000cd8 <_fmt.bufPrint__anon_2864+0xf8>
100000c9c: 14000032    	b	0x100000d64 <_fmt.bufPrint__anon_2864+0x184>
100000ca0: 5280082a    	mov	w10, #0x41              ; =65
100000ca4: f100251f    	cmp	x8, #0x9
100000ca8: 54fffec8    	b.hi	0x100000c80 <_fmt.bufPrint__anon_2864+0xa0>
100000cac: d100054a    	sub	x10, x10, #0x1
100000cb0: 321c0508    	orr	w8, w8, #0x30
100000cb4: 9100a3e9    	add	x9, sp, #0x28
100000cb8: 382a6928    	strb	w8, [x9, x10]
100000cbc: b6fffec2    	tbz	x2, #0x3f, 0x100000c94 <_fmt.bufPrint__anon_2864+0xb4>
100000cc0: d100054a    	sub	x10, x10, #0x1
100000cc4: 9100a3e8    	add	x8, sp, #0x28
100000cc8: 528005a9    	mov	w9, #0x2d               ; =45
100000ccc: 382a6909    	strb	w9, [x8, x10]
100000cd0: f101055f    	cmp	x10, #0x41
100000cd4: 54000481    	b.ne	0x100000d64 <_fmt.bufPrint__anon_2864+0x184>
100000cd8: b0000014    	adrp	x20, 0x100001000 <_posix.write+0x110>
100000cdc: 91124294    	add	x20, x20, #0x490
100000ce0: 52800035    	mov	w21, #0x1               ; =1
100000ce4: a941a3e9    	ldp	x9, x8, [sp, #0x18]
100000ce8: eb09011f    	cmp	x8, x9
100000cec: 54000203    	b.lo	0x100000d2c <_fmt.bufPrint__anon_2864+0x14c>
100000cf0: f94007e8    	ldr	x8, [sp, #0x8]
100000cf4: f9400109    	ldr	x9, [x8]
100000cf8: a93c57b4    	stp	x20, x21, [x29, #-0x40]
100000cfc: 9100a3e8    	add	x8, sp, #0x28
100000d00: 910023e0    	add	x0, sp, #0x8
100000d04: d10103a1    	sub	x1, x29, #0x40
100000d08: 52800022    	mov	w2, #0x1                ; =1
100000d0c: 52800023    	mov	w3, #0x1                ; =1
100000d10: d63f0120    	blr	x9
100000d14: 794063e8    	ldrh	w8, [sp, #0x30]
100000d18: 35000728    	cbnz	w8, 0x100000dfc <_fmt.bufPrint__anon_2864+0x21c>
100000d1c: f94017e8    	ldr	x8, [sp, #0x28]
100000d20: b4fffe28    	cbz	x8, 0x100000ce4 <_fmt.bufPrint__anon_2864+0x104>
100000d24: f94013e8    	ldr	x8, [sp, #0x20]
100000d28: 14000006    	b	0x100000d40 <_fmt.bufPrint__anon_2864+0x160>
100000d2c: f9400be9    	ldr	x9, [sp, #0x10]
100000d30: 5280014a    	mov	w10, #0xa               ; =10
100000d34: 3828692a    	strb	w10, [x9, x8]
100000d38: f94013e8    	ldr	x8, [sp, #0x20]
100000d3c: 91000508    	add	x8, x8, #0x1
100000d40: f9400be9    	ldr	x9, [sp, #0x10]
100000d44: 7900227f    	strh	wzr, [x19, #0x10]
100000d48: a9002269    	stp	x9, x8, [x19]
100000d4c: a94c7bfd    	ldp	x29, x30, [sp, #0xc0]
100000d50: a94b4ff4    	ldp	x20, x19, [sp, #0xb0]
100000d54: a94a57f6    	ldp	x22, x21, [sp, #0xa0]
100000d58: a9495ff8    	ldp	x24, x23, [sp, #0x90]
100000d5c: 910343ff    	add	sp, sp, #0xd0
100000d60: d65f03c0    	ret
100000d64: d2800015    	mov	x21, #0x0               ; =0
100000d68: 9100a3e8    	add	x8, sp, #0x28
100000d6c: 8b0a0116    	add	x22, x8, x10
100000d70: 52800828    	mov	w8, #0x41               ; =65
100000d74: cb0a0117    	sub	x23, x8, x10
100000d78: 8b1502c1    	add	x1, x22, x21
100000d7c: a941a3e9    	ldp	x9, x8, [sp, #0x18]
100000d80: cb1502f4    	sub	x20, x23, x21
100000d84: 8b14010a    	add	x10, x8, x20
100000d88: eb09015f    	cmp	x10, x9
100000d8c: 54000188    	b.hi	0x100000dbc <_fmt.bufPrint__anon_2864+0x1dc>
100000d90: f9400be9    	ldr	x9, [sp, #0x10]
100000d94: 8b080120    	add	x0, x9, x8
100000d98: aa1403e2    	mov	x2, x20
100000d9c: 9400012d    	bl	0x100001250 <dyld_stub_binder+0x100001250>
100000da0: f94013e8    	ldr	x8, [sp, #0x20]
100000da4: 8b140108    	add	x8, x8, x20
100000da8: f90013e8    	str	x8, [sp, #0x20]
100000dac: 8b150295    	add	x21, x20, x21
100000db0: eb1702bf    	cmp	x21, x23
100000db4: 54fffe23    	b.lo	0x100000d78 <_fmt.bufPrint__anon_2864+0x198>
100000db8: 17ffffc8    	b	0x100000cd8 <_fmt.bufPrint__anon_2864+0xf8>
100000dbc: f94007e8    	ldr	x8, [sp, #0x8]
100000dc0: f9400109    	ldr	x9, [x8]
100000dc4: a93b53a1    	stp	x1, x20, [x29, #-0x50]
100000dc8: d10103a8    	sub	x8, x29, #0x40
100000dcc: 910023e0    	add	x0, sp, #0x8
100000dd0: d10143a1    	sub	x1, x29, #0x50
100000dd4: 52800022    	mov	w2, #0x1                ; =1
100000dd8: 52800023    	mov	w3, #0x1                ; =1
100000ddc: d63f0120    	blr	x9
100000de0: 785c83a8    	ldurh	w8, [x29, #-0x38]
100000de4: 350000c8    	cbnz	w8, 0x100000dfc <_fmt.bufPrint__anon_2864+0x21c>
100000de8: f85c03b4    	ldur	x20, [x29, #-0x40]
100000dec: 8b150295    	add	x21, x20, x21
100000df0: eb1702bf    	cmp	x21, x23
100000df4: 54fffc23    	b.lo	0x100000d78 <_fmt.bufPrint__anon_2864+0x198>
100000df8: 17ffffb8    	b	0x100000cd8 <_fmt.bufPrint__anon_2864+0xf8>
100000dfc: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000e00: 9111e108    	add	x8, x8, #0x478
100000e04: 3dc00100    	ldr	q0, [x8]
100000e08: 3d800260    	str	q0, [x19]
100000e0c: 52800028    	mov	w8, #0x1                ; =1
100000e10: f9000a68    	str	x8, [x19, #0x10]
100000e14: 17ffffce    	b	0x100000d4c <_fmt.bufPrint__anon_2864+0x16c>

0000000100000e18 <_debug.lockStdErr>:
100000e18: d10103ff    	sub	sp, sp, #0x40
100000e1c: a90157f6    	stp	x22, x21, [sp, #0x10]
100000e20: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000e24: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000e28: 9100c3fd    	add	x29, sp, #0x30
100000e2c: 910023e1    	add	x1, sp, #0x8
100000e30: d2800000    	mov	x0, #0x0                ; =0
100000e34: 94000116    	bl	0x10000128c <dyld_stub_binder+0x10000128c>
100000e38: f94007f4    	ldr	x20, [sp, #0x8]
100000e3c: 90000048    	adrp	x8, 0x100008000 <dyld_stub_binder+0x100008000>
100000e40: f9403508    	ldr	x8, [x8, #0x68]
100000e44: 90000053    	adrp	x19, 0x100008000 <dyld_stub_binder+0x100008000>
100000e48: eb14011f    	cmp	x8, x20
100000e4c: 54000081    	b.ne	0x100000e5c <_debug.lockStdErr+0x44>
100000e50: f9403a68    	ldr	x8, [x19, #0x70]
100000e54: 91000508    	add	x8, x8, #0x1
100000e58: 14000007    	b	0x100000e74 <_debug.lockStdErr+0x5c>
100000e5c: 90000055    	adrp	x21, 0x100008000 <dyld_stub_binder+0x100008000>
100000e60: 9101a2b5    	add	x21, x21, #0x68
100000e64: 910042a0    	add	x0, x21, #0x10
100000e68: 94000106    	bl	0x100001280 <dyld_stub_binder+0x100001280>
100000e6c: f90002b4    	str	x20, [x21]
100000e70: 52800028    	mov	w8, #0x1                ; =1
100000e74: f9003a68    	str	x8, [x19, #0x70]
100000e78: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000e7c: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000e80: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000e84: 910103ff    	add	sp, sp, #0x40
100000e88: d65f03c0    	ret

0000000100000e8c <_fs.File.writeAll>:
100000e8c: d10103ff    	sub	sp, sp, #0x40
100000e90: a90157f6    	stp	x22, x21, [sp, #0x10]
100000e94: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000e98: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000e9c: 9100c3fd    	add	x29, sp, #0x30
100000ea0: aa0203f3    	mov	x19, x2
100000ea4: aa0103f4    	mov	x20, x1
100000ea8: aa0003f5    	mov	x21, x0
100000eac: d2800016    	mov	x22, #0x0               ; =0
100000eb0: cb160263    	sub	x3, x19, x22
100000eb4: 910003e0    	mov	x0, sp
100000eb8: 8b160282    	add	x2, x20, x22
100000ebc: aa1503e1    	mov	x1, x21
100000ec0: 9400000c    	bl	0x100000ef0 <_posix.write>
100000ec4: f94003e8    	ldr	x8, [sp]
100000ec8: 794013e9    	ldrh	w9, [sp, #0x8]
100000ecc: 8b160116    	add	x22, x8, x22
100000ed0: 7100013f    	cmp	w9, #0x0
100000ed4: fa5302c2    	ccmp	x22, x19, #0x2, eq
100000ed8: 54fffec3    	b.lo	0x100000eb0 <_fs.File.writeAll+0x24>
100000edc: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000ee0: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000ee4: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000ee8: 910103ff    	add	sp, sp, #0x40
100000eec: d65f03c0    	ret

0000000100000ef0 <_posix.write>:
100000ef0: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100000ef4: a90157f6    	stp	x22, x21, [sp, #0x10]
100000ef8: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000efc: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000f00: 9100c3fd    	add	x29, sp, #0x30
100000f04: aa0003f3    	mov	x19, x0
100000f08: b4000363    	cbz	x3, 0x100000f74 <_posix.write+0x84>
100000f0c: aa0203f4    	mov	x20, x2
100000f10: aa0103f5    	mov	x21, x1
100000f14: 12b00008    	mov	w8, #0x7fffffff         ; =2147483647
100000f18: eb08007f    	cmp	x3, x8
100000f1c: 9a883076    	csel	x22, x3, x8, lo
100000f20: b0000018    	adrp	x24, 0x100001000 <_posix.write+0x110>
100000f24: 9110c318    	add	x24, x24, #0x430
100000f28: aa1503e0    	mov	x0, x21
100000f2c: aa1403e1    	mov	x1, x20
100000f30: aa1603e2    	mov	x2, x22
100000f34: 940000d0    	bl	0x100001274 <dyld_stub_binder+0x100001274>
100000f38: aa0003f7    	mov	x23, x0
100000f3c: b100041f    	cmn	x0, #0x1
100000f40: 54000141    	b.ne	0x100000f68 <_posix.write+0x78>
100000f44: 940000c9    	bl	0x100001268 <dyld_stub_binder+0x100001268>
100000f48: b9400008    	ldr	w8, [x0]
100000f4c: 12003d09    	and	w9, w8, #0xffff
100000f50: 7101153f    	cmp	w9, #0x45
100000f54: 540007a8    	b.hi	0x100001048 <_posix.write+0x158>
100000f58: 10fffe89    	adr	x9, 0x100000f28 <_posix.write+0x38>
100000f5c: 38686b0a    	ldrb	w10, [x24, x8]
100000f60: 8b0a0929    	add	x9, x9, x10, lsl #2
100000f64: d61f0120    	br	x9
100000f68: 7900127f    	strh	wzr, [x19, #0x8]
100000f6c: f9000277    	str	x23, [x19]
100000f70: 14000038    	b	0x100001050 <_posix.write+0x160>
100000f74: a9007e7f    	stp	xzr, xzr, [x19]
100000f78: 1400002f    	b	0x100001034 <_posix.write+0x144>
100000f7c: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000f80: 910e0108    	add	x8, x8, #0x380
100000f84: 1400002a    	b	0x10000102c <_posix.write+0x13c>
100000f88: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000f8c: 910fc108    	add	x8, x8, #0x3f0
100000f90: 14000027    	b	0x10000102c <_posix.write+0x13c>
100000f94: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000f98: 910c4108    	add	x8, x8, #0x310
100000f9c: 14000024    	b	0x10000102c <_posix.write+0x13c>
100000fa0: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fa4: 910d8108    	add	x8, x8, #0x360
100000fa8: 14000021    	b	0x10000102c <_posix.write+0x13c>
100000fac: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fb0: 910cc108    	add	x8, x8, #0x330
100000fb4: 1400001e    	b	0x10000102c <_posix.write+0x13c>
100000fb8: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fbc: 910e4108    	add	x8, x8, #0x390
100000fc0: 1400001b    	b	0x10000102c <_posix.write+0x13c>
100000fc4: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fc8: 910e8108    	add	x8, x8, #0x3a0
100000fcc: 14000018    	b	0x10000102c <_posix.write+0x13c>
100000fd0: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fd4: 910ec108    	add	x8, x8, #0x3b0
100000fd8: 14000015    	b	0x10000102c <_posix.write+0x13c>
100000fdc: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fe0: 910f0108    	add	x8, x8, #0x3c0
100000fe4: 14000012    	b	0x10000102c <_posix.write+0x13c>
100000fe8: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000fec: 91100108    	add	x8, x8, #0x400
100000ff0: 1400000f    	b	0x10000102c <_posix.write+0x13c>
100000ff4: b0000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100000ff8: 910d0108    	add	x8, x8, #0x340
100000ffc: 1400000c    	b	0x10000102c <_posix.write+0x13c>
100001000: 90000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100001004: 910dc108    	add	x8, x8, #0x370
100001008: 14000009    	b	0x10000102c <_posix.write+0x13c>
10000100c: 90000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100001010: 910f8108    	add	x8, x8, #0x3e0
100001014: 14000006    	b	0x10000102c <_posix.write+0x13c>
100001018: 90000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
10000101c: 910f4108    	add	x8, x8, #0x3d0
100001020: 14000003    	b	0x10000102c <_posix.write+0x13c>
100001024: 90000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100001028: 910d4108    	add	x8, x8, #0x350
10000102c: 3dc00100    	ldr	q0, [x8]
100001030: 3d800260    	str	q0, [x19]
100001034: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100001038: a9424ff4    	ldp	x20, x19, [sp, #0x20]
10000103c: a94157f6    	ldp	x22, x21, [sp, #0x10]
100001040: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100001044: d65f03c0    	ret
100001048: 52800268    	mov	w8, #0x13               ; =19
10000104c: 79001268    	strh	w8, [x19, #0x8]
100001050: 17fffff9    	b	0x100001034 <_posix.write+0x144>

0000000100001054 <_Io.Writer.fixedDrain>:
100001054: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100001058: a90167fa    	stp	x26, x25, [sp, #0x10]
10000105c: a9025ff8    	stp	x24, x23, [sp, #0x20]
100001060: a90357f6    	stp	x22, x21, [sp, #0x30]
100001064: a9044ff4    	stp	x20, x19, [sp, #0x40]
100001068: a9057bfd    	stp	x29, x30, [sp, #0x50]
10000106c: 910143fd    	add	x29, sp, #0x50
100001070: aa0803f3    	mov	x19, x8
100001074: b40007e2    	cbz	x2, 0x100001170 <_Io.Writer.fixedDrain+0x11c>
100001078: aa0103f5    	mov	x21, x1
10000107c: aa0003f4    	mov	x20, x0
100001080: f1000457    	subs	x23, x2, #0x1
100001084: 540006e0    	b.eq	0x100001160 <_Io.Writer.fixedDrain+0x10c>
100001088: f9400e88    	ldr	x8, [x20, #0x18]
10000108c: 910022b8    	add	x24, x21, #0x8
100001090: aa1703f9    	mov	x25, x23
100001094: a97feb01    	ldp	x1, x26, [x24, #-0x8]
100001098: a940aa89    	ldp	x9, x10, [x20, #0x8]
10000109c: cb08015b    	sub	x27, x10, x8
1000010a0: eb1b035f    	cmp	x26, x27
1000010a4: 9a9b3356    	csel	x22, x26, x27, lo
1000010a8: 8b080120    	add	x0, x9, x8
1000010ac: aa1603e2    	mov	x2, x22
1000010b0: 94000068    	bl	0x100001250 <dyld_stub_binder+0x100001250>
1000010b4: f9400e88    	ldr	x8, [x20, #0x18]
1000010b8: 8b160108    	add	x8, x8, x22
1000010bc: f9000e88    	str	x8, [x20, #0x18]
1000010c0: eb1b035f    	cmp	x26, x27
1000010c4: 54000448    	b.hi	0x10000114c <_Io.Writer.fixedDrain+0xf8>
1000010c8: 91004318    	add	x24, x24, #0x10
1000010cc: f1000739    	subs	x25, x25, #0x1
1000010d0: 54fffe21    	b.ne	0x100001094 <_Io.Writer.fixedDrain+0x40>
1000010d4: 8b1712a9    	add	x9, x21, x23, lsl #4
1000010d8: f9400538    	ldr	x24, [x9, #0x8]
1000010dc: b40004b8    	cbz	x24, 0x100001170 <_Io.Writer.fixedDrain+0x11c>
1000010e0: f9400135    	ldr	x21, [x9]
1000010e4: a940aa89    	ldp	x9, x10, [x20, #0x8]
1000010e8: 8b080136    	add	x22, x9, x8
1000010ec: cb080157    	sub	x23, x10, x8
1000010f0: f100071f    	cmp	x24, #0x1
1000010f4: 54000121    	b.ne	0x100001118 <_Io.Writer.fixedDrain+0xc4>
1000010f8: 394002a1    	ldrb	w1, [x21]
1000010fc: aa1603e0    	mov	x0, x22
100001100: aa1703e2    	mov	x2, x23
100001104: 94000056    	bl	0x10000125c <dyld_stub_binder+0x10000125c>
100001108: f9400e88    	ldr	x8, [x20, #0x18]
10000110c: 8b170108    	add	x8, x8, x23
100001110: f9000e88    	str	x8, [x20, #0x18]
100001114: 1400000e    	b	0x10000114c <_Io.Writer.fixedDrain+0xf8>
100001118: eb1802f9    	subs	x25, x23, x24
10000111c: 9a978317    	csel	x23, x24, x23, hi
100001120: aa1603e0    	mov	x0, x22
100001124: aa1503e1    	mov	x1, x21
100001128: aa1703e2    	mov	x2, x23
10000112c: 94000049    	bl	0x100001250 <dyld_stub_binder+0x100001250>
100001130: f9400e88    	ldr	x8, [x20, #0x18]
100001134: 8b170108    	add	x8, x8, x23
100001138: f9000e88    	str	x8, [x20, #0x18]
10000113c: 8b1802d6    	add	x22, x22, x24
100001140: aa1903f7    	mov	x23, x25
100001144: ab19031f    	cmn	x24, x25
100001148: 54fffe83    	b.lo	0x100001118 <_Io.Writer.fixedDrain+0xc4>
10000114c: 90000008    	adrp	x8, 0x100001000 <_posix.write+0x110>
100001150: 91108108    	add	x8, x8, #0x420
100001154: 3dc00100    	ldr	q0, [x8]
100001158: 3d800260    	str	q0, [x19]
10000115c: 14000006    	b	0x100001174 <_Io.Writer.fixedDrain+0x120>
100001160: f9400e88    	ldr	x8, [x20, #0x18]
100001164: 8b1712a9    	add	x9, x21, x23, lsl #4
100001168: f9400538    	ldr	x24, [x9, #0x8]
10000116c: b5fffbb8    	cbnz	x24, 0x1000010e0 <_Io.Writer.fixedDrain+0x8c>
100001170: a9007e7f    	stp	xzr, xzr, [x19]
100001174: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100001178: a9444ff4    	ldp	x20, x19, [sp, #0x40]
10000117c: a94357f6    	ldp	x22, x21, [sp, #0x30]
100001180: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100001184: a94167fa    	ldp	x26, x25, [sp, #0x10]
100001188: a8c66ffc    	ldp	x28, x27, [sp], #0x60
10000118c: d65f03c0    	ret

0000000100001190 <_Io.Writer.unimplementedSendFile>:
100001190: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001194: 910003fd    	mov	x29, sp
100001198: 90000009    	adrp	x9, 0x100001000 <_posix.write+0x110>
10000119c: 91104129    	add	x9, x9, #0x410
1000011a0: 3dc00120    	ldr	q0, [x9]
1000011a4: 3d800100    	str	q0, [x8]
1000011a8: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000011ac: d65f03c0    	ret

00000001000011b0 <_Io.Writer.noopFlush>:
1000011b0: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000011b4: 910003fd    	mov	x29, sp
1000011b8: 52800000    	mov	w0, #0x0                ; =0
1000011bc: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000011c0: d65f03c0    	ret

00000001000011c4 <_Io.Writer.failingRebase>:
1000011c4: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000011c8: 910003fd    	mov	x29, sp
1000011cc: 52800280    	mov	w0, #0x14               ; =20
1000011d0: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000011d4: d65f03c0    	ret

00000001000011d8 <_sigemptyset__thunk>:
1000011d8: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
1000011dc: 91091210    	add	x16, x16, #0x244
1000011e0: d61f0200    	br	x16

00000001000011e4 <___error__thunk>:
1000011e4: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
1000011e8: 9109a210    	add	x16, x16, #0x268
1000011ec: d61f0200    	br	x16

00000001000011f0 <_sigaction__thunk>:
1000011f0: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
1000011f4: 9108e210    	add	x16, x16, #0x238
1000011f8: d61f0200    	br	x16

00000001000011fc <_memcpy__thunk>:
1000011fc: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
100001200: 91094210    	add	x16, x16, #0x250
100001204: d61f0200    	br	x16

0000000100001208 <_pthread_threadid_np__thunk>:
100001208: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
10000120c: 910a3210    	add	x16, x16, #0x28c
100001210: d61f0200    	br	x16

0000000100001214 <_os_unfair_lock_lock__thunk>:
100001214: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
100001218: 910a0210    	add	x16, x16, #0x280
10000121c: d61f0200    	br	x16

0000000100001220 <_write__thunk>:
100001220: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
100001224: 9109d210    	add	x16, x16, #0x274
100001228: d61f0200    	br	x16

000000010000122c <_memset__thunk>:
10000122c: 90000010    	adrp	x16, 0x100001000 <_posix.write+0x110>
100001230: 91097210    	add	x16, x16, #0x25c
100001234: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100001238 <__stubs>:
100001238: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
10000123c: f9400210    	ldr	x16, [x16]
100001240: d61f0200    	br	x16
100001244: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001248: f9400610    	ldr	x16, [x16, #0x8]
10000124c: d61f0200    	br	x16
100001250: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001254: f9400a10    	ldr	x16, [x16, #0x10]
100001258: d61f0200    	br	x16
10000125c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001260: f9400e10    	ldr	x16, [x16, #0x18]
100001264: d61f0200    	br	x16
100001268: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
10000126c: f9401210    	ldr	x16, [x16, #0x20]
100001270: d61f0200    	br	x16
100001274: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001278: f9401610    	ldr	x16, [x16, #0x28]
10000127c: d61f0200    	br	x16
100001280: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001284: f9401a10    	ldr	x16, [x16, #0x30]
100001288: d61f0200    	br	x16
10000128c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001290: f9401e10    	ldr	x16, [x16, #0x38]
100001294: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

0000000100001298 <__stub_helper>:
100001298: f0000031    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
10000129c: 91018231    	add	x17, x17, #0x60
1000012a0: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
1000012a4: f0000010    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
1000012a8: f9400210    	ldr	x16, [x16]
1000012ac: d61f0200    	br	x16
1000012b0: 18000050    	ldr	w16, 0x1000012b8 <__stub_helper+0x20>
1000012b4: 17fffff9    	b	0x100001298 <__stub_helper>
1000012b8: 00000000    	udf	#0x0
1000012bc: 18000050    	ldr	w16, 0x1000012c4 <__stub_helper+0x2c>
1000012c0: 17fffff6    	b	0x100001298 <__stub_helper>
1000012c4: 00000000    	udf	#0x0
1000012c8: 18000050    	ldr	w16, 0x1000012d0 <__stub_helper+0x38>
1000012cc: 17fffff3    	b	0x100001298 <__stub_helper>
1000012d0: 00000000    	udf	#0x0
1000012d4: 18000050    	ldr	w16, 0x1000012dc <__stub_helper+0x44>
1000012d8: 17fffff0    	b	0x100001298 <__stub_helper>
1000012dc: 00000000    	udf	#0x0
1000012e0: 18000050    	ldr	w16, 0x1000012e8 <__stub_helper+0x50>
1000012e4: 17ffffed    	b	0x100001298 <__stub_helper>
1000012e8: 00000000    	udf	#0x0
1000012ec: 18000050    	ldr	w16, 0x1000012f4 <__stub_helper+0x5c>
1000012f0: 17ffffea    	b	0x100001298 <__stub_helper>
1000012f4: 00000000    	udf	#0x0
1000012f8: 18000050    	ldr	w16, 0x100001300 <__stub_helper+0x68>
1000012fc: 17ffffe7    	b	0x100001298 <__stub_helper>
100001300: 00000000    	udf	#0x0
100001304: 18000050    	ldr	w16, 0x10000130c <__stub_helper+0x74>
100001308: 17ffffe4    	b	0x100001298 <__stub_helper>
10000130c: 00000000    	udf	#0x0

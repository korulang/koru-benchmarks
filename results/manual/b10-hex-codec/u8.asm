
hex_u8:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001000006c8 <_main>:
1000006c8: 6db83bef    	stp	d15, d14, [sp, #-0x80]!
1000006cc: 6d0133ed    	stp	d13, d12, [sp, #0x10]
1000006d0: 6d022beb    	stp	d11, d10, [sp, #0x20]
1000006d4: 6d0323e9    	stp	d9, d8, [sp, #0x30]
1000006d8: a9045ff8    	stp	x24, x23, [sp, #0x40]
1000006dc: a90557f6    	stp	x22, x21, [sp, #0x50]
1000006e0: a9064ff4    	stp	x20, x19, [sp, #0x60]
1000006e4: a9077bfd    	stp	x29, x30, [sp, #0x70]
1000006e8: 9101c3fd    	add	x29, sp, #0x70
1000006ec: d14043ff    	sub	sp, sp, #0x10, lsl #12  ; =0x10000
1000006f0: d10403ff    	sub	sp, sp, #0x100
1000006f4: d2800008    	mov	x8, #0x0                ; =0
1000006f8: d103e3b4    	sub	x20, x29, #0xf8
1000006fc: f8687849    	ldr	x9, [x2, x8, lsl #3]
100000700: 91000508    	add	x8, x8, #0x1
100000704: b5ffffc9    	cbnz	x9, 0x1000006fc <_main+0x34>
100000708: 2a0003e9    	mov	w9, w0
10000070c: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000710: 9101a14a    	add	x10, x10, #0x68
100000714: a9002541    	stp	x1, x9, [x10]
100000718: d1000508    	sub	x8, x8, #0x1
10000071c: a9012142    	stp	x2, x8, [x10, #0x10]
100000720: b0000008    	adrp	x8, 0x100001000 <_main+0x938>
100000724: 9100b108    	add	x8, x8, #0x2c
100000728: f9003fe8    	str	x8, [sp, #0x78]
10000072c: d10363a0    	sub	x0, x29, #0xd8
100000730: 94000312    	bl	0x100001378 <dyld_stub_binder+0x100001378>
100000734: 3100041f    	cmn	w0, #0x1
100000738: 54000041    	b.ne	0x100000740 <_main+0x78>
10000073c: 94000318    	bl	0x10000139c <dyld_stub_binder+0x10000139c>
100000740: b9402288    	ldr	w8, [x20, #0x20]
100000744: 29107fe8    	stp	w8, wzr, [sp, #0x80]
100000748: 9101e3e1    	add	x1, sp, #0x78
10000074c: 528001a0    	mov	w0, #0xd                ; =13
100000750: d2800002    	mov	x2, #0x0                ; =0
100000754: 94000306    	bl	0x10000136c <dyld_stub_binder+0x10000136c>
100000758: 3100041f    	cmn	w0, #0x1
10000075c: 54000041    	b.ne	0x100000764 <_main+0x9c>
100000760: 9400030f    	bl	0x10000139c <dyld_stub_binder+0x10000139c>
100000764: b0000008    	adrp	x8, 0x100001000 <_main+0x938>
100000768: 3dc10900    	ldr	q0, [x8, #0x420]
10000076c: b0000008    	adrp	x8, 0x100001000 <_main+0x938>
100000770: 3dc10d01    	ldr	q1, [x8, #0x430]
100000774: 90000048    	adrp	x8, 0x100008000 <dyld_stub_binder+0x100008000>
100000778: 91024108    	add	x8, x8, #0x90
10000077c: ad000500    	stp	q0, q1, [x8]
100000780: b0000009    	adrp	x9, 0x100001000 <_main+0x938>
100000784: 3dc11120    	ldr	q0, [x9, #0x440]
100000788: b0000009    	adrp	x9, 0x100001000 <_main+0x938>
10000078c: 3dc11521    	ldr	q1, [x9, #0x450]
100000790: ad010500    	stp	q0, q1, [x8, #0x20]
100000794: b0000009    	adrp	x9, 0x100001000 <_main+0x938>
100000798: fd42e920    	ldr	d0, [x9, #0x5d0]
10000079c: 5289e9c9    	mov	w9, #0x4f4e             ; =20302
1000007a0: 79008909    	strh	w9, [x8, #0x44]
1000007a4: 52800a0a    	mov	w10, #0x50              ; =80
1000007a8: 910a0909    	add	x9, x8, #0x282
1000007ac: 3901190a    	strb	w10, [x8, #0x46]
1000007b0: 5280564a    	mov	w10, #0x2b2             ; =690
1000007b4: 529cd86b    	mov	w11, #0xe6c3            ; =59075
1000007b8: 528008ec    	mov	w12, #0x47              ; =71
1000007bc: bd004100    	str	s0, [x8, #0x40]
1000007c0: 510ac94d    	sub	w13, w10, #0x2b2
1000007c4: 320001ae    	orr	w14, w13, #0x1
1000007c8: 321f01af    	orr	w15, w13, #0x2
1000007cc: 320005b0    	orr	w16, w13, #0x3
1000007d0: 12003db1    	and	w17, w13, #0xffff
1000007d4: 1b0b7e31    	mul	w17, w17, w11
1000007d8: 53167e31    	lsr	w17, w17, #22
1000007dc: 1b0cb62d    	msub	w13, w17, w12, w13
1000007e0: 12003dd1    	and	w17, w14, #0xffff
1000007e4: 1b0b7e31    	mul	w17, w17, w11
1000007e8: 53167e31    	lsr	w17, w17, #22
1000007ec: 1b0cba2e    	msub	w14, w17, w12, w14
1000007f0: 12003df1    	and	w17, w15, #0xffff
1000007f4: 1b0b7e31    	mul	w17, w17, w11
1000007f8: 53167e31    	lsr	w17, w17, #22
1000007fc: 1b0cbe2f    	msub	w15, w17, w12, w15
100000800: 12003e11    	and	w17, w16, #0xffff
100000804: 1b0b7e31    	mul	w17, w17, w11
100000808: 53167e31    	lsr	w17, w17, #22
10000080c: 1b0cc230    	msub	w16, w17, w12, w16
100000810: 92403dad    	and	x13, x13, #0xffff
100000814: 92403dce    	and	x14, x14, #0xffff
100000818: 92403def    	and	x15, x15, #0xffff
10000081c: 386d690d    	ldrb	w13, [x8, x13]
100000820: 386e690e    	ldrb	w14, [x8, x14]
100000824: 92403e10    	and	x16, x16, #0xffff
100000828: 386f690f    	ldrb	w15, [x8, x15]
10000082c: 38706910    	ldrb	w16, [x8, x16]
100000830: 381fd12d    	sturb	w13, [x9, #-0x3]
100000834: 381fe12e    	sturb	w14, [x9, #-0x2]
100000838: 381ff12f    	sturb	w15, [x9, #-0x1]
10000083c: 38004530    	strb	w16, [x9], #0x4
100000840: 9100114a    	add	x10, x10, #0x4
100000844: f113a95f    	cmp	x10, #0x4ea
100000848: 54fffbc1    	b.ne	0x1000007c0 <_main+0xf8>
10000084c: d2800009    	mov	x9, #0x0                ; =0
100000850: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000854: 9101814a    	add	x10, x10, #0x60
100000858: 0f00e5e6    	movi.8b	v6, #0xf
10000085c: 910abd4b    	add	x11, x10, #0x2af
100000860: fd410160    	ldr	d0, [x11, #0x200]
100000864: 0e261c01    	and.8b	v1, v0, v6
100000868: 0f01e607    	movi.8b	v7, #0x30
10000086c: 0f04e7f2    	movi.8b	v18, #0x9f
100000870: 2e323402    	cmhi.8b	v2, v0, v18
100000874: 0f01e4f0    	movi.8b	v16, #0x27
100000878: f9400148    	ldr	x8, [x10]
10000087c: 0e301c42    	and.8b	v2, v2, v16
100000880: 2f0c1402    	usra.8b	v2, v0, #0x4
100000884: 0e278440    	add.8b	v0, v2, v7
100000888: 0f00e531    	movi.8b	v17, #0x9
10000088c: 2e313422    	cmhi.8b	v2, v1, v17
100000890: 0e301c42    	and.8b	v2, v2, v16
100000894: 0e278421    	add.8b	v1, v1, v7
100000898: 0e218441    	add.8b	v1, v2, v1
10000089c: 4e013804    	zip1.16b	v4, v0, v1
1000008a0: fd410561    	ldr	d1, [x11, #0x208]
1000008a4: 0e261c22    	and.8b	v2, v1, v6
1000008a8: 2e323423    	cmhi.8b	v3, v1, v18
1000008ac: 0e301c63    	and.8b	v3, v3, v16
1000008b0: 2f0c1423    	usra.8b	v3, v1, #0x4
1000008b4: 0e278461    	add.8b	v1, v3, v7
1000008b8: 2e313443    	cmhi.8b	v3, v2, v17
1000008bc: 0e301c63    	and.8b	v3, v3, v16
1000008c0: 0e278442    	add.8b	v2, v2, v7
1000008c4: 0e228462    	add.8b	v2, v3, v2
1000008c8: 4e023820    	zip1.16b	v0, v1, v2
1000008cc: ad0293e0    	stp	q0, q4, [sp, #0x50]
1000008d0: fd410962    	ldr	d2, [x11, #0x210]
1000008d4: 0e261c43    	and.8b	v3, v2, v6
1000008d8: 2e323444    	cmhi.8b	v4, v2, v18
1000008dc: 0e301c84    	and.8b	v4, v4, v16
1000008e0: 2f0c1444    	usra.8b	v4, v2, #0x4
1000008e4: 0e278482    	add.8b	v2, v4, v7
1000008e8: 2e313464    	cmhi.8b	v4, v3, v17
1000008ec: 0e301c84    	and.8b	v4, v4, v16
1000008f0: 0e278463    	add.8b	v3, v3, v7
1000008f4: 0e238483    	add.8b	v3, v4, v3
1000008f8: 4e033841    	zip1.16b	v1, v2, v3
1000008fc: fd410d63    	ldr	d3, [x11, #0x218]
100000900: 0e261c64    	and.8b	v4, v3, v6
100000904: 2e323465    	cmhi.8b	v5, v3, v18
100000908: 0e301ca5    	and.8b	v5, v5, v16
10000090c: 2f0c1465    	usra.8b	v5, v3, #0x4
100000910: 0e2784a3    	add.8b	v3, v5, v7
100000914: 2e313485    	cmhi.8b	v5, v4, v17
100000918: 0e301ca5    	and.8b	v5, v5, v16
10000091c: 0e278484    	add.8b	v4, v4, v7
100000920: 0e2484a4    	add.8b	v4, v5, v4
100000924: 4e043860    	zip1.16b	v0, v3, v4
100000928: ad0187e0    	stp	q0, q1, [sp, #0x30]
10000092c: fd411164    	ldr	d4, [x11, #0x220]
100000930: 0e261c85    	and.8b	v5, v4, v6
100000934: 2e323493    	cmhi.8b	v19, v4, v18
100000938: 0e301e73    	and.8b	v19, v19, v16
10000093c: 2f0c1493    	usra.8b	v19, v4, #0x4
100000940: 0e278664    	add.8b	v4, v19, v7
100000944: 2e3134b3    	cmhi.8b	v19, v5, v17
100000948: 0e301e73    	and.8b	v19, v19, v16
10000094c: 0e2784a5    	add.8b	v5, v5, v7
100000950: 0e258665    	add.8b	v5, v19, v5
100000954: 4e053881    	zip1.16b	v1, v4, v5
100000958: fd411565    	ldr	d5, [x11, #0x228]
10000095c: 0e261cb3    	and.8b	v19, v5, v6
100000960: 2e3234b4    	cmhi.8b	v20, v5, v18
100000964: 0e301e94    	and.8b	v20, v20, v16
100000968: 2f0c14b4    	usra.8b	v20, v5, #0x4
10000096c: 0e278685    	add.8b	v5, v20, v7
100000970: 2e313674    	cmhi.8b	v20, v19, v17
100000974: 0e301e94    	and.8b	v20, v20, v16
100000978: 0e278673    	add.8b	v19, v19, v7
10000097c: 0e338693    	add.8b	v19, v20, v19
100000980: 4e1338a0    	zip1.16b	v0, v5, v19
100000984: ad0087e0    	stp	q0, q1, [sp, #0x10]
100000988: fd411973    	ldr	d19, [x11, #0x230]
10000098c: 0e261e74    	and.8b	v20, v19, v6
100000990: 2e323666    	cmhi.8b	v6, v19, v18
100000994: 9000004b    	adrp	x11, 0x100008000 <dyld_stub_binder+0x100008000>
100000998: 91251d6b    	add	x11, x11, #0x947
10000099c: 0e301cd2    	and.8b	v18, v6, v16
1000009a0: b000000c    	adrp	x12, 0x100001000 <_main+0x938>
1000009a4: 3dc1199a    	ldr	q26, [x12, #0x460]
1000009a8: 2f0c1672    	usra.8b	v18, v19, #0x4
1000009ac: 0e278652    	add.8b	v18, v18, v7
1000009b0: 2e313691    	cmhi.8b	v17, v20, v17
1000009b4: 0e301e30    	and.8b	v16, v17, v16
1000009b8: 0e278687    	add.8b	v7, v20, v7
1000009bc: 0e278607    	add.8b	v7, v16, v7
1000009c0: 4e073a40    	zip1.16b	v0, v18, v7
1000009c4: 3d8003e0    	str	q0, [sp]
1000009c8: 4f00e5e2    	movi.16b	v2, #0xf
1000009cc: b000000c    	adrp	x12, 0x100001000 <_main+0x938>
1000009d0: 3dc11d91    	ldr	q17, [x12, #0x470]
1000009d4: b000000c    	adrp	x12, 0x100001000 <_main+0x938>
1000009d8: 3dc12192    	ldr	q18, [x12, #0x480]
1000009dc: 4f01e613    	movi.16b	v19, #0x30
1000009e0: b000000c    	adrp	x12, 0x100001000 <_main+0x938>
1000009e4: 3dc12594    	ldr	q20, [x12, #0x490]
1000009e8: 4f04e7e3    	movi.16b	v3, #0x9f
1000009ec: 928005ec    	mov	x12, #-0x30             ; =-48
1000009f0: 4f01e4f6    	movi.16b	v22, #0x27
1000009f4: 92800acd    	mov	x13, #-0x57             ; =-87
1000009f8: b000000e    	adrp	x14, 0x100001000 <_main+0x938>
1000009fc: 3dc129d7    	ldr	q23, [x14, #0x4a0]
100000a00: 4f00e538    	movi.16b	v24, #0x9
100000a04: 4f03e415    	movi.16b	v21, #0x60
100000a08: 9000004e    	adrp	x14, 0x100008000 <dyld_stub_binder+0x100008000>
100000a0c: 91035dce    	add	x14, x14, #0xd7
100000a10: 528c350f    	mov	w15, #0x61a8            ; =25000
100000a14: d2800010    	mov	x16, #0x0               ; =0
100000a18: d2800011    	mov	x17, #0x0               ; =0
100000a1c: 8b110140    	add	x0, x10, x17
100000a20: 910abc01    	add	x1, x0, #0x2af
100000a24: 910afc02    	add	x2, x0, #0x2bf
100000a28: 910b3c03    	add	x3, x0, #0x2cf
100000a2c: 910b7c00    	add	x0, x0, #0x2df
100000a30: 3dc0003b    	ldr	q27, [x1]
100000a34: 3dc0005c    	ldr	q28, [x2]
100000a38: 3dc0007d    	ldr	q29, [x3]
100000a3c: 4e221f7e    	and.16b	v30, v27, v2
100000a40: 4e221f9f    	and.16b	v31, v28, v2
100000a44: 4e221fa8    	and.16b	v8, v29, v2
100000a48: 3dc00009    	ldr	q9, [x0]
100000a4c: 4e221d2a    	and.16b	v10, v9, v2
100000a50: 6e23376b    	cmhi.16b	v11, v27, v3
100000a54: 6e23378c    	cmhi.16b	v12, v28, v3
100000a58: 6e2337ad    	cmhi.16b	v13, v29, v3
100000a5c: 6e23352e    	cmhi.16b	v14, v9, v3
100000a60: 4e361d6b    	and.16b	v11, v11, v22
100000a64: 4e361d8c    	and.16b	v12, v12, v22
100000a68: 4e361dad    	and.16b	v13, v13, v22
100000a6c: 4e361dce    	and.16b	v14, v14, v22
100000a70: 6f0c176b    	usra.16b	v11, v27, #0x4
100000a74: 4e338560    	add.16b	v0, v11, v19
100000a78: 6e3837db    	cmhi.16b	v27, v30, v24
100000a7c: 4e361f7b    	and.16b	v27, v27, v22
100000a80: 4e3387de    	add.16b	v30, v30, v19
100000a84: 4e3e8761    	add.16b	v1, v27, v30
100000a88: 6f0c178c    	usra.16b	v12, v28, #0x4
100000a8c: 4e33859b    	add.16b	v27, v12, v19
100000a90: 6e3837fe    	cmhi.16b	v30, v31, v24
100000a94: 4e361fde    	and.16b	v30, v30, v22
100000a98: 4e3387ff    	add.16b	v31, v31, v19
100000a9c: 4e3f87dc    	add.16b	v28, v30, v31
100000aa0: 6f0c17ad    	usra.16b	v13, v29, #0x4
100000aa4: 4e3385bd    	add.16b	v29, v13, v19
100000aa8: 6e38351f    	cmhi.16b	v31, v8, v24
100000aac: 4e361fff    	and.16b	v31, v31, v22
100000ab0: 4e338508    	add.16b	v8, v8, v19
100000ab4: 4e2887fe    	add.16b	v30, v31, v8
100000ab8: 6f0c152e    	usra.16b	v14, v9, #0x4
100000abc: 4e3385c8    	add.16b	v8, v14, v19
100000ac0: 6e38355f    	cmhi.16b	v31, v10, v24
100000ac4: 8b100140    	add	x0, x10, x16
100000ac8: 91139c01    	add	x1, x0, #0x4e7
100000acc: 4c008020    	st2.16b	{ v0, v1 }, [x1]
100000ad0: 4e361fe0    	and.16b	v0, v31, v22
100000ad4: 91141c01    	add	x1, x0, #0x507
100000ad8: 4c00803b    	st2.16b	{ v27, v28 }, [x1]
100000adc: 4e338541    	add.16b	v1, v10, v19
100000ae0: 91149c01    	add	x1, x0, #0x527
100000ae4: 4c00803d    	st2.16b	{ v29, v30 }, [x1]
100000ae8: 4e218409    	add.16b	v9, v0, v1
100000aec: 91151c00    	add	x0, x0, #0x547
100000af0: 4c008008    	st2.16b	{ v8, v9 }, [x0]
100000af4: 91010231    	add	x17, x17, #0x40
100000af8: 91020210    	add	x16, x16, #0x80
100000afc: f108023f    	cmp	x17, #0x200
100000b00: 54fff8e1    	b.ne	0x100000a1c <_main+0x354>
100000b04: ad4287e0    	ldp	q0, q1, [sp, #0x50]
100000b08: ad000161    	stp	q1, q0, [x11]
100000b0c: ad4187e0    	ldp	q0, q1, [sp, #0x30]
100000b10: ad010161    	stp	q1, q0, [x11, #0x20]
100000b14: ad4087e0    	ldp	q0, q1, [sp, #0x10]
100000b18: ad020161    	stp	q1, q0, [x11, #0x40]
100000b1c: 52800ef0    	mov	w16, #0x77              ; =119
100000b20: 52809cf1    	mov	w17, #0x4e7             ; =1255
100000b24: 3dc003e0    	ldr	q0, [sp]
100000b28: 3d801960    	str	q0, [x11, #0x60]
100000b2c: 8b110140    	add	x0, x10, x17
100000b30: 4c408000    	ld2.16b	{ v0, v1 }, [x0]
100000b34: 4e1a000b    	tbl.16b	v11, { v0 }, v26
100000b38: 4e11000c    	tbl.16b	v12, { v0 }, v17
100000b3c: 4e12000a    	tbl.16b	v10, { v0 }, v18
100000b40: 4e14001f    	tbl.16b	v31, { v0 }, v20
100000b44: 4e140029    	tbl.16b	v9, { v1 }, v20
100000b48: 4e120028    	tbl.16b	v8, { v1 }, v18
100000b4c: 4e11003e    	tbl.16b	v30, { v1 }, v17
100000b50: 4e1a003d    	tbl.16b	v29, { v1 }, v26
100000b54: 6e35341b    	cmhi.16b	v27, v0, v21
100000b58: 4f08a77c    	sshll2.8h	v28, v27, #0x0
100000b5c: 4f10a78d    	sshll2.4s	v13, v28, #0x0
100000b60: 4f20a5ae    	sshll2.2d	v14, v13, #0x0
100000b64: 0f20a5ad    	sshll.2d	v13, v13, #0x0
100000b68: 0f10a79c    	sshll.4s	v28, v28, #0x0
100000b6c: 4f20a78f    	sshll2.2d	v15, v28, #0x0
100000b70: 0f20a782    	sshll.2d	v2, v28, #0x0
100000b74: 0f08a77b    	sshll.8h	v27, v27, #0x0
100000b78: 4f10a77c    	sshll2.4s	v28, v27, #0x0
100000b7c: 4f20a783    	sshll2.2d	v3, v28, #0x0
100000b80: 0f20a784    	sshll.2d	v4, v28, #0x0
100000b84: 0f10a77b    	sshll.4s	v27, v27, #0x0
100000b88: 4f20a765    	sshll2.2d	v5, v27, #0x0
100000b8c: 0f20a767    	sshll.2d	v7, v27, #0x0
100000b90: 4e080d9b    	dup.2d	v27, x12
100000b94: 4e080dbc    	dup.2d	v28, x13
100000b98: 6e7b1f87    	bsl.16b	v7, v28, v27
100000b9c: 6e7b1f85    	bsl.16b	v5, v28, v27
100000ba0: 6e7b1f84    	bsl.16b	v4, v28, v27
100000ba4: 6e7b1f83    	bsl.16b	v3, v28, v27
100000ba8: 6e7b1f82    	bsl.16b	v2, v28, v27
100000bac: 6e7b1f8f    	bsl.16b	v15, v28, v27
100000bb0: 6e7b1f8d    	bsl.16b	v13, v28, v27
100000bb4: 6e7b1f8e    	bsl.16b	v14, v28, v27
100000bb8: 6eab11ce    	uaddw2.2d	v14, v14, v11
100000bbc: 2eab11ab    	uaddw.2d	v11, v13, v11
100000bc0: 6eac11ed    	uaddw2.2d	v13, v15, v12
100000bc4: 6e353420    	cmhi.16b	v0, v1, v21
100000bc8: 2eac1041    	uaddw.2d	v1, v2, v12
100000bcc: 0f08a402    	sshll.8h	v2, v0, #0x0
100000bd0: 0f10a44c    	sshll.4s	v12, v2, #0x0
100000bd4: 0f20a58f    	sshll.2d	v15, v12, #0x0
100000bd8: 4f20a58c    	sshll2.2d	v12, v12, #0x0
100000bdc: 4f10a442    	sshll2.4s	v2, v2, #0x0
100000be0: 6eaa1063    	uaddw2.2d	v3, v3, v10
100000be4: 4eb41e95    	mov.16b	v21, v20
100000be8: 4eb21e54    	mov.16b	v20, v18
100000bec: 4eb11e32    	mov.16b	v18, v17
100000bf0: 4eba1f51    	mov.16b	v17, v26
100000bf4: 0f20a45a    	sshll.2d	v26, v2, #0x0
100000bf8: 4f20a442    	sshll2.2d	v2, v2, #0x0
100000bfc: 4f08a400    	sshll2.8h	v0, v0, #0x0
100000c00: 0f10a419    	sshll.4s	v25, v0, #0x0
100000c04: 0f20a726    	sshll.2d	v6, v25, #0x0
100000c08: 2eaa1084    	uaddw.2d	v4, v4, v10
100000c0c: 4f20a739    	sshll2.2d	v25, v25, #0x0
100000c10: 4f10a400    	sshll2.4s	v0, v0, #0x0
100000c14: 0f20a40a    	sshll.2d	v10, v0, #0x0
100000c18: 4f20a400    	sshll2.2d	v0, v0, #0x0
100000c1c: 6e7b1f80    	bsl.16b	v0, v28, v27
100000c20: 6ebf10a5    	uaddw2.2d	v5, v5, v31
100000c24: 6e7b1f8a    	bsl.16b	v10, v28, v27
100000c28: 6e7b1f99    	bsl.16b	v25, v28, v27
100000c2c: 6e7b1f86    	bsl.16b	v6, v28, v27
100000c30: 6e7b1f82    	bsl.16b	v2, v28, v27
100000c34: 6e7b1f9a    	bsl.16b	v26, v28, v27
100000c38: 2ebf10e7    	uaddw.2d	v7, v7, v31
100000c3c: 4eac1d9f    	mov.16b	v31, v12
100000c40: 6e7b1f9f    	bsl.16b	v31, v28, v27
100000c44: 4eaf1dec    	mov.16b	v12, v15
100000c48: 6e7b1f8c    	bsl.16b	v12, v28, v27
100000c4c: 2ea9118c    	uaddw.2d	v12, v12, v9
100000c50: 6ea913ff    	uaddw2.2d	v31, v31, v9
100000c54: 2ea8135a    	uaddw.2d	v26, v26, v8
100000c58: 6ea81042    	uaddw2.2d	v2, v2, v8
100000c5c: 2ebe10c6    	uaddw.2d	v6, v6, v30
100000c60: 6ebe1339    	uaddw2.2d	v25, v25, v30
100000c64: 2ebd115e    	uaddw.2d	v30, v10, v29
100000c68: 6ebd1000    	uaddw2.2d	v0, v0, v29
100000c6c: 4f4454e7    	shl.2d	v7, v7, #0x4
100000c70: 4f4454a5    	shl.2d	v5, v5, #0x4
100000c74: 4f445484    	shl.2d	v4, v4, #0x4
100000c78: 4f445463    	shl.2d	v3, v3, #0x4
100000c7c: 4f445421    	shl.2d	v1, v1, #0x4
100000c80: 4f4455bd    	shl.2d	v29, v13, #0x4
100000c84: 4f445568    	shl.2d	v8, v11, #0x4
100000c88: 4f4455c9    	shl.2d	v9, v14, #0x4
100000c8c: 4ee98410    	add.2d	v16, v0, v9
100000c90: 4ee887cf    	add.2d	v15, v30, v8
100000c94: 4efd872e    	add.2d	v14, v25, v29
100000c98: 4ee184cd    	add.2d	v13, v6, v1
100000c9c: 4ee38443    	add.2d	v3, v2, v3
100000ca0: 4ee48742    	add.2d	v2, v26, v4
100000ca4: 4eb11e3a    	mov.16b	v26, v17
100000ca8: 4eb21e51    	mov.16b	v17, v18
100000cac: 4eb41e92    	mov.16b	v18, v20
100000cb0: 4eb51eb4    	mov.16b	v20, v21
100000cb4: 4f03e415    	movi.16b	v21, #0x60
100000cb8: 4ee587e1    	add.2d	v1, v31, v5
100000cbc: 4ee78580    	add.2d	v0, v12, v7
100000cc0: 4e176000    	tbl.16b	v0, { v0, v1, v2, v3 }, v23
100000cc4: 4e1761a1    	tbl.16b	v1, { v13, v14, v15, v16 }, v23
100000cc8: 6e180420    	mov.d	v0[1], v1[0]
100000ccc: 3cb06940    	str	q0, [x10, x16]
100000cd0: 91008231    	add	x17, x17, #0x20
100000cd4: 91004210    	add	x16, x16, #0x10
100000cd8: f10a9e1f    	cmp	x16, #0x2a7
100000cdc: 54fff281    	b.ne	0x100000b2c <_main+0x464>
100000ce0: 912341d0    	add	x16, x14, #0x8d0
100000ce4: 0c408200    	ld2.8b	{ v0, v1 }, [x16]
100000ce8: 2f08a402    	ushll.8h	v2, v0, #0x0
100000cec: 6f10a443    	ushll2.4s	v3, v2, #0x0
100000cf0: 2f10a442    	ushll.4s	v2, v2, #0x0
100000cf4: 2f08a424    	ushll.8h	v4, v1, #0x0
100000cf8: 2f10a485    	ushll.4s	v5, v4, #0x0
100000cfc: 6f10a484    	ushll2.4s	v4, v4, #0x0
100000d00: 0f03e41d    	movi.8b	v29, #0x60
100000d04: 2e3d3406    	cmhi.8b	v6, v0, v29
100000d08: 0f08a4c6    	sshll.8h	v6, v6, #0x0
100000d0c: 0f10a4c7    	sshll.4s	v7, v6, #0x0
100000d10: 4f20a4f0    	sshll2.2d	v16, v7, #0x0
100000d14: 0f20a4e7    	sshll.2d	v7, v7, #0x0
100000d18: 4f10a4c6    	sshll2.4s	v6, v6, #0x0
100000d1c: 4f20a4d9    	sshll2.2d	v25, v6, #0x0
100000d20: 0f20a4c6    	sshll.2d	v6, v6, #0x0
100000d24: 6e7b1f86    	bsl.16b	v6, v28, v27
100000d28: 6e7b1f99    	bsl.16b	v25, v28, v27
100000d2c: 6e7b1f87    	bsl.16b	v7, v28, v27
100000d30: 6e7b1f90    	bsl.16b	v16, v28, v27
100000d34: 6ea21210    	uaddw2.2d	v16, v16, v2
100000d38: 2ea210e2    	uaddw.2d	v2, v7, v2
100000d3c: 6ea31327    	uaddw2.2d	v7, v25, v3
100000d40: 2ea310c3    	uaddw.2d	v3, v6, v3
100000d44: 2e3d3420    	cmhi.8b	v0, v1, v29
100000d48: 0f08a400    	sshll.8h	v0, v0, #0x0
100000d4c: 4f10a401    	sshll2.4s	v1, v0, #0x0
100000d50: 0f20a426    	sshll.2d	v6, v1, #0x0
100000d54: 4f20a421    	sshll2.2d	v1, v1, #0x0
100000d58: 0f10a400    	sshll.4s	v0, v0, #0x0
100000d5c: 0f20a419    	sshll.2d	v25, v0, #0x0
100000d60: 4f20a400    	sshll2.2d	v0, v0, #0x0
100000d64: 6e7b1f80    	bsl.16b	v0, v28, v27
100000d68: 6e7b1f99    	bsl.16b	v25, v28, v27
100000d6c: 6e7b1f81    	bsl.16b	v1, v28, v27
100000d70: 6e7b1f86    	bsl.16b	v6, v28, v27
100000d74: 2ea410c6    	uaddw.2d	v6, v6, v4
100000d78: 6ea41021    	uaddw2.2d	v1, v1, v4
100000d7c: 2ea51324    	uaddw.2d	v4, v25, v5
100000d80: 6ea51000    	uaddw2.2d	v0, v0, v5
100000d84: 4f445463    	shl.2d	v3, v3, #0x4
100000d88: 4f4454e5    	shl.2d	v5, v7, #0x4
100000d8c: 4f445442    	shl.2d	v2, v2, #0x4
100000d90: 4f445607    	shl.2d	v7, v16, #0x4
100000d94: 4ee78400    	add.2d	v0, v0, v7
100000d98: 4ee28482    	add.2d	v2, v4, v2
100000d9c: 4ee58421    	add.2d	v1, v1, v5
100000da0: 4ee384c3    	add.2d	v3, v6, v3
100000da4: 4e811861    	uzp1.4s	v1, v3, v1
100000da8: 4e801840    	uzp1.4s	v0, v2, v0
100000dac: 4e411800    	uzp1.8h	v0, v0, v1
100000db0: 0e212800    	xtn.8b	v0, v0
100000db4: fd0119c0    	str	d0, [x14, #0x230]
100000db8: 911aa110    	add	x16, x8, #0x6a8
100000dbc: 394001c8    	ldrb	w8, [x14]
100000dc0: 3948ddd1    	ldrb	w17, [x14, #0x237]
100000dc4: 8b080208    	add	x8, x16, x8
100000dc8: 8b110108    	add	x8, x8, x17
100000dcc: f100013f    	cmp	x9, #0x0
100000dd0: 9a900108    	csel	x8, x8, x16, eq
100000dd4: 91000529    	add	x9, x9, #0x1
100000dd8: eb0f013f    	cmp	x9, x15
100000ddc: 4f00e5e2    	movi.16b	v2, #0xf
100000de0: 4f04e7e3    	movi.16b	v3, #0x9f
100000de4: 54ffe181    	b.ne	0x100000a14 <_main+0x34c>
100000de8: 90000049    	adrp	x9, 0x100008000 <dyld_stub_binder+0x100008000>
100000dec: 9100c129    	add	x9, x9, #0x30
100000df0: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000df4: f9003150    	str	x16, [x10, #0x60]
100000df8: 9101e3ea    	add	x10, sp, #0x78
100000dfc: a9002a89    	stp	x9, x10, [x20]
100000e00: b0000009    	adrp	x9, 0x100001000 <_main+0x938>
100000e04: 3dc12d20    	ldr	q0, [x9, #0x4b0]
100000e08: 3d800680    	str	q0, [x20, #0x10]
100000e0c: f100021f    	cmp	x16, #0x0
100000e10: da905609    	cneg	x9, x16, mi
100000e14: b000000a    	adrp	x10, 0x100001000 <_main+0x938>
100000e18: 91187d4a    	add	x10, x10, #0x61f
100000e1c: f101913f    	cmp	x9, #0x64
100000e20: 540003c3    	b.lo	0x100000e98 <_main+0x7d0>
100000e24: 528007eb    	mov	w11, #0x3f              ; =63
100000e28: d29eb86c    	mov	x12, #0xf5c3            ; =62915
100000e2c: f2ab850c    	movk	x12, #0x5c28, lsl #16
100000e30: f2d851ec    	movk	x12, #0xc28f, lsl #32
100000e34: f2e51eac    	movk	x12, #0x28f5, lsl #48
100000e38: 52800c8d    	mov	w13, #0x64              ; =100
100000e3c: d10363ae    	sub	x14, x29, #0xd8
100000e40: aa0903ef    	mov	x15, x9
100000e44: d342fd29    	lsr	x9, x9, #2
100000e48: 9bcc7d29    	umulh	x9, x9, x12
100000e4c: d342fd29    	lsr	x9, x9, #2
100000e50: 9b0dbd30    	msub	x16, x9, x13, x15
100000e54: 78707950    	ldrh	w16, [x10, x16, lsl #1]
100000e58: 782b69d0    	strh	w16, [x14, x11]
100000e5c: d100096b    	sub	x11, x11, #0x2
100000e60: d344fdef    	lsr	x15, x15, #4
100000e64: f109c1ff    	cmp	x15, #0x270
100000e68: 54fffec8    	b.hi	0x100000e40 <_main+0x778>
100000e6c: 9100096b    	add	x11, x11, #0x2
100000e70: f100253f    	cmp	x9, #0x9
100000e74: 54000189    	b.ls	0x100000ea4 <_main+0x7dc>
100000e78: d100096b    	sub	x11, x11, #0x2
100000e7c: 78697949    	ldrh	w9, [x10, x9, lsl #1]
100000e80: d10363aa    	sub	x10, x29, #0xd8
100000e84: 782b6949    	strh	w9, [x10, x11]
100000e88: b7f80188    	tbnz	x8, #0x3f, 0x100000eb8 <_main+0x7f0>
100000e8c: f101057f    	cmp	x11, #0x41
100000e90: 54000200    	b.eq	0x100000ed0 <_main+0x808>
100000e94: 1400003d    	b	0x100000f88 <_main+0x8c0>
100000e98: 5280082b    	mov	w11, #0x41              ; =65
100000e9c: f100253f    	cmp	x9, #0x9
100000ea0: 54fffec8    	b.hi	0x100000e78 <_main+0x7b0>
100000ea4: d100056b    	sub	x11, x11, #0x1
100000ea8: 321c0529    	orr	w9, w9, #0x30
100000eac: d10363aa    	sub	x10, x29, #0xd8
100000eb0: 382b6949    	strb	w9, [x10, x11]
100000eb4: b6fffec8    	tbz	x8, #0x3f, 0x100000e8c <_main+0x7c4>
100000eb8: d100056b    	sub	x11, x11, #0x1
100000ebc: d10363a8    	sub	x8, x29, #0xd8
100000ec0: 528005a9    	mov	w9, #0x2d               ; =45
100000ec4: 382b6909    	strb	w9, [x8, x11]
100000ec8: f101057f    	cmp	x11, #0x41
100000ecc: 540005e1    	b.ne	0x100000f88 <_main+0x8c0>
100000ed0: b0000013    	adrp	x19, 0x100001000 <_main+0x938>
100000ed4: 91187a73    	add	x19, x19, #0x61e
100000ed8: 52800035    	mov	w21, #0x1               ; =1
100000edc: a9412289    	ldp	x9, x8, [x20, #0x10]
100000ee0: eb09011f    	cmp	x8, x9
100000ee4: 54000203    	b.lo	0x100000f24 <_main+0x85c>
100000ee8: f9400288    	ldr	x8, [x20]
100000eec: f9400109    	ldr	x9, [x8]
100000ef0: a907d693    	stp	x19, x21, [x20, #0x78]
100000ef4: d10363a8    	sub	x8, x29, #0xd8
100000ef8: d103e3a0    	sub	x0, x29, #0xf8
100000efc: d10203a1    	sub	x1, x29, #0x80
100000f00: 52800022    	mov	w2, #0x1                ; =1
100000f04: 52800023    	mov	w3, #0x1                ; =1
100000f08: d63f0120    	blr	x9
100000f0c: 79405288    	ldrh	w8, [x20, #0x28]
100000f10: 35000888    	cbnz	w8, 0x100001020 <_main+0x958>
100000f14: f9401288    	ldr	x8, [x20, #0x20]
100000f18: b4fffe28    	cbz	x8, 0x100000edc <_main+0x814>
100000f1c: f9400e83    	ldr	x3, [x20, #0x18]
100000f20: 14000006    	b	0x100000f38 <_main+0x870>
100000f24: f9400689    	ldr	x9, [x20, #0x8]
100000f28: 5280014a    	mov	w10, #0xa               ; =10
100000f2c: 3828692a    	strb	w10, [x9, x8]
100000f30: f9400e88    	ldr	x8, [x20, #0x18]
100000f34: 91000503    	add	x3, x8, #0x1
100000f38: f9400682    	ldr	x2, [x20, #0x8]
100000f3c: d10363a0    	sub	x0, x29, #0xd8
100000f40: 52800021    	mov	w1, #0x1                ; =1
100000f44: 9400003e    	bl	0x10000103c <_posix.write>
100000f48: 79405288    	ldrh	w8, [x20, #0x28]
100000f4c: f9401289    	ldr	x9, [x20, #0x20]
100000f50: 7100011f    	cmp	w8, #0x0
100000f54: 9a9f0128    	csel	x8, x9, xzr, eq
100000f58: 52800000    	mov	w0, #0x0                ; =0
100000f5c: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
100000f60: 910403ff    	add	sp, sp, #0x100
100000f64: a9477bfd    	ldp	x29, x30, [sp, #0x70]
100000f68: a9464ff4    	ldp	x20, x19, [sp, #0x60]
100000f6c: a94557f6    	ldp	x22, x21, [sp, #0x50]
100000f70: a9445ff8    	ldp	x24, x23, [sp, #0x40]
100000f74: 6d4323e9    	ldp	d9, d8, [sp, #0x30]
100000f78: 6d422beb    	ldp	d11, d10, [sp, #0x20]
100000f7c: 6d4133ed    	ldp	d13, d12, [sp, #0x10]
100000f80: 6cc83bef    	ldp	d15, d14, [sp], #0x80
100000f84: d65f03c0    	ret
100000f88: d2800015    	mov	x21, #0x0               ; =0
100000f8c: d10363a8    	sub	x8, x29, #0xd8
100000f90: 8b0b0116    	add	x22, x8, x11
100000f94: 52800828    	mov	w8, #0x41               ; =65
100000f98: cb0b0117    	sub	x23, x8, x11
100000f9c: 8b1502c1    	add	x1, x22, x21
100000fa0: a9412289    	ldp	x9, x8, [x20, #0x10]
100000fa4: cb1502f3    	sub	x19, x23, x21
100000fa8: 8b13010a    	add	x10, x8, x19
100000fac: eb09015f    	cmp	x10, x9
100000fb0: 54000188    	b.hi	0x100000fe0 <_main+0x918>
100000fb4: f9400689    	ldr	x9, [x20, #0x8]
100000fb8: 8b080120    	add	x0, x9, x8
100000fbc: aa1303e2    	mov	x2, x19
100000fc0: 940000f1    	bl	0x100001384 <dyld_stub_binder+0x100001384>
100000fc4: f9400e88    	ldr	x8, [x20, #0x18]
100000fc8: 8b130108    	add	x8, x8, x19
100000fcc: f9000e88    	str	x8, [x20, #0x18]
100000fd0: 8b150275    	add	x21, x19, x21
100000fd4: eb1702bf    	cmp	x21, x23
100000fd8: 54fffe23    	b.lo	0x100000f9c <_main+0x8d4>
100000fdc: 17ffffbd    	b	0x100000ed0 <_main+0x808>
100000fe0: f9400288    	ldr	x8, [x20]
100000fe4: f9400109    	ldr	x9, [x8]
100000fe8: a906ce81    	stp	x1, x19, [x20, #0x68]
100000fec: d10203a8    	sub	x8, x29, #0x80
100000ff0: d103e3a0    	sub	x0, x29, #0xf8
100000ff4: d10243a1    	sub	x1, x29, #0x90
100000ff8: 52800022    	mov	w2, #0x1                ; =1
100000ffc: 52800023    	mov	w3, #0x1                ; =1
100001000: d63f0120    	blr	x9
100001004: 79410288    	ldrh	w8, [x20, #0x80]
100001008: 350000c8    	cbnz	w8, 0x100001020 <_main+0x958>
10000100c: f9403e93    	ldr	x19, [x20, #0x78]
100001010: 8b150275    	add	x21, x19, x21
100001014: eb1702bf    	cmp	x21, x23
100001018: 54fffc23    	b.lo	0x100000f9c <_main+0x8d4>
10000101c: 17ffffad    	b	0x100000ed0 <_main+0x808>
100001020: d2800003    	mov	x3, #0x0                ; =0
100001024: 9101e3e2    	add	x2, sp, #0x78
100001028: 17ffffc5    	b	0x100000f3c <_main+0x874>

000000010000102c <_start.noopSigHandler>:
10000102c: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001030: 910003fd    	mov	x29, sp
100001034: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100001038: d65f03c0    	ret

000000010000103c <_posix.write>:
10000103c: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100001040: a90157f6    	stp	x22, x21, [sp, #0x10]
100001044: a9024ff4    	stp	x20, x19, [sp, #0x20]
100001048: a9037bfd    	stp	x29, x30, [sp, #0x30]
10000104c: 9100c3fd    	add	x29, sp, #0x30
100001050: aa0003f3    	mov	x19, x0
100001054: b4000363    	cbz	x3, 0x1000010c0 <_posix.write+0x84>
100001058: aa0203f4    	mov	x20, x2
10000105c: aa0103f5    	mov	x21, x1
100001060: 12b00008    	mov	w8, #0x7fffffff         ; =2147483647
100001064: eb08007f    	cmp	x3, x8
100001068: 9a883076    	csel	x22, x3, x8, lo
10000106c: 90000018    	adrp	x24, 0x100001000 <_main+0x938>
100001070: 91176318    	add	x24, x24, #0x5d8
100001074: aa1503e0    	mov	x0, x21
100001078: aa1403e1    	mov	x1, x20
10000107c: aa1603e2    	mov	x2, x22
100001080: 940000ca    	bl	0x1000013a8 <dyld_stub_binder+0x1000013a8>
100001084: aa0003f7    	mov	x23, x0
100001088: b100041f    	cmn	x0, #0x1
10000108c: 54000141    	b.ne	0x1000010b4 <_posix.write+0x78>
100001090: 940000c3    	bl	0x10000139c <dyld_stub_binder+0x10000139c>
100001094: b9400008    	ldr	w8, [x0]
100001098: 12003d09    	and	w9, w8, #0xffff
10000109c: 7101153f    	cmp	w9, #0x45
1000010a0: 540007a8    	b.hi	0x100001194 <_posix.write+0x158>
1000010a4: 10fffe89    	adr	x9, 0x100001074 <_posix.write+0x38>
1000010a8: 38686b0a    	ldrb	w10, [x24, x8]
1000010ac: 8b0a0929    	add	x9, x9, x10, lsl #2
1000010b0: d61f0120    	br	x9
1000010b4: 7900127f    	strh	wzr, [x19, #0x8]
1000010b8: f9000277    	str	x23, [x19]
1000010bc: 14000038    	b	0x10000119c <_posix.write+0x160>
1000010c0: a9007e7f    	stp	xzr, xzr, [x19]
1000010c4: 1400002f    	b	0x100001180 <_posix.write+0x144>
1000010c8: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
1000010cc: 91144108    	add	x8, x8, #0x510
1000010d0: 1400002a    	b	0x100001178 <_posix.write+0x13c>
1000010d4: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
1000010d8: 91164108    	add	x8, x8, #0x590
1000010dc: 14000027    	b	0x100001178 <_posix.write+0x13c>
1000010e0: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
1000010e4: 9114c108    	add	x8, x8, #0x530
1000010e8: 14000024    	b	0x100001178 <_posix.write+0x13c>
1000010ec: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
1000010f0: 9113c108    	add	x8, x8, #0x4f0
1000010f4: 14000021    	b	0x100001178 <_posix.write+0x13c>
1000010f8: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
1000010fc: 91130108    	add	x8, x8, #0x4c0
100001100: 1400001e    	b	0x100001178 <_posix.write+0x13c>
100001104: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001108: 91148108    	add	x8, x8, #0x520
10000110c: 1400001b    	b	0x100001178 <_posix.write+0x13c>
100001110: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001114: 91150108    	add	x8, x8, #0x540
100001118: 14000018    	b	0x100001178 <_posix.write+0x13c>
10000111c: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001120: 91154108    	add	x8, x8, #0x550
100001124: 14000015    	b	0x100001178 <_posix.write+0x13c>
100001128: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
10000112c: 91158108    	add	x8, x8, #0x560
100001130: 14000012    	b	0x100001178 <_posix.write+0x13c>
100001134: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001138: 91168108    	add	x8, x8, #0x5a0
10000113c: 1400000f    	b	0x100001178 <_posix.write+0x13c>
100001140: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001144: 91134108    	add	x8, x8, #0x4d0
100001148: 1400000c    	b	0x100001178 <_posix.write+0x13c>
10000114c: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001150: 91140108    	add	x8, x8, #0x500
100001154: 14000009    	b	0x100001178 <_posix.write+0x13c>
100001158: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
10000115c: 91160108    	add	x8, x8, #0x580
100001160: 14000006    	b	0x100001178 <_posix.write+0x13c>
100001164: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001168: 9115c108    	add	x8, x8, #0x570
10000116c: 14000003    	b	0x100001178 <_posix.write+0x13c>
100001170: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
100001174: 91138108    	add	x8, x8, #0x4e0
100001178: 3dc00100    	ldr	q0, [x8]
10000117c: 3d800260    	str	q0, [x19]
100001180: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100001184: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100001188: a94157f6    	ldp	x22, x21, [sp, #0x10]
10000118c: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100001190: d65f03c0    	ret
100001194: 52800288    	mov	w8, #0x14               ; =20
100001198: 79001268    	strh	w8, [x19, #0x8]
10000119c: 17fffff9    	b	0x100001180 <_posix.write+0x144>

00000001000011a0 <_Io.Writer.fixedDrain>:
1000011a0: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
1000011a4: a90167fa    	stp	x26, x25, [sp, #0x10]
1000011a8: a9025ff8    	stp	x24, x23, [sp, #0x20]
1000011ac: a90357f6    	stp	x22, x21, [sp, #0x30]
1000011b0: a9044ff4    	stp	x20, x19, [sp, #0x40]
1000011b4: a9057bfd    	stp	x29, x30, [sp, #0x50]
1000011b8: 910143fd    	add	x29, sp, #0x50
1000011bc: aa0803f3    	mov	x19, x8
1000011c0: b40007e2    	cbz	x2, 0x1000012bc <_Io.Writer.fixedDrain+0x11c>
1000011c4: aa0103f5    	mov	x21, x1
1000011c8: aa0003f4    	mov	x20, x0
1000011cc: f1000457    	subs	x23, x2, #0x1
1000011d0: 540006e0    	b.eq	0x1000012ac <_Io.Writer.fixedDrain+0x10c>
1000011d4: f9400e88    	ldr	x8, [x20, #0x18]
1000011d8: 910022b8    	add	x24, x21, #0x8
1000011dc: aa1703f9    	mov	x25, x23
1000011e0: a97feb01    	ldp	x1, x26, [x24, #-0x8]
1000011e4: a940aa89    	ldp	x9, x10, [x20, #0x8]
1000011e8: cb08015b    	sub	x27, x10, x8
1000011ec: eb1b035f    	cmp	x26, x27
1000011f0: 9a9b3356    	csel	x22, x26, x27, lo
1000011f4: 8b080120    	add	x0, x9, x8
1000011f8: aa1603e2    	mov	x2, x22
1000011fc: 94000062    	bl	0x100001384 <dyld_stub_binder+0x100001384>
100001200: f9400e88    	ldr	x8, [x20, #0x18]
100001204: 8b160108    	add	x8, x8, x22
100001208: f9000e88    	str	x8, [x20, #0x18]
10000120c: eb1b035f    	cmp	x26, x27
100001210: 54000448    	b.hi	0x100001298 <_Io.Writer.fixedDrain+0xf8>
100001214: 91004318    	add	x24, x24, #0x10
100001218: f1000739    	subs	x25, x25, #0x1
10000121c: 54fffe21    	b.ne	0x1000011e0 <_Io.Writer.fixedDrain+0x40>
100001220: 8b1712a9    	add	x9, x21, x23, lsl #4
100001224: f9400538    	ldr	x24, [x9, #0x8]
100001228: b40004b8    	cbz	x24, 0x1000012bc <_Io.Writer.fixedDrain+0x11c>
10000122c: f9400135    	ldr	x21, [x9]
100001230: a940aa89    	ldp	x9, x10, [x20, #0x8]
100001234: 8b080136    	add	x22, x9, x8
100001238: cb080157    	sub	x23, x10, x8
10000123c: f100071f    	cmp	x24, #0x1
100001240: 54000121    	b.ne	0x100001264 <_Io.Writer.fixedDrain+0xc4>
100001244: 394002a1    	ldrb	w1, [x21]
100001248: aa1603e0    	mov	x0, x22
10000124c: aa1703e2    	mov	x2, x23
100001250: 94000050    	bl	0x100001390 <dyld_stub_binder+0x100001390>
100001254: f9400e88    	ldr	x8, [x20, #0x18]
100001258: 8b170108    	add	x8, x8, x23
10000125c: f9000e88    	str	x8, [x20, #0x18]
100001260: 1400000e    	b	0x100001298 <_Io.Writer.fixedDrain+0xf8>
100001264: eb1802f9    	subs	x25, x23, x24
100001268: 9a978317    	csel	x23, x24, x23, hi
10000126c: aa1603e0    	mov	x0, x22
100001270: aa1503e1    	mov	x1, x21
100001274: aa1703e2    	mov	x2, x23
100001278: 94000043    	bl	0x100001384 <dyld_stub_binder+0x100001384>
10000127c: f9400e88    	ldr	x8, [x20, #0x18]
100001280: 8b170108    	add	x8, x8, x23
100001284: f9000e88    	str	x8, [x20, #0x18]
100001288: 8b1802d6    	add	x22, x22, x24
10000128c: aa1903f7    	mov	x23, x25
100001290: ab19031f    	cmn	x24, x25
100001294: 54fffe83    	b.lo	0x100001264 <_Io.Writer.fixedDrain+0xc4>
100001298: 90000008    	adrp	x8, 0x100001000 <_main+0x938>
10000129c: 91170108    	add	x8, x8, #0x5c0
1000012a0: 3dc00100    	ldr	q0, [x8]
1000012a4: 3d800260    	str	q0, [x19]
1000012a8: 14000006    	b	0x1000012c0 <_Io.Writer.fixedDrain+0x120>
1000012ac: f9400e88    	ldr	x8, [x20, #0x18]
1000012b0: 8b1712a9    	add	x9, x21, x23, lsl #4
1000012b4: f9400538    	ldr	x24, [x9, #0x8]
1000012b8: b5fffbb8    	cbnz	x24, 0x10000122c <_Io.Writer.fixedDrain+0x8c>
1000012bc: a9007e7f    	stp	xzr, xzr, [x19]
1000012c0: a9457bfd    	ldp	x29, x30, [sp, #0x50]
1000012c4: a9444ff4    	ldp	x20, x19, [sp, #0x40]
1000012c8: a94357f6    	ldp	x22, x21, [sp, #0x30]
1000012cc: a9425ff8    	ldp	x24, x23, [sp, #0x20]
1000012d0: a94167fa    	ldp	x26, x25, [sp, #0x10]
1000012d4: a8c66ffc    	ldp	x28, x27, [sp], #0x60
1000012d8: d65f03c0    	ret

00000001000012dc <_Io.Writer.unimplementedSendFile>:
1000012dc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000012e0: 910003fd    	mov	x29, sp
1000012e4: 90000009    	adrp	x9, 0x100001000 <_main+0x938>
1000012e8: 9116c129    	add	x9, x9, #0x5b0
1000012ec: 3dc00120    	ldr	q0, [x9]
1000012f0: 3d800100    	str	q0, [x8]
1000012f4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000012f8: d65f03c0    	ret

00000001000012fc <_Io.Writer.noopFlush>:
1000012fc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001300: 910003fd    	mov	x29, sp
100001304: 52800000    	mov	w0, #0x0                ; =0
100001308: a8c17bfd    	ldp	x29, x30, [sp], #0x10
10000130c: d65f03c0    	ret

0000000100001310 <_Io.Writer.failingRebase>:
100001310: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001314: 910003fd    	mov	x29, sp
100001318: 52800040    	mov	w0, #0x2                ; =2
10000131c: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100001320: d65f03c0    	ret

0000000100001324 <_sigemptyset__thunk>:
100001324: 90000010    	adrp	x16, 0x100001000 <_main+0x938>
100001328: 910de210    	add	x16, x16, #0x378
10000132c: d61f0200    	br	x16

0000000100001330 <___error__thunk>:
100001330: 90000010    	adrp	x16, 0x100001000 <_main+0x938>
100001334: 910e7210    	add	x16, x16, #0x39c
100001338: d61f0200    	br	x16

000000010000133c <_sigaction__thunk>:
10000133c: 90000010    	adrp	x16, 0x100001000 <_main+0x938>
100001340: 910db210    	add	x16, x16, #0x36c
100001344: d61f0200    	br	x16

0000000100001348 <_memcpy__thunk>:
100001348: 90000010    	adrp	x16, 0x100001000 <_main+0x938>
10000134c: 910e1210    	add	x16, x16, #0x384
100001350: d61f0200    	br	x16

0000000100001354 <_write__thunk>:
100001354: 90000010    	adrp	x16, 0x100001000 <_main+0x938>
100001358: 910ea210    	add	x16, x16, #0x3a8
10000135c: d61f0200    	br	x16

0000000100001360 <_memset__thunk>:
100001360: 90000010    	adrp	x16, 0x100001000 <_main+0x938>
100001364: 910e4210    	add	x16, x16, #0x390
100001368: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

000000010000136c <__stubs>:
10000136c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001370: f9400210    	ldr	x16, [x16]
100001374: d61f0200    	br	x16
100001378: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
10000137c: f9400610    	ldr	x16, [x16, #0x8]
100001380: d61f0200    	br	x16
100001384: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001388: f9400a10    	ldr	x16, [x16, #0x10]
10000138c: d61f0200    	br	x16
100001390: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001394: f9400e10    	ldr	x16, [x16, #0x18]
100001398: d61f0200    	br	x16
10000139c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
1000013a0: f9401210    	ldr	x16, [x16, #0x20]
1000013a4: d61f0200    	br	x16
1000013a8: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
1000013ac: f9401610    	ldr	x16, [x16, #0x28]
1000013b0: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

00000001000013b4 <__stub_helper>:
1000013b4: f0000031    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
1000013b8: 91014231    	add	x17, x17, #0x50
1000013bc: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
1000013c0: f0000010    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
1000013c4: f9400210    	ldr	x16, [x16]
1000013c8: d61f0200    	br	x16
1000013cc: 18000050    	ldr	w16, 0x1000013d4 <__stub_helper+0x20>
1000013d0: 17fffff9    	b	0x1000013b4 <__stub_helper>
1000013d4: 00000000    	udf	#0x0
1000013d8: 18000050    	ldr	w16, 0x1000013e0 <__stub_helper+0x2c>
1000013dc: 17fffff6    	b	0x1000013b4 <__stub_helper>
1000013e0: 00000000    	udf	#0x0
1000013e4: 18000050    	ldr	w16, 0x1000013ec <__stub_helper+0x38>
1000013e8: 17fffff3    	b	0x1000013b4 <__stub_helper>
1000013ec: 00000000    	udf	#0x0
1000013f0: 18000050    	ldr	w16, 0x1000013f8 <__stub_helper+0x44>
1000013f4: 17fffff0    	b	0x1000013b4 <__stub_helper>
1000013f8: 00000000    	udf	#0x0
1000013fc: 18000050    	ldr	w16, 0x100001404 <__stub_helper+0x50>
100001400: 17ffffed    	b	0x1000013b4 <__stub_helper>
100001404: 00000000    	udf	#0x0
100001408: 18000050    	ldr	w16, 0x100001410 <__stub_helper+0x5c>
10000140c: 17ffffea    	b	0x1000013b4 <__stub_helper>
100001410: 00000000    	udf	#0x0

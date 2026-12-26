
sb_full:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001000006c8 <_main>:
1000006c8: a9bb6ffc    	stp	x28, x27, [sp, #-0x50]!
1000006cc: a9015ff8    	stp	x24, x23, [sp, #0x10]
1000006d0: a90257f6    	stp	x22, x21, [sp, #0x20]
1000006d4: a9034ff4    	stp	x20, x19, [sp, #0x30]
1000006d8: a9047bfd    	stp	x29, x30, [sp, #0x40]
1000006dc: 910103fd    	add	x29, sp, #0x40
1000006e0: d14043ff    	sub	sp, sp, #0x10, lsl #12  ; =0x10000
1000006e4: d10283ff    	sub	sp, sp, #0xa0
1000006e8: d2800008    	mov	x8, #0x0                ; =0
1000006ec: d10143b4    	sub	x20, x29, #0x50
1000006f0: f8687849    	ldr	x9, [x2, x8, lsl #3]
1000006f4: 91000508    	add	x8, x8, #0x1
1000006f8: b5ffffc9    	cbnz	x9, 0x1000006f0 <_main+0x28>
1000006fc: 2a0003e9    	mov	w9, w0
100000700: 900007ea    	adrp	x10, 0x1000fc000 <_output_emitted.main_module.__koru_grid_s+0xf3fa8>
100000704: 910a814a    	add	x10, x10, #0x2a0
100000708: a9002541    	stp	x1, x9, [x10]
10000070c: d1000508    	sub	x8, x8, #0x1
100000710: a9012142    	stp	x2, x8, [x10, #0x10]
100000714: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000718: 912e2108    	add	x8, x8, #0xb88
10000071c: f9004be8    	str	x8, [sp, #0x90]
100000720: 9100e3e0    	add	x0, sp, #0x38
100000724: 940001ec    	bl	0x100000ed4 <dyld_stub_binder+0x100000ed4>
100000728: 3100041f    	cmn	w0, #0x1
10000072c: 54000041    	b.ne	0x100000734 <_main+0x6c>
100000730: 940001f2    	bl	0x100000ef8 <dyld_stub_binder+0x100000ef8>
100000734: b9403be8    	ldr	w8, [sp, #0x38]
100000738: 29137fe8    	stp	w8, wzr, [sp, #0x98]
10000073c: 910243e1    	add	x1, sp, #0x90
100000740: 528001a0    	mov	w0, #0xd                ; =13
100000744: d2800002    	mov	x2, #0x0                ; =0
100000748: 940001e0    	bl	0x100000ec8 <dyld_stub_binder+0x100000ec8>
10000074c: 3100041f    	cmn	w0, #0x1
100000750: 54000041    	b.ne	0x100000758 <_main+0x90>
100000754: 940001e9    	bl	0x100000ef8 <dyld_stub_binder+0x100000ef8>
100000758: 52884808    	mov	w8, #0x4240             ; =16960
10000075c: 72a001e8    	movk	w8, #0xf, lsl #16
100000760: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
100000764: 3dc3dd33    	ldr	q19, [x9, #0xf70]
100000768: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
10000076c: 3dc3e120    	ldr	q0, [x9, #0xf80]
100000770: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
100000774: 3dc3e521    	ldr	q1, [x9, #0xf90]
100000778: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
10000077c: 3dc3e922    	ldr	q2, [x9, #0xfa0]
100000780: 90000049    	adrp	x9, 0x100008000 <dyld_stub_binder+0x100008000>
100000784: 91016129    	add	x9, x9, #0x58
100000788: 529999aa    	mov	w10, #0xcccd            ; =52429
10000078c: 72b9998a    	movk	w10, #0xcccc, lsl #16
100000790: 4e040d43    	dup.4s	v3, w10
100000794: 4f000544    	movi.4s	v4, #0xa
100000798: 9000000a    	adrp	x10, 0x100000000 <dyld_stub_binder+0x100000000>
10000079c: 3dc3ed45    	ldr	q5, [x10, #0xfb0]
1000007a0: 4f01e606    	movi.16b	v6, #0x30
1000007a4: 4f000607    	movi.4s	v7, #0x10
1000007a8: 5288480a    	mov	w10, #0x4240            ; =16960
1000007ac: 72a001ea    	movk	w10, #0xf, lsl #16
1000007b0: 6ea3c034    	umull2.2d	v20, v1, v3
1000007b4: 2ea3c035    	umull.2d	v21, v1, v3
1000007b8: 4e945ab4    	uzp2.4s	v20, v21, v20
1000007bc: 6f3d0694    	ushr.4s	v20, v20, #0x3
1000007c0: 4ea11c31    	mov.16b	v17, v1
1000007c4: 6ea49691    	mls.4s	v17, v20, v4
1000007c8: 6ea3c054    	umull2.2d	v20, v2, v3
1000007cc: 2ea3c055    	umull.2d	v21, v2, v3
1000007d0: 4e945ab4    	uzp2.4s	v20, v21, v20
1000007d4: 6f3d0694    	ushr.4s	v20, v20, #0x3
1000007d8: 4ea21c50    	mov.16b	v16, v2
1000007dc: 6ea49690    	mls.4s	v16, v20, v4
1000007e0: 6ea3c014    	umull2.2d	v20, v0, v3
1000007e4: 2ea3c015    	umull.2d	v21, v0, v3
1000007e8: 4e945ab4    	uzp2.4s	v20, v21, v20
1000007ec: 6f3d0694    	ushr.4s	v20, v20, #0x3
1000007f0: 4ea01c12    	mov.16b	v18, v0
1000007f4: 6ea49692    	mls.4s	v18, v20, v4
1000007f8: 6ea3c274    	umull2.2d	v20, v19, v3
1000007fc: 2ea3c275    	umull.2d	v21, v19, v3
100000800: 4e945ab4    	uzp2.4s	v20, v21, v20
100000804: 6f3d0694    	ushr.4s	v20, v20, #0x3
100000808: 4ea78675    	add.4s	v21, v19, v7
10000080c: 6ea49693    	mls.4s	v19, v20, v4
100000810: 4e056210    	tbl.16b	v16, { v16, v17, v18, v19 }, v5
100000814: 4ea61e10    	orr.16b	v16, v16, v6
100000818: 3c810530    	str	q16, [x9], #0x10
10000081c: 4ea78442    	add.4s	v2, v2, v7
100000820: 4ea78421    	add.4s	v1, v1, v7
100000824: 4ea78400    	add.4s	v0, v0, v7
100000828: 4eb51eb3    	mov.16b	v19, v21
10000082c: f100414a    	subs	x10, x10, #0x10
100000830: 54fffc01    	b.ne	0x1000007b0 <_main+0xe8>
100000834: 900007ea    	adrp	x10, 0x1000fc000 <_output_emitted.main_module.__koru_grid_s+0xf3fa8>
100000838: f9414d49    	ldr	x9, [x10, #0x298]
10000083c: d291fcab    	mov	x11, #0x8fe5            ; =36837
100000840: f2a2544b    	movk	x11, #0x12a2, lsl #16
100000844: f2cbe62b    	movk	x11, #0x5f31, lsl #32
100000848: f2f12e0b    	movk	x11, #0x8970, lsl #48
10000084c: 529940ec    	mov	w12, #0xca07            ; =51719
100000850: 72a7734c    	movk	w12, #0x3b9a, lsl #16
100000854: 9000004d    	adrp	x13, 0x100008000 <dyld_stub_binder+0x100008000>
100000858: 910161ad    	add	x13, x13, #0x58
10000085c: 384015ae    	ldrb	w14, [x13], #0x1
100000860: 8b0e0129    	add	x9, x9, x14
100000864: 9b4b7d2e    	smulh	x14, x9, x11
100000868: 8b0901ce    	add	x14, x14, x9
10000086c: 935dfdcf    	asr	x15, x14, #29
100000870: 8b4efdee    	add	x14, x15, x14, lsr #63
100000874: 9b0ca5c9    	msub	x9, x14, x12, x9
100000878: f1000508    	subs	x8, x8, #0x1
10000087c: 54ffff01    	b.ne	0x10000085c <_main+0x194>
100000880: 90000055    	adrp	x21, 0x100008000 <dyld_stub_binder+0x100008000>
100000884: 9100c2b5    	add	x21, x21, #0x30
100000888: f9014d49    	str	x9, [x10, #0x298]
10000088c: 910243e8    	add	x8, sp, #0x90
100000890: a901a3f5    	stp	x21, x8, [sp, #0x18]
100000894: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000898: 3dc3f100    	ldr	q0, [x8, #0xfc0]
10000089c: 3d8003e0    	str	q0, [sp]
1000008a0: 3c8283e0    	stur	q0, [sp, #0x28]
1000008a4: f100013f    	cmp	x9, #0x0
1000008a8: da895528    	cneg	x8, x9, mi
1000008ac: b000000a    	adrp	x10, 0x100001000 <dyld_stub_binder+0x100001000>
1000008b0: 9104bd4a    	add	x10, x10, #0x12f
1000008b4: f101911f    	cmp	x8, #0x64
1000008b8: 540003c3    	b.lo	0x100000930 <_main+0x268>
1000008bc: 528007eb    	mov	w11, #0x3f              ; =63
1000008c0: d29eb86c    	mov	x12, #0xf5c3            ; =62915
1000008c4: f2ab850c    	movk	x12, #0x5c28, lsl #16
1000008c8: f2d851ec    	movk	x12, #0xc28f, lsl #32
1000008cc: f2e51eac    	movk	x12, #0x28f5, lsl #48
1000008d0: 52800c8d    	mov	w13, #0x64              ; =100
1000008d4: 9100e3ee    	add	x14, sp, #0x38
1000008d8: aa0803ef    	mov	x15, x8
1000008dc: d342fd08    	lsr	x8, x8, #2
1000008e0: 9bcc7d08    	umulh	x8, x8, x12
1000008e4: d342fd08    	lsr	x8, x8, #2
1000008e8: 9b0dbd10    	msub	x16, x8, x13, x15
1000008ec: 78707950    	ldrh	w16, [x10, x16, lsl #1]
1000008f0: 782b69d0    	strh	w16, [x14, x11]
1000008f4: d100096b    	sub	x11, x11, #0x2
1000008f8: d344fdef    	lsr	x15, x15, #4
1000008fc: f109c1ff    	cmp	x15, #0x270
100000900: 54fffec8    	b.hi	0x1000008d8 <_main+0x210>
100000904: 9100096b    	add	x11, x11, #0x2
100000908: f100251f    	cmp	x8, #0x9
10000090c: 54000189    	b.ls	0x10000093c <_main+0x274>
100000910: d100096b    	sub	x11, x11, #0x2
100000914: 78687948    	ldrh	w8, [x10, x8, lsl #1]
100000918: 9100e3ea    	add	x10, sp, #0x38
10000091c: 782b6948    	strh	w8, [x10, x11]
100000920: b7f80189    	tbnz	x9, #0x3f, 0x100000950 <_main+0x288>
100000924: f101057f    	cmp	x11, #0x41
100000928: 54000200    	b.eq	0x100000968 <_main+0x2a0>
10000092c: 1400006b    	b	0x100000ad8 <_main+0x410>
100000930: 5280082b    	mov	w11, #0x41              ; =65
100000934: f100251f    	cmp	x8, #0x9
100000938: 54fffec8    	b.hi	0x100000910 <_main+0x248>
10000093c: d100056b    	sub	x11, x11, #0x1
100000940: 321c0508    	orr	w8, w8, #0x30
100000944: 9100e3ea    	add	x10, sp, #0x38
100000948: 382b6948    	strb	w8, [x10, x11]
10000094c: b6fffec9    	tbz	x9, #0x3f, 0x100000924 <_main+0x25c>
100000950: d100056b    	sub	x11, x11, #0x1
100000954: 9100e3e8    	add	x8, sp, #0x38
100000958: 528005a9    	mov	w9, #0x2d               ; =45
10000095c: 382b6909    	strb	w9, [x8, x11]
100000960: f101057f    	cmp	x11, #0x41
100000964: 54000ba1    	b.ne	0x100000ad8 <_main+0x410>
100000968: b0000013    	adrp	x19, 0x100001000 <dyld_stub_binder+0x100001000>
10000096c: 91049a73    	add	x19, x19, #0x126
100000970: 52800036    	mov	w22, #0x1               ; =1
100000974: a942a3e9    	ldp	x9, x8, [sp, #0x28]
100000978: eb09011f    	cmp	x8, x9
10000097c: 54000203    	b.lo	0x1000009bc <_main+0x2f4>
100000980: f9400fe8    	ldr	x8, [sp, #0x18]
100000984: f9400109    	ldr	x9, [x8]
100000988: a9005a93    	stp	x19, x22, [x20]
10000098c: 9100e3e8    	add	x8, sp, #0x38
100000990: 910063e0    	add	x0, sp, #0x18
100000994: d10143a1    	sub	x1, x29, #0x50
100000998: 52800022    	mov	w2, #0x1                ; =1
10000099c: 52800023    	mov	w3, #0x1                ; =1
1000009a0: d63f0120    	blr	x9
1000009a4: 794083e8    	ldrh	w8, [sp, #0x40]
1000009a8: 35000ea8    	cbnz	w8, 0x100000b7c <_main+0x4b4>
1000009ac: f9401fe8    	ldr	x8, [sp, #0x38]
1000009b0: b4fffe28    	cbz	x8, 0x100000974 <_main+0x2ac>
1000009b4: f9401be3    	ldr	x3, [sp, #0x30]
1000009b8: 14000006    	b	0x1000009d0 <_main+0x308>
1000009bc: f94013e9    	ldr	x9, [sp, #0x20]
1000009c0: 5280014a    	mov	w10, #0xa               ; =10
1000009c4: 3828692a    	strb	w10, [x9, x8]
1000009c8: f9401be8    	ldr	x8, [sp, #0x30]
1000009cc: 91000503    	add	x3, x8, #0x1
1000009d0: f94013e2    	ldr	x2, [sp, #0x20]
1000009d4: 9100e3e0    	add	x0, sp, #0x38
1000009d8: 52800021    	mov	w1, #0x1                ; =1
1000009dc: 9400006f    	bl	0x100000b98 <_posix.write>
1000009e0: d2800016    	mov	x22, #0x0               ; =0
1000009e4: 794083e8    	ldrh	w8, [sp, #0x40]
1000009e8: f9401fe9    	ldr	x9, [sp, #0x38]
1000009ec: 7100011f    	cmp	w8, #0x0
1000009f0: 9a9f0128    	csel	x8, x9, xzr, eq
1000009f4: 910243e8    	add	x8, sp, #0x90
1000009f8: a903a3f5    	stp	x21, x8, [sp, #0x38]
1000009fc: 3dc003e0    	ldr	q0, [sp]
100000a00: 3c8483e0    	stur	q0, [sp, #0x48]
100000a04: b0000015    	adrp	x21, 0x100001000 <dyld_stub_binder+0x100001000>
100000a08: 91049eb5    	add	x21, x21, #0x127
100000a0c: 52800117    	mov	w23, #0x8               ; =8
100000a10: 8b1602a1    	add	x1, x21, x22
100000a14: a944a3e9    	ldp	x9, x8, [sp, #0x48]
100000a18: cb1602f3    	sub	x19, x23, x22
100000a1c: 8b13010a    	add	x10, x8, x19
100000a20: eb09015f    	cmp	x10, x9
100000a24: 54000188    	b.hi	0x100000a54 <_main+0x38c>
100000a28: f94023e9    	ldr	x9, [sp, #0x40]
100000a2c: 8b080120    	add	x0, x9, x8
100000a30: aa1303e2    	mov	x2, x19
100000a34: 9400012b    	bl	0x100000ee0 <dyld_stub_binder+0x100000ee0>
100000a38: f9402be8    	ldr	x8, [sp, #0x50]
100000a3c: 8b130108    	add	x8, x8, x19
100000a40: f9002be8    	str	x8, [sp, #0x50]
100000a44: 8b160276    	add	x22, x19, x22
100000a48: f10022df    	cmp	x22, #0x8
100000a4c: 54fffe23    	b.lo	0x100000a10 <_main+0x348>
100000a50: 14000010    	b	0x100000a90 <_main+0x3c8>
100000a54: f9401fe8    	ldr	x8, [sp, #0x38]
100000a58: f9400109    	ldr	x9, [x8]
100000a5c: a9004e81    	stp	x1, x19, [x20]
100000a60: 910063e8    	add	x8, sp, #0x18
100000a64: 9100e3e0    	add	x0, sp, #0x38
100000a68: d10143a1    	sub	x1, x29, #0x50
100000a6c: 52800022    	mov	w2, #0x1                ; =1
100000a70: 52800023    	mov	w3, #0x1                ; =1
100000a74: d63f0120    	blr	x9
100000a78: 794043e8    	ldrh	w8, [sp, #0x20]
100000a7c: 350007a8    	cbnz	w8, 0x100000b70 <_main+0x4a8>
100000a80: f9400ff3    	ldr	x19, [sp, #0x18]
100000a84: 8b160276    	add	x22, x19, x22
100000a88: f10022df    	cmp	x22, #0x8
100000a8c: 54fffc23    	b.lo	0x100000a10 <_main+0x348>
100000a90: f94023e2    	ldr	x2, [sp, #0x40]
100000a94: f9402be3    	ldr	x3, [sp, #0x50]
100000a98: 9100e3e0    	add	x0, sp, #0x38
100000a9c: 52800021    	mov	w1, #0x1                ; =1
100000aa0: 9400003e    	bl	0x100000b98 <_posix.write>
100000aa4: 794083e8    	ldrh	w8, [sp, #0x40]
100000aa8: f9401fe9    	ldr	x9, [sp, #0x38]
100000aac: 7100011f    	cmp	w8, #0x0
100000ab0: 9a9f0128    	csel	x8, x9, xzr, eq
100000ab4: 52800000    	mov	w0, #0x0                ; =0
100000ab8: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
100000abc: 910283ff    	add	sp, sp, #0xa0
100000ac0: a9447bfd    	ldp	x29, x30, [sp, #0x40]
100000ac4: a9434ff4    	ldp	x20, x19, [sp, #0x30]
100000ac8: a94257f6    	ldp	x22, x21, [sp, #0x20]
100000acc: a9415ff8    	ldp	x24, x23, [sp, #0x10]
100000ad0: a8c56ffc    	ldp	x28, x27, [sp], #0x50
100000ad4: d65f03c0    	ret
100000ad8: d2800016    	mov	x22, #0x0               ; =0
100000adc: 9100e3e8    	add	x8, sp, #0x38
100000ae0: 8b0b0117    	add	x23, x8, x11
100000ae4: 52800828    	mov	w8, #0x41               ; =65
100000ae8: cb0b0118    	sub	x24, x8, x11
100000aec: 8b1602e1    	add	x1, x23, x22
100000af0: a942a3e9    	ldp	x9, x8, [sp, #0x28]
100000af4: cb160313    	sub	x19, x24, x22
100000af8: 8b13010a    	add	x10, x8, x19
100000afc: eb09015f    	cmp	x10, x9
100000b00: 54000188    	b.hi	0x100000b30 <_main+0x468>
100000b04: f94013e9    	ldr	x9, [sp, #0x20]
100000b08: 8b080120    	add	x0, x9, x8
100000b0c: aa1303e2    	mov	x2, x19
100000b10: 940000f4    	bl	0x100000ee0 <dyld_stub_binder+0x100000ee0>
100000b14: f9401be8    	ldr	x8, [sp, #0x30]
100000b18: 8b130108    	add	x8, x8, x19
100000b1c: f9001be8    	str	x8, [sp, #0x30]
100000b20: 8b160276    	add	x22, x19, x22
100000b24: eb1802df    	cmp	x22, x24
100000b28: 54fffe23    	b.lo	0x100000aec <_main+0x424>
100000b2c: 17ffff8f    	b	0x100000968 <_main+0x2a0>
100000b30: f9400fe8    	ldr	x8, [sp, #0x18]
100000b34: f9400109    	ldr	x9, [x8]
100000b38: a9084fe1    	stp	x1, x19, [sp, #0x80]
100000b3c: d10143a8    	sub	x8, x29, #0x50
100000b40: 910063e0    	add	x0, sp, #0x18
100000b44: 910203e1    	add	x1, sp, #0x80
100000b48: 52800022    	mov	w2, #0x1                ; =1
100000b4c: 52800023    	mov	w3, #0x1                ; =1
100000b50: d63f0120    	blr	x9
100000b54: 79401288    	ldrh	w8, [x20, #0x8]
100000b58: 35000128    	cbnz	w8, 0x100000b7c <_main+0x4b4>
100000b5c: f9400293    	ldr	x19, [x20]
100000b60: 8b160276    	add	x22, x19, x22
100000b64: eb1802df    	cmp	x22, x24
100000b68: 54fffc23    	b.lo	0x100000aec <_main+0x424>
100000b6c: 17ffff7f    	b	0x100000968 <_main+0x2a0>
100000b70: d2800003    	mov	x3, #0x0                ; =0
100000b74: 910243e2    	add	x2, sp, #0x90
100000b78: 17ffffc8    	b	0x100000a98 <_main+0x3d0>
100000b7c: d2800003    	mov	x3, #0x0                ; =0
100000b80: 910243e2    	add	x2, sp, #0x90
100000b84: 17ffff94    	b	0x1000009d4 <_main+0x30c>

0000000100000b88 <_start.noopSigHandler>:
100000b88: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000b8c: 910003fd    	mov	x29, sp
100000b90: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000b94: d65f03c0    	ret

0000000100000b98 <_posix.write>:
100000b98: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100000b9c: a90157f6    	stp	x22, x21, [sp, #0x10]
100000ba0: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000ba4: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000ba8: 9100c3fd    	add	x29, sp, #0x30
100000bac: aa0003f3    	mov	x19, x0
100000bb0: b4000363    	cbz	x3, 0x100000c1c <_posix.write+0x84>
100000bb4: aa0203f4    	mov	x20, x2
100000bb8: aa0103f5    	mov	x21, x1
100000bbc: 12b00008    	mov	w8, #0x7fffffff         ; =2147483647
100000bc0: eb08007f    	cmp	x3, x8
100000bc4: 9a883076    	csel	x22, x3, x8, lo
100000bc8: b0000018    	adrp	x24, 0x100001000 <dyld_stub_binder+0x100001000>
100000bcc: 91038318    	add	x24, x24, #0xe0
100000bd0: aa1503e0    	mov	x0, x21
100000bd4: aa1403e1    	mov	x1, x20
100000bd8: aa1603e2    	mov	x2, x22
100000bdc: 940000ca    	bl	0x100000f04 <dyld_stub_binder+0x100000f04>
100000be0: aa0003f7    	mov	x23, x0
100000be4: b100041f    	cmn	x0, #0x1
100000be8: 54000141    	b.ne	0x100000c10 <_posix.write+0x78>
100000bec: 940000c3    	bl	0x100000ef8 <dyld_stub_binder+0x100000ef8>
100000bf0: b9400008    	ldr	w8, [x0]
100000bf4: 12003d09    	and	w9, w8, #0xffff
100000bf8: 7101153f    	cmp	w9, #0x45
100000bfc: 540007a8    	b.hi	0x100000cf0 <_posix.write+0x158>
100000c00: 10fffe89    	adr	x9, 0x100000bd0 <_posix.write+0x38>
100000c04: 38686b0a    	ldrb	w10, [x24, x8]
100000c08: 8b0a0929    	add	x9, x9, x10, lsl #2
100000c0c: d61f0120    	br	x9
100000c10: 7900127f    	strh	wzr, [x19, #0x8]
100000c14: f9000277    	str	x23, [x19]
100000c18: 14000038    	b	0x100000cf8 <_posix.write+0x160>
100000c1c: a9007e7f    	stp	xzr, xzr, [x19]
100000c20: 1400002f    	b	0x100000cdc <_posix.write+0x144>
100000c24: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c28: 91008108    	add	x8, x8, #0x20
100000c2c: 1400002a    	b	0x100000cd4 <_posix.write+0x13c>
100000c30: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c34: 91028108    	add	x8, x8, #0xa0
100000c38: 14000027    	b	0x100000cd4 <_posix.write+0x13c>
100000c3c: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c40: 91010108    	add	x8, x8, #0x40
100000c44: 14000024    	b	0x100000cd4 <_posix.write+0x13c>
100000c48: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c4c: 91000108    	add	x8, x8, #0x0
100000c50: 14000021    	b	0x100000cd4 <_posix.write+0x13c>
100000c54: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000c58: 913f4108    	add	x8, x8, #0xfd0
100000c5c: 1400001e    	b	0x100000cd4 <_posix.write+0x13c>
100000c60: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c64: 9100c108    	add	x8, x8, #0x30
100000c68: 1400001b    	b	0x100000cd4 <_posix.write+0x13c>
100000c6c: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c70: 91014108    	add	x8, x8, #0x50
100000c74: 14000018    	b	0x100000cd4 <_posix.write+0x13c>
100000c78: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c7c: 91018108    	add	x8, x8, #0x60
100000c80: 14000015    	b	0x100000cd4 <_posix.write+0x13c>
100000c84: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c88: 9101c108    	add	x8, x8, #0x70
100000c8c: 14000012    	b	0x100000cd4 <_posix.write+0x13c>
100000c90: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000c94: 9102c108    	add	x8, x8, #0xb0
100000c98: 1400000f    	b	0x100000cd4 <_posix.write+0x13c>
100000c9c: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000ca0: 913f8108    	add	x8, x8, #0xfe0
100000ca4: 1400000c    	b	0x100000cd4 <_posix.write+0x13c>
100000ca8: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000cac: 91004108    	add	x8, x8, #0x10
100000cb0: 14000009    	b	0x100000cd4 <_posix.write+0x13c>
100000cb4: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000cb8: 91024108    	add	x8, x8, #0x90
100000cbc: 14000006    	b	0x100000cd4 <_posix.write+0x13c>
100000cc0: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000cc4: 91020108    	add	x8, x8, #0x80
100000cc8: 14000003    	b	0x100000cd4 <_posix.write+0x13c>
100000ccc: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000cd0: 913fc108    	add	x8, x8, #0xff0
100000cd4: 3dc00100    	ldr	q0, [x8]
100000cd8: 3d800260    	str	q0, [x19]
100000cdc: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000ce0: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000ce4: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000ce8: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100000cec: d65f03c0    	ret
100000cf0: 52800288    	mov	w8, #0x14               ; =20
100000cf4: 79001268    	strh	w8, [x19, #0x8]
100000cf8: 17fffff9    	b	0x100000cdc <_posix.write+0x144>

0000000100000cfc <_Io.Writer.fixedDrain>:
100000cfc: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100000d00: a90167fa    	stp	x26, x25, [sp, #0x10]
100000d04: a9025ff8    	stp	x24, x23, [sp, #0x20]
100000d08: a90357f6    	stp	x22, x21, [sp, #0x30]
100000d0c: a9044ff4    	stp	x20, x19, [sp, #0x40]
100000d10: a9057bfd    	stp	x29, x30, [sp, #0x50]
100000d14: 910143fd    	add	x29, sp, #0x50
100000d18: aa0803f3    	mov	x19, x8
100000d1c: b40007e2    	cbz	x2, 0x100000e18 <_Io.Writer.fixedDrain+0x11c>
100000d20: aa0103f5    	mov	x21, x1
100000d24: aa0003f4    	mov	x20, x0
100000d28: f1000457    	subs	x23, x2, #0x1
100000d2c: 540006e0    	b.eq	0x100000e08 <_Io.Writer.fixedDrain+0x10c>
100000d30: f9400e88    	ldr	x8, [x20, #0x18]
100000d34: 910022b8    	add	x24, x21, #0x8
100000d38: aa1703f9    	mov	x25, x23
100000d3c: a97feb01    	ldp	x1, x26, [x24, #-0x8]
100000d40: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000d44: cb08015b    	sub	x27, x10, x8
100000d48: eb1b035f    	cmp	x26, x27
100000d4c: 9a9b3356    	csel	x22, x26, x27, lo
100000d50: 8b080120    	add	x0, x9, x8
100000d54: aa1603e2    	mov	x2, x22
100000d58: 94000062    	bl	0x100000ee0 <dyld_stub_binder+0x100000ee0>
100000d5c: f9400e88    	ldr	x8, [x20, #0x18]
100000d60: 8b160108    	add	x8, x8, x22
100000d64: f9000e88    	str	x8, [x20, #0x18]
100000d68: eb1b035f    	cmp	x26, x27
100000d6c: 54000448    	b.hi	0x100000df4 <_Io.Writer.fixedDrain+0xf8>
100000d70: 91004318    	add	x24, x24, #0x10
100000d74: f1000739    	subs	x25, x25, #0x1
100000d78: 54fffe21    	b.ne	0x100000d3c <_Io.Writer.fixedDrain+0x40>
100000d7c: 8b1712a9    	add	x9, x21, x23, lsl #4
100000d80: f9400538    	ldr	x24, [x9, #0x8]
100000d84: b40004b8    	cbz	x24, 0x100000e18 <_Io.Writer.fixedDrain+0x11c>
100000d88: f9400135    	ldr	x21, [x9]
100000d8c: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000d90: 8b080136    	add	x22, x9, x8
100000d94: cb080157    	sub	x23, x10, x8
100000d98: f100071f    	cmp	x24, #0x1
100000d9c: 54000121    	b.ne	0x100000dc0 <_Io.Writer.fixedDrain+0xc4>
100000da0: 394002a1    	ldrb	w1, [x21]
100000da4: aa1603e0    	mov	x0, x22
100000da8: aa1703e2    	mov	x2, x23
100000dac: 94000050    	bl	0x100000eec <dyld_stub_binder+0x100000eec>
100000db0: f9400e88    	ldr	x8, [x20, #0x18]
100000db4: 8b170108    	add	x8, x8, x23
100000db8: f9000e88    	str	x8, [x20, #0x18]
100000dbc: 1400000e    	b	0x100000df4 <_Io.Writer.fixedDrain+0xf8>
100000dc0: eb1802f9    	subs	x25, x23, x24
100000dc4: 9a978317    	csel	x23, x24, x23, hi
100000dc8: aa1603e0    	mov	x0, x22
100000dcc: aa1503e1    	mov	x1, x21
100000dd0: aa1703e2    	mov	x2, x23
100000dd4: 94000043    	bl	0x100000ee0 <dyld_stub_binder+0x100000ee0>
100000dd8: f9400e88    	ldr	x8, [x20, #0x18]
100000ddc: 8b170108    	add	x8, x8, x23
100000de0: f9000e88    	str	x8, [x20, #0x18]
100000de4: 8b1802d6    	add	x22, x22, x24
100000de8: aa1903f7    	mov	x23, x25
100000dec: ab19031f    	cmn	x24, x25
100000df0: 54fffe83    	b.lo	0x100000dc0 <_Io.Writer.fixedDrain+0xc4>
100000df4: b0000008    	adrp	x8, 0x100001000 <dyld_stub_binder+0x100001000>
100000df8: 91034108    	add	x8, x8, #0xd0
100000dfc: 3dc00100    	ldr	q0, [x8]
100000e00: 3d800260    	str	q0, [x19]
100000e04: 14000006    	b	0x100000e1c <_Io.Writer.fixedDrain+0x120>
100000e08: f9400e88    	ldr	x8, [x20, #0x18]
100000e0c: 8b1712a9    	add	x9, x21, x23, lsl #4
100000e10: f9400538    	ldr	x24, [x9, #0x8]
100000e14: b5fffbb8    	cbnz	x24, 0x100000d88 <_Io.Writer.fixedDrain+0x8c>
100000e18: a9007e7f    	stp	xzr, xzr, [x19]
100000e1c: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100000e20: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100000e24: a94357f6    	ldp	x22, x21, [sp, #0x30]
100000e28: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100000e2c: a94167fa    	ldp	x26, x25, [sp, #0x10]
100000e30: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100000e34: d65f03c0    	ret

0000000100000e38 <_Io.Writer.unimplementedSendFile>:
100000e38: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000e3c: 910003fd    	mov	x29, sp
100000e40: b0000009    	adrp	x9, 0x100001000 <dyld_stub_binder+0x100001000>
100000e44: 91030129    	add	x9, x9, #0xc0
100000e48: 3dc00120    	ldr	q0, [x9]
100000e4c: 3d800100    	str	q0, [x8]
100000e50: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000e54: d65f03c0    	ret

0000000100000e58 <_Io.Writer.noopFlush>:
100000e58: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000e5c: 910003fd    	mov	x29, sp
100000e60: 52800000    	mov	w0, #0x0                ; =0
100000e64: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000e68: d65f03c0    	ret

0000000100000e6c <_Io.Writer.failingRebase>:
100000e6c: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000e70: 910003fd    	mov	x29, sp
100000e74: 52800040    	mov	w0, #0x2                ; =2
100000e78: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000e7c: d65f03c0    	ret

0000000100000e80 <_sigemptyset__thunk>:
100000e80: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000e84: 913b5210    	add	x16, x16, #0xed4
100000e88: d61f0200    	br	x16

0000000100000e8c <___error__thunk>:
100000e8c: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000e90: 913be210    	add	x16, x16, #0xef8
100000e94: d61f0200    	br	x16

0000000100000e98 <_sigaction__thunk>:
100000e98: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000e9c: 913b2210    	add	x16, x16, #0xec8
100000ea0: d61f0200    	br	x16

0000000100000ea4 <_memcpy__thunk>:
100000ea4: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000ea8: 913b8210    	add	x16, x16, #0xee0
100000eac: d61f0200    	br	x16

0000000100000eb0 <_write__thunk>:
100000eb0: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000eb4: 913c1210    	add	x16, x16, #0xf04
100000eb8: d61f0200    	br	x16

0000000100000ebc <_memset__thunk>:
100000ebc: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000ec0: 913bb210    	add	x16, x16, #0xeec
100000ec4: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100000ec8 <__stubs>:
100000ec8: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000ecc: f9400210    	ldr	x16, [x16]
100000ed0: d61f0200    	br	x16
100000ed4: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000ed8: f9400610    	ldr	x16, [x16, #0x8]
100000edc: d61f0200    	br	x16
100000ee0: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000ee4: f9400a10    	ldr	x16, [x16, #0x10]
100000ee8: d61f0200    	br	x16
100000eec: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000ef0: f9400e10    	ldr	x16, [x16, #0x18]
100000ef4: d61f0200    	br	x16
100000ef8: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000efc: f9401210    	ldr	x16, [x16, #0x20]
100000f00: d61f0200    	br	x16
100000f04: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000f08: f9401610    	ldr	x16, [x16, #0x28]
100000f0c: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

0000000100000f10 <__stub_helper>:
100000f10: 90000051    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
100000f14: 91014231    	add	x17, x17, #0x50
100000f18: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
100000f1c: 90000030    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
100000f20: f9400210    	ldr	x16, [x16]
100000f24: d61f0200    	br	x16
100000f28: 18000050    	ldr	w16, 0x100000f30 <__stub_helper+0x20>
100000f2c: 17fffff9    	b	0x100000f10 <__stub_helper>
100000f30: 00000000    	udf	#0x0
100000f34: 18000050    	ldr	w16, 0x100000f3c <__stub_helper+0x2c>
100000f38: 17fffff6    	b	0x100000f10 <__stub_helper>
100000f3c: 00000000    	udf	#0x0
100000f40: 18000050    	ldr	w16, 0x100000f48 <__stub_helper+0x38>
100000f44: 17fffff3    	b	0x100000f10 <__stub_helper>
100000f48: 00000000    	udf	#0x0
100000f4c: 18000050    	ldr	w16, 0x100000f54 <__stub_helper+0x44>
100000f50: 17fffff0    	b	0x100000f10 <__stub_helper>
100000f54: 00000000    	udf	#0x0
100000f58: 18000050    	ldr	w16, 0x100000f60 <__stub_helper+0x50>
100000f5c: 17ffffed    	b	0x100000f10 <__stub_helper>
100000f60: 00000000    	udf	#0x0
100000f64: 18000050    	ldr	w16, 0x100000f6c <__stub_helper+0x5c>
100000f68: 17ffffea    	b	0x100000f10 <__stub_helper>
100000f6c: 00000000    	udf	#0x0

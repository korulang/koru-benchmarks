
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
1000006fc: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000700: 9101614a    	add	x10, x10, #0x58
100000704: a9002541    	stp	x1, x9, [x10]
100000708: d1000508    	sub	x8, x8, #0x1
10000070c: a9012142    	stp	x2, x8, [x10, #0x10]
100000710: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000714: 91286108    	add	x8, x8, #0xa18
100000718: f90007e8    	str	x8, [sp, #0x8]
10000071c: d10263a0    	sub	x0, x29, #0x98
100000720: 94000138    	bl	0x100000c00 <dyld_stub_binder+0x100000c00>
100000724: 3100041f    	cmn	w0, #0x1
100000728: 54000041    	b.ne	0x100000730 <_main+0x68>
10000072c: 9400013e    	bl	0x100000c24 <dyld_stub_binder+0x100000c24>
100000730: b9402288    	ldr	w8, [x20, #0x20]
100000734: 29027fe8    	stp	w8, wzr, [sp, #0x10]
100000738: 910023e1    	add	x1, sp, #0x8
10000073c: 528001a0    	mov	w0, #0xd                ; =13
100000740: d2800002    	mov	x2, #0x0                ; =0
100000744: 9400012c    	bl	0x100000bf4 <dyld_stub_binder+0x100000bf4>
100000748: 3100041f    	cmn	w0, #0x1
10000074c: 54000041    	b.ne	0x100000754 <_main+0x8c>
100000750: 94000135    	bl	0x100000c24 <dyld_stub_binder+0x100000c24>
100000754: d2800008    	mov	x8, #0x0                ; =0
100000758: d2800009    	mov	x9, #0x0                ; =0
10000075c: 5290900a    	mov	w10, #0x8480            ; =33920
100000760: 72a003ca    	movk	w10, #0x1e, lsl #16
100000764: 529999ab    	mov	w11, #0xcccd            ; =52429
100000768: 72b9998b    	movk	w11, #0xcccc, lsl #16
10000076c: 5280014c    	mov	w12, #0xa               ; =10
100000770: 14000007    	b	0x10000078c <_main+0xc4>
100000774: d280000d    	mov	x13, #0x0               ; =0
100000778: aa0903ef    	mov	x15, x9
10000077c: 8b0801a8    	add	x8, x13, x8
100000780: 8b0f0108    	add	x8, x8, x15
100000784: eb0a013f    	cmp	x9, x10
100000788: 54000200    	b.eq	0x1000007c8 <_main+0x100>
10000078c: aa0903ed    	mov	x13, x9
100000790: 91000529    	add	x9, x9, #0x1
100000794: f10025bf    	cmp	x13, #0x9
100000798: 54fffee3    	b.lo	0x100000774 <_main+0xac>
10000079c: d280000d    	mov	x13, #0x0               ; =0
1000007a0: aa0903ee    	mov	x14, x9
1000007a4: 2a0e03ef    	mov	w15, w14
1000007a8: 9bab7def    	umull	x15, w15, w11
1000007ac: d363fdef    	lsr	x15, x15, #35
1000007b0: 1b0cb9f0    	msub	w16, w15, w12, w14
1000007b4: 8b1001ad    	add	x13, x13, x16
1000007b8: f1018ddf    	cmp	x14, #0x63
1000007bc: aa0f03ee    	mov	x14, x15
1000007c0: 54ffff28    	b.hi	0x1000007a4 <_main+0xdc>
1000007c4: 17ffffee    	b	0x10000077c <_main+0xb4>
1000007c8: 90000049    	adrp	x9, 0x100008000 <dyld_stub_binder+0x100008000>
1000007cc: 9100c129    	add	x9, x9, #0x30
1000007d0: 910023ea    	add	x10, sp, #0x8
1000007d4: a9002a89    	stp	x9, x10, [x20]
1000007d8: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
1000007dc: 3dc32920    	ldr	q0, [x9, #0xca0]
1000007e0: 3d800680    	str	q0, [x20, #0x10]
1000007e4: f100011f    	cmp	x8, #0x0
1000007e8: da885509    	cneg	x9, x8, mi
1000007ec: 9000000a    	adrp	x10, 0x100000000 <dyld_stub_binder+0x100000000>
1000007f0: 9133454a    	add	x10, x10, #0xcd1
1000007f4: f101913f    	cmp	x9, #0x64
1000007f8: 540003c3    	b.lo	0x100000870 <_main+0x1a8>
1000007fc: 528007eb    	mov	w11, #0x3f              ; =63
100000800: d29eb86c    	mov	x12, #0xf5c3            ; =62915
100000804: f2ab850c    	movk	x12, #0x5c28, lsl #16
100000808: f2d851ec    	movk	x12, #0xc28f, lsl #32
10000080c: f2e51eac    	movk	x12, #0x28f5, lsl #48
100000810: 52800c8d    	mov	w13, #0x64              ; =100
100000814: d10263ae    	sub	x14, x29, #0x98
100000818: aa0903ef    	mov	x15, x9
10000081c: d342fd29    	lsr	x9, x9, #2
100000820: 9bcc7d29    	umulh	x9, x9, x12
100000824: d342fd29    	lsr	x9, x9, #2
100000828: 9b0dbd30    	msub	x16, x9, x13, x15
10000082c: 78707950    	ldrh	w16, [x10, x16, lsl #1]
100000830: 782b69d0    	strh	w16, [x14, x11]
100000834: d100096b    	sub	x11, x11, #0x2
100000838: d344fdef    	lsr	x15, x15, #4
10000083c: f109c1ff    	cmp	x15, #0x270
100000840: 54fffec8    	b.hi	0x100000818 <_main+0x150>
100000844: 9100096b    	add	x11, x11, #0x2
100000848: f100253f    	cmp	x9, #0x9
10000084c: 54000189    	b.ls	0x10000087c <_main+0x1b4>
100000850: d100096b    	sub	x11, x11, #0x2
100000854: 78697949    	ldrh	w9, [x10, x9, lsl #1]
100000858: d10263aa    	sub	x10, x29, #0x98
10000085c: 782b6949    	strh	w9, [x10, x11]
100000860: b7f80188    	tbnz	x8, #0x3f, 0x100000890 <_main+0x1c8>
100000864: f101057f    	cmp	x11, #0x41
100000868: 54000200    	b.eq	0x1000008a8 <_main+0x1e0>
10000086c: 14000045    	b	0x100000980 <_main+0x2b8>
100000870: 5280082b    	mov	w11, #0x41              ; =65
100000874: f100253f    	cmp	x9, #0x9
100000878: 54fffec8    	b.hi	0x100000850 <_main+0x188>
10000087c: d100056b    	sub	x11, x11, #0x1
100000880: 321c0529    	orr	w9, w9, #0x30
100000884: d10263aa    	sub	x10, x29, #0x98
100000888: 382b6949    	strb	w9, [x10, x11]
10000088c: b6fffec8    	tbz	x8, #0x3f, 0x100000864 <_main+0x19c>
100000890: d100056b    	sub	x11, x11, #0x1
100000894: d10263a8    	sub	x8, x29, #0x98
100000898: 528005a9    	mov	w9, #0x2d               ; =45
10000089c: 382b6909    	strb	w9, [x8, x11]
1000008a0: f101057f    	cmp	x11, #0x41
1000008a4: 540006e1    	b.ne	0x100000980 <_main+0x2b8>
1000008a8: 90000013    	adrp	x19, 0x100000000 <dyld_stub_binder+0x100000000>
1000008ac: 91334273    	add	x19, x19, #0xcd0
1000008b0: 52800035    	mov	w21, #0x1               ; =1
1000008b4: a9412289    	ldp	x9, x8, [x20, #0x10]
1000008b8: eb09011f    	cmp	x8, x9
1000008bc: 54000243    	b.lo	0x100000904 <_main+0x23c>
1000008c0: f9400288    	ldr	x8, [x20]
1000008c4: f9400109    	ldr	x9, [x8]
1000008c8: a907d693    	stp	x19, x21, [x20, #0x78]
1000008cc: d10263a8    	sub	x8, x29, #0x98
1000008d0: d102e3a0    	sub	x0, x29, #0xb8
1000008d4: d10103a1    	sub	x1, x29, #0x40
1000008d8: 52800022    	mov	w2, #0x1                ; =1
1000008dc: 52800023    	mov	w3, #0x1                ; =1
1000008e0: d63f0120    	blr	x9
1000008e4: 79405288    	ldrh	w8, [x20, #0x28]
1000008e8: 350000a8    	cbnz	w8, 0x1000008fc <_main+0x234>
1000008ec: f9401288    	ldr	x8, [x20, #0x20]
1000008f0: b4fffe28    	cbz	x8, 0x1000008b4 <_main+0x1ec>
1000008f4: f9400e88    	ldr	x8, [x20, #0x18]
1000008f8: b5000108    	cbnz	x8, 0x100000918 <_main+0x250>
1000008fc: d2800014    	mov	x20, #0x0               ; =0
100000900: 14000018    	b	0x100000960 <_main+0x298>
100000904: f9400689    	ldr	x9, [x20, #0x8]
100000908: 5280014a    	mov	w10, #0xa               ; =10
10000090c: 3828692a    	strb	w10, [x9, x8]
100000910: f9400e88    	ldr	x8, [x20, #0x18]
100000914: 91000508    	add	x8, x8, #0x1
100000918: f9400693    	ldr	x19, [x20, #0x8]
10000091c: 12b00009    	mov	w9, #0x7fffffff         ; =2147483647
100000920: eb09011f    	cmp	x8, x9
100000924: 9a893115    	csel	x21, x8, x9, lo
100000928: 52800020    	mov	w0, #0x1                ; =1
10000092c: aa1303e1    	mov	x1, x19
100000930: aa1503e2    	mov	x2, x21
100000934: 940000bf    	bl	0x100000c30 <dyld_stub_binder+0x100000c30>
100000938: aa0003f4    	mov	x20, x0
10000093c: b100041f    	cmn	x0, #0x1
100000940: 54000101    	b.ne	0x100000960 <_main+0x298>
100000944: 940000b8    	bl	0x100000c24 <dyld_stub_binder+0x100000c24>
100000948: b9400008    	ldr	w8, [x0]
10000094c: 12003d09    	and	w9, w8, #0xffff
100000950: 7100113f    	cmp	w9, #0x4
100000954: 54fffea0    	b.eq	0x100000928 <_main+0x260>
100000958: 7100011f    	cmp	w8, #0x0
10000095c: 9a9f0294    	csel	x20, x20, xzr, eq
100000960: 52800000    	mov	w0, #0x0                ; =0
100000964: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
100000968: 910243ff    	add	sp, sp, #0x90
10000096c: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000970: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000974: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000978: a8c45ff8    	ldp	x24, x23, [sp], #0x40
10000097c: d65f03c0    	ret
100000980: d2800015    	mov	x21, #0x0               ; =0
100000984: d10263a8    	sub	x8, x29, #0x98
100000988: 8b0b0116    	add	x22, x8, x11
10000098c: 52800828    	mov	w8, #0x41               ; =65
100000990: cb0b0117    	sub	x23, x8, x11
100000994: 8b1502c1    	add	x1, x22, x21
100000998: a9412289    	ldp	x9, x8, [x20, #0x10]
10000099c: cb1502f3    	sub	x19, x23, x21
1000009a0: 8b13010a    	add	x10, x8, x19
1000009a4: eb09015f    	cmp	x10, x9
1000009a8: 54000188    	b.hi	0x1000009d8 <_main+0x310>
1000009ac: f9400689    	ldr	x9, [x20, #0x8]
1000009b0: 8b080120    	add	x0, x9, x8
1000009b4: aa1303e2    	mov	x2, x19
1000009b8: 94000095    	bl	0x100000c0c <dyld_stub_binder+0x100000c0c>
1000009bc: f9400e88    	ldr	x8, [x20, #0x18]
1000009c0: 8b130108    	add	x8, x8, x19
1000009c4: f9000e88    	str	x8, [x20, #0x18]
1000009c8: 8b150275    	add	x21, x19, x21
1000009cc: eb1702bf    	cmp	x21, x23
1000009d0: 54fffe23    	b.lo	0x100000994 <_main+0x2cc>
1000009d4: 17ffffb5    	b	0x1000008a8 <_main+0x1e0>
1000009d8: f9400288    	ldr	x8, [x20]
1000009dc: f9400109    	ldr	x9, [x8]
1000009e0: a906ce81    	stp	x1, x19, [x20, #0x68]
1000009e4: d10103a8    	sub	x8, x29, #0x40
1000009e8: d102e3a0    	sub	x0, x29, #0xb8
1000009ec: d10143a1    	sub	x1, x29, #0x50
1000009f0: 52800022    	mov	w2, #0x1                ; =1
1000009f4: 52800023    	mov	w3, #0x1                ; =1
1000009f8: d63f0120    	blr	x9
1000009fc: 79410288    	ldrh	w8, [x20, #0x80]
100000a00: 35fff7e8    	cbnz	w8, 0x1000008fc <_main+0x234>
100000a04: f9403e93    	ldr	x19, [x20, #0x78]
100000a08: 8b150275    	add	x21, x19, x21
100000a0c: eb1702bf    	cmp	x21, x23
100000a10: 54fffc23    	b.lo	0x100000994 <_main+0x2cc>
100000a14: 17ffffa5    	b	0x1000008a8 <_main+0x1e0>

0000000100000a18 <_start.noopSigHandler>:
100000a18: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000a1c: 910003fd    	mov	x29, sp
100000a20: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000a24: d65f03c0    	ret

0000000100000a28 <_Io.Writer.fixedDrain>:
100000a28: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100000a2c: a90167fa    	stp	x26, x25, [sp, #0x10]
100000a30: a9025ff8    	stp	x24, x23, [sp, #0x20]
100000a34: a90357f6    	stp	x22, x21, [sp, #0x30]
100000a38: a9044ff4    	stp	x20, x19, [sp, #0x40]
100000a3c: a9057bfd    	stp	x29, x30, [sp, #0x50]
100000a40: 910143fd    	add	x29, sp, #0x50
100000a44: aa0803f3    	mov	x19, x8
100000a48: b40007e2    	cbz	x2, 0x100000b44 <_Io.Writer.fixedDrain+0x11c>
100000a4c: aa0103f5    	mov	x21, x1
100000a50: aa0003f4    	mov	x20, x0
100000a54: f1000457    	subs	x23, x2, #0x1
100000a58: 540006e0    	b.eq	0x100000b34 <_Io.Writer.fixedDrain+0x10c>
100000a5c: f9400e88    	ldr	x8, [x20, #0x18]
100000a60: 910022b8    	add	x24, x21, #0x8
100000a64: aa1703f9    	mov	x25, x23
100000a68: a97feb01    	ldp	x1, x26, [x24, #-0x8]
100000a6c: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000a70: cb08015b    	sub	x27, x10, x8
100000a74: eb1b035f    	cmp	x26, x27
100000a78: 9a9b3356    	csel	x22, x26, x27, lo
100000a7c: 8b080120    	add	x0, x9, x8
100000a80: aa1603e2    	mov	x2, x22
100000a84: 94000062    	bl	0x100000c0c <dyld_stub_binder+0x100000c0c>
100000a88: f9400e88    	ldr	x8, [x20, #0x18]
100000a8c: 8b160108    	add	x8, x8, x22
100000a90: f9000e88    	str	x8, [x20, #0x18]
100000a94: eb1b035f    	cmp	x26, x27
100000a98: 54000448    	b.hi	0x100000b20 <_Io.Writer.fixedDrain+0xf8>
100000a9c: 91004318    	add	x24, x24, #0x10
100000aa0: f1000739    	subs	x25, x25, #0x1
100000aa4: 54fffe21    	b.ne	0x100000a68 <_Io.Writer.fixedDrain+0x40>
100000aa8: 8b1712a9    	add	x9, x21, x23, lsl #4
100000aac: f9400538    	ldr	x24, [x9, #0x8]
100000ab0: b40004b8    	cbz	x24, 0x100000b44 <_Io.Writer.fixedDrain+0x11c>
100000ab4: f9400135    	ldr	x21, [x9]
100000ab8: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000abc: 8b080136    	add	x22, x9, x8
100000ac0: cb080157    	sub	x23, x10, x8
100000ac4: f100071f    	cmp	x24, #0x1
100000ac8: 54000121    	b.ne	0x100000aec <_Io.Writer.fixedDrain+0xc4>
100000acc: 394002a1    	ldrb	w1, [x21]
100000ad0: aa1603e0    	mov	x0, x22
100000ad4: aa1703e2    	mov	x2, x23
100000ad8: 94000050    	bl	0x100000c18 <dyld_stub_binder+0x100000c18>
100000adc: f9400e88    	ldr	x8, [x20, #0x18]
100000ae0: 8b170108    	add	x8, x8, x23
100000ae4: f9000e88    	str	x8, [x20, #0x18]
100000ae8: 1400000e    	b	0x100000b20 <_Io.Writer.fixedDrain+0xf8>
100000aec: eb1802f9    	subs	x25, x23, x24
100000af0: 9a978317    	csel	x23, x24, x23, hi
100000af4: aa1603e0    	mov	x0, x22
100000af8: aa1503e1    	mov	x1, x21
100000afc: aa1703e2    	mov	x2, x23
100000b00: 94000043    	bl	0x100000c0c <dyld_stub_binder+0x100000c0c>
100000b04: f9400e88    	ldr	x8, [x20, #0x18]
100000b08: 8b170108    	add	x8, x8, x23
100000b0c: f9000e88    	str	x8, [x20, #0x18]
100000b10: 8b1802d6    	add	x22, x22, x24
100000b14: aa1903f7    	mov	x23, x25
100000b18: ab19031f    	cmn	x24, x25
100000b1c: 54fffe83    	b.lo	0x100000aec <_Io.Writer.fixedDrain+0xc4>
100000b20: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000b24: 91330108    	add	x8, x8, #0xcc0
100000b28: 3dc00100    	ldr	q0, [x8]
100000b2c: 3d800260    	str	q0, [x19]
100000b30: 14000006    	b	0x100000b48 <_Io.Writer.fixedDrain+0x120>
100000b34: f9400e88    	ldr	x8, [x20, #0x18]
100000b38: 8b1712a9    	add	x9, x21, x23, lsl #4
100000b3c: f9400538    	ldr	x24, [x9, #0x8]
100000b40: b5fffbb8    	cbnz	x24, 0x100000ab4 <_Io.Writer.fixedDrain+0x8c>
100000b44: a9007e7f    	stp	xzr, xzr, [x19]
100000b48: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100000b4c: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100000b50: a94357f6    	ldp	x22, x21, [sp, #0x30]
100000b54: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100000b58: a94167fa    	ldp	x26, x25, [sp, #0x10]
100000b5c: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100000b60: d65f03c0    	ret

0000000100000b64 <_Io.Writer.unimplementedSendFile>:
100000b64: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000b68: 910003fd    	mov	x29, sp
100000b6c: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
100000b70: 9132c129    	add	x9, x9, #0xcb0
100000b74: 3dc00120    	ldr	q0, [x9]
100000b78: 3d800100    	str	q0, [x8]
100000b7c: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000b80: d65f03c0    	ret

0000000100000b84 <_Io.Writer.noopFlush>:
100000b84: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000b88: 910003fd    	mov	x29, sp
100000b8c: 52800000    	mov	w0, #0x0                ; =0
100000b90: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000b94: d65f03c0    	ret

0000000100000b98 <_Io.Writer.failingRebase>:
100000b98: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000b9c: 910003fd    	mov	x29, sp
100000ba0: 52800040    	mov	w0, #0x2                ; =2
100000ba4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000ba8: d65f03c0    	ret

0000000100000bac <_sigemptyset__thunk>:
100000bac: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bb0: 91300210    	add	x16, x16, #0xc00
100000bb4: d61f0200    	br	x16

0000000100000bb8 <___error__thunk>:
100000bb8: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bbc: 91309210    	add	x16, x16, #0xc24
100000bc0: d61f0200    	br	x16

0000000100000bc4 <_sigaction__thunk>:
100000bc4: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bc8: 912fd210    	add	x16, x16, #0xbf4
100000bcc: d61f0200    	br	x16

0000000100000bd0 <_write__thunk>:
100000bd0: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bd4: 9130c210    	add	x16, x16, #0xc30
100000bd8: d61f0200    	br	x16

0000000100000bdc <_memcpy__thunk>:
100000bdc: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000be0: 91303210    	add	x16, x16, #0xc0c
100000be4: d61f0200    	br	x16

0000000100000be8 <_memset__thunk>:
100000be8: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bec: 91306210    	add	x16, x16, #0xc18
100000bf0: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100000bf4 <__stubs>:
100000bf4: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000bf8: f9400210    	ldr	x16, [x16]
100000bfc: d61f0200    	br	x16
100000c00: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c04: f9400610    	ldr	x16, [x16, #0x8]
100000c08: d61f0200    	br	x16
100000c0c: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c10: f9400a10    	ldr	x16, [x16, #0x10]
100000c14: d61f0200    	br	x16
100000c18: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c1c: f9400e10    	ldr	x16, [x16, #0x18]
100000c20: d61f0200    	br	x16
100000c24: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c28: f9401210    	ldr	x16, [x16, #0x20]
100000c2c: d61f0200    	br	x16
100000c30: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c34: f9401610    	ldr	x16, [x16, #0x28]
100000c38: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

0000000100000c3c <__stub_helper>:
100000c3c: 90000051    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
100000c40: 91014231    	add	x17, x17, #0x50
100000c44: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
100000c48: 90000030    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
100000c4c: f9400210    	ldr	x16, [x16]
100000c50: d61f0200    	br	x16
100000c54: 18000050    	ldr	w16, 0x100000c5c <__stub_helper+0x20>
100000c58: 17fffff9    	b	0x100000c3c <__stub_helper>
100000c5c: 00000000    	udf	#0x0
100000c60: 18000050    	ldr	w16, 0x100000c68 <__stub_helper+0x2c>
100000c64: 17fffff6    	b	0x100000c3c <__stub_helper>
100000c68: 00000000    	udf	#0x0
100000c6c: 18000050    	ldr	w16, 0x100000c74 <__stub_helper+0x38>
100000c70: 17fffff3    	b	0x100000c3c <__stub_helper>
100000c74: 00000000    	udf	#0x0
100000c78: 18000050    	ldr	w16, 0x100000c80 <__stub_helper+0x44>
100000c7c: 17fffff0    	b	0x100000c3c <__stub_helper>
100000c80: 00000000    	udf	#0x0
100000c84: 18000050    	ldr	w16, 0x100000c8c <__stub_helper+0x50>
100000c88: 17ffffed    	b	0x100000c3c <__stub_helper>
100000c8c: 00000000    	udf	#0x0
100000c90: 18000050    	ldr	w16, 0x100000c98 <__stub_helper+0x5c>
100000c94: 17ffffea    	b	0x100000c3c <__stub_helper>
100000c98: 00000000    	udf	#0x0

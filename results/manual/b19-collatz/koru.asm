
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
100000714: 91273108    	add	x8, x8, #0x9cc
100000718: f90007e8    	str	x8, [sp, #0x8]
10000071c: d10263a0    	sub	x0, x29, #0x98
100000720: 9400013d    	bl	0x100000c14 <dyld_stub_binder+0x100000c14>
100000724: 3100041f    	cmn	w0, #0x1
100000728: 54000041    	b.ne	0x100000730 <_main+0x68>
10000072c: 94000143    	bl	0x100000c38 <dyld_stub_binder+0x100000c38>
100000730: b9402288    	ldr	w8, [x20, #0x20]
100000734: 29027fe8    	stp	w8, wzr, [sp, #0x10]
100000738: 910023e1    	add	x1, sp, #0x8
10000073c: 528001a0    	mov	w0, #0xd                ; =13
100000740: d2800002    	mov	x2, #0x0                ; =0
100000744: 94000131    	bl	0x100000c08 <dyld_stub_binder+0x100000c08>
100000748: 3100041f    	cmn	w0, #0x1
10000074c: 54000041    	b.ne	0x100000754 <_main+0x8c>
100000750: 9400013a    	bl	0x100000c38 <dyld_stub_binder+0x100000c38>
100000754: d2800015    	mov	x21, #0x0               ; =0
100000758: 5290d416    	mov	w22, #0x86a0            ; =34464
10000075c: 72a00036    	movk	w22, #0x1, lsl #16
100000760: 52800033    	mov	w19, #0x1               ; =1
100000764: aa1303e0    	mov	x0, x19
100000768: 9400009d    	bl	0x1000009dc <_output_emitted.main_module.collatz_event.__koru_handler_impl>
10000076c: 8b150015    	add	x21, x0, x21
100000770: 91000673    	add	x19, x19, #0x1
100000774: f10006d6    	subs	x22, x22, #0x1
100000778: 54ffff61    	b.ne	0x100000764 <_main+0x9c>
10000077c: 90000048    	adrp	x8, 0x100008000 <dyld_stub_binder+0x100008000>
100000780: 9100c108    	add	x8, x8, #0x30
100000784: 910023e9    	add	x9, sp, #0x8
100000788: a9002688    	stp	x8, x9, [x20]
10000078c: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000790: 3dc32d00    	ldr	q0, [x8, #0xcb0]
100000794: 3d800680    	str	q0, [x20, #0x10]
100000798: f10002bf    	cmp	x21, #0x0
10000079c: da9556a8    	cneg	x8, x21, mi
1000007a0: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
1000007a4: 91338529    	add	x9, x9, #0xce1
1000007a8: f101911f    	cmp	x8, #0x64
1000007ac: 540003c3    	b.lo	0x100000824 <_main+0x15c>
1000007b0: 528007ea    	mov	w10, #0x3f              ; =63
1000007b4: d29eb86b    	mov	x11, #0xf5c3            ; =62915
1000007b8: f2ab850b    	movk	x11, #0x5c28, lsl #16
1000007bc: f2d851eb    	movk	x11, #0xc28f, lsl #32
1000007c0: f2e51eab    	movk	x11, #0x28f5, lsl #48
1000007c4: 52800c8c    	mov	w12, #0x64              ; =100
1000007c8: d10263ad    	sub	x13, x29, #0x98
1000007cc: aa0803ee    	mov	x14, x8
1000007d0: d342fd08    	lsr	x8, x8, #2
1000007d4: 9bcb7d08    	umulh	x8, x8, x11
1000007d8: d342fd08    	lsr	x8, x8, #2
1000007dc: 9b0cb90f    	msub	x15, x8, x12, x14
1000007e0: 786f792f    	ldrh	w15, [x9, x15, lsl #1]
1000007e4: 782a69af    	strh	w15, [x13, x10]
1000007e8: d100094a    	sub	x10, x10, #0x2
1000007ec: d344fdce    	lsr	x14, x14, #4
1000007f0: f109c1df    	cmp	x14, #0x270
1000007f4: 54fffec8    	b.hi	0x1000007cc <_main+0x104>
1000007f8: 9100094a    	add	x10, x10, #0x2
1000007fc: f100251f    	cmp	x8, #0x9
100000800: 54000189    	b.ls	0x100000830 <_main+0x168>
100000804: d100094a    	sub	x10, x10, #0x2
100000808: 78687928    	ldrh	w8, [x9, x8, lsl #1]
10000080c: d10263a9    	sub	x9, x29, #0x98
100000810: 782a6928    	strh	w8, [x9, x10]
100000814: b7f80195    	tbnz	x21, #0x3f, 0x100000844 <_main+0x17c>
100000818: f101055f    	cmp	x10, #0x41
10000081c: 54000200    	b.eq	0x10000085c <_main+0x194>
100000820: 14000045    	b	0x100000934 <_main+0x26c>
100000824: 5280082a    	mov	w10, #0x41              ; =65
100000828: f100251f    	cmp	x8, #0x9
10000082c: 54fffec8    	b.hi	0x100000804 <_main+0x13c>
100000830: d100054a    	sub	x10, x10, #0x1
100000834: 321c0508    	orr	w8, w8, #0x30
100000838: d10263a9    	sub	x9, x29, #0x98
10000083c: 382a6928    	strb	w8, [x9, x10]
100000840: b6fffed5    	tbz	x21, #0x3f, 0x100000818 <_main+0x150>
100000844: d100054a    	sub	x10, x10, #0x1
100000848: d10263a8    	sub	x8, x29, #0x98
10000084c: 528005a9    	mov	w9, #0x2d               ; =45
100000850: 382a6909    	strb	w9, [x8, x10]
100000854: f101055f    	cmp	x10, #0x41
100000858: 540006e1    	b.ne	0x100000934 <_main+0x26c>
10000085c: 90000013    	adrp	x19, 0x100000000 <dyld_stub_binder+0x100000000>
100000860: 91338273    	add	x19, x19, #0xce0
100000864: 52800035    	mov	w21, #0x1               ; =1
100000868: a9412289    	ldp	x9, x8, [x20, #0x10]
10000086c: eb09011f    	cmp	x8, x9
100000870: 54000243    	b.lo	0x1000008b8 <_main+0x1f0>
100000874: f9400288    	ldr	x8, [x20]
100000878: f9400109    	ldr	x9, [x8]
10000087c: a907d693    	stp	x19, x21, [x20, #0x78]
100000880: d10263a8    	sub	x8, x29, #0x98
100000884: d102e3a0    	sub	x0, x29, #0xb8
100000888: d10103a1    	sub	x1, x29, #0x40
10000088c: 52800022    	mov	w2, #0x1                ; =1
100000890: 52800023    	mov	w3, #0x1                ; =1
100000894: d63f0120    	blr	x9
100000898: 79405288    	ldrh	w8, [x20, #0x28]
10000089c: 350000a8    	cbnz	w8, 0x1000008b0 <_main+0x1e8>
1000008a0: f9401288    	ldr	x8, [x20, #0x20]
1000008a4: b4fffe28    	cbz	x8, 0x100000868 <_main+0x1a0>
1000008a8: f9400e88    	ldr	x8, [x20, #0x18]
1000008ac: b5000108    	cbnz	x8, 0x1000008cc <_main+0x204>
1000008b0: d2800014    	mov	x20, #0x0               ; =0
1000008b4: 14000018    	b	0x100000914 <_main+0x24c>
1000008b8: f9400689    	ldr	x9, [x20, #0x8]
1000008bc: 5280014a    	mov	w10, #0xa               ; =10
1000008c0: 3828692a    	strb	w10, [x9, x8]
1000008c4: f9400e88    	ldr	x8, [x20, #0x18]
1000008c8: 91000508    	add	x8, x8, #0x1
1000008cc: f9400693    	ldr	x19, [x20, #0x8]
1000008d0: 12b00009    	mov	w9, #0x7fffffff         ; =2147483647
1000008d4: eb09011f    	cmp	x8, x9
1000008d8: 9a893115    	csel	x21, x8, x9, lo
1000008dc: 52800020    	mov	w0, #0x1                ; =1
1000008e0: aa1303e1    	mov	x1, x19
1000008e4: aa1503e2    	mov	x2, x21
1000008e8: 940000d7    	bl	0x100000c44 <dyld_stub_binder+0x100000c44>
1000008ec: aa0003f4    	mov	x20, x0
1000008f0: b100041f    	cmn	x0, #0x1
1000008f4: 54000101    	b.ne	0x100000914 <_main+0x24c>
1000008f8: 940000d0    	bl	0x100000c38 <dyld_stub_binder+0x100000c38>
1000008fc: b9400008    	ldr	w8, [x0]
100000900: 12003d09    	and	w9, w8, #0xffff
100000904: 7100113f    	cmp	w9, #0x4
100000908: 54fffea0    	b.eq	0x1000008dc <_main+0x214>
10000090c: 7100011f    	cmp	w8, #0x0
100000910: 9a9f0294    	csel	x20, x20, xzr, eq
100000914: 52800000    	mov	w0, #0x0                ; =0
100000918: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
10000091c: 910243ff    	add	sp, sp, #0x90
100000920: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000924: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000928: a94157f6    	ldp	x22, x21, [sp, #0x10]
10000092c: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100000930: d65f03c0    	ret
100000934: d2800015    	mov	x21, #0x0               ; =0
100000938: d10263a8    	sub	x8, x29, #0x98
10000093c: 8b0a0116    	add	x22, x8, x10
100000940: 52800828    	mov	w8, #0x41               ; =65
100000944: cb0a0117    	sub	x23, x8, x10
100000948: 8b1502c1    	add	x1, x22, x21
10000094c: a9412289    	ldp	x9, x8, [x20, #0x10]
100000950: cb1502f3    	sub	x19, x23, x21
100000954: 8b13010a    	add	x10, x8, x19
100000958: eb09015f    	cmp	x10, x9
10000095c: 54000188    	b.hi	0x10000098c <_main+0x2c4>
100000960: f9400689    	ldr	x9, [x20, #0x8]
100000964: 8b080120    	add	x0, x9, x8
100000968: aa1303e2    	mov	x2, x19
10000096c: 940000ad    	bl	0x100000c20 <dyld_stub_binder+0x100000c20>
100000970: f9400e88    	ldr	x8, [x20, #0x18]
100000974: 8b130108    	add	x8, x8, x19
100000978: f9000e88    	str	x8, [x20, #0x18]
10000097c: 8b150275    	add	x21, x19, x21
100000980: eb1702bf    	cmp	x21, x23
100000984: 54fffe23    	b.lo	0x100000948 <_main+0x280>
100000988: 17ffffb5    	b	0x10000085c <_main+0x194>
10000098c: f9400288    	ldr	x8, [x20]
100000990: f9400109    	ldr	x9, [x8]
100000994: a906ce81    	stp	x1, x19, [x20, #0x68]
100000998: d10103a8    	sub	x8, x29, #0x40
10000099c: d102e3a0    	sub	x0, x29, #0xb8
1000009a0: d10143a1    	sub	x1, x29, #0x50
1000009a4: 52800022    	mov	w2, #0x1                ; =1
1000009a8: 52800023    	mov	w3, #0x1                ; =1
1000009ac: d63f0120    	blr	x9
1000009b0: 79410288    	ldrh	w8, [x20, #0x80]
1000009b4: 35fff7e8    	cbnz	w8, 0x1000008b0 <_main+0x1e8>
1000009b8: f9403e93    	ldr	x19, [x20, #0x78]
1000009bc: 8b150275    	add	x21, x19, x21
1000009c0: eb1702bf    	cmp	x21, x23
1000009c4: 54fffc23    	b.lo	0x100000948 <_main+0x280>
1000009c8: 17ffffa5    	b	0x10000085c <_main+0x194>

00000001000009cc <_start.noopSigHandler>:
1000009cc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000009d0: 910003fd    	mov	x29, sp
1000009d4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000009d8: d65f03c0    	ret

00000001000009dc <_output_emitted.main_module.collatz_event.__koru_handler_impl>:
1000009dc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000009e0: 910003fd    	mov	x29, sp
1000009e4: d2800008    	mov	x8, #0x0                ; =0
1000009e8: f100041f    	cmp	x0, #0x1
1000009ec: 54000200    	b.eq	0x100000a2c <_output_emitted.main_module.collatz_event.__koru_handler_impl+0x50>
1000009f0: d2800009    	mov	x9, #0x0                ; =0
1000009f4: 9100050a    	add	x10, x8, #0x1
1000009f8: 37000100    	tbnz	w0, #0x0, 0x100000a18 <_output_emitted.main_module.collatz_event.__koru_handler_impl+0x3c>
1000009fc: 9341fc0b    	asr	x11, x0, #1
100000a00: 91000529    	add	x9, x9, #0x1
100000a04: 9100054a    	add	x10, x10, #0x1
100000a08: f100081f    	cmp	x0, #0x2
100000a0c: aa0b03e0    	mov	x0, x11
100000a10: 54ffff41    	b.ne	0x1000009f8 <_output_emitted.main_module.collatz_event.__koru_handler_impl+0x1c>
100000a14: 14000007    	b	0x100000a30 <_output_emitted.main_module.collatz_event.__koru_handler_impl+0x54>
100000a18: 8b000408    	add	x8, x0, x0, lsl #1
100000a1c: 91000500    	add	x0, x8, #0x1
100000a20: aa0a03e8    	mov	x8, x10
100000a24: f100041f    	cmp	x0, #0x1
100000a28: 54fffe41    	b.ne	0x1000009f0 <_output_emitted.main_module.collatz_event.__koru_handler_impl+0x14>
100000a2c: d2800009    	mov	x9, #0x0                ; =0
100000a30: 8b080120    	add	x0, x9, x8
100000a34: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000a38: d65f03c0    	ret

0000000100000a3c <_Io.Writer.fixedDrain>:
100000a3c: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100000a40: a90167fa    	stp	x26, x25, [sp, #0x10]
100000a44: a9025ff8    	stp	x24, x23, [sp, #0x20]
100000a48: a90357f6    	stp	x22, x21, [sp, #0x30]
100000a4c: a9044ff4    	stp	x20, x19, [sp, #0x40]
100000a50: a9057bfd    	stp	x29, x30, [sp, #0x50]
100000a54: 910143fd    	add	x29, sp, #0x50
100000a58: aa0803f3    	mov	x19, x8
100000a5c: b40007e2    	cbz	x2, 0x100000b58 <_Io.Writer.fixedDrain+0x11c>
100000a60: aa0103f5    	mov	x21, x1
100000a64: aa0003f4    	mov	x20, x0
100000a68: f1000457    	subs	x23, x2, #0x1
100000a6c: 540006e0    	b.eq	0x100000b48 <_Io.Writer.fixedDrain+0x10c>
100000a70: f9400e88    	ldr	x8, [x20, #0x18]
100000a74: 910022b8    	add	x24, x21, #0x8
100000a78: aa1703f9    	mov	x25, x23
100000a7c: a97feb01    	ldp	x1, x26, [x24, #-0x8]
100000a80: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000a84: cb08015b    	sub	x27, x10, x8
100000a88: eb1b035f    	cmp	x26, x27
100000a8c: 9a9b3356    	csel	x22, x26, x27, lo
100000a90: 8b080120    	add	x0, x9, x8
100000a94: aa1603e2    	mov	x2, x22
100000a98: 94000062    	bl	0x100000c20 <dyld_stub_binder+0x100000c20>
100000a9c: f9400e88    	ldr	x8, [x20, #0x18]
100000aa0: 8b160108    	add	x8, x8, x22
100000aa4: f9000e88    	str	x8, [x20, #0x18]
100000aa8: eb1b035f    	cmp	x26, x27
100000aac: 54000448    	b.hi	0x100000b34 <_Io.Writer.fixedDrain+0xf8>
100000ab0: 91004318    	add	x24, x24, #0x10
100000ab4: f1000739    	subs	x25, x25, #0x1
100000ab8: 54fffe21    	b.ne	0x100000a7c <_Io.Writer.fixedDrain+0x40>
100000abc: 8b1712a9    	add	x9, x21, x23, lsl #4
100000ac0: f9400538    	ldr	x24, [x9, #0x8]
100000ac4: b40004b8    	cbz	x24, 0x100000b58 <_Io.Writer.fixedDrain+0x11c>
100000ac8: f9400135    	ldr	x21, [x9]
100000acc: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000ad0: 8b080136    	add	x22, x9, x8
100000ad4: cb080157    	sub	x23, x10, x8
100000ad8: f100071f    	cmp	x24, #0x1
100000adc: 54000121    	b.ne	0x100000b00 <_Io.Writer.fixedDrain+0xc4>
100000ae0: 394002a1    	ldrb	w1, [x21]
100000ae4: aa1603e0    	mov	x0, x22
100000ae8: aa1703e2    	mov	x2, x23
100000aec: 94000050    	bl	0x100000c2c <dyld_stub_binder+0x100000c2c>
100000af0: f9400e88    	ldr	x8, [x20, #0x18]
100000af4: 8b170108    	add	x8, x8, x23
100000af8: f9000e88    	str	x8, [x20, #0x18]
100000afc: 1400000e    	b	0x100000b34 <_Io.Writer.fixedDrain+0xf8>
100000b00: eb1802f9    	subs	x25, x23, x24
100000b04: 9a978317    	csel	x23, x24, x23, hi
100000b08: aa1603e0    	mov	x0, x22
100000b0c: aa1503e1    	mov	x1, x21
100000b10: aa1703e2    	mov	x2, x23
100000b14: 94000043    	bl	0x100000c20 <dyld_stub_binder+0x100000c20>
100000b18: f9400e88    	ldr	x8, [x20, #0x18]
100000b1c: 8b170108    	add	x8, x8, x23
100000b20: f9000e88    	str	x8, [x20, #0x18]
100000b24: 8b1802d6    	add	x22, x22, x24
100000b28: aa1903f7    	mov	x23, x25
100000b2c: ab19031f    	cmn	x24, x25
100000b30: 54fffe83    	b.lo	0x100000b00 <_Io.Writer.fixedDrain+0xc4>
100000b34: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000b38: 91334108    	add	x8, x8, #0xcd0
100000b3c: 3dc00100    	ldr	q0, [x8]
100000b40: 3d800260    	str	q0, [x19]
100000b44: 14000006    	b	0x100000b5c <_Io.Writer.fixedDrain+0x120>
100000b48: f9400e88    	ldr	x8, [x20, #0x18]
100000b4c: 8b1712a9    	add	x9, x21, x23, lsl #4
100000b50: f9400538    	ldr	x24, [x9, #0x8]
100000b54: b5fffbb8    	cbnz	x24, 0x100000ac8 <_Io.Writer.fixedDrain+0x8c>
100000b58: a9007e7f    	stp	xzr, xzr, [x19]
100000b5c: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100000b60: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100000b64: a94357f6    	ldp	x22, x21, [sp, #0x30]
100000b68: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100000b6c: a94167fa    	ldp	x26, x25, [sp, #0x10]
100000b70: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100000b74: d65f03c0    	ret

0000000100000b78 <_Io.Writer.unimplementedSendFile>:
100000b78: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000b7c: 910003fd    	mov	x29, sp
100000b80: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
100000b84: 91330129    	add	x9, x9, #0xcc0
100000b88: 3dc00120    	ldr	q0, [x9]
100000b8c: 3d800100    	str	q0, [x8]
100000b90: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000b94: d65f03c0    	ret

0000000100000b98 <_Io.Writer.noopFlush>:
100000b98: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000b9c: 910003fd    	mov	x29, sp
100000ba0: 52800000    	mov	w0, #0x0                ; =0
100000ba4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000ba8: d65f03c0    	ret

0000000100000bac <_Io.Writer.failingRebase>:
100000bac: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000bb0: 910003fd    	mov	x29, sp
100000bb4: 52800040    	mov	w0, #0x2                ; =2
100000bb8: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000bbc: d65f03c0    	ret

0000000100000bc0 <_sigemptyset__thunk>:
100000bc0: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bc4: 91305210    	add	x16, x16, #0xc14
100000bc8: d61f0200    	br	x16

0000000100000bcc <___error__thunk>:
100000bcc: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bd0: 9130e210    	add	x16, x16, #0xc38
100000bd4: d61f0200    	br	x16

0000000100000bd8 <_sigaction__thunk>:
100000bd8: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bdc: 91302210    	add	x16, x16, #0xc08
100000be0: d61f0200    	br	x16

0000000100000be4 <_write__thunk>:
100000be4: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000be8: 91311210    	add	x16, x16, #0xc44
100000bec: d61f0200    	br	x16

0000000100000bf0 <_memcpy__thunk>:
100000bf0: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000bf4: 91308210    	add	x16, x16, #0xc20
100000bf8: d61f0200    	br	x16

0000000100000bfc <_memset__thunk>:
100000bfc: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000c00: 9130b210    	add	x16, x16, #0xc2c
100000c04: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100000c08 <__stubs>:
100000c08: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c0c: f9400210    	ldr	x16, [x16]
100000c10: d61f0200    	br	x16
100000c14: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c18: f9400610    	ldr	x16, [x16, #0x8]
100000c1c: d61f0200    	br	x16
100000c20: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c24: f9400a10    	ldr	x16, [x16, #0x10]
100000c28: d61f0200    	br	x16
100000c2c: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c30: f9400e10    	ldr	x16, [x16, #0x18]
100000c34: d61f0200    	br	x16
100000c38: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c3c: f9401210    	ldr	x16, [x16, #0x20]
100000c40: d61f0200    	br	x16
100000c44: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000c48: f9401610    	ldr	x16, [x16, #0x28]
100000c4c: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

0000000100000c50 <__stub_helper>:
100000c50: 90000051    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
100000c54: 91014231    	add	x17, x17, #0x50
100000c58: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
100000c5c: 90000030    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
100000c60: f9400210    	ldr	x16, [x16]
100000c64: d61f0200    	br	x16
100000c68: 18000050    	ldr	w16, 0x100000c70 <__stub_helper+0x20>
100000c6c: 17fffff9    	b	0x100000c50 <__stub_helper>
100000c70: 00000000    	udf	#0x0
100000c74: 18000050    	ldr	w16, 0x100000c7c <__stub_helper+0x2c>
100000c78: 17fffff6    	b	0x100000c50 <__stub_helper>
100000c7c: 00000000    	udf	#0x0
100000c80: 18000050    	ldr	w16, 0x100000c88 <__stub_helper+0x38>
100000c84: 17fffff3    	b	0x100000c50 <__stub_helper>
100000c88: 00000000    	udf	#0x0
100000c8c: 18000050    	ldr	w16, 0x100000c94 <__stub_helper+0x44>
100000c90: 17fffff0    	b	0x100000c50 <__stub_helper>
100000c94: 00000000    	udf	#0x0
100000c98: 18000050    	ldr	w16, 0x100000ca0 <__stub_helper+0x50>
100000c9c: 17ffffed    	b	0x100000c50 <__stub_helper>
100000ca0: 00000000    	udf	#0x0
100000ca4: 18000050    	ldr	w16, 0x100000cac <__stub_helper+0x5c>
100000ca8: 17ffffea    	b	0x100000c50 <__stub_helper>
100000cac: 00000000    	udf	#0x0

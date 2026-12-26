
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
1000006e8: d102e3b5    	sub	x21, x29, #0xb8
1000006ec: f8687849    	ldr	x9, [x2, x8, lsl #3]
1000006f0: 91000508    	add	x8, x8, #0x1
1000006f4: b5ffffc9    	cbnz	x9, 0x1000006ec <_main+0x24>
1000006f8: 2a0003e9    	mov	w9, w0
1000006fc: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000700: 9101a14a    	add	x10, x10, #0x68
100000704: a9002541    	stp	x1, x9, [x10]
100000708: d1000508    	sub	x8, x8, #0x1
10000070c: a9012142    	stp	x2, x8, [x10, #0x10]
100000710: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000714: 91277108    	add	x8, x8, #0x9dc
100000718: f90007e8    	str	x8, [sp, #0x8]
10000071c: d10263a0    	sub	x0, x29, #0x98
100000720: 94000181    	bl	0x100000d24 <dyld_stub_binder+0x100000d24>
100000724: 3100041f    	cmn	w0, #0x1
100000728: 54000041    	b.ne	0x100000730 <_main+0x68>
10000072c: 94000187    	bl	0x100000d48 <dyld_stub_binder+0x100000d48>
100000730: b94022a8    	ldr	w8, [x21, #0x20]
100000734: 29027fe8    	stp	w8, wzr, [sp, #0x10]
100000738: 910023e1    	add	x1, sp, #0x8
10000073c: 528001a0    	mov	w0, #0xd                ; =13
100000740: d2800002    	mov	x2, #0x0                ; =0
100000744: 94000175    	bl	0x100000d18 <dyld_stub_binder+0x100000d18>
100000748: 3100041f    	cmn	w0, #0x1
10000074c: 54000041    	b.ne	0x100000754 <_main+0x8c>
100000750: 9400017e    	bl	0x100000d48 <dyld_stub_binder+0x100000d48>
100000754: d2800016    	mov	x22, #0x0               ; =0
100000758: 52809617    	mov	w23, #0x4b0             ; =1200
10000075c: 528001a0    	mov	w0, #0xd                ; =13
100000760: 940000a3    	bl	0x1000009ec <_output_emitted.main_module.make_event.__koru_handler_impl>
100000764: aa0003f3    	mov	x19, x0
100000768: f90007e0    	str	x0, [sp, #0x8]
10000076c: 910023e0    	add	x0, sp, #0x8
100000770: 940000cb    	bl	0x100000a9c <_output_emitted.main_module.check_event.handler>
100000774: aa0003f4    	mov	x20, x0
100000778: aa1303e0    	mov	x0, x19
10000077c: 940000df    	bl	0x100000af8 <_output_emitted.main_module.freeNode>
100000780: 8b160296    	add	x22, x20, x22
100000784: f10006f7    	subs	x23, x23, #0x1
100000788: 54fffea1    	b.ne	0x10000075c <_main+0x94>
10000078c: 90000048    	adrp	x8, 0x100008000 <dyld_stub_binder+0x100008000>
100000790: 91010108    	add	x8, x8, #0x40
100000794: 910023e9    	add	x9, sp, #0x8
100000798: a90026a8    	stp	x8, x9, [x21]
10000079c: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
1000007a0: 3dc37d00    	ldr	q0, [x8, #0xdf0]
1000007a4: 3d8006a0    	str	q0, [x21, #0x10]
1000007a8: f10002df    	cmp	x22, #0x0
1000007ac: da9656c8    	cneg	x8, x22, mi
1000007b0: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
1000007b4: 91388529    	add	x9, x9, #0xe21
1000007b8: f101911f    	cmp	x8, #0x64
1000007bc: 540003c3    	b.lo	0x100000834 <_main+0x16c>
1000007c0: 528007ea    	mov	w10, #0x3f              ; =63
1000007c4: d29eb86b    	mov	x11, #0xf5c3            ; =62915
1000007c8: f2ab850b    	movk	x11, #0x5c28, lsl #16
1000007cc: f2d851eb    	movk	x11, #0xc28f, lsl #32
1000007d0: f2e51eab    	movk	x11, #0x28f5, lsl #48
1000007d4: 52800c8c    	mov	w12, #0x64              ; =100
1000007d8: d10263ad    	sub	x13, x29, #0x98
1000007dc: aa0803ee    	mov	x14, x8
1000007e0: d342fd08    	lsr	x8, x8, #2
1000007e4: 9bcb7d08    	umulh	x8, x8, x11
1000007e8: d342fd08    	lsr	x8, x8, #2
1000007ec: 9b0cb90f    	msub	x15, x8, x12, x14
1000007f0: 786f792f    	ldrh	w15, [x9, x15, lsl #1]
1000007f4: 782a69af    	strh	w15, [x13, x10]
1000007f8: d100094a    	sub	x10, x10, #0x2
1000007fc: d344fdce    	lsr	x14, x14, #4
100000800: f109c1df    	cmp	x14, #0x270
100000804: 54fffec8    	b.hi	0x1000007dc <_main+0x114>
100000808: 9100094a    	add	x10, x10, #0x2
10000080c: f100251f    	cmp	x8, #0x9
100000810: 54000189    	b.ls	0x100000840 <_main+0x178>
100000814: d100094a    	sub	x10, x10, #0x2
100000818: 78687928    	ldrh	w8, [x9, x8, lsl #1]
10000081c: d10263a9    	sub	x9, x29, #0x98
100000820: 782a6928    	strh	w8, [x9, x10]
100000824: b7f80196    	tbnz	x22, #0x3f, 0x100000854 <_main+0x18c>
100000828: f101055f    	cmp	x10, #0x41
10000082c: 54000200    	b.eq	0x10000086c <_main+0x1a4>
100000830: 14000045    	b	0x100000944 <_main+0x27c>
100000834: 5280082a    	mov	w10, #0x41              ; =65
100000838: f100251f    	cmp	x8, #0x9
10000083c: 54fffec8    	b.hi	0x100000814 <_main+0x14c>
100000840: d100054a    	sub	x10, x10, #0x1
100000844: 321c0508    	orr	w8, w8, #0x30
100000848: d10263a9    	sub	x9, x29, #0x98
10000084c: 382a6928    	strb	w8, [x9, x10]
100000850: b6fffed6    	tbz	x22, #0x3f, 0x100000828 <_main+0x160>
100000854: d100054a    	sub	x10, x10, #0x1
100000858: d10263a8    	sub	x8, x29, #0x98
10000085c: 528005a9    	mov	w9, #0x2d               ; =45
100000860: 382a6909    	strb	w9, [x8, x10]
100000864: f101055f    	cmp	x10, #0x41
100000868: 540006e1    	b.ne	0x100000944 <_main+0x27c>
10000086c: 90000013    	adrp	x19, 0x100000000 <dyld_stub_binder+0x100000000>
100000870: 91388273    	add	x19, x19, #0xe20
100000874: 52800034    	mov	w20, #0x1               ; =1
100000878: a94122a9    	ldp	x9, x8, [x21, #0x10]
10000087c: eb09011f    	cmp	x8, x9
100000880: 54000243    	b.lo	0x1000008c8 <_main+0x200>
100000884: f94002a8    	ldr	x8, [x21]
100000888: f9400109    	ldr	x9, [x8]
10000088c: a907d2b3    	stp	x19, x20, [x21, #0x78]
100000890: d10263a8    	sub	x8, x29, #0x98
100000894: d102e3a0    	sub	x0, x29, #0xb8
100000898: d10103a1    	sub	x1, x29, #0x40
10000089c: 52800022    	mov	w2, #0x1                ; =1
1000008a0: 52800023    	mov	w3, #0x1                ; =1
1000008a4: d63f0120    	blr	x9
1000008a8: 794052a8    	ldrh	w8, [x21, #0x28]
1000008ac: 350000a8    	cbnz	w8, 0x1000008c0 <_main+0x1f8>
1000008b0: f94012a8    	ldr	x8, [x21, #0x20]
1000008b4: b4fffe28    	cbz	x8, 0x100000878 <_main+0x1b0>
1000008b8: f9400ea8    	ldr	x8, [x21, #0x18]
1000008bc: b5000108    	cbnz	x8, 0x1000008dc <_main+0x214>
1000008c0: d2800014    	mov	x20, #0x0               ; =0
1000008c4: 14000018    	b	0x100000924 <_main+0x25c>
1000008c8: f94006a9    	ldr	x9, [x21, #0x8]
1000008cc: 5280014a    	mov	w10, #0xa               ; =10
1000008d0: 3828692a    	strb	w10, [x9, x8]
1000008d4: f9400ea8    	ldr	x8, [x21, #0x18]
1000008d8: 91000508    	add	x8, x8, #0x1
1000008dc: f94006b3    	ldr	x19, [x21, #0x8]
1000008e0: 12b00009    	mov	w9, #0x7fffffff         ; =2147483647
1000008e4: eb09011f    	cmp	x8, x9
1000008e8: 9a893115    	csel	x21, x8, x9, lo
1000008ec: 52800020    	mov	w0, #0x1                ; =1
1000008f0: aa1303e1    	mov	x1, x19
1000008f4: aa1503e2    	mov	x2, x21
1000008f8: 94000117    	bl	0x100000d54 <dyld_stub_binder+0x100000d54>
1000008fc: aa0003f4    	mov	x20, x0
100000900: b100041f    	cmn	x0, #0x1
100000904: 54000101    	b.ne	0x100000924 <_main+0x25c>
100000908: 94000110    	bl	0x100000d48 <dyld_stub_binder+0x100000d48>
10000090c: b9400008    	ldr	w8, [x0]
100000910: 12003d09    	and	w9, w8, #0xffff
100000914: 7100113f    	cmp	w9, #0x4
100000918: 54fffea0    	b.eq	0x1000008ec <_main+0x224>
10000091c: 7100011f    	cmp	w8, #0x0
100000920: 9a9f0294    	csel	x20, x20, xzr, eq
100000924: 52800000    	mov	w0, #0x0                ; =0
100000928: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
10000092c: 910243ff    	add	sp, sp, #0x90
100000930: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000934: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000938: a94157f6    	ldp	x22, x21, [sp, #0x10]
10000093c: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100000940: d65f03c0    	ret
100000944: d2800014    	mov	x20, #0x0               ; =0
100000948: d10263a8    	sub	x8, x29, #0x98
10000094c: 8b0a0116    	add	x22, x8, x10
100000950: 52800828    	mov	w8, #0x41               ; =65
100000954: cb0a0117    	sub	x23, x8, x10
100000958: 8b1402c1    	add	x1, x22, x20
10000095c: a94122a9    	ldp	x9, x8, [x21, #0x10]
100000960: cb1402f3    	sub	x19, x23, x20
100000964: 8b13010a    	add	x10, x8, x19
100000968: eb09015f    	cmp	x10, x9
10000096c: 54000188    	b.hi	0x10000099c <_main+0x2d4>
100000970: f94006a9    	ldr	x9, [x21, #0x8]
100000974: 8b080120    	add	x0, x9, x8
100000978: aa1303e2    	mov	x2, x19
10000097c: 940000ed    	bl	0x100000d30 <dyld_stub_binder+0x100000d30>
100000980: f9400ea8    	ldr	x8, [x21, #0x18]
100000984: 8b130108    	add	x8, x8, x19
100000988: f9000ea8    	str	x8, [x21, #0x18]
10000098c: 8b140274    	add	x20, x19, x20
100000990: eb17029f    	cmp	x20, x23
100000994: 54fffe23    	b.lo	0x100000958 <_main+0x290>
100000998: 17ffffb5    	b	0x10000086c <_main+0x1a4>
10000099c: f94002a8    	ldr	x8, [x21]
1000009a0: f9400109    	ldr	x9, [x8]
1000009a4: a906cea1    	stp	x1, x19, [x21, #0x68]
1000009a8: d10103a8    	sub	x8, x29, #0x40
1000009ac: d102e3a0    	sub	x0, x29, #0xb8
1000009b0: d10143a1    	sub	x1, x29, #0x50
1000009b4: 52800022    	mov	w2, #0x1                ; =1
1000009b8: 52800023    	mov	w3, #0x1                ; =1
1000009bc: d63f0120    	blr	x9
1000009c0: 794102a8    	ldrh	w8, [x21, #0x80]
1000009c4: 35fff7e8    	cbnz	w8, 0x1000008c0 <_main+0x1f8>
1000009c8: f9403eb3    	ldr	x19, [x21, #0x78]
1000009cc: 8b140274    	add	x20, x19, x20
1000009d0: eb17029f    	cmp	x20, x23
1000009d4: 54fffc23    	b.lo	0x100000958 <_main+0x290>
1000009d8: 17ffffa5    	b	0x10000086c <_main+0x1a4>

00000001000009dc <_start.noopSigHandler>:
1000009dc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000009e0: 910003fd    	mov	x29, sp
1000009e4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000009e8: d65f03c0    	ret

00000001000009ec <_output_emitted.main_module.make_event.__koru_handler_impl>:
1000009ec: d100c3ff    	sub	sp, sp, #0x30
1000009f0: a9014ff4    	stp	x20, x19, [sp, #0x10]
1000009f4: a9027bfd    	stp	x29, x30, [sp, #0x20]
1000009f8: 910083fd    	add	x29, sp, #0x20
1000009fc: f100001f    	cmp	x0, #0x0
100000a00: 540002cd    	b.le	0x100000a58 <_output_emitted.main_module.make_event.__koru_handler_impl+0x6c>
100000a04: d1000413    	sub	x19, x0, #0x1
100000a08: aa1303e0    	mov	x0, x19
100000a0c: 97fffff8    	bl	0x1000009ec <_output_emitted.main_module.make_event.__koru_handler_impl>
100000a10: aa0003f4    	mov	x20, x0
100000a14: aa1303e0    	mov	x0, x19
100000a18: 97fffff5    	bl	0x1000009ec <_output_emitted.main_module.make_event.__koru_handler_impl>
100000a1c: aa0003f3    	mov	x19, x0
100000a20: 52800068    	mov	w8, #0x3                ; =3
100000a24: 39001fe8    	strb	w8, [sp, #0x7]
100000a28: 12001d08    	and	w8, w8, #0xff
100000a2c: 52800029    	mov	w9, #0x1                ; =1
100000a30: 9ac82128    	lsl	x8, x9, x8
100000a34: 52800109    	mov	w9, #0x8                ; =8
100000a38: f100211f    	cmp	x8, #0x8
100000a3c: 9a898101    	csel	x1, x8, x9, hi
100000a40: 910023e0    	add	x0, sp, #0x8
100000a44: 52800202    	mov	w2, #0x10               ; =16
100000a48: 940000c9    	bl	0x100000d6c <dyld_stub_binder+0x100000d6c>
100000a4c: f94007e0    	ldr	x0, [sp, #0x8]
100000a50: a9004c14    	stp	x20, x19, [x0]
100000a54: 1400000e    	b	0x100000a8c <_output_emitted.main_module.make_event.__koru_handler_impl+0xa0>
100000a58: 52800068    	mov	w8, #0x3                ; =3
100000a5c: 39001fe8    	strb	w8, [sp, #0x7]
100000a60: 12001d08    	and	w8, w8, #0xff
100000a64: 52800029    	mov	w9, #0x1                ; =1
100000a68: 9ac82128    	lsl	x8, x9, x8
100000a6c: 52800109    	mov	w9, #0x8                ; =8
100000a70: f100211f    	cmp	x8, #0x8
100000a74: 9a898101    	csel	x1, x8, x9, hi
100000a78: 910023e0    	add	x0, sp, #0x8
100000a7c: 52800202    	mov	w2, #0x10               ; =16
100000a80: 940000bb    	bl	0x100000d6c <dyld_stub_binder+0x100000d6c>
100000a84: f94007e0    	ldr	x0, [sp, #0x8]
100000a88: a9007c1f    	stp	xzr, xzr, [x0]
100000a8c: a9427bfd    	ldp	x29, x30, [sp, #0x20]
100000a90: a9414ff4    	ldp	x20, x19, [sp, #0x10]
100000a94: 9100c3ff    	add	sp, sp, #0x30
100000a98: d65f03c0    	ret

0000000100000a9c <_output_emitted.main_module.check_event.handler>:
100000a9c: d100c3ff    	sub	sp, sp, #0x30
100000aa0: a9014ff4    	stp	x20, x19, [sp, #0x10]
100000aa4: a9027bfd    	stp	x29, x30, [sp, #0x20]
100000aa8: 910083fd    	add	x29, sp, #0x20
100000aac: f9400014    	ldr	x20, [x0]
100000ab0: b40001b4    	cbz	x20, 0x100000ae4 <_output_emitted.main_module.check_event.handler+0x48>
100000ab4: f9400288    	ldr	x8, [x20]
100000ab8: f90003e8    	str	x8, [sp]
100000abc: 910003e0    	mov	x0, sp
100000ac0: 97fffff7    	bl	0x100000a9c <_output_emitted.main_module.check_event.handler>
100000ac4: aa0003f3    	mov	x19, x0
100000ac8: f9400688    	ldr	x8, [x20, #0x8]
100000acc: f90007e8    	str	x8, [sp, #0x8]
100000ad0: 910023e0    	add	x0, sp, #0x8
100000ad4: 97fffff2    	bl	0x100000a9c <_output_emitted.main_module.check_event.handler>
100000ad8: 8b000268    	add	x8, x19, x0
100000adc: 91000500    	add	x0, x8, #0x1
100000ae0: 14000002    	b	0x100000ae8 <_output_emitted.main_module.check_event.handler+0x4c>
100000ae4: d2800000    	mov	x0, #0x0                ; =0
100000ae8: a9427bfd    	ldp	x29, x30, [sp, #0x20]
100000aec: a9414ff4    	ldp	x20, x19, [sp, #0x10]
100000af0: 9100c3ff    	add	sp, sp, #0x30
100000af4: d65f03c0    	ret

0000000100000af8 <_output_emitted.main_module.freeNode>:
100000af8: b40001c0    	cbz	x0, 0x100000b30 <_output_emitted.main_module.freeNode+0x38>
100000afc: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100000b00: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000b04: 910043fd    	add	x29, sp, #0x10
100000b08: f9400008    	ldr	x8, [x0]
100000b0c: aa0003f3    	mov	x19, x0
100000b10: aa0803e0    	mov	x0, x8
100000b14: 97fffff9    	bl	0x100000af8 <_output_emitted.main_module.freeNode>
100000b18: f9400660    	ldr	x0, [x19, #0x8]
100000b1c: 97fffff7    	bl	0x100000af8 <_output_emitted.main_module.freeNode>
100000b20: aa1303e0    	mov	x0, x19
100000b24: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100000b28: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100000b2c: 1400008d    	b	0x100000d60 <dyld_stub_binder+0x100000d60>
100000b30: d65f03c0    	ret

0000000100000b34 <_Io.Writer.fixedDrain>:
100000b34: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100000b38: a90167fa    	stp	x26, x25, [sp, #0x10]
100000b3c: a9025ff8    	stp	x24, x23, [sp, #0x20]
100000b40: a90357f6    	stp	x22, x21, [sp, #0x30]
100000b44: a9044ff4    	stp	x20, x19, [sp, #0x40]
100000b48: a9057bfd    	stp	x29, x30, [sp, #0x50]
100000b4c: 910143fd    	add	x29, sp, #0x50
100000b50: aa0803f3    	mov	x19, x8
100000b54: b40007e2    	cbz	x2, 0x100000c50 <_Io.Writer.fixedDrain+0x11c>
100000b58: aa0103f5    	mov	x21, x1
100000b5c: aa0003f4    	mov	x20, x0
100000b60: f1000457    	subs	x23, x2, #0x1
100000b64: 540006e0    	b.eq	0x100000c40 <_Io.Writer.fixedDrain+0x10c>
100000b68: f9400e88    	ldr	x8, [x20, #0x18]
100000b6c: 910022b8    	add	x24, x21, #0x8
100000b70: aa1703f9    	mov	x25, x23
100000b74: a97feb01    	ldp	x1, x26, [x24, #-0x8]
100000b78: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000b7c: cb08015b    	sub	x27, x10, x8
100000b80: eb1b035f    	cmp	x26, x27
100000b84: 9a9b3356    	csel	x22, x26, x27, lo
100000b88: 8b080120    	add	x0, x9, x8
100000b8c: aa1603e2    	mov	x2, x22
100000b90: 94000068    	bl	0x100000d30 <dyld_stub_binder+0x100000d30>
100000b94: f9400e88    	ldr	x8, [x20, #0x18]
100000b98: 8b160108    	add	x8, x8, x22
100000b9c: f9000e88    	str	x8, [x20, #0x18]
100000ba0: eb1b035f    	cmp	x26, x27
100000ba4: 54000448    	b.hi	0x100000c2c <_Io.Writer.fixedDrain+0xf8>
100000ba8: 91004318    	add	x24, x24, #0x10
100000bac: f1000739    	subs	x25, x25, #0x1
100000bb0: 54fffe21    	b.ne	0x100000b74 <_Io.Writer.fixedDrain+0x40>
100000bb4: 8b1712a9    	add	x9, x21, x23, lsl #4
100000bb8: f9400538    	ldr	x24, [x9, #0x8]
100000bbc: b40004b8    	cbz	x24, 0x100000c50 <_Io.Writer.fixedDrain+0x11c>
100000bc0: f9400135    	ldr	x21, [x9]
100000bc4: a940aa89    	ldp	x9, x10, [x20, #0x8]
100000bc8: 8b080136    	add	x22, x9, x8
100000bcc: cb080157    	sub	x23, x10, x8
100000bd0: f100071f    	cmp	x24, #0x1
100000bd4: 54000121    	b.ne	0x100000bf8 <_Io.Writer.fixedDrain+0xc4>
100000bd8: 394002a1    	ldrb	w1, [x21]
100000bdc: aa1603e0    	mov	x0, x22
100000be0: aa1703e2    	mov	x2, x23
100000be4: 94000056    	bl	0x100000d3c <dyld_stub_binder+0x100000d3c>
100000be8: f9400e88    	ldr	x8, [x20, #0x18]
100000bec: 8b170108    	add	x8, x8, x23
100000bf0: f9000e88    	str	x8, [x20, #0x18]
100000bf4: 1400000e    	b	0x100000c2c <_Io.Writer.fixedDrain+0xf8>
100000bf8: eb1802f9    	subs	x25, x23, x24
100000bfc: 9a978317    	csel	x23, x24, x23, hi
100000c00: aa1603e0    	mov	x0, x22
100000c04: aa1503e1    	mov	x1, x21
100000c08: aa1703e2    	mov	x2, x23
100000c0c: 94000049    	bl	0x100000d30 <dyld_stub_binder+0x100000d30>
100000c10: f9400e88    	ldr	x8, [x20, #0x18]
100000c14: 8b170108    	add	x8, x8, x23
100000c18: f9000e88    	str	x8, [x20, #0x18]
100000c1c: 8b1802d6    	add	x22, x22, x24
100000c20: aa1903f7    	mov	x23, x25
100000c24: ab19031f    	cmn	x24, x25
100000c28: 54fffe83    	b.lo	0x100000bf8 <_Io.Writer.fixedDrain+0xc4>
100000c2c: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
100000c30: 91384108    	add	x8, x8, #0xe10
100000c34: 3dc00100    	ldr	q0, [x8]
100000c38: 3d800260    	str	q0, [x19]
100000c3c: 14000006    	b	0x100000c54 <_Io.Writer.fixedDrain+0x120>
100000c40: f9400e88    	ldr	x8, [x20, #0x18]
100000c44: 8b1712a9    	add	x9, x21, x23, lsl #4
100000c48: f9400538    	ldr	x24, [x9, #0x8]
100000c4c: b5fffbb8    	cbnz	x24, 0x100000bc0 <_Io.Writer.fixedDrain+0x8c>
100000c50: a9007e7f    	stp	xzr, xzr, [x19]
100000c54: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100000c58: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100000c5c: a94357f6    	ldp	x22, x21, [sp, #0x30]
100000c60: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100000c64: a94167fa    	ldp	x26, x25, [sp, #0x10]
100000c68: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100000c6c: d65f03c0    	ret

0000000100000c70 <_Io.Writer.unimplementedSendFile>:
100000c70: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000c74: 910003fd    	mov	x29, sp
100000c78: 90000009    	adrp	x9, 0x100000000 <dyld_stub_binder+0x100000000>
100000c7c: 91380129    	add	x9, x9, #0xe00
100000c80: 3dc00120    	ldr	q0, [x9]
100000c84: 3d800100    	str	q0, [x8]
100000c88: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000c8c: d65f03c0    	ret

0000000100000c90 <_Io.Writer.noopFlush>:
100000c90: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000c94: 910003fd    	mov	x29, sp
100000c98: 52800000    	mov	w0, #0x0                ; =0
100000c9c: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000ca0: d65f03c0    	ret

0000000100000ca4 <_Io.Writer.failingRebase>:
100000ca4: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000ca8: 910003fd    	mov	x29, sp
100000cac: 52800040    	mov	w0, #0x2                ; =2
100000cb0: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000cb4: d65f03c0    	ret

0000000100000cb8 <_sigemptyset__thunk>:
100000cb8: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000cbc: 91349210    	add	x16, x16, #0xd24
100000cc0: d61f0200    	br	x16

0000000100000cc4 <___error__thunk>:
100000cc4: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000cc8: 91352210    	add	x16, x16, #0xd48
100000ccc: d61f0200    	br	x16

0000000100000cd0 <_sigaction__thunk>:
100000cd0: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000cd4: 91346210    	add	x16, x16, #0xd18
100000cd8: d61f0200    	br	x16

0000000100000cdc <_write__thunk>:
100000cdc: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000ce0: 91355210    	add	x16, x16, #0xd54
100000ce4: d61f0200    	br	x16

0000000100000ce8 <_memcpy__thunk>:
100000ce8: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000cec: 9134c210    	add	x16, x16, #0xd30
100000cf0: d61f0200    	br	x16

0000000100000cf4 <_posix_memalign__thunk>:
100000cf4: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000cf8: 9135b210    	add	x16, x16, #0xd6c
100000cfc: d61f0200    	br	x16

0000000100000d00 <_free__thunk>:
100000d00: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000d04: 91358210    	add	x16, x16, #0xd60
100000d08: d61f0200    	br	x16

0000000100000d0c <_memset__thunk>:
100000d0c: 90000010    	adrp	x16, 0x100000000 <dyld_stub_binder+0x100000000>
100000d10: 9134f210    	add	x16, x16, #0xd3c
100000d14: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100000d18 <__stubs>:
100000d18: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d1c: f9400210    	ldr	x16, [x16]
100000d20: d61f0200    	br	x16
100000d24: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d28: f9400610    	ldr	x16, [x16, #0x8]
100000d2c: d61f0200    	br	x16
100000d30: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d34: f9400a10    	ldr	x16, [x16, #0x10]
100000d38: d61f0200    	br	x16
100000d3c: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d40: f9400e10    	ldr	x16, [x16, #0x18]
100000d44: d61f0200    	br	x16
100000d48: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d4c: f9401210    	ldr	x16, [x16, #0x20]
100000d50: d61f0200    	br	x16
100000d54: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d58: f9401610    	ldr	x16, [x16, #0x28]
100000d5c: d61f0200    	br	x16
100000d60: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d64: f9401a10    	ldr	x16, [x16, #0x30]
100000d68: d61f0200    	br	x16
100000d6c: 90000050    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100000d70: f9401e10    	ldr	x16, [x16, #0x38]
100000d74: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

0000000100000d78 <__stub_helper>:
100000d78: 90000051    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
100000d7c: 91018231    	add	x17, x17, #0x60
100000d80: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
100000d84: 90000030    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
100000d88: f9400210    	ldr	x16, [x16]
100000d8c: d61f0200    	br	x16
100000d90: 18000050    	ldr	w16, 0x100000d98 <__stub_helper+0x20>
100000d94: 17fffff9    	b	0x100000d78 <__stub_helper>
100000d98: 00000000    	udf	#0x0
100000d9c: 18000050    	ldr	w16, 0x100000da4 <__stub_helper+0x2c>
100000da0: 17fffff6    	b	0x100000d78 <__stub_helper>
100000da4: 00000000    	udf	#0x0
100000da8: 18000050    	ldr	w16, 0x100000db0 <__stub_helper+0x38>
100000dac: 17fffff3    	b	0x100000d78 <__stub_helper>
100000db0: 00000000    	udf	#0x0
100000db4: 18000050    	ldr	w16, 0x100000dbc <__stub_helper+0x44>
100000db8: 17fffff0    	b	0x100000d78 <__stub_helper>
100000dbc: 00000000    	udf	#0x0
100000dc0: 18000050    	ldr	w16, 0x100000dc8 <__stub_helper+0x50>
100000dc4: 17ffffed    	b	0x100000d78 <__stub_helper>
100000dc8: 00000000    	udf	#0x0
100000dcc: 18000050    	ldr	w16, 0x100000dd4 <__stub_helper+0x5c>
100000dd0: 17ffffea    	b	0x100000d78 <__stub_helper>
100000dd4: 00000000    	udf	#0x0
100000dd8: 18000050    	ldr	w16, 0x100000de0 <__stub_helper+0x68>
100000ddc: 17ffffe7    	b	0x100000d78 <__stub_helper>
100000de0: 00000000    	udf	#0x0
100000de4: 18000050    	ldr	w16, 0x100000dec <__stub_helper+0x74>
100000de8: 17ffffe4    	b	0x100000d78 <__stub_helper>
100000dec: 00000000    	udf	#0x0

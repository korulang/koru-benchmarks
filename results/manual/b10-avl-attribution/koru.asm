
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
1000006e8: d10243ff    	sub	sp, sp, #0x90
1000006ec: d2800008    	mov	x8, #0x0                ; =0
1000006f0: d10363b4    	sub	x20, x29, #0xd8
1000006f4: f8687849    	ldr	x9, [x2, x8, lsl #3]
1000006f8: 91000508    	add	x8, x8, #0x1
1000006fc: b5ffffc9    	cbnz	x9, 0x1000006f4 <_main+0x2c>
100000700: 2a0003e9    	mov	w9, w0
100000704: 90001eca    	adrp	x10, 0x1003d8000 <_output_emitted.main_module.__koru_grid_HEI+0xc2b80>
100000708: 9126c14a    	add	x10, x10, #0x9b0
10000070c: a9002541    	stp	x1, x9, [x10]
100000710: d1000508    	sub	x8, x8, #0x1
100000714: a9012142    	stp	x2, x8, [x10, #0x10]
100000718: 90000008    	adrp	x8, 0x100000000 <dyld_stub_binder+0x100000000>
10000071c: 912a4108    	add	x8, x8, #0xa90
100000720: f90007e8    	str	x8, [sp, #0x8]
100000724: d102e3a0    	sub	x0, x29, #0xb8
100000728: 94000349    	bl	0x10000144c <dyld_stub_binder+0x10000144c>
10000072c: 3100041f    	cmn	w0, #0x1
100000730: 54000041    	b.ne	0x100000738 <_main+0x70>
100000734: 9400034f    	bl	0x100001470 <dyld_stub_binder+0x100001470>
100000738: b9402288    	ldr	w8, [x20, #0x20]
10000073c: 29027fe8    	stp	w8, wzr, [sp, #0x10]
100000740: 910023e1    	add	x1, sp, #0x8
100000744: 528001a0    	mov	w0, #0xd                ; =13
100000748: d2800002    	mov	x2, #0x0                ; =0
10000074c: 9400033d    	bl	0x100001440 <dyld_stub_binder+0x100001440>
100000750: 3100041f    	cmn	w0, #0x1
100000754: 54000041    	b.ne	0x10000075c <_main+0x94>
100000758: 94000346    	bl	0x100001470 <dyld_stub_binder+0x100001470>
10000075c: 5289cdb5    	mov	w21, #0x4e6d            ; =20077
100000760: 72a838d5    	movk	w21, #0x41c6, lsl #16
100000764: 90001ed6    	adrp	x22, 0x1003d8000 <_output_emitted.main_module.__koru_grid_HEI+0xc2b80>
100000768: 912602d6    	add	x22, x22, #0x980
10000076c: 5299a2a8    	mov	w8, #0xcd15             ; =52501
100000770: 72a0eb68    	movk	w8, #0x75b, lsl #16
100000774: f90002c8    	str	x8, [x22]
100000778: 92800000    	mov	x0, #-0x1               ; =-1
10000077c: 52871017    	mov	w23, #0x3880            ; =14464
100000780: 72a00037    	movk	w23, #0x1, lsl #16
100000784: a90102df    	stp	xzr, x0, [x22, #0x10]
100000788: 528000f3    	mov	w19, #0x7               ; =7
10000078c: 52860738    	mov	w24, #0x3039            ; =12345
100000790: 5296b139    	mov	w25, #0xb589            ; =46473
100000794: 72a29f19    	movk	w25, #0x14f8, lsl #16
100000798: 5281a81a    	mov	w26, #0xd40             ; =3392
10000079c: 72a0007a    	movk	w26, #0x3, lsl #16
1000007a0: b94002c8    	ldr	w8, [x22]
1000007a4: 1b156108    	madd	w8, w8, w21, w24
1000007a8: 92407908    	and	x8, x8, #0x7fffffff
1000007ac: f90002c8    	str	x8, [x22]
1000007b0: 9bb97d09    	umull	x9, w8, w25
1000007b4: d36efd29    	lsr	x9, x9, #46
1000007b8: 1b1aa121    	msub	w1, w9, w26, w8
1000007bc: aa1303e2    	mov	x2, x19
1000007c0: 940000b8    	bl	0x100000aa0 <_output_emitted.main_module.ins_event.__koru_handler_impl>
1000007c4: f9000ec0    	str	x0, [x22, #0x18]
1000007c8: 91000e73    	add	x19, x19, #0x3
1000007cc: f10006f7    	subs	x23, x23, #0x1
1000007d0: 54fffe81    	b.ne	0x1000007a0 <_main+0xd8>
1000007d4: 52927c13    	mov	w19, #0x93e0            ; =37856
1000007d8: 72a00093    	movk	w19, #0x4, lsl #16
1000007dc: 52860737    	mov	w23, #0x3039            ; =12345
1000007e0: 5296b138    	mov	w24, #0xb589            ; =46473
1000007e4: 72a29f18    	movk	w24, #0x14f8, lsl #16
1000007e8: 5281a819    	mov	w25, #0xd40             ; =3392
1000007ec: 72a00079    	movk	w25, #0x3, lsl #16
1000007f0: d291fcba    	mov	x26, #0x8fe5            ; =36837
1000007f4: f2a2545a    	movk	x26, #0x12a2, lsl #16
1000007f8: f2cbe63a    	movk	x26, #0x5f31, lsl #32
1000007fc: f2f12e1a    	movk	x26, #0x8970, lsl #48
100000800: 529940fb    	mov	w27, #0xca07            ; =51719
100000804: 72a7735b    	movk	w27, #0x3b9a, lsl #16
100000808: b94002c8    	ldr	w8, [x22]
10000080c: 1b155d08    	madd	w8, w8, w21, w23
100000810: 92407908    	and	x8, x8, #0x7fffffff
100000814: f90002c8    	str	x8, [x22]
100000818: 9bb87d09    	umull	x9, w8, w24
10000081c: d36efd29    	lsr	x9, x9, #46
100000820: 1b19a120    	msub	w0, w9, w25, w8
100000824: f9400ec8    	ldr	x8, [x22, #0x18]
100000828: f90012c8    	str	x8, [x22, #0x20]
10000082c: 940000e1    	bl	0x100000bb0 <_output_emitted.main_module.srch_event.__koru_handler_impl>
100000830: f94006c8    	ldr	x8, [x22, #0x8]
100000834: cb080009    	sub	x9, x0, x8
100000838: 8b081528    	add	x8, x9, x8, lsl #5
10000083c: 9b5a7d09    	smulh	x9, x8, x26
100000840: 8b080129    	add	x9, x9, x8
100000844: 935dfd2a    	asr	x10, x9, #29
100000848: 8b49fd49    	add	x9, x10, x9, lsr #63
10000084c: 9b1ba128    	msub	x8, x9, x27, x8
100000850: f90006c8    	str	x8, [x22, #0x8]
100000854: f1000673    	subs	x19, x19, #0x1
100000858: 54fffd81    	b.ne	0x100000808 <_main+0x140>
10000085c: 90000049    	adrp	x9, 0x100008000 <dyld_stub_binder+0x100008000>
100000860: 91010129    	add	x9, x9, #0x40
100000864: 910023ea    	add	x10, sp, #0x8
100000868: a9002a89    	stp	x9, x10, [x20]
10000086c: b0000009    	adrp	x9, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000870: 3dc14920    	ldr	q0, [x9, #0x520]
100000874: 3d800680    	str	q0, [x20, #0x10]
100000878: f100011f    	cmp	x8, #0x0
10000087c: da885509    	cneg	x9, x8, mi
100000880: b000000a    	adrp	x10, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000884: 91234d4a    	add	x10, x10, #0x8d3
100000888: f101913f    	cmp	x9, #0x64
10000088c: 540003c3    	b.lo	0x100000904 <_main+0x23c>
100000890: 528007eb    	mov	w11, #0x3f              ; =63
100000894: d29eb86c    	mov	x12, #0xf5c3            ; =62915
100000898: f2ab850c    	movk	x12, #0x5c28, lsl #16
10000089c: f2d851ec    	movk	x12, #0xc28f, lsl #32
1000008a0: f2e51eac    	movk	x12, #0x28f5, lsl #48
1000008a4: 52800c8d    	mov	w13, #0x64              ; =100
1000008a8: d102e3ae    	sub	x14, x29, #0xb8
1000008ac: aa0903ef    	mov	x15, x9
1000008b0: d342fd29    	lsr	x9, x9, #2
1000008b4: 9bcc7d29    	umulh	x9, x9, x12
1000008b8: d342fd29    	lsr	x9, x9, #2
1000008bc: 9b0dbd30    	msub	x16, x9, x13, x15
1000008c0: 78707950    	ldrh	w16, [x10, x16, lsl #1]
1000008c4: 782b69d0    	strh	w16, [x14, x11]
1000008c8: d100096b    	sub	x11, x11, #0x2
1000008cc: d344fdef    	lsr	x15, x15, #4
1000008d0: f109c1ff    	cmp	x15, #0x270
1000008d4: 54fffec8    	b.hi	0x1000008ac <_main+0x1e4>
1000008d8: 9100096b    	add	x11, x11, #0x2
1000008dc: f100253f    	cmp	x9, #0x9
1000008e0: 54000189    	b.ls	0x100000910 <_main+0x248>
1000008e4: d100096b    	sub	x11, x11, #0x2
1000008e8: 78697949    	ldrh	w9, [x10, x9, lsl #1]
1000008ec: d102e3aa    	sub	x10, x29, #0xb8
1000008f0: 782b6949    	strh	w9, [x10, x11]
1000008f4: b7f80188    	tbnz	x8, #0x3f, 0x100000924 <_main+0x25c>
1000008f8: f101057f    	cmp	x11, #0x41
1000008fc: 54000200    	b.eq	0x10000093c <_main+0x274>
100000900: 1400003b    	b	0x1000009ec <_main+0x324>
100000904: 5280082b    	mov	w11, #0x41              ; =65
100000908: f100253f    	cmp	x9, #0x9
10000090c: 54fffec8    	b.hi	0x1000008e4 <_main+0x21c>
100000910: d100056b    	sub	x11, x11, #0x1
100000914: 321c0529    	orr	w9, w9, #0x30
100000918: d102e3aa    	sub	x10, x29, #0xb8
10000091c: 382b6949    	strb	w9, [x10, x11]
100000920: b6fffec8    	tbz	x8, #0x3f, 0x1000008f8 <_main+0x230>
100000924: d100056b    	sub	x11, x11, #0x1
100000928: d102e3a8    	sub	x8, x29, #0xb8
10000092c: 528005a9    	mov	w9, #0x2d               ; =45
100000930: 382b6909    	strb	w9, [x8, x11]
100000934: f101057f    	cmp	x11, #0x41
100000938: 540005a1    	b.ne	0x1000009ec <_main+0x324>
10000093c: b0000013    	adrp	x19, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000940: 911a1a73    	add	x19, x19, #0x686
100000944: 52800035    	mov	w21, #0x1               ; =1
100000948: a9412289    	ldp	x9, x8, [x20, #0x10]
10000094c: eb09011f    	cmp	x8, x9
100000950: 54000203    	b.lo	0x100000990 <_main+0x2c8>
100000954: f9400288    	ldr	x8, [x20]
100000958: f9400109    	ldr	x9, [x8]
10000095c: a907d693    	stp	x19, x21, [x20, #0x78]
100000960: d102e3a8    	sub	x8, x29, #0xb8
100000964: d10363a0    	sub	x0, x29, #0xd8
100000968: d10183a1    	sub	x1, x29, #0x60
10000096c: 52800022    	mov	w2, #0x1                ; =1
100000970: 52800023    	mov	w3, #0x1                ; =1
100000974: d63f0120    	blr	x9
100000978: 79405288    	ldrh	w8, [x20, #0x28]
10000097c: 35000848    	cbnz	w8, 0x100000a84 <_main+0x3bc>
100000980: f9401288    	ldr	x8, [x20, #0x20]
100000984: b4fffe28    	cbz	x8, 0x100000948 <_main+0x280>
100000988: f9400e83    	ldr	x3, [x20, #0x18]
10000098c: 14000006    	b	0x1000009a4 <_main+0x2dc>
100000990: f9400689    	ldr	x9, [x20, #0x8]
100000994: 5280014a    	mov	w10, #0xa               ; =10
100000998: 3828692a    	strb	w10, [x9, x8]
10000099c: f9400e88    	ldr	x8, [x20, #0x18]
1000009a0: 91000503    	add	x3, x8, #0x1
1000009a4: f9400682    	ldr	x2, [x20, #0x8]
1000009a8: d102e3a0    	sub	x0, x29, #0xb8
1000009ac: 52800021    	mov	w1, #0x1                ; =1
1000009b0: 940000e9    	bl	0x100000d54 <_posix.write>
1000009b4: 79405288    	ldrh	w8, [x20, #0x28]
1000009b8: f9401289    	ldr	x9, [x20, #0x20]
1000009bc: 7100011f    	cmp	w8, #0x0
1000009c0: 9a9f0128    	csel	x8, x9, xzr, eq
1000009c4: 52800000    	mov	w0, #0x0                ; =0
1000009c8: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
1000009cc: 910243ff    	add	sp, sp, #0x90
1000009d0: a9457bfd    	ldp	x29, x30, [sp, #0x50]
1000009d4: a9444ff4    	ldp	x20, x19, [sp, #0x40]
1000009d8: a94357f6    	ldp	x22, x21, [sp, #0x30]
1000009dc: a9425ff8    	ldp	x24, x23, [sp, #0x20]
1000009e0: a94167fa    	ldp	x26, x25, [sp, #0x10]
1000009e4: a8c66ffc    	ldp	x28, x27, [sp], #0x60
1000009e8: d65f03c0    	ret
1000009ec: d2800015    	mov	x21, #0x0               ; =0
1000009f0: d102e3a8    	sub	x8, x29, #0xb8
1000009f4: 8b0b0116    	add	x22, x8, x11
1000009f8: 52800828    	mov	w8, #0x41               ; =65
1000009fc: cb0b0117    	sub	x23, x8, x11
100000a00: 8b1502c1    	add	x1, x22, x21
100000a04: a9412289    	ldp	x9, x8, [x20, #0x10]
100000a08: cb1502f3    	sub	x19, x23, x21
100000a0c: 8b13010a    	add	x10, x8, x19
100000a10: eb09015f    	cmp	x10, x9
100000a14: 54000188    	b.hi	0x100000a44 <_main+0x37c>
100000a18: f9400689    	ldr	x9, [x20, #0x8]
100000a1c: 8b080120    	add	x0, x9, x8
100000a20: aa1303e2    	mov	x2, x19
100000a24: 9400028d    	bl	0x100001458 <dyld_stub_binder+0x100001458>
100000a28: f9400e88    	ldr	x8, [x20, #0x18]
100000a2c: 8b130108    	add	x8, x8, x19
100000a30: f9000e88    	str	x8, [x20, #0x18]
100000a34: 8b150275    	add	x21, x19, x21
100000a38: eb1702bf    	cmp	x21, x23
100000a3c: 54fffe23    	b.lo	0x100000a00 <_main+0x338>
100000a40: 17ffffbf    	b	0x10000093c <_main+0x274>
100000a44: f9400288    	ldr	x8, [x20]
100000a48: f9400109    	ldr	x9, [x8]
100000a4c: a906ce81    	stp	x1, x19, [x20, #0x68]
100000a50: d10183a8    	sub	x8, x29, #0x60
100000a54: d10363a0    	sub	x0, x29, #0xd8
100000a58: d101c3a1    	sub	x1, x29, #0x70
100000a5c: 52800022    	mov	w2, #0x1                ; =1
100000a60: 52800023    	mov	w3, #0x1                ; =1
100000a64: d63f0120    	blr	x9
100000a68: 79410288    	ldrh	w8, [x20, #0x80]
100000a6c: 350000c8    	cbnz	w8, 0x100000a84 <_main+0x3bc>
100000a70: f9403e93    	ldr	x19, [x20, #0x78]
100000a74: 8b150275    	add	x21, x19, x21
100000a78: eb1702bf    	cmp	x21, x23
100000a7c: 54fffc23    	b.lo	0x100000a00 <_main+0x338>
100000a80: 17ffffaf    	b	0x10000093c <_main+0x274>
100000a84: d2800003    	mov	x3, #0x0                ; =0
100000a88: 910023e2    	add	x2, sp, #0x8
100000a8c: 17ffffc7    	b	0x1000009a8 <_main+0x2e0>

0000000100000a90 <_start.noopSigHandler>:
100000a90: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100000a94: 910003fd    	mov	x29, sp
100000a98: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100000a9c: d65f03c0    	ret

0000000100000aa0 <_output_emitted.main_module.ins_event.__koru_handler_impl>:
100000aa0: a9bd57f6    	stp	x22, x21, [sp, #-0x30]!
100000aa4: a9014ff4    	stp	x20, x19, [sp, #0x10]
100000aa8: a9027bfd    	stp	x29, x30, [sp, #0x20]
100000aac: 910083fd    	add	x29, sp, #0x20
100000ab0: 5290d3e8    	mov	w8, #0x869f             ; =34463
100000ab4: 72a00028    	movk	w8, #0x1, lsl #16
100000ab8: b100041f    	cmn	x0, #0x1
100000abc: 54000160    	b.eq	0x100000ae8 <_output_emitted.main_module.ins_event.__koru_handler_impl+0x48>
100000ac0: eb08001f    	cmp	x0, x8
100000ac4: 540006e8    	b.hi	0x100000ba0 <_output_emitted.main_module.ins_event.__koru_handler_impl+0x100>
100000ac8: d0000c68    	adrp	x8, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000acc: 912a0108    	add	x8, x8, #0xa80
100000ad0: f8607908    	ldr	x8, [x8, x0, lsl #3]
100000ad4: eb08003f    	cmp	x1, x8
100000ad8: 5400038a    	b.ge	0x100000b48 <_output_emitted.main_module.ins_event.__koru_handler_impl+0xa8>
100000adc: 90000055    	adrp	x21, 0x100008000 <dyld_stub_binder+0x100008000>
100000ae0: 9101a2b5    	add	x21, x21, #0x68
100000ae4: 1400001c    	b	0x100000b54 <_output_emitted.main_module.ins_event.__koru_handler_impl+0xb4>
100000ae8: 90001ec9    	adrp	x9, 0x1003d8000 <_output_emitted.main_module.__koru_grid_HEI+0xc2b80>
100000aec: f944c920    	ldr	x0, [x9, #0x990]
100000af0: 9100040a    	add	x10, x0, #0x1
100000af4: f904c92a    	str	x10, [x9, #0x990]
100000af8: eb08001f    	cmp	x0, x8
100000afc: 54000528    	b.hi	0x100000ba0 <_output_emitted.main_module.ins_event.__koru_handler_impl+0x100>
100000b00: d0000c68    	adrp	x8, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000b04: 912a0108    	add	x8, x8, #0xa80
100000b08: f8207901    	str	x1, [x8, x0, lsl #3]
100000b0c: b0001288    	adrp	x8, 0x100251000 <_output_emitted.main_module.__koru_grid_KEYS+0xc2580>
100000b10: 913e0108    	add	x8, x8, #0xf80
100000b14: f8207902    	str	x2, [x8, x0, lsl #3]
100000b18: b00018a8    	adrp	x8, 0x100315000 <_output_emitted.main_module.__koru_grid_VALS+0xc3080>
100000b1c: 91120108    	add	x8, x8, #0x480
100000b20: 52800029    	mov	w9, #0x1                ; =1
100000b24: f8207909    	str	x9, [x8, x0, lsl #3]
100000b28: 90000048    	adrp	x8, 0x100008000 <dyld_stub_binder+0x100008000>
100000b2c: 9101a108    	add	x8, x8, #0x68
100000b30: 92800009    	mov	x9, #-0x1               ; =-1
100000b34: f8207909    	str	x9, [x8, x0, lsl #3]
100000b38: f0000648    	adrp	x8, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
100000b3c: 9115a108    	add	x8, x8, #0x568
100000b40: f8207909    	str	x9, [x8, x0, lsl #3]
100000b44: 14000013    	b	0x100000b90 <_output_emitted.main_module.ins_event.__koru_handler_impl+0xf0>
100000b48: 540001ed    	b.le	0x100000b84 <_output_emitted.main_module.ins_event.__koru_handler_impl+0xe4>
100000b4c: f0000655    	adrp	x21, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
100000b50: 9115a2b5    	add	x21, x21, #0x568
100000b54: f8607aa8    	ldr	x8, [x21, x0, lsl #3]
100000b58: aa0003f3    	mov	x19, x0
100000b5c: aa0803e0    	mov	x0, x8
100000b60: aa0103f4    	mov	x20, x1
100000b64: 97ffffcf    	bl	0x100000aa0 <_output_emitted.main_module.ins_event.__koru_handler_impl>
100000b68: f8337aa0    	str	x0, [x21, x19, lsl #3]
100000b6c: aa1303e0    	mov	x0, x19
100000b70: aa1403e1    	mov	x1, x20
100000b74: a9427bfd    	ldp	x29, x30, [sp, #0x20]
100000b78: a9414ff4    	ldp	x20, x19, [sp, #0x10]
100000b7c: a8c357f6    	ldp	x22, x21, [sp], #0x30
100000b80: 140000ce    	b	0x100000eb8 <_output_emitted.main_module.ifi2_event.__koru_handler_impl>
100000b84: b0001288    	adrp	x8, 0x100251000 <_output_emitted.main_module.__koru_grid_KEYS+0xc2580>
100000b88: 913e0108    	add	x8, x8, #0xf80
100000b8c: f8207902    	str	x2, [x8, x0, lsl #3]
100000b90: a9427bfd    	ldp	x29, x30, [sp, #0x20]
100000b94: a9414ff4    	ldp	x20, x19, [sp, #0x10]
100000b98: a8c357f6    	ldp	x22, x21, [sp], #0x30
100000b9c: d65f03c0    	ret
100000ba0: b0000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000ba4: 911a1c00    	add	x0, x0, #0x687
100000ba8: 52801241    	mov	w1, #0x92               ; =146
100000bac: 94000029    	bl	0x100000c50 <_debug.simple_panic.call>

0000000100000bb0 <_output_emitted.main_module.srch_event.__koru_handler_impl>:
100000bb0: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100000bb4: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000bb8: 910043fd    	add	x29, sp, #0x10
100000bbc: 90001ec8    	adrp	x8, 0x1003d8000 <_output_emitted.main_module.__koru_grid_HEI+0xc2b80>
100000bc0: f944d109    	ldr	x9, [x8, #0x9a0]
100000bc4: 90001ed3    	adrp	x19, 0x1003d8000 <_output_emitted.main_module.__koru_grid_HEI+0xc2b80>
100000bc8: b100053f    	cmn	x9, #0x1
100000bcc: 540001c0    	b.eq	0x100000c04 <_output_emitted.main_module.srch_event.__koru_handler_impl+0x54>
100000bd0: d345fd2a    	lsr	x10, x9, #5
100000bd4: f130d55f    	cmp	x10, #0xc35
100000bd8: 54000342    	b.hs	0x100000c40 <_output_emitted.main_module.srch_event.__koru_handler_impl+0x90>
100000bdc: d0000c6a    	adrp	x10, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000be0: 912a014a    	add	x10, x10, #0xa80
100000be4: f869794a    	ldr	x10, [x10, x9, lsl #3]
100000be8: eb0a001f    	cmp	x0, x10
100000bec: 54000101    	b.ne	0x100000c0c <_output_emitted.main_module.srch_event.__koru_handler_impl+0x5c>
100000bf0: b0001288    	adrp	x8, 0x100251000 <_output_emitted.main_module.__koru_grid_KEYS+0xc2580>
100000bf4: 913e0108    	add	x8, x8, #0xf80
100000bf8: f8697908    	ldr	x8, [x8, x9, lsl #3]
100000bfc: f904d668    	str	x8, [x19, #0x9a8]
100000c00: 1400000c    	b	0x100000c30 <_output_emitted.main_module.srch_event.__koru_handler_impl+0x80>
100000c04: f904d67f    	str	xzr, [x19, #0x9a8]
100000c08: 1400000a    	b	0x100000c30 <_output_emitted.main_module.srch_event.__koru_handler_impl+0x80>
100000c0c: 5400008a    	b.ge	0x100000c1c <_output_emitted.main_module.srch_event.__koru_handler_impl+0x6c>
100000c10: 9000004a    	adrp	x10, 0x100008000 <dyld_stub_binder+0x100008000>
100000c14: 9101a14a    	add	x10, x10, #0x68
100000c18: 14000003    	b	0x100000c24 <_output_emitted.main_module.srch_event.__koru_handler_impl+0x74>
100000c1c: f000064a    	adrp	x10, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
100000c20: 9115a14a    	add	x10, x10, #0x568
100000c24: f8697949    	ldr	x9, [x10, x9, lsl #3]
100000c28: f904d109    	str	x9, [x8, #0x9a0]
100000c2c: 97ffffe1    	bl	0x100000bb0 <_output_emitted.main_module.srch_event.__koru_handler_impl>
100000c30: f944d660    	ldr	x0, [x19, #0x9a8]
100000c34: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100000c38: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100000c3c: d65f03c0    	ret
100000c40: b0000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000c44: 911a1c00    	add	x0, x0, #0x687
100000c48: 52801241    	mov	w1, #0x92               ; =146
100000c4c: 94000001    	bl	0x100000c50 <_debug.simple_panic.call>

0000000100000c50 <_debug.simple_panic.call>:
100000c50: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100000c54: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000c58: 910043fd    	add	x29, sp, #0x10
100000c5c: aa0103f3    	mov	x19, x1
100000c60: aa0003f4    	mov	x20, x0
100000c64: 94000006    	bl	0x100000c7c <_debug.lockStdErr>
100000c68: 52800040    	mov	w0, #0x2                ; =2
100000c6c: aa1403e1    	mov	x1, x20
100000c70: aa1303e2    	mov	x2, x19
100000c74: 9400001f    	bl	0x100000cf0 <_fs.File.writeAll>
100000c78: d4200020    	brk	#0x1

0000000100000c7c <_debug.lockStdErr>:
100000c7c: d10103ff    	sub	sp, sp, #0x40
100000c80: a90157f6    	stp	x22, x21, [sp, #0x10]
100000c84: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000c88: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000c8c: 9100c3fd    	add	x29, sp, #0x30
100000c90: 910023e1    	add	x1, sp, #0x8
100000c94: d2800000    	mov	x0, #0x0                ; =0
100000c98: 940001ff    	bl	0x100001494 <dyld_stub_binder+0x100001494>
100000c9c: f94007f4    	ldr	x20, [sp, #0x8]
100000ca0: d0000c68    	adrp	x8, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000ca4: f9453508    	ldr	x8, [x8, #0xa68]
100000ca8: d0000c73    	adrp	x19, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000cac: eb14011f    	cmp	x8, x20
100000cb0: 54000081    	b.ne	0x100000cc0 <_debug.lockStdErr+0x44>
100000cb4: f9453a68    	ldr	x8, [x19, #0xa70]
100000cb8: 91000508    	add	x8, x8, #0x1
100000cbc: 14000007    	b	0x100000cd8 <_debug.lockStdErr+0x5c>
100000cc0: d0000c75    	adrp	x21, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000cc4: 9129a2b5    	add	x21, x21, #0xa68
100000cc8: 910042a0    	add	x0, x21, #0x10
100000ccc: 940001ef    	bl	0x100001488 <dyld_stub_binder+0x100001488>
100000cd0: f90002b4    	str	x20, [x21]
100000cd4: 52800028    	mov	w8, #0x1                ; =1
100000cd8: f9053a68    	str	x8, [x19, #0xa70]
100000cdc: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000ce0: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000ce4: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000ce8: 910103ff    	add	sp, sp, #0x40
100000cec: d65f03c0    	ret

0000000100000cf0 <_fs.File.writeAll>:
100000cf0: d10103ff    	sub	sp, sp, #0x40
100000cf4: a90157f6    	stp	x22, x21, [sp, #0x10]
100000cf8: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000cfc: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000d00: 9100c3fd    	add	x29, sp, #0x30
100000d04: aa0203f3    	mov	x19, x2
100000d08: aa0103f4    	mov	x20, x1
100000d0c: aa0003f5    	mov	x21, x0
100000d10: d2800016    	mov	x22, #0x0               ; =0
100000d14: cb160263    	sub	x3, x19, x22
100000d18: 910003e0    	mov	x0, sp
100000d1c: 8b160282    	add	x2, x20, x22
100000d20: aa1503e1    	mov	x1, x21
100000d24: 9400000c    	bl	0x100000d54 <_posix.write>
100000d28: f94003e8    	ldr	x8, [sp]
100000d2c: 794013e9    	ldrh	w9, [sp, #0x8]
100000d30: 8b160116    	add	x22, x8, x22
100000d34: 7100013f    	cmp	w9, #0x0
100000d38: fa5302c2    	ccmp	x22, x19, #0x2, eq
100000d3c: 54fffec3    	b.lo	0x100000d14 <_fs.File.writeAll+0x24>
100000d40: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000d44: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000d48: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000d4c: 910103ff    	add	sp, sp, #0x40
100000d50: d65f03c0    	ret

0000000100000d54 <_posix.write>:
100000d54: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100000d58: a90157f6    	stp	x22, x21, [sp, #0x10]
100000d5c: a9024ff4    	stp	x20, x19, [sp, #0x20]
100000d60: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000d64: 9100c3fd    	add	x29, sp, #0x30
100000d68: aa0003f3    	mov	x19, x0
100000d6c: b4000363    	cbz	x3, 0x100000dd8 <_posix.write+0x84>
100000d70: aa0203f4    	mov	x20, x2
100000d74: aa0103f5    	mov	x21, x1
100000d78: 12b00008    	mov	w8, #0x7fffffff         ; =2147483647
100000d7c: eb08007f    	cmp	x3, x8
100000d80: 9a883076    	csel	x22, x3, x8, lo
100000d84: b0000018    	adrp	x24, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000d88: 91190318    	add	x24, x24, #0x640
100000d8c: aa1503e0    	mov	x0, x21
100000d90: aa1403e1    	mov	x1, x20
100000d94: aa1603e2    	mov	x2, x22
100000d98: 940001b9    	bl	0x10000147c <dyld_stub_binder+0x10000147c>
100000d9c: aa0003f7    	mov	x23, x0
100000da0: b100041f    	cmn	x0, #0x1
100000da4: 54000141    	b.ne	0x100000dcc <_posix.write+0x78>
100000da8: 940001b2    	bl	0x100001470 <dyld_stub_binder+0x100001470>
100000dac: b9400008    	ldr	w8, [x0]
100000db0: 12003d09    	and	w9, w8, #0xffff
100000db4: 7101153f    	cmp	w9, #0x45
100000db8: 540007a8    	b.hi	0x100000eac <_posix.write+0x158>
100000dbc: 10fffe89    	adr	x9, 0x100000d8c <_posix.write+0x38>
100000dc0: 38686b0a    	ldrb	w10, [x24, x8]
100000dc4: 8b0a0929    	add	x9, x9, x10, lsl #2
100000dc8: d61f0120    	br	x9
100000dcc: 7900127f    	strh	wzr, [x19, #0x8]
100000dd0: f9000277    	str	x23, [x19]
100000dd4: 14000038    	b	0x100000eb4 <_posix.write+0x160>
100000dd8: a9007e7f    	stp	xzr, xzr, [x19]
100000ddc: 1400002f    	b	0x100000e98 <_posix.write+0x144>
100000de0: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000de4: 91160108    	add	x8, x8, #0x580
100000de8: 1400002a    	b	0x100000e90 <_posix.write+0x13c>
100000dec: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000df0: 91180108    	add	x8, x8, #0x600
100000df4: 14000027    	b	0x100000e90 <_posix.write+0x13c>
100000df8: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000dfc: 91168108    	add	x8, x8, #0x5a0
100000e00: 14000024    	b	0x100000e90 <_posix.write+0x13c>
100000e04: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e08: 91158108    	add	x8, x8, #0x560
100000e0c: 14000021    	b	0x100000e90 <_posix.write+0x13c>
100000e10: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e14: 9114c108    	add	x8, x8, #0x530
100000e18: 1400001e    	b	0x100000e90 <_posix.write+0x13c>
100000e1c: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e20: 91164108    	add	x8, x8, #0x590
100000e24: 1400001b    	b	0x100000e90 <_posix.write+0x13c>
100000e28: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e2c: 9116c108    	add	x8, x8, #0x5b0
100000e30: 14000018    	b	0x100000e90 <_posix.write+0x13c>
100000e34: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e38: 91170108    	add	x8, x8, #0x5c0
100000e3c: 14000015    	b	0x100000e90 <_posix.write+0x13c>
100000e40: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e44: 91174108    	add	x8, x8, #0x5d0
100000e48: 14000012    	b	0x100000e90 <_posix.write+0x13c>
100000e4c: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e50: 91184108    	add	x8, x8, #0x610
100000e54: 1400000f    	b	0x100000e90 <_posix.write+0x13c>
100000e58: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e5c: 91150108    	add	x8, x8, #0x540
100000e60: 1400000c    	b	0x100000e90 <_posix.write+0x13c>
100000e64: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e68: 9115c108    	add	x8, x8, #0x570
100000e6c: 14000009    	b	0x100000e90 <_posix.write+0x13c>
100000e70: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e74: 9117c108    	add	x8, x8, #0x5f0
100000e78: 14000006    	b	0x100000e90 <_posix.write+0x13c>
100000e7c: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e80: 91178108    	add	x8, x8, #0x5e0
100000e84: 14000003    	b	0x100000e90 <_posix.write+0x13c>
100000e88: b0000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100000e8c: 91154108    	add	x8, x8, #0x550
100000e90: 3dc00100    	ldr	q0, [x8]
100000e94: 3d800260    	str	q0, [x19]
100000e98: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100000e9c: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100000ea0: a94157f6    	ldp	x22, x21, [sp, #0x10]
100000ea4: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100000ea8: d65f03c0    	ret
100000eac: 52800268    	mov	w8, #0x13               ; =19
100000eb0: 79001268    	strh	w8, [x19, #0x8]
100000eb4: 17fffff9    	b	0x100000e98 <_posix.write+0x144>

0000000100000eb8 <_output_emitted.main_module.ifi2_event.__koru_handler_impl>:
100000eb8: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100000ebc: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000ec0: 910043fd    	add	x29, sp, #0x10
100000ec4: d345fc08    	lsr	x8, x0, #5
100000ec8: f130d51f    	cmp	x8, #0xc35
100000ecc: 54000b62    	b.hs	0x100001038 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x180>
100000ed0: 90000053    	adrp	x19, 0x100008000 <dyld_stub_binder+0x100008000>
100000ed4: 9101a273    	add	x19, x19, #0x68
100000ed8: 5290d3eb    	mov	w11, #0x869f            ; =34463
100000edc: 72a0002b    	movk	w11, #0x1, lsl #16
100000ee0: f8607a68    	ldr	x8, [x19, x0, lsl #3]
100000ee4: b00018aa    	adrp	x10, 0x100315000 <_output_emitted.main_module.__koru_grid_VALS+0xc3080>
100000ee8: 9112014a    	add	x10, x10, #0x480
100000eec: b100051f    	cmn	x8, #0x1
100000ef0: 540004e0    	b.eq	0x100000f8c <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0xd4>
100000ef4: eb0b011f    	cmp	x8, x11
100000ef8: 54000988    	b.hi	0x100001028 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x170>
100000efc: f868794c    	ldr	x12, [x10, x8, lsl #3]
100000f00: f0000654    	adrp	x20, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
100000f04: 9115a294    	add	x20, x20, #0x568
100000f08: f8607a89    	ldr	x9, [x20, x0, lsl #3]
100000f0c: b100053f    	cmn	x9, #0x1
100000f10: 540004a0    	b.eq	0x100000fa4 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0xec>
100000f14: eb0b013f    	cmp	x9, x11
100000f18: 54000888    	b.hi	0x100001028 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x170>
100000f1c: f869794b    	ldr	x11, [x10, x9, lsl #3]
100000f20: eb0b019f    	cmp	x12, x11
100000f24: 9a8bc18b    	csel	x11, x12, x11, gt
100000f28: 9100056b    	add	x11, x11, #0x1
100000f2c: f820794b    	str	x11, [x10, x0, lsl #3]
100000f30: b100051f    	cmn	x8, #0x1
100000f34: 54000460    	b.eq	0x100000fc0 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x108>
100000f38: f868794b    	ldr	x11, [x10, x8, lsl #3]
100000f3c: b100053f    	cmn	x9, #0x1
100000f40: 54000460    	b.eq	0x100000fcc <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x114>
100000f44: f869794a    	ldr	x10, [x10, x9, lsl #3]
100000f48: cb0a016a    	sub	x10, x11, x10
100000f4c: f100095f    	cmp	x10, #0x2
100000f50: 5400046b    	b.lt	0x100000fdc <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x124>
100000f54: d0000c69    	adrp	x9, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000f58: 912a0129    	add	x9, x9, #0xa80
100000f5c: f8687929    	ldr	x9, [x9, x8, lsl #3]
100000f60: eb09003f    	cmp	x1, x9
100000f64: 540000eb    	b.lt	0x100000f80 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0xc8>
100000f68: aa0003f4    	mov	x20, x0
100000f6c: aa0803e0    	mov	x0, x8
100000f70: 940000da    	bl	0x1000012d8 <_output_emitted.main_module.rotl_event.__koru_handler_impl>
100000f74: aa0003e8    	mov	x8, x0
100000f78: aa1403e0    	mov	x0, x20
100000f7c: f8347a68    	str	x8, [x19, x20, lsl #3]
100000f80: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100000f84: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100000f88: 14000091    	b	0x1000011cc <_output_emitted.main_module.rotr_event.__koru_handler_impl>
100000f8c: d280000c    	mov	x12, #0x0               ; =0
100000f90: f0000654    	adrp	x20, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
100000f94: 9115a294    	add	x20, x20, #0x568
100000f98: f8607a89    	ldr	x9, [x20, x0, lsl #3]
100000f9c: b100053f    	cmn	x9, #0x1
100000fa0: 54fffba1    	b.ne	0x100000f14 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x5c>
100000fa4: d280000b    	mov	x11, #0x0               ; =0
100000fa8: eb0b019f    	cmp	x12, x11
100000fac: 9a8bc18b    	csel	x11, x12, x11, gt
100000fb0: 9100056b    	add	x11, x11, #0x1
100000fb4: f820794b    	str	x11, [x10, x0, lsl #3]
100000fb8: b100051f    	cmn	x8, #0x1
100000fbc: 54fffbe1    	b.ne	0x100000f38 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x80>
100000fc0: d280000b    	mov	x11, #0x0               ; =0
100000fc4: b100053f    	cmn	x9, #0x1
100000fc8: 54fffbe1    	b.ne	0x100000f44 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x8c>
100000fcc: d280000a    	mov	x10, #0x0               ; =0
100000fd0: cb0a016a    	sub	x10, x11, x10
100000fd4: f100095f    	cmp	x10, #0x2
100000fd8: 54fffbea    	b.ge	0x100000f54 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x9c>
100000fdc: b100095f    	cmn	x10, #0x2
100000fe0: 540001ec    	b.gt	0x10000101c <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x164>
100000fe4: d0000c68    	adrp	x8, 0x10018e000 <_output_emitted.main_module.__koru_grid_RIGHT+0xc2a98>
100000fe8: 912a0108    	add	x8, x8, #0xa80
100000fec: f8697908    	ldr	x8, [x8, x9, lsl #3]
100000ff0: eb08003f    	cmp	x1, x8
100000ff4: 540000ec    	b.gt	0x100001010 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x158>
100000ff8: aa0003f3    	mov	x19, x0
100000ffc: aa0903e0    	mov	x0, x9
100001000: 94000073    	bl	0x1000011cc <_output_emitted.main_module.rotr_event.__koru_handler_impl>
100001004: aa0003e8    	mov	x8, x0
100001008: aa1303e0    	mov	x0, x19
10000100c: f8337a88    	str	x8, [x20, x19, lsl #3]
100001010: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100001014: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100001018: 140000b0    	b	0x1000012d8 <_output_emitted.main_module.rotl_event.__koru_handler_impl>
10000101c: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100001020: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100001024: d65f03c0    	ret
100001028: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
10000102c: 911c6800    	add	x0, x0, #0x71a
100001030: 52801221    	mov	w1, #0x91               ; =145
100001034: 97ffff07    	bl	0x100000c50 <_debug.simple_panic.call>
100001038: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
10000103c: 911eb000    	add	x0, x0, #0x7ac
100001040: 52801241    	mov	w1, #0x92               ; =146
100001044: 97ffff03    	bl	0x100000c50 <_debug.simple_panic.call>

0000000100001048 <_Io.Writer.fixedDrain>:
100001048: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
10000104c: a90167fa    	stp	x26, x25, [sp, #0x10]
100001050: a9025ff8    	stp	x24, x23, [sp, #0x20]
100001054: a90357f6    	stp	x22, x21, [sp, #0x30]
100001058: a9044ff4    	stp	x20, x19, [sp, #0x40]
10000105c: a9057bfd    	stp	x29, x30, [sp, #0x50]
100001060: 910143fd    	add	x29, sp, #0x50
100001064: aa0803f3    	mov	x19, x8
100001068: b40007e2    	cbz	x2, 0x100001164 <_Io.Writer.fixedDrain+0x11c>
10000106c: aa0103f5    	mov	x21, x1
100001070: aa0003f4    	mov	x20, x0
100001074: f1000457    	subs	x23, x2, #0x1
100001078: 540006e0    	b.eq	0x100001154 <_Io.Writer.fixedDrain+0x10c>
10000107c: f9400e88    	ldr	x8, [x20, #0x18]
100001080: 910022b8    	add	x24, x21, #0x8
100001084: aa1703f9    	mov	x25, x23
100001088: a97feb01    	ldp	x1, x26, [x24, #-0x8]
10000108c: a940aa89    	ldp	x9, x10, [x20, #0x8]
100001090: cb08015b    	sub	x27, x10, x8
100001094: eb1b035f    	cmp	x26, x27
100001098: 9a9b3356    	csel	x22, x26, x27, lo
10000109c: 8b080120    	add	x0, x9, x8
1000010a0: aa1603e2    	mov	x2, x22
1000010a4: 940000ed    	bl	0x100001458 <dyld_stub_binder+0x100001458>
1000010a8: f9400e88    	ldr	x8, [x20, #0x18]
1000010ac: 8b160108    	add	x8, x8, x22
1000010b0: f9000e88    	str	x8, [x20, #0x18]
1000010b4: eb1b035f    	cmp	x26, x27
1000010b8: 54000448    	b.hi	0x100001140 <_Io.Writer.fixedDrain+0xf8>
1000010bc: 91004318    	add	x24, x24, #0x10
1000010c0: f1000739    	subs	x25, x25, #0x1
1000010c4: 54fffe21    	b.ne	0x100001088 <_Io.Writer.fixedDrain+0x40>
1000010c8: 8b1712a9    	add	x9, x21, x23, lsl #4
1000010cc: f9400538    	ldr	x24, [x9, #0x8]
1000010d0: b40004b8    	cbz	x24, 0x100001164 <_Io.Writer.fixedDrain+0x11c>
1000010d4: f9400135    	ldr	x21, [x9]
1000010d8: a940aa89    	ldp	x9, x10, [x20, #0x8]
1000010dc: 8b080136    	add	x22, x9, x8
1000010e0: cb080157    	sub	x23, x10, x8
1000010e4: f100071f    	cmp	x24, #0x1
1000010e8: 54000121    	b.ne	0x10000110c <_Io.Writer.fixedDrain+0xc4>
1000010ec: 394002a1    	ldrb	w1, [x21]
1000010f0: aa1603e0    	mov	x0, x22
1000010f4: aa1703e2    	mov	x2, x23
1000010f8: 940000db    	bl	0x100001464 <dyld_stub_binder+0x100001464>
1000010fc: f9400e88    	ldr	x8, [x20, #0x18]
100001100: 8b170108    	add	x8, x8, x23
100001104: f9000e88    	str	x8, [x20, #0x18]
100001108: 1400000e    	b	0x100001140 <_Io.Writer.fixedDrain+0xf8>
10000110c: eb1802f9    	subs	x25, x23, x24
100001110: 9a978317    	csel	x23, x24, x23, hi
100001114: aa1603e0    	mov	x0, x22
100001118: aa1503e1    	mov	x1, x21
10000111c: aa1703e2    	mov	x2, x23
100001120: 940000ce    	bl	0x100001458 <dyld_stub_binder+0x100001458>
100001124: f9400e88    	ldr	x8, [x20, #0x18]
100001128: 8b170108    	add	x8, x8, x23
10000112c: f9000e88    	str	x8, [x20, #0x18]
100001130: 8b1802d6    	add	x22, x22, x24
100001134: aa1903f7    	mov	x23, x25
100001138: ab19031f    	cmn	x24, x25
10000113c: 54fffe83    	b.lo	0x10000110c <_Io.Writer.fixedDrain+0xc4>
100001140: 90000008    	adrp	x8, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100001144: 9118c108    	add	x8, x8, #0x630
100001148: 3dc00100    	ldr	q0, [x8]
10000114c: 3d800260    	str	q0, [x19]
100001150: 14000006    	b	0x100001168 <_Io.Writer.fixedDrain+0x120>
100001154: f9400e88    	ldr	x8, [x20, #0x18]
100001158: 8b1712a9    	add	x9, x21, x23, lsl #4
10000115c: f9400538    	ldr	x24, [x9, #0x8]
100001160: b5fffbb8    	cbnz	x24, 0x1000010d4 <_Io.Writer.fixedDrain+0x8c>
100001164: a9007e7f    	stp	xzr, xzr, [x19]
100001168: a9457bfd    	ldp	x29, x30, [sp, #0x50]
10000116c: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100001170: a94357f6    	ldp	x22, x21, [sp, #0x30]
100001174: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100001178: a94167fa    	ldp	x26, x25, [sp, #0x10]
10000117c: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100001180: d65f03c0    	ret

0000000100001184 <_Io.Writer.unimplementedSendFile>:
100001184: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001188: 910003fd    	mov	x29, sp
10000118c: 90000009    	adrp	x9, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100001190: 91188129    	add	x9, x9, #0x620
100001194: 3dc00120    	ldr	q0, [x9]
100001198: 3d800100    	str	q0, [x8]
10000119c: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000011a0: d65f03c0    	ret

00000001000011a4 <_Io.Writer.noopFlush>:
1000011a4: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000011a8: 910003fd    	mov	x29, sp
1000011ac: 52800000    	mov	w0, #0x0                ; =0
1000011b0: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000011b4: d65f03c0    	ret

00000001000011b8 <_Io.Writer.failingRebase>:
1000011b8: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000011bc: 910003fd    	mov	x29, sp
1000011c0: 52800280    	mov	w0, #0x14               ; =20
1000011c4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000011c8: d65f03c0    	ret

00000001000011cc <_output_emitted.main_module.rotr_event.__koru_handler_impl>:
1000011cc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000011d0: 910003fd    	mov	x29, sp
1000011d4: d345fc09    	lsr	x9, x0, #5
1000011d8: f130d53f    	cmp	x9, #0xc35
1000011dc: 540006e2    	b.hs	0x1000012b8 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xec>
1000011e0: aa0003e8    	mov	x8, x0
1000011e4: 5290d3ea    	mov	w10, #0x869f            ; =34463
1000011e8: 72a0002a    	movk	w10, #0x1, lsl #16
1000011ec: f000002b    	adrp	x11, 0x100008000 <dyld_stub_binder+0x100008000>
1000011f0: 9101a16b    	add	x11, x11, #0x68
1000011f4: f8607960    	ldr	x0, [x11, x0, lsl #3]
1000011f8: eb0a001f    	cmp	x0, x10
1000011fc: 54000668    	b.hi	0x1000012c8 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xfc>
100001200: d000064d    	adrp	x13, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
100001204: 9115a1ad    	add	x13, x13, #0x568
100001208: f86079ac    	ldr	x12, [x13, x0, lsl #3]
10000120c: f82079a8    	str	x8, [x13, x0, lsl #3]
100001210: f828796c    	str	x12, [x11, x8, lsl #3]
100001214: 900018a9    	adrp	x9, 0x100315000 <_output_emitted.main_module.__koru_grid_VALS+0xc3080>
100001218: 91120129    	add	x9, x9, #0x480
10000121c: b100059f    	cmn	x12, #0x1
100001220: 54000160    	b.eq	0x10000124c <_output_emitted.main_module.rotr_event.__koru_handler_impl+0x80>
100001224: eb0a019f    	cmp	x12, x10
100001228: 54000408    	b.hi	0x1000012a8 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xdc>
10000122c: f86c792c    	ldr	x12, [x9, x12, lsl #3]
100001230: f86879ad    	ldr	x13, [x13, x8, lsl #3]
100001234: b10005bf    	cmn	x13, #0x1
100001238: 54000120    	b.eq	0x10000125c <_output_emitted.main_module.rotr_event.__koru_handler_impl+0x90>
10000123c: eb0a01bf    	cmp	x13, x10
100001240: 54000348    	b.hi	0x1000012a8 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xdc>
100001244: f86d792d    	ldr	x13, [x9, x13, lsl #3]
100001248: 14000006    	b	0x100001260 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0x94>
10000124c: d280000c    	mov	x12, #0x0               ; =0
100001250: f86879ad    	ldr	x13, [x13, x8, lsl #3]
100001254: b10005bf    	cmn	x13, #0x1
100001258: 54ffff21    	b.ne	0x10000123c <_output_emitted.main_module.rotr_event.__koru_handler_impl+0x70>
10000125c: d280000d    	mov	x13, #0x0               ; =0
100001260: eb0d019f    	cmp	x12, x13
100001264: 9a8dc18c    	csel	x12, x12, x13, gt
100001268: 9100058c    	add	x12, x12, #0x1
10000126c: f828792c    	str	x12, [x9, x8, lsl #3]
100001270: f8607968    	ldr	x8, [x11, x0, lsl #3]
100001274: b100051f    	cmn	x8, #0x1
100001278: 540000a0    	b.eq	0x10000128c <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xc0>
10000127c: eb0a011f    	cmp	x8, x10
100001280: 54000148    	b.hi	0x1000012a8 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xdc>
100001284: f8687928    	ldr	x8, [x9, x8, lsl #3]
100001288: 14000002    	b	0x100001290 <_output_emitted.main_module.rotr_event.__koru_handler_impl+0xc4>
10000128c: d2800008    	mov	x8, #0x0                ; =0
100001290: eb0c011f    	cmp	x8, x12
100001294: 9a8cc108    	csel	x8, x8, x12, gt
100001298: 91000508    	add	x8, x8, #0x1
10000129c: f8207928    	str	x8, [x9, x0, lsl #3]
1000012a0: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000012a4: d65f03c0    	ret
1000012a8: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000012ac: 911c6800    	add	x0, x0, #0x71a
1000012b0: 52801221    	mov	w1, #0x91               ; =145
1000012b4: 97fffe67    	bl	0x100000c50 <_debug.simple_panic.call>
1000012b8: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000012bc: 911eb000    	add	x0, x0, #0x7ac
1000012c0: 52801241    	mov	w1, #0x92               ; =146
1000012c4: 97fffe63    	bl	0x100000c50 <_debug.simple_panic.call>
1000012c8: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000012cc: 9120fc00    	add	x0, x0, #0x83f
1000012d0: 52801261    	mov	w1, #0x93               ; =147
1000012d4: 97fffe5f    	bl	0x100000c50 <_debug.simple_panic.call>

00000001000012d8 <_output_emitted.main_module.rotl_event.__koru_handler_impl>:
1000012d8: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000012dc: 910003fd    	mov	x29, sp
1000012e0: d345fc09    	lsr	x9, x0, #5
1000012e4: f130d53f    	cmp	x9, #0xc35
1000012e8: 540006c2    	b.hs	0x1000013c0 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xe8>
1000012ec: aa0003e8    	mov	x8, x0
1000012f0: 5290d3ea    	mov	w10, #0x869f            ; =34463
1000012f4: 72a0002a    	movk	w10, #0x1, lsl #16
1000012f8: d000064b    	adrp	x11, 0x1000cb000 <_output_emitted.main_module.__koru_grid_LEFT+0xc2f98>
1000012fc: 9115a16b    	add	x11, x11, #0x568
100001300: f8607960    	ldr	x0, [x11, x0, lsl #3]
100001304: eb0a001f    	cmp	x0, x10
100001308: 54000648    	b.hi	0x1000013d0 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xf8>
10000130c: f0000029    	adrp	x9, 0x100008000 <dyld_stub_binder+0x100008000>
100001310: 9101a129    	add	x9, x9, #0x68
100001314: f860792c    	ldr	x12, [x9, x0, lsl #3]
100001318: f8207928    	str	x8, [x9, x0, lsl #3]
10000131c: f828796c    	str	x12, [x11, x8, lsl #3]
100001320: f868792d    	ldr	x13, [x9, x8, lsl #3]
100001324: 900018a9    	adrp	x9, 0x100315000 <_output_emitted.main_module.__koru_grid_VALS+0xc3080>
100001328: 91120129    	add	x9, x9, #0x480
10000132c: b10005bf    	cmn	x13, #0x1
100001330: 54000140    	b.eq	0x100001358 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0x80>
100001334: eb0a01bf    	cmp	x13, x10
100001338: 540003c8    	b.hi	0x1000013b0 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xd8>
10000133c: f86d792d    	ldr	x13, [x9, x13, lsl #3]
100001340: b100059f    	cmn	x12, #0x1
100001344: 54000100    	b.eq	0x100001364 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0x8c>
100001348: eb0a019f    	cmp	x12, x10
10000134c: 54000328    	b.hi	0x1000013b0 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xd8>
100001350: f86c792c    	ldr	x12, [x9, x12, lsl #3]
100001354: 14000005    	b	0x100001368 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0x90>
100001358: d280000d    	mov	x13, #0x0               ; =0
10000135c: b100059f    	cmn	x12, #0x1
100001360: 54ffff41    	b.ne	0x100001348 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0x70>
100001364: d280000c    	mov	x12, #0x0               ; =0
100001368: eb0c01bf    	cmp	x13, x12
10000136c: 9a8cc1ac    	csel	x12, x13, x12, gt
100001370: 9100058c    	add	x12, x12, #0x1
100001374: f828792c    	str	x12, [x9, x8, lsl #3]
100001378: f8607968    	ldr	x8, [x11, x0, lsl #3]
10000137c: b100051f    	cmn	x8, #0x1
100001380: 540000a0    	b.eq	0x100001394 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xbc>
100001384: eb0a011f    	cmp	x8, x10
100001388: 54000148    	b.hi	0x1000013b0 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xd8>
10000138c: f8687928    	ldr	x8, [x9, x8, lsl #3]
100001390: 14000002    	b	0x100001398 <_output_emitted.main_module.rotl_event.__koru_handler_impl+0xc0>
100001394: d2800008    	mov	x8, #0x0                ; =0
100001398: eb08019f    	cmp	x12, x8
10000139c: 9a88c188    	csel	x8, x12, x8, gt
1000013a0: 91000508    	add	x8, x8, #0x1
1000013a4: f8207928    	str	x8, [x9, x0, lsl #3]
1000013a8: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000013ac: d65f03c0    	ret
1000013b0: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000013b4: 911c6800    	add	x0, x0, #0x71a
1000013b8: 52801221    	mov	w1, #0x91               ; =145
1000013bc: 97fffe25    	bl	0x100000c50 <_debug.simple_panic.call>
1000013c0: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000013c4: 9120fc00    	add	x0, x0, #0x83f
1000013c8: 52801261    	mov	w1, #0x93               ; =147
1000013cc: 97fffe21    	bl	0x100000c50 <_debug.simple_panic.call>
1000013d0: 90000000    	adrp	x0, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000013d4: 911eb000    	add	x0, x0, #0x7ac
1000013d8: 52801241    	mov	w1, #0x92               ; =146
1000013dc: 97fffe1d    	bl	0x100000c50 <_debug.simple_panic.call>

00000001000013e0 <_sigemptyset__thunk>:
1000013e0: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000013e4: 91113210    	add	x16, x16, #0x44c
1000013e8: d61f0200    	br	x16

00000001000013ec <___error__thunk>:
1000013ec: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000013f0: 9111c210    	add	x16, x16, #0x470
1000013f4: d61f0200    	br	x16

00000001000013f8 <_sigaction__thunk>:
1000013f8: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
1000013fc: 91110210    	add	x16, x16, #0x440
100001400: d61f0200    	br	x16

0000000100001404 <_memcpy__thunk>:
100001404: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100001408: 91116210    	add	x16, x16, #0x458
10000140c: d61f0200    	br	x16

0000000100001410 <_pthread_threadid_np__thunk>:
100001410: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100001414: 91125210    	add	x16, x16, #0x494
100001418: d61f0200    	br	x16

000000010000141c <_os_unfair_lock_lock__thunk>:
10000141c: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100001420: 91122210    	add	x16, x16, #0x488
100001424: d61f0200    	br	x16

0000000100001428 <_write__thunk>:
100001428: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
10000142c: 9111f210    	add	x16, x16, #0x47c
100001430: d61f0200    	br	x16

0000000100001434 <_memset__thunk>:
100001434: 90000010    	adrp	x16, 0x100001000 <_output_emitted.main_module.ifi2_event.__koru_handler_impl+0x148>
100001438: 91119210    	add	x16, x16, #0x464
10000143c: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

0000000100001440 <__stubs>:
100001440: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001444: f9400210    	ldr	x16, [x16]
100001448: d61f0200    	br	x16
10000144c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001450: f9400610    	ldr	x16, [x16, #0x8]
100001454: d61f0200    	br	x16
100001458: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
10000145c: f9400a10    	ldr	x16, [x16, #0x10]
100001460: d61f0200    	br	x16
100001464: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001468: f9400e10    	ldr	x16, [x16, #0x18]
10000146c: d61f0200    	br	x16
100001470: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001474: f9401210    	ldr	x16, [x16, #0x20]
100001478: d61f0200    	br	x16
10000147c: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001480: f9401610    	ldr	x16, [x16, #0x28]
100001484: d61f0200    	br	x16
100001488: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
10000148c: f9401a10    	ldr	x16, [x16, #0x30]
100001490: d61f0200    	br	x16
100001494: f0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
100001498: f9401e10    	ldr	x16, [x16, #0x38]
10000149c: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

00000001000014a0 <__stub_helper>:
1000014a0: f0000031    	adrp	x17, 0x100008000 <dyld_stub_binder+0x100008000>
1000014a4: 91018231    	add	x17, x17, #0x60
1000014a8: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
1000014ac: f0000010    	adrp	x16, 0x100004000 <dyld_stub_binder+0x100004000>
1000014b0: f9400210    	ldr	x16, [x16]
1000014b4: d61f0200    	br	x16
1000014b8: 18000050    	ldr	w16, 0x1000014c0 <__stub_helper+0x20>
1000014bc: 17fffff9    	b	0x1000014a0 <__stub_helper>
1000014c0: 00000000    	udf	#0x0
1000014c4: 18000050    	ldr	w16, 0x1000014cc <__stub_helper+0x2c>
1000014c8: 17fffff6    	b	0x1000014a0 <__stub_helper>
1000014cc: 00000000    	udf	#0x0
1000014d0: 18000050    	ldr	w16, 0x1000014d8 <__stub_helper+0x38>
1000014d4: 17fffff3    	b	0x1000014a0 <__stub_helper>
1000014d8: 00000000    	udf	#0x0
1000014dc: 18000050    	ldr	w16, 0x1000014e4 <__stub_helper+0x44>
1000014e0: 17fffff0    	b	0x1000014a0 <__stub_helper>
1000014e4: 00000000    	udf	#0x0
1000014e8: 18000050    	ldr	w16, 0x1000014f0 <__stub_helper+0x50>
1000014ec: 17ffffed    	b	0x1000014a0 <__stub_helper>
1000014f0: 00000000    	udf	#0x0
1000014f4: 18000050    	ldr	w16, 0x1000014fc <__stub_helper+0x5c>
1000014f8: 17ffffea    	b	0x1000014a0 <__stub_helper>
1000014fc: 00000000    	udf	#0x0
100001500: 18000050    	ldr	w16, 0x100001508 <__stub_helper+0x68>
100001504: 17ffffe7    	b	0x1000014a0 <__stub_helper>
100001508: 00000000    	udf	#0x0
10000150c: 18000050    	ldr	w16, 0x100001514 <__stub_helper+0x74>
100001510: 17ffffe4    	b	0x1000014a0 <__stub_helper>
100001514: 00000000    	udf	#0x0

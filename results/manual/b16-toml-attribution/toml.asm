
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
1000006e8: d10103ff    	sub	sp, sp, #0x40
1000006ec: d2800008    	mov	x8, #0x0                ; =0
1000006f0: d10203b3    	sub	x19, x29, #0x80
1000006f4: f8687849    	ldr	x9, [x2, x8, lsl #3]
1000006f8: 91000508    	add	x8, x8, #0x1
1000006fc: b5ffffc9    	cbnz	x9, 0x1000006f4 <_main+0x2c>
100000700: 2a0003e9    	mov	w9, w0
100000704: d00002ca    	adrp	x10, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100000708: 910b614a    	add	x10, x10, #0x2d8
10000070c: a9002541    	stp	x1, x9, [x10]
100000710: d1000508    	sub	x8, x8, #0x1
100000714: a9012142    	stp	x2, x8, [x10, #0x10]
100000718: b0000008    	adrp	x8, 0x100001000 <_main+0x938>
10000071c: 913fa108    	add	x8, x8, #0xfe8
100000720: f9000be8    	str	x8, [sp, #0x10]
100000724: d10203a0    	sub	x0, x29, #0x80
100000728: 94000a88    	bl	0x100003148 <dyld_stub_binder+0x100003148>
10000072c: 3100041f    	cmn	w0, #0x1
100000730: 54000041    	b.ne	0x100000738 <_main+0x70>
100000734: 94000a8e    	bl	0x10000316c <dyld_stub_binder+0x10000316c>
100000738: b9400268    	ldr	w8, [x19]
10000073c: 29037fe8    	stp	w8, wzr, [sp, #0x18]
100000740: 910043e1    	add	x1, sp, #0x10
100000744: 528001a0    	mov	w0, #0xd                ; =13
100000748: d2800002    	mov	x2, #0x0                ; =0
10000074c: 94000a7c    	bl	0x10000313c <dyld_stub_binder+0x10000313c>
100000750: 3100041f    	cmn	w0, #0x1
100000754: 54000041    	b.ne	0x10000075c <_main+0x94>
100000758: 94000a85    	bl	0x10000316c <dyld_stub_binder+0x10000316c>
10000075c: d2800013    	mov	x19, #0x0               ; =0
100000760: 90000079    	adrp	x25, 0x10000c000 <dyld_stub_binder+0x10000c000>
100000764: 91020339    	add	x25, x25, #0x80
100000768: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000076c: 3dc08900    	ldr	q0, [x8, #0x220]
100000770: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000774: 3dc08d01    	ldr	q1, [x8, #0x230]
100000778: 52800589    	mov	w9, #0x2c               ; =44
10000077c: 52800654    	mov	w20, #0x32              ; =50
100000780: 52801f55    	mov	w21, #0xfa              ; =250
100000784: ad000720    	stp	q0, q1, [x25]
100000788: 5283e816    	mov	w22, #0x1f40            ; =8000
10000078c: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000790: 3dc09100    	ldr	q0, [x8, #0x240]
100000794: 5293881b    	mov	w27, #0x9c40            ; =40000
100000798: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000079c: 3dc09501    	ldr	q1, [x8, #0x250]
1000007a0: 52800158    	mov	w24, #0xa               ; =10
1000007a4: ad010720    	stp	q0, q1, [x25, #0x20]
1000007a8: 52800c77    	mov	w23, #0x63              ; =99
1000007ac: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000007b0: 3dc09900    	ldr	q0, [x8, #0x260]
1000007b4: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000007b8: 3dc09d01    	ldr	q1, [x8, #0x270]
1000007bc: 528019ad    	mov	w13, #0xcd              ; =205
1000007c0: ad020720    	stp	q0, q1, [x25, #0x40]
1000007c4: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000007c8: 3dc0a100    	ldr	q0, [x8, #0x280]
1000007cc: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000007d0: 3dc0a501    	ldr	q1, [x8, #0x290]
1000007d4: 52800dcf    	mov	w15, #0x6e              ; =110
1000007d8: ad030720    	stp	q0, q1, [x25, #0x60]
1000007dc: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000007e0: 3dc0a901    	ldr	q1, [x8, #0x2a0]
1000007e4: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000007e8: 3dc0ad02    	ldr	q2, [x8, #0x2b0]
1000007ec: 52800cb0    	mov	w16, #0x65              ; =101
1000007f0: 52938641    	mov	w1, #0x9c32             ; =39986
1000007f4: 52800411    	mov	w17, #0x20              ; =32
1000007f8: ad040b21    	stp	q1, q2, [x25, #0x80]
1000007fc: 528007bc    	mov	w28, #0x3d              ; =61
100000800: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000804: 3dc0b101    	ldr	q1, [x8, #0x2c0]
100000808: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000080c: 3dc0b503    	ldr	q3, [x8, #0x2d0]
100000810: ad050f21    	stp	q1, q3, [x25, #0xa0]
100000814: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000818: 3dc0b901    	ldr	q1, [x8, #0x2e0]
10000081c: ad060b21    	stp	q1, q2, [x25, #0xc0]
100000820: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000824: 3dc0bd01    	ldr	q1, [x8, #0x2f0]
100000828: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000082c: 3dc0c102    	ldr	q2, [x8, #0x300]
100000830: ad070b21    	stp	q1, q2, [x25, #0xe0]
100000834: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000838: 3dc0c501    	ldr	q1, [x8, #0x310]
10000083c: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000840: 3dc0c902    	ldr	q2, [x8, #0x320]
100000844: ad080b21    	stp	q1, q2, [x25, #0x100]
100000848: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000084c: 3dc0cd01    	ldr	q1, [x8, #0x330]
100000850: ad090321    	stp	q1, q0, [x25, #0x120]
100000854: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000858: 3dc0d100    	ldr	q0, [x8, #0x340]
10000085c: f0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100000860: 3dc0d501    	ldr	q1, [x8, #0x350]
100000864: ad0a0720    	stp	q0, q1, [x25, #0x140]
100000868: d00002da    	adrp	x26, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
10000086c: f9014349    	str	x9, [x26, #0x280]
100000870: 52800440    	mov	w0, #0x22               ; =34
100000874: 52800588    	mov	w8, #0x2c               ; =44
100000878: eb080369    	subs	x9, x27, x8
10000087c: 9a8933e9    	csel	x9, xzr, x9, lo
100000880: d346fd0a    	lsr	x10, x8, #6
100000884: f109c55f    	cmp	x10, #0x271
100000888: 5400ba82    	b.hs	0x100001fd8 <_main+0x1910>
10000088c: f8287b38    	str	x24, [x25, x8, lsl #3]
100000890: 9100050a    	add	x10, x8, #0x1
100000894: f901434a    	str	x10, [x26, #0x280]
100000898: f100053f    	cmp	x9, #0x1
10000089c: 5400b9e0    	b.eq	0x100001fd8 <_main+0x1910>
1000008a0: 52800b6b    	mov	w11, #0x5b              ; =91
1000008a4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000008a8: 9100090a    	add	x10, x8, #0x2
1000008ac: f901434a    	str	x10, [x26, #0x280]
1000008b0: f100093f    	cmp	x9, #0x2
1000008b4: 5400b920    	b.eq	0x100001fd8 <_main+0x1910>
1000008b8: 52800e6b    	mov	w11, #0x73              ; =115
1000008bc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000008c0: 91000d0a    	add	x10, x8, #0x3
1000008c4: f901434a    	str	x10, [x26, #0x280]
1000008c8: f1000d3f    	cmp	x9, #0x3
1000008cc: 5400b860    	b.eq	0x100001fd8 <_main+0x1910>
1000008d0: 52800ecb    	mov	w11, #0x76              ; =118
1000008d4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000008d8: 9100110a    	add	x10, x8, #0x4
1000008dc: f901434a    	str	x10, [x26, #0x280]
1000008e0: f100113f    	cmp	x9, #0x4
1000008e4: 5400b7a0    	b.eq	0x100001fd8 <_main+0x1910>
1000008e8: f82a7b37    	str	x23, [x25, x10, lsl #3]
1000008ec: 9100150a    	add	x10, x8, #0x5
1000008f0: f901434a    	str	x10, [x26, #0x280]
1000008f4: f100153f    	cmp	x9, #0x5
1000008f8: 5400b700    	b.eq	0x100001fd8 <_main+0x1910>
1000008fc: 52800be9    	mov	w9, #0x5f               ; =95
100000900: f82a7b29    	str	x9, [x25, x10, lsl #3]
100000904: 9100190a    	add	x10, x8, #0x6
100000908: f901434a    	str	x10, [x26, #0x280]
10000090c: 52938749    	mov	w9, #0x9c3a             ; =39994
100000910: eb09011f    	cmp	x8, x9
100000914: 5400b622    	b.hs	0x100001fd8 <_main+0x1910>
100000918: 12001e69    	and	w9, w19, #0xff
10000091c: 1b0d7d29    	mul	w9, w9, w13
100000920: 530b7d2b    	lsr	w11, w9, #11
100000924: 321c0569    	orr	w9, w11, #0x30
100000928: f82a7b29    	str	x9, [x25, x10, lsl #3]
10000092c: 91001d0c    	add	x12, x8, #0x7
100000930: f901434c    	str	x12, [x26, #0x280]
100000934: 529387ee    	mov	w14, #0x9c3f            ; =39999
100000938: eb0e015f    	cmp	x10, x14
10000093c: 5400b4e0    	b.eq	0x100001fd8 <_main+0x1910>
100000940: 1b18cd6a    	msub	w10, w11, w24, w19
100000944: 321c054a    	orr	w10, w10, #0x30
100000948: 92401d4a    	and	x10, x10, #0xff
10000094c: f82c7b2a    	str	x10, [x25, x12, lsl #3]
100000950: 9100210b    	add	x11, x8, #0x8
100000954: f901434b    	str	x11, [x26, #0x280]
100000958: 5293870c    	mov	w12, #0x9c38            ; =39992
10000095c: eb0c011f    	cmp	x8, x12
100000960: 5400b3c2    	b.hs	0x100001fd8 <_main+0x1910>
100000964: 52800bac    	mov	w12, #0x5d              ; =93
100000968: f82b7b2c    	str	x12, [x25, x11, lsl #3]
10000096c: 9100250c    	add	x12, x8, #0x9
100000970: f901434c    	str	x12, [x26, #0x280]
100000974: 529387ee    	mov	w14, #0x9c3f            ; =39999
100000978: eb0e017f    	cmp	x11, x14
10000097c: 5400b2e0    	b.eq	0x100001fd8 <_main+0x1910>
100000980: f82c7b38    	str	x24, [x25, x12, lsl #3]
100000984: 9100290b    	add	x11, x8, #0xa
100000988: f901434b    	str	x11, [x26, #0x280]
10000098c: 529386cc    	mov	w12, #0x9c36            ; =39990
100000990: eb0c011f    	cmp	x8, x12
100000994: 5400b222    	b.hs	0x100001fd8 <_main+0x1910>
100000998: f82b7b2f    	str	x15, [x25, x11, lsl #3]
10000099c: 91002d0b    	add	x11, x8, #0xb
1000009a0: f901434b    	str	x11, [x26, #0x280]
1000009a4: 529386ac    	mov	w12, #0x9c35            ; =39989
1000009a8: eb0c011f    	cmp	x8, x12
1000009ac: 5400b160    	b.eq	0x100001fd8 <_main+0x1910>
1000009b0: 52800c2c    	mov	w12, #0x61              ; =97
1000009b4: f82b7b2c    	str	x12, [x25, x11, lsl #3]
1000009b8: 9100310b    	add	x11, x8, #0xc
1000009bc: f901434b    	str	x11, [x26, #0x280]
1000009c0: 5293868c    	mov	w12, #0x9c34            ; =39988
1000009c4: eb0c011f    	cmp	x8, x12
1000009c8: 5400b080    	b.eq	0x100001fd8 <_main+0x1910>
1000009cc: 52800dac    	mov	w12, #0x6d              ; =109
1000009d0: f82b7b2c    	str	x12, [x25, x11, lsl #3]
1000009d4: 9100350b    	add	x11, x8, #0xd
1000009d8: f901434b    	str	x11, [x26, #0x280]
1000009dc: 5293866c    	mov	w12, #0x9c33            ; =39987
1000009e0: eb0c011f    	cmp	x8, x12
1000009e4: 5400afa0    	b.eq	0x100001fd8 <_main+0x1910>
1000009e8: f82b7b30    	str	x16, [x25, x11, lsl #3]
1000009ec: 9100390b    	add	x11, x8, #0xe
1000009f0: f901434b    	str	x11, [x26, #0x280]
1000009f4: eb01011f    	cmp	x8, x1
1000009f8: 5400af00    	b.eq	0x100001fd8 <_main+0x1910>
1000009fc: f82b7b31    	str	x17, [x25, x11, lsl #3]
100000a00: 91003d0b    	add	x11, x8, #0xf
100000a04: f901434b    	str	x11, [x26, #0x280]
100000a08: 5293862c    	mov	w12, #0x9c31            ; =39985
100000a0c: eb0c011f    	cmp	x8, x12
100000a10: 5400ae40    	b.eq	0x100001fd8 <_main+0x1910>
100000a14: f82b7b3c    	str	x28, [x25, x11, lsl #3]
100000a18: 9100410b    	add	x11, x8, #0x10
100000a1c: f901434b    	str	x11, [x26, #0x280]
100000a20: 5293860c    	mov	w12, #0x9c30            ; =39984
100000a24: eb0c011f    	cmp	x8, x12
100000a28: 5400ad80    	b.eq	0x100001fd8 <_main+0x1910>
100000a2c: f82b7b31    	str	x17, [x25, x11, lsl #3]
100000a30: 9100450b    	add	x11, x8, #0x11
100000a34: f901434b    	str	x11, [x26, #0x280]
100000a38: 529385ec    	mov	w12, #0x9c2f            ; =39983
100000a3c: eb0c011f    	cmp	x8, x12
100000a40: 5400acc0    	b.eq	0x100001fd8 <_main+0x1910>
100000a44: f82b7b20    	str	x0, [x25, x11, lsl #3]
100000a48: 9100490b    	add	x11, x8, #0x12
100000a4c: f901434b    	str	x11, [x26, #0x280]
100000a50: 529385cc    	mov	w12, #0x9c2e            ; =39982
100000a54: eb0c011f    	cmp	x8, x12
100000a58: 5400ac00    	b.eq	0x100001fd8 <_main+0x1910>
100000a5c: 52800eec    	mov	w12, #0x77              ; =119
100000a60: f82b7b2c    	str	x12, [x25, x11, lsl #3]
100000a64: 91004d0b    	add	x11, x8, #0x13
100000a68: f901434b    	str	x11, [x26, #0x280]
100000a6c: 529385ac    	mov	w12, #0x9c2d            ; =39981
100000a70: eb0c011f    	cmp	x8, x12
100000a74: 5400ab20    	b.eq	0x100001fd8 <_main+0x1910>
100000a78: 52800dec    	mov	w12, #0x6f              ; =111
100000a7c: f82b7b2c    	str	x12, [x25, x11, lsl #3]
100000a80: 9100510b    	add	x11, x8, #0x14
100000a84: f901434b    	str	x11, [x26, #0x280]
100000a88: 5293858c    	mov	w12, #0x9c2c            ; =39980
100000a8c: eb0c011f    	cmp	x8, x12
100000a90: 5400aa40    	b.eq	0x100001fd8 <_main+0x1910>
100000a94: 52800e4c    	mov	w12, #0x72              ; =114
100000a98: f82b7b2c    	str	x12, [x25, x11, lsl #3]
100000a9c: 9100550b    	add	x11, x8, #0x15
100000aa0: f901434b    	str	x11, [x26, #0x280]
100000aa4: 5293856c    	mov	w12, #0x9c2b            ; =39979
100000aa8: eb0c011f    	cmp	x8, x12
100000aac: 5400a960    	b.eq	0x100001fd8 <_main+0x1910>
100000ab0: 52800d6c    	mov	w12, #0x6b              ; =107
100000ab4: f82b7b2c    	str	x12, [x25, x11, lsl #3]
100000ab8: 9100590b    	add	x11, x8, #0x16
100000abc: f901434b    	str	x11, [x26, #0x280]
100000ac0: 5293854c    	mov	w12, #0x9c2a            ; =39978
100000ac4: eb0c011f    	cmp	x8, x12
100000ac8: 5400a880    	b.eq	0x100001fd8 <_main+0x1910>
100000acc: f82b7b30    	str	x16, [x25, x11, lsl #3]
100000ad0: 91005d0b    	add	x11, x8, #0x17
100000ad4: f901434b    	str	x11, [x26, #0x280]
100000ad8: 5293852c    	mov	w12, #0x9c29            ; =39977
100000adc: eb0c011f    	cmp	x8, x12
100000ae0: 5400a7c0    	b.eq	0x100001fd8 <_main+0x1910>
100000ae4: 52800e4c    	mov	w12, #0x72              ; =114
100000ae8: f82b7b2c    	str	x12, [x25, x11, lsl #3]
100000aec: 9100610b    	add	x11, x8, #0x18
100000af0: f901434b    	str	x11, [x26, #0x280]
100000af4: 5293850c    	mov	w12, #0x9c28            ; =39976
100000af8: eb0c011f    	cmp	x8, x12
100000afc: 5400a6e0    	b.eq	0x100001fd8 <_main+0x1910>
100000b00: 528005ac    	mov	w12, #0x2d              ; =45
100000b04: f82b7b2c    	str	x12, [x25, x11, lsl #3]
100000b08: 9100650b    	add	x11, x8, #0x19
100000b0c: f901434b    	str	x11, [x26, #0x280]
100000b10: 529384ec    	mov	w12, #0x9c27            ; =39975
100000b14: eb0c011f    	cmp	x8, x12
100000b18: 5400a602    	b.hs	0x100001fd8 <_main+0x1910>
100000b1c: f82b7b29    	str	x9, [x25, x11, lsl #3]
100000b20: 91006909    	add	x9, x8, #0x1a
100000b24: f9014349    	str	x9, [x26, #0x280]
100000b28: 529387ec    	mov	w12, #0x9c3f            ; =39999
100000b2c: eb0c017f    	cmp	x11, x12
100000b30: 5400a540    	b.eq	0x100001fd8 <_main+0x1910>
100000b34: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000b38: 91006d09    	add	x9, x8, #0x1b
100000b3c: f9014349    	str	x9, [x26, #0x280]
100000b40: 529384aa    	mov	w10, #0x9c25            ; =39973
100000b44: eb0a011f    	cmp	x8, x10
100000b48: 5400a482    	b.hs	0x100001fd8 <_main+0x1910>
100000b4c: 52800b8a    	mov	w10, #0x5c              ; =92
100000b50: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000b54: 91007109    	add	x9, x8, #0x1c
100000b58: f9014349    	str	x9, [x26, #0x280]
100000b5c: 5293848a    	mov	w10, #0x9c24            ; =39972
100000b60: eb0a011f    	cmp	x8, x10
100000b64: 5400a3a0    	b.eq	0x100001fd8 <_main+0x1910>
100000b68: 52800e8a    	mov	w10, #0x74              ; =116
100000b6c: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000b70: 91007509    	add	x9, x8, #0x1d
100000b74: f9014349    	str	x9, [x26, #0x280]
100000b78: 5293846a    	mov	w10, #0x9c23            ; =39971
100000b7c: eb0a011f    	cmp	x8, x10
100000b80: 5400a2c0    	b.eq	0x100001fd8 <_main+0x1910>
100000b84: 52800e0a    	mov	w10, #0x70              ; =112
100000b88: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000b8c: 91007909    	add	x9, x8, #0x1e
100000b90: f9014349    	str	x9, [x26, #0x280]
100000b94: 5293844a    	mov	w10, #0x9c22            ; =39970
100000b98: eb0a011f    	cmp	x8, x10
100000b9c: 5400a1e0    	b.eq	0x100001fd8 <_main+0x1910>
100000ba0: 52800e4a    	mov	w10, #0x72              ; =114
100000ba4: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000ba8: 91007d09    	add	x9, x8, #0x1f
100000bac: f9014349    	str	x9, [x26, #0x280]
100000bb0: 5293842a    	mov	w10, #0x9c21            ; =39969
100000bb4: eb0a011f    	cmp	x8, x10
100000bb8: 5400a100    	b.eq	0x100001fd8 <_main+0x1910>
100000bbc: 52800dea    	mov	w10, #0x6f              ; =111
100000bc0: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000bc4: 91008109    	add	x9, x8, #0x20
100000bc8: f9014349    	str	x9, [x26, #0x280]
100000bcc: 5293840a    	mov	w10, #0x9c20            ; =39968
100000bd0: eb0a011f    	cmp	x8, x10
100000bd4: 5400a020    	b.eq	0x100001fd8 <_main+0x1910>
100000bd8: 52800c8a    	mov	w10, #0x64              ; =100
100000bdc: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000be0: 91008509    	add	x9, x8, #0x21
100000be4: f9014349    	str	x9, [x26, #0x280]
100000be8: 529383ea    	mov	w10, #0x9c1f            ; =39967
100000bec: eb0a011f    	cmp	x8, x10
100000bf0: 54009f40    	b.eq	0x100001fd8 <_main+0x1910>
100000bf4: 52800b8a    	mov	w10, #0x5c              ; =92
100000bf8: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000bfc: 91008909    	add	x9, x8, #0x22
100000c00: f9014349    	str	x9, [x26, #0x280]
100000c04: 529383ca    	mov	w10, #0x9c1e            ; =39966
100000c08: eb0a011f    	cmp	x8, x10
100000c0c: 54009e60    	b.eq	0x100001fd8 <_main+0x1910>
100000c10: f8297b2f    	str	x15, [x25, x9, lsl #3]
100000c14: 91008d09    	add	x9, x8, #0x23
100000c18: f9014349    	str	x9, [x26, #0x280]
100000c1c: 529383aa    	mov	w10, #0x9c1d            ; =39965
100000c20: eb0a011f    	cmp	x8, x10
100000c24: 54009da0    	b.eq	0x100001fd8 <_main+0x1910>
100000c28: 52800b8a    	mov	w10, #0x5c              ; =92
100000c2c: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000c30: 91009109    	add	x9, x8, #0x24
100000c34: f9014349    	str	x9, [x26, #0x280]
100000c38: 5293838a    	mov	w10, #0x9c1c            ; =39964
100000c3c: eb0a011f    	cmp	x8, x10
100000c40: 54009cc0    	b.eq	0x100001fd8 <_main+0x1910>
100000c44: f8297b20    	str	x0, [x25, x9, lsl #3]
100000c48: 91009509    	add	x9, x8, #0x25
100000c4c: f9014349    	str	x9, [x26, #0x280]
100000c50: 5293836a    	mov	w10, #0x9c1b            ; =39963
100000c54: eb0a011f    	cmp	x8, x10
100000c58: 54009c00    	b.eq	0x100001fd8 <_main+0x1910>
100000c5c: 52800eca    	mov	w10, #0x76              ; =118
100000c60: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000c64: 91009908    	add	x8, x8, #0x26
100000c68: f9014348    	str	x8, [x26, #0x280]
100000c6c: 12001e68    	and	w8, w19, #0xff
100000c70: 1b0d7d08    	mul	w8, w8, w13
100000c74: 530a7d08    	lsr	w8, w8, #10
100000c78: 0b080908    	add	w8, w8, w8, lsl #2
100000c7c: 4b080268    	sub	w8, w19, w8
100000c80: 92401d00    	and	x0, x8, #0xff
100000c84: f90007e0    	str	x0, [sp, #0x8]
100000c88: 940005c3    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100000c8c: 5280044c    	mov	w12, #0x22              ; =34
100000c90: 5280040e    	mov	w14, #0x20              ; =32
100000c94: 52800cad    	mov	w13, #0x65              ; =101
100000c98: 52800dcb    	mov	w11, #0x6e              ; =110
100000c9c: f9414348    	ldr	x8, [x26, #0x280]
100000ca0: eb080369    	subs	x9, x27, x8
100000ca4: 9a8933e9    	csel	x9, xzr, x9, lo
100000ca8: d346fd0a    	lsr	x10, x8, #6
100000cac: f109c55f    	cmp	x10, #0x271
100000cb0: 54009942    	b.hs	0x100001fd8 <_main+0x1910>
100000cb4: 52800b8a    	mov	w10, #0x5c              ; =92
100000cb8: f8287b2a    	str	x10, [x25, x8, lsl #3]
100000cbc: 9100050a    	add	x10, x8, #0x1
100000cc0: f901434a    	str	x10, [x26, #0x280]
100000cc4: f100053f    	cmp	x9, #0x1
100000cc8: 54009880    	b.eq	0x100001fd8 <_main+0x1910>
100000ccc: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000cd0: 9100090a    	add	x10, x8, #0x2
100000cd4: f901434a    	str	x10, [x26, #0x280]
100000cd8: f100093f    	cmp	x9, #0x2
100000cdc: 540097e0    	b.eq	0x100001fd8 <_main+0x1910>
100000ce0: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000ce4: 91000d0a    	add	x10, x8, #0x3
100000ce8: f901434a    	str	x10, [x26, #0x280]
100000cec: f1000d3f    	cmp	x9, #0x3
100000cf0: 54009740    	b.eq	0x100001fd8 <_main+0x1910>
100000cf4: f82a7b2e    	str	x14, [x25, x10, lsl #3]
100000cf8: 9100110a    	add	x10, x8, #0x4
100000cfc: f901434a    	str	x10, [x26, #0x280]
100000d00: f100113f    	cmp	x9, #0x4
100000d04: 540096a0    	b.eq	0x100001fd8 <_main+0x1910>
100000d08: 5280046c    	mov	w12, #0x23              ; =35
100000d0c: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000d10: 9100150a    	add	x10, x8, #0x5
100000d14: f901434a    	str	x10, [x26, #0x280]
100000d18: f100153f    	cmp	x9, #0x5
100000d1c: 540095e0    	b.eq	0x100001fd8 <_main+0x1910>
100000d20: f82a7b2e    	str	x14, [x25, x10, lsl #3]
100000d24: 9100190a    	add	x10, x8, #0x6
100000d28: f901434a    	str	x10, [x26, #0x280]
100000d2c: f100193f    	cmp	x9, #0x6
100000d30: 54009540    	b.eq	0x100001fd8 <_main+0x1910>
100000d34: 52800d2c    	mov	w12, #0x69              ; =105
100000d38: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000d3c: 91001d0a    	add	x10, x8, #0x7
100000d40: f901434a    	str	x10, [x26, #0x280]
100000d44: f1001d3f    	cmp	x9, #0x7
100000d48: 54009480    	b.eq	0x100001fd8 <_main+0x1910>
100000d4c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000d50: 9100210a    	add	x10, x8, #0x8
100000d54: f901434a    	str	x10, [x26, #0x280]
100000d58: f100213f    	cmp	x9, #0x8
100000d5c: 540093e0    	b.eq	0x100001fd8 <_main+0x1910>
100000d60: 52800d8c    	mov	w12, #0x6c              ; =108
100000d64: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000d68: 9100250a    	add	x10, x8, #0x9
100000d6c: f901434a    	str	x10, [x26, #0x280]
100000d70: f100253f    	cmp	x9, #0x9
100000d74: 54009320    	b.eq	0x100001fd8 <_main+0x1910>
100000d78: 52800d2c    	mov	w12, #0x69              ; =105
100000d7c: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000d80: 9100290a    	add	x10, x8, #0xa
100000d84: f901434a    	str	x10, [x26, #0x280]
100000d88: f100293f    	cmp	x9, #0xa
100000d8c: 54009260    	b.eq	0x100001fd8 <_main+0x1910>
100000d90: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000d94: 91002d0a    	add	x10, x8, #0xb
100000d98: f901434a    	str	x10, [x26, #0x280]
100000d9c: f1002d3f    	cmp	x9, #0xb
100000da0: 540091c0    	b.eq	0x100001fd8 <_main+0x1910>
100000da4: f82a7b2d    	str	x13, [x25, x10, lsl #3]
100000da8: 9100310a    	add	x10, x8, #0xc
100000dac: f901434a    	str	x10, [x26, #0x280]
100000db0: f100313f    	cmp	x9, #0xc
100000db4: 54009120    	b.eq	0x100001fd8 <_main+0x1910>
100000db8: f82a7b2e    	str	x14, [x25, x10, lsl #3]
100000dbc: 9100350a    	add	x10, x8, #0xd
100000dc0: f901434a    	str	x10, [x26, #0x280]
100000dc4: f100353f    	cmp	x9, #0xd
100000dc8: 54009080    	b.eq	0x100001fd8 <_main+0x1910>
100000dcc: f82a7b37    	str	x23, [x25, x10, lsl #3]
100000dd0: 9100390a    	add	x10, x8, #0xe
100000dd4: f901434a    	str	x10, [x26, #0x280]
100000dd8: f100393f    	cmp	x9, #0xe
100000ddc: 54008fe0    	b.eq	0x100001fd8 <_main+0x1910>
100000de0: 52800dec    	mov	w12, #0x6f              ; =111
100000de4: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000de8: 91003d0a    	add	x10, x8, #0xf
100000dec: f901434a    	str	x10, [x26, #0x280]
100000df0: f1003d3f    	cmp	x9, #0xf
100000df4: 54008f20    	b.eq	0x100001fd8 <_main+0x1910>
100000df8: 52800dac    	mov	w12, #0x6d              ; =109
100000dfc: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000e00: 9100410a    	add	x10, x8, #0x10
100000e04: f901434a    	str	x10, [x26, #0x280]
100000e08: f100413f    	cmp	x9, #0x10
100000e0c: 54008e60    	b.eq	0x100001fd8 <_main+0x1910>
100000e10: 52800dac    	mov	w12, #0x6d              ; =109
100000e14: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100000e18: 9100450a    	add	x10, x8, #0x11
100000e1c: f901434a    	str	x10, [x26, #0x280]
100000e20: f100453f    	cmp	x9, #0x11
100000e24: 54008da0    	b.eq	0x100001fd8 <_main+0x1910>
100000e28: f82a7b2d    	str	x13, [x25, x10, lsl #3]
100000e2c: 9100490a    	add	x10, x8, #0x12
100000e30: f901434a    	str	x10, [x26, #0x280]
100000e34: f100493f    	cmp	x9, #0x12
100000e38: 54008d00    	b.eq	0x100001fd8 <_main+0x1910>
100000e3c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000e40: 91004d0a    	add	x10, x8, #0x13
100000e44: f901434a    	str	x10, [x26, #0x280]
100000e48: f1004d3f    	cmp	x9, #0x13
100000e4c: 54008c60    	b.eq	0x100001fd8 <_main+0x1910>
100000e50: 52800e8b    	mov	w11, #0x74              ; =116
100000e54: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000e58: 9100510a    	add	x10, x8, #0x14
100000e5c: f901434a    	str	x10, [x26, #0x280]
100000e60: f100513f    	cmp	x9, #0x14
100000e64: 54008ba0    	b.eq	0x100001fd8 <_main+0x1910>
100000e68: f82a7b38    	str	x24, [x25, x10, lsl #3]
100000e6c: 9100550a    	add	x10, x8, #0x15
100000e70: f901434a    	str	x10, [x26, #0x280]
100000e74: eb0a0369    	subs	x9, x27, x10
100000e78: 9a8933e9    	csel	x9, xzr, x9, lo
100000e7c: 5293856b    	mov	w11, #0x9c2b            ; =39979
100000e80: eb0b011f    	cmp	x8, x11
100000e84: 54008aa2    	b.hs	0x100001fd8 <_main+0x1910>
100000e88: 52800e0b    	mov	w11, #0x70              ; =112
100000e8c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000e90: 9100590a    	add	x10, x8, #0x16
100000e94: f901434a    	str	x10, [x26, #0x280]
100000e98: f100053f    	cmp	x9, #0x1
100000e9c: 540089e0    	b.eq	0x100001fd8 <_main+0x1910>
100000ea0: 52800deb    	mov	w11, #0x6f              ; =111
100000ea4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000ea8: 91005d0a    	add	x10, x8, #0x17
100000eac: f901434a    	str	x10, [x26, #0x280]
100000eb0: f100093f    	cmp	x9, #0x2
100000eb4: 54008920    	b.eq	0x100001fd8 <_main+0x1910>
100000eb8: 52800e4b    	mov	w11, #0x72              ; =114
100000ebc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000ec0: 9100610a    	add	x10, x8, #0x18
100000ec4: f901434a    	str	x10, [x26, #0x280]
100000ec8: f1000d3f    	cmp	x9, #0x3
100000ecc: 54008860    	b.eq	0x100001fd8 <_main+0x1910>
100000ed0: 52800e8b    	mov	w11, #0x74              ; =116
100000ed4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100000ed8: 9100650a    	add	x10, x8, #0x19
100000edc: f901434a    	str	x10, [x26, #0x280]
100000ee0: f100113f    	cmp	x9, #0x4
100000ee4: 540087a0    	b.eq	0x100001fd8 <_main+0x1910>
100000ee8: f82a7b2e    	str	x14, [x25, x10, lsl #3]
100000eec: 9100690a    	add	x10, x8, #0x1a
100000ef0: f901434a    	str	x10, [x26, #0x280]
100000ef4: f100153f    	cmp	x9, #0x5
100000ef8: 54008700    	b.eq	0x100001fd8 <_main+0x1910>
100000efc: f82a7b3c    	str	x28, [x25, x10, lsl #3]
100000f00: 91006d0a    	add	x10, x8, #0x1b
100000f04: f901434a    	str	x10, [x26, #0x280]
100000f08: f100193f    	cmp	x9, #0x6
100000f0c: 54008660    	b.eq	0x100001fd8 <_main+0x1910>
100000f10: f82a7b2e    	str	x14, [x25, x10, lsl #3]
100000f14: 91007108    	add	x8, x8, #0x1c
100000f18: f9014348    	str	x8, [x26, #0x280]
100000f1c: aa1603e0    	mov	x0, x22
100000f20: 9400051d    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100000f24: f9414348    	ldr	x8, [x26, #0x280]
100000f28: d346fd09    	lsr	x9, x8, #6
100000f2c: f109c53f    	cmp	x9, #0x271
100000f30: 54008542    	b.hs	0x100001fd8 <_main+0x1910>
100000f34: f8287b38    	str	x24, [x25, x8, lsl #3]
100000f38: 91000509    	add	x9, x8, #0x1
100000f3c: f9014349    	str	x9, [x26, #0x280]
100000f40: 529387ea    	mov	w10, #0x9c3f            ; =39999
100000f44: eb0a011f    	cmp	x8, x10
100000f48: 52800dcb    	mov	w11, #0x6e              ; =110
100000f4c: 5280040c    	mov	w12, #0x20              ; =32
100000f50: 54008440    	b.eq	0x100001fd8 <_main+0x1910>
100000f54: 52800daa    	mov	w10, #0x6d              ; =109
100000f58: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000f5c: 91000909    	add	x9, x8, #0x2
100000f60: f9014349    	str	x9, [x26, #0x280]
100000f64: 529387ca    	mov	w10, #0x9c3e            ; =39998
100000f68: eb0a011f    	cmp	x8, x10
100000f6c: 54008360    	b.eq	0x100001fd8 <_main+0x1910>
100000f70: 52800c2a    	mov	w10, #0x61              ; =97
100000f74: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000f78: 91000d09    	add	x9, x8, #0x3
100000f7c: f9014349    	str	x9, [x26, #0x280]
100000f80: 529387aa    	mov	w10, #0x9c3d            ; =39997
100000f84: eb0a011f    	cmp	x8, x10
100000f88: 54008280    	b.eq	0x100001fd8 <_main+0x1910>
100000f8c: 52800f0a    	mov	w10, #0x78              ; =120
100000f90: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000f94: 91001109    	add	x9, x8, #0x4
100000f98: f9014349    	str	x9, [x26, #0x280]
100000f9c: 5293878a    	mov	w10, #0x9c3c            ; =39996
100000fa0: eb0a011f    	cmp	x8, x10
100000fa4: 540081a0    	b.eq	0x100001fd8 <_main+0x1910>
100000fa8: 52800bea    	mov	w10, #0x5f              ; =95
100000fac: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000fb0: 91001509    	add	x9, x8, #0x5
100000fb4: f9014349    	str	x9, [x26, #0x280]
100000fb8: 5293876a    	mov	w10, #0x9c3b            ; =39995
100000fbc: eb0a011f    	cmp	x8, x10
100000fc0: 540080c0    	b.eq	0x100001fd8 <_main+0x1910>
100000fc4: f8297b37    	str	x23, [x25, x9, lsl #3]
100000fc8: 91001909    	add	x9, x8, #0x6
100000fcc: f9014349    	str	x9, [x26, #0x280]
100000fd0: 5293874a    	mov	w10, #0x9c3a            ; =39994
100000fd4: eb0a011f    	cmp	x8, x10
100000fd8: 54008000    	b.eq	0x100001fd8 <_main+0x1910>
100000fdc: 52800dea    	mov	w10, #0x6f              ; =111
100000fe0: f8297b2a    	str	x10, [x25, x9, lsl #3]
100000fe4: 91001d09    	add	x9, x8, #0x7
100000fe8: f9014349    	str	x9, [x26, #0x280]
100000fec: 5293872a    	mov	w10, #0x9c39            ; =39993
100000ff0: eb0a011f    	cmp	x8, x10
100000ff4: 54007f20    	b.eq	0x100001fd8 <_main+0x1910>
100000ff8: f8297b2b    	str	x11, [x25, x9, lsl #3]
100000ffc: 91002109    	add	x9, x8, #0x8
100001000: f9014349    	str	x9, [x26, #0x280]
100001004: 5293870a    	mov	w10, #0x9c38            ; =39992
100001008: eb0a011f    	cmp	x8, x10
10000100c: 54007e60    	b.eq	0x100001fd8 <_main+0x1910>
100001010: f8297b2b    	str	x11, [x25, x9, lsl #3]
100001014: 91002509    	add	x9, x8, #0x9
100001018: f9014349    	str	x9, [x26, #0x280]
10000101c: 529386ea    	mov	w10, #0x9c37            ; =39991
100001020: eb0a011f    	cmp	x8, x10
100001024: 54007da0    	b.eq	0x100001fd8 <_main+0x1910>
100001028: f8297b2c    	str	x12, [x25, x9, lsl #3]
10000102c: 91002909    	add	x9, x8, #0xa
100001030: f9014349    	str	x9, [x26, #0x280]
100001034: 529386ca    	mov	w10, #0x9c36            ; =39990
100001038: eb0a011f    	cmp	x8, x10
10000103c: 54007ce0    	b.eq	0x100001fd8 <_main+0x1910>
100001040: f8297b3c    	str	x28, [x25, x9, lsl #3]
100001044: 91002d09    	add	x9, x8, #0xb
100001048: f9014349    	str	x9, [x26, #0x280]
10000104c: 529386aa    	mov	w10, #0x9c35            ; =39989
100001050: eb0a011f    	cmp	x8, x10
100001054: 54007c20    	b.eq	0x100001fd8 <_main+0x1910>
100001058: 52800157    	mov	w23, #0xa               ; =10
10000105c: 52938818    	mov	w24, #0x9c40            ; =40000
100001060: f8297b2c    	str	x12, [x25, x9, lsl #3]
100001064: 91003108    	add	x8, x8, #0xc
100001068: f9014348    	str	x8, [x26, #0x280]
10000106c: 12001e68    	and	w8, w19, #0xff
100001070: 528004a9    	mov	w9, #0x25               ; =37
100001074: 1b097d08    	mul	w8, w8, w9
100001078: 53087d08    	lsr	w8, w8, #8
10000107c: 4b080269    	sub	w9, w19, w8
100001080: 121f1929    	and	w9, w9, #0xfe
100001084: 0b490508    	add	w8, w8, w9, lsr #1
100001088: 53027d08    	lsr	w8, w8, #2
10000108c: 4b080d08    	sub	w8, w8, w8, lsl #3
100001090: 0b080268    	add	w8, w19, w8
100001094: 92401d1b    	and	x27, x8, #0xff
100001098: 52803e88    	mov	w8, #0x1f4              ; =500
10000109c: 9ba87f68    	umull	x8, w27, w8
1000010a0: 910fa100    	add	x0, x8, #0x3e8
1000010a4: 940004bc    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
1000010a8: f9414348    	ldr	x8, [x26, #0x280]
1000010ac: d346fd09    	lsr	x9, x8, #6
1000010b0: f109c53f    	cmp	x9, #0x271
1000010b4: 54007922    	b.hs	0x100001fd8 <_main+0x1910>
1000010b8: 52800be9    	mov	w9, #0x5f               ; =95
1000010bc: f8287b29    	str	x9, [x25, x8, lsl #3]
1000010c0: 91000508    	add	x8, x8, #0x1
1000010c4: f9014348    	str	x8, [x26, #0x280]
1000010c8: 91019260    	add	x0, x19, #0x64
1000010cc: 940004b2    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
1000010d0: f9414349    	ldr	x9, [x26, #0x280]
1000010d4: d346fd28    	lsr	x8, x9, #6
1000010d8: f109c51f    	cmp	x8, #0x271
1000010dc: 540077e2    	b.hs	0x100001fd8 <_main+0x1910>
1000010e0: f8297b37    	str	x23, [x25, x9, lsl #3]
1000010e4: 91000528    	add	x8, x9, #0x1
1000010e8: f9014348    	str	x8, [x26, #0x280]
1000010ec: 52800dcb    	mov	w11, #0x6e              ; =110
1000010f0: 52800cac    	mov	w12, #0x65              ; =101
1000010f4: 5280040d    	mov	w13, #0x20              ; =32
1000010f8: 5293864f    	mov	w15, #0x9c32            ; =39986
1000010fc: 529387ea    	mov	w10, #0x9c3f            ; =39999
100001100: eb0a013f    	cmp	x9, x10
100001104: 37000bd3    	tbnz	w19, #0x0, 0x10000127c <_main+0xbb4>
100001108: 54007680    	b.eq	0x100001fd8 <_main+0x1910>
10000110c: f8287b2c    	str	x12, [x25, x8, lsl #3]
100001110: 9100092a    	add	x10, x9, #0x2
100001114: f901434a    	str	x10, [x26, #0x280]
100001118: 529387ce    	mov	w14, #0x9c3e            ; =39998
10000111c: eb0e013f    	cmp	x9, x14
100001120: 540075c0    	b.eq	0x100001fd8 <_main+0x1910>
100001124: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001128: 91000d2a    	add	x10, x9, #0x3
10000112c: f901434a    	str	x10, [x26, #0x280]
100001130: 529387ab    	mov	w11, #0x9c3d            ; =39997
100001134: eb0b013f    	cmp	x9, x11
100001138: 54007500    	b.eq	0x100001fd8 <_main+0x1910>
10000113c: 52800c2b    	mov	w11, #0x61              ; =97
100001140: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001144: 9100112a    	add	x10, x9, #0x4
100001148: f901434a    	str	x10, [x26, #0x280]
10000114c: 5293878b    	mov	w11, #0x9c3c            ; =39996
100001150: eb0b013f    	cmp	x9, x11
100001154: 54007420    	b.eq	0x100001fd8 <_main+0x1910>
100001158: 52800c4b    	mov	w11, #0x62              ; =98
10000115c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001160: 9100152a    	add	x10, x9, #0x5
100001164: f901434a    	str	x10, [x26, #0x280]
100001168: 5293876b    	mov	w11, #0x9c3b            ; =39995
10000116c: eb0b013f    	cmp	x9, x11
100001170: 54007340    	b.eq	0x100001fd8 <_main+0x1910>
100001174: 52800d8b    	mov	w11, #0x6c              ; =108
100001178: f82a7b2b    	str	x11, [x25, x10, lsl #3]
10000117c: 9100192a    	add	x10, x9, #0x6
100001180: f901434a    	str	x10, [x26, #0x280]
100001184: 5293874b    	mov	w11, #0x9c3a            ; =39994
100001188: eb0b013f    	cmp	x9, x11
10000118c: 54007260    	b.eq	0x100001fd8 <_main+0x1910>
100001190: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100001194: 91001d2a    	add	x10, x9, #0x7
100001198: f901434a    	str	x10, [x26, #0x280]
10000119c: 5293872b    	mov	w11, #0x9c39            ; =39993
1000011a0: eb0b013f    	cmp	x9, x11
1000011a4: 540071a0    	b.eq	0x100001fd8 <_main+0x1910>
1000011a8: 52800c8b    	mov	w11, #0x64              ; =100
1000011ac: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000011b0: 9100212a    	add	x10, x9, #0x8
1000011b4: f901434a    	str	x10, [x26, #0x280]
1000011b8: 5293870b    	mov	w11, #0x9c38            ; =39992
1000011bc: eb0b013f    	cmp	x9, x11
1000011c0: 540070c0    	b.eq	0x100001fd8 <_main+0x1910>
1000011c4: f82a7b2d    	str	x13, [x25, x10, lsl #3]
1000011c8: 9100252a    	add	x10, x9, #0x9
1000011cc: f901434a    	str	x10, [x26, #0x280]
1000011d0: 529386eb    	mov	w11, #0x9c37            ; =39991
1000011d4: eb0b013f    	cmp	x9, x11
1000011d8: 54007000    	b.eq	0x100001fd8 <_main+0x1910>
1000011dc: f82a7b3c    	str	x28, [x25, x10, lsl #3]
1000011e0: 9100292a    	add	x10, x9, #0xa
1000011e4: f901434a    	str	x10, [x26, #0x280]
1000011e8: 529386cb    	mov	w11, #0x9c36            ; =39990
1000011ec: eb0b013f    	cmp	x9, x11
1000011f0: 54006f40    	b.eq	0x100001fd8 <_main+0x1910>
1000011f4: f82a7b2d    	str	x13, [x25, x10, lsl #3]
1000011f8: 91002d2a    	add	x10, x9, #0xb
1000011fc: f901434a    	str	x10, [x26, #0x280]
100001200: 529386ab    	mov	w11, #0x9c35            ; =39989
100001204: eb0b013f    	cmp	x9, x11
100001208: 54006e80    	b.eq	0x100001fd8 <_main+0x1910>
10000120c: 52800e8b    	mov	w11, #0x74              ; =116
100001210: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001214: 9100312a    	add	x10, x9, #0xc
100001218: f901434a    	str	x10, [x26, #0x280]
10000121c: 5293868b    	mov	w11, #0x9c34            ; =39988
100001220: eb0b013f    	cmp	x9, x11
100001224: 54006da0    	b.eq	0x100001fd8 <_main+0x1910>
100001228: 52800e4b    	mov	w11, #0x72              ; =114
10000122c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001230: 9100352a    	add	x10, x9, #0xd
100001234: f901434a    	str	x10, [x26, #0x280]
100001238: 5293866b    	mov	w11, #0x9c33            ; =39987
10000123c: eb0b013f    	cmp	x9, x11
100001240: 54006cc0    	b.eq	0x100001fd8 <_main+0x1910>
100001244: 52800eab    	mov	w11, #0x75              ; =117
100001248: f82a7b2b    	str	x11, [x25, x10, lsl #3]
10000124c: 9100392a    	add	x10, x9, #0xe
100001250: f901434a    	str	x10, [x26, #0x280]
100001254: eb0f013f    	cmp	x9, x15
100001258: 54006c00    	b.eq	0x100001fd8 <_main+0x1910>
10000125c: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100001260: 91003d2a    	add	x10, x9, #0xf
100001264: f901434a    	str	x10, [x26, #0x280]
100001268: 5293862b    	mov	w11, #0x9c31            ; =39985
10000126c: eb0b013f    	cmp	x9, x11
100001270: 54006b40    	b.eq	0x100001fd8 <_main+0x1910>
100001274: 528001e9    	mov	w9, #0xf                ; =15
100001278: 14000064    	b	0x100001408 <_main+0xd40>
10000127c: 54006ae0    	b.eq	0x100001fd8 <_main+0x1910>
100001280: f8287b2c    	str	x12, [x25, x8, lsl #3]
100001284: 9100092a    	add	x10, x9, #0x2
100001288: f901434a    	str	x10, [x26, #0x280]
10000128c: 529387ce    	mov	w14, #0x9c3e            ; =39998
100001290: eb0e013f    	cmp	x9, x14
100001294: 54006a20    	b.eq	0x100001fd8 <_main+0x1910>
100001298: f82a7b2b    	str	x11, [x25, x10, lsl #3]
10000129c: 91000d2a    	add	x10, x9, #0x3
1000012a0: f901434a    	str	x10, [x26, #0x280]
1000012a4: 529387ab    	mov	w11, #0x9c3d            ; =39997
1000012a8: eb0b013f    	cmp	x9, x11
1000012ac: 54006960    	b.eq	0x100001fd8 <_main+0x1910>
1000012b0: 52800c2b    	mov	w11, #0x61              ; =97
1000012b4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000012b8: 9100112a    	add	x10, x9, #0x4
1000012bc: f901434a    	str	x10, [x26, #0x280]
1000012c0: 5293878b    	mov	w11, #0x9c3c            ; =39996
1000012c4: eb0b013f    	cmp	x9, x11
1000012c8: 54006880    	b.eq	0x100001fd8 <_main+0x1910>
1000012cc: 52800c4b    	mov	w11, #0x62              ; =98
1000012d0: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000012d4: 9100152a    	add	x10, x9, #0x5
1000012d8: f901434a    	str	x10, [x26, #0x280]
1000012dc: 5293876b    	mov	w11, #0x9c3b            ; =39995
1000012e0: eb0b013f    	cmp	x9, x11
1000012e4: 540067a0    	b.eq	0x100001fd8 <_main+0x1910>
1000012e8: 52800d8b    	mov	w11, #0x6c              ; =108
1000012ec: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000012f0: 9100192a    	add	x10, x9, #0x6
1000012f4: f901434a    	str	x10, [x26, #0x280]
1000012f8: 5293874b    	mov	w11, #0x9c3a            ; =39994
1000012fc: eb0b013f    	cmp	x9, x11
100001300: 540066c0    	b.eq	0x100001fd8 <_main+0x1910>
100001304: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100001308: 91001d2a    	add	x10, x9, #0x7
10000130c: f901434a    	str	x10, [x26, #0x280]
100001310: 5293872b    	mov	w11, #0x9c39            ; =39993
100001314: eb0b013f    	cmp	x9, x11
100001318: 54006600    	b.eq	0x100001fd8 <_main+0x1910>
10000131c: 52800c8b    	mov	w11, #0x64              ; =100
100001320: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001324: 9100212a    	add	x10, x9, #0x8
100001328: f901434a    	str	x10, [x26, #0x280]
10000132c: 5293870b    	mov	w11, #0x9c38            ; =39992
100001330: eb0b013f    	cmp	x9, x11
100001334: 54006520    	b.eq	0x100001fd8 <_main+0x1910>
100001338: f82a7b2d    	str	x13, [x25, x10, lsl #3]
10000133c: 9100252a    	add	x10, x9, #0x9
100001340: f901434a    	str	x10, [x26, #0x280]
100001344: 529386eb    	mov	w11, #0x9c37            ; =39991
100001348: eb0b013f    	cmp	x9, x11
10000134c: 54006460    	b.eq	0x100001fd8 <_main+0x1910>
100001350: f82a7b3c    	str	x28, [x25, x10, lsl #3]
100001354: 9100292a    	add	x10, x9, #0xa
100001358: f901434a    	str	x10, [x26, #0x280]
10000135c: 529386cb    	mov	w11, #0x9c36            ; =39990
100001360: eb0b013f    	cmp	x9, x11
100001364: 540063a0    	b.eq	0x100001fd8 <_main+0x1910>
100001368: f82a7b2d    	str	x13, [x25, x10, lsl #3]
10000136c: 91002d2a    	add	x10, x9, #0xb
100001370: f901434a    	str	x10, [x26, #0x280]
100001374: 529386ab    	mov	w11, #0x9c35            ; =39989
100001378: eb0b013f    	cmp	x9, x11
10000137c: 540062e0    	b.eq	0x100001fd8 <_main+0x1910>
100001380: 52800ccb    	mov	w11, #0x66              ; =102
100001384: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001388: 9100312a    	add	x10, x9, #0xc
10000138c: f901434a    	str	x10, [x26, #0x280]
100001390: 5293868b    	mov	w11, #0x9c34            ; =39988
100001394: eb0b013f    	cmp	x9, x11
100001398: 54006200    	b.eq	0x100001fd8 <_main+0x1910>
10000139c: 52800c2b    	mov	w11, #0x61              ; =97
1000013a0: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000013a4: 9100352a    	add	x10, x9, #0xd
1000013a8: f901434a    	str	x10, [x26, #0x280]
1000013ac: 5293866b    	mov	w11, #0x9c33            ; =39987
1000013b0: eb0b013f    	cmp	x9, x11
1000013b4: 54006120    	b.eq	0x100001fd8 <_main+0x1910>
1000013b8: 52800d8b    	mov	w11, #0x6c              ; =108
1000013bc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000013c0: 9100392a    	add	x10, x9, #0xe
1000013c4: f901434a    	str	x10, [x26, #0x280]
1000013c8: eb0f013f    	cmp	x9, x15
1000013cc: 54006060    	b.eq	0x100001fd8 <_main+0x1910>
1000013d0: 52800e6b    	mov	w11, #0x73              ; =115
1000013d4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000013d8: 91003d2a    	add	x10, x9, #0xf
1000013dc: f901434a    	str	x10, [x26, #0x280]
1000013e0: 5293862b    	mov	w11, #0x9c31            ; =39985
1000013e4: eb0b013f    	cmp	x9, x11
1000013e8: 54005f80    	b.eq	0x100001fd8 <_main+0x1910>
1000013ec: f82a7b2c    	str	x12, [x25, x10, lsl #3]
1000013f0: 9100412a    	add	x10, x9, #0x10
1000013f4: f901434a    	str	x10, [x26, #0x280]
1000013f8: 5293860b    	mov	w11, #0x9c30            ; =39984
1000013fc: eb0b013f    	cmp	x9, x11
100001400: 54005ec0    	b.eq	0x100001fd8 <_main+0x1910>
100001404: 52800209    	mov	w9, #0x10               ; =16
100001408: f82a7b37    	str	x23, [x25, x10, lsl #3]
10000140c: 8b080128    	add	x8, x9, x8
100001410: eb080309    	subs	x9, x24, x8
100001414: f9014348    	str	x8, [x26, #0x280]
100001418: 5280072a    	mov	w10, #0x39              ; =57
10000141c: 1b0a7e6a    	mul	w10, w19, w10
100001420: 12001d4b    	and	w11, w10, #0xff
100001424: 9a8933e9    	csel	x9, xzr, x9, lo
100001428: d346fd0a    	lsr	x10, x8, #6
10000142c: 7100717f    	cmp	w11, #0x1c
100001430: 54000a49    	b.ls	0x100001578 <_main+0xeb0>
100001434: f109c55f    	cmp	x10, #0x271
100001438: 54005d02    	b.hs	0x100001fd8 <_main+0x1910>
10000143c: 52800e8a    	mov	w10, #0x74              ; =116
100001440: f8287b2a    	str	x10, [x25, x8, lsl #3]
100001444: 9100050a    	add	x10, x8, #0x1
100001448: f901434a    	str	x10, [x26, #0x280]
10000144c: f100053f    	cmp	x9, #0x1
100001450: 54005c40    	b.eq	0x100001fd8 <_main+0x1910>
100001454: 52800d2b    	mov	w11, #0x69              ; =105
100001458: f82a7b2b    	str	x11, [x25, x10, lsl #3]
10000145c: 9100090a    	add	x10, x8, #0x2
100001460: f901434a    	str	x10, [x26, #0x280]
100001464: f100093f    	cmp	x9, #0x2
100001468: 54005b80    	b.eq	0x100001fd8 <_main+0x1910>
10000146c: 52800dab    	mov	w11, #0x6d              ; =109
100001470: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001474: 91000d0a    	add	x10, x8, #0x3
100001478: f901434a    	str	x10, [x26, #0x280]
10000147c: f1000d3f    	cmp	x9, #0x3
100001480: 54005ac0    	b.eq	0x100001fd8 <_main+0x1910>
100001484: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100001488: 9100110a    	add	x10, x8, #0x4
10000148c: f901434a    	str	x10, [x26, #0x280]
100001490: f100113f    	cmp	x9, #0x4
100001494: 54005a20    	b.eq	0x100001fd8 <_main+0x1910>
100001498: 52800deb    	mov	w11, #0x6f              ; =111
10000149c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000014a0: 9100150a    	add	x10, x8, #0x5
1000014a4: f901434a    	str	x10, [x26, #0x280]
1000014a8: f100153f    	cmp	x9, #0x5
1000014ac: 54005960    	b.eq	0x100001fd8 <_main+0x1910>
1000014b0: 52800eab    	mov	w11, #0x75              ; =117
1000014b4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000014b8: 9100190a    	add	x10, x8, #0x6
1000014bc: f901434a    	str	x10, [x26, #0x280]
1000014c0: f100193f    	cmp	x9, #0x6
1000014c4: 540058a0    	b.eq	0x100001fd8 <_main+0x1910>
1000014c8: 52800e8b    	mov	w11, #0x74              ; =116
1000014cc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000014d0: 91001d0a    	add	x10, x8, #0x7
1000014d4: f901434a    	str	x10, [x26, #0x280]
1000014d8: f1001d3f    	cmp	x9, #0x7
1000014dc: 540057e0    	b.eq	0x100001fd8 <_main+0x1910>
1000014e0: 52800beb    	mov	w11, #0x5f              ; =95
1000014e4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000014e8: 9100210a    	add	x10, x8, #0x8
1000014ec: f901434a    	str	x10, [x26, #0x280]
1000014f0: f100213f    	cmp	x9, #0x8
1000014f4: 54005720    	b.eq	0x100001fd8 <_main+0x1910>
1000014f8: 52800dab    	mov	w11, #0x6d              ; =109
1000014fc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001500: 9100250a    	add	x10, x8, #0x9
100001504: f901434a    	str	x10, [x26, #0x280]
100001508: f100253f    	cmp	x9, #0x9
10000150c: 54005660    	b.eq	0x100001fd8 <_main+0x1910>
100001510: 52800e6b    	mov	w11, #0x73              ; =115
100001514: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001518: 9100290a    	add	x10, x8, #0xa
10000151c: f901434a    	str	x10, [x26, #0x280]
100001520: f100293f    	cmp	x9, #0xa
100001524: 540055a0    	b.eq	0x100001fd8 <_main+0x1910>
100001528: f82a7b2d    	str	x13, [x25, x10, lsl #3]
10000152c: 91002d0a    	add	x10, x8, #0xb
100001530: f901434a    	str	x10, [x26, #0x280]
100001534: f1002d3f    	cmp	x9, #0xb
100001538: 54005500    	b.eq	0x100001fd8 <_main+0x1910>
10000153c: f82a7b3c    	str	x28, [x25, x10, lsl #3]
100001540: 9100310a    	add	x10, x8, #0xc
100001544: f901434a    	str	x10, [x26, #0x280]
100001548: f100313f    	cmp	x9, #0xc
10000154c: 54005460    	b.eq	0x100001fd8 <_main+0x1910>
100001550: f82a7b2d    	str	x13, [x25, x10, lsl #3]
100001554: 91003508    	add	x8, x8, #0xd
100001558: f9014348    	str	x8, [x26, #0x280]
10000155c: aa1503e0    	mov	x0, x21
100001560: 9400038d    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100001564: f9414348    	ldr	x8, [x26, #0x280]
100001568: d346fd09    	lsr	x9, x8, #6
10000156c: f109c53f    	cmp	x9, #0x271
100001570: 54000b03    	b.lo	0x1000016d0 <_main+0x1008>
100001574: 14000299    	b	0x100001fd8 <_main+0x1910>
100001578: f109c55f    	cmp	x10, #0x271
10000157c: 540052e2    	b.hs	0x100001fd8 <_main+0x1910>
100001580: 52800e8a    	mov	w10, #0x74              ; =116
100001584: f8287b2a    	str	x10, [x25, x8, lsl #3]
100001588: 9100050a    	add	x10, x8, #0x1
10000158c: f901434a    	str	x10, [x26, #0x280]
100001590: f100053f    	cmp	x9, #0x1
100001594: 54005220    	b.eq	0x100001fd8 <_main+0x1910>
100001598: 52800d2b    	mov	w11, #0x69              ; =105
10000159c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000015a0: 9100090a    	add	x10, x8, #0x2
1000015a4: f901434a    	str	x10, [x26, #0x280]
1000015a8: f100093f    	cmp	x9, #0x2
1000015ac: 54005160    	b.eq	0x100001fd8 <_main+0x1910>
1000015b0: 52800dab    	mov	w11, #0x6d              ; =109
1000015b4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000015b8: 91000d0a    	add	x10, x8, #0x3
1000015bc: f901434a    	str	x10, [x26, #0x280]
1000015c0: f1000d3f    	cmp	x9, #0x3
1000015c4: 540050a0    	b.eq	0x100001fd8 <_main+0x1910>
1000015c8: f82a7b2c    	str	x12, [x25, x10, lsl #3]
1000015cc: 9100110a    	add	x10, x8, #0x4
1000015d0: f901434a    	str	x10, [x26, #0x280]
1000015d4: f100113f    	cmp	x9, #0x4
1000015d8: 54005000    	b.eq	0x100001fd8 <_main+0x1910>
1000015dc: 52800deb    	mov	w11, #0x6f              ; =111
1000015e0: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000015e4: 9100150a    	add	x10, x8, #0x5
1000015e8: f901434a    	str	x10, [x26, #0x280]
1000015ec: f100153f    	cmp	x9, #0x5
1000015f0: 54004f40    	b.eq	0x100001fd8 <_main+0x1910>
1000015f4: 52800eab    	mov	w11, #0x75              ; =117
1000015f8: f82a7b2b    	str	x11, [x25, x10, lsl #3]
1000015fc: 9100190a    	add	x10, x8, #0x6
100001600: f901434a    	str	x10, [x26, #0x280]
100001604: f100193f    	cmp	x9, #0x6
100001608: 54004e80    	b.eq	0x100001fd8 <_main+0x1910>
10000160c: 52800e8b    	mov	w11, #0x74              ; =116
100001610: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001614: 91001d0a    	add	x10, x8, #0x7
100001618: f901434a    	str	x10, [x26, #0x280]
10000161c: f1001d3f    	cmp	x9, #0x7
100001620: 54004dc0    	b.eq	0x100001fd8 <_main+0x1910>
100001624: 52800beb    	mov	w11, #0x5f              ; =95
100001628: f82a7b2b    	str	x11, [x25, x10, lsl #3]
10000162c: 9100210a    	add	x10, x8, #0x8
100001630: f901434a    	str	x10, [x26, #0x280]
100001634: f100213f    	cmp	x9, #0x8
100001638: 54004d00    	b.eq	0x100001fd8 <_main+0x1910>
10000163c: 52800dab    	mov	w11, #0x6d              ; =109
100001640: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001644: 9100250a    	add	x10, x8, #0x9
100001648: f901434a    	str	x10, [x26, #0x280]
10000164c: f100253f    	cmp	x9, #0x9
100001650: 54004c40    	b.eq	0x100001fd8 <_main+0x1910>
100001654: 52800e6b    	mov	w11, #0x73              ; =115
100001658: f82a7b2b    	str	x11, [x25, x10, lsl #3]
10000165c: 9100290a    	add	x10, x8, #0xa
100001660: f901434a    	str	x10, [x26, #0x280]
100001664: f100293f    	cmp	x9, #0xa
100001668: 54004b80    	b.eq	0x100001fd8 <_main+0x1910>
10000166c: f82a7b2d    	str	x13, [x25, x10, lsl #3]
100001670: 91002d0a    	add	x10, x8, #0xb
100001674: f901434a    	str	x10, [x26, #0x280]
100001678: f1002d3f    	cmp	x9, #0xb
10000167c: 54004ae0    	b.eq	0x100001fd8 <_main+0x1910>
100001680: f82a7b3c    	str	x28, [x25, x10, lsl #3]
100001684: 9100310a    	add	x10, x8, #0xc
100001688: f901434a    	str	x10, [x26, #0x280]
10000168c: f100313f    	cmp	x9, #0xc
100001690: 54004a40    	b.eq	0x100001fd8 <_main+0x1910>
100001694: f82a7b2d    	str	x13, [x25, x10, lsl #3]
100001698: 9100350a    	add	x10, x8, #0xd
10000169c: f901434a    	str	x10, [x26, #0x280]
1000016a0: f100353f    	cmp	x9, #0xd
1000016a4: 540049a0    	b.eq	0x100001fd8 <_main+0x1910>
1000016a8: 528005a9    	mov	w9, #0x2d               ; =45
1000016ac: f82a7b29    	str	x9, [x25, x10, lsl #3]
1000016b0: 91003908    	add	x8, x8, #0xe
1000016b4: f9014348    	str	x8, [x26, #0x280]
1000016b8: aa1403e0    	mov	x0, x20
1000016bc: 94000336    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
1000016c0: f9414348    	ldr	x8, [x26, #0x280]
1000016c4: d346fd09    	lsr	x9, x8, #6
1000016c8: f109c53f    	cmp	x9, #0x271
1000016cc: 54004862    	b.hs	0x100001fd8 <_main+0x1910>
1000016d0: 52800158    	mov	w24, #0xa               ; =10
1000016d4: f8287b38    	str	x24, [x25, x8, lsl #3]
1000016d8: 91000509    	add	x9, x8, #0x1
1000016dc: f9014349    	str	x9, [x26, #0x280]
1000016e0: 529387ea    	mov	w10, #0x9c3f            ; =39999
1000016e4: eb0a011f    	cmp	x8, x10
1000016e8: 52800cab    	mov	w11, #0x65              ; =101
1000016ec: 5280040c    	mov	w12, #0x20              ; =32
1000016f0: 54004742    	b.hs	0x100001fd8 <_main+0x1910>
1000016f4: 52800e4a    	mov	w10, #0x72              ; =114
1000016f8: f8297b2a    	str	x10, [x25, x9, lsl #3]
1000016fc: 91000909    	add	x9, x8, #0x2
100001700: f9014349    	str	x9, [x26, #0x280]
100001704: 529387ca    	mov	w10, #0x9c3e            ; =39998
100001708: eb0a011f    	cmp	x8, x10
10000170c: 54004660    	b.eq	0x100001fd8 <_main+0x1910>
100001710: f8297b2b    	str	x11, [x25, x9, lsl #3]
100001714: 91000d09    	add	x9, x8, #0x3
100001718: f9014349    	str	x9, [x26, #0x280]
10000171c: 529387aa    	mov	w10, #0x9c3d            ; =39997
100001720: eb0a011f    	cmp	x8, x10
100001724: 540045a0    	b.eq	0x100001fd8 <_main+0x1910>
100001728: 52800e8a    	mov	w10, #0x74              ; =116
10000172c: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001730: 91001109    	add	x9, x8, #0x4
100001734: f9014349    	str	x9, [x26, #0x280]
100001738: 5293878a    	mov	w10, #0x9c3c            ; =39996
10000173c: eb0a011f    	cmp	x8, x10
100001740: 540044c0    	b.eq	0x100001fd8 <_main+0x1910>
100001744: 52800e4a    	mov	w10, #0x72              ; =114
100001748: f8297b2a    	str	x10, [x25, x9, lsl #3]
10000174c: 91001509    	add	x9, x8, #0x5
100001750: f9014349    	str	x9, [x26, #0x280]
100001754: 5293876a    	mov	w10, #0x9c3b            ; =39995
100001758: eb0a011f    	cmp	x8, x10
10000175c: 540043e0    	b.eq	0x100001fd8 <_main+0x1910>
100001760: 52800d2a    	mov	w10, #0x69              ; =105
100001764: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001768: 91001909    	add	x9, x8, #0x6
10000176c: f9014349    	str	x9, [x26, #0x280]
100001770: 5293874a    	mov	w10, #0x9c3a            ; =39994
100001774: eb0a011f    	cmp	x8, x10
100001778: 54004300    	b.eq	0x100001fd8 <_main+0x1910>
10000177c: f8297b2b    	str	x11, [x25, x9, lsl #3]
100001780: 91001d09    	add	x9, x8, #0x7
100001784: f9014349    	str	x9, [x26, #0x280]
100001788: 5293872a    	mov	w10, #0x9c39            ; =39993
10000178c: eb0a011f    	cmp	x8, x10
100001790: 54004240    	b.eq	0x100001fd8 <_main+0x1910>
100001794: 52800e6a    	mov	w10, #0x73              ; =115
100001798: f8297b2a    	str	x10, [x25, x9, lsl #3]
10000179c: 91002109    	add	x9, x8, #0x8
1000017a0: f9014349    	str	x9, [x26, #0x280]
1000017a4: 5293870a    	mov	w10, #0x9c38            ; =39992
1000017a8: eb0a011f    	cmp	x8, x10
1000017ac: 54004160    	b.eq	0x100001fd8 <_main+0x1910>
1000017b0: f8297b2c    	str	x12, [x25, x9, lsl #3]
1000017b4: 91002509    	add	x9, x8, #0x9
1000017b8: f9014349    	str	x9, [x26, #0x280]
1000017bc: 529386ea    	mov	w10, #0x9c37            ; =39991
1000017c0: eb0a011f    	cmp	x8, x10
1000017c4: 540040a0    	b.eq	0x100001fd8 <_main+0x1910>
1000017c8: f8297b3c    	str	x28, [x25, x9, lsl #3]
1000017cc: 91002909    	add	x9, x8, #0xa
1000017d0: f9014349    	str	x9, [x26, #0x280]
1000017d4: 529386ca    	mov	w10, #0x9c36            ; =39990
1000017d8: eb0a011f    	cmp	x8, x10
1000017dc: 54003fe0    	b.eq	0x100001fd8 <_main+0x1910>
1000017e0: f8297b2c    	str	x12, [x25, x9, lsl #3]
1000017e4: 91002d09    	add	x9, x8, #0xb
1000017e8: f9014349    	str	x9, [x26, #0x280]
1000017ec: 529386aa    	mov	w10, #0x9c35            ; =39989
1000017f0: eb0a011f    	cmp	x8, x10
1000017f4: 54003f20    	b.eq	0x100001fd8 <_main+0x1910>
1000017f8: 5280041c    	mov	w28, #0x20              ; =32
1000017fc: 52800b6a    	mov	w10, #0x5b              ; =91
100001800: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001804: 91003108    	add	x8, x8, #0xc
100001808: f9014348    	str	x8, [x26, #0x280]
10000180c: 12001e68    	and	w8, w19, #0xff
100001810: 52801569    	mov	w9, #0xab               ; =171
100001814: 1b097d08    	mul	w8, w8, w9
100001818: 53097d08    	lsr	w8, w8, #9
10000181c: 0b080508    	add	w8, w8, w8, lsl #1
100001820: 4b080268    	sub	w8, w19, w8
100001824: 11000508    	add	w8, w8, #0x1
100001828: 92401d00    	and	x0, x8, #0xff
10000182c: 940002da    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100001830: f9414348    	ldr	x8, [x26, #0x280]
100001834: d346fd09    	lsr	x9, x8, #6
100001838: f109c53f    	cmp	x9, #0x271
10000183c: 54003ce2    	b.hs	0x100001fd8 <_main+0x1910>
100001840: 52800589    	mov	w9, #0x2c               ; =44
100001844: f8287b29    	str	x9, [x25, x8, lsl #3]
100001848: 91000509    	add	x9, x8, #0x1
10000184c: f9014349    	str	x9, [x26, #0x280]
100001850: 529387ea    	mov	w10, #0x9c3f            ; =39999
100001854: eb0a011f    	cmp	x8, x10
100001858: 54003c00    	b.eq	0x100001fd8 <_main+0x1910>
10000185c: f8297b3c    	str	x28, [x25, x9, lsl #3]
100001860: 91000908    	add	x8, x8, #0x2
100001864: f9014348    	str	x8, [x26, #0x280]
100001868: f94007e8    	ldr	x8, [sp, #0x8]
10000186c: 91000900    	add	x0, x8, #0x2
100001870: 940002c9    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100001874: f9414348    	ldr	x8, [x26, #0x280]
100001878: d346fd09    	lsr	x9, x8, #6
10000187c: f109c53f    	cmp	x9, #0x271
100001880: 52800597    	mov	w23, #0x2c              ; =44
100001884: 54003aa2    	b.hs	0x100001fd8 <_main+0x1910>
100001888: f8287b37    	str	x23, [x25, x8, lsl #3]
10000188c: 91000509    	add	x9, x8, #0x1
100001890: f9014349    	str	x9, [x26, #0x280]
100001894: 529387ea    	mov	w10, #0x9c3f            ; =39999
100001898: eb0a011f    	cmp	x8, x10
10000189c: 540039e0    	b.eq	0x100001fd8 <_main+0x1910>
1000018a0: f8297b3c    	str	x28, [x25, x9, lsl #3]
1000018a4: 91000908    	add	x8, x8, #0x2
1000018a8: f9014348    	str	x8, [x26, #0x280]
1000018ac: 91001360    	add	x0, x27, #0x4
1000018b0: 940002b9    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
1000018b4: f9414348    	ldr	x8, [x26, #0x280]
1000018b8: d346fd09    	lsr	x9, x8, #6
1000018bc: f109c53f    	cmp	x9, #0x271
1000018c0: 540038c2    	b.hs	0x100001fd8 <_main+0x1910>
1000018c4: f8287b37    	str	x23, [x25, x8, lsl #3]
1000018c8: 91000509    	add	x9, x8, #0x1
1000018cc: f9014349    	str	x9, [x26, #0x280]
1000018d0: 529387ea    	mov	w10, #0x9c3f            ; =39999
1000018d4: eb0a011f    	cmp	x8, x10
1000018d8: 54003800    	b.eq	0x100001fd8 <_main+0x1910>
1000018dc: f8297b3c    	str	x28, [x25, x9, lsl #3]
1000018e0: 91000908    	add	x8, x8, #0x2
1000018e4: f9014348    	str	x8, [x26, #0x280]
1000018e8: 12001e68    	and	w8, w19, #0xff
1000018ec: 52800ea9    	mov	w9, #0x75               ; =117
1000018f0: 1b097d08    	mul	w8, w8, w9
1000018f4: 53087d08    	lsr	w8, w8, #8
1000018f8: 4b080269    	sub	w9, w19, w8
1000018fc: 121f1929    	and	w9, w9, #0xfe
100001900: 0b490508    	add	w8, w8, w9, lsr #1
100001904: 53037d08    	lsr	w8, w8, #3
100001908: 52800169    	mov	w9, #0xb                ; =11
10000190c: 1b09cd08    	msub	w8, w8, w9, w19
100001910: 11002108    	add	w8, w8, #0x8
100001914: 92401d00    	and	x0, x8, #0xff
100001918: 9400029f    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
10000191c: f9414348    	ldr	x8, [x26, #0x280]
100001920: d346fd09    	lsr	x9, x8, #6
100001924: f109c53f    	cmp	x9, #0x271
100001928: 5293881b    	mov	w27, #0x9c40            ; =40000
10000192c: 54003562    	b.hs	0x100001fd8 <_main+0x1910>
100001930: 52800ba9    	mov	w9, #0x5d               ; =93
100001934: f8287b29    	str	x9, [x25, x8, lsl #3]
100001938: 91000509    	add	x9, x8, #0x1
10000193c: f9014349    	str	x9, [x26, #0x280]
100001940: 529387ea    	mov	w10, #0x9c3f            ; =39999
100001944: eb0a011f    	cmp	x8, x10
100001948: 54003480    	b.eq	0x100001fd8 <_main+0x1910>
10000194c: f8297b38    	str	x24, [x25, x9, lsl #3]
100001950: 91000909    	add	x9, x8, #0x2
100001954: f9014349    	str	x9, [x26, #0x280]
100001958: 529387ca    	mov	w10, #0x9c3e            ; =39998
10000195c: eb0a011f    	cmp	x8, x10
100001960: 52800dcb    	mov	w11, #0x6e              ; =110
100001964: 52800caa    	mov	w10, #0x65              ; =101
100001968: 5280040c    	mov	w12, #0x20              ; =32
10000196c: 528007ad    	mov	w13, #0x3d              ; =61
100001970: 5280044e    	mov	w14, #0x22              ; =34
100001974: 5293864f    	mov	w15, #0x9c32            ; =39986
100001978: 54003302    	b.hs	0x100001fd8 <_main+0x1910>
10000197c: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001980: 91000d09    	add	x9, x8, #0x3
100001984: f9014349    	str	x9, [x26, #0x280]
100001988: 529387aa    	mov	w10, #0x9c3d            ; =39997
10000198c: eb0a011f    	cmp	x8, x10
100001990: 54003240    	b.eq	0x100001fd8 <_main+0x1910>
100001994: f8297b2b    	str	x11, [x25, x9, lsl #3]
100001998: 91001109    	add	x9, x8, #0x4
10000199c: f9014349    	str	x9, [x26, #0x280]
1000019a0: 5293878a    	mov	w10, #0x9c3c            ; =39996
1000019a4: eb0a011f    	cmp	x8, x10
1000019a8: 54003180    	b.eq	0x100001fd8 <_main+0x1910>
1000019ac: 52800c8a    	mov	w10, #0x64              ; =100
1000019b0: f8297b2a    	str	x10, [x25, x9, lsl #3]
1000019b4: 91001509    	add	x9, x8, #0x5
1000019b8: f9014349    	str	x9, [x26, #0x280]
1000019bc: 5293876a    	mov	w10, #0x9c3b            ; =39995
1000019c0: eb0a011f    	cmp	x8, x10
1000019c4: 540030a0    	b.eq	0x100001fd8 <_main+0x1910>
1000019c8: 52800e0a    	mov	w10, #0x70              ; =112
1000019cc: f8297b2a    	str	x10, [x25, x9, lsl #3]
1000019d0: 91001909    	add	x9, x8, #0x6
1000019d4: f9014349    	str	x9, [x26, #0x280]
1000019d8: 5293874a    	mov	w10, #0x9c3a            ; =39994
1000019dc: eb0a011f    	cmp	x8, x10
1000019e0: 54002fc0    	b.eq	0x100001fd8 <_main+0x1910>
1000019e4: 52800dea    	mov	w10, #0x6f              ; =111
1000019e8: f8297b2a    	str	x10, [x25, x9, lsl #3]
1000019ec: 91001d09    	add	x9, x8, #0x7
1000019f0: f9014349    	str	x9, [x26, #0x280]
1000019f4: 5293872a    	mov	w10, #0x9c39            ; =39993
1000019f8: eb0a011f    	cmp	x8, x10
1000019fc: 54002ee0    	b.eq	0x100001fd8 <_main+0x1910>
100001a00: 52800d2a    	mov	w10, #0x69              ; =105
100001a04: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001a08: 91002109    	add	x9, x8, #0x8
100001a0c: f9014349    	str	x9, [x26, #0x280]
100001a10: 5293870a    	mov	w10, #0x9c38            ; =39992
100001a14: eb0a011f    	cmp	x8, x10
100001a18: 54002e00    	b.eq	0x100001fd8 <_main+0x1910>
100001a1c: f8297b2b    	str	x11, [x25, x9, lsl #3]
100001a20: 91002509    	add	x9, x8, #0x9
100001a24: f9014349    	str	x9, [x26, #0x280]
100001a28: 529386ea    	mov	w10, #0x9c37            ; =39991
100001a2c: eb0a011f    	cmp	x8, x10
100001a30: 54002d40    	b.eq	0x100001fd8 <_main+0x1910>
100001a34: 52800e8a    	mov	w10, #0x74              ; =116
100001a38: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001a3c: 91002909    	add	x9, x8, #0xa
100001a40: f9014349    	str	x9, [x26, #0x280]
100001a44: 529386ca    	mov	w10, #0x9c36            ; =39990
100001a48: eb0a011f    	cmp	x8, x10
100001a4c: 54002c60    	b.eq	0x100001fd8 <_main+0x1910>
100001a50: 52800e6a    	mov	w10, #0x73              ; =115
100001a54: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001a58: 91002d09    	add	x9, x8, #0xb
100001a5c: f9014349    	str	x9, [x26, #0x280]
100001a60: 529386aa    	mov	w10, #0x9c35            ; =39989
100001a64: eb0a011f    	cmp	x8, x10
100001a68: 54002b80    	b.eq	0x100001fd8 <_main+0x1910>
100001a6c: f8297b2c    	str	x12, [x25, x9, lsl #3]
100001a70: 91003109    	add	x9, x8, #0xc
100001a74: f9014349    	str	x9, [x26, #0x280]
100001a78: 5293868a    	mov	w10, #0x9c34            ; =39988
100001a7c: eb0a011f    	cmp	x8, x10
100001a80: 54002ac0    	b.eq	0x100001fd8 <_main+0x1910>
100001a84: f8297b2d    	str	x13, [x25, x9, lsl #3]
100001a88: 91003509    	add	x9, x8, #0xd
100001a8c: f9014349    	str	x9, [x26, #0x280]
100001a90: 5293866a    	mov	w10, #0x9c33            ; =39987
100001a94: eb0a011f    	cmp	x8, x10
100001a98: 54002a00    	b.eq	0x100001fd8 <_main+0x1910>
100001a9c: f8297b2c    	str	x12, [x25, x9, lsl #3]
100001aa0: 91003909    	add	x9, x8, #0xe
100001aa4: f9014349    	str	x9, [x26, #0x280]
100001aa8: eb0f011f    	cmp	x8, x15
100001aac: 54002960    	b.eq	0x100001fd8 <_main+0x1910>
100001ab0: 52800b6a    	mov	w10, #0x5b              ; =91
100001ab4: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001ab8: 91003d09    	add	x9, x8, #0xf
100001abc: f9014349    	str	x9, [x26, #0x280]
100001ac0: 5293862a    	mov	w10, #0x9c31            ; =39985
100001ac4: eb0a011f    	cmp	x8, x10
100001ac8: 54002880    	b.eq	0x100001fd8 <_main+0x1910>
100001acc: f8297b2e    	str	x14, [x25, x9, lsl #3]
100001ad0: 91004109    	add	x9, x8, #0x10
100001ad4: f9014349    	str	x9, [x26, #0x280]
100001ad8: 5293860a    	mov	w10, #0x9c30            ; =39984
100001adc: eb0a011f    	cmp	x8, x10
100001ae0: 540027c0    	b.eq	0x100001fd8 <_main+0x1910>
100001ae4: 528005ea    	mov	w10, #0x2f              ; =47
100001ae8: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001aec: 91004509    	add	x9, x8, #0x11
100001af0: f9014349    	str	x9, [x26, #0x280]
100001af4: 529385ea    	mov	w10, #0x9c2f            ; =39983
100001af8: eb0a011f    	cmp	x8, x10
100001afc: 540026e0    	b.eq	0x100001fd8 <_main+0x1910>
100001b00: 52800eca    	mov	w10, #0x76              ; =118
100001b04: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001b08: 91004909    	add	x9, x8, #0x12
100001b0c: f9014349    	str	x9, [x26, #0x280]
100001b10: 529385ca    	mov	w10, #0x9c2e            ; =39982
100001b14: eb0a011f    	cmp	x8, x10
100001b18: 54002600    	b.eq	0x100001fd8 <_main+0x1910>
100001b1c: 5280062a    	mov	w10, #0x31              ; =49
100001b20: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001b24: 91004d09    	add	x9, x8, #0x13
100001b28: f9014349    	str	x9, [x26, #0x280]
100001b2c: 529385aa    	mov	w10, #0x9c2d            ; =39981
100001b30: eb0a011f    	cmp	x8, x10
100001b34: 54002520    	b.eq	0x100001fd8 <_main+0x1910>
100001b38: 528005ea    	mov	w10, #0x2f              ; =47
100001b3c: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001b40: 91005109    	add	x9, x8, #0x14
100001b44: f9014349    	str	x9, [x26, #0x280]
100001b48: 5293858a    	mov	w10, #0x9c2c            ; =39980
100001b4c: eb0a011f    	cmp	x8, x10
100001b50: 54002440    	b.eq	0x100001fd8 <_main+0x1910>
100001b54: 52800cbc    	mov	w28, #0x65              ; =101
100001b58: 52800e6a    	mov	w10, #0x73              ; =115
100001b5c: f8297b2a    	str	x10, [x25, x9, lsl #3]
100001b60: 91005508    	add	x8, x8, #0x15
100001b64: f9014348    	str	x8, [x26, #0x280]
100001b68: aa1303e0    	mov	x0, x19
100001b6c: 9400020a    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100001b70: 5280044c    	mov	w12, #0x22              ; =34
100001b74: 5280040b    	mov	w11, #0x20              ; =32
100001b78: f9414348    	ldr	x8, [x26, #0x280]
100001b7c: eb080369    	subs	x9, x27, x8
100001b80: 9a8933e9    	csel	x9, xzr, x9, lo
100001b84: d346fd0a    	lsr	x10, x8, #6
100001b88: f109c55f    	cmp	x10, #0x271
100001b8c: 54002262    	b.hs	0x100001fd8 <_main+0x1910>
100001b90: f8287b2c    	str	x12, [x25, x8, lsl #3]
100001b94: 9100050a    	add	x10, x8, #0x1
100001b98: f901434a    	str	x10, [x26, #0x280]
100001b9c: f100053f    	cmp	x9, #0x1
100001ba0: 540021c0    	b.eq	0x100001fd8 <_main+0x1910>
100001ba4: f82a7b37    	str	x23, [x25, x10, lsl #3]
100001ba8: 9100090a    	add	x10, x8, #0x2
100001bac: f901434a    	str	x10, [x26, #0x280]
100001bb0: f100093f    	cmp	x9, #0x2
100001bb4: 54002120    	b.eq	0x100001fd8 <_main+0x1910>
100001bb8: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001bbc: 91000d0a    	add	x10, x8, #0x3
100001bc0: f901434a    	str	x10, [x26, #0x280]
100001bc4: f1000d3f    	cmp	x9, #0x3
100001bc8: 54002080    	b.eq	0x100001fd8 <_main+0x1910>
100001bcc: f82a7b2c    	str	x12, [x25, x10, lsl #3]
100001bd0: 9100110a    	add	x10, x8, #0x4
100001bd4: f901434a    	str	x10, [x26, #0x280]
100001bd8: f100113f    	cmp	x9, #0x4
100001bdc: 54001fe0    	b.eq	0x100001fd8 <_main+0x1910>
100001be0: 528005eb    	mov	w11, #0x2f              ; =47
100001be4: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001be8: 9100150a    	add	x10, x8, #0x5
100001bec: f901434a    	str	x10, [x26, #0x280]
100001bf0: f100153f    	cmp	x9, #0x5
100001bf4: 54001f20    	b.eq	0x100001fd8 <_main+0x1910>
100001bf8: 52800d0b    	mov	w11, #0x68              ; =104
100001bfc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001c00: 9100190a    	add	x10, x8, #0x6
100001c04: f901434a    	str	x10, [x26, #0x280]
100001c08: f100193f    	cmp	x9, #0x6
100001c0c: 54001e60    	b.eq	0x100001fd8 <_main+0x1910>
100001c10: f82a7b3c    	str	x28, [x25, x10, lsl #3]
100001c14: 91001d0a    	add	x10, x8, #0x7
100001c18: f901434a    	str	x10, [x26, #0x280]
100001c1c: f1001d3f    	cmp	x9, #0x7
100001c20: 54001dc0    	b.eq	0x100001fd8 <_main+0x1910>
100001c24: 52800c2b    	mov	w11, #0x61              ; =97
100001c28: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001c2c: 9100210a    	add	x10, x8, #0x8
100001c30: f901434a    	str	x10, [x26, #0x280]
100001c34: f100213f    	cmp	x9, #0x8
100001c38: 54001d00    	b.eq	0x100001fd8 <_main+0x1910>
100001c3c: 52800d8b    	mov	w11, #0x6c              ; =108
100001c40: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001c44: 9100250a    	add	x10, x8, #0x9
100001c48: f901434a    	str	x10, [x26, #0x280]
100001c4c: f100253f    	cmp	x9, #0x9
100001c50: 54001c40    	b.eq	0x100001fd8 <_main+0x1910>
100001c54: 52800e8b    	mov	w11, #0x74              ; =116
100001c58: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001c5c: 9100290a    	add	x10, x8, #0xa
100001c60: f901434a    	str	x10, [x26, #0x280]
100001c64: f100293f    	cmp	x9, #0xa
100001c68: 54001b80    	b.eq	0x100001fd8 <_main+0x1910>
100001c6c: 52800d0b    	mov	w11, #0x68              ; =104
100001c70: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001c74: 91002d0a    	add	x10, x8, #0xb
100001c78: f901434a    	str	x10, [x26, #0x280]
100001c7c: f1002d3f    	cmp	x9, #0xb
100001c80: 54001ac0    	b.eq	0x100001fd8 <_main+0x1910>
100001c84: 52800b8b    	mov	w11, #0x5c              ; =92
100001c88: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001c8c: 9100310a    	add	x10, x8, #0xc
100001c90: f901434a    	str	x10, [x26, #0x280]
100001c94: f100313f    	cmp	x9, #0xc
100001c98: 54001a00    	b.eq	0x100001fd8 <_main+0x1910>
100001c9c: 52800e89    	mov	w9, #0x74               ; =116
100001ca0: f82a7b29    	str	x9, [x25, x10, lsl #3]
100001ca4: 91003508    	add	x8, x8, #0xd
100001ca8: f9014348    	str	x8, [x26, #0x280]
100001cac: aa1303e0    	mov	x0, x19
100001cb0: 940001b9    	bl	0x100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>
100001cb4: 52800440    	mov	w0, #0x22               ; =34
100001cb8: 52800411    	mov	w17, #0x20              ; =32
100001cbc: f9414348    	ldr	x8, [x26, #0x280]
100001cc0: eb080369    	subs	x9, x27, x8
100001cc4: 9a8933e9    	csel	x9, xzr, x9, lo
100001cc8: d346fd0a    	lsr	x10, x8, #6
100001ccc: f109c55f    	cmp	x10, #0x271
100001cd0: 52800cb0    	mov	w16, #0x65              ; =101
100001cd4: 54001822    	b.hs	0x100001fd8 <_main+0x1910>
100001cd8: f8287b20    	str	x0, [x25, x8, lsl #3]
100001cdc: 9100050a    	add	x10, x8, #0x1
100001ce0: f901434a    	str	x10, [x26, #0x280]
100001ce4: f100053f    	cmp	x9, #0x1
100001ce8: 54001780    	b.eq	0x100001fd8 <_main+0x1910>
100001cec: f82a7b37    	str	x23, [x25, x10, lsl #3]
100001cf0: 9100090a    	add	x10, x8, #0x2
100001cf4: f901434a    	str	x10, [x26, #0x280]
100001cf8: f100093f    	cmp	x9, #0x2
100001cfc: 540016e0    	b.eq	0x100001fd8 <_main+0x1910>
100001d00: f82a7b31    	str	x17, [x25, x10, lsl #3]
100001d04: 91000d0a    	add	x10, x8, #0x3
100001d08: f901434a    	str	x10, [x26, #0x280]
100001d0c: f1000d3f    	cmp	x9, #0x3
100001d10: 54001640    	b.eq	0x100001fd8 <_main+0x1910>
100001d14: f82a7b20    	str	x0, [x25, x10, lsl #3]
100001d18: 9100110a    	add	x10, x8, #0x4
100001d1c: f901434a    	str	x10, [x26, #0x280]
100001d20: f100113f    	cmp	x9, #0x4
100001d24: 540015a0    	b.eq	0x100001fd8 <_main+0x1910>
100001d28: 528005eb    	mov	w11, #0x2f              ; =47
100001d2c: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001d30: 9100150a    	add	x10, x8, #0x5
100001d34: f901434a    	str	x10, [x26, #0x280]
100001d38: f100153f    	cmp	x9, #0x5
100001d3c: 540014e0    	b.eq	0x100001fd8 <_main+0x1910>
100001d40: 52800dab    	mov	w11, #0x6d              ; =109
100001d44: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001d48: 9100190a    	add	x10, x8, #0x6
100001d4c: f901434a    	str	x10, [x26, #0x280]
100001d50: f100193f    	cmp	x9, #0x6
100001d54: 54001420    	b.eq	0x100001fd8 <_main+0x1910>
100001d58: f82a7b30    	str	x16, [x25, x10, lsl #3]
100001d5c: 91001d0a    	add	x10, x8, #0x7
100001d60: f901434a    	str	x10, [x26, #0x280]
100001d64: f1001d3f    	cmp	x9, #0x7
100001d68: 54001380    	b.eq	0x100001fd8 <_main+0x1910>
100001d6c: 52800e8b    	mov	w11, #0x74              ; =116
100001d70: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001d74: 9100210a    	add	x10, x8, #0x8
100001d78: f901434a    	str	x10, [x26, #0x280]
100001d7c: f100213f    	cmp	x9, #0x8
100001d80: 540012c0    	b.eq	0x100001fd8 <_main+0x1910>
100001d84: 52800e4b    	mov	w11, #0x72              ; =114
100001d88: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001d8c: 9100250a    	add	x10, x8, #0x9
100001d90: f901434a    	str	x10, [x26, #0x280]
100001d94: f100253f    	cmp	x9, #0x9
100001d98: 54001200    	b.eq	0x100001fd8 <_main+0x1910>
100001d9c: 52800d2b    	mov	w11, #0x69              ; =105
100001da0: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001da4: 9100290a    	add	x10, x8, #0xa
100001da8: f901434a    	str	x10, [x26, #0x280]
100001dac: f100293f    	cmp	x9, #0xa
100001db0: 54001140    	b.eq	0x100001fd8 <_main+0x1910>
100001db4: 52800c6b    	mov	w11, #0x63              ; =99
100001db8: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001dbc: 91002d0a    	add	x10, x8, #0xb
100001dc0: f901434a    	str	x10, [x26, #0x280]
100001dc4: f1002d3f    	cmp	x9, #0xb
100001dc8: 54001080    	b.eq	0x100001fd8 <_main+0x1910>
100001dcc: 52800e6b    	mov	w11, #0x73              ; =115
100001dd0: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001dd4: 9100310a    	add	x10, x8, #0xc
100001dd8: f901434a    	str	x10, [x26, #0x280]
100001ddc: f100313f    	cmp	x9, #0xc
100001de0: 54000fc0    	b.eq	0x100001fd8 <_main+0x1910>
100001de4: f82a7b20    	str	x0, [x25, x10, lsl #3]
100001de8: 9100350a    	add	x10, x8, #0xd
100001dec: f901434a    	str	x10, [x26, #0x280]
100001df0: f100353f    	cmp	x9, #0xd
100001df4: 54000f20    	b.eq	0x100001fd8 <_main+0x1910>
100001df8: 52800bab    	mov	w11, #0x5d              ; =93
100001dfc: f82a7b2b    	str	x11, [x25, x10, lsl #3]
100001e00: 9100390a    	add	x10, x8, #0xe
100001e04: f901434a    	str	x10, [x26, #0x280]
100001e08: f100393f    	cmp	x9, #0xe
100001e0c: 54000e60    	b.eq	0x100001fd8 <_main+0x1910>
100001e10: f82a7b38    	str	x24, [x25, x10, lsl #3]
100001e14: 91003d08    	add	x8, x8, #0xf
100001e18: 91000673    	add	x19, x19, #0x1
100001e1c: f9014348    	str	x8, [x26, #0x280]
100001e20: 91000e94    	add	x20, x20, #0x3
100001e24: 91003eb5    	add	x21, x21, #0xf
100001e28: 91002ad6    	add	x22, x22, #0xa
100001e2c: f100c27f    	cmp	x19, #0x30
100001e30: 52800c77    	mov	w23, #0x63              ; =99
100001e34: 528019ad    	mov	w13, #0xcd              ; =205
100001e38: 52800dcf    	mov	w15, #0x6e              ; =110
100001e3c: 52938641    	mov	w1, #0x9c32             ; =39986
100001e40: 528007bc    	mov	w28, #0x3d              ; =61
100001e44: 54ff51a1    	b.ne	0x100000878 <_main+0x1b0>
100001e48: d2800013    	mov	x19, #0x0               ; =0
100001e4c: b00002d4    	adrp	x20, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100001e50: 910a6294    	add	x20, x20, #0x298
100001e54: 6f00e400    	movi.2d	v0, #0000000000000000
100001e58: 52938815    	mov	w21, #0x9c40            ; =40000
100001e5c: 52800036    	mov	w22, #0x1               ; =1
100001e60: d284c018    	mov	x24, #0x2600            ; =9728
100001e64: f2c00038    	movk	x24, #0x1, lsl #32
100001e68: 528004ba    	mov	w26, #0x25              ; =37
100001e6c: d291fcbb    	mov	x27, #0x8fe5            ; =36837
100001e70: f2a2545b    	movk	x27, #0x12a2, lsl #16
100001e74: f2cbe63b    	movk	x27, #0x5f31, lsl #32
100001e78: f2f12e1b    	movk	x27, #0x8970, lsl #48
100001e7c: 529940fc    	mov	w28, #0xca07            ; =51719
100001e80: 72a7735c    	movk	w28, #0x3b9a, lsl #16
100001e84: b00002d7    	adrp	x23, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100001e88: 910ae2f7    	add	x23, x23, #0x2b8
100001e8c: 1400000f    	b	0x100001ec8 <_main+0x1800>
100001e90: d2800009    	mov	x9, #0x0                ; =0
100001e94: d280000a    	mov	x10, #0x0               ; =0
100001e98: a94032eb    	ldp	x11, x12, [x23]
100001e9c: 8b0a0162    	add	x2, x11, x10
100001ea0: 9b1a2589    	madd	x9, x12, x26, x9
100001ea4: 9b5b7d2a    	smulh	x10, x9, x27
100001ea8: 8b09014a    	add	x10, x10, x9
100001eac: 935dfd4b    	asr	x11, x10, #29
100001eb0: 8b4afd6a    	add	x10, x11, x10, lsr #63
100001eb4: 9b1ca549    	msub	x9, x10, x28, x9
100001eb8: a90026e2    	stp	x2, x9, [x23]
100001ebc: 91000673    	add	x19, x19, #0x1
100001ec0: f10fa27f    	cmp	x19, #0x3e8
100001ec4: 54000320    	b.eq	0x100001f28 <_main+0x1860>
100001ec8: f9001a93    	str	x19, [x20, #0x30]
100001ecc: ad000280    	stp	q0, q0, [x20]
100001ed0: f100051f    	cmp	x8, #0x1
100001ed4: 54fffdeb    	b.lt	0x100001e90 <_main+0x17c8>
100001ed8: d2800000    	mov	x0, #0x0                ; =0
100001edc: eb15001f    	cmp	x0, x21
100001ee0: 540007c0    	b.eq	0x100001fd8 <_main+0x1910>
100001ee4: f8607b29    	ldr	x9, [x25, x0, lsl #3]
100001ee8: f100813f    	cmp	x9, #0x20
100001eec: 9ac922c9    	lsl	x9, x22, x9
100001ef0: 8a180129    	and	x9, x9, x24
100001ef4: fa409924    	ccmp	x9, #0x0, #0x4, ls
100001ef8: 540000a0    	b.eq	0x100001f0c <_main+0x1844>
100001efc: 91000400    	add	x0, x0, #0x1
100001f00: eb00011f    	cmp	x8, x0
100001f04: 54fffec1    	b.ne	0x100001edc <_main+0x1814>
100001f08: 17ffffe2    	b	0x100001e90 <_main+0x17c8>
100001f0c: 940001f5    	bl	0x1000026e0 <_output_emitted.main_module.psstep_event.__koru_handler_impl>
100001f10: 6f00e400    	movi.2d	v0, #0000000000000000
100001f14: b00002c9    	adrp	x9, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100001f18: 910a0129    	add	x9, x9, #0x280
100001f1c: f9400128    	ldr	x8, [x9]
100001f20: a942a52a    	ldp	x10, x9, [x9, #0x28]
100001f24: 17ffffdd    	b	0x100001e98 <_main+0x17d0>
100001f28: 910043f3    	add	x19, sp, #0x10
100001f2c: d10203a0    	sub	x0, x29, #0x80
100001f30: 910043e1    	add	x1, sp, #0x10
100001f34: 94000031    	bl	0x100001ff8 <_fmt.bufPrint__anon_3109>
100001f38: d10203b4    	sub	x20, x29, #0x80
100001f3c: 79402288    	ldrh	w8, [x20, #0x10]
100001f40: a9402a89    	ldp	x9, x10, [x20]
100001f44: 7100011f    	cmp	w8, #0x0
100001f48: 9a930122    	csel	x2, x9, x19, eq
100001f4c: 9a9f0143    	csel	x3, x10, xzr, eq
100001f50: d101a3a0    	sub	x0, x29, #0x68
100001f54: 52800021    	mov	w1, #0x1                ; =1
100001f58: 940000b6    	bl	0x100002230 <_posix.write>
100001f5c: 79404288    	ldrh	w8, [x20, #0x20]
100001f60: f9400e89    	ldr	x9, [x20, #0x18]
100001f64: 7100011f    	cmp	w8, #0x0
100001f68: 9a9f0128    	csel	x8, x9, xzr, eq
100001f6c: b00002c8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100001f70: f9416102    	ldr	x2, [x8, #0x2c0]
100001f74: d10203a0    	sub	x0, x29, #0x80
100001f78: 910043e1    	add	x1, sp, #0x10
100001f7c: 9400001f    	bl	0x100001ff8 <_fmt.bufPrint__anon_3109>
100001f80: 79402288    	ldrh	w8, [x20, #0x10]
100001f84: a9402a89    	ldp	x9, x10, [x20]
100001f88: 7100011f    	cmp	w8, #0x0
100001f8c: 9a930122    	csel	x2, x9, x19, eq
100001f90: 9a9f0143    	csel	x3, x10, xzr, eq
100001f94: d101a3a0    	sub	x0, x29, #0x68
100001f98: 52800021    	mov	w1, #0x1                ; =1
100001f9c: 940000a5    	bl	0x100002230 <_posix.write>
100001fa0: 79404288    	ldrh	w8, [x20, #0x20]
100001fa4: f9400e89    	ldr	x9, [x20, #0x18]
100001fa8: 7100011f    	cmp	w8, #0x0
100001fac: 9a9f0128    	csel	x8, x9, xzr, eq
100001fb0: 52800000    	mov	w0, #0x0                ; =0
100001fb4: 914043ff    	add	sp, sp, #0x10, lsl #12  ; =0x10000
100001fb8: 910103ff    	add	sp, sp, #0x40
100001fbc: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100001fc0: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100001fc4: a94357f6    	ldp	x22, x21, [sp, #0x30]
100001fc8: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100001fcc: a94167fa    	ldp	x26, x25, [sp, #0x10]
100001fd0: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100001fd4: d65f03c0    	ret
100001fd8: d0000000    	adrp	x0, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100001fdc: 91138400    	add	x0, x0, #0x4e1
100001fe0: 528011e1    	mov	w1, #0x8f               ; =143
100001fe4: 94000314    	bl	0x100002c34 <_debug.simple_panic.call>

0000000100001fe8 <_start.noopSigHandler>:
100001fe8: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100001fec: 910003fd    	mov	x29, sp
100001ff0: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100001ff4: d65f03c0    	ret

0000000100001ff8 <_fmt.bufPrint__anon_3109>:
100001ff8: d10343ff    	sub	sp, sp, #0xd0
100001ffc: a9095ff8    	stp	x24, x23, [sp, #0x90]
100002000: a90a57f6    	stp	x22, x21, [sp, #0xa0]
100002004: a90b4ff4    	stp	x20, x19, [sp, #0xb0]
100002008: a90c7bfd    	stp	x29, x30, [sp, #0xc0]
10000200c: 910303fd    	add	x29, sp, #0xc0
100002010: aa0003f3    	mov	x19, x0
100002014: d0000048    	adrp	x8, 0x10000c000 <dyld_stub_binder+0x10000c000>
100002018: 91010108    	add	x8, x8, #0x40
10000201c: a90087e8    	stp	x8, x1, [sp, #0x8]
100002020: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002024: 3dc0d900    	ldr	q0, [x8, #0x360]
100002028: 3c8183e0    	stur	q0, [sp, #0x18]
10000202c: f100005f    	cmp	x2, #0x0
100002030: da825448    	cneg	x8, x2, mi
100002034: b0000009    	adrp	x9, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002038: 9115c529    	add	x9, x9, #0x571
10000203c: f101911f    	cmp	x8, #0x64
100002040: 540003c3    	b.lo	0x1000020b8 <_fmt.bufPrint__anon_3109+0xc0>
100002044: 528007ea    	mov	w10, #0x3f              ; =63
100002048: d29eb86b    	mov	x11, #0xf5c3            ; =62915
10000204c: f2ab850b    	movk	x11, #0x5c28, lsl #16
100002050: f2d851eb    	movk	x11, #0xc28f, lsl #32
100002054: f2e51eab    	movk	x11, #0x28f5, lsl #48
100002058: 52800c8c    	mov	w12, #0x64              ; =100
10000205c: 9100a3ed    	add	x13, sp, #0x28
100002060: aa0803ee    	mov	x14, x8
100002064: d342fd08    	lsr	x8, x8, #2
100002068: 9bcb7d08    	umulh	x8, x8, x11
10000206c: d342fd08    	lsr	x8, x8, #2
100002070: 9b0cb90f    	msub	x15, x8, x12, x14
100002074: 786f792f    	ldrh	w15, [x9, x15, lsl #1]
100002078: 782a69af    	strh	w15, [x13, x10]
10000207c: d100094a    	sub	x10, x10, #0x2
100002080: d344fdce    	lsr	x14, x14, #4
100002084: f109c1df    	cmp	x14, #0x270
100002088: 54fffec8    	b.hi	0x100002060 <_fmt.bufPrint__anon_3109+0x68>
10000208c: 9100094a    	add	x10, x10, #0x2
100002090: f100251f    	cmp	x8, #0x9
100002094: 54000189    	b.ls	0x1000020c4 <_fmt.bufPrint__anon_3109+0xcc>
100002098: d100094a    	sub	x10, x10, #0x2
10000209c: 78687928    	ldrh	w8, [x9, x8, lsl #1]
1000020a0: 9100a3e9    	add	x9, sp, #0x28
1000020a4: 782a6928    	strh	w8, [x9, x10]
1000020a8: b7f80182    	tbnz	x2, #0x3f, 0x1000020d8 <_fmt.bufPrint__anon_3109+0xe0>
1000020ac: f101055f    	cmp	x10, #0x41
1000020b0: 54000200    	b.eq	0x1000020f0 <_fmt.bufPrint__anon_3109+0xf8>
1000020b4: 14000032    	b	0x10000217c <_fmt.bufPrint__anon_3109+0x184>
1000020b8: 5280082a    	mov	w10, #0x41              ; =65
1000020bc: f100251f    	cmp	x8, #0x9
1000020c0: 54fffec8    	b.hi	0x100002098 <_fmt.bufPrint__anon_3109+0xa0>
1000020c4: d100054a    	sub	x10, x10, #0x1
1000020c8: 321c0508    	orr	w8, w8, #0x30
1000020cc: 9100a3e9    	add	x9, sp, #0x28
1000020d0: 382a6928    	strb	w8, [x9, x10]
1000020d4: b6fffec2    	tbz	x2, #0x3f, 0x1000020ac <_fmt.bufPrint__anon_3109+0xb4>
1000020d8: d100054a    	sub	x10, x10, #0x1
1000020dc: 9100a3e8    	add	x8, sp, #0x28
1000020e0: 528005a9    	mov	w9, #0x2d               ; =45
1000020e4: 382a6909    	strb	w9, [x8, x10]
1000020e8: f101055f    	cmp	x10, #0x41
1000020ec: 54000481    	b.ne	0x10000217c <_fmt.bufPrint__anon_3109+0x184>
1000020f0: b0000014    	adrp	x20, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000020f4: 91138294    	add	x20, x20, #0x4e0
1000020f8: 52800035    	mov	w21, #0x1               ; =1
1000020fc: a941a3e9    	ldp	x9, x8, [sp, #0x18]
100002100: eb09011f    	cmp	x8, x9
100002104: 54000203    	b.lo	0x100002144 <_fmt.bufPrint__anon_3109+0x14c>
100002108: f94007e8    	ldr	x8, [sp, #0x8]
10000210c: f9400109    	ldr	x9, [x8]
100002110: a93c57b4    	stp	x20, x21, [x29, #-0x40]
100002114: 9100a3e8    	add	x8, sp, #0x28
100002118: 910023e0    	add	x0, sp, #0x8
10000211c: d10103a1    	sub	x1, x29, #0x40
100002120: 52800022    	mov	w2, #0x1                ; =1
100002124: 52800023    	mov	w3, #0x1                ; =1
100002128: d63f0120    	blr	x9
10000212c: 794063e8    	ldrh	w8, [sp, #0x30]
100002130: 35000728    	cbnz	w8, 0x100002214 <_fmt.bufPrint__anon_3109+0x21c>
100002134: f94017e8    	ldr	x8, [sp, #0x28]
100002138: b4fffe28    	cbz	x8, 0x1000020fc <_fmt.bufPrint__anon_3109+0x104>
10000213c: f94013e8    	ldr	x8, [sp, #0x20]
100002140: 14000006    	b	0x100002158 <_fmt.bufPrint__anon_3109+0x160>
100002144: f9400be9    	ldr	x9, [sp, #0x10]
100002148: 5280014a    	mov	w10, #0xa               ; =10
10000214c: 3828692a    	strb	w10, [x9, x8]
100002150: f94013e8    	ldr	x8, [sp, #0x20]
100002154: 91000508    	add	x8, x8, #0x1
100002158: f9400be9    	ldr	x9, [sp, #0x10]
10000215c: 7900227f    	strh	wzr, [x19, #0x10]
100002160: a9002269    	stp	x9, x8, [x19]
100002164: a94c7bfd    	ldp	x29, x30, [sp, #0xc0]
100002168: a94b4ff4    	ldp	x20, x19, [sp, #0xb0]
10000216c: a94a57f6    	ldp	x22, x21, [sp, #0xa0]
100002170: a9495ff8    	ldp	x24, x23, [sp, #0x90]
100002174: 910343ff    	add	sp, sp, #0xd0
100002178: d65f03c0    	ret
10000217c: d2800015    	mov	x21, #0x0               ; =0
100002180: 9100a3e8    	add	x8, sp, #0x28
100002184: 8b0a0116    	add	x22, x8, x10
100002188: 52800828    	mov	w8, #0x41               ; =65
10000218c: cb0a0117    	sub	x23, x8, x10
100002190: 8b1502c1    	add	x1, x22, x21
100002194: a941a3e9    	ldp	x9, x8, [sp, #0x18]
100002198: cb1502f4    	sub	x20, x23, x21
10000219c: 8b14010a    	add	x10, x8, x20
1000021a0: eb09015f    	cmp	x10, x9
1000021a4: 54000188    	b.hi	0x1000021d4 <_fmt.bufPrint__anon_3109+0x1dc>
1000021a8: f9400be9    	ldr	x9, [sp, #0x10]
1000021ac: 8b080120    	add	x0, x9, x8
1000021b0: aa1403e2    	mov	x2, x20
1000021b4: 940003e8    	bl	0x100003154 <dyld_stub_binder+0x100003154>
1000021b8: f94013e8    	ldr	x8, [sp, #0x20]
1000021bc: 8b140108    	add	x8, x8, x20
1000021c0: f90013e8    	str	x8, [sp, #0x20]
1000021c4: 8b150295    	add	x21, x20, x21
1000021c8: eb1702bf    	cmp	x21, x23
1000021cc: 54fffe23    	b.lo	0x100002190 <_fmt.bufPrint__anon_3109+0x198>
1000021d0: 17ffffc8    	b	0x1000020f0 <_fmt.bufPrint__anon_3109+0xf8>
1000021d4: f94007e8    	ldr	x8, [sp, #0x8]
1000021d8: f9400109    	ldr	x9, [x8]
1000021dc: a93b53a1    	stp	x1, x20, [x29, #-0x50]
1000021e0: d10103a8    	sub	x8, x29, #0x40
1000021e4: 910023e0    	add	x0, sp, #0x8
1000021e8: d10143a1    	sub	x1, x29, #0x50
1000021ec: 52800022    	mov	w2, #0x1                ; =1
1000021f0: 52800023    	mov	w3, #0x1                ; =1
1000021f4: d63f0120    	blr	x9
1000021f8: 785c83a8    	ldurh	w8, [x29, #-0x38]
1000021fc: 350000c8    	cbnz	w8, 0x100002214 <_fmt.bufPrint__anon_3109+0x21c>
100002200: f85c03b4    	ldur	x20, [x29, #-0x40]
100002204: 8b150295    	add	x21, x20, x21
100002208: eb1702bf    	cmp	x21, x23
10000220c: 54fffc23    	b.lo	0x100002190 <_fmt.bufPrint__anon_3109+0x198>
100002210: 17ffffb8    	b	0x1000020f0 <_fmt.bufPrint__anon_3109+0xf8>
100002214: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002218: 91132108    	add	x8, x8, #0x4c8
10000221c: 3dc00100    	ldr	q0, [x8]
100002220: 3d800260    	str	q0, [x19]
100002224: 52800028    	mov	w8, #0x1                ; =1
100002228: f9000a68    	str	x8, [x19, #0x10]
10000222c: 17ffffce    	b	0x100002164 <_fmt.bufPrint__anon_3109+0x16c>

0000000100002230 <_posix.write>:
100002230: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100002234: a90157f6    	stp	x22, x21, [sp, #0x10]
100002238: a9024ff4    	stp	x20, x19, [sp, #0x20]
10000223c: a9037bfd    	stp	x29, x30, [sp, #0x30]
100002240: 9100c3fd    	add	x29, sp, #0x30
100002244: aa0003f3    	mov	x19, x0
100002248: b4000363    	cbz	x3, 0x1000022b4 <_posix.write+0x84>
10000224c: aa0203f4    	mov	x20, x2
100002250: aa0103f5    	mov	x21, x1
100002254: 12b00008    	mov	w8, #0x7fffffff         ; =2147483647
100002258: eb08007f    	cmp	x3, x8
10000225c: 9a883076    	csel	x22, x3, x8, lo
100002260: b0000018    	adrp	x24, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002264: 91120318    	add	x24, x24, #0x480
100002268: aa1503e0    	mov	x0, x21
10000226c: aa1403e1    	mov	x1, x20
100002270: aa1603e2    	mov	x2, x22
100002274: 940003c1    	bl	0x100003178 <dyld_stub_binder+0x100003178>
100002278: aa0003f7    	mov	x23, x0
10000227c: b100041f    	cmn	x0, #0x1
100002280: 54000141    	b.ne	0x1000022a8 <_posix.write+0x78>
100002284: 940003ba    	bl	0x10000316c <dyld_stub_binder+0x10000316c>
100002288: b9400008    	ldr	w8, [x0]
10000228c: 12003d09    	and	w9, w8, #0xffff
100002290: 7101153f    	cmp	w9, #0x45
100002294: 540007a8    	b.hi	0x100002388 <_posix.write+0x158>
100002298: 10fffe89    	adr	x9, 0x100002268 <_posix.write+0x38>
10000229c: 38686b0a    	ldrb	w10, [x24, x8]
1000022a0: 8b0a0929    	add	x9, x9, x10, lsl #2
1000022a4: d61f0120    	br	x9
1000022a8: 7900127f    	strh	wzr, [x19, #0x8]
1000022ac: f9000277    	str	x23, [x19]
1000022b0: 14000038    	b	0x100002390 <_posix.write+0x160>
1000022b4: a9007e7f    	stp	xzr, xzr, [x19]
1000022b8: 1400002f    	b	0x100002374 <_posix.write+0x144>
1000022bc: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000022c0: 910f0108    	add	x8, x8, #0x3c0
1000022c4: 1400002a    	b	0x10000236c <_posix.write+0x13c>
1000022c8: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000022cc: 91110108    	add	x8, x8, #0x440
1000022d0: 14000027    	b	0x10000236c <_posix.write+0x13c>
1000022d4: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000022d8: 910f8108    	add	x8, x8, #0x3e0
1000022dc: 14000024    	b	0x10000236c <_posix.write+0x13c>
1000022e0: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000022e4: 910e8108    	add	x8, x8, #0x3a0
1000022e8: 14000021    	b	0x10000236c <_posix.write+0x13c>
1000022ec: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000022f0: 910dc108    	add	x8, x8, #0x370
1000022f4: 1400001e    	b	0x10000236c <_posix.write+0x13c>
1000022f8: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000022fc: 910f4108    	add	x8, x8, #0x3d0
100002300: 1400001b    	b	0x10000236c <_posix.write+0x13c>
100002304: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002308: 910fc108    	add	x8, x8, #0x3f0
10000230c: 14000018    	b	0x10000236c <_posix.write+0x13c>
100002310: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002314: 91100108    	add	x8, x8, #0x400
100002318: 14000015    	b	0x10000236c <_posix.write+0x13c>
10000231c: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002320: 91104108    	add	x8, x8, #0x410
100002324: 14000012    	b	0x10000236c <_posix.write+0x13c>
100002328: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000232c: 91114108    	add	x8, x8, #0x450
100002330: 1400000f    	b	0x10000236c <_posix.write+0x13c>
100002334: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002338: 910e0108    	add	x8, x8, #0x380
10000233c: 1400000c    	b	0x10000236c <_posix.write+0x13c>
100002340: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002344: 910ec108    	add	x8, x8, #0x3b0
100002348: 14000009    	b	0x10000236c <_posix.write+0x13c>
10000234c: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002350: 9110c108    	add	x8, x8, #0x430
100002354: 14000006    	b	0x10000236c <_posix.write+0x13c>
100002358: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000235c: 91108108    	add	x8, x8, #0x420
100002360: 14000003    	b	0x10000236c <_posix.write+0x13c>
100002364: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002368: 910e4108    	add	x8, x8, #0x390
10000236c: 3dc00100    	ldr	q0, [x8]
100002370: 3d800260    	str	q0, [x19]
100002374: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100002378: a9424ff4    	ldp	x20, x19, [sp, #0x20]
10000237c: a94157f6    	ldp	x22, x21, [sp, #0x10]
100002380: a8c45ff8    	ldp	x24, x23, [sp], #0x40
100002384: d65f03c0    	ret
100002388: 52800288    	mov	w8, #0x14               ; =20
10000238c: 79001268    	strh	w8, [x19, #0x8]
100002390: 17fffff9    	b	0x100002374 <_posix.write+0x144>

0000000100002394 <_output_emitted.main_module.pushint_event.__koru_handler_impl>:
100002394: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
100002398: 910003fd    	mov	x29, sp
10000239c: 900002c8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000023a0: b40001e0    	cbz	x0, 0x1000023dc <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x48>
1000023a4: 12003c09    	and	w9, w0, #0xffff
1000023a8: 529999aa    	mov	w10, #0xcccd            ; =52429
1000023ac: 1b0a7d29    	mul	w9, w9, w10
1000023b0: 53137d29    	lsr	w9, w9, #19
1000023b4: 5280014a    	mov	w10, #0xa               ; =10
1000023b8: 1b0a812b    	msub	w11, w9, w10, w0
1000023bc: 321c056b    	orr	w11, w11, #0x30
1000023c0: 92403d6b    	and	x11, x11, #0xffff
1000023c4: 900002cc    	adrp	x12, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000023c8: f9017d8b    	str	x11, [x12, #0x2f8]
1000023cc: f100281f    	cmp	x0, #0xa
1000023d0: 540001a2    	b.hs	0x100002404 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x70>
1000023d4: 52800029    	mov	w9, #0x1                ; =1
1000023d8: 14000030    	b	0x100002498 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x104>
1000023dc: f9414109    	ldr	x9, [x8, #0x280]
1000023e0: d346fd2a    	lsr	x10, x9, #6
1000023e4: f109c55f    	cmp	x10, #0x271
1000023e8: 54000b22    	b.hs	0x10000254c <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b8>
1000023ec: d000004a    	adrp	x10, 0x10000c000 <dyld_stub_binder+0x10000c000>
1000023f0: 9102014a    	add	x10, x10, #0x80
1000023f4: 5280060b    	mov	w11, #0x30              ; =48
1000023f8: f829794b    	str	x11, [x10, x9, lsl #3]
1000023fc: 91000529    	add	x9, x9, #0x1
100002400: 14000050    	b	0x100002540 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1ac>
100002404: 5283334b    	mov	w11, #0x199a            ; =6554
100002408: 1b0b7d2b    	mul	w11, w9, w11
10000240c: 53107d6b    	lsr	w11, w11, #16
100002410: 1b0aa569    	msub	w9, w11, w10, w9
100002414: 321c0529    	orr	w9, w9, #0x30
100002418: 92403d29    	and	x9, x9, #0xffff
10000241c: 900002ca    	adrp	x10, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002420: f9018149    	str	x9, [x10, #0x300]
100002424: f101901f    	cmp	x0, #0x64
100002428: 54000062    	b.hs	0x100002434 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0xa0>
10000242c: 52800049    	mov	w9, #0x2                ; =2
100002430: 1400001a    	b	0x100002498 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x104>
100002434: 53023c09    	ubfx	w9, w0, #2, #14
100002438: 52828f6a    	mov	w10, #0x147b            ; =5243
10000243c: 1b0a7d29    	mul	w9, w9, w10
100002440: 53117d29    	lsr	w9, w9, #17
100002444: 528019aa    	mov	w10, #0xcd              ; =205
100002448: 1b0a7d2a    	mul	w10, w9, w10
10000244c: 530b3d4a    	ubfx	w10, w10, #11, #5
100002450: 5280014b    	mov	w11, #0xa               ; =10
100002454: 1b0ba549    	msub	w9, w10, w11, w9
100002458: 321c0529    	orr	w9, w9, #0x30
10000245c: 92401d29    	and	x9, x9, #0xff
100002460: 900002ca    	adrp	x10, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002464: f9018549    	str	x9, [x10, #0x308]
100002468: f10fa01f    	cmp	x0, #0x3e8
10000246c: 54000062    	b.hs	0x100002478 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0xe4>
100002470: 52800069    	mov	w9, #0x3                ; =3
100002474: 14000009    	b	0x100002498 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x104>
100002478: 53033c09    	ubfx	w9, w0, #3, #13
10000247c: 528418aa    	mov	w10, #0x20c5            ; =8389
100002480: 1b0a7d29    	mul	w9, w9, w10
100002484: 53147d29    	lsr	w9, w9, #20
100002488: 321c0529    	orr	w9, w9, #0x30
10000248c: 900002ca    	adrp	x10, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002490: f9018949    	str	x9, [x10, #0x310]
100002494: 52800089    	mov	w9, #0x4                ; =4
100002498: f941410a    	ldr	x10, [x8, #0x280]
10000249c: d346fd4b    	lsr	x11, x10, #6
1000024a0: f109c57f    	cmp	x11, #0x271
1000024a4: 54000542    	b.hs	0x10000254c <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b8>
1000024a8: 900002cb    	adrp	x11, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000024ac: 910a016b    	add	x11, x11, #0x280
1000024b0: 9100054d    	add	x13, x10, #0x1
1000024b4: f900016d    	str	x13, [x11]
1000024b8: f100052c    	subs	x12, x9, #0x1
1000024bc: 8b0c0d6c    	add	x12, x11, x12, lsl #3
1000024c0: f9403d8e    	ldr	x14, [x12, #0x78]
1000024c4: d000004c    	adrp	x12, 0x10000c000 <dyld_stub_binder+0x10000c000>
1000024c8: 9102018c    	add	x12, x12, #0x80
1000024cc: f82a798e    	str	x14, [x12, x10, lsl #3]
1000024d0: 540003a0    	b.eq	0x100002544 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b0>
1000024d4: 5293880e    	mov	w14, #0x9c40            ; =40000
1000024d8: eb0e01bf    	cmp	x13, x14
1000024dc: 54000380    	b.eq	0x10000254c <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b8>
1000024e0: 9100094e    	add	x14, x10, #0x2
1000024e4: f900016e    	str	x14, [x11]
1000024e8: f100092f    	subs	x15, x9, #0x2
1000024ec: 8b0f0d6f    	add	x15, x11, x15, lsl #3
1000024f0: f9403def    	ldr	x15, [x15, #0x78]
1000024f4: f82d798f    	str	x15, [x12, x13, lsl #3]
1000024f8: 54000260    	b.eq	0x100002544 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b0>
1000024fc: 5293880d    	mov	w13, #0x9c40            ; =40000
100002500: eb0d01df    	cmp	x14, x13
100002504: 54000240    	b.eq	0x10000254c <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b8>
100002508: 91000d4d    	add	x13, x10, #0x3
10000250c: f900016d    	str	x13, [x11]
100002510: f1000d2f    	subs	x15, x9, #0x3
100002514: 8b0f0d6f    	add	x15, x11, x15, lsl #3
100002518: f9403def    	ldr	x15, [x15, #0x78]
10000251c: f82e798f    	str	x15, [x12, x14, lsl #3]
100002520: 54000120    	b.eq	0x100002544 <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b0>
100002524: 5293880e    	mov	w14, #0x9c40            ; =40000
100002528: eb0e01bf    	cmp	x13, x14
10000252c: 54000100    	b.eq	0x10000254c <_output_emitted.main_module.pushint_event.__koru_handler_impl+0x1b8>
100002530: 8b090d69    	add	x9, x11, x9, lsl #3
100002534: f9402d29    	ldr	x9, [x9, #0x58]
100002538: f82d7989    	str	x9, [x12, x13, lsl #3]
10000253c: 91001149    	add	x9, x10, #0x4
100002540: f9014109    	str	x9, [x8, #0x280]
100002544: a8c17bfd    	ldp	x29, x30, [sp], #0x10
100002548: d65f03c0    	ret
10000254c: b0000000    	adrp	x0, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002550: 91138400    	add	x0, x0, #0x4e1
100002554: 528011e1    	mov	w1, #0x8f               ; =143
100002558: 940001b7    	bl	0x100002c34 <_debug.simple_panic.call>

000000010000255c <_Io.Writer.fixedDrain>:
10000255c: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
100002560: a90167fa    	stp	x26, x25, [sp, #0x10]
100002564: a9025ff8    	stp	x24, x23, [sp, #0x20]
100002568: a90357f6    	stp	x22, x21, [sp, #0x30]
10000256c: a9044ff4    	stp	x20, x19, [sp, #0x40]
100002570: a9057bfd    	stp	x29, x30, [sp, #0x50]
100002574: 910143fd    	add	x29, sp, #0x50
100002578: aa0803f3    	mov	x19, x8
10000257c: b40007e2    	cbz	x2, 0x100002678 <_Io.Writer.fixedDrain+0x11c>
100002580: aa0103f5    	mov	x21, x1
100002584: aa0003f4    	mov	x20, x0
100002588: f1000457    	subs	x23, x2, #0x1
10000258c: 540006e0    	b.eq	0x100002668 <_Io.Writer.fixedDrain+0x10c>
100002590: f9400e88    	ldr	x8, [x20, #0x18]
100002594: 910022b8    	add	x24, x21, #0x8
100002598: aa1703f9    	mov	x25, x23
10000259c: a97feb01    	ldp	x1, x26, [x24, #-0x8]
1000025a0: a940aa89    	ldp	x9, x10, [x20, #0x8]
1000025a4: cb08015b    	sub	x27, x10, x8
1000025a8: eb1b035f    	cmp	x26, x27
1000025ac: 9a9b3356    	csel	x22, x26, x27, lo
1000025b0: 8b080120    	add	x0, x9, x8
1000025b4: aa1603e2    	mov	x2, x22
1000025b8: 940002e7    	bl	0x100003154 <dyld_stub_binder+0x100003154>
1000025bc: f9400e88    	ldr	x8, [x20, #0x18]
1000025c0: 8b160108    	add	x8, x8, x22
1000025c4: f9000e88    	str	x8, [x20, #0x18]
1000025c8: eb1b035f    	cmp	x26, x27
1000025cc: 54000448    	b.hi	0x100002654 <_Io.Writer.fixedDrain+0xf8>
1000025d0: 91004318    	add	x24, x24, #0x10
1000025d4: f1000739    	subs	x25, x25, #0x1
1000025d8: 54fffe21    	b.ne	0x10000259c <_Io.Writer.fixedDrain+0x40>
1000025dc: 8b1712a9    	add	x9, x21, x23, lsl #4
1000025e0: f9400538    	ldr	x24, [x9, #0x8]
1000025e4: b40004b8    	cbz	x24, 0x100002678 <_Io.Writer.fixedDrain+0x11c>
1000025e8: f9400135    	ldr	x21, [x9]
1000025ec: a940aa89    	ldp	x9, x10, [x20, #0x8]
1000025f0: 8b080136    	add	x22, x9, x8
1000025f4: cb080157    	sub	x23, x10, x8
1000025f8: f100071f    	cmp	x24, #0x1
1000025fc: 54000121    	b.ne	0x100002620 <_Io.Writer.fixedDrain+0xc4>
100002600: 394002a1    	ldrb	w1, [x21]
100002604: aa1603e0    	mov	x0, x22
100002608: aa1703e2    	mov	x2, x23
10000260c: 940002d5    	bl	0x100003160 <dyld_stub_binder+0x100003160>
100002610: f9400e88    	ldr	x8, [x20, #0x18]
100002614: 8b170108    	add	x8, x8, x23
100002618: f9000e88    	str	x8, [x20, #0x18]
10000261c: 1400000e    	b	0x100002654 <_Io.Writer.fixedDrain+0xf8>
100002620: eb1802f9    	subs	x25, x23, x24
100002624: 9a978317    	csel	x23, x24, x23, hi
100002628: aa1603e0    	mov	x0, x22
10000262c: aa1503e1    	mov	x1, x21
100002630: aa1703e2    	mov	x2, x23
100002634: 940002c8    	bl	0x100003154 <dyld_stub_binder+0x100003154>
100002638: f9400e88    	ldr	x8, [x20, #0x18]
10000263c: 8b170108    	add	x8, x8, x23
100002640: f9000e88    	str	x8, [x20, #0x18]
100002644: 8b1802d6    	add	x22, x22, x24
100002648: aa1903f7    	mov	x23, x25
10000264c: ab19031f    	cmn	x24, x25
100002650: 54fffe83    	b.lo	0x100002620 <_Io.Writer.fixedDrain+0xc4>
100002654: b0000008    	adrp	x8, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002658: 9111c108    	add	x8, x8, #0x470
10000265c: 3dc00100    	ldr	q0, [x8]
100002660: 3d800260    	str	q0, [x19]
100002664: 14000006    	b	0x10000267c <_Io.Writer.fixedDrain+0x120>
100002668: f9400e88    	ldr	x8, [x20, #0x18]
10000266c: 8b1712a9    	add	x9, x21, x23, lsl #4
100002670: f9400538    	ldr	x24, [x9, #0x8]
100002674: b5fffbb8    	cbnz	x24, 0x1000025e8 <_Io.Writer.fixedDrain+0x8c>
100002678: a9007e7f    	stp	xzr, xzr, [x19]
10000267c: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100002680: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100002684: a94357f6    	ldp	x22, x21, [sp, #0x30]
100002688: a9425ff8    	ldp	x24, x23, [sp, #0x20]
10000268c: a94167fa    	ldp	x26, x25, [sp, #0x10]
100002690: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100002694: d65f03c0    	ret

0000000100002698 <_Io.Writer.unimplementedSendFile>:
100002698: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
10000269c: 910003fd    	mov	x29, sp
1000026a0: b0000009    	adrp	x9, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000026a4: 91118129    	add	x9, x9, #0x460
1000026a8: 3dc00120    	ldr	q0, [x9]
1000026ac: 3d800100    	str	q0, [x8]
1000026b0: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000026b4: d65f03c0    	ret

00000001000026b8 <_Io.Writer.noopFlush>:
1000026b8: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000026bc: 910003fd    	mov	x29, sp
1000026c0: 52800000    	mov	w0, #0x0                ; =0
1000026c4: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000026c8: d65f03c0    	ret

00000001000026cc <_Io.Writer.failingRebase>:
1000026cc: a9bf7bfd    	stp	x29, x30, [sp, #-0x10]!
1000026d0: 910003fd    	mov	x29, sp
1000026d4: 52800040    	mov	w0, #0x2                ; =2
1000026d8: a8c17bfd    	ldp	x29, x30, [sp], #0x10
1000026dc: d65f03c0    	ret

00000001000026e0 <_output_emitted.main_module.psstep_event.__koru_handler_impl>:
1000026e0: a9ba6ffc    	stp	x28, x27, [sp, #-0x60]!
1000026e4: a90167fa    	stp	x26, x25, [sp, #0x10]
1000026e8: a9025ff8    	stp	x24, x23, [sp, #0x20]
1000026ec: a90357f6    	stp	x22, x21, [sp, #0x30]
1000026f0: a9044ff4    	stp	x20, x19, [sp, #0x40]
1000026f4: a9057bfd    	stp	x29, x30, [sp, #0x50]
1000026f8: 910143fd    	add	x29, sp, #0x50
1000026fc: d346fc08    	lsr	x8, x0, #6
100002700: f109c11f    	cmp	x8, #0x270
100002704: 54002908    	b.hi	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002708: d0000053    	adrp	x19, 0x10000c000 <dyld_stub_binder+0x10000c000>
10000270c: 91020273    	add	x19, x19, #0x80
100002710: 900002da    	adrp	x26, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002714: 52938815    	mov	w21, #0x9c40            ; =40000
100002718: 52800036    	mov	w22, #0x1               ; =1
10000271c: 52801070    	mov	w16, #0x83              ; =131
100002720: d291fcb9    	mov	x25, #0x8fe5            ; =36837
100002724: f2a25459    	movk	x25, #0x12a2, lsl #16
100002728: f2cbe639    	movk	x25, #0x5f31, lsl #32
10000272c: f2f12e19    	movk	x25, #0x8970, lsl #48
100002730: 529940e2    	mov	w2, #0xca07             ; =51719
100002734: 72a77342    	movk	w2, #0x3b9a, lsl #16
100002738: 900002d4    	adrp	x20, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
10000273c: 910a6294    	add	x20, x20, #0x298
100002740: d284c01b    	mov	x27, #0x2600            ; =9728
100002744: f2c0003b    	movk	x27, #0x1, lsl #32
100002748: 900002c4    	adrp	x4, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
10000274c: 900002d7    	adrp	x23, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002750: d280c018    	mov	x24, #0x600             ; =1536
100002754: f2c00038    	movk	x24, #0x1, lsl #32
100002758: f2e40018    	movk	x24, #0x2000, lsl #48
10000275c: 900002dc    	adrp	x28, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002760: 910a039c    	add	x28, x28, #0x280
100002764: 900002d1    	adrp	x17, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002768: 910a2231    	add	x17, x17, #0x288
10000276c: f8607a68    	ldr	x8, [x19, x0, lsl #3]
100002770: f1016d1f    	cmp	x8, #0x5b
100002774: 54000280    	b.eq	0x1000027c4 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0xe4>
100002778: f1008d1f    	cmp	x8, #0x23
10000277c: 54000541    	b.ne	0x100002824 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x144>
100002780: f9414348    	ldr	x8, [x26, #0x280]
100002784: eb08001f    	cmp	x0, x8
100002788: 5400088a    	b.ge	0x100002898 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x1b8>
10000278c: eb15001f    	cmp	x0, x21
100002790: 540024a0    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002794: f8607a69    	ldr	x9, [x19, x0, lsl #3]
100002798: f100293f    	cmp	x9, #0xa
10000279c: 54001380    	b.eq	0x100002a0c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x32c>
1000027a0: 91000400    	add	x0, x0, #0x1
1000027a4: eb00011f    	cmp	x8, x0
1000027a8: 54ffff21    	b.ne	0x10000278c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0xac>
1000027ac: d2800009    	mov	x9, #0x0                ; =0
1000027b0: 8b080120    	add	x0, x9, x8
1000027b4: eb08001f    	cmp	x0, x8
1000027b8: f9014c80    	str	x0, [x4, #0x298]
1000027bc: 5400132b    	b.lt	0x100002a20 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x340>
1000027c0: 14000112    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
1000027c4: 9100040a    	add	x10, x0, #0x1
1000027c8: f9414348    	ldr	x8, [x26, #0x280]
1000027cc: eb08015f    	cmp	x10, x8
1000027d0: 5400070a    	b.ge	0x1000028b0 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x1d0>
1000027d4: d2800009    	mov	x9, #0x0                ; =0
1000027d8: eb15015f    	cmp	x10, x21
1000027dc: 54002240    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
1000027e0: f86a7a6b    	ldr	x11, [x19, x10, lsl #3]
1000027e4: f101757f    	cmp	x11, #0x5d
1000027e8: 54001380    	b.eq	0x100002a58 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x378>
1000027ec: 9b102d29    	madd	x9, x9, x16, x11
1000027f0: 9b597d2b    	smulh	x11, x9, x25
1000027f4: 8b09016b    	add	x11, x11, x9
1000027f8: 935dfd6c    	asr	x12, x11, #29
1000027fc: 8b4bfd8b    	add	x11, x12, x11, lsr #63
100002800: 9b02a569    	msub	x9, x11, x2, x9
100002804: 9100054a    	add	x10, x10, #0x1
100002808: eb0a011f    	cmp	x8, x10
10000280c: 54fffe61    	b.ne	0x1000027d8 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0xf8>
100002810: d280000b    	mov	x11, #0x0               ; =0
100002814: 8b08016a    	add	x10, x11, x8
100002818: eb08015f    	cmp	x10, x8
10000281c: 5400054b    	b.lt	0x1000028c4 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x1e4>
100002820: 14000092    	b	0x100002a68 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x388>
100002824: f9414348    	ldr	x8, [x26, #0x280]
100002828: eb08001f    	cmp	x0, x8
10000282c: 540002ca    	b.ge	0x100002884 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x1a4>
100002830: f94152ea    	ldr	x10, [x23, #0x2a0]
100002834: eb15001f    	cmp	x0, x21
100002838: 9a958009    	csel	x9, x0, x21, hi
10000283c: eb00013f    	cmp	x9, x0
100002840: 54001f20    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002844: f8607a6b    	ldr	x11, [x19, x0, lsl #3]
100002848: f100f57f    	cmp	x11, #0x3d
10000284c: 9acb22cc    	lsl	x12, x22, x11
100002850: 8a18018c    	and	x12, x12, x24
100002854: fa409984    	ccmp	x12, #0x0, #0x4, ls
100002858: 54000561    	b.ne	0x100002904 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x224>
10000285c: 91000400    	add	x0, x0, #0x1
100002860: 9b102d4a    	madd	x10, x10, x16, x11
100002864: 9b597d4b    	smulh	x11, x10, x25
100002868: 8b0a016b    	add	x11, x11, x10
10000286c: 935dfd6c    	asr	x12, x11, #29
100002870: 8b4bfd8b    	add	x11, x12, x11, lsr #63
100002874: 9b02a96a    	msub	x10, x11, x2, x10
100002878: eb00011f    	cmp	x8, x0
10000287c: 54fffe01    	b.ne	0x10000283c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x15c>
100002880: aa0803e0    	mov	x0, x8
100002884: a900023f    	stp	xzr, x0, [x17]
100002888: f9414c80    	ldr	x0, [x4, #0x298]
10000288c: eb08001f    	cmp	x0, x8
100002890: 5400180b    	b.lt	0x100002b90 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x4b0>
100002894: 140000dd    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002898: d2800009    	mov	x9, #0x0                ; =0
10000289c: 8b000120    	add	x0, x9, x0
1000028a0: eb08001f    	cmp	x0, x8
1000028a4: f9014c80    	str	x0, [x4, #0x298]
1000028a8: 54000bcb    	b.lt	0x100002a20 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x340>
1000028ac: 140000d7    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
1000028b0: d2800009    	mov	x9, #0x0                ; =0
1000028b4: d280000b    	mov	x11, #0x0               ; =0
1000028b8: 8b0a016a    	add	x10, x11, x10
1000028bc: eb08015f    	cmp	x10, x8
1000028c0: 54000d4a    	b.ge	0x100002a68 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x388>
1000028c4: eb15015f    	cmp	x10, x21
1000028c8: 9a95814b    	csel	x11, x10, x21, hi
1000028cc: eb0a017f    	cmp	x11, x10
1000028d0: 54001aa0    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
1000028d4: f86a7a6c    	ldr	x12, [x19, x10, lsl #3]
1000028d8: f100299f    	cmp	x12, #0xa
1000028dc: 54000d20    	b.eq	0x100002a80 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x3a0>
1000028e0: 9100054a    	add	x10, x10, #0x1
1000028e4: eb0a011f    	cmp	x8, x10
1000028e8: 54ffff21    	b.ne	0x1000028cc <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x1ec>
1000028ec: d280000b    	mov	x11, #0x0               ; =0
1000028f0: 8b080160    	add	x0, x11, x8
1000028f4: eb08001f    	cmp	x0, x8
1000028f8: a9002680    	stp	x0, x9, [x20]
1000028fc: 54000ccb    	b.lt	0x100002a94 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x3b4>
100002900: 140000c2    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002904: f9001e8a    	str	x10, [x20, #0x38]
100002908: f9000280    	str	x0, [x20]
10000290c: eb08001f    	cmp	x0, x8
100002910: 5400018a    	b.ge	0x100002940 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x260>
100002914: eb15001f    	cmp	x0, x21
100002918: 54001860    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
10000291c: f8607a69    	ldr	x9, [x19, x0, lsl #3]
100002920: f100813f    	cmp	x9, #0x20
100002924: fa491924    	ccmp	x9, #0x9, #0x4, ne
100002928: 540000c1    	b.ne	0x100002940 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x260>
10000292c: 91000400    	add	x0, x0, #0x1
100002930: f9014c80    	str	x0, [x4, #0x298]
100002934: eb00011f    	cmp	x8, x0
100002938: 54fffee1    	b.ne	0x100002914 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x234>
10000293c: 14000019    	b	0x1000029a0 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x2c0>
100002940: eb08001f    	cmp	x0, x8
100002944: 5400012a    	b.ge	0x100002968 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x288>
100002948: d346fc09    	lsr	x9, x0, #6
10000294c: f109c53f    	cmp	x9, #0x271
100002950: 540016a2    	b.hs	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002954: f8607a69    	ldr	x9, [x19, x0, lsl #3]
100002958: f100f53f    	cmp	x9, #0x3d
10000295c: 54000061    	b.ne	0x100002968 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x288>
100002960: 91000400    	add	x0, x0, #0x1
100002964: f9014c80    	str	x0, [x4, #0x298]
100002968: eb08001f    	cmp	x0, x8
10000296c: 540001ca    	b.ge	0x1000029a4 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x2c4>
100002970: eb15001f    	cmp	x0, x21
100002974: 9a958009    	csel	x9, x0, x21, hi
100002978: eb00013f    	cmp	x9, x0
10000297c: 54001540    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002980: f8607a6a    	ldr	x10, [x19, x0, lsl #3]
100002984: f100815f    	cmp	x10, #0x20
100002988: fa491944    	ccmp	x10, #0x9, #0x4, ne
10000298c: 540000c1    	b.ne	0x1000029a4 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x2c4>
100002990: 91000400    	add	x0, x0, #0x1
100002994: f9014c80    	str	x0, [x4, #0x298]
100002998: eb00011f    	cmp	x8, x0
10000299c: 54fffee1    	b.ne	0x100002978 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x298>
1000029a0: aa0803e0    	mov	x0, x8
1000029a4: 940000e5    	bl	0x100002d38 <_output_emitted.main_module.parseval_event.__koru_handler_impl>
1000029a8: f9400b89    	ldr	x9, [x28, #0x10]
1000029ac: f9000f89    	str	x9, [x28, #0x18]
1000029b0: f9400388    	ldr	x8, [x28]
1000029b4: eb08013f    	cmp	x9, x8
1000029b8: 540008aa    	b.ge	0x100002acc <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x3ec>
1000029bc: eb15013f    	cmp	x9, x21
1000029c0: 9a95812a    	csel	x10, x9, x21, hi
1000029c4: 52801070    	mov	w16, #0x83              ; =131
1000029c8: 529940e2    	mov	w2, #0xca07             ; =51719
1000029cc: 72a77342    	movk	w2, #0x3b9a, lsl #16
1000029d0: 900002c4    	adrp	x4, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000029d4: 900002d1    	adrp	x17, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000029d8: 910a2231    	add	x17, x17, #0x288
1000029dc: eb09015f    	cmp	x10, x9
1000029e0: 54001220    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
1000029e4: f8697a6b    	ldr	x11, [x19, x9, lsl #3]
1000029e8: f100297f    	cmp	x11, #0xa
1000029ec: 54000800    	b.eq	0x100002aec <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x40c>
1000029f0: 91000529    	add	x9, x9, #0x1
1000029f4: f9014c89    	str	x9, [x4, #0x298]
1000029f8: eb09011f    	cmp	x8, x9
1000029fc: 54ffff01    	b.ne	0x1000029dc <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x2fc>
100002a00: d280000a    	mov	x10, #0x0               ; =0
100002a04: aa0803e9    	mov	x9, x8
100002a08: 1400003a    	b	0x100002af0 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x410>
100002a0c: 52800029    	mov	w9, #0x1                ; =1
100002a10: 8b000120    	add	x0, x9, x0
100002a14: eb08001f    	cmp	x0, x8
100002a18: f9014c80    	str	x0, [x4, #0x298]
100002a1c: 54000f6a    	b.ge	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002a20: eb15001f    	cmp	x0, x21
100002a24: 9a958009    	csel	x9, x0, x21, hi
100002a28: eb00013f    	cmp	x9, x0
100002a2c: 54000fc0    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002a30: f8607a6a    	ldr	x10, [x19, x0, lsl #3]
100002a34: f100815f    	cmp	x10, #0x20
100002a38: 9aca22ca    	lsl	x10, x22, x10
100002a3c: 8a1b014a    	and	x10, x10, x27
100002a40: fa409944    	ccmp	x10, #0x0, #0x4, ls
100002a44: 54ffe940    	b.eq	0x10000276c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x8c>
100002a48: 91000400    	add	x0, x0, #0x1
100002a4c: eb08001f    	cmp	x0, x8
100002a50: 54fffecb    	b.lt	0x100002a28 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x348>
100002a54: 1400006d    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002a58: 5280002b    	mov	w11, #0x1               ; =1
100002a5c: 8b0a016a    	add	x10, x11, x10
100002a60: eb08015f    	cmp	x10, x8
100002a64: 54fff30b    	b.lt	0x1000028c4 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x1e4>
100002a68: d280000b    	mov	x11, #0x0               ; =0
100002a6c: 8b0a0160    	add	x0, x11, x10
100002a70: eb08001f    	cmp	x0, x8
100002a74: a9002680    	stp	x0, x9, [x20]
100002a78: 540000eb    	b.lt	0x100002a94 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x3b4>
100002a7c: 14000063    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002a80: 5280002b    	mov	w11, #0x1               ; =1
100002a84: 8b0a0160    	add	x0, x11, x10
100002a88: eb08001f    	cmp	x0, x8
100002a8c: a9002680    	stp	x0, x9, [x20]
100002a90: 54000bca    	b.ge	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002a94: eb15001f    	cmp	x0, x21
100002a98: 9a958009    	csel	x9, x0, x21, hi
100002a9c: eb00013f    	cmp	x9, x0
100002aa0: 54000c20    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002aa4: f8607a6a    	ldr	x10, [x19, x0, lsl #3]
100002aa8: f100815f    	cmp	x10, #0x20
100002aac: 9aca22ca    	lsl	x10, x22, x10
100002ab0: 8a1b014a    	and	x10, x10, x27
100002ab4: fa409944    	ccmp	x10, #0x0, #0x4, ls
100002ab8: 54ffe5a0    	b.eq	0x10000276c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x8c>
100002abc: 91000400    	add	x0, x0, #0x1
100002ac0: eb08001f    	cmp	x0, x8
100002ac4: 54fffecb    	b.lt	0x100002a9c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x3bc>
100002ac8: 14000050    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002acc: d280000a    	mov	x10, #0x0               ; =0
100002ad0: 52801070    	mov	w16, #0x83              ; =131
100002ad4: 529940e2    	mov	w2, #0xca07             ; =51719
100002ad8: 72a77342    	movk	w2, #0x3b9a, lsl #16
100002adc: 900002c4    	adrp	x4, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002ae0: 900002d1    	adrp	x17, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002ae4: 910a2231    	add	x17, x17, #0x288
100002ae8: 14000002    	b	0x100002af0 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x410>
100002aec: 5280002a    	mov	w10, #0x1               ; =1
100002af0: 8b090140    	add	x0, x10, x9
100002af4: eb08001f    	cmp	x0, x8
100002af8: f9000a20    	str	x0, [x17, #0x10]
100002afc: f9400229    	ldr	x9, [x17]
100002b00: a9442a2b    	ldp	x11, x10, [x17, #0x40]
100002b04: cb0a0129    	sub	x9, x9, x10
100002b08: 8b0a0d29    	add	x9, x9, x10, lsl #3
100002b0c: 8b0b0129    	add	x9, x9, x11
100002b10: 9b597d2a    	smulh	x10, x9, x25
100002b14: 8b09014a    	add	x10, x10, x9
100002b18: 935dfd4b    	asr	x11, x10, #29
100002b1c: 8b4afd6a    	add	x10, x11, x10, lsr #63
100002b20: a942322b    	ldp	x11, x12, [x17, #0x20]
100002b24: 9100056b    	add	x11, x11, #0x1
100002b28: 9b02a549    	msub	x9, x10, x2, x9
100002b2c: cb0c0129    	sub	x9, x9, x12
100002b30: 8b0c1529    	add	x9, x9, x12, lsl #5
100002b34: 9b597d2a    	smulh	x10, x9, x25
100002b38: 8b09014a    	add	x10, x10, x9
100002b3c: 935dfd4c    	asr	x12, x10, #29
100002b40: 8b4afd8a    	add	x10, x12, x10, lsr #63
100002b44: 9b02a549    	msub	x9, x10, x2, x9
100002b48: a902262b    	stp	x11, x9, [x17, #0x20]
100002b4c: 540001ca    	b.ge	0x100002b84 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x4a4>
100002b50: eb15001f    	cmp	x0, x21
100002b54: 9a958009    	csel	x9, x0, x21, hi
100002b58: eb00013f    	cmp	x9, x0
100002b5c: 54000640    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002b60: f8607a6a    	ldr	x10, [x19, x0, lsl #3]
100002b64: f100815f    	cmp	x10, #0x20
100002b68: 9aca22ca    	lsl	x10, x22, x10
100002b6c: 8a1b014a    	and	x10, x10, x27
100002b70: fa409944    	ccmp	x10, #0x0, #0x4, ls
100002b74: 540002a0    	b.eq	0x100002bc8 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x4e8>
100002b78: 91000400    	add	x0, x0, #0x1
100002b7c: eb08001f    	cmp	x0, x8
100002b80: 54fffecb    	b.lt	0x100002b58 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x478>
100002b84: f9414c80    	ldr	x0, [x4, #0x298]
100002b88: eb08001f    	cmp	x0, x8
100002b8c: 540003ea    	b.ge	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002b90: eb15001f    	cmp	x0, x21
100002b94: 9a958009    	csel	x9, x0, x21, hi
100002b98: eb00013f    	cmp	x9, x0
100002b9c: 54000440    	b.eq	0x100002c24 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x544>
100002ba0: f8607a6a    	ldr	x10, [x19, x0, lsl #3]
100002ba4: f100815f    	cmp	x10, #0x20
100002ba8: 9aca22ca    	lsl	x10, x22, x10
100002bac: 8a1b014a    	and	x10, x10, x27
100002bb0: fa409944    	ccmp	x10, #0x0, #0x4, ls
100002bb4: 54ffddc0    	b.eq	0x10000276c <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x8c>
100002bb8: 91000400    	add	x0, x0, #0x1
100002bbc: eb00011f    	cmp	x8, x0
100002bc0: 54fffec1    	b.ne	0x100002b98 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x4b8>
100002bc4: 14000011    	b	0x100002c08 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x528>
100002bc8: aa0403f8    	mov	x24, x4
100002bcc: aa1103f7    	mov	x23, x17
100002bd0: 97fffec4    	bl	0x1000026e0 <_output_emitted.main_module.psstep_event.__koru_handler_impl>
100002bd4: aa1703f1    	mov	x17, x23
100002bd8: aa1803e4    	mov	x4, x24
100002bdc: 529940e2    	mov	w2, #0xca07             ; =51719
100002be0: 72a77342    	movk	w2, #0x3b9a, lsl #16
100002be4: d280c018    	mov	x24, #0x600             ; =1536
100002be8: f2c00038    	movk	x24, #0x1, lsl #32
100002bec: f2e40018    	movk	x24, #0x2000, lsl #48
100002bf0: 52801070    	mov	w16, #0x83              ; =131
100002bf4: 900002d7    	adrp	x23, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002bf8: f9414348    	ldr	x8, [x26, #0x280]
100002bfc: f9414c80    	ldr	x0, [x4, #0x298]
100002c00: eb08001f    	cmp	x0, x8
100002c04: 54fffc6b    	b.lt	0x100002b90 <_output_emitted.main_module.psstep_event.__koru_handler_impl+0x4b0>
100002c08: a9457bfd    	ldp	x29, x30, [sp, #0x50]
100002c0c: a9444ff4    	ldp	x20, x19, [sp, #0x40]
100002c10: a94357f6    	ldp	x22, x21, [sp, #0x30]
100002c14: a9425ff8    	ldp	x24, x23, [sp, #0x20]
100002c18: a94167fa    	ldp	x26, x25, [sp, #0x10]
100002c1c: a8c66ffc    	ldp	x28, x27, [sp], #0x60
100002c20: d65f03c0    	ret
100002c24: b0000000    	adrp	x0, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100002c28: 91138400    	add	x0, x0, #0x4e1
100002c2c: 528011e1    	mov	w1, #0x8f               ; =143
100002c30: 94000001    	bl	0x100002c34 <_debug.simple_panic.call>

0000000100002c34 <_debug.simple_panic.call>:
100002c34: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100002c38: a9017bfd    	stp	x29, x30, [sp, #0x10]
100002c3c: 910043fd    	add	x29, sp, #0x10
100002c40: aa0103f3    	mov	x19, x1
100002c44: aa0003f4    	mov	x20, x0
100002c48: 94000006    	bl	0x100002c60 <_debug.lockStdErr>
100002c4c: 52800040    	mov	w0, #0x2                ; =2
100002c50: aa1403e1    	mov	x1, x20
100002c54: aa1303e2    	mov	x2, x19
100002c58: 9400001f    	bl	0x100002cd4 <_fs.File.writeAll>
100002c5c: d4200020    	brk	#0x1

0000000100002c60 <_debug.lockStdErr>:
100002c60: d10103ff    	sub	sp, sp, #0x40
100002c64: a90157f6    	stp	x22, x21, [sp, #0x10]
100002c68: a9024ff4    	stp	x20, x19, [sp, #0x20]
100002c6c: a9037bfd    	stp	x29, x30, [sp, #0x30]
100002c70: 9100c3fd    	add	x29, sp, #0x30
100002c74: 910023e1    	add	x1, sp, #0x8
100002c78: d2800000    	mov	x0, #0x0                ; =0
100002c7c: 94000145    	bl	0x100003190 <dyld_stub_binder+0x100003190>
100002c80: f94007f4    	ldr	x20, [sp, #0x8]
100002c84: d0000048    	adrp	x8, 0x10000c000 <dyld_stub_binder+0x10000c000>
100002c88: f9403508    	ldr	x8, [x8, #0x68]
100002c8c: d0000053    	adrp	x19, 0x10000c000 <dyld_stub_binder+0x10000c000>
100002c90: eb14011f    	cmp	x8, x20
100002c94: 54000081    	b.ne	0x100002ca4 <_debug.lockStdErr+0x44>
100002c98: f9403a68    	ldr	x8, [x19, #0x70]
100002c9c: 91000508    	add	x8, x8, #0x1
100002ca0: 14000007    	b	0x100002cbc <_debug.lockStdErr+0x5c>
100002ca4: d0000055    	adrp	x21, 0x10000c000 <dyld_stub_binder+0x10000c000>
100002ca8: 9101a2b5    	add	x21, x21, #0x68
100002cac: 910042a0    	add	x0, x21, #0x10
100002cb0: 94000135    	bl	0x100003184 <dyld_stub_binder+0x100003184>
100002cb4: f90002b4    	str	x20, [x21]
100002cb8: 52800028    	mov	w8, #0x1                ; =1
100002cbc: f9003a68    	str	x8, [x19, #0x70]
100002cc0: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100002cc4: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100002cc8: a94157f6    	ldp	x22, x21, [sp, #0x10]
100002ccc: 910103ff    	add	sp, sp, #0x40
100002cd0: d65f03c0    	ret

0000000100002cd4 <_fs.File.writeAll>:
100002cd4: d10103ff    	sub	sp, sp, #0x40
100002cd8: a90157f6    	stp	x22, x21, [sp, #0x10]
100002cdc: a9024ff4    	stp	x20, x19, [sp, #0x20]
100002ce0: a9037bfd    	stp	x29, x30, [sp, #0x30]
100002ce4: 9100c3fd    	add	x29, sp, #0x30
100002ce8: aa0203f3    	mov	x19, x2
100002cec: aa0103f4    	mov	x20, x1
100002cf0: aa0003f5    	mov	x21, x0
100002cf4: d2800016    	mov	x22, #0x0               ; =0
100002cf8: cb160263    	sub	x3, x19, x22
100002cfc: 910003e0    	mov	x0, sp
100002d00: 8b160282    	add	x2, x20, x22
100002d04: aa1503e1    	mov	x1, x21
100002d08: 97fffd4a    	bl	0x100002230 <_posix.write>
100002d0c: f94003e8    	ldr	x8, [sp]
100002d10: 794013e9    	ldrh	w9, [sp, #0x8]
100002d14: 8b160116    	add	x22, x8, x22
100002d18: 7100013f    	cmp	w9, #0x0
100002d1c: fa5302c2    	ccmp	x22, x19, #0x2, eq
100002d20: 54fffec3    	b.lo	0x100002cf8 <_fs.File.writeAll+0x24>
100002d24: a9437bfd    	ldp	x29, x30, [sp, #0x30]
100002d28: a9424ff4    	ldp	x20, x19, [sp, #0x20]
100002d2c: a94157f6    	ldp	x22, x21, [sp, #0x10]
100002d30: 910103ff    	add	sp, sp, #0x40
100002d34: d65f03c0    	ret

0000000100002d38 <_output_emitted.main_module.parseval_event.__koru_handler_impl>:
100002d38: a9bc5ff8    	stp	x24, x23, [sp, #-0x40]!
100002d3c: a90157f6    	stp	x22, x21, [sp, #0x10]
100002d40: a9024ff4    	stp	x20, x19, [sp, #0x20]
100002d44: a9037bfd    	stp	x29, x30, [sp, #0x30]
100002d48: 9100c3fd    	add	x29, sp, #0x30
100002d4c: 900002c8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002d50: f9414109    	ldr	x9, [x8, #0x280]
100002d54: eb09001f    	cmp	x0, x9
100002d58: 5400028a    	b.ge	0x100002da8 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x70>
100002d5c: d346fc08    	lsr	x8, x0, #6
100002d60: f109c51f    	cmp	x8, #0x271
100002d64: 54001b42    	b.hs	0x1000030cc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x394>
100002d68: d0000053    	adrp	x19, 0x10000c000 <dyld_stub_binder+0x10000c000>
100002d6c: 91020273    	add	x19, x19, #0x80
100002d70: f8607a68    	ldr	x8, [x19, x0, lsl #3]
100002d74: f101691f    	cmp	x8, #0x5a
100002d78: 540001ed    	b.le	0x100002db4 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x7c>
100002d7c: f1016d1f    	cmp	x8, #0x5b
100002d80: 540004e0    	b.eq	0x100002e1c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0xe4>
100002d84: f101991f    	cmp	x8, #0x66
100002d88: 54000aa0    	b.eq	0x100002edc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1a4>
100002d8c: f101d11f    	cmp	x8, #0x74
100002d90: 54001221    	b.ne	0x100002fd4 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x29c>
100002d94: 52800028    	mov	w8, #0x1                ; =1
100002d98: 900002c9    	adrp	x9, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002d9c: f9014528    	str	x8, [x9, #0x288]
100002da0: 91001000    	add	x0, x0, #0x4
100002da4: 140000bf    	b	0x1000030a0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x368>
100002da8: 900002c8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002dac: f901451f    	str	xzr, [x8, #0x288]
100002db0: 140000bc    	b	0x1000030a0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x368>
100002db4: f100891f    	cmp	x8, #0x22
100002db8: 540009a0    	b.eq	0x100002eec <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1b4>
100002dbc: f100b51f    	cmp	x8, #0x2d
100002dc0: 540010a1    	b.ne	0x100002fd4 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x29c>
100002dc4: 91000400    	add	x0, x0, #0x1
100002dc8: eb09001f    	cmp	x0, x9
100002dcc: 5400130a    	b.ge	0x10000302c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2f4>
100002dd0: d2800008    	mov	x8, #0x0                ; =0
100002dd4: 5293880a    	mov	w10, #0x9c40            ; =40000
100002dd8: 5280014b    	mov	w11, #0xa               ; =10
100002ddc: eb0a001f    	cmp	x0, x10
100002de0: 54001760    	b.eq	0x1000030cc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x394>
100002de4: f8607a6c    	ldr	x12, [x19, x0, lsl #3]
100002de8: d100c18d    	sub	x13, x12, #0x30
100002dec: f1017d9f    	cmp	x12, #0x5f
100002df0: fa4919a0    	ccmp	x13, #0x9, #0x0, ne
100002df4: 540011e8    	b.hi	0x100003030 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2f8>
100002df8: 9b0b310d    	madd	x13, x8, x11, x12
100002dfc: d100c1ad    	sub	x13, x13, #0x30
100002e00: f1017d9f    	cmp	x12, #0x5f
100002e04: 9a8d0108    	csel	x8, x8, x13, eq
100002e08: 91000400    	add	x0, x0, #0x1
100002e0c: eb00013f    	cmp	x9, x0
100002e10: 54fffe61    	b.ne	0x100002ddc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0xa4>
100002e14: aa0903e0    	mov	x0, x9
100002e18: 14000086    	b	0x100003030 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2f8>
100002e1c: 91000400    	add	x0, x0, #0x1
100002e20: 528003b4    	mov	w20, #0x1d              ; =29
100002e24: eb09001f    	cmp	x0, x9
100002e28: 540012ea    	b.ge	0x100003084 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x34c>
100002e2c: 52938815    	mov	w21, #0x9c40            ; =40000
100002e30: d291fcb6    	mov	x22, #0x8fe5            ; =36837
100002e34: f2a25456    	movk	x22, #0x12a2, lsl #16
100002e38: f2cbe636    	movk	x22, #0x5f31, lsl #32
100002e3c: f2f12e16    	movk	x22, #0x8970, lsl #48
100002e40: 529940f7    	mov	w23, #0xca07            ; =51719
100002e44: 72a77357    	movk	w23, #0x3b9a, lsl #16
100002e48: 900002d8    	adrp	x24, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002e4c: 910a0318    	add	x24, x24, #0x280
100002e50: eb15001f    	cmp	x0, x21
100002e54: 9a95800a    	csel	x10, x0, x21, hi
100002e58: aa0003e8    	mov	x8, x0
100002e5c: 14000006    	b	0x100002e74 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x13c>
100002e60: f100b17f    	cmp	x11, #0x2c
100002e64: 540001c1    	b.ne	0x100002e9c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x164>
100002e68: 91000508    	add	x8, x8, #0x1
100002e6c: eb09011f    	cmp	x8, x9
100002e70: 5400104a    	b.ge	0x100003078 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x340>
100002e74: eb08015f    	cmp	x10, x8
100002e78: 540012a0    	b.eq	0x1000030cc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x394>
100002e7c: f8687a6b    	ldr	x11, [x19, x8, lsl #3]
100002e80: f100ad7f    	cmp	x11, #0x2b
100002e84: 54fffeec    	b.gt	0x100002e60 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x128>
100002e88: f100257f    	cmp	x11, #0x9
100002e8c: 54fffee0    	b.eq	0x100002e68 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x130>
100002e90: f100817f    	cmp	x11, #0x20
100002e94: 54fffea0    	b.eq	0x100002e68 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x130>
100002e98: 14000003    	b	0x100002ea4 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x16c>
100002e9c: f101757f    	cmp	x11, #0x5d
100002ea0: 540010e0    	b.eq	0x1000030bc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x384>
100002ea4: aa0803e0    	mov	x0, x8
100002ea8: 97ffffa4    	bl	0x100002d38 <_output_emitted.main_module.parseval_event.__koru_handler_impl>
100002eac: a940830a    	ldp	x10, x0, [x24, #0x8]
100002eb0: 8b142288    	add	x8, x20, x20, lsl #8
100002eb4: f9400309    	ldr	x9, [x24]
100002eb8: 8b080148    	add	x8, x10, x8
100002ebc: 9b567d0a    	smulh	x10, x8, x22
100002ec0: 8b08014a    	add	x10, x10, x8
100002ec4: 935dfd4b    	asr	x11, x10, #29
100002ec8: 8b4afd6a    	add	x10, x11, x10, lsr #63
100002ecc: 9b17a154    	msub	x20, x10, x23, x8
100002ed0: eb09001f    	cmp	x0, x9
100002ed4: 54fffbeb    	b.lt	0x100002e50 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x118>
100002ed8: 1400006b    	b	0x100003084 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x34c>
100002edc: 900002c8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100002ee0: f901451f    	str	xzr, [x8, #0x288]
100002ee4: 91001400    	add	x0, x0, #0x5
100002ee8: 1400006e    	b	0x1000030a0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x368>
100002eec: 91000408    	add	x8, x0, #0x1
100002ef0: eb09011f    	cmp	x8, x9
100002ef4: 5400096a    	b.ge	0x100003020 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2e8>
100002ef8: 5280022f    	mov	w15, #0x11              ; =17
100002efc: 5280002a    	mov	w10, #0x1               ; =1
100002f00: 5280106b    	mov	w11, #0x83              ; =131
100002f04: d291fcac    	mov	x12, #0x8fe5            ; =36837
100002f08: f2a2544c    	movk	x12, #0x12a2, lsl #16
100002f0c: f2cbe62c    	movk	x12, #0x5f31, lsl #32
100002f10: f2f12e0c    	movk	x12, #0x8970, lsl #48
100002f14: 529940ed    	mov	w13, #0xca07            ; =51719
100002f18: 72a7734d    	movk	w13, #0x3b9a, lsl #16
100002f1c: 529387ee    	mov	w14, #0x9c3f            ; =39999
100002f20: 1400000a    	b	0x100002f48 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x210>
100002f24: 9b0b45ef    	madd	x15, x15, x11, x17
100002f28: aa1003e8    	mov	x8, x16
100002f2c: 9b4c7df0    	smulh	x16, x15, x12
100002f30: 8b0f0210    	add	x16, x16, x15
100002f34: 935dfe11    	asr	x17, x16, #29
100002f38: 8b50fe30    	add	x16, x17, x16, lsr #63
100002f3c: 9b0dbe0f    	msub	x15, x16, x13, x15
100002f40: eb09011f    	cmp	x8, x9
100002f44: 54000a6a    	b.ge	0x100003090 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x358>
100002f48: d346fd10    	lsr	x16, x8, #6
100002f4c: f109c61f    	cmp	x16, #0x271
100002f50: 54000be2    	b.hs	0x1000030cc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x394>
100002f54: f8687a71    	ldr	x17, [x19, x8, lsl #3]
100002f58: f1008a3f    	cmp	x17, #0x22
100002f5c: 540009c0    	b.eq	0x100003094 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x35c>
100002f60: 91000510    	add	x16, x8, #0x1
100002f64: f101723f    	cmp	x17, #0x5c
100002f68: fa490200    	ccmp	x16, x9, #0x0, eq
100002f6c: 54fffdca    	b.ge	0x100002f24 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1ec>
100002f70: eb0e011f    	cmp	x8, x14
100002f74: 54000ac0    	b.eq	0x1000030cc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x394>
100002f78: f8707a70    	ldr	x16, [x19, x16, lsl #3]
100002f7c: 91000908    	add	x8, x8, #0x2
100002f80: 9b0b7def    	mul	x15, x15, x11
100002f84: f101b61f    	cmp	x16, #0x6d
100002f88: 540000ec    	b.gt	0x100002fa4 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x26c>
100002f8c: f1008a1f    	cmp	x16, #0x22
100002f90: 540001a0    	b.eq	0x100002fc4 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x28c>
100002f94: f101721f    	cmp	x16, #0x5c
100002f98: 54000121    	b.ne	0x100002fbc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x284>
100002f9c: 910171ef    	add	x15, x15, #0x5c
100002fa0: 17ffffe3    	b	0x100002f2c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1f4>
100002fa4: f101d21f    	cmp	x16, #0x74
100002fa8: 54000120    	b.eq	0x100002fcc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x294>
100002fac: f101ba1f    	cmp	x16, #0x6e
100002fb0: 54000061    	b.ne	0x100002fbc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x284>
100002fb4: 910029ef    	add	x15, x15, #0xa
100002fb8: 17ffffdd    	b	0x100002f2c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1f4>
100002fbc: 8b0f020f    	add	x15, x16, x15
100002fc0: 17ffffdb    	b	0x100002f2c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1f4>
100002fc4: 910089ef    	add	x15, x15, #0x22
100002fc8: 17ffffd9    	b	0x100002f2c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1f4>
100002fcc: 910025ef    	add	x15, x15, #0x9
100002fd0: 17ffffd7    	b	0x100002f2c <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x1f4>
100002fd4: d2800008    	mov	x8, #0x0                ; =0
100002fd8: 5293880a    	mov	w10, #0x9c40            ; =40000
100002fdc: 5280014b    	mov	w11, #0xa               ; =10
100002fe0: eb0a001f    	cmp	x0, x10
100002fe4: 54000740    	b.eq	0x1000030cc <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x394>
100002fe8: f8607a6c    	ldr	x12, [x19, x0, lsl #3]
100002fec: d100c18d    	sub	x13, x12, #0x30
100002ff0: f1017d9f    	cmp	x12, #0x5f
100002ff4: fa4919a0    	ccmp	x13, #0x9, #0x0, ne
100002ff8: 540001e8    	b.hi	0x100003034 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2fc>
100002ffc: 9b0b310d    	madd	x13, x8, x11, x12
100003000: d100c1ad    	sub	x13, x13, #0x30
100003004: f1017d9f    	cmp	x12, #0x5f
100003008: 9a8d0108    	csel	x8, x8, x13, eq
10000300c: 91000400    	add	x0, x0, #0x1
100003010: eb00013f    	cmp	x9, x0
100003014: 54fffe61    	b.ne	0x100002fe0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2a8>
100003018: aa0903e0    	mov	x0, x9
10000301c: 14000006    	b	0x100003034 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2fc>
100003020: d280000a    	mov	x10, #0x0               ; =0
100003024: 5280022f    	mov	w15, #0x11              ; =17
100003028: 1400001b    	b	0x100003094 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x35c>
10000302c: d2800008    	mov	x8, #0x0                ; =0
100003030: cb0803e8    	neg	x8, x8
100003034: d291fca9    	mov	x9, #0x8fe5             ; =36837
100003038: f2a25449    	movk	x9, #0x12a2, lsl #16
10000303c: f2cbe629    	movk	x9, #0x5f31, lsl #32
100003040: f2f12e09    	movk	x9, #0x8970, lsl #48
100003044: 9b497d09    	smulh	x9, x8, x9
100003048: 8b080129    	add	x9, x9, x8
10000304c: 935dfd2a    	asr	x10, x9, #29
100003050: 8b49fd49    	add	x9, x10, x9, lsr #63
100003054: 529940ea    	mov	w10, #0xca07            ; =51719
100003058: 72a7734a    	movk	w10, #0x3b9a, lsl #16
10000305c: 9b0aa128    	msub	x8, x9, x10, x8
100003060: 8b0a0109    	add	x9, x8, x10
100003064: f100011f    	cmp	x8, #0x0
100003068: 9a88b128    	csel	x8, x9, x8, lt
10000306c: f00002a9    	adrp	x9, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100003070: f9014528    	str	x8, [x9, #0x288]
100003074: 1400000b    	b	0x1000030a0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x368>
100003078: 91000408    	add	x8, x0, #0x1
10000307c: eb08013f    	cmp	x9, x8
100003080: 9a80c520    	csinc	x0, x9, x0, gt
100003084: f00002a8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
100003088: f9014514    	str	x20, [x8, #0x288]
10000308c: 14000005    	b	0x1000030a0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x368>
100003090: d280000a    	mov	x10, #0x0               ; =0
100003094: 8b080140    	add	x0, x10, x8
100003098: f00002a8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
10000309c: f901450f    	str	x15, [x8, #0x288]
1000030a0: f00002a8    	adrp	x8, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000030a4: f9014900    	str	x0, [x8, #0x290]
1000030a8: a9437bfd    	ldp	x29, x30, [sp, #0x30]
1000030ac: a9424ff4    	ldp	x20, x19, [sp, #0x20]
1000030b0: a94157f6    	ldp	x22, x21, [sp, #0x10]
1000030b4: a8c45ff8    	ldp	x24, x23, [sp], #0x40
1000030b8: d65f03c0    	ret
1000030bc: f00002a9    	adrp	x9, 0x10005a000 <_output_emitted.main_module.__koru_grid_doc+0x4df80>
1000030c0: f9014534    	str	x20, [x9, #0x288]
1000030c4: 91000500    	add	x0, x8, #0x1
1000030c8: 17fffff6    	b	0x1000030a0 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x368>
1000030cc: 90000000    	adrp	x0, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000030d0: 91138400    	add	x0, x0, #0x4e1
1000030d4: 528011e1    	mov	w1, #0x8f               ; =143
1000030d8: 97fffed7    	bl	0x100002c34 <_debug.simple_panic.call>

00000001000030dc <_sigemptyset__thunk>:
1000030dc: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000030e0: 91052210    	add	x16, x16, #0x148
1000030e4: d61f0200    	br	x16

00000001000030e8 <___error__thunk>:
1000030e8: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000030ec: 9105b210    	add	x16, x16, #0x16c
1000030f0: d61f0200    	br	x16

00000001000030f4 <_sigaction__thunk>:
1000030f4: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
1000030f8: 9104f210    	add	x16, x16, #0x13c
1000030fc: d61f0200    	br	x16

0000000100003100 <_memcpy__thunk>:
100003100: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100003104: 91055210    	add	x16, x16, #0x154
100003108: d61f0200    	br	x16

000000010000310c <_write__thunk>:
10000310c: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100003110: 9105e210    	add	x16, x16, #0x178
100003114: d61f0200    	br	x16

0000000100003118 <_memset__thunk>:
100003118: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
10000311c: 91058210    	add	x16, x16, #0x160
100003120: d61f0200    	br	x16

0000000100003124 <_pthread_threadid_np__thunk>:
100003124: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100003128: 91064210    	add	x16, x16, #0x190
10000312c: d61f0200    	br	x16

0000000100003130 <_os_unfair_lock_lock__thunk>:
100003130: 90000010    	adrp	x16, 0x100003000 <_output_emitted.main_module.parseval_event.__koru_handler_impl+0x2c8>
100003134: 91061210    	add	x16, x16, #0x184
100003138: d61f0200    	br	x16

Disassembly of section __TEXT,__stubs:

000000010000313c <__stubs>:
10000313c: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
100003140: f9400210    	ldr	x16, [x16]
100003144: d61f0200    	br	x16
100003148: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
10000314c: f9400610    	ldr	x16, [x16, #0x8]
100003150: d61f0200    	br	x16
100003154: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
100003158: f9400a10    	ldr	x16, [x16, #0x10]
10000315c: d61f0200    	br	x16
100003160: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
100003164: f9400e10    	ldr	x16, [x16, #0x18]
100003168: d61f0200    	br	x16
10000316c: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
100003170: f9401210    	ldr	x16, [x16, #0x20]
100003174: d61f0200    	br	x16
100003178: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
10000317c: f9401610    	ldr	x16, [x16, #0x28]
100003180: d61f0200    	br	x16
100003184: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
100003188: f9401a10    	ldr	x16, [x16, #0x30]
10000318c: d61f0200    	br	x16
100003190: b0000050    	adrp	x16, 0x10000c000 <dyld_stub_binder+0x10000c000>
100003194: f9401e10    	ldr	x16, [x16, #0x38]
100003198: d61f0200    	br	x16

Disassembly of section __TEXT,__stub_helper:

000000010000319c <__stub_helper>:
10000319c: b0000051    	adrp	x17, 0x10000c000 <dyld_stub_binder+0x10000c000>
1000031a0: 91018231    	add	x17, x17, #0x60
1000031a4: a9bf47f0    	stp	x16, x17, [sp, #-0x10]!
1000031a8: b0000030    	adrp	x16, 0x100008000 <dyld_stub_binder+0x100008000>
1000031ac: f9400210    	ldr	x16, [x16]
1000031b0: d61f0200    	br	x16
1000031b4: 18000050    	ldr	w16, 0x1000031bc <__stub_helper+0x20>
1000031b8: 17fffff9    	b	0x10000319c <__stub_helper>
1000031bc: 00000000    	udf	#0x0
1000031c0: 18000050    	ldr	w16, 0x1000031c8 <__stub_helper+0x2c>
1000031c4: 17fffff6    	b	0x10000319c <__stub_helper>
1000031c8: 00000000    	udf	#0x0
1000031cc: 18000050    	ldr	w16, 0x1000031d4 <__stub_helper+0x38>
1000031d0: 17fffff3    	b	0x10000319c <__stub_helper>
1000031d4: 00000000    	udf	#0x0
1000031d8: 18000050    	ldr	w16, 0x1000031e0 <__stub_helper+0x44>
1000031dc: 17fffff0    	b	0x10000319c <__stub_helper>
1000031e0: 00000000    	udf	#0x0
1000031e4: 18000050    	ldr	w16, 0x1000031ec <__stub_helper+0x50>
1000031e8: 17ffffed    	b	0x10000319c <__stub_helper>
1000031ec: 00000000    	udf	#0x0
1000031f0: 18000050    	ldr	w16, 0x1000031f8 <__stub_helper+0x5c>
1000031f4: 17ffffea    	b	0x10000319c <__stub_helper>
1000031f8: 00000000    	udf	#0x0
1000031fc: 18000050    	ldr	w16, 0x100003204 <__stub_helper+0x68>
100003200: 17ffffe7    	b	0x10000319c <__stub_helper>
100003204: 00000000    	udf	#0x0
100003208: 18000050    	ldr	w16, 0x100003210 <__stub_helper+0x74>
10000320c: 17ffffe4    	b	0x10000319c <__stub_helper>
100003210: 00000000    	udf	#0x0

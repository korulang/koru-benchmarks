
col_c:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000100000460 <_main>:
100000460: d10103ff    	sub	sp, sp, #0x40
100000464: a90157f6    	stp	x22, x21, [sp, #0x10]
100000468: a9024ff4    	stp	x20, x19, [sp, #0x20]
10000046c: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000470: 9100c3fd    	add	x29, sp, #0x30
100000474: d2800014    	mov	x20, #0x0               ; =0
100000478: 52800033    	mov	w19, #0x1               ; =1
10000047c: 5290d415    	mov	w21, #0x86a0            ; =34464
100000480: 72a00035    	movk	w21, #0x1, lsl #16
100000484: aa1303e0    	mov	x0, x19
100000488: 9400000f    	bl	0x1000004c4 <_collatz>
10000048c: 8b140014    	add	x20, x0, x20
100000490: 91000673    	add	x19, x19, #0x1
100000494: f10006b5    	subs	x21, x21, #0x1
100000498: 54ffff61    	b.ne	0x100000484 <_main+0x24>
10000049c: f90003f4    	str	x20, [sp]
1000004a0: 90000000    	adrp	x0, 0x100000000 <_printf+0x100000000>
1000004a4: 91140000    	add	x0, x0, #0x500
1000004a8: 94000013    	bl	0x1000004f4 <_printf+0x1000004f4>
1000004ac: 52800000    	mov	w0, #0x0                ; =0
1000004b0: a9437bfd    	ldp	x29, x30, [sp, #0x30]
1000004b4: a9424ff4    	ldp	x20, x19, [sp, #0x20]
1000004b8: a94157f6    	ldp	x22, x21, [sp, #0x10]
1000004bc: 910103ff    	add	sp, sp, #0x40
1000004c0: d65f03c0    	ret

00000001000004c4 <_collatz>:
1000004c4: d2800008    	mov	x8, #0x0                ; =0
1000004c8: f100041f    	cmp	x0, #0x1
1000004cc: 54000100    	b.eq	0x1000004ec <_collatz+0x28>
1000004d0: 8b000409    	add	x9, x0, x0, lsl #1
1000004d4: 9341fc0a    	asr	x10, x0, #1
1000004d8: f240001f    	tst	x0, #0x1
1000004dc: 9a890540    	csinc	x0, x10, x9, eq
1000004e0: 91000508    	add	x8, x8, #0x1
1000004e4: f100041f    	cmp	x0, #0x1
1000004e8: 54ffff41    	b.ne	0x1000004d0 <_collatz+0xc>
1000004ec: aa0803e0    	mov	x0, x8
1000004f0: d65f03c0    	ret

Disassembly of section __TEXT,__stubs:

00000001000004f4 <__stubs>:
1000004f4: 90000030    	adrp	x16, 0x100004000 <_printf+0x100004000>
1000004f8: f9400210    	ldr	x16, [x16]
1000004fc: d61f0200    	br	x16

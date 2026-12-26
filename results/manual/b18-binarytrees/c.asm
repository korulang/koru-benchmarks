
bt_c:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000100000460 <_main>:
100000460: d10103ff    	sub	sp, sp, #0x40
100000464: a90157f6    	stp	x22, x21, [sp, #0x10]
100000468: a9024ff4    	stp	x20, x19, [sp, #0x20]
10000046c: a9037bfd    	stp	x29, x30, [sp, #0x30]
100000470: 9100c3fd    	add	x29, sp, #0x30
100000474: d2800014    	mov	x20, #0x0               ; =0
100000478: 52809615    	mov	w21, #0x4b0             ; =1200
10000047c: 528001a0    	mov	w0, #0xd                ; =13
100000480: 94000012    	bl	0x1000004c8 <_make>
100000484: aa0003f3    	mov	x19, x0
100000488: 9400002c    	bl	0x100000538 <_check>
10000048c: 8b140014    	add	x20, x0, x20
100000490: aa1303e0    	mov	x0, x19
100000494: 9400003e    	bl	0x10000058c <_freetree>
100000498: f10006b5    	subs	x21, x21, #0x1
10000049c: 54ffff01    	b.ne	0x10000047c <_main+0x1c>
1000004a0: f90003f4    	str	x20, [sp]
1000004a4: 90000000    	adrp	x0, 0x100000000 <_printf+0x100000000>
1000004a8: 9117b000    	add	x0, x0, #0x5ec
1000004ac: 9400004d    	bl	0x1000005e0 <_printf+0x1000005e0>
1000004b0: 52800000    	mov	w0, #0x0                ; =0
1000004b4: a9437bfd    	ldp	x29, x30, [sp, #0x30]
1000004b8: a9424ff4    	ldp	x20, x19, [sp, #0x20]
1000004bc: a94157f6    	ldp	x22, x21, [sp, #0x10]
1000004c0: 910103ff    	add	sp, sp, #0x40
1000004c4: d65f03c0    	ret

00000001000004c8 <_make>:
1000004c8: a9bd57f6    	stp	x22, x21, [sp, #-0x30]!
1000004cc: a9014ff4    	stp	x20, x19, [sp, #0x10]
1000004d0: a9027bfd    	stp	x29, x30, [sp, #0x20]
1000004d4: 910083fd    	add	x29, sp, #0x20
1000004d8: aa0003f3    	mov	x19, x0
1000004dc: 52800200    	mov	w0, #0x10               ; =16
1000004e0: 9400003d    	bl	0x1000005d4 <_printf+0x1000005d4>
1000004e4: b40001f3    	cbz	x19, 0x100000520 <_make+0x58>
1000004e8: d1000674    	sub	x20, x19, #0x1
1000004ec: aa0003f5    	mov	x21, x0
1000004f0: aa1403e0    	mov	x0, x20
1000004f4: 97fffff5    	bl	0x1000004c8 <_make>
1000004f8: aa0003f3    	mov	x19, x0
1000004fc: aa1403e0    	mov	x0, x20
100000500: 97fffff2    	bl	0x1000004c8 <_make>
100000504: aa0003e8    	mov	x8, x0
100000508: aa1503e0    	mov	x0, x21
10000050c: a90022b3    	stp	x19, x8, [x21]
100000510: a9427bfd    	ldp	x29, x30, [sp, #0x20]
100000514: a9414ff4    	ldp	x20, x19, [sp, #0x10]
100000518: a8c357f6    	ldp	x22, x21, [sp], #0x30
10000051c: d65f03c0    	ret
100000520: d2800008    	mov	x8, #0x0                ; =0
100000524: a9002013    	stp	x19, x8, [x0]
100000528: a9427bfd    	ldp	x29, x30, [sp, #0x20]
10000052c: a9414ff4    	ldp	x20, x19, [sp, #0x10]
100000530: a8c357f6    	ldp	x22, x21, [sp], #0x30
100000534: d65f03c0    	ret

0000000100000538 <_check>:
100000538: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
10000053c: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000540: 910043fd    	add	x29, sp, #0x10
100000544: b40001a0    	cbz	x0, 0x100000578 <_check+0x40>
100000548: aa0003f3    	mov	x19, x0
10000054c: d2800014    	mov	x20, #0x0               ; =0
100000550: f9400260    	ldr	x0, [x19]
100000554: 97fffff9    	bl	0x100000538 <_check>
100000558: f9400673    	ldr	x19, [x19, #0x8]
10000055c: 8b000288    	add	x8, x20, x0
100000560: 91000514    	add	x20, x8, #0x1
100000564: b5ffff73    	cbnz	x19, 0x100000550 <_check+0x18>
100000568: aa1403e0    	mov	x0, x20
10000056c: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100000570: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100000574: d65f03c0    	ret
100000578: d2800014    	mov	x20, #0x0               ; =0
10000057c: aa1403e0    	mov	x0, x20
100000580: a9417bfd    	ldp	x29, x30, [sp, #0x10]
100000584: a8c24ff4    	ldp	x20, x19, [sp], #0x20
100000588: d65f03c0    	ret

000000010000058c <_freetree>:
10000058c: b40001c0    	cbz	x0, 0x1000005c4 <_freetree+0x38>
100000590: a9be4ff4    	stp	x20, x19, [sp, #-0x20]!
100000594: a9017bfd    	stp	x29, x30, [sp, #0x10]
100000598: 910043fd    	add	x29, sp, #0x10
10000059c: f9400008    	ldr	x8, [x0]
1000005a0: aa0003f3    	mov	x19, x0
1000005a4: aa0803e0    	mov	x0, x8
1000005a8: 97fffff9    	bl	0x10000058c <_freetree>
1000005ac: f9400660    	ldr	x0, [x19, #0x8]
1000005b0: 97fffff7    	bl	0x10000058c <_freetree>
1000005b4: aa1303e0    	mov	x0, x19
1000005b8: a9417bfd    	ldp	x29, x30, [sp, #0x10]
1000005bc: a8c24ff4    	ldp	x20, x19, [sp], #0x20
1000005c0: 14000002    	b	0x1000005c8 <_printf+0x1000005c8>
1000005c4: d65f03c0    	ret

Disassembly of section __TEXT,__stubs:

00000001000005c8 <__stubs>:
1000005c8: 90000030    	adrp	x16, 0x100004000 <_printf+0x100004000>
1000005cc: f9400210    	ldr	x16, [x16]
1000005d0: d61f0200    	br	x16
1000005d4: 90000030    	adrp	x16, 0x100004000 <_printf+0x100004000>
1000005d8: f9400610    	ldr	x16, [x16, #0x8]
1000005dc: d61f0200    	br	x16
1000005e0: 90000030    	adrp	x16, 0x100004000 <_printf+0x100004000>
1000005e4: f9400a10    	ldr	x16, [x16, #0x10]
1000005e8: d61f0200    	br	x16

// Josephus problem — survivor index for n people, step k=7, via the modular
// recurrence. Faithful Odin port of josephus.c, checked against expected.txt.
package main

import "core:fmt"

main :: proc() {
	acc := i64(0)
	for i := i64(2); i < 10000001; i += 1 {
		acc = (acc + 7) % i
	}
	fmt.printfln("%d", acc)
}

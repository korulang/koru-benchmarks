// Sum of integer square roots over 1..N — Newton's method, integer division
// heavy. Faithful Odin port of isqrt.c, checked against expected.txt.
package main

import "core:fmt"

isqrt :: proc(n: i64) -> i64 {
	if n < 2 {
		return n
	}
	x := n
	for {
		y := (x + n / x) / 2
		if y < x {
			x = y
		} else {
			return x
		}
	}
	return 0
}

main :: proc() {
	acc := i64(0)
	for i := i64(1); i < 1000001; i += 1 {
		acc += isqrt(i)
	}
	fmt.printfln("%d", acc)
}

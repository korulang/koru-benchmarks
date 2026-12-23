// Mutual is_even/is_odd recursion down to 0 — exercises non-self recursion.
// Faithful Odin port of mutual.c, checked against expected.txt.
package main

import "core:fmt"

is_even :: proc(n: i64) -> bool {
	if n == 0 {
		return true
	}
	return is_odd(n - 1)
}

is_odd :: proc(n: i64) -> bool {
	if n == 0 {
		return false
	}
	return is_even(n - 1)
}

main :: proc() {
	acc := i64(0)
	for i := i64(1); i < 130000; i += 1 {
		if is_even(i % 1000) {
			acc += 1
		}
	}
	fmt.printfln("%d", acc)
}

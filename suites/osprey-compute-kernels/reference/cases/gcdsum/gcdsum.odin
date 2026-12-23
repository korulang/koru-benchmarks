// Sum of gcd(i, K) for i in 1..N — Euclidean-algorithm recursion (modulo
// heavy). Faithful Odin port of gcdsum.c, checked against expected.txt.
package main

import "core:fmt"

gcd :: proc(a: i64, b: i64) -> i64 {
	if b == 0 {
		return a
	}
	return gcd(b, a % b)
}

main :: proc() {
	acc := i64(0)
	for i := i64(1); i < 2000000; i += 1 {
		acc += gcd(i, 1234567)
	}
	fmt.printfln("%d", acc)
}

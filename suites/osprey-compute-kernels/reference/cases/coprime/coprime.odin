// Count coprime pairs (i,j), 1<=i,j<=N — nested iteration + Euclidean gcd.
// Faithful Odin port of coprime.c, checked against expected.txt.
package main

import "core:fmt"

gcd :: proc(a: i64, b: i64) -> i64 {
	if b == 0 {
		return a
	}
	return gcd(b, a % b)
}

main :: proc() {
	n := i64(2000)
	acc := i64(0)
	for i := n; i > 0; i -= 1 {
		for j := n; j > 0; j -= 1 {
			if gcd(i, j) == 1 {
				acc += 1
			}
		}
	}
	fmt.printfln("%d", acc)
}

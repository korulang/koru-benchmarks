// Sum of decimal digit-sums over 1..N — integer division (n/10) and modulo
// in recursion. Faithful Odin port of digitsum.c, checked against
// expected.txt.
package main

import "core:fmt"

digsum :: proc(n: i64) -> i64 {
	if n < 10 {
		return n
	}
	return n % 10 + digsum(n / 10)
}

main :: proc() {
	acc := i64(0)
	for i := i64(1); i < 2000001; i += 1 {
		acc += digsum(i)
	}
	fmt.printfln("%d", acc)
}

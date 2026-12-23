// Sum of modular exponentiation: sum of i^20 mod P for i in 1..N, naive
// repeated multiply. Faithful Odin port of powmod.c, checked against
// expected.txt.
package main

import "core:fmt"

P :: i64(1000000007)

powmod :: proc(base: i64, e: i64, acc: i64) -> i64 {
	if e == 0 {
		return acc
	}
	return powmod(base, e - 1, acc * base % P)
}

main :: proc() {
	acc := i64(0)
	for i := i64(1); i < 1000000; i += 1 {
		acc = (acc + powmod(i, 20, 1)) % P
	}
	fmt.printfln("%d", acc)
}

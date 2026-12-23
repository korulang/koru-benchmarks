// Factorial-style product 1*2*...*N taken mod 1000000007.
// Faithful Odin port of factorial.c, checked against expected.txt.
package main

import "core:fmt"

MOD :: i64(1000000007)

main :: proc() {
	acc := i64(1)
	for i := i64(1); i <= 10000000; i += 1 {
		acc = acc * i % MOD
	}
	fmt.printfln("%d", acc)
}

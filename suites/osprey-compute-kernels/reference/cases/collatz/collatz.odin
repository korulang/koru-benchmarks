// Collatz (3n+1) stopping time summed over 1..N — integer division (n/2) in
// deep recursion. Faithful Odin port of collatz.c, checked against
// expected.txt.
package main

import "core:fmt"

collatz :: proc(n: i64) -> i64 {
	if n == 1 {
		return 0
	}
	if n % 2 == 0 {
		return 1 + collatz(n / 2)
	}
	return 1 + collatz(3*n + 1)
}

main :: proc() {
	acc := i64(0)
	for i := i64(1); i < 100001; i += 1 {
		acc += collatz(i)
	}
	fmt.printfln("%d", acc)
}

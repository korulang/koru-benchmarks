// Ackermann–Péter function — deep, non-tail mutual self-recursion.
// Faithful Odin port of ackermann.c (same add/sub helpers, same branches,
// same ack(3, 10)), checked against expected.txt.
package main

import "core:fmt"

add :: proc(a: i64, b: i64) -> i64 {
	return a + b
}

sub :: proc(a: i64, b: i64) -> i64 {
	return a - b
}

ack :: proc(m: i64, n: i64) -> i64 {
	if m == 0 {
		return add(n, 1)
	} else if n == 0 {
		return ack(sub(m, 1), 1)
	} else {
		return ack(sub(m, 1), ack(m, sub(n, 1)))
	}
}

main :: proc() {
	fmt.printfln("%d", ack(3, 10))
}

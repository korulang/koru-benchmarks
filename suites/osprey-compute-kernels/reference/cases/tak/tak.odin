// Tak function — triple-nested self-recursion benchmark.
// Faithful Odin port of tak.c, checked against expected.txt.
package main

import "core:fmt"

sub :: proc(a: i64, b: i64) -> i64 {
	return a - b
}

tak :: proc(x: i64, y: i64, z: i64) -> i64 {
	if x > y {
		return tak(
			tak(sub(x, 1), y, z),
			tak(sub(y, 1), z, x),
			tak(sub(z, 1), x, y))
	}
	return z
}

main :: proc() {
	fmt.printfln("%d", tak(32, 16, 8))
}

// Towers of Hanoi move count — accumulator-passing recursion.
// Faithful Odin port of hanoi.c, checked against expected.txt.
package main

import "core:fmt"

hanoi :: proc(n: i64, acc: i64) -> i64 {
	if n == 0 {
		return acc
	}
	return hanoi(n - 1, hanoi(n - 1, acc) + 1)
}

main :: proc() {
	fmt.printfln("%d", hanoi(25, 0))
}

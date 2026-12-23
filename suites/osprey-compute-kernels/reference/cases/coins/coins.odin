// Coin-change counting — two-branch recursion over (amount, kind).
// Faithful Odin port of coins.c (same coin table, same ways(amount, kind)
// recurrence, same ways(600, 5)), checked against expected.txt.
package main

import "core:fmt"

coin :: proc(k: i64) -> i64 {
	switch k {
	case 1: return 1
	case 2: return 5
	case 3: return 10
	case 4: return 25
	case:  return 50
	}
	return 0
}

ways :: proc(amount: i64, kind: i64) -> i64 {
	if amount == 0 {
		return 1
	}
	if amount < 0 {
		return 0
	}
	if kind == 0 {
		return 0
	}
	return ways(amount - coin(kind), kind) + ways(amount, kind - 1)
}

main :: proc() {
	fmt.printfln("%d", ways(600, 5))
}

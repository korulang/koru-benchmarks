// Binomial coefficient via naive (un-memoised) Pascal recursion
// C(n,k)=C(n-1,k-1)+C(n-1,k). Faithful Odin port of pascal.c, checked
// against expected.txt.
package main

import "core:fmt"

binom :: proc(n: i64, k: i64) -> i64 {
	if k == 0 {
		return 1
	} else if k == n {
		return 1
	} else {
		return binom(n - 1, k - 1) + binom(n - 1, k)
	}
}

main :: proc() {
	fmt.printfln("%d", binom(27, 13))
}

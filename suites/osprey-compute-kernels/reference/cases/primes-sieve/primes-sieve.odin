// primes-sieve — expert-tier kernel: best honest Odin sieve, same contract
// as primes-sieve.c and the koru std/field entry. Odds-only bit-packed
// field (bit b = odd number 2b+1), word-wise OR marking, popcount
// reduction, alloc/free inside the pass loop. 600 passes, summed prime
// count. Oracle: 600 * 78498 = 47098800.
package main

import "core:fmt"
import "core:math/bits"

BITS :: 500_000
WORDS :: (BITS + 63) / 64
PASSES :: 600

sieve_pass :: proc() -> u64 {
	field := make([]u64, WORDS)
	defer delete(field)
	// bit i is odd number 2i+1; prime p = 2i+1 marks odd multiples
	// from p*p — bit index (p*p - 1)/2 = 2*i*(i+1) — stepping p in bit space.
	for i in 1..<500 {
		if (field[i >> 6] >> u64(i & 63)) & 1 == 0 {
			p := 2 * i + 1
			m := 2 * i * (i + 1)
			for m < BITS {
				field[m >> 6] |= u64(1) << u64(m & 63)
				m += p
			}
		}
	}
	// popcount(~w) over every word counts unset bits in [0, WORDS*64);
	// subtract bit0 (number 1, never marked) and the 32 tail bits past
	// BITS, then add 1 for the prime 2.
	zeros := u64(0)
	for w in field {
		zeros += u64(bits.count_ones(~w))
	}
	return zeros - 32
}

main :: proc() {
	total := u64(0)
	for _ in 0..<PASSES {
		total += sieve_pass()
	}
	fmt.printfln("%v", total)
}

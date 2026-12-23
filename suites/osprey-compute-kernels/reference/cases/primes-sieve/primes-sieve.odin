// primes-sieve — expert-tier kernel: hand-written stepMask sieve, same
// contract as the koru std/field entry and the Rust port. This is the
// algorithm field.kz's mark-multiples transform emits: word-wise OR
// marking with precomputed per-stride-period constant masks for dense
// strides, 8-way byte scatter for sparse strides. 600 passes, summed
// prime count. Oracle: 600 * 78498 = 47098800.
package main

import "core:fmt"
import "core:math/bits"

BITS :: 500_000
WORDS :: (BITS + 63) / 64
PASSES :: 600

mark :: proc(field: []u64, from: int, stride: int) {
	w0 := from >> 6
	last_word := (BITS - 1) >> 6
	if stride < 64 {
		// word w0+j: bit offsets b in [0,64) with 64*(w0+j)+b == from (mod stride)
		masks := [64]u64{}
		
		for j in 0..<stride {
			r := i64(from) - i64(64 * (w0 + j))
			base := r % i64(stride)
			if base < 0 { base += i64(stride) }
			m := u64(0)
			b := int(base)
			for b < 64 {
				m |= u64(1) << u64(b)
				b += stride
			}
			masks[j] = m
		}
		// scalar head: partial word w0 plus first partial period
		head_end := min(((w0 + stride) << 6), BITS)
		pos := from
		for pos < head_end {
			field[pos >> 6] |= u64(1) << u64(pos & 63)
			pos += stride
		}
		// bulk: complete periods of `stride` words; word w0+k*stride+j
		// takes masks[j] since (w - w0) % stride == j
		w := w0 + stride
		for w + stride <= last_word + 1 {
			for j in 0..<stride {
				field[w + j] |= masks[j]
			}
			w += stride
		}
		// scalar tail: first mark >= w<<6, then step
		d := max((w << 6) - from, 0)
		q := from + ((d + stride - 1) / stride) * stride
		for q < BITS {
			field[q >> 6] |= u64(1) << u64(q & 63)
			q += stride
		}
	} else {
		// sparse path: stride >= 64 bits — marks are far apart, scalar
		// bit-set is the honest Odin tier here (no byte alias without
		// unsafe casts); these strides carry the minority of marks.
		for pos := from; pos < BITS; pos += stride {
			field[pos >> 6] |= u64(1) << u64(pos & 63)
		}
	}
}

sieve_pass :: proc() -> u64 {
	field := make([]u64, WORDS)
	defer delete(field)
	for i in 1..<500 {
		if (field[i >> 6] >> u64(i & 63)) & 1 == 0 {
			p := 2 * i + 1
			mark(field, 2 * i * (i + 1), p)
		}
	}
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

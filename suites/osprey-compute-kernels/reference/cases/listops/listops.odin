// List operations — build arrays, then sum + count below threshold.
// Faithful Odin port of listops.c (same MINSTD hash, same xs[4000] fill +
// scan per round, same seed protocol incl. /dev/urandom reseed). Checked
// against expected.txt.
package main

import "core:fmt"
import "core:io"
import "core:os"
import "core:strconv"

MINSTD :: i64(16807)
MODULUS :: i64(2147483647)
BIG_MOD :: i64(1000000007)
N :: 4000

r1 :: proc(x: i64) -> i64 {
	return x * MINSTD % MODULUS
}

hash_at :: proc(s, i: i64) -> i64 {
	return r1(r1(s + i))
}

read_seed :: proc() -> i64 {
	line: [256]byte
	m := i64(0)
	n := 0
	for n < len(line) {
		c, err := io.read_byte(os.to_stream(os.stdin))
		if err != nil || c == '\n' do break
		line[n] = c
		n += 1
	}
	if v, ok := strconv.parse_i64_of_base(string(line[:n]), 10); ok {
		m = v
	}
	if m == 0 {
		return 1
	}
	val := u64(0)
	f, err := os.open("/dev/urandom")
	if err == nil {
		buf: [8]byte
		if nr, rerr := os.read(f, buf[:]); rerr == nil && nr == len(buf) {
			val = u64(buf[0]) | u64(buf[1]) << 8 | u64(buf[2]) << 16 | u64(buf[3]) << 24 |
				u64(buf[4]) << 32 | u64(buf[5]) << 40 | u64(buf[6]) << 48 | u64(buf[7]) << 56
		}
		os.close(f)
	}
	return i64(val % 2147483646) + 1
}

main :: proc() {
	seed := read_seed()

	acc := i64(0)
	for t := i64(0); t < 8; t += 1 {
		s := seed + t * 131
		xs: [N]i64
		for i := i64(0); i < N; i += 1 {
			xs[i] = hash_at(s, i) % 1000
		}
		sum := i64(0)
		below := i64(0)
		for i := i64(0); i < N; i += 1 {
			sum += xs[i]
			if xs[i] < 500 {
				below += 1
			}
		}
		acc = (acc + sum + below) % BIG_MOD
	}

	fmt.printfln("%d", acc)
}

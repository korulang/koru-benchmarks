// Text statistics over a tiny vocab — strlen/strchr per word.
// Faithful Odin port of textstats.c (same MINSTD hash, same strlen +
// 'o'-presence + 't'-initial metrics, same seed protocol incl. /dev/urandom
// reseed). Checked against expected.txt.
package main

import "core:fmt"
import "core:io"
import "core:os"
import "core:strconv"
import "core:strings"

MINSTD :: i64(16807)
MODULUS :: i64(2147483647)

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
	vocab := [8]string{"the", "quick", "brown", "fox",
	                    "jumps", "over", "lazy", "dog"}
	seed := read_seed()

	acc := i64(0)
	for i := i64(0); i < 200000; i += 1 {
		w := vocab[hash_at(seed, i) % 8]
		acc += i64(len(w))
		if strings.index_byte(w, 'o') != -1 {
			acc += 7
		}
		if w[0] == 't' {
			acc += 3
		}
	}

	fmt.printfln("%d", acc)
}

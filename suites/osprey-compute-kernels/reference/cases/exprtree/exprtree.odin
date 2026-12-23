// Expression tree — build a heap-allocated tree, then evaluate it.
// Faithful Odin port of exprtree.c (same MINSTD hash, same Lit/Add/Mul tags,
// same depth-14 builds x10 under BIG_MOD, new without free like malloc).
// Seed protocol matches the reference: stdin "0"/unparseable -> 1,
// nonzero -> /dev/urandom reseed. Checked against expected.txt.
package main

import "core:fmt"
import "core:io"
import "core:os"
import "core:strconv"

MINSTD :: i64(16807)
MODULUS :: i64(2147483647)
BIG_MOD :: i64(1000000007)

TAG_LIT :: 0
TAG_ADD :: 1
TAG_MUL :: 2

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

Expr :: struct {
	tag: int,
	v:   i64,
	l:   ^Expr,
	r:   ^Expr,
}

build :: proc(s: i64, idx: i64, depth: i64) -> ^Expr {
	e := new(Expr)
	if depth == 0 {
		e.tag = TAG_LIT
		e.v = hash_at(s, idx) % 1000
		e.l = nil
		e.r = nil
	} else {
		op := hash_at(s, idx) % 2
		e.v = 0
		e.l = build(s, idx * 2 + 1, depth - 1)
		e.r = build(s, idx * 2 + 2, depth - 1)
		if op == 0 {
			e.tag = TAG_ADD
		} else {
			e.tag = TAG_MUL
		}
	}
	return e
}

eval :: proc(e: ^Expr) -> i64 {
	switch e.tag {
	case TAG_LIT:
		return e.v
	case TAG_ADD:
		return (eval(e.l) + eval(e.r)) % BIG_MOD
	case:
		return (eval(e.l) * eval(e.r)) % BIG_MOD
	}
	return 0
}

main :: proc() {
	seed := read_seed()

	acc := i64(0)
	for t := i64(0); t < 10; t += 1 {
		acc = (acc + eval(build(seed + t * 7, 1, 14))) % BIG_MOD
	}

	fmt.printfln("%d", acc)
}

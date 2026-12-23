// Allocate + traverse many short-lived binary trees — allocation/memory stress.
// Faithful Odin port of binarytrees.c: build 1200 trees of depth 13, sum
// checks, malloc/free per node via new/free. Checked against expected.txt.
package main

import "core:fmt"

Tree :: struct {
	left:  ^Tree,
	right: ^Tree,
}

make :: proc(d: i64) -> ^Tree {
	t := new(Tree)
	if d == 0 {
		t.left = nil
		t.right = nil
	} else {
		t.left = make(d - 1)
		t.right = make(d - 1)
	}
	return t
}

check :: proc(t: ^Tree) -> i64 {
	if t == nil {
		return 0
	}
	return 1 + check(t.left) + check(t.right)
}

freetree :: proc(t: ^Tree) {
	if t == nil {
		return
	}
	freetree(t.left)
	freetree(t.right)
	free(t)
}

main :: proc() {
	acc := i64(0)
	for i := i64(0); i < 1200; i += 1 {
		t := make(13)
		acc += check(t)
		freetree(t)
	}
	fmt.printfln("%d", acc)
}

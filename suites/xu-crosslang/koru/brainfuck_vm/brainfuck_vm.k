// brainfuck_vm — xu-crosslang port of tests/bench/brainfuck_vm.xu.
// Faithful shape: embedded prog literal -> ops/jmp/st arrays -> bracket
// match -> tape[30000] -> FOUR seed runs (seed = 1..4) accumulating
// out_cnt, s1, s2 ACROSS runs; ',' feeds seed on its first hit per run,
// 0 after; prints out_cnt then (s2<<8)|s1. Oracle: "186\n6000".
//
// Machinery lifted from suites/goose-race/koru/brainfuck/brainfuck.k:
// flat ops grid {o,j,v} with bracket jump links built INLINE during
// parse (emit/flush — Xu's separate st-stack pass lands the same links),
// std/switch:char dispatch, tail-recursive step tor, borrowed slices.
// Semantic deltas vs goose, stated:
// - Xu tape cells are mod-256 ((tape+1)&255): i32 tape + explicit
//   `& 255` on the folded +/- arm — grouping-invariant since &255 is a
//   ring homomorphism (net-delta fold stays exact, negatives included).
//   '[' tests ==0 / ']' tests !=0 — on values pinned to 0..255 these are
//   goose's <=0 / >0 tests verbatim.
// - ',' is new: first ',' per seed-run writes the seed, later ones 0
//   (st.seen/st.seedv, reset per run like Xu's ip flag).
// - '.' also counts out_cnt (Xu accumulators span all four runs).
// - prog is a literal (for(string) char-walk into src), not a file.
//
// Porting notes (ledgered rules, live-fire):
// - continuation-indent arm-join; each-bindings need scanned-position
//   uses (tape[i] subscript alone may not count — KORU100 lesson).
// - scatter/dispatch loops are tor self-loops where nesting demands.

import std/io
import std/grid
import std/store
import std/switch

std/grid:new(tape, size: 30000) { v: 0[i32] }
std/grid:new(src, size: 256) { c: 0[u8] }
std/grid:new(ops, size: 256) { o: 0[u8], j: 0[ops], v: 0[i32] }
std/grid:new(stk, size: 256) { v: 0[ops] }
std/store:new(st) {
    nop: 0[i64], sp: 0[i64], si: 0[i64], hwm: 0[i64],
    ro: 0[i64], rn: 0[i64], s1: 0[i64], s2: 0[i64],
    out_cnt: 0[i64], seen: 0[i64], seedv: 0[i64]
}

std/grid:slice(so) { ops.o }
std/grid:slice(sj) { ops.j }
std/grid:slice(sv) { ops.v }
std/grid:slice(tv) { tape.v }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// step — one op at ip, tail-lowered dispatch loop (goose verbatim plus
// the ',' arm and the out_cnt increment on '.').
pub tor step { ip: usize, pos: usize } -> i64
step = if(ip < st.nop)
| then |> std/switch:char(so[ip])
    | `+-` _ |> std/grid:stored { tv[pos]: (tv[pos] + sv[ip]) & 255 }
        |> step(ip: ip + 1, pos): r -> r
    | `<>` _ |> idv(v: @as(i64, @intCast(pos)) + @as(i64, sv[ip])): np
        |> if(np > st.hwm)
            | then |> std/store:stored { st.hwm: np }
                |> step(ip: ip + 1, pos: @as(usize, @intCast(np))): r -> r
            | else |> step(ip: ip + 1, pos: @as(usize, @intCast(np))): r -> r
    | `.` _ |> std/store:stored { st.s1: @rem(st.s1 + @as(i64, tv[pos]), 255) }
        |> std/store:stored { st.s2: @rem(st.s2 + st.s1, 255) }
        |> std/store:stored { st.out_cnt: st.out_cnt + 1 }
        |> step(ip: ip + 1, pos): r -> r
    | `,` _ |> if(st.seen == 0)
        | then |> std/grid:stored { tv[pos]: @as(i32, @intCast(st.seedv)) }
            |> std/store:stored { st.seen: 1 }
            |> step(ip: ip + 1, pos): r -> r
        | else |> std/grid:stored { tv[pos]: 0 }
            |> step(ip: ip + 1, pos): r -> r
    | `[` _ |> if(tv[pos] <= 0)
        | then |> step(ip: sj[ip], pos): r -> r
        | else |> step(ip: ip + 1, pos): r -> r
    | `]` _ |> if(tv[pos] > 0)
        | then |> step(ip: sj[ip], pos): r -> r
        | else |> step(ip: ip + 1, pos): r -> r
    | no-match |> ret0(): _ -> 0
| else -> 0

// flush — emit the pending folded run (if any) as one op.
pub tor flush {} -> i64
flush = if(st.ro != 0)
| then |> std/grid:stored { ops[st.nop].o: @as(u8, @intCast(st.ro)), ops[st.nop].j: 0, ops[st.nop].v: @as(i32, @intCast(st.rn)) }
    |> std/store:stored { st.nop: st.nop + 1, st.ro: 0, st.rn: 0 }
    |> ret0(): _ -> 0
| else -> 0

// emit — fold +/- and </> runs; '.', ',', '[' and ']' flush then emit.
pub tor emit { c: i64 } -> i64
emit = if(c == 43 or c == 45)
| then |> if(st.ro != 0 and st.ro != 43)
    | then |> flush(): _
        |> std/store:stored { st.ro: 43, st.rn: 44 - c }
        |> ret0(): _ -> 0
    | else |> std/store:stored { st.ro: 43, st.rn: st.rn + 44 - c }
        |> ret0(): _ -> 0
| else |> if(c == 62 or c == 60)
    | then |> if(st.ro != 0 and st.ro != 62)
        | then |> flush(): _
            |> std/store:stored { st.ro: 62, st.rn: c - 61 }
            |> ret0(): _ -> 0
        | else |> std/store:stored { st.ro: 62, st.rn: st.rn + c - 61 }
            |> ret0(): _ -> 0
    | else |> flush(): _
        |> if(c == 93)
            | then |> std/store:stored { st.sp: st.sp - 1 }
                |> idv(v: @as(i64, stk[st.sp].v)): open
                |> std/grid:stored { ops[open].j: st.nop + 1, ops[st.nop].o: @as(u8, @intCast(c)), ops[st.nop].j: open + 1, ops[st.nop].v: 0 }
                |> std/store:stored { st.nop: st.nop + 1 }
                |> ret0(): _ -> 0
            | else |> std/grid:stored { ops[st.nop].o: @as(u8, @intCast(c)), ops[st.nop].j: 0, ops[st.nop].v: 0 }
                |> if(c == 91)
                    | then |> std/grid:stored { stk[st.sp].v: st.nop }
                        |> std/store:stored { st.sp: st.sp + 1 }
                |> std/store:stored { st.nop: st.nop + 1 }
                |> ret0(): _ -> 0

// parse — scan src[0..len); command bytes feed the folding emitter.
pub tor parse { len: usize } -> i64
parse = for(0..len)
    ! each i |> idv(v: @as(i64, src[i].c)): c
        |> if(c == 43 or c == 45 or c == 60 or c == 62 or c == 46 or c == 44 or c == 91 or c == 93)
            | then |> emit(c): _
    | done |> flush(): _
        |> ret0(): _ -> 0

// ---- driver ----
// fill src with the embedded prog literal (every char is an op char).
for(",+++++++++++++[>+++++++++++++++++++++++++++++++++++++[>+++++++++++++++++++++++++++++++[>+++++++++++++++++++[>+++>+++++<<-]<-]<-]>>>.>.<<<<<[>>>>+>>+<<<<<<-]>>>>>>[<<<<<<+>>>>>>-]<<.<<<<-]")
! each ch |> std/grid:stored { src[st.si].c: @as(u8, @intCast(ch)) }
    |> std/store:stored { st.si: st.si + 1 }
| done |> std/store:stored { st.nop: 0, st.sp: 0, st.hwm: 0, st.ro: 0, st.rn: 0 }
    |> parse(len: @as(usize, @intCast(st.si))): _
    // four seed runs; tape re-zeroed over the touched high-water mark,
    // s1/s2/out_cnt accumulate across runs (Xu declares them outside).
    |> for(1..5)
        ! each sd
            |> std/grid:for(0..(st.hwm + 1), tape)
                ! each i |> std/grid:stored { tape[i].v: 0 }
                | done |> std/store:stored { st.hwm: 0, st.seen: 0, st.seedv: @as(i64, @intCast(sd)) }
                    |> step(ip: 0, pos: 0): _
    | done |> std/io:print.ln("{{ st.out_cnt:d }}")
        |> idv(v: st.s2 * 256 + st.s1): ck
        |> std/io:print.ln("{{ ck:d }}")

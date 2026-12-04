// json_tokenizer — xu-crosslang port of tests/bench/json_tokenizer.xu.
// Faithful shape: base literal x10 -> msg[1000]; tokenize() scans bytes,
// classifies tokens ({ } [ ] : , = types 1-6 len 1; string=7 with
// backslash-escape skip; number=8 int+optional-frac; t/f/n = 9/10/11
// fixed-advance literals — Xu does NOT verify the keyword tails);
// whitespace and unknown bytes skip with no count/chk. chk folds
// (chk*37 + type*101 + len) % 1000000007. main runs tokenize 1000x on
// the SAME src (deterministic -> same chk) accumulating total*31+chk.
// Oracle: 3498070 (python-sim verified this session).
//
// Machinery: std/switch:char punct dispatch + no-match arm carrying a
// nested if-chain (t/f/n exact, then number range, then else-skip) —
// the nested-while-in-else maps to separate scan tors strend/numend
// whose end-position results bind mid-chain (tor-call-as-step, the
// compile-risk the arbiter named — resolved: calls bind fine).
// strend: p just past open quote -> pos after close quote ('\\' skips 2,
// overshoot past n allowed, matching Xu's pos+=2 then while-check).
// numend: p at first digit-or-after-minus, dot flag gates the single
// optional '.'; returns end pos. '-' consumed by caller arm (pos+1).
// chk lives in std/store st.chk, reset before each tokenize call.

import std/io
import std/grid
import std/store
import std/switch

std/grid:new(lit, size: 100) { b: 0[u8] }
std/grid:new(msg, size: 1000) { b: 0[u8] }
std/store:new(st) { li: 0[i64], chk: 0[i64] }

std/grid:slice(mb) { msg.b }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// strend — scan string body from p; return pos just past closing quote.
pub tor strend { p: i64 } -> i64
strend = if(p < 1000)
| then
    |> idv(v: @as(i64, @intCast(mb[@as(usize, @intCast(p))]))): ch
    |> if(ch == 92)
        | then |> strend(p: p + 2): r -> r
        | else |> if(ch == 34)
            | then -> p + 1
            | else |> strend(p: p + 1): r -> r
| else -> p

// numend — scan number from p (first digit, or just past '-'); dot=0/1
// gates the single optional fraction. Return end pos.
pub tor numend { p: i64, dot: i64 } -> i64
numend = if(p < 1000)
| then
    |> idv(v: @as(i64, @intCast(mb[@as(usize, @intCast(p))]))): ch
    |> if(ch >= 48 and ch <= 57)
        | then |> numend(p: p + 1, dot): r -> r
        | else |> if(ch == 46 and dot == 0)
            | then |> numend(p: p + 1, dot: 1): r -> r
            | else -> p
| else -> p

// tok — one tokenize() pass over msg[0..1000); folds into st.chk.
pub tor tok { pos: i64 } -> i64
tok = if(pos < 1000)
| then |> std/switch:char(mb[@as(usize, @intCast(pos))])
    | `{` _ |> std/store:stored { st.chk: @rem(st.chk * 37 + 102, 1000000007) }
        |> tok(pos: pos + 1): r -> r
    | `}` _ |> std/store:stored { st.chk: @rem(st.chk * 37 + 203, 1000000007) }
        |> tok(pos: pos + 1): r -> r
    | `[` _ |> std/store:stored { st.chk: @rem(st.chk * 37 + 304, 1000000007) }
        |> tok(pos: pos + 1): r -> r
    | `]` _ |> std/store:stored { st.chk: @rem(st.chk * 37 + 405, 1000000007) }
        |> tok(pos: pos + 1): r -> r
    | `:` _ |> std/store:stored { st.chk: @rem(st.chk * 37 + 506, 1000000007) }
        |> tok(pos: pos + 1): r -> r
    | `,` _ |> std/store:stored { st.chk: @rem(st.chk * 37 + 607, 1000000007) }
        |> tok(pos: pos + 1): r -> r
    | `"` _ |> strend(p: pos + 1): e
        |> std/store:stored { st.chk: @rem(st.chk * 37 + 707 + (e - pos), 1000000007) }
        |> tok(pos: e): r -> r
    | no-match
        |> idv(v: @as(i64, @intCast(mb[@as(usize, @intCast(pos))]))): c
        |> if(c == 116)
            | then |> std/store:stored { st.chk: @rem(st.chk * 37 + 913, 1000000007) }
                |> tok(pos: pos + 4): r -> r
            | else |> if(c == 102)
                | then |> std/store:stored { st.chk: @rem(st.chk * 37 + 1015, 1000000007) }
                    |> tok(pos: pos + 5): r -> r
                | else |> if(c == 110)
                    | then |> std/store:stored { st.chk: @rem(st.chk * 37 + 1115, 1000000007) }
                        |> tok(pos: pos + 4): r -> r
                    | else |> if(c == 45 or (c >= 48 and c <= 57))
                        | then |> if(c == 45)
                            | then |> numend(p: pos + 1, dot: 0): e
                                |> std/store:stored { st.chk: @rem(st.chk * 37 + 808 + (e - pos), 1000000007) }
                                |> tok(pos: e): r -> r
                            | else |> numend(p: pos, dot: 0): e
                                |> std/store:stored { st.chk: @rem(st.chk * 37 + 808 + (e - pos), 1000000007) }
                                |> tok(pos: e): r -> r
                        | else |> tok(pos: pos + 1): r -> r
| else -> 0

// fill — msg[i] = lit[i % 100] for i in [0,1000): base literal x10.
pub tor fill { i: i64 } -> i64
fill = if(i < 1000)
| then |> std/grid:stored { msg[@as(usize, @intCast(i))].b: lit[@as(usize, @intCast(@rem(i, 100)))].b }
    |> fill(i: i + 1): r -> r
| else -> 0

// drv — 1000 tokenize passes; chk resets each pass (Xu local var).
pub tor drv { r: i64, total: i64 } -> i64
drv = if(r < 1000)
| then |> std/store:stored { st.chk: 0 }
    |> tok(pos: 0): _
    |> drv(r: r + 1, total: @rem(total * 31 + st.chk, 1000000007)): rr -> rr
| else -> total

// ---- driver ----
for("{\"project\":\"Xu\",\"version\":1.0,\"active\":true,\"count\":100,\"flag\":false,\"note\":null,\"data\":[1,2,-3,40]}")
! each ch |> std/grid:stored { lit[@as(usize, @intCast(st.li))].b: @as(u8, @intCast(ch)) }
    |> std/store:stored { st.li: st.li + 1 }
| done |> fill(i: 0): _
    |> drv(r: 0, total: 0): t
    |> std/io:print.ln("{{ t:d }}")

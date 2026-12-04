// base64_codec — xu-crosslang port of tests/bench/base64_codec.xu.
// Faithful shape: payload = base x6 (426 bytes), 15000 rounds of
// base64-encode -> decode, summing enc.len + dec.len, plus dec[0] +
// dec[425] once (Xu adds it inside i==0; the codec is deterministic on a
// fixed payload so the endpoints are constant — added once post-loop).
// Codec core lifted from suites/goose-race/koru/base64/base64.k:
// table-free symbol/value if-else chains + std/grid:walk 3->4 / 4->3
// windows. Sizes here: 426B -> 568 chars (142 exact windows, no tail),
// 568 -> 426 (142 exact).
// Porting notes: enc1/dec1 carry a dummy `it` param — empty-param value
// tors invoked as `name()` fail backend emission (koru pin
// 230_038_empty_param_value_tor_call). Continuation-indent arm-join:
// every `|>` below sits DEEPER than its `! each` line (silent wrong
// answer otherwise — see crc32_iso header).

import std/io
import std/grid

std/grid:new(payload, size: 426) { b: 0[u8] }
std/grid:new(enc, size: 568) { c: 0[u8] }
std/grid:new(dec, size: 426) { b: 0[u8] }

// payload fill: base x6 via six sequential for(literal) char walks over a
// shared idx counter (for(string) yields chars; no index binding exists,
// so position is tracked in the capture).
capture { idx: 0[i64] }
! as pf    |> for("The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP")
        ! each ch |> std/grid:stored { payload[@as(usize, @intCast(pf.idx))].b: @as(u8, @intCast(ch)) }: _
            |> captured { idx: pf.idx + 1 }
    |> for("The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP")
        ! each ch |> std/grid:stored { payload[@as(usize, @intCast(pf.idx))].b: @as(u8, @intCast(ch)) }: _
            |> captured { idx: pf.idx + 1 }
    |> for("The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP")
        ! each ch |> std/grid:stored { payload[@as(usize, @intCast(pf.idx))].b: @as(u8, @intCast(ch)) }: _
            |> captured { idx: pf.idx + 1 }
    |> for("The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP")
        ! each ch |> std/grid:stored { payload[@as(usize, @intCast(pf.idx))].b: @as(u8, @intCast(ch)) }: _
            |> captured { idx: pf.idx + 1 }
    |> for("The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP")
        ! each ch |> std/grid:stored { payload[@as(usize, @intCast(pf.idx))].b: @as(u8, @intCast(ch)) }: _
            |> captured { idx: pf.idx + 1 }
    |> for("The quick brown fox jumps over the lazy dog 0123456789 ABCDEFGHIJKLMNOP")
        ! each ch |> std/grid:stored { payload[@as(usize, @intCast(pf.idx))].b: @as(u8, @intCast(ch)) }: _
            |> captured { idx: pf.idx + 1 }

pub tor ret0 {} -> i64
ret0 -> 0

// sextet -> base64 char (goose symbol, verbatim)
pub tor symbol { b: u8 } -> u8
symbol = idv8(v: if (b == 63) @as(u8, 47) else 43): r3
    |> idv8(v: if (b < 62) b -% 4 else r3): r2
    |> idv8(v: if (b < 52) b +% 71 else r2): r1
    |> idv8(v: if (b < 26) b +% 65 else r1): r -> r

pub tor idv8 { v: u8 } -> u8
idv8 -> v

// base64 char -> sextet (goose value, verbatim)
pub tor value { c: u8 } -> u8
value = idv8(v: if (c == 47) @as(u8, 63) else 255): r4
    |> idv8(v: if (c == 43) @as(u8, 62) else r4): r3
    |> idv8(v: if (c >= 48 and c < 58) c +% 4 else r3): r2
    |> idv8(v: if (c >= 65 and c < 91) c -% 65 else r2): r1
    |> idv8(v: if (c >= 97 and c < 123) c -% 71 else r1): r -> r

// encode payload -> enc; produces encoded length 568
pub tor enc1 { it: usize } -> i64
enc1 = std/grid:walk { s: payload.b, 3, d: enc.c, 4 }
    ! each |> symbol(b: @divTrunc(s[0], 4)): t0
        |> symbol(b: @rem(s[0], 4) * 16 + @divTrunc(s[1], 16)): t1
        |> symbol(b: @rem(s[1], 16) * 4 + @divTrunc(s[2], 64)): t2
        |> symbol(b: @rem(s[2], 64)): t3
        |> std/grid:stored { d[0]: t0, d[1]: t1, d[2]: t2, d[3]: t3 }
    | tail |> symbol(b: @divTrunc(s[0], 4)): t0
        |> symbol(b: @rem(s[0], 4) * 16 + @divTrunc(s[1], 16)): t1
        |> symbol(b: @rem(s[1], 16) * 4): t2
        |> std/grid:stored { d[0]: t0, d[1]: t1, d[2]: t2, d[3]: 61 }
    | done |> ret0(): _ -> 568

// decode enc -> dec; produces decoded length 426
pub tor dec1 { it: usize } -> i64
 dec1 = std/grid:walk { s: enc.c, 4, d: dec.b, 3 }
    ! each |> value(c: s[0]): v0
        |> value(c: s[1]): v1
        |> value(c: s[2]): v2
        |> value(c: s[3]): v3
        |> std/grid:stored { d[0]: v0 *% 4 +% @divTrunc(v1, 16), d[1]: v1 *% 16 +% @divTrunc(v2, 4), d[2]: v2 *% 64 +% v3 }
    | tail |> value(c: s[0]): v0
        |> value(c: s[1]): v1
        |> value(c: s[2]): v2
        |> std/grid:stored { d[0]: v0 *% 4 +% @divTrunc(v1, 16), d[1]: v1 *% 16 +% @divTrunc(v2, 4) }
    | done |> ret0(): _ -> 426

// 15000 rounds of encode->decode, summing real lengths; i==0 adds dec[0]+dec[425]
capture { total: 0[i64] }
! as c |> for(0..15000)
    ! each it |> enc1(it: @as(usize, @intCast(it))): el
        |> dec1(it: @as(usize, @intCast(it))): dl
            |> captured { total: c.total + el + dl + @as(i64, @intFromBool(it == 0)) * (@as(i64, @intCast(dec[0].b)) + @as(i64, @intCast(dec[425].b))) }
| captured r0 |> std/io:print.ln("{{ r0.total:d }}")

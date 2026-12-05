import std/io
import std/grid
import std/store

std/grid:new(xtab, size: 65536) { v: 0[i64] }
std/grid:new(gx, size: 1) { v: 0[u64] }
std/grid:new(gs, size: 1) { v: 0[u64] }
std/store:new(st) { i: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

pub tor idvu { v: u64 } -> u64
idvu -> v

// xor8 — bit-by-bit xor (table fill only)
pub tor xor8 { a: i64, b: i64, r: i64, bit: i64 } -> i64
xor8 = if(a <= 0 and b <= 0)
| then -> r
| else
    |> idv(v: @rem(a, 2)): abit
    |> idv(v: @rem(b, 2)): bbit
    |> idv(v: @rem(abit + bbit, 2)): f
    |> idv(v: r + bit * f): nr
    |> xor8(a: @divTrunc(a, 2), b: @divTrunc(b, 2), r: nr, bit: bit * 2): q -> q

// xtfill — xtab[idx] = xor8(idx/256, idx%256)
pub tor xtfill { idx: i64 } -> i64
xtfill = if(idx >= 65536)
| then -> 0
| else
    |> xor8(a: @divTrunc(idx, 256), b: @rem(idx, 256), r: 0, bit: 1): xr
    |> std/grid:stored { xtab[@as(usize, @intCast(idx))].v: xr }
    |> xtfill(idx: idx + 1): q -> q

// xb — byte at divisor d=256^k of u64 v
pub tor xb { v: u64, d: u64 } -> u64
xb -> @as(u64, @intCast(@rem(@divTrunc(v, d), 256)))

// xw — xtab lookup for byte pair (xbyte*256 + wbyte) -> u64
pub tor xw { xb_: u64, wb: u64 } -> u64
xw = idv(v: xtab[@as(usize, @intCast(@as(i64, @intCast(xb_ * 256 + wb))))].v): t
    |> idvu(v: @as(u64, @intCast(t))): r -> r

// xor64 — v ^ w as u64 via byte table (flat: 16 extracts, 8 lookups)
pub tor xor64 { v: u64, w: u64 } -> u64
xor64 = xb(v, d: 1): xv0
    |> xb(v, d: 256): xv1
    |> xb(v, d: 65536): xv2
    |> xb(v, d: 16777216): xv3
    |> xb(v, d: 4294967296): xv4
    |> xb(v, d: 1099511627776): xv5
    |> xb(v, d: 281474976710656): xv6
    |> xb(v, d: 72057594037927936): xv7
    |> xb(v: w, d: 1): wv0
    |> xb(v: w, d: 256): wv1
    |> xb(v: w, d: 65536): wv2
    |> xb(v: w, d: 16777216): wv3
    |> xb(v: w, d: 4294967296): wv4
    |> xb(v: w, d: 1099511627776): wv5
    |> xb(v: w, d: 281474976710656): wv6
    |> xb(v: w, d: 72057594037927936): wv7
    |> xw(xb_: xv0, wb: wv0): t0
    |> xw(xb_: xv1, wb: wv1): t1
    |> xw(xb_: xv2, wb: wv2): t2
    |> xw(xb_: xv3, wb: wv3): t3
    |> xw(xb_: xv4, wb: wv4): t4
    |> xw(xb_: xv5, wb: wv5): t5
    |> xw(xb_: xv6, wb: wv6): t6
    |> xw(xb_: xv7, wb: wv7): t7
    |> idvu(v: t0 + t1 * 256 + t2 * 65536 + t3 * 16777216 + t4 * 4294967296 + t5 * 1099511627776 + t6 * 281474976710656 + t7 * 72057594037927936): r -> r

// w2step — one iteration: bx = bswap64(x ^ i); gs ^= bx; gx = bx
pub tor w2step {} -> i64
w2step = idvu(v: gx[0].v): x
    |> idvu(v: @as(u64, @intCast(@rem(st.i, 256)))): i0
    |> idvu(v: @as(u64, @intCast(@rem(@divTrunc(st.i, 256), 256)))): i1
    |> idvu(v: @as(u64, @intCast(@divTrunc(st.i, 65536)))): i2
    |> xb(v: x, d: 1): xv0
    |> xb(v: x, d: 256): xv1
    |> xb(v: x, d: 65536): xv2
    |> xb(v: x, d: 16777216): xv3
    |> xb(v: x, d: 4294967296): xv4
    |> xb(v: x, d: 1099511627776): xv5
    |> xb(v: x, d: 281474976710656): xv6
    |> xb(v: x, d: 72057594037927936): xv7
    |> xw(xb_: xv2, wb: i2): bx5
    |> xw(xb_: xv1, wb: i1): bx6
    |> xw(xb_: xv0, wb: i0): bx7
    |> idvu(v: xv7 + xv6 * 256 + xv5 * 65536 + xv4 * 16777216 + xv3 * 4294967296 + bx5 * 1099511627776 + bx6 * 281474976710656 + bx7 * 72057594037927936): bx
    |> std/grid:stored { gx[0].v: bx }
    |> xor64(v: gs[0].v, w: bx): ns
    |> std/grid:stored { gs[0].v: ns }
    |> ret0(): _ -> 0

// main — init, 10M iters, print x and sum (signed i64)
std/grid:stored { gx[0].v: @as(u64, 1311768467463790320) }
|> std/store:stored { st.i: 0 }
|> xtfill(idx: 0): _
|> for(0..10000000)
    ! each ii
        |> idv(v: @as(i64, @intCast(ii))): ti
        |> std/store:stored { st.i: ti }
        |> w2step(): _
    | done
    |> idv(v: @as(i64, @intCast(gx[0].v))): sx
    |> idv(v: @as(i64, @intCast(gs[0].v))): ss
    |> std/io:print.ln("{{ sx:d }}")
    |> std/io:print.ln("{{ ss:d }}")

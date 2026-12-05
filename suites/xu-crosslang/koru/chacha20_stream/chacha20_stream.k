import std/io
import std/grid
import std/store

std/grid:new(s, size: 16) { v: 0[i64] }
std/grid:new(pow2, size: 33) { v: 0[i64] }
std/grid:new(xtab, size: 65536) { v: 0[i64] }
std/store:new(st) { total: 0[i64], block: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// xor8 — bit-by-bit (table fill only)
pub tor xor8 { a: i64, b: i64, r: i64, bit: i64 } -> i64
xor8 = if(a <= 0 and b <= 0)
| then -> r
| else
    |> idv(v: @rem(a, 2)): abit
    |> idv(v: @rem(b, 2)): bbit
    |> idv(v: @rem(abit + bbit, 2)): f
    |> idv(v: r + bit * f): nr
    |> xor8(a: @divTrunc(a, 2), b: @divTrunc(b, 2), r: nr, bit: bit * 2): q -> q

pub tor xtfill { idx: i64 } -> i64
xtfill = if(idx >= 65536)
| then -> 0
| else
    |> xor8(a: @divTrunc(idx, 256), b: @rem(idx, 256), r: 0, bit: 1): xr
    |> std/grid:stored { xtab[@as(usize, @intCast(idx))].v: xr }
    |> xtfill(idx: idx + 1): q -> q

pub tor p2fill { k: i64 } -> i64
p2fill = if(k > 32)
| then -> 0
| else
    |> idv(v: pow2[@as(usize, @intCast(k - 1))].v * 2): p
    |> std/grid:stored { pow2[@as(usize, @intCast(k))].v: p }
    |> p2fill(k: k + 1): q -> q

// xb32 — byte k of u32-range v (d=256^k, k=0..3)
pub tor xb32 { v: i64, d: i64 } -> i64
xb32 -> @rem(@divTrunc(v, d), 256)

// xw32 — xor two u32-range bytes via xtab
pub tor xw32 { a: i64, b: i64 } -> i64
xw32 = idv(v: xtab[@as(usize, @intCast(a * 256 + b))].v): t -> t

// xor32 — full u32 xor via 4 byte lookups
pub tor xor32 { a: i64, b: i64 } -> i64
xor32 = xb32(v: a, d: 1): a0
    |> xb32(v: a, d: 256): a1
    |> xb32(v: a, d: 65536): a2
    |> xb32(v: a, d: 16777216): a3
    |> xb32(v: b, d: 1): b0
    |> xb32(v: b, d: 256): b1
    |> xb32(v: b, d: 65536): b2
    |> xb32(v: b, d: 16777216): b3
    |> xw32(a: a0, b: b0): t0
    |> xw32(a: a1, b: b1): t1
    |> xw32(a: a2, b: b2): t2
    |> xw32(a: a3, b: b3): t3
    |> idv(v: t0 + t1 * 256 + t2 * 65536 + t3 * 16777216): r -> r

// rotl — rotate_left(v,c) for c in {7,8,12,16}: (v*2^c mod 2^32)+(v>>32-c)
pub tor rotl { v: i64, c: i64 } -> i64
rotl = idv(v: pow2[@as(usize, @intCast(c))].v): pc
    |> idv(v: pow2[@as(usize, @intCast(32 - c))].v): pr
    |> idv(v: @rem(v * pc, 4294967296)): lo
    |> idv(v: @divTrunc(v, pr)): hi
    |> idv(v: lo + hi): r -> r

// sadd — (a+b) mod 2^32
pub tor sadd { a: i64, b: i64 } -> i64
sadd -> @rem(a + b, 4294967296)


// sread — read s[idx]

// sxor — xor32 wrapper


// qr — chacha quarter round; each step reads fresh state
pub tor qr { a: i64, b: i64, c: i64, d: i64 } -> i64
qr = sread(idx: a): a0
    |> sread(idx: b): b0
    |> sadd(a: a0, b: b0): na
    |> std/grid:stored { s[@as(usize, @intCast(a))].v: na }
    |> sread(idx: d): d0
    |> sxor(a: d0, b: na): xd
    |> rotl(v: xd, c: 16): rd
    |> std/grid:stored { s[@as(usize, @intCast(d))].v: rd }
    |> sread(idx: c): c0
    |> sadd(a: c0, b: rd): nc
    |> std/grid:stored { s[@as(usize, @intCast(c))].v: nc }
    |> sread(idx: b): b1
    |> sxor(a: b1, b: nc): xb1
    |> rotl(v: xb1, c: 12): rb1
    |> std/grid:stored { s[@as(usize, @intCast(b))].v: rb1 }
    |> sread(idx: a): a1
    |> sadd(a: a1, b: rb1): na2
    |> std/grid:stored { s[@as(usize, @intCast(a))].v: na2 }
    |> sread(idx: d): d1
    |> sxor(a: d1, b: na2): xd2
    |> rotl(v: xd2, c: 8): rd2
    |> std/grid:stored { s[@as(usize, @intCast(d))].v: rd2 }
    |> sread(idx: c): c1
    |> sadd(a: c1, b: rd2): nc2
    |> std/grid:stored { s[@as(usize, @intCast(c))].v: nc2 }
    |> sread(idx: b): b2
    |> sxor(a: b2, b: nc2): xb2
    |> rotl(v: xb2, c: 7): rb2
    |> std/grid:stored { s[@as(usize, @intCast(b))].v: rb2 }
    |> ret0(): _ -> 0

// sread — read s[idx]
pub tor sread { idx: i64 } -> i64
sread = idv(v: s[@as(usize, @intCast(idx))].v): t -> t

// sxor — xor32 wrapper (params a,b)
pub tor sxor { a: i64, b: i64 } -> i64
sxor = xor32(a, b): r -> r

// rounds — 10 double-rounds of 8 quarter-rounds
pub tor rounds { r: i64 } -> i64
rounds = if(r >= 10)
| then -> 0
| else
    |> qr(a: 0, b: 4, c: 8, d: 12): _
    |> qr(a: 1, b: 5, c: 9, d: 13): _
    |> qr(a: 2, b: 6, c: 10, d: 14): _
    |> qr(a: 3, b: 7, c: 11, d: 15): _
    |> qr(a: 0, b: 5, c: 10, d: 15): _
    |> qr(a: 1, b: 6, c: 11, d: 12): _
    |> qr(a: 2, b: 7, c: 8, d: 13): _
    |> qr(a: 3, b: 4, c: 9, d: 14): _
    |> rounds(r: r + 1): q -> q

// key8 — key[k] = (k*16843009) & 0xFFFFFFFF for k=0..7 (precomputed literals)
pub tor keyv { k: i64 } -> i64
keyv = if(k == 0)
| then -> 0
| else
    |> if(k == 1)
        | then -> 16843009
        | else
            |> if(k == 2)
                | then -> 33686018
                | else
                    |> if(k == 3)
                        | then -> 50529027
                        | else
                            |> if(k == 4)
                                | then -> 67372036
                                | else
                                    |> if(k == 5)
                                        | then -> 84215045
                                        | else
                                            |> if(k == 6)
                                                | then -> 101058054
                                                | else -> 117901063

// blockstep — one chacha block: setup state, 10 rounds, accumulate checksum
pub tor blockstep {} -> i64
blockstep = std/grid:stored { s[0].v: 1634760805, s[1].v: 857760878, s[2].v: 2036477234, s[3].v: 1797285236 }
    |> kfill(k: 0): _
    |> std/grid:stored { s[12].v: st.block, s[13].v: 305419896, s[14].v: 2596069104, s[15].v: 267246505 }
    |> rounds(r: 0): _
    |> sread(idx: 0): s0
    |> sread(idx: 5): s5
    |> sread(idx: 10): s10
    |> sread(idx: 15): s15
    |> idv(v: @rem(st.total + @rem(s0 + s5 + s10 + s15, 4294967296), 4294967296)): nt
    |> std/store:stored { st.total: nt, st.block: st.block + 1 }
    |> ret0(): _ -> 0

// kfill — s[4+k] = (key[k] + block) mod 2^32
pub tor kfill { k: i64 } -> i64
kfill = if(k >= 8)
| then -> 0
| else
    |> keyv(k): kv
    |> idv(v: @rem(kv + st.block, 4294967296)): sv
    |> std/grid:stored { s[@as(usize, @intCast(4 + k))].v: sv }
    |> kfill(k: k + 1): q -> q

// main
std/grid:stored { pow2[0].v: 1 }
|> p2fill(k: 1): _
|> xtfill(idx: 0): _
|> for(0..30000)
    ! each _
        |> blockstep(): _
    | done
    |> std/io:print.ln("{{ st.total:d }}")

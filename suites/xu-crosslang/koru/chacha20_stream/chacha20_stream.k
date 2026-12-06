import std/io
import std/grid
import std/store

std/grid:new(s, size: 16) { v: 0[u32] }
std/store:new(st) { total: 0[i64], block: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: u32 } -> u32
idv -> v
pub tor idw { v: i64 } -> i64
idw -> v
pub tor idwi { v: i64 } -> u32
idwi -> @as(u32, @intCast(v))

// qr — quarter round on u32 state; fresh reads per step
pub tor qr { a: i64, b: i64, c: i64, d: i64 } -> i64
qr = sread(idx: a): a0
    |> sread(idx: b): b0
    |> idv(v: a0 +% b0): na
    |> std/grid:stored { s[@as(usize, @intCast(a))].v: na }
    |> sread(idx: d): d0
    |> idv(v: d0 ^ na): xd
    |> rotl16(v: xd): rd
    |> std/grid:stored { s[@as(usize, @intCast(d))].v: rd }
    |> sread(idx: c): c0
    |> idv(v: c0 +% rd): nc
    |> std/grid:stored { s[@as(usize, @intCast(c))].v: nc }
    |> sread(idx: b): b1
    |> idv(v: b1 ^ nc): xb1
    |> rotl12(v: xb1): rb1
    |> std/grid:stored { s[@as(usize, @intCast(b))].v: rb1 }
    |> sread(idx: a): a1
    |> idv(v: a1 +% rb1): na2
    |> std/grid:stored { s[@as(usize, @intCast(a))].v: na2 }
    |> sread(idx: d): d1
    |> idv(v: d1 ^ na2): xd2
    |> rotl8(v: xd2): rd2
    |> std/grid:stored { s[@as(usize, @intCast(d))].v: rd2 }
    |> sread(idx: c): c1
    |> idv(v: c1 +% rd2): nc2
    |> std/grid:stored { s[@as(usize, @intCast(c))].v: nc2 }
    |> sread(idx: b): b2
    |> idv(v: b2 ^ nc2): xb2
    |> rotl7(v: xb2): rb2
    |> std/grid:stored { s[@as(usize, @intCast(b))].v: rb2 }
    |> ret0(): _ -> 0

pub tor sread { idx: i64 } -> u32
sread = idv(v: s[@as(usize, @intCast(idx))].v): t -> t

// comptime-amount rotations
pub tor rotl16 { v: u32 } -> u32
rotl16 -> (v << 16) + (v >> 16)
pub tor rotl12 { v: u32 } -> u32
rotl12 -> (v << 12) + (v >> 20)
pub tor rotl8 { v: u32 } -> u32
rotl8 -> (v << 8) + (v >> 24)
pub tor rotl7 { v: u32 } -> u32
rotl7 -> (v << 7) + (v >> 25)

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

pub tor keyv { k: i64 } -> u32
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

// kfill — s[4+k] = keyv(k) +% block32
pub tor kfill { k: i64 } -> i64
kfill = if(k >= 8)
| then -> 0
| else
    |> keyv(k): kv
    |> idwi(v: st.block): b32
    |> idv(v: kv +% b32): sv
    |> std/grid:stored { s[@as(usize, @intCast(4 + k))].v: sv }
    |> kfill(k: k + 1): q -> q

pub tor blockstep {} -> i64
blockstep = std/grid:stored { s[0].v: 1634760805, s[1].v: 857760878, s[2].v: 2036477234, s[3].v: 1797285236 }
    |> kfill(k: 0): _
    |> std/grid:stored { s[12].v: @as(u32, @intCast(st.block)), s[13].v: 305419896, s[14].v: 2596069104, s[15].v: 267246505 }
    |> rounds(r: 0): _
    |> sread(idx: 0): s0
    |> sread(idx: 5): s5
    |> sread(idx: 10): s10
    |> sread(idx: 15): s15
    |> idw(v: @as(i64, @intCast(s0)) + @as(i64, @intCast(s5)) + @as(i64, @intCast(s10)) + @as(i64, @intCast(s15))): wsum
    |> idw(v: @rem(st.total + @rem(wsum, 4294967296), 4294967296)): nt
    |> std/store:stored { st.total: nt, st.block: st.block + 1 }
    |> ret0(): _ -> 0

for(0..30000)
! each _
    |> blockstep(): _
| done
std/io:print.ln("{{ st.total:d }}")

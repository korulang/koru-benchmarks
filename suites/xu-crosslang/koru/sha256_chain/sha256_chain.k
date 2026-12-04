// sha256_chain — xu-crosslang port. body = 56-char literal x1024 =
// 57344B; h is HEX STRING (64 chars): chained msg = hexstr||body =
// 57408B. Oracle-verified semantics vs bench_crosslang.
import std/io
import std/grid

std/grid:new(lit, size: 56) { b: 0[u8] }
std/grid:new(hexv, size: 16) { b: 0[u8] }
std/grid:new(msg, size: 57472) { b: 0[u8] }
std/grid:new(dg, size: 32) { b: 0[u8] }
std/grid:new(hx, size: 65) { b: 0[u8] }
std/grid:new(w, size: 64) { v: 0[u32] }
std/grid:new(kt, size: 64) { v: 0[u32] }
std/grid:new(hh, size: 8) { v: 0[u32] }
std/grid:new(hs, size: 8) { v: 0[u32] }

std/grid:slice(hxview) { hx.b }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idvu { v: u32 } -> u32
idvu -> v

pub tor rnd { t: i64 } -> i64
rnd = if(t < 64)
| then
    |> idvu(v: hh[0].v): a
    |> idvu(v: hh[1].v): b
    |> idvu(v: hh[2].v): c
    |> idvu(v: hh[3].v): d
    |> idvu(v: hh[4].v): e
    |> idvu(v: hh[5].v): f
    |> idvu(v: hh[6].v): g
    |> idvu(v: hh[7].v): h
    |> idvu(v: ((e >> @as(u5, 6)) +% (e << @as(u5, 26))) ^ ((e >> @as(u5, 11)) +% (e << @as(u5, 21))) ^ ((e >> @as(u5, 25)) +% (e << @as(u5, 7)))): s1
    |> idvu(v: (e & f) ^ ((e ^ 0xFFFFFFFF) & g)): ch
    |> idvu(v: h +% s1 +% ch +% kt[@as(usize, @intCast(t))].v +% w[@as(usize, @intCast(t))].v): t1
    |> idvu(v: ((a >> @as(u5, 2)) +% (a << @as(u5, 30))) ^ ((a >> @as(u5, 13)) +% (a << @as(u5, 19))) ^ ((a >> @as(u5, 22)) +% (a << @as(u5, 10)))): s0
    |> idvu(v: (a & b) ^ (a & c) ^ (b & c)): mj
    |> idvu(v: s0 +% mj): t2
    |> idvu(v: t1 +% t2): a2
    |> idvu(v: d +% t1): e2
    |> std/grid:stored { hh[0].v: a2, hh[1].v: a, hh[2].v: b, hh[3].v: c, hh[4].v: e2, hh[5].v: e, hh[6].v: f, hh[7].v: g }
    |> rnd(t: t + 1): r -> r
| else -> 0

pub tor fillbody { i: i64, off: i64 } -> i64
fillbody = if(i < 57344)
| then |> std/grid:stored { msg[@as(usize, @intCast(off + i))].b: lit[@as(usize, @intCast(@rem(i, 56)))].b }: _
    |> fillbody(i: i + 1, off): r -> r
| else -> 0

pub tor block { b: i64 } -> i64
block = if(b >= 0)
| then
    |> std/grid:stored { w[0].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+0))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+1))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+2))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+3))].b)) }
    |> std/grid:stored { w[1].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+4))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+5))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+6))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+7))].b)) }
    |> std/grid:stored { w[2].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+8))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+9))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+10))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+11))].b)) }
    |> std/grid:stored { w[3].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+12))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+13))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+14))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+15))].b)) }
    |> std/grid:stored { w[4].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+16))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+17))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+18))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+19))].b)) }
    |> std/grid:stored { w[5].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+20))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+21))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+22))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+23))].b)) }
    |> std/grid:stored { w[6].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+24))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+25))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+26))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+27))].b)) }
    |> std/grid:stored { w[7].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+28))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+29))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+30))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+31))].b)) }
    |> std/grid:stored { w[8].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+32))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+33))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+34))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+35))].b)) }
    |> std/grid:stored { w[9].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+36))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+37))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+38))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+39))].b)) }
    |> std/grid:stored { w[10].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+40))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+41))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+42))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+43))].b)) }
    |> std/grid:stored { w[11].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+44))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+45))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+46))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+47))].b)) }
    |> std/grid:stored { w[12].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+48))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+49))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+50))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+51))].b)) }
    |> std/grid:stored { w[13].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+52))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+53))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+54))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+55))].b)) }
    |> std/grid:stored { w[14].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+56))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+57))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+58))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+59))].b)) }
    |> std/grid:stored { w[15].v: (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+60))].b)) << 24) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+61))].b)) << 16) +% (@as(u32, @intCast(msg[@as(usize, @intCast(b*64+62))].b)) << 8) +% @as(u32, @intCast(msg[@as(usize, @intCast(b*64+63))].b)) }
    |> std/grid:stored { w[16].v: ((((w[14].v >> @as(u5, 17)) +% (w[14].v << @as(u5, 15))) ^ ((w[14].v >> @as(u5, 19)) +% (w[14].v << @as(u5, 13))) ^ (w[14].v >> @as(u5, 10))) +% w[9].v +% (((w[1].v >> @as(u5, 7)) +% (w[1].v << @as(u5, 25))) ^ ((w[1].v >> @as(u5, 18)) +% (w[1].v << @as(u5, 14))) ^ (w[1].v >> @as(u5, 3))) +% w[0].v) }
    |> std/grid:stored { w[17].v: ((((w[15].v >> @as(u5, 17)) +% (w[15].v << @as(u5, 15))) ^ ((w[15].v >> @as(u5, 19)) +% (w[15].v << @as(u5, 13))) ^ (w[15].v >> @as(u5, 10))) +% w[10].v +% (((w[2].v >> @as(u5, 7)) +% (w[2].v << @as(u5, 25))) ^ ((w[2].v >> @as(u5, 18)) +% (w[2].v << @as(u5, 14))) ^ (w[2].v >> @as(u5, 3))) +% w[1].v) }
    |> std/grid:stored { w[18].v: ((((w[16].v >> @as(u5, 17)) +% (w[16].v << @as(u5, 15))) ^ ((w[16].v >> @as(u5, 19)) +% (w[16].v << @as(u5, 13))) ^ (w[16].v >> @as(u5, 10))) +% w[11].v +% (((w[3].v >> @as(u5, 7)) +% (w[3].v << @as(u5, 25))) ^ ((w[3].v >> @as(u5, 18)) +% (w[3].v << @as(u5, 14))) ^ (w[3].v >> @as(u5, 3))) +% w[2].v) }
    |> std/grid:stored { w[19].v: ((((w[17].v >> @as(u5, 17)) +% (w[17].v << @as(u5, 15))) ^ ((w[17].v >> @as(u5, 19)) +% (w[17].v << @as(u5, 13))) ^ (w[17].v >> @as(u5, 10))) +% w[12].v +% (((w[4].v >> @as(u5, 7)) +% (w[4].v << @as(u5, 25))) ^ ((w[4].v >> @as(u5, 18)) +% (w[4].v << @as(u5, 14))) ^ (w[4].v >> @as(u5, 3))) +% w[3].v) }
    |> std/grid:stored { w[20].v: ((((w[18].v >> @as(u5, 17)) +% (w[18].v << @as(u5, 15))) ^ ((w[18].v >> @as(u5, 19)) +% (w[18].v << @as(u5, 13))) ^ (w[18].v >> @as(u5, 10))) +% w[13].v +% (((w[5].v >> @as(u5, 7)) +% (w[5].v << @as(u5, 25))) ^ ((w[5].v >> @as(u5, 18)) +% (w[5].v << @as(u5, 14))) ^ (w[5].v >> @as(u5, 3))) +% w[4].v) }
    |> std/grid:stored { w[21].v: ((((w[19].v >> @as(u5, 17)) +% (w[19].v << @as(u5, 15))) ^ ((w[19].v >> @as(u5, 19)) +% (w[19].v << @as(u5, 13))) ^ (w[19].v >> @as(u5, 10))) +% w[14].v +% (((w[6].v >> @as(u5, 7)) +% (w[6].v << @as(u5, 25))) ^ ((w[6].v >> @as(u5, 18)) +% (w[6].v << @as(u5, 14))) ^ (w[6].v >> @as(u5, 3))) +% w[5].v) }
    |> std/grid:stored { w[22].v: ((((w[20].v >> @as(u5, 17)) +% (w[20].v << @as(u5, 15))) ^ ((w[20].v >> @as(u5, 19)) +% (w[20].v << @as(u5, 13))) ^ (w[20].v >> @as(u5, 10))) +% w[15].v +% (((w[7].v >> @as(u5, 7)) +% (w[7].v << @as(u5, 25))) ^ ((w[7].v >> @as(u5, 18)) +% (w[7].v << @as(u5, 14))) ^ (w[7].v >> @as(u5, 3))) +% w[6].v) }
    |> std/grid:stored { w[23].v: ((((w[21].v >> @as(u5, 17)) +% (w[21].v << @as(u5, 15))) ^ ((w[21].v >> @as(u5, 19)) +% (w[21].v << @as(u5, 13))) ^ (w[21].v >> @as(u5, 10))) +% w[16].v +% (((w[8].v >> @as(u5, 7)) +% (w[8].v << @as(u5, 25))) ^ ((w[8].v >> @as(u5, 18)) +% (w[8].v << @as(u5, 14))) ^ (w[8].v >> @as(u5, 3))) +% w[7].v) }
    |> std/grid:stored { w[24].v: ((((w[22].v >> @as(u5, 17)) +% (w[22].v << @as(u5, 15))) ^ ((w[22].v >> @as(u5, 19)) +% (w[22].v << @as(u5, 13))) ^ (w[22].v >> @as(u5, 10))) +% w[17].v +% (((w[9].v >> @as(u5, 7)) +% (w[9].v << @as(u5, 25))) ^ ((w[9].v >> @as(u5, 18)) +% (w[9].v << @as(u5, 14))) ^ (w[9].v >> @as(u5, 3))) +% w[8].v) }
    |> std/grid:stored { w[25].v: ((((w[23].v >> @as(u5, 17)) +% (w[23].v << @as(u5, 15))) ^ ((w[23].v >> @as(u5, 19)) +% (w[23].v << @as(u5, 13))) ^ (w[23].v >> @as(u5, 10))) +% w[18].v +% (((w[10].v >> @as(u5, 7)) +% (w[10].v << @as(u5, 25))) ^ ((w[10].v >> @as(u5, 18)) +% (w[10].v << @as(u5, 14))) ^ (w[10].v >> @as(u5, 3))) +% w[9].v) }
    |> std/grid:stored { w[26].v: ((((w[24].v >> @as(u5, 17)) +% (w[24].v << @as(u5, 15))) ^ ((w[24].v >> @as(u5, 19)) +% (w[24].v << @as(u5, 13))) ^ (w[24].v >> @as(u5, 10))) +% w[19].v +% (((w[11].v >> @as(u5, 7)) +% (w[11].v << @as(u5, 25))) ^ ((w[11].v >> @as(u5, 18)) +% (w[11].v << @as(u5, 14))) ^ (w[11].v >> @as(u5, 3))) +% w[10].v) }
    |> std/grid:stored { w[27].v: ((((w[25].v >> @as(u5, 17)) +% (w[25].v << @as(u5, 15))) ^ ((w[25].v >> @as(u5, 19)) +% (w[25].v << @as(u5, 13))) ^ (w[25].v >> @as(u5, 10))) +% w[20].v +% (((w[12].v >> @as(u5, 7)) +% (w[12].v << @as(u5, 25))) ^ ((w[12].v >> @as(u5, 18)) +% (w[12].v << @as(u5, 14))) ^ (w[12].v >> @as(u5, 3))) +% w[11].v) }
    |> std/grid:stored { w[28].v: ((((w[26].v >> @as(u5, 17)) +% (w[26].v << @as(u5, 15))) ^ ((w[26].v >> @as(u5, 19)) +% (w[26].v << @as(u5, 13))) ^ (w[26].v >> @as(u5, 10))) +% w[21].v +% (((w[13].v >> @as(u5, 7)) +% (w[13].v << @as(u5, 25))) ^ ((w[13].v >> @as(u5, 18)) +% (w[13].v << @as(u5, 14))) ^ (w[13].v >> @as(u5, 3))) +% w[12].v) }
    |> std/grid:stored { w[29].v: ((((w[27].v >> @as(u5, 17)) +% (w[27].v << @as(u5, 15))) ^ ((w[27].v >> @as(u5, 19)) +% (w[27].v << @as(u5, 13))) ^ (w[27].v >> @as(u5, 10))) +% w[22].v +% (((w[14].v >> @as(u5, 7)) +% (w[14].v << @as(u5, 25))) ^ ((w[14].v >> @as(u5, 18)) +% (w[14].v << @as(u5, 14))) ^ (w[14].v >> @as(u5, 3))) +% w[13].v) }
    |> std/grid:stored { w[30].v: ((((w[28].v >> @as(u5, 17)) +% (w[28].v << @as(u5, 15))) ^ ((w[28].v >> @as(u5, 19)) +% (w[28].v << @as(u5, 13))) ^ (w[28].v >> @as(u5, 10))) +% w[23].v +% (((w[15].v >> @as(u5, 7)) +% (w[15].v << @as(u5, 25))) ^ ((w[15].v >> @as(u5, 18)) +% (w[15].v << @as(u5, 14))) ^ (w[15].v >> @as(u5, 3))) +% w[14].v) }
    |> std/grid:stored { w[31].v: ((((w[29].v >> @as(u5, 17)) +% (w[29].v << @as(u5, 15))) ^ ((w[29].v >> @as(u5, 19)) +% (w[29].v << @as(u5, 13))) ^ (w[29].v >> @as(u5, 10))) +% w[24].v +% (((w[16].v >> @as(u5, 7)) +% (w[16].v << @as(u5, 25))) ^ ((w[16].v >> @as(u5, 18)) +% (w[16].v << @as(u5, 14))) ^ (w[16].v >> @as(u5, 3))) +% w[15].v) }
    |> std/grid:stored { w[32].v: ((((w[30].v >> @as(u5, 17)) +% (w[30].v << @as(u5, 15))) ^ ((w[30].v >> @as(u5, 19)) +% (w[30].v << @as(u5, 13))) ^ (w[30].v >> @as(u5, 10))) +% w[25].v +% (((w[17].v >> @as(u5, 7)) +% (w[17].v << @as(u5, 25))) ^ ((w[17].v >> @as(u5, 18)) +% (w[17].v << @as(u5, 14))) ^ (w[17].v >> @as(u5, 3))) +% w[16].v) }
    |> std/grid:stored { w[33].v: ((((w[31].v >> @as(u5, 17)) +% (w[31].v << @as(u5, 15))) ^ ((w[31].v >> @as(u5, 19)) +% (w[31].v << @as(u5, 13))) ^ (w[31].v >> @as(u5, 10))) +% w[26].v +% (((w[18].v >> @as(u5, 7)) +% (w[18].v << @as(u5, 25))) ^ ((w[18].v >> @as(u5, 18)) +% (w[18].v << @as(u5, 14))) ^ (w[18].v >> @as(u5, 3))) +% w[17].v) }
    |> std/grid:stored { w[34].v: ((((w[32].v >> @as(u5, 17)) +% (w[32].v << @as(u5, 15))) ^ ((w[32].v >> @as(u5, 19)) +% (w[32].v << @as(u5, 13))) ^ (w[32].v >> @as(u5, 10))) +% w[27].v +% (((w[19].v >> @as(u5, 7)) +% (w[19].v << @as(u5, 25))) ^ ((w[19].v >> @as(u5, 18)) +% (w[19].v << @as(u5, 14))) ^ (w[19].v >> @as(u5, 3))) +% w[18].v) }
    |> std/grid:stored { w[35].v: ((((w[33].v >> @as(u5, 17)) +% (w[33].v << @as(u5, 15))) ^ ((w[33].v >> @as(u5, 19)) +% (w[33].v << @as(u5, 13))) ^ (w[33].v >> @as(u5, 10))) +% w[28].v +% (((w[20].v >> @as(u5, 7)) +% (w[20].v << @as(u5, 25))) ^ ((w[20].v >> @as(u5, 18)) +% (w[20].v << @as(u5, 14))) ^ (w[20].v >> @as(u5, 3))) +% w[19].v) }
    |> std/grid:stored { w[36].v: ((((w[34].v >> @as(u5, 17)) +% (w[34].v << @as(u5, 15))) ^ ((w[34].v >> @as(u5, 19)) +% (w[34].v << @as(u5, 13))) ^ (w[34].v >> @as(u5, 10))) +% w[29].v +% (((w[21].v >> @as(u5, 7)) +% (w[21].v << @as(u5, 25))) ^ ((w[21].v >> @as(u5, 18)) +% (w[21].v << @as(u5, 14))) ^ (w[21].v >> @as(u5, 3))) +% w[20].v) }
    |> std/grid:stored { w[37].v: ((((w[35].v >> @as(u5, 17)) +% (w[35].v << @as(u5, 15))) ^ ((w[35].v >> @as(u5, 19)) +% (w[35].v << @as(u5, 13))) ^ (w[35].v >> @as(u5, 10))) +% w[30].v +% (((w[22].v >> @as(u5, 7)) +% (w[22].v << @as(u5, 25))) ^ ((w[22].v >> @as(u5, 18)) +% (w[22].v << @as(u5, 14))) ^ (w[22].v >> @as(u5, 3))) +% w[21].v) }
    |> std/grid:stored { w[38].v: ((((w[36].v >> @as(u5, 17)) +% (w[36].v << @as(u5, 15))) ^ ((w[36].v >> @as(u5, 19)) +% (w[36].v << @as(u5, 13))) ^ (w[36].v >> @as(u5, 10))) +% w[31].v +% (((w[23].v >> @as(u5, 7)) +% (w[23].v << @as(u5, 25))) ^ ((w[23].v >> @as(u5, 18)) +% (w[23].v << @as(u5, 14))) ^ (w[23].v >> @as(u5, 3))) +% w[22].v) }
    |> std/grid:stored { w[39].v: ((((w[37].v >> @as(u5, 17)) +% (w[37].v << @as(u5, 15))) ^ ((w[37].v >> @as(u5, 19)) +% (w[37].v << @as(u5, 13))) ^ (w[37].v >> @as(u5, 10))) +% w[32].v +% (((w[24].v >> @as(u5, 7)) +% (w[24].v << @as(u5, 25))) ^ ((w[24].v >> @as(u5, 18)) +% (w[24].v << @as(u5, 14))) ^ (w[24].v >> @as(u5, 3))) +% w[23].v) }
    |> std/grid:stored { w[40].v: ((((w[38].v >> @as(u5, 17)) +% (w[38].v << @as(u5, 15))) ^ ((w[38].v >> @as(u5, 19)) +% (w[38].v << @as(u5, 13))) ^ (w[38].v >> @as(u5, 10))) +% w[33].v +% (((w[25].v >> @as(u5, 7)) +% (w[25].v << @as(u5, 25))) ^ ((w[25].v >> @as(u5, 18)) +% (w[25].v << @as(u5, 14))) ^ (w[25].v >> @as(u5, 3))) +% w[24].v) }
    |> std/grid:stored { w[41].v: ((((w[39].v >> @as(u5, 17)) +% (w[39].v << @as(u5, 15))) ^ ((w[39].v >> @as(u5, 19)) +% (w[39].v << @as(u5, 13))) ^ (w[39].v >> @as(u5, 10))) +% w[34].v +% (((w[26].v >> @as(u5, 7)) +% (w[26].v << @as(u5, 25))) ^ ((w[26].v >> @as(u5, 18)) +% (w[26].v << @as(u5, 14))) ^ (w[26].v >> @as(u5, 3))) +% w[25].v) }
    |> std/grid:stored { w[42].v: ((((w[40].v >> @as(u5, 17)) +% (w[40].v << @as(u5, 15))) ^ ((w[40].v >> @as(u5, 19)) +% (w[40].v << @as(u5, 13))) ^ (w[40].v >> @as(u5, 10))) +% w[35].v +% (((w[27].v >> @as(u5, 7)) +% (w[27].v << @as(u5, 25))) ^ ((w[27].v >> @as(u5, 18)) +% (w[27].v << @as(u5, 14))) ^ (w[27].v >> @as(u5, 3))) +% w[26].v) }
    |> std/grid:stored { w[43].v: ((((w[41].v >> @as(u5, 17)) +% (w[41].v << @as(u5, 15))) ^ ((w[41].v >> @as(u5, 19)) +% (w[41].v << @as(u5, 13))) ^ (w[41].v >> @as(u5, 10))) +% w[36].v +% (((w[28].v >> @as(u5, 7)) +% (w[28].v << @as(u5, 25))) ^ ((w[28].v >> @as(u5, 18)) +% (w[28].v << @as(u5, 14))) ^ (w[28].v >> @as(u5, 3))) +% w[27].v) }
    |> std/grid:stored { w[44].v: ((((w[42].v >> @as(u5, 17)) +% (w[42].v << @as(u5, 15))) ^ ((w[42].v >> @as(u5, 19)) +% (w[42].v << @as(u5, 13))) ^ (w[42].v >> @as(u5, 10))) +% w[37].v +% (((w[29].v >> @as(u5, 7)) +% (w[29].v << @as(u5, 25))) ^ ((w[29].v >> @as(u5, 18)) +% (w[29].v << @as(u5, 14))) ^ (w[29].v >> @as(u5, 3))) +% w[28].v) }
    |> std/grid:stored { w[45].v: ((((w[43].v >> @as(u5, 17)) +% (w[43].v << @as(u5, 15))) ^ ((w[43].v >> @as(u5, 19)) +% (w[43].v << @as(u5, 13))) ^ (w[43].v >> @as(u5, 10))) +% w[38].v +% (((w[30].v >> @as(u5, 7)) +% (w[30].v << @as(u5, 25))) ^ ((w[30].v >> @as(u5, 18)) +% (w[30].v << @as(u5, 14))) ^ (w[30].v >> @as(u5, 3))) +% w[29].v) }
    |> std/grid:stored { w[46].v: ((((w[44].v >> @as(u5, 17)) +% (w[44].v << @as(u5, 15))) ^ ((w[44].v >> @as(u5, 19)) +% (w[44].v << @as(u5, 13))) ^ (w[44].v >> @as(u5, 10))) +% w[39].v +% (((w[31].v >> @as(u5, 7)) +% (w[31].v << @as(u5, 25))) ^ ((w[31].v >> @as(u5, 18)) +% (w[31].v << @as(u5, 14))) ^ (w[31].v >> @as(u5, 3))) +% w[30].v) }
    |> std/grid:stored { w[47].v: ((((w[45].v >> @as(u5, 17)) +% (w[45].v << @as(u5, 15))) ^ ((w[45].v >> @as(u5, 19)) +% (w[45].v << @as(u5, 13))) ^ (w[45].v >> @as(u5, 10))) +% w[40].v +% (((w[32].v >> @as(u5, 7)) +% (w[32].v << @as(u5, 25))) ^ ((w[32].v >> @as(u5, 18)) +% (w[32].v << @as(u5, 14))) ^ (w[32].v >> @as(u5, 3))) +% w[31].v) }
    |> std/grid:stored { w[48].v: ((((w[46].v >> @as(u5, 17)) +% (w[46].v << @as(u5, 15))) ^ ((w[46].v >> @as(u5, 19)) +% (w[46].v << @as(u5, 13))) ^ (w[46].v >> @as(u5, 10))) +% w[41].v +% (((w[33].v >> @as(u5, 7)) +% (w[33].v << @as(u5, 25))) ^ ((w[33].v >> @as(u5, 18)) +% (w[33].v << @as(u5, 14))) ^ (w[33].v >> @as(u5, 3))) +% w[32].v) }
    |> std/grid:stored { w[49].v: ((((w[47].v >> @as(u5, 17)) +% (w[47].v << @as(u5, 15))) ^ ((w[47].v >> @as(u5, 19)) +% (w[47].v << @as(u5, 13))) ^ (w[47].v >> @as(u5, 10))) +% w[42].v +% (((w[34].v >> @as(u5, 7)) +% (w[34].v << @as(u5, 25))) ^ ((w[34].v >> @as(u5, 18)) +% (w[34].v << @as(u5, 14))) ^ (w[34].v >> @as(u5, 3))) +% w[33].v) }
    |> std/grid:stored { w[50].v: ((((w[48].v >> @as(u5, 17)) +% (w[48].v << @as(u5, 15))) ^ ((w[48].v >> @as(u5, 19)) +% (w[48].v << @as(u5, 13))) ^ (w[48].v >> @as(u5, 10))) +% w[43].v +% (((w[35].v >> @as(u5, 7)) +% (w[35].v << @as(u5, 25))) ^ ((w[35].v >> @as(u5, 18)) +% (w[35].v << @as(u5, 14))) ^ (w[35].v >> @as(u5, 3))) +% w[34].v) }
    |> std/grid:stored { w[51].v: ((((w[49].v >> @as(u5, 17)) +% (w[49].v << @as(u5, 15))) ^ ((w[49].v >> @as(u5, 19)) +% (w[49].v << @as(u5, 13))) ^ (w[49].v >> @as(u5, 10))) +% w[44].v +% (((w[36].v >> @as(u5, 7)) +% (w[36].v << @as(u5, 25))) ^ ((w[36].v >> @as(u5, 18)) +% (w[36].v << @as(u5, 14))) ^ (w[36].v >> @as(u5, 3))) +% w[35].v) }
    |> std/grid:stored { w[52].v: ((((w[50].v >> @as(u5, 17)) +% (w[50].v << @as(u5, 15))) ^ ((w[50].v >> @as(u5, 19)) +% (w[50].v << @as(u5, 13))) ^ (w[50].v >> @as(u5, 10))) +% w[45].v +% (((w[37].v >> @as(u5, 7)) +% (w[37].v << @as(u5, 25))) ^ ((w[37].v >> @as(u5, 18)) +% (w[37].v << @as(u5, 14))) ^ (w[37].v >> @as(u5, 3))) +% w[36].v) }
    |> std/grid:stored { w[53].v: ((((w[51].v >> @as(u5, 17)) +% (w[51].v << @as(u5, 15))) ^ ((w[51].v >> @as(u5, 19)) +% (w[51].v << @as(u5, 13))) ^ (w[51].v >> @as(u5, 10))) +% w[46].v +% (((w[38].v >> @as(u5, 7)) +% (w[38].v << @as(u5, 25))) ^ ((w[38].v >> @as(u5, 18)) +% (w[38].v << @as(u5, 14))) ^ (w[38].v >> @as(u5, 3))) +% w[37].v) }
    |> std/grid:stored { w[54].v: ((((w[52].v >> @as(u5, 17)) +% (w[52].v << @as(u5, 15))) ^ ((w[52].v >> @as(u5, 19)) +% (w[52].v << @as(u5, 13))) ^ (w[52].v >> @as(u5, 10))) +% w[47].v +% (((w[39].v >> @as(u5, 7)) +% (w[39].v << @as(u5, 25))) ^ ((w[39].v >> @as(u5, 18)) +% (w[39].v << @as(u5, 14))) ^ (w[39].v >> @as(u5, 3))) +% w[38].v) }
    |> std/grid:stored { w[55].v: ((((w[53].v >> @as(u5, 17)) +% (w[53].v << @as(u5, 15))) ^ ((w[53].v >> @as(u5, 19)) +% (w[53].v << @as(u5, 13))) ^ (w[53].v >> @as(u5, 10))) +% w[48].v +% (((w[40].v >> @as(u5, 7)) +% (w[40].v << @as(u5, 25))) ^ ((w[40].v >> @as(u5, 18)) +% (w[40].v << @as(u5, 14))) ^ (w[40].v >> @as(u5, 3))) +% w[39].v) }
    |> std/grid:stored { w[56].v: ((((w[54].v >> @as(u5, 17)) +% (w[54].v << @as(u5, 15))) ^ ((w[54].v >> @as(u5, 19)) +% (w[54].v << @as(u5, 13))) ^ (w[54].v >> @as(u5, 10))) +% w[49].v +% (((w[41].v >> @as(u5, 7)) +% (w[41].v << @as(u5, 25))) ^ ((w[41].v >> @as(u5, 18)) +% (w[41].v << @as(u5, 14))) ^ (w[41].v >> @as(u5, 3))) +% w[40].v) }
    |> std/grid:stored { w[57].v: ((((w[55].v >> @as(u5, 17)) +% (w[55].v << @as(u5, 15))) ^ ((w[55].v >> @as(u5, 19)) +% (w[55].v << @as(u5, 13))) ^ (w[55].v >> @as(u5, 10))) +% w[50].v +% (((w[42].v >> @as(u5, 7)) +% (w[42].v << @as(u5, 25))) ^ ((w[42].v >> @as(u5, 18)) +% (w[42].v << @as(u5, 14))) ^ (w[42].v >> @as(u5, 3))) +% w[41].v) }
    |> std/grid:stored { w[58].v: ((((w[56].v >> @as(u5, 17)) +% (w[56].v << @as(u5, 15))) ^ ((w[56].v >> @as(u5, 19)) +% (w[56].v << @as(u5, 13))) ^ (w[56].v >> @as(u5, 10))) +% w[51].v +% (((w[43].v >> @as(u5, 7)) +% (w[43].v << @as(u5, 25))) ^ ((w[43].v >> @as(u5, 18)) +% (w[43].v << @as(u5, 14))) ^ (w[43].v >> @as(u5, 3))) +% w[42].v) }
    |> std/grid:stored { w[59].v: ((((w[57].v >> @as(u5, 17)) +% (w[57].v << @as(u5, 15))) ^ ((w[57].v >> @as(u5, 19)) +% (w[57].v << @as(u5, 13))) ^ (w[57].v >> @as(u5, 10))) +% w[52].v +% (((w[44].v >> @as(u5, 7)) +% (w[44].v << @as(u5, 25))) ^ ((w[44].v >> @as(u5, 18)) +% (w[44].v << @as(u5, 14))) ^ (w[44].v >> @as(u5, 3))) +% w[43].v) }
    |> std/grid:stored { w[60].v: ((((w[58].v >> @as(u5, 17)) +% (w[58].v << @as(u5, 15))) ^ ((w[58].v >> @as(u5, 19)) +% (w[58].v << @as(u5, 13))) ^ (w[58].v >> @as(u5, 10))) +% w[53].v +% (((w[45].v >> @as(u5, 7)) +% (w[45].v << @as(u5, 25))) ^ ((w[45].v >> @as(u5, 18)) +% (w[45].v << @as(u5, 14))) ^ (w[45].v >> @as(u5, 3))) +% w[44].v) }
    |> std/grid:stored { w[61].v: ((((w[59].v >> @as(u5, 17)) +% (w[59].v << @as(u5, 15))) ^ ((w[59].v >> @as(u5, 19)) +% (w[59].v << @as(u5, 13))) ^ (w[59].v >> @as(u5, 10))) +% w[54].v +% (((w[46].v >> @as(u5, 7)) +% (w[46].v << @as(u5, 25))) ^ ((w[46].v >> @as(u5, 18)) +% (w[46].v << @as(u5, 14))) ^ (w[46].v >> @as(u5, 3))) +% w[45].v) }
    |> std/grid:stored { w[62].v: ((((w[60].v >> @as(u5, 17)) +% (w[60].v << @as(u5, 15))) ^ ((w[60].v >> @as(u5, 19)) +% (w[60].v << @as(u5, 13))) ^ (w[60].v >> @as(u5, 10))) +% w[55].v +% (((w[47].v >> @as(u5, 7)) +% (w[47].v << @as(u5, 25))) ^ ((w[47].v >> @as(u5, 18)) +% (w[47].v << @as(u5, 14))) ^ (w[47].v >> @as(u5, 3))) +% w[46].v) }
    |> std/grid:stored { w[63].v: ((((w[61].v >> @as(u5, 17)) +% (w[61].v << @as(u5, 15))) ^ ((w[61].v >> @as(u5, 19)) +% (w[61].v << @as(u5, 13))) ^ (w[61].v >> @as(u5, 10))) +% w[56].v +% (((w[48].v >> @as(u5, 7)) +% (w[48].v << @as(u5, 25))) ^ ((w[48].v >> @as(u5, 18)) +% (w[48].v << @as(u5, 14))) ^ (w[48].v >> @as(u5, 3))) +% w[47].v) }
    |> std/grid:stored { hh[0].v: hs[0].v, hh[1].v: hs[1].v, hh[2].v: hs[2].v, hh[3].v: hs[3].v, hh[4].v: hs[4].v, hh[5].v: hs[5].v, hh[6].v: hs[6].v, hh[7].v: hs[7].v }
    |> rnd(t: 0): _
    |> std/grid:stored { hs[0].v: hs[0].v +% hh[0].v, hs[1].v: hs[1].v +% hh[1].v, hs[2].v: hs[2].v +% hh[2].v, hs[3].v: hs[3].v +% hh[3].v, hs[4].v: hs[4].v +% hh[4].v, hs[5].v: hs[5].v +% hh[5].v, hs[6].v: hs[6].v +% hh[6].v, hs[7].v: hs[7].v +% hh[7].v }
    |> ret0(): _ -> 0
| else -> 0

std/grid:stored { kt[0].v: 0x428a2f98, kt[1].v: 0x71374491, kt[2].v: 0xb5c0fbcf, kt[3].v: 0xe9b5dba5, kt[4].v: 0x3956c25b, kt[5].v: 0x59f111f1, kt[6].v: 0x923f82a4, kt[7].v: 0xab1c5ed5 }
    |> std/grid:stored { kt[8].v: 0xd807aa98, kt[9].v: 0x12835b01, kt[10].v: 0x243185be, kt[11].v: 0x550c7dc3, kt[12].v: 0x72be5d74, kt[13].v: 0x80deb1fe, kt[14].v: 0x9bdc06a7, kt[15].v: 0xc19bf174 }
    |> std/grid:stored { kt[16].v: 0xe49b69c1, kt[17].v: 0xefbe4786, kt[18].v: 0x0fc19dc6, kt[19].v: 0x240ca1cc, kt[20].v: 0x2de92c6f, kt[21].v: 0x4a7484aa, kt[22].v: 0x5cb0a9dc, kt[23].v: 0x76f988da }
    |> std/grid:stored { kt[24].v: 0x983e5152, kt[25].v: 0xa831c66d, kt[26].v: 0xb00327c8, kt[27].v: 0xbf597fc7, kt[28].v: 0xc6e00bf3, kt[29].v: 0xd5a79147, kt[30].v: 0x06ca6351, kt[31].v: 0x14292967 }
    |> std/grid:stored { kt[32].v: 0x27b70a85, kt[33].v: 0x2e1b2138, kt[34].v: 0x4d2c6dfc, kt[35].v: 0x53380d13, kt[36].v: 0x650a7354, kt[37].v: 0x766a0abb, kt[38].v: 0x81c2c92e, kt[39].v: 0x92722c85 }
    |> std/grid:stored { kt[40].v: 0xa2bfe8a1, kt[41].v: 0xa81a664b, kt[42].v: 0xc24b8b70, kt[43].v: 0xc76c51a3, kt[44].v: 0xd192e819, kt[45].v: 0xd6990624, kt[46].v: 0xf40e3585, kt[47].v: 0x106aa070 }
    |> std/grid:stored { kt[48].v: 0x19a4c116, kt[49].v: 0x1e376c08, kt[50].v: 0x2748774c, kt[51].v: 0x34b0bcb5, kt[52].v: 0x391c0cb3, kt[53].v: 0x4ed8aa4a, kt[54].v: 0x5b9cca4f, kt[55].v: 0x682e6ff3 }
    |> std/grid:stored { kt[56].v: 0x748f82ee, kt[57].v: 0x78a5636f, kt[58].v: 0x84c87814, kt[59].v: 0x8cc70208, kt[60].v: 0x90befffa, kt[61].v: 0xa4506ceb, kt[62].v: 0xbef9a3f7, kt[63].v: 0xc67178f2 }
    |> std/grid:stored { hs[0].v: 0x6a09e667, hs[1].v: 0xbb67ae85, hs[2].v: 0x3c6ef372, hs[3].v: 0xa54ff53a, hs[4].v: 0x510e527f, hs[5].v: 0x9b05688c, hs[6].v: 0x1f83d9ab, hs[7].v: 0x5be0cd19 }
capture { idx: 0[i64] }
! as c1 |> for("The quick brown fox jumps over the lazy dog. 0123456789.")
    ! each ch |> std/grid:stored { lit[@as(usize, @intCast(c1.idx))].b: @as(u8, @intCast(ch)) }: _
        |> captured { idx: c1.idx + 1 }
capture { idx: 0[i64] }
! as c2 |> for("0123456789abcdef")
    ! each ch |> std/grid:stored { hexv[@as(usize, @intCast(c2.idx))].b: @as(u8, @intCast(ch)) }: _
        |> captured { idx: c2.idx + 1 }
fillbody(i: 0, off: 0): _
    |> std/grid:stored { msg[57344].b: 128 }
    |> std/grid:stored { msg[57400].b: 0 }
    |> std/grid:stored { msg[57401].b: 0 }
    |> std/grid:stored { msg[57402].b: 0 }
    |> std/grid:stored { msg[57403].b: 0 }
    |> std/grid:stored { msg[57404].b: 0 }
    |> std/grid:stored { msg[57405].b: 7 }
    |> std/grid:stored { msg[57406].b: 0 }
    |> std/grid:stored { msg[57407].b: 0 }
for(0..897)
! each b |> block(b: @as(i64, @intCast(b))): _
std/grid:stored { dg[0].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[1].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[2].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[3].b: (@as(u8, @intCast(hs[0].v & 255))) }
    |> std/grid:stored { dg[4].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[5].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[6].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[7].b: (@as(u8, @intCast(hs[1].v & 255))) }
    |> std/grid:stored { dg[8].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[9].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[10].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[11].b: (@as(u8, @intCast(hs[2].v & 255))) }
    |> std/grid:stored { dg[12].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[13].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[14].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[15].b: (@as(u8, @intCast(hs[3].v & 255))) }
    |> std/grid:stored { dg[16].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[17].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[18].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[19].b: (@as(u8, @intCast(hs[4].v & 255))) }
    |> std/grid:stored { dg[20].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[21].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[22].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[23].b: (@as(u8, @intCast(hs[5].v & 255))) }
    |> std/grid:stored { dg[24].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[25].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[26].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[27].b: (@as(u8, @intCast(hs[6].v & 255))) }
    |> std/grid:stored { dg[28].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[29].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[30].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[31].b: (@as(u8, @intCast(hs[7].v & 255))) }
    |> std/grid:stored { msg[0].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) >> @as(u5, 4)))].b, msg[1].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) & 15))].b }
    |> std/grid:stored { msg[2].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) >> @as(u5, 4)))].b, msg[3].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) & 15))].b }
    |> std/grid:stored { msg[4].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) >> @as(u5, 4)))].b, msg[5].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) & 15))].b }
    |> std/grid:stored { msg[6].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) >> @as(u5, 4)))].b, msg[7].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) & 15))].b }
    |> std/grid:stored { msg[8].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) >> @as(u5, 4)))].b, msg[9].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) & 15))].b }
    |> std/grid:stored { msg[10].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) >> @as(u5, 4)))].b, msg[11].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) & 15))].b }
    |> std/grid:stored { msg[12].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) >> @as(u5, 4)))].b, msg[13].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) & 15))].b }
    |> std/grid:stored { msg[14].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) >> @as(u5, 4)))].b, msg[15].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) & 15))].b }
    |> std/grid:stored { msg[16].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) >> @as(u5, 4)))].b, msg[17].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) & 15))].b }
    |> std/grid:stored { msg[18].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) >> @as(u5, 4)))].b, msg[19].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) & 15))].b }
    |> std/grid:stored { msg[20].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) >> @as(u5, 4)))].b, msg[21].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) & 15))].b }
    |> std/grid:stored { msg[22].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) >> @as(u5, 4)))].b, msg[23].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) & 15))].b }
    |> std/grid:stored { msg[24].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) >> @as(u5, 4)))].b, msg[25].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) & 15))].b }
    |> std/grid:stored { msg[26].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) >> @as(u5, 4)))].b, msg[27].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) & 15))].b }
    |> std/grid:stored { msg[28].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) >> @as(u5, 4)))].b, msg[29].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) & 15))].b }
    |> std/grid:stored { msg[30].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) >> @as(u5, 4)))].b, msg[31].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) & 15))].b }
    |> std/grid:stored { msg[32].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) >> @as(u5, 4)))].b, msg[33].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) & 15))].b }
    |> std/grid:stored { msg[34].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) >> @as(u5, 4)))].b, msg[35].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) & 15))].b }
    |> std/grid:stored { msg[36].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) >> @as(u5, 4)))].b, msg[37].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) & 15))].b }
    |> std/grid:stored { msg[38].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) >> @as(u5, 4)))].b, msg[39].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) & 15))].b }
    |> std/grid:stored { msg[40].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) >> @as(u5, 4)))].b, msg[41].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) & 15))].b }
    |> std/grid:stored { msg[42].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) >> @as(u5, 4)))].b, msg[43].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) & 15))].b }
    |> std/grid:stored { msg[44].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) >> @as(u5, 4)))].b, msg[45].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) & 15))].b }
    |> std/grid:stored { msg[46].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) >> @as(u5, 4)))].b, msg[47].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) & 15))].b }
    |> std/grid:stored { msg[48].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) >> @as(u5, 4)))].b, msg[49].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) & 15))].b }
    |> std/grid:stored { msg[50].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) >> @as(u5, 4)))].b, msg[51].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) & 15))].b }
    |> std/grid:stored { msg[52].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) >> @as(u5, 4)))].b, msg[53].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) & 15))].b }
    |> std/grid:stored { msg[54].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) >> @as(u5, 4)))].b, msg[55].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) & 15))].b }
    |> std/grid:stored { msg[56].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) >> @as(u5, 4)))].b, msg[57].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) & 15))].b }
    |> std/grid:stored { msg[58].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) >> @as(u5, 4)))].b, msg[59].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) & 15))].b }
    |> std/grid:stored { msg[60].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) >> @as(u5, 4)))].b, msg[61].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) & 15))].b }
    |> std/grid:stored { msg[62].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) >> @as(u5, 4)))].b, msg[63].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) & 15))].b }
fillbody(i: 0, off: 64): _
    |> std/grid:stored { msg[57408].b: 128 }
    |> std/grid:stored { msg[57464].b: 0 }
    |> std/grid:stored { msg[57465].b: 0 }
    |> std/grid:stored { msg[57466].b: 0 }
    |> std/grid:stored { msg[57467].b: 0 }
    |> std/grid:stored { msg[57468].b: 0 }
    |> std/grid:stored { msg[57469].b: 7 }
    |> std/grid:stored { msg[57470].b: 2 }
    |> std/grid:stored { msg[57471].b: 0 }
    |> std/grid:stored { hs[0].v: 0x6a09e667, hs[1].v: 0xbb67ae85, hs[2].v: 0x3c6ef372, hs[3].v: 0xa54ff53a, hs[4].v: 0x510e527f, hs[5].v: 0x9b05688c, hs[6].v: 0x1f83d9ab, hs[7].v: 0x5be0cd19 }
for(0..898)
! each b |> block(b: @as(i64, @intCast(b))): _
std/grid:stored { dg[0].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[1].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[2].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[3].b: (@as(u8, @intCast(hs[0].v & 255))) }
    |> std/grid:stored { dg[4].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[5].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[6].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[7].b: (@as(u8, @intCast(hs[1].v & 255))) }
    |> std/grid:stored { dg[8].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[9].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[10].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[11].b: (@as(u8, @intCast(hs[2].v & 255))) }
    |> std/grid:stored { dg[12].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[13].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[14].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[15].b: (@as(u8, @intCast(hs[3].v & 255))) }
    |> std/grid:stored { dg[16].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[17].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[18].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[19].b: (@as(u8, @intCast(hs[4].v & 255))) }
    |> std/grid:stored { dg[20].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[21].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[22].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[23].b: (@as(u8, @intCast(hs[5].v & 255))) }
    |> std/grid:stored { dg[24].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[25].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[26].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[27].b: (@as(u8, @intCast(hs[6].v & 255))) }
    |> std/grid:stored { dg[28].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[29].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[30].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[31].b: (@as(u8, @intCast(hs[7].v & 255))) }
    |> std/grid:stored { msg[0].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) >> @as(u5, 4)))].b, msg[1].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) & 15))].b }
    |> std/grid:stored { msg[2].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) >> @as(u5, 4)))].b, msg[3].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) & 15))].b }
    |> std/grid:stored { msg[4].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) >> @as(u5, 4)))].b, msg[5].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) & 15))].b }
    |> std/grid:stored { msg[6].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) >> @as(u5, 4)))].b, msg[7].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) & 15))].b }
    |> std/grid:stored { msg[8].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) >> @as(u5, 4)))].b, msg[9].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) & 15))].b }
    |> std/grid:stored { msg[10].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) >> @as(u5, 4)))].b, msg[11].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) & 15))].b }
    |> std/grid:stored { msg[12].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) >> @as(u5, 4)))].b, msg[13].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) & 15))].b }
    |> std/grid:stored { msg[14].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) >> @as(u5, 4)))].b, msg[15].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) & 15))].b }
    |> std/grid:stored { msg[16].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) >> @as(u5, 4)))].b, msg[17].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) & 15))].b }
    |> std/grid:stored { msg[18].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) >> @as(u5, 4)))].b, msg[19].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) & 15))].b }
    |> std/grid:stored { msg[20].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) >> @as(u5, 4)))].b, msg[21].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) & 15))].b }
    |> std/grid:stored { msg[22].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) >> @as(u5, 4)))].b, msg[23].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) & 15))].b }
    |> std/grid:stored { msg[24].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) >> @as(u5, 4)))].b, msg[25].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) & 15))].b }
    |> std/grid:stored { msg[26].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) >> @as(u5, 4)))].b, msg[27].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) & 15))].b }
    |> std/grid:stored { msg[28].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) >> @as(u5, 4)))].b, msg[29].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) & 15))].b }
    |> std/grid:stored { msg[30].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) >> @as(u5, 4)))].b, msg[31].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) & 15))].b }
    |> std/grid:stored { msg[32].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) >> @as(u5, 4)))].b, msg[33].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) & 15))].b }
    |> std/grid:stored { msg[34].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) >> @as(u5, 4)))].b, msg[35].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) & 15))].b }
    |> std/grid:stored { msg[36].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) >> @as(u5, 4)))].b, msg[37].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) & 15))].b }
    |> std/grid:stored { msg[38].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) >> @as(u5, 4)))].b, msg[39].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) & 15))].b }
    |> std/grid:stored { msg[40].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) >> @as(u5, 4)))].b, msg[41].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) & 15))].b }
    |> std/grid:stored { msg[42].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) >> @as(u5, 4)))].b, msg[43].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) & 15))].b }
    |> std/grid:stored { msg[44].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) >> @as(u5, 4)))].b, msg[45].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) & 15))].b }
    |> std/grid:stored { msg[46].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) >> @as(u5, 4)))].b, msg[47].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) & 15))].b }
    |> std/grid:stored { msg[48].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) >> @as(u5, 4)))].b, msg[49].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) & 15))].b }
    |> std/grid:stored { msg[50].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) >> @as(u5, 4)))].b, msg[51].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) & 15))].b }
    |> std/grid:stored { msg[52].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) >> @as(u5, 4)))].b, msg[53].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) & 15))].b }
    |> std/grid:stored { msg[54].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) >> @as(u5, 4)))].b, msg[55].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) & 15))].b }
    |> std/grid:stored { msg[56].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) >> @as(u5, 4)))].b, msg[57].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) & 15))].b }
    |> std/grid:stored { msg[58].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) >> @as(u5, 4)))].b, msg[59].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) & 15))].b }
    |> std/grid:stored { msg[60].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) >> @as(u5, 4)))].b, msg[61].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) & 15))].b }
    |> std/grid:stored { msg[62].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) >> @as(u5, 4)))].b, msg[63].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) & 15))].b }
fillbody(i: 0, off: 64): _
    |> std/grid:stored { msg[57408].b: 128 }
    |> std/grid:stored { msg[57464].b: 0 }
    |> std/grid:stored { msg[57465].b: 0 }
    |> std/grid:stored { msg[57466].b: 0 }
    |> std/grid:stored { msg[57467].b: 0 }
    |> std/grid:stored { msg[57468].b: 0 }
    |> std/grid:stored { msg[57469].b: 7 }
    |> std/grid:stored { msg[57470].b: 2 }
    |> std/grid:stored { msg[57471].b: 0 }
    |> std/grid:stored { hs[0].v: 0x6a09e667, hs[1].v: 0xbb67ae85, hs[2].v: 0x3c6ef372, hs[3].v: 0xa54ff53a, hs[4].v: 0x510e527f, hs[5].v: 0x9b05688c, hs[6].v: 0x1f83d9ab, hs[7].v: 0x5be0cd19 }
for(0..898)
! each b |> block(b: @as(i64, @intCast(b))): _
std/grid:stored { dg[0].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[1].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[2].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[3].b: (@as(u8, @intCast(hs[0].v & 255))) }
    |> std/grid:stored { dg[4].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[5].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[6].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[7].b: (@as(u8, @intCast(hs[1].v & 255))) }
    |> std/grid:stored { dg[8].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[9].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[10].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[11].b: (@as(u8, @intCast(hs[2].v & 255))) }
    |> std/grid:stored { dg[12].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[13].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[14].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[15].b: (@as(u8, @intCast(hs[3].v & 255))) }
    |> std/grid:stored { dg[16].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[17].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[18].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[19].b: (@as(u8, @intCast(hs[4].v & 255))) }
    |> std/grid:stored { dg[20].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[21].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[22].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[23].b: (@as(u8, @intCast(hs[5].v & 255))) }
    |> std/grid:stored { dg[24].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[25].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[26].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[27].b: (@as(u8, @intCast(hs[6].v & 255))) }
    |> std/grid:stored { dg[28].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[29].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[30].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[31].b: (@as(u8, @intCast(hs[7].v & 255))) }
    |> std/grid:stored { msg[0].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) >> @as(u5, 4)))].b, msg[1].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) & 15))].b }
    |> std/grid:stored { msg[2].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) >> @as(u5, 4)))].b, msg[3].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) & 15))].b }
    |> std/grid:stored { msg[4].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) >> @as(u5, 4)))].b, msg[5].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) & 15))].b }
    |> std/grid:stored { msg[6].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) >> @as(u5, 4)))].b, msg[7].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) & 15))].b }
    |> std/grid:stored { msg[8].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) >> @as(u5, 4)))].b, msg[9].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) & 15))].b }
    |> std/grid:stored { msg[10].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) >> @as(u5, 4)))].b, msg[11].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) & 15))].b }
    |> std/grid:stored { msg[12].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) >> @as(u5, 4)))].b, msg[13].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) & 15))].b }
    |> std/grid:stored { msg[14].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) >> @as(u5, 4)))].b, msg[15].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) & 15))].b }
    |> std/grid:stored { msg[16].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) >> @as(u5, 4)))].b, msg[17].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) & 15))].b }
    |> std/grid:stored { msg[18].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) >> @as(u5, 4)))].b, msg[19].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) & 15))].b }
    |> std/grid:stored { msg[20].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) >> @as(u5, 4)))].b, msg[21].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) & 15))].b }
    |> std/grid:stored { msg[22].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) >> @as(u5, 4)))].b, msg[23].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) & 15))].b }
    |> std/grid:stored { msg[24].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) >> @as(u5, 4)))].b, msg[25].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) & 15))].b }
    |> std/grid:stored { msg[26].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) >> @as(u5, 4)))].b, msg[27].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) & 15))].b }
    |> std/grid:stored { msg[28].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) >> @as(u5, 4)))].b, msg[29].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) & 15))].b }
    |> std/grid:stored { msg[30].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) >> @as(u5, 4)))].b, msg[31].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) & 15))].b }
    |> std/grid:stored { msg[32].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) >> @as(u5, 4)))].b, msg[33].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) & 15))].b }
    |> std/grid:stored { msg[34].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) >> @as(u5, 4)))].b, msg[35].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) & 15))].b }
    |> std/grid:stored { msg[36].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) >> @as(u5, 4)))].b, msg[37].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) & 15))].b }
    |> std/grid:stored { msg[38].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) >> @as(u5, 4)))].b, msg[39].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) & 15))].b }
    |> std/grid:stored { msg[40].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) >> @as(u5, 4)))].b, msg[41].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) & 15))].b }
    |> std/grid:stored { msg[42].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) >> @as(u5, 4)))].b, msg[43].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) & 15))].b }
    |> std/grid:stored { msg[44].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) >> @as(u5, 4)))].b, msg[45].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) & 15))].b }
    |> std/grid:stored { msg[46].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) >> @as(u5, 4)))].b, msg[47].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) & 15))].b }
    |> std/grid:stored { msg[48].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) >> @as(u5, 4)))].b, msg[49].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) & 15))].b }
    |> std/grid:stored { msg[50].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) >> @as(u5, 4)))].b, msg[51].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) & 15))].b }
    |> std/grid:stored { msg[52].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) >> @as(u5, 4)))].b, msg[53].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) & 15))].b }
    |> std/grid:stored { msg[54].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) >> @as(u5, 4)))].b, msg[55].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) & 15))].b }
    |> std/grid:stored { msg[56].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) >> @as(u5, 4)))].b, msg[57].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) & 15))].b }
    |> std/grid:stored { msg[58].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) >> @as(u5, 4)))].b, msg[59].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) & 15))].b }
    |> std/grid:stored { msg[60].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) >> @as(u5, 4)))].b, msg[61].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) & 15))].b }
    |> std/grid:stored { msg[62].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) >> @as(u5, 4)))].b, msg[63].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) & 15))].b }
fillbody(i: 0, off: 64): _
    |> std/grid:stored { msg[57408].b: 128 }
    |> std/grid:stored { msg[57464].b: 0 }
    |> std/grid:stored { msg[57465].b: 0 }
    |> std/grid:stored { msg[57466].b: 0 }
    |> std/grid:stored { msg[57467].b: 0 }
    |> std/grid:stored { msg[57468].b: 0 }
    |> std/grid:stored { msg[57469].b: 7 }
    |> std/grid:stored { msg[57470].b: 2 }
    |> std/grid:stored { msg[57471].b: 0 }
    |> std/grid:stored { hs[0].v: 0x6a09e667, hs[1].v: 0xbb67ae85, hs[2].v: 0x3c6ef372, hs[3].v: 0xa54ff53a, hs[4].v: 0x510e527f, hs[5].v: 0x9b05688c, hs[6].v: 0x1f83d9ab, hs[7].v: 0x5be0cd19 }
for(0..898)
! each b |> block(b: @as(i64, @intCast(b))): _
std/grid:stored { dg[0].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[1].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[2].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[3].b: (@as(u8, @intCast(hs[0].v & 255))) }
    |> std/grid:stored { dg[4].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[5].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[6].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[7].b: (@as(u8, @intCast(hs[1].v & 255))) }
    |> std/grid:stored { dg[8].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[9].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[10].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[11].b: (@as(u8, @intCast(hs[2].v & 255))) }
    |> std/grid:stored { dg[12].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[13].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[14].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[15].b: (@as(u8, @intCast(hs[3].v & 255))) }
    |> std/grid:stored { dg[16].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[17].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[18].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[19].b: (@as(u8, @intCast(hs[4].v & 255))) }
    |> std/grid:stored { dg[20].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[21].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[22].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[23].b: (@as(u8, @intCast(hs[5].v & 255))) }
    |> std/grid:stored { dg[24].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[25].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[26].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[27].b: (@as(u8, @intCast(hs[6].v & 255))) }
    |> std/grid:stored { dg[28].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[29].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[30].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[31].b: (@as(u8, @intCast(hs[7].v & 255))) }
    |> std/grid:stored { msg[0].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) >> @as(u5, 4)))].b, msg[1].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) & 15))].b }
    |> std/grid:stored { msg[2].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) >> @as(u5, 4)))].b, msg[3].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) & 15))].b }
    |> std/grid:stored { msg[4].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) >> @as(u5, 4)))].b, msg[5].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) & 15))].b }
    |> std/grid:stored { msg[6].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) >> @as(u5, 4)))].b, msg[7].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) & 15))].b }
    |> std/grid:stored { msg[8].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) >> @as(u5, 4)))].b, msg[9].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) & 15))].b }
    |> std/grid:stored { msg[10].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) >> @as(u5, 4)))].b, msg[11].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) & 15))].b }
    |> std/grid:stored { msg[12].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) >> @as(u5, 4)))].b, msg[13].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) & 15))].b }
    |> std/grid:stored { msg[14].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) >> @as(u5, 4)))].b, msg[15].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) & 15))].b }
    |> std/grid:stored { msg[16].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) >> @as(u5, 4)))].b, msg[17].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) & 15))].b }
    |> std/grid:stored { msg[18].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) >> @as(u5, 4)))].b, msg[19].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) & 15))].b }
    |> std/grid:stored { msg[20].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) >> @as(u5, 4)))].b, msg[21].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) & 15))].b }
    |> std/grid:stored { msg[22].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) >> @as(u5, 4)))].b, msg[23].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) & 15))].b }
    |> std/grid:stored { msg[24].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) >> @as(u5, 4)))].b, msg[25].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) & 15))].b }
    |> std/grid:stored { msg[26].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) >> @as(u5, 4)))].b, msg[27].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) & 15))].b }
    |> std/grid:stored { msg[28].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) >> @as(u5, 4)))].b, msg[29].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) & 15))].b }
    |> std/grid:stored { msg[30].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) >> @as(u5, 4)))].b, msg[31].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) & 15))].b }
    |> std/grid:stored { msg[32].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) >> @as(u5, 4)))].b, msg[33].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) & 15))].b }
    |> std/grid:stored { msg[34].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) >> @as(u5, 4)))].b, msg[35].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) & 15))].b }
    |> std/grid:stored { msg[36].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) >> @as(u5, 4)))].b, msg[37].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) & 15))].b }
    |> std/grid:stored { msg[38].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) >> @as(u5, 4)))].b, msg[39].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) & 15))].b }
    |> std/grid:stored { msg[40].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) >> @as(u5, 4)))].b, msg[41].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) & 15))].b }
    |> std/grid:stored { msg[42].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) >> @as(u5, 4)))].b, msg[43].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) & 15))].b }
    |> std/grid:stored { msg[44].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) >> @as(u5, 4)))].b, msg[45].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) & 15))].b }
    |> std/grid:stored { msg[46].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) >> @as(u5, 4)))].b, msg[47].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) & 15))].b }
    |> std/grid:stored { msg[48].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) >> @as(u5, 4)))].b, msg[49].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) & 15))].b }
    |> std/grid:stored { msg[50].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) >> @as(u5, 4)))].b, msg[51].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) & 15))].b }
    |> std/grid:stored { msg[52].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) >> @as(u5, 4)))].b, msg[53].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) & 15))].b }
    |> std/grid:stored { msg[54].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) >> @as(u5, 4)))].b, msg[55].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) & 15))].b }
    |> std/grid:stored { msg[56].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) >> @as(u5, 4)))].b, msg[57].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) & 15))].b }
    |> std/grid:stored { msg[58].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) >> @as(u5, 4)))].b, msg[59].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) & 15))].b }
    |> std/grid:stored { msg[60].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) >> @as(u5, 4)))].b, msg[61].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) & 15))].b }
    |> std/grid:stored { msg[62].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) >> @as(u5, 4)))].b, msg[63].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) & 15))].b }
fillbody(i: 0, off: 64): _
    |> std/grid:stored { msg[57408].b: 128 }
    |> std/grid:stored { msg[57464].b: 0 }
    |> std/grid:stored { msg[57465].b: 0 }
    |> std/grid:stored { msg[57466].b: 0 }
    |> std/grid:stored { msg[57467].b: 0 }
    |> std/grid:stored { msg[57468].b: 0 }
    |> std/grid:stored { msg[57469].b: 7 }
    |> std/grid:stored { msg[57470].b: 2 }
    |> std/grid:stored { msg[57471].b: 0 }
    |> std/grid:stored { hs[0].v: 0x6a09e667, hs[1].v: 0xbb67ae85, hs[2].v: 0x3c6ef372, hs[3].v: 0xa54ff53a, hs[4].v: 0x510e527f, hs[5].v: 0x9b05688c, hs[6].v: 0x1f83d9ab, hs[7].v: 0x5be0cd19 }
for(0..898)
! each b |> block(b: @as(i64, @intCast(b))): _
std/grid:stored { dg[0].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[1].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[2].b: (@as(u8, @intCast((hs[0].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[3].b: (@as(u8, @intCast(hs[0].v & 255))) }
    |> std/grid:stored { dg[4].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[5].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[6].b: (@as(u8, @intCast((hs[1].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[7].b: (@as(u8, @intCast(hs[1].v & 255))) }
    |> std/grid:stored { dg[8].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[9].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[10].b: (@as(u8, @intCast((hs[2].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[11].b: (@as(u8, @intCast(hs[2].v & 255))) }
    |> std/grid:stored { dg[12].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[13].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[14].b: (@as(u8, @intCast((hs[3].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[15].b: (@as(u8, @intCast(hs[3].v & 255))) }
    |> std/grid:stored { dg[16].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[17].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[18].b: (@as(u8, @intCast((hs[4].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[19].b: (@as(u8, @intCast(hs[4].v & 255))) }
    |> std/grid:stored { dg[20].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[21].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[22].b: (@as(u8, @intCast((hs[5].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[23].b: (@as(u8, @intCast(hs[5].v & 255))) }
    |> std/grid:stored { dg[24].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[25].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[26].b: (@as(u8, @intCast((hs[6].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[27].b: (@as(u8, @intCast(hs[6].v & 255))) }
    |> std/grid:stored { dg[28].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 24)) & 255))) }
    |> std/grid:stored { dg[29].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 16)) & 255))) }
    |> std/grid:stored { dg[30].b: (@as(u8, @intCast((hs[7].v >> @as(u5, 8)) & 255))) }
    |> std/grid:stored { dg[31].b: (@as(u8, @intCast(hs[7].v & 255))) }
    |> std/grid:stored { hx[0].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) >> @as(u5, 4)))].b, hx[1].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[0].b)) & 15))].b }
    |> std/grid:stored { hx[2].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) >> @as(u5, 4)))].b, hx[3].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[1].b)) & 15))].b }
    |> std/grid:stored { hx[4].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) >> @as(u5, 4)))].b, hx[5].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[2].b)) & 15))].b }
    |> std/grid:stored { hx[6].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) >> @as(u5, 4)))].b, hx[7].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[3].b)) & 15))].b }
    |> std/grid:stored { hx[8].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) >> @as(u5, 4)))].b, hx[9].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[4].b)) & 15))].b }
    |> std/grid:stored { hx[10].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) >> @as(u5, 4)))].b, hx[11].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[5].b)) & 15))].b }
    |> std/grid:stored { hx[12].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) >> @as(u5, 4)))].b, hx[13].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[6].b)) & 15))].b }
    |> std/grid:stored { hx[14].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) >> @as(u5, 4)))].b, hx[15].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[7].b)) & 15))].b }
    |> std/grid:stored { hx[16].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) >> @as(u5, 4)))].b, hx[17].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[8].b)) & 15))].b }
    |> std/grid:stored { hx[18].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) >> @as(u5, 4)))].b, hx[19].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[9].b)) & 15))].b }
    |> std/grid:stored { hx[20].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) >> @as(u5, 4)))].b, hx[21].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[10].b)) & 15))].b }
    |> std/grid:stored { hx[22].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) >> @as(u5, 4)))].b, hx[23].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[11].b)) & 15))].b }
    |> std/grid:stored { hx[24].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) >> @as(u5, 4)))].b, hx[25].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[12].b)) & 15))].b }
    |> std/grid:stored { hx[26].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) >> @as(u5, 4)))].b, hx[27].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[13].b)) & 15))].b }
    |> std/grid:stored { hx[28].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) >> @as(u5, 4)))].b, hx[29].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[14].b)) & 15))].b }
    |> std/grid:stored { hx[30].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) >> @as(u5, 4)))].b, hx[31].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[15].b)) & 15))].b }
    |> std/grid:stored { hx[32].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) >> @as(u5, 4)))].b, hx[33].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[16].b)) & 15))].b }
    |> std/grid:stored { hx[34].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) >> @as(u5, 4)))].b, hx[35].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[17].b)) & 15))].b }
    |> std/grid:stored { hx[36].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) >> @as(u5, 4)))].b, hx[37].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[18].b)) & 15))].b }
    |> std/grid:stored { hx[38].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) >> @as(u5, 4)))].b, hx[39].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[19].b)) & 15))].b }
    |> std/grid:stored { hx[40].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) >> @as(u5, 4)))].b, hx[41].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[20].b)) & 15))].b }
    |> std/grid:stored { hx[42].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) >> @as(u5, 4)))].b, hx[43].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[21].b)) & 15))].b }
    |> std/grid:stored { hx[44].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) >> @as(u5, 4)))].b, hx[45].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[22].b)) & 15))].b }
    |> std/grid:stored { hx[46].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) >> @as(u5, 4)))].b, hx[47].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[23].b)) & 15))].b }
    |> std/grid:stored { hx[48].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) >> @as(u5, 4)))].b, hx[49].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[24].b)) & 15))].b }
    |> std/grid:stored { hx[50].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) >> @as(u5, 4)))].b, hx[51].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[25].b)) & 15))].b }
    |> std/grid:stored { hx[52].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) >> @as(u5, 4)))].b, hx[53].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[26].b)) & 15))].b }
    |> std/grid:stored { hx[54].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) >> @as(u5, 4)))].b, hx[55].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[27].b)) & 15))].b }
    |> std/grid:stored { hx[56].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) >> @as(u5, 4)))].b, hx[57].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[28].b)) & 15))].b }
    |> std/grid:stored { hx[58].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) >> @as(u5, 4)))].b, hx[59].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[29].b)) & 15))].b }
    |> std/grid:stored { hx[60].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) >> @as(u5, 4)))].b, hx[61].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[30].b)) & 15))].b }
    |> std/grid:stored { hx[62].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) >> @as(u5, 4)))].b, hx[63].b: hexv[@as(usize, @intCast(@as(u32, @intCast(dg[31].b)) & 15))].b }
    |> std/grid:stored { hx[64].b: 10 }
    |> std/io:print(hxview)

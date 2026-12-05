import std/io
import std/grid

std/grid:new(pm, size: 192) { b: 0[u8] }
std/grid:new(kbuf, size: 64) { b: 0[u8] }
std/grid:new(mbuf, size: 128) { b: 0[u8] }
std/grid:new(dig, size: 32) { b: 0[u8] }
std/grid:new(ubuf, size: 32) { b: 0[u8] }
std/grid:new(dk, size: 32) { b: 0[u8] }
std/grid:new(acc, size: 32) { b: 0[u8] }
std/grid:new(w, size: 64) { v: 0[u32] }
std/grid:new(kt, size: 64) { v: 0[u32] }
std/grid:new(hh, size: 8) { v: 0[u32] }
std/grid:new(hs, size: 8) { v: 0[u32] }
std/grid:new(hexv, size: 16) { b: 0[u8] }
std/grid:new(hx, size: 65) { b: 0[u8] }

std/grid:stored { kt[0].v: 0x428a2f98, kt[1].v: 0x71374491, kt[2].v: 0xb5c0fbcf, kt[3].v: 0xe9b5dba5, kt[4].v: 0x3956c25b, kt[5].v: 0x59f111f1, kt[6].v: 0x923f82a4, kt[7].v: 0xab1c5ed5 }
|> std/grid:stored { kt[8].v: 0xd807aa98, kt[9].v: 0x12835b01, kt[10].v: 0x243185be, kt[11].v: 0x550c7dc3, kt[12].v: 0x72be5d74, kt[13].v: 0x80deb1fe, kt[14].v: 0x9bdc06a7, kt[15].v: 0xc19bf174 }
|> std/grid:stored { kt[16].v: 0xe49b69c1, kt[17].v: 0xefbe4786, kt[18].v: 0x0fc19dc6, kt[19].v: 0x240ca1cc, kt[20].v: 0x2de92c6f, kt[21].v: 0x4a7484aa, kt[22].v: 0x5cb0a9dc, kt[23].v: 0x76f988da }
|> std/grid:stored { kt[24].v: 0x983e5152, kt[25].v: 0xa831c66d, kt[26].v: 0xb00327c8, kt[27].v: 0xbf597fc7, kt[28].v: 0xc6e00bf3, kt[29].v: 0xd5a79147, kt[30].v: 0x06ca6351, kt[31].v: 0x14292967 }
|> std/grid:stored { kt[32].v: 0x27b70a85, kt[33].v: 0x2e1b2138, kt[34].v: 0x4d2c6dfc, kt[35].v: 0x53380d13, kt[36].v: 0x650a7354, kt[37].v: 0x766a0abb, kt[38].v: 0x81c2c92e, kt[39].v: 0x92722c85 }
|> std/grid:stored { kt[40].v: 0xa2bfe8a1, kt[41].v: 0xa81a664b, kt[42].v: 0xc24b8b70, kt[43].v: 0xc76c51a3, kt[44].v: 0xd192e819, kt[45].v: 0xd6990624, kt[46].v: 0xf40e3585, kt[47].v: 0x106aa070 }
|> std/grid:stored { kt[48].v: 0x19a4c116, kt[49].v: 0x1e376c08, kt[50].v: 0x2748774c, kt[51].v: 0x34b0bcb5, kt[52].v: 0x391c0cb3, kt[53].v: 0x4ed8aa4a, kt[54].v: 0x5b9cca4f, kt[55].v: 0x682e6ff3 }
|> std/grid:stored { kt[56].v: 0x748f82ee, kt[57].v: 0x78a5636f, kt[58].v: 0x84c87814, kt[59].v: 0x8cc70208, kt[60].v: 0x90befffa, kt[61].v: 0xa4506ceb, kt[62].v: 0xbef9a3f7, kt[63].v: 0xc67178f2 }
pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: u32 } -> u32
idv -> v

pub tor idvu { v: u32 } -> u32
idvu -> v

pub tor idvi { v: i64 } -> i64
idvi -> v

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

pub tor blockat { b: i64 } -> i64
blockat = idv(v: 0): _
    |> std/grid:stored { w[0].v: (@as(u32, @intCast(pm[b*64+0].b)) << 24) +% (@as(u32, @intCast(pm[b*64+0+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+0+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+0+3].b)) }
    |> std/grid:stored { w[1].v: (@as(u32, @intCast(pm[b*64+4].b)) << 24) +% (@as(u32, @intCast(pm[b*64+4+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+4+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+4+3].b)) }
    |> std/grid:stored { w[2].v: (@as(u32, @intCast(pm[b*64+8].b)) << 24) +% (@as(u32, @intCast(pm[b*64+8+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+8+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+8+3].b)) }
    |> std/grid:stored { w[3].v: (@as(u32, @intCast(pm[b*64+12].b)) << 24) +% (@as(u32, @intCast(pm[b*64+12+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+12+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+12+3].b)) }
    |> std/grid:stored { w[4].v: (@as(u32, @intCast(pm[b*64+16].b)) << 24) +% (@as(u32, @intCast(pm[b*64+16+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+16+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+16+3].b)) }
    |> std/grid:stored { w[5].v: (@as(u32, @intCast(pm[b*64+20].b)) << 24) +% (@as(u32, @intCast(pm[b*64+20+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+20+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+20+3].b)) }
    |> std/grid:stored { w[6].v: (@as(u32, @intCast(pm[b*64+24].b)) << 24) +% (@as(u32, @intCast(pm[b*64+24+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+24+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+24+3].b)) }
    |> std/grid:stored { w[7].v: (@as(u32, @intCast(pm[b*64+28].b)) << 24) +% (@as(u32, @intCast(pm[b*64+28+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+28+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+28+3].b)) }
    |> std/grid:stored { w[8].v: (@as(u32, @intCast(pm[b*64+32].b)) << 24) +% (@as(u32, @intCast(pm[b*64+32+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+32+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+32+3].b)) }
    |> std/grid:stored { w[9].v: (@as(u32, @intCast(pm[b*64+36].b)) << 24) +% (@as(u32, @intCast(pm[b*64+36+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+36+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+36+3].b)) }
    |> std/grid:stored { w[10].v: (@as(u32, @intCast(pm[b*64+40].b)) << 24) +% (@as(u32, @intCast(pm[b*64+40+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+40+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+40+3].b)) }
    |> std/grid:stored { w[11].v: (@as(u32, @intCast(pm[b*64+44].b)) << 24) +% (@as(u32, @intCast(pm[b*64+44+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+44+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+44+3].b)) }
    |> std/grid:stored { w[12].v: (@as(u32, @intCast(pm[b*64+48].b)) << 24) +% (@as(u32, @intCast(pm[b*64+48+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+48+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+48+3].b)) }
    |> std/grid:stored { w[13].v: (@as(u32, @intCast(pm[b*64+52].b)) << 24) +% (@as(u32, @intCast(pm[b*64+52+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+52+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+52+3].b)) }
    |> std/grid:stored { w[14].v: (@as(u32, @intCast(pm[b*64+56].b)) << 24) +% (@as(u32, @intCast(pm[b*64+56+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+56+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+56+3].b)) }
    |> std/grid:stored { w[15].v: (@as(u32, @intCast(pm[b*64+60].b)) << 24) +% (@as(u32, @intCast(pm[b*64+60+1].b)) << 16) +% (@as(u32, @intCast(pm[b*64+60+2].b)) << 8) +% @as(u32, @intCast(pm[b*64+60+3].b)) }
    |> std/grid:stored { hh[0].v: hs[0].v, hh[1].v: hs[1].v, hh[2].v: hs[2].v, hh[3].v: hs[3].v, hh[4].v: hs[4].v, hh[5].v: hs[5].v, hh[6].v: hs[6].v, hh[7].v: hs[7].v }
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
    |> rnd(t: 0): _
    |> std/grid:stored { hs[0].v: hs[0].v +% hh[0].v, hs[1].v: hs[1].v +% hh[1].v, hs[2].v: hs[2].v +% hh[2].v, hs[3].v: hs[3].v +% hh[3].v, hs[4].v: hs[4].v +% hh[4].v, hs[5].v: hs[5].v +% hh[5].v, hs[6].v: hs[6].v +% hh[6].v, hs[7].v: hs[7].v +% hh[7].v }
    |> ret0(): _ -> 0

pub tor zfill { i: i64, end: i64 } -> i64
zfill = if(i >= end)
| then -> 0
| else
    |> std/grid:stored { pm[@as(usize, @intCast(i))].b: 0 }
    |> zfill(i: i + 1, end): r -> r

pub tor sha { mlen: i64 } -> i64
sha = idv(v: 0): _
|> std/grid:stored { hs[0].v: 0x6a09e667, hs[1].v: 0xbb67ae85, hs[2].v: 0x3c6ef372, hs[3].v: 0xa54ff53a, hs[4].v: 0x510e527f, hs[5].v: 0x9b05688c, hs[6].v: 0x1f83d9ab, hs[7].v: 0x5be0cd19 }
|> idvi(v: @divTrunc(mlen + 8, 64) + 1): nb
|> std/grid:stored { pm[@as(usize, @intCast(mlen))].b: 128 }
|> zfill(i: mlen + 1, end: nb * 64 - 8): _
|> idvi(v: @as(u32, @intCast(mlen)) * 8): bl
|> std/grid:stored { pm[@as(usize, @intCast(nb * 64 - 8))].b: 0, pm[@as(usize, @intCast(nb * 64 - 7))].b: 0, pm[@as(usize, @intCast(nb * 64 - 6))].b: 0, pm[@as(usize, @intCast(nb * 64 - 5))].b: 0 }
|> std/grid:stored { pm[@as(usize, @intCast(nb * 64 - 4))].b: @as(u8, @intCast((bl >> @as(u5, 24)) & 255)), pm[@as(usize, @intCast(nb * 64 - 3))].b: @as(u8, @intCast((bl >> @as(u5, 16)) & 255)), pm[@as(usize, @intCast(nb * 64 - 2))].b: @as(u8, @intCast((bl >> @as(u5, 8)) & 255)), pm[@as(usize, @intCast(nb * 64 - 1))].b: @as(u8, @intCast(bl & 255)) }
|> shaloop(j: 0, nbb: nb): _
|> std/grid:stored { dig[0].b: @as(u8, @intCast((hs[0].v >> @as(u5, 24)) & 255)), dig[1].b: @as(u8, @intCast((hs[0].v >> @as(u5, 16)) & 255)), dig[2].b: @as(u8, @intCast((hs[0].v >> @as(u5, 8)) & 255)), dig[3].b: @as(u8, @intCast(hs[0].v & 255)) }
|> std/grid:stored { dig[4].b: @as(u8, @intCast((hs[1].v >> @as(u5, 24)) & 255)), dig[5].b: @as(u8, @intCast((hs[1].v >> @as(u5, 16)) & 255)), dig[6].b: @as(u8, @intCast((hs[1].v >> @as(u5, 8)) & 255)), dig[7].b: @as(u8, @intCast(hs[1].v & 255)) }
|> std/grid:stored { dig[8].b: @as(u8, @intCast((hs[2].v >> @as(u5, 24)) & 255)), dig[9].b: @as(u8, @intCast((hs[2].v >> @as(u5, 16)) & 255)), dig[10].b: @as(u8, @intCast((hs[2].v >> @as(u5, 8)) & 255)), dig[11].b: @as(u8, @intCast(hs[2].v & 255)) }
|> std/grid:stored { dig[12].b: @as(u8, @intCast((hs[3].v >> @as(u5, 24)) & 255)), dig[13].b: @as(u8, @intCast((hs[3].v >> @as(u5, 16)) & 255)), dig[14].b: @as(u8, @intCast((hs[3].v >> @as(u5, 8)) & 255)), dig[15].b: @as(u8, @intCast(hs[3].v & 255)) }
|> std/grid:stored { dig[16].b: @as(u8, @intCast((hs[4].v >> @as(u5, 24)) & 255)), dig[17].b: @as(u8, @intCast((hs[4].v >> @as(u5, 16)) & 255)), dig[18].b: @as(u8, @intCast((hs[4].v >> @as(u5, 8)) & 255)), dig[19].b: @as(u8, @intCast(hs[4].v & 255)) }
|> std/grid:stored { dig[20].b: @as(u8, @intCast((hs[5].v >> @as(u5, 24)) & 255)), dig[21].b: @as(u8, @intCast((hs[5].v >> @as(u5, 16)) & 255)), dig[22].b: @as(u8, @intCast((hs[5].v >> @as(u5, 8)) & 255)), dig[23].b: @as(u8, @intCast(hs[5].v & 255)) }
|> std/grid:stored { dig[24].b: @as(u8, @intCast((hs[6].v >> @as(u5, 24)) & 255)), dig[25].b: @as(u8, @intCast((hs[6].v >> @as(u5, 16)) & 255)), dig[26].b: @as(u8, @intCast((hs[6].v >> @as(u5, 8)) & 255)), dig[27].b: @as(u8, @intCast(hs[6].v & 255)) }
|> std/grid:stored { dig[28].b: @as(u8, @intCast((hs[7].v >> @as(u5, 24)) & 255)), dig[29].b: @as(u8, @intCast((hs[7].v >> @as(u5, 16)) & 255)), dig[30].b: @as(u8, @intCast((hs[7].v >> @as(u5, 8)) & 255)), dig[31].b: @as(u8, @intCast(hs[7].v & 255)) }
|> ret0(): _ -> 0

pub tor shaloop { j: i64, nbb: i64 } -> i64
shaloop = if(j >= nbb)
| then -> 0
| else
    |> blockat(b: j): _
    |> shaloop(j: j + 1, nbb): r -> r

pub tor ipadfill { i: i64 } -> i64
ipadfill = if(i >= 64)
| then -> 0
| else
    |> std/grid:stored { pm[@as(usize, @intCast(i))].b: kbuf[@as(usize, @intCast(i))].b ^ 54 }
    |> ipadfill(i: i + 1): r -> r

pub tor opadfill { i: i64 } -> i64
opadfill = if(i >= 64)
| then -> 0
| else
    |> std/grid:stored { pm[@as(usize, @intCast(i))].b: kbuf[@as(usize, @intCast(i))].b ^ 92 }
    |> opadfill(i: i + 1): r -> r

pub tor msgfill { i: i64, ml: i64 } -> i64
msgfill = if(i >= ml)
| then -> 0
| else
    |> std/grid:stored { pm[@as(usize, @intCast(64 + i))].b: mbuf[@as(usize, @intCast(i))].b }
    |> msgfill(i: i + 1, ml): r -> r

pub tor dig2pm { i: i64 } -> i64
dig2pm = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { pm[@as(usize, @intCast(64 + i))].b: dig[@as(usize, @intCast(i))].b }
    |> dig2pm(i: i + 1): r -> r

pub tor dig2ub { i: i64 } -> i64
dig2ub = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { ubuf[@as(usize, @intCast(i))].b: dig[@as(usize, @intCast(i))].b }
    |> dig2ub(i: i + 1): r -> r

pub tor hmac { ml: i64 } -> i64
hmac = ipadfill(i: 0): _
|> msgfill(i: 0, ml): _
|> sha(mlen: 64 + ml): _
|> opadfill(i: 0): _
|> dig2pm(i: 0): _
|> sha(mlen: 96): _
|> dig2ub(i: 0): _
|> ret0(): _ -> 0
pub tor accxor { i: i64, src: i64 } -> i64
accxor = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { acc[@as(usize, @intCast(i))].b: acc[@as(usize, @intCast(i))].b ^ ubuf[@as(usize, @intCast(i))].b }
    |> accxor(i: i + 1, src): r -> r

pub tor dkxor { i: i64 } -> i64
dkxor = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { dk[@as(usize, @intCast(i))].b: dk[@as(usize, @intCast(i))].b ^ ubuf[@as(usize, @intCast(i))].b }
    |> dkxor(i: i + 1): r -> r

pub tor accdk { i: i64 } -> i64
accdk = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { acc[@as(usize, @intCast(i))].b: acc[@as(usize, @intCast(i))].b ^ dk[@as(usize, @intCast(i))].b }
    |> accdk(i: i + 1): r -> r

pub tor ub2mb { i: i64 } -> i64
ub2mb = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { mbuf[@as(usize, @intCast(i))].b: ubuf[@as(usize, @intCast(i))].b }
    |> ub2mb(i: i + 1): r -> r

pub tor ub2dk { i: i64 } -> i64
ub2dk = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { dk[@as(usize, @intCast(i))].b: ubuf[@as(usize, @intCast(i))].b }
    |> ub2dk(i: i + 1): r -> r

pub tor dk2uin { i: i64 } -> i64
dk2uin = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { mbuf[@as(usize, @intCast(i))].b: dk[@as(usize, @intCast(i))].b }
    |> dk2uin(i: i + 1): r -> r

pub tor pbit { it: i64 } -> i64
pbit = if(it >= 1000)
| then -> 0
| else
    |> hmac(ml: 32): _
    |> dkxor(i: 0): _
    |> ub2mb(i: 0): _
    |> pbit(it: it + 1): r -> r

pub tor pwfill { i: i64 } -> i64
pwfill = idv(v: 0): _
    |> std/grid:stored { kbuf[0].b: 120 }
    |> std/grid:stored { kbuf[1].b: 117 }
    |> std/grid:stored { kbuf[2].b: 45 }
    |> std/grid:stored { kbuf[3].b: 112 }
    |> std/grid:stored { kbuf[4].b: 97 }
    |> std/grid:stored { kbuf[5].b: 115 }
    |> std/grid:stored { kbuf[6].b: 115 }
    |> std/grid:stored { kbuf[7].b: 45 }
    |> idvi(v: @divTrunc(i, 100)): q1
    |> idvi(v: @rem(q1, 10)): d0
    |> idvi(v: @divTrunc(i, 10)): q2
    |> idvi(v: @rem(q2, 10)): d1
    |> idvi(v: @rem(i, 10)): d2
    |> std/grid:stored { kbuf[8].b: 48 + @as(u8, @intCast(d0)), kbuf[9].b: 48 + @as(u8, @intCast(d1)), kbuf[10].b: 48 + @as(u8, @intCast(d2)) }
    |> std/grid:stored { kbuf[11].b: 45 }
    |> std/grid:stored { kbuf[12].b: 115 }
    |> std/grid:stored { kbuf[13].b: 101 }
    |> std/grid:stored { kbuf[14].b: 99 }
    |> std/grid:stored { kbuf[15].b: 114 }
    |> std/grid:stored { kbuf[16].b: 101 }
    |> std/grid:stored { kbuf[17].b: 116 }
    |> ret0(): _ -> 0
pub tor saltfill { i: i64 } -> i64
saltfill = idv(v: 0): _
    |> std/grid:stored { mbuf[0].b: 115 }
    |> std/grid:stored { mbuf[1].b: 97 }
    |> std/grid:stored { mbuf[2].b: 108 }
    |> std/grid:stored { mbuf[3].b: 116 }
    |> std/grid:stored { mbuf[4].b: 45 }
    |> idvi(v: i * 7): v
    |> idvi(v: @divTrunc(v, 1000)): q1
    |> idvi(v: @rem(q1, 10)): d3
    |> idvi(v: @divTrunc(v, 100)): q2
    |> idvi(v: @rem(q2, 10)): d2
    |> idvi(v: @divTrunc(v, 10)): q3
    |> idvi(v: @rem(q3, 10)): d1
    |> idvi(v: @rem(v, 10)): d0
    |> std/grid:stored { mbuf[5].b: 48 + @as(u8, @intCast(d3)), mbuf[6].b: 48 + @as(u8, @intCast(d2)), mbuf[7].b: 48 + @as(u8, @intCast(d1)), mbuf[8].b: 48 + @as(u8, @intCast(d0)) }
    |> std/grid:stored { mbuf[9].b: 45 }
    |> std/grid:stored { mbuf[10].b: 118 }
    |> std/grid:stored { mbuf[11].b: 49 }
    |> std/grid:stored { mbuf[12].b: 0, mbuf[13].b: 0, mbuf[14].b: 0, mbuf[15].b: 1 }
    |> ret0(): _ -> 0
pub tor kzfill { i: i64 } -> i64
kzfill = if(i >= 64)
| then -> 0
| else
    |> std/grid:stored { kbuf[@as(usize, @intCast(i))].b: 0 }
    |> kzfill(i: i + 1): r -> r

pub tor keyfill { i: i64 } -> i64
keyfill = kzfill(i: 0): _
    |> std/grid:stored { kbuf[0].b: 106 }
    |> std/grid:stored { kbuf[1].b: 119 }
    |> std/grid:stored { kbuf[2].b: 116 }
    |> std/grid:stored { kbuf[3].b: 45 }
    |> std/grid:stored { kbuf[4].b: 104 }
    |> std/grid:stored { kbuf[5].b: 109 }
    |> std/grid:stored { kbuf[6].b: 97 }
    |> std/grid:stored { kbuf[7].b: 99 }
    |> std/grid:stored { kbuf[8].b: 45 }
    |> std/grid:stored { kbuf[9].b: 107 }
    |> std/grid:stored { kbuf[10].b: 101 }
    |> std/grid:stored { kbuf[11].b: 121 }
    |> std/grid:stored { kbuf[12].b: 45 }
    |> idvi(v: @rem(i, 16)): m
    |> idvi(v: @divTrunc(m, 10)): q
    |> idvi(v: @rem(q, 10)): d1
    |> idvi(v: @rem(m, 10)): d0
    |> std/grid:stored { kbuf[13].b: 48 + @as(u8, @intCast(d1)), kbuf[14].b: 48 + @as(u8, @intCast(d0)) }
    |> ret0(): _ -> 0
pub tor msgfillJ { i: i64 } -> i64
msgfillJ = idv(v: 0): _
    |> std/grid:stored { mbuf[0].b: 101 }
    |> std/grid:stored { mbuf[1].b: 121 }
    |> std/grid:stored { mbuf[2].b: 74 }
    |> std/grid:stored { mbuf[3].b: 104 }
    |> std/grid:stored { mbuf[4].b: 98 }
    |> std/grid:stored { mbuf[5].b: 71 }
    |> std/grid:stored { mbuf[6].b: 99 }
    |> std/grid:stored { mbuf[7].b: 105 }
    |> std/grid:stored { mbuf[8].b: 79 }
    |> std/grid:stored { mbuf[9].b: 105 }
    |> std/grid:stored { mbuf[10].b: 74 }
    |> std/grid:stored { mbuf[11].b: 73 }
    |> std/grid:stored { mbuf[12].b: 85 }
    |> std/grid:stored { mbuf[13].b: 122 }
    |> std/grid:stored { mbuf[14].b: 73 }
    |> std/grid:stored { mbuf[15].b: 49 }
    |> std/grid:stored { mbuf[16].b: 78 }
    |> std/grid:stored { mbuf[17].b: 105 }
    |> std/grid:stored { mbuf[18].b: 74 }
    |> std/grid:stored { mbuf[19].b: 57 }
    |> std/grid:stored { mbuf[20].b: 46 }
    |> std/grid:stored { mbuf[21].b: 115 }
    |> std/grid:stored { mbuf[22].b: 117 }
    |> std/grid:stored { mbuf[23].b: 98 }
    |> std/grid:stored { mbuf[24].b: 61 }
    |> std/grid:stored { mbuf[25].b: 117 }
    |> std/grid:stored { mbuf[26].b: 115 }
    |> std/grid:stored { mbuf[27].b: 101 }
    |> std/grid:stored { mbuf[28].b: 114 }
    |> std/grid:stored { mbuf[29].b: 95 }
    |> idvi(v: @divTrunc(i, 1000)): q1
    |> idvi(v: @rem(q1, 10)): a3
    |> idvi(v: @divTrunc(i, 100)): q2
    |> idvi(v: @rem(q2, 10)): a2
    |> idvi(v: @divTrunc(i, 10)): q3
    |> idvi(v: @rem(q3, 10)): a1
    |> idvi(v: @rem(i, 10)): a0
    |> std/grid:stored { mbuf[30].b: 48 + @as(u8, @intCast(a3)), mbuf[31].b: 48 + @as(u8, @intCast(a2)), mbuf[32].b: 48 + @as(u8, @intCast(a1)), mbuf[33].b: 48 + @as(u8, @intCast(a0)) }
    |> std/grid:stored { mbuf[34].b: 38 }
    |> std/grid:stored { mbuf[35].b: 115 }
    |> std/grid:stored { mbuf[36].b: 101 }
    |> std/grid:stored { mbuf[37].b: 113 }
    |> std/grid:stored { mbuf[38].b: 61 }
    |> idvi(v: i * 37): vv
    |> idvi(v: @divTrunc(vv, 10000)): r1
    |> idvi(v: @rem(r1, 10)): b4
    |> idvi(v: @divTrunc(vv, 1000)): r2
    |> idvi(v: @rem(r2, 10)): b3
    |> idvi(v: @divTrunc(vv, 100)): r3
    |> idvi(v: @rem(r3, 10)): b2
    |> idvi(v: @divTrunc(vv, 10)): r4
    |> idvi(v: @rem(r4, 10)): b1
    |> idvi(v: @rem(vv, 10)): b0
    |> std/grid:stored { mbuf[39].b: 48 + @as(u8, @intCast(b4)), mbuf[40].b: 48 + @as(u8, @intCast(b3)), mbuf[41].b: 48 + @as(u8, @intCast(b2)), mbuf[42].b: 48 + @as(u8, @intCast(b1)), mbuf[43].b: 48 + @as(u8, @intCast(b0)) }
    |> ret0(): _ -> 0
pub tor pbk { i: i64 } -> i64
pbk = pwfill(i): _
|> saltfill(i): _
|> hmac(ml: 16): _
|> ub2dk(i: 0): _
|> ub2mb(i: 0): _
|> pbit(it: 1): _
|> accdk(i: 0): _
|> ret0(): _ -> 0

pub tor jwt { i: i64 } -> i64
jwt = keyfill(i): _
|> msgfillJ(i): _
|> hmac(ml: 44): _
|> accxor(i: 0, src: 0): _
|> ret0(): _ -> 0

std/grid:slice(hxview) { hx.b }

// driver — PBKDF2 80 + JWT 200
std/grid:stored { hexv[0].b: 48, hexv[1].b: 49, hexv[2].b: 50, hexv[3].b: 51, hexv[4].b: 52, hexv[5].b: 53, hexv[6].b: 54, hexv[7].b: 55 }
|> std/grid:stored { hexv[8].b: 56, hexv[9].b: 57, hexv[10].b: 97, hexv[11].b: 98, hexv[12].b: 99, hexv[13].b: 100, hexv[14].b: 101, hexv[15].b: 102 }
for(0..80)
! each i
    |> pbk(i: @as(i64, @intCast(i))): _
for(0..200)
! each i
    |> jwt(i: @as(i64, @intCast(i))): _
|> std/io:print.ln("280")
|> hexenc(i: 0): _
|> std/io:print(hxview)
pub tor hexenc { i: i64 } -> i64
hexenc = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { hx[@as(usize, @intCast(i * 2))].b: hexv[@as(usize, @intCast(acc[@as(usize, @intCast(i))].b >> @as(u5, 4)))].b, hx[@as(usize, @intCast(i * 2 + 1))].b: hexv[@as(usize, @intCast(acc[@as(usize, @intCast(i))].b & 15))].b }
    |> hexenc(i: i + 1): r -> r

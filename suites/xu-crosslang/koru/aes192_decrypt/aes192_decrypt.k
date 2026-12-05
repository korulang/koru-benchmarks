import std/io
import std/grid
import std/store

std/grid:new(sbox, size: 256) { v: 0[u32] }
std/grid:new(inv, size: 256) { v: 0[u32] }
std/grid:new(rk, size: 208) { v: 0[u32] }
std/grid:new(st, size: 16) { v: 0[u32] }
std/grid:new(hx, size: 33) { b: 0[u8] }
std/grid:new(hexv, size: 16) { b: 0[u8] }

std/grid:slice(hxview) { hx.b }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: u32 } -> u32
idv -> v

pub tor idvi { v: i64 } -> i64
idvi -> v


pub tor xtime { a: u32 } -> u32
xtime = if((a & 128) == 0)
| then -> (a << @as(u5, 1)) & 255
| else -> (((a << @as(u5, 1)) & 255) ^ 27)

pub tor rotl8 { x: u32, n: i64 } -> u32
rotl8 -> (((x << @as(u5, @intCast(n))) | (x >> @as(u5, @intCast(8 - n)))) & 255)

pub tor rconv { n: i64 } -> u32
rconv = if(n <= 1)
| then -> 1
| else
    |> rconv(n: n - 1): prev
    |> xtime(a: prev): c -> c

// sread/swrite for st[]
pub tor invfill { i: i64 } -> i64
invfill = if(i >= 256)
| then -> 0
| else
    |> std/grid:stored { inv[@as(usize, @intCast(sbox[@as(usize, @intCast(i))].v))].v: @as(u32, @intCast(i)) }
    |> invfill(i: i + 1): q -> q

pub tor sread { idx: i64 } -> u32
sread = idv(v: st[@as(usize, @intCast(idx))].v): t -> t

// ekword — compute word i into rk[i*4..i*4+3] based on isrot
pub tor ekword { isrot: i64, i: i64, rcv: u32 } -> i64
ekword = if(isrot == 1)
| then
    // rot path: a0..a3 = last word; t = rotated+sboxed+rcon
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4))].v): a0
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 1))].v): a1
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 2))].v): a2
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 3))].v): a3
    |> idv(v: sbox[@as(usize, @intCast(a1))].v): sb1
    |> idv(v: sbox[@as(usize, @intCast(a2))].v): sb2
    |> idv(v: sbox[@as(usize, @intCast(a3))].v): sb3
    |> idv(v: sbox[@as(usize, @intCast(a0))].v): sb0
    |> idv(v: sb1 ^ rcv): nt0
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4))].v): b0
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4 + 1))].v): b1
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4 + 2))].v): b2
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4 + 3))].v): b3
    |> std/grid:stored { rk[@as(usize, @intCast(i * 4))].v: b0 ^ nt0, rk[@as(usize, @intCast(i * 4 + 1))].v: b1 ^ sb2, rk[@as(usize, @intCast(i * 4 + 2))].v: b2 ^ sb3, rk[@as(usize, @intCast(i * 4 + 3))].v: b3 ^ sb0 }
    |> ret0(): _ -> 0
| else
    // plain path: t = last word bytes, xor into base
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4))].v): t0
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 1))].v): t1
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 2))].v): t2
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 3))].v): t3
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4))].v): b0
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4 + 1))].v): b1
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4 + 2))].v): b2
    |> idv(v: rk[@as(usize, @intCast((i - 6) * 4 + 3))].v): b3
    |> std/grid:stored { rk[@as(usize, @intCast(i * 4))].v: b0 ^ t0, rk[@as(usize, @intCast(i * 4 + 1))].v: b1 ^ t1, rk[@as(usize, @intCast(i * 4 + 2))].v: b2 ^ t2, rk[@as(usize, @intCast(i * 4 + 3))].v: b3 ^ t3 }
    |> ret0(): _ -> 0

pub tor rnd1 {} -> i64
rnd1 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb1_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb1_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb1_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb1_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb1_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb1_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb1_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb1_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb1_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb1_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb1_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb1_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb1_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb1_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb1_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb1_15
    |> std/grid:stored { st[0].v: sb1_0 , st[1].v: sb1_1 , st[2].v: sb1_2 , st[3].v: sb1_3 , st[4].v: sb1_4 , st[5].v: sb1_5 , st[6].v: sb1_6 , st[7].v: sb1_7 , st[8].v: sb1_8 , st[9].v: sb1_9 , st[10].v: sb1_10 , st[11].v: sb1_11 , st[12].v: sb1_12 , st[13].v: sb1_13 , st[14].v: sb1_14 , st[15].v: sb1_15 }
    |> sread(idx: 1): v1a
    |> sread(idx: 5): v1b
    |> sread(idx: 9): v1c
    |> sread(idx: 13): v1d
    |> sread(idx: 2): v1e
    |> sread(idx: 6): v1f
    |> sread(idx: 10): v1g
    |> sread(idx: 14): v1h
    |> sread(idx: 15): v1i
    |> sread(idx: 11): v1j
    |> sread(idx: 7): v1k
    |> sread(idx: 3): v1l
    |> std/grid:stored { st[1].v: v1b, st[5].v: v1c, st[9].v: v1d, st[13].v: v1a, st[2].v: v1g, st[6].v: v1h, st[10].v: v1e, st[14].v: v1f, st[15].v: v1j, st[11].v: v1k, st[7].v: v1l, st[3].v: v1i }
    |> sread(idx: 0): c100
    |> sread(idx: 1): c101
    |> sread(idx: 2): c102
    |> sread(idx: 3): c103
    |> xtime(a: c100): t100
    |> xtime(a: c101): t101
    |> xtime(a: c102): t102
    |> xtime(a: c103): t103
    |> idv(v: t100 ^ (t101 ^ c101) ^ c102 ^ c103): x100
    |> idv(v: c100 ^ t101 ^ (t102 ^ c102) ^ c103): x101
    |> idv(v: c100 ^ c101 ^ t102 ^ (t103 ^ c103)): x102
    |> idv(v: (t100 ^ c100) ^ c101 ^ c102 ^ t103): x103
    |> std/grid:stored { st[0].v: x100, st[1].v: x101, st[2].v: x102, st[3].v: x103 }
    |> sread(idx: 4): c110
    |> sread(idx: 5): c111
    |> sread(idx: 6): c112
    |> sread(idx: 7): c113
    |> xtime(a: c110): t110
    |> xtime(a: c111): t111
    |> xtime(a: c112): t112
    |> xtime(a: c113): t113
    |> idv(v: t110 ^ (t111 ^ c111) ^ c112 ^ c113): x110
    |> idv(v: c110 ^ t111 ^ (t112 ^ c112) ^ c113): x111
    |> idv(v: c110 ^ c111 ^ t112 ^ (t113 ^ c113)): x112
    |> idv(v: (t110 ^ c110) ^ c111 ^ c112 ^ t113): x113
    |> std/grid:stored { st[4].v: x110, st[5].v: x111, st[6].v: x112, st[7].v: x113 }
    |> sread(idx: 8): c120
    |> sread(idx: 9): c121
    |> sread(idx: 10): c122
    |> sread(idx: 11): c123
    |> xtime(a: c120): t120
    |> xtime(a: c121): t121
    |> xtime(a: c122): t122
    |> xtime(a: c123): t123
    |> idv(v: t120 ^ (t121 ^ c121) ^ c122 ^ c123): x120
    |> idv(v: c120 ^ t121 ^ (t122 ^ c122) ^ c123): x121
    |> idv(v: c120 ^ c121 ^ t122 ^ (t123 ^ c123)): x122
    |> idv(v: (t120 ^ c120) ^ c121 ^ c122 ^ t123): x123
    |> std/grid:stored { st[8].v: x120, st[9].v: x121, st[10].v: x122, st[11].v: x123 }
    |> sread(idx: 12): c130
    |> sread(idx: 13): c131
    |> sread(idx: 14): c132
    |> sread(idx: 15): c133
    |> xtime(a: c130): t130
    |> xtime(a: c131): t131
    |> xtime(a: c132): t132
    |> xtime(a: c133): t133
    |> idv(v: t130 ^ (t131 ^ c131) ^ c132 ^ c133): x130
    |> idv(v: c130 ^ t131 ^ (t132 ^ c132) ^ c133): x131
    |> idv(v: c130 ^ c131 ^ t132 ^ (t133 ^ c133)): x132
    |> idv(v: (t130 ^ c130) ^ c131 ^ c132 ^ t133): x133
    |> std/grid:stored { st[12].v: x130, st[13].v: x131, st[14].v: x132, st[15].v: x133 }
    |> sread(idx: 0): k10
    |> sread(idx: 1): k11
    |> sread(idx: 2): k12
    |> sread(idx: 3): k13
    |> sread(idx: 4): k14
    |> sread(idx: 5): k15
    |> sread(idx: 6): k16
    |> sread(idx: 7): k17
    |> sread(idx: 8): k18
    |> sread(idx: 9): k19
    |> sread(idx: 10): k110
    |> sread(idx: 11): k111
    |> sread(idx: 12): k112
    |> sread(idx: 13): k113
    |> sread(idx: 14): k114
    |> sread(idx: 15): k115
    |> std/grid:stored { st[0].v: k10 ^ rk[16].v , st[1].v: k11 ^ rk[17].v , st[2].v: k12 ^ rk[18].v , st[3].v: k13 ^ rk[19].v , st[4].v: k14 ^ rk[20].v , st[5].v: k15 ^ rk[21].v , st[6].v: k16 ^ rk[22].v , st[7].v: k17 ^ rk[23].v , st[8].v: k18 ^ rk[24].v , st[9].v: k19 ^ rk[25].v , st[10].v: k110 ^ rk[26].v , st[11].v: k111 ^ rk[27].v , st[12].v: k112 ^ rk[28].v , st[13].v: k113 ^ rk[29].v , st[14].v: k114 ^ rk[30].v , st[15].v: k115 ^ rk[31].v }
    |> ret0(): _ -> 0

pub tor rnd2 {} -> i64
rnd2 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb2_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb2_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb2_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb2_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb2_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb2_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb2_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb2_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb2_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb2_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb2_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb2_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb2_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb2_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb2_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb2_15
    |> std/grid:stored { st[0].v: sb2_0 , st[1].v: sb2_1 , st[2].v: sb2_2 , st[3].v: sb2_3 , st[4].v: sb2_4 , st[5].v: sb2_5 , st[6].v: sb2_6 , st[7].v: sb2_7 , st[8].v: sb2_8 , st[9].v: sb2_9 , st[10].v: sb2_10 , st[11].v: sb2_11 , st[12].v: sb2_12 , st[13].v: sb2_13 , st[14].v: sb2_14 , st[15].v: sb2_15 }
    |> sread(idx: 1): v2a
    |> sread(idx: 5): v2b
    |> sread(idx: 9): v2c
    |> sread(idx: 13): v2d
    |> sread(idx: 2): v2e
    |> sread(idx: 6): v2f
    |> sread(idx: 10): v2g
    |> sread(idx: 14): v2h
    |> sread(idx: 15): v2i
    |> sread(idx: 11): v2j
    |> sread(idx: 7): v2k
    |> sread(idx: 3): v2l
    |> std/grid:stored { st[1].v: v2b, st[5].v: v2c, st[9].v: v2d, st[13].v: v2a, st[2].v: v2g, st[6].v: v2h, st[10].v: v2e, st[14].v: v2f, st[15].v: v2j, st[11].v: v2k, st[7].v: v2l, st[3].v: v2i }
    |> sread(idx: 0): c200
    |> sread(idx: 1): c201
    |> sread(idx: 2): c202
    |> sread(idx: 3): c203
    |> xtime(a: c200): t200
    |> xtime(a: c201): t201
    |> xtime(a: c202): t202
    |> xtime(a: c203): t203
    |> idv(v: t200 ^ (t201 ^ c201) ^ c202 ^ c203): x200
    |> idv(v: c200 ^ t201 ^ (t202 ^ c202) ^ c203): x201
    |> idv(v: c200 ^ c201 ^ t202 ^ (t203 ^ c203)): x202
    |> idv(v: (t200 ^ c200) ^ c201 ^ c202 ^ t203): x203
    |> std/grid:stored { st[0].v: x200, st[1].v: x201, st[2].v: x202, st[3].v: x203 }
    |> sread(idx: 4): c210
    |> sread(idx: 5): c211
    |> sread(idx: 6): c212
    |> sread(idx: 7): c213
    |> xtime(a: c210): t210
    |> xtime(a: c211): t211
    |> xtime(a: c212): t212
    |> xtime(a: c213): t213
    |> idv(v: t210 ^ (t211 ^ c211) ^ c212 ^ c213): x210
    |> idv(v: c210 ^ t211 ^ (t212 ^ c212) ^ c213): x211
    |> idv(v: c210 ^ c211 ^ t212 ^ (t213 ^ c213)): x212
    |> idv(v: (t210 ^ c210) ^ c211 ^ c212 ^ t213): x213
    |> std/grid:stored { st[4].v: x210, st[5].v: x211, st[6].v: x212, st[7].v: x213 }
    |> sread(idx: 8): c220
    |> sread(idx: 9): c221
    |> sread(idx: 10): c222
    |> sread(idx: 11): c223
    |> xtime(a: c220): t220
    |> xtime(a: c221): t221
    |> xtime(a: c222): t222
    |> xtime(a: c223): t223
    |> idv(v: t220 ^ (t221 ^ c221) ^ c222 ^ c223): x220
    |> idv(v: c220 ^ t221 ^ (t222 ^ c222) ^ c223): x221
    |> idv(v: c220 ^ c221 ^ t222 ^ (t223 ^ c223)): x222
    |> idv(v: (t220 ^ c220) ^ c221 ^ c222 ^ t223): x223
    |> std/grid:stored { st[8].v: x220, st[9].v: x221, st[10].v: x222, st[11].v: x223 }
    |> sread(idx: 12): c230
    |> sread(idx: 13): c231
    |> sread(idx: 14): c232
    |> sread(idx: 15): c233
    |> xtime(a: c230): t230
    |> xtime(a: c231): t231
    |> xtime(a: c232): t232
    |> xtime(a: c233): t233
    |> idv(v: t230 ^ (t231 ^ c231) ^ c232 ^ c233): x230
    |> idv(v: c230 ^ t231 ^ (t232 ^ c232) ^ c233): x231
    |> idv(v: c230 ^ c231 ^ t232 ^ (t233 ^ c233)): x232
    |> idv(v: (t230 ^ c230) ^ c231 ^ c232 ^ t233): x233
    |> std/grid:stored { st[12].v: x230, st[13].v: x231, st[14].v: x232, st[15].v: x233 }
    |> sread(idx: 0): k20
    |> sread(idx: 1): k21
    |> sread(idx: 2): k22
    |> sread(idx: 3): k23
    |> sread(idx: 4): k24
    |> sread(idx: 5): k25
    |> sread(idx: 6): k26
    |> sread(idx: 7): k27
    |> sread(idx: 8): k28
    |> sread(idx: 9): k29
    |> sread(idx: 10): k210
    |> sread(idx: 11): k211
    |> sread(idx: 12): k212
    |> sread(idx: 13): k213
    |> sread(idx: 14): k214
    |> sread(idx: 15): k215
    |> std/grid:stored { st[0].v: k20 ^ rk[32].v , st[1].v: k21 ^ rk[33].v , st[2].v: k22 ^ rk[34].v , st[3].v: k23 ^ rk[35].v , st[4].v: k24 ^ rk[36].v , st[5].v: k25 ^ rk[37].v , st[6].v: k26 ^ rk[38].v , st[7].v: k27 ^ rk[39].v , st[8].v: k28 ^ rk[40].v , st[9].v: k29 ^ rk[41].v , st[10].v: k210 ^ rk[42].v , st[11].v: k211 ^ rk[43].v , st[12].v: k212 ^ rk[44].v , st[13].v: k213 ^ rk[45].v , st[14].v: k214 ^ rk[46].v , st[15].v: k215 ^ rk[47].v }
    |> ret0(): _ -> 0

pub tor rnd3 {} -> i64
rnd3 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb3_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb3_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb3_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb3_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb3_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb3_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb3_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb3_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb3_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb3_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb3_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb3_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb3_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb3_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb3_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb3_15
    |> std/grid:stored { st[0].v: sb3_0 , st[1].v: sb3_1 , st[2].v: sb3_2 , st[3].v: sb3_3 , st[4].v: sb3_4 , st[5].v: sb3_5 , st[6].v: sb3_6 , st[7].v: sb3_7 , st[8].v: sb3_8 , st[9].v: sb3_9 , st[10].v: sb3_10 , st[11].v: sb3_11 , st[12].v: sb3_12 , st[13].v: sb3_13 , st[14].v: sb3_14 , st[15].v: sb3_15 }
    |> sread(idx: 1): v3a
    |> sread(idx: 5): v3b
    |> sread(idx: 9): v3c
    |> sread(idx: 13): v3d
    |> sread(idx: 2): v3e
    |> sread(idx: 6): v3f
    |> sread(idx: 10): v3g
    |> sread(idx: 14): v3h
    |> sread(idx: 15): v3i
    |> sread(idx: 11): v3j
    |> sread(idx: 7): v3k
    |> sread(idx: 3): v3l
    |> std/grid:stored { st[1].v: v3b, st[5].v: v3c, st[9].v: v3d, st[13].v: v3a, st[2].v: v3g, st[6].v: v3h, st[10].v: v3e, st[14].v: v3f, st[15].v: v3j, st[11].v: v3k, st[7].v: v3l, st[3].v: v3i }
    |> sread(idx: 0): c300
    |> sread(idx: 1): c301
    |> sread(idx: 2): c302
    |> sread(idx: 3): c303
    |> xtime(a: c300): t300
    |> xtime(a: c301): t301
    |> xtime(a: c302): t302
    |> xtime(a: c303): t303
    |> idv(v: t300 ^ (t301 ^ c301) ^ c302 ^ c303): x300
    |> idv(v: c300 ^ t301 ^ (t302 ^ c302) ^ c303): x301
    |> idv(v: c300 ^ c301 ^ t302 ^ (t303 ^ c303)): x302
    |> idv(v: (t300 ^ c300) ^ c301 ^ c302 ^ t303): x303
    |> std/grid:stored { st[0].v: x300, st[1].v: x301, st[2].v: x302, st[3].v: x303 }
    |> sread(idx: 4): c310
    |> sread(idx: 5): c311
    |> sread(idx: 6): c312
    |> sread(idx: 7): c313
    |> xtime(a: c310): t310
    |> xtime(a: c311): t311
    |> xtime(a: c312): t312
    |> xtime(a: c313): t313
    |> idv(v: t310 ^ (t311 ^ c311) ^ c312 ^ c313): x310
    |> idv(v: c310 ^ t311 ^ (t312 ^ c312) ^ c313): x311
    |> idv(v: c310 ^ c311 ^ t312 ^ (t313 ^ c313)): x312
    |> idv(v: (t310 ^ c310) ^ c311 ^ c312 ^ t313): x313
    |> std/grid:stored { st[4].v: x310, st[5].v: x311, st[6].v: x312, st[7].v: x313 }
    |> sread(idx: 8): c320
    |> sread(idx: 9): c321
    |> sread(idx: 10): c322
    |> sread(idx: 11): c323
    |> xtime(a: c320): t320
    |> xtime(a: c321): t321
    |> xtime(a: c322): t322
    |> xtime(a: c323): t323
    |> idv(v: t320 ^ (t321 ^ c321) ^ c322 ^ c323): x320
    |> idv(v: c320 ^ t321 ^ (t322 ^ c322) ^ c323): x321
    |> idv(v: c320 ^ c321 ^ t322 ^ (t323 ^ c323)): x322
    |> idv(v: (t320 ^ c320) ^ c321 ^ c322 ^ t323): x323
    |> std/grid:stored { st[8].v: x320, st[9].v: x321, st[10].v: x322, st[11].v: x323 }
    |> sread(idx: 12): c330
    |> sread(idx: 13): c331
    |> sread(idx: 14): c332
    |> sread(idx: 15): c333
    |> xtime(a: c330): t330
    |> xtime(a: c331): t331
    |> xtime(a: c332): t332
    |> xtime(a: c333): t333
    |> idv(v: t330 ^ (t331 ^ c331) ^ c332 ^ c333): x330
    |> idv(v: c330 ^ t331 ^ (t332 ^ c332) ^ c333): x331
    |> idv(v: c330 ^ c331 ^ t332 ^ (t333 ^ c333)): x332
    |> idv(v: (t330 ^ c330) ^ c331 ^ c332 ^ t333): x333
    |> std/grid:stored { st[12].v: x330, st[13].v: x331, st[14].v: x332, st[15].v: x333 }
    |> sread(idx: 0): k30
    |> sread(idx: 1): k31
    |> sread(idx: 2): k32
    |> sread(idx: 3): k33
    |> sread(idx: 4): k34
    |> sread(idx: 5): k35
    |> sread(idx: 6): k36
    |> sread(idx: 7): k37
    |> sread(idx: 8): k38
    |> sread(idx: 9): k39
    |> sread(idx: 10): k310
    |> sread(idx: 11): k311
    |> sread(idx: 12): k312
    |> sread(idx: 13): k313
    |> sread(idx: 14): k314
    |> sread(idx: 15): k315
    |> std/grid:stored { st[0].v: k30 ^ rk[48].v , st[1].v: k31 ^ rk[49].v , st[2].v: k32 ^ rk[50].v , st[3].v: k33 ^ rk[51].v , st[4].v: k34 ^ rk[52].v , st[5].v: k35 ^ rk[53].v , st[6].v: k36 ^ rk[54].v , st[7].v: k37 ^ rk[55].v , st[8].v: k38 ^ rk[56].v , st[9].v: k39 ^ rk[57].v , st[10].v: k310 ^ rk[58].v , st[11].v: k311 ^ rk[59].v , st[12].v: k312 ^ rk[60].v , st[13].v: k313 ^ rk[61].v , st[14].v: k314 ^ rk[62].v , st[15].v: k315 ^ rk[63].v }
    |> ret0(): _ -> 0

pub tor rnd4 {} -> i64
rnd4 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb4_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb4_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb4_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb4_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb4_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb4_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb4_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb4_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb4_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb4_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb4_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb4_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb4_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb4_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb4_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb4_15
    |> std/grid:stored { st[0].v: sb4_0 , st[1].v: sb4_1 , st[2].v: sb4_2 , st[3].v: sb4_3 , st[4].v: sb4_4 , st[5].v: sb4_5 , st[6].v: sb4_6 , st[7].v: sb4_7 , st[8].v: sb4_8 , st[9].v: sb4_9 , st[10].v: sb4_10 , st[11].v: sb4_11 , st[12].v: sb4_12 , st[13].v: sb4_13 , st[14].v: sb4_14 , st[15].v: sb4_15 }
    |> sread(idx: 1): v4a
    |> sread(idx: 5): v4b
    |> sread(idx: 9): v4c
    |> sread(idx: 13): v4d
    |> sread(idx: 2): v4e
    |> sread(idx: 6): v4f
    |> sread(idx: 10): v4g
    |> sread(idx: 14): v4h
    |> sread(idx: 15): v4i
    |> sread(idx: 11): v4j
    |> sread(idx: 7): v4k
    |> sread(idx: 3): v4l
    |> std/grid:stored { st[1].v: v4b, st[5].v: v4c, st[9].v: v4d, st[13].v: v4a, st[2].v: v4g, st[6].v: v4h, st[10].v: v4e, st[14].v: v4f, st[15].v: v4j, st[11].v: v4k, st[7].v: v4l, st[3].v: v4i }
    |> sread(idx: 0): c400
    |> sread(idx: 1): c401
    |> sread(idx: 2): c402
    |> sread(idx: 3): c403
    |> xtime(a: c400): t400
    |> xtime(a: c401): t401
    |> xtime(a: c402): t402
    |> xtime(a: c403): t403
    |> idv(v: t400 ^ (t401 ^ c401) ^ c402 ^ c403): x400
    |> idv(v: c400 ^ t401 ^ (t402 ^ c402) ^ c403): x401
    |> idv(v: c400 ^ c401 ^ t402 ^ (t403 ^ c403)): x402
    |> idv(v: (t400 ^ c400) ^ c401 ^ c402 ^ t403): x403
    |> std/grid:stored { st[0].v: x400, st[1].v: x401, st[2].v: x402, st[3].v: x403 }
    |> sread(idx: 4): c410
    |> sread(idx: 5): c411
    |> sread(idx: 6): c412
    |> sread(idx: 7): c413
    |> xtime(a: c410): t410
    |> xtime(a: c411): t411
    |> xtime(a: c412): t412
    |> xtime(a: c413): t413
    |> idv(v: t410 ^ (t411 ^ c411) ^ c412 ^ c413): x410
    |> idv(v: c410 ^ t411 ^ (t412 ^ c412) ^ c413): x411
    |> idv(v: c410 ^ c411 ^ t412 ^ (t413 ^ c413)): x412
    |> idv(v: (t410 ^ c410) ^ c411 ^ c412 ^ t413): x413
    |> std/grid:stored { st[4].v: x410, st[5].v: x411, st[6].v: x412, st[7].v: x413 }
    |> sread(idx: 8): c420
    |> sread(idx: 9): c421
    |> sread(idx: 10): c422
    |> sread(idx: 11): c423
    |> xtime(a: c420): t420
    |> xtime(a: c421): t421
    |> xtime(a: c422): t422
    |> xtime(a: c423): t423
    |> idv(v: t420 ^ (t421 ^ c421) ^ c422 ^ c423): x420
    |> idv(v: c420 ^ t421 ^ (t422 ^ c422) ^ c423): x421
    |> idv(v: c420 ^ c421 ^ t422 ^ (t423 ^ c423)): x422
    |> idv(v: (t420 ^ c420) ^ c421 ^ c422 ^ t423): x423
    |> std/grid:stored { st[8].v: x420, st[9].v: x421, st[10].v: x422, st[11].v: x423 }
    |> sread(idx: 12): c430
    |> sread(idx: 13): c431
    |> sread(idx: 14): c432
    |> sread(idx: 15): c433
    |> xtime(a: c430): t430
    |> xtime(a: c431): t431
    |> xtime(a: c432): t432
    |> xtime(a: c433): t433
    |> idv(v: t430 ^ (t431 ^ c431) ^ c432 ^ c433): x430
    |> idv(v: c430 ^ t431 ^ (t432 ^ c432) ^ c433): x431
    |> idv(v: c430 ^ c431 ^ t432 ^ (t433 ^ c433)): x432
    |> idv(v: (t430 ^ c430) ^ c431 ^ c432 ^ t433): x433
    |> std/grid:stored { st[12].v: x430, st[13].v: x431, st[14].v: x432, st[15].v: x433 }
    |> sread(idx: 0): k40
    |> sread(idx: 1): k41
    |> sread(idx: 2): k42
    |> sread(idx: 3): k43
    |> sread(idx: 4): k44
    |> sread(idx: 5): k45
    |> sread(idx: 6): k46
    |> sread(idx: 7): k47
    |> sread(idx: 8): k48
    |> sread(idx: 9): k49
    |> sread(idx: 10): k410
    |> sread(idx: 11): k411
    |> sread(idx: 12): k412
    |> sread(idx: 13): k413
    |> sread(idx: 14): k414
    |> sread(idx: 15): k415
    |> std/grid:stored { st[0].v: k40 ^ rk[64].v , st[1].v: k41 ^ rk[65].v , st[2].v: k42 ^ rk[66].v , st[3].v: k43 ^ rk[67].v , st[4].v: k44 ^ rk[68].v , st[5].v: k45 ^ rk[69].v , st[6].v: k46 ^ rk[70].v , st[7].v: k47 ^ rk[71].v , st[8].v: k48 ^ rk[72].v , st[9].v: k49 ^ rk[73].v , st[10].v: k410 ^ rk[74].v , st[11].v: k411 ^ rk[75].v , st[12].v: k412 ^ rk[76].v , st[13].v: k413 ^ rk[77].v , st[14].v: k414 ^ rk[78].v , st[15].v: k415 ^ rk[79].v }
    |> ret0(): _ -> 0

pub tor rnd5 {} -> i64
rnd5 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb5_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb5_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb5_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb5_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb5_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb5_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb5_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb5_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb5_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb5_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb5_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb5_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb5_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb5_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb5_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb5_15
    |> std/grid:stored { st[0].v: sb5_0 , st[1].v: sb5_1 , st[2].v: sb5_2 , st[3].v: sb5_3 , st[4].v: sb5_4 , st[5].v: sb5_5 , st[6].v: sb5_6 , st[7].v: sb5_7 , st[8].v: sb5_8 , st[9].v: sb5_9 , st[10].v: sb5_10 , st[11].v: sb5_11 , st[12].v: sb5_12 , st[13].v: sb5_13 , st[14].v: sb5_14 , st[15].v: sb5_15 }
    |> sread(idx: 1): v5a
    |> sread(idx: 5): v5b
    |> sread(idx: 9): v5c
    |> sread(idx: 13): v5d
    |> sread(idx: 2): v5e
    |> sread(idx: 6): v5f
    |> sread(idx: 10): v5g
    |> sread(idx: 14): v5h
    |> sread(idx: 15): v5i
    |> sread(idx: 11): v5j
    |> sread(idx: 7): v5k
    |> sread(idx: 3): v5l
    |> std/grid:stored { st[1].v: v5b, st[5].v: v5c, st[9].v: v5d, st[13].v: v5a, st[2].v: v5g, st[6].v: v5h, st[10].v: v5e, st[14].v: v5f, st[15].v: v5j, st[11].v: v5k, st[7].v: v5l, st[3].v: v5i }
    |> sread(idx: 0): c500
    |> sread(idx: 1): c501
    |> sread(idx: 2): c502
    |> sread(idx: 3): c503
    |> xtime(a: c500): t500
    |> xtime(a: c501): t501
    |> xtime(a: c502): t502
    |> xtime(a: c503): t503
    |> idv(v: t500 ^ (t501 ^ c501) ^ c502 ^ c503): x500
    |> idv(v: c500 ^ t501 ^ (t502 ^ c502) ^ c503): x501
    |> idv(v: c500 ^ c501 ^ t502 ^ (t503 ^ c503)): x502
    |> idv(v: (t500 ^ c500) ^ c501 ^ c502 ^ t503): x503
    |> std/grid:stored { st[0].v: x500, st[1].v: x501, st[2].v: x502, st[3].v: x503 }
    |> sread(idx: 4): c510
    |> sread(idx: 5): c511
    |> sread(idx: 6): c512
    |> sread(idx: 7): c513
    |> xtime(a: c510): t510
    |> xtime(a: c511): t511
    |> xtime(a: c512): t512
    |> xtime(a: c513): t513
    |> idv(v: t510 ^ (t511 ^ c511) ^ c512 ^ c513): x510
    |> idv(v: c510 ^ t511 ^ (t512 ^ c512) ^ c513): x511
    |> idv(v: c510 ^ c511 ^ t512 ^ (t513 ^ c513)): x512
    |> idv(v: (t510 ^ c510) ^ c511 ^ c512 ^ t513): x513
    |> std/grid:stored { st[4].v: x510, st[5].v: x511, st[6].v: x512, st[7].v: x513 }
    |> sread(idx: 8): c520
    |> sread(idx: 9): c521
    |> sread(idx: 10): c522
    |> sread(idx: 11): c523
    |> xtime(a: c520): t520
    |> xtime(a: c521): t521
    |> xtime(a: c522): t522
    |> xtime(a: c523): t523
    |> idv(v: t520 ^ (t521 ^ c521) ^ c522 ^ c523): x520
    |> idv(v: c520 ^ t521 ^ (t522 ^ c522) ^ c523): x521
    |> idv(v: c520 ^ c521 ^ t522 ^ (t523 ^ c523)): x522
    |> idv(v: (t520 ^ c520) ^ c521 ^ c522 ^ t523): x523
    |> std/grid:stored { st[8].v: x520, st[9].v: x521, st[10].v: x522, st[11].v: x523 }
    |> sread(idx: 12): c530
    |> sread(idx: 13): c531
    |> sread(idx: 14): c532
    |> sread(idx: 15): c533
    |> xtime(a: c530): t530
    |> xtime(a: c531): t531
    |> xtime(a: c532): t532
    |> xtime(a: c533): t533
    |> idv(v: t530 ^ (t531 ^ c531) ^ c532 ^ c533): x530
    |> idv(v: c530 ^ t531 ^ (t532 ^ c532) ^ c533): x531
    |> idv(v: c530 ^ c531 ^ t532 ^ (t533 ^ c533)): x532
    |> idv(v: (t530 ^ c530) ^ c531 ^ c532 ^ t533): x533
    |> std/grid:stored { st[12].v: x530, st[13].v: x531, st[14].v: x532, st[15].v: x533 }
    |> sread(idx: 0): k50
    |> sread(idx: 1): k51
    |> sread(idx: 2): k52
    |> sread(idx: 3): k53
    |> sread(idx: 4): k54
    |> sread(idx: 5): k55
    |> sread(idx: 6): k56
    |> sread(idx: 7): k57
    |> sread(idx: 8): k58
    |> sread(idx: 9): k59
    |> sread(idx: 10): k510
    |> sread(idx: 11): k511
    |> sread(idx: 12): k512
    |> sread(idx: 13): k513
    |> sread(idx: 14): k514
    |> sread(idx: 15): k515
    |> std/grid:stored { st[0].v: k50 ^ rk[80].v , st[1].v: k51 ^ rk[81].v , st[2].v: k52 ^ rk[82].v , st[3].v: k53 ^ rk[83].v , st[4].v: k54 ^ rk[84].v , st[5].v: k55 ^ rk[85].v , st[6].v: k56 ^ rk[86].v , st[7].v: k57 ^ rk[87].v , st[8].v: k58 ^ rk[88].v , st[9].v: k59 ^ rk[89].v , st[10].v: k510 ^ rk[90].v , st[11].v: k511 ^ rk[91].v , st[12].v: k512 ^ rk[92].v , st[13].v: k513 ^ rk[93].v , st[14].v: k514 ^ rk[94].v , st[15].v: k515 ^ rk[95].v }
    |> ret0(): _ -> 0

pub tor rnd6 {} -> i64
rnd6 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb6_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb6_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb6_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb6_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb6_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb6_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb6_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb6_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb6_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb6_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb6_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb6_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb6_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb6_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb6_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb6_15
    |> std/grid:stored { st[0].v: sb6_0 , st[1].v: sb6_1 , st[2].v: sb6_2 , st[3].v: sb6_3 , st[4].v: sb6_4 , st[5].v: sb6_5 , st[6].v: sb6_6 , st[7].v: sb6_7 , st[8].v: sb6_8 , st[9].v: sb6_9 , st[10].v: sb6_10 , st[11].v: sb6_11 , st[12].v: sb6_12 , st[13].v: sb6_13 , st[14].v: sb6_14 , st[15].v: sb6_15 }
    |> sread(idx: 1): v6a
    |> sread(idx: 5): v6b
    |> sread(idx: 9): v6c
    |> sread(idx: 13): v6d
    |> sread(idx: 2): v6e
    |> sread(idx: 6): v6f
    |> sread(idx: 10): v6g
    |> sread(idx: 14): v6h
    |> sread(idx: 15): v6i
    |> sread(idx: 11): v6j
    |> sread(idx: 7): v6k
    |> sread(idx: 3): v6l
    |> std/grid:stored { st[1].v: v6b, st[5].v: v6c, st[9].v: v6d, st[13].v: v6a, st[2].v: v6g, st[6].v: v6h, st[10].v: v6e, st[14].v: v6f, st[15].v: v6j, st[11].v: v6k, st[7].v: v6l, st[3].v: v6i }
    |> sread(idx: 0): c600
    |> sread(idx: 1): c601
    |> sread(idx: 2): c602
    |> sread(idx: 3): c603
    |> xtime(a: c600): t600
    |> xtime(a: c601): t601
    |> xtime(a: c602): t602
    |> xtime(a: c603): t603
    |> idv(v: t600 ^ (t601 ^ c601) ^ c602 ^ c603): x600
    |> idv(v: c600 ^ t601 ^ (t602 ^ c602) ^ c603): x601
    |> idv(v: c600 ^ c601 ^ t602 ^ (t603 ^ c603)): x602
    |> idv(v: (t600 ^ c600) ^ c601 ^ c602 ^ t603): x603
    |> std/grid:stored { st[0].v: x600, st[1].v: x601, st[2].v: x602, st[3].v: x603 }
    |> sread(idx: 4): c610
    |> sread(idx: 5): c611
    |> sread(idx: 6): c612
    |> sread(idx: 7): c613
    |> xtime(a: c610): t610
    |> xtime(a: c611): t611
    |> xtime(a: c612): t612
    |> xtime(a: c613): t613
    |> idv(v: t610 ^ (t611 ^ c611) ^ c612 ^ c613): x610
    |> idv(v: c610 ^ t611 ^ (t612 ^ c612) ^ c613): x611
    |> idv(v: c610 ^ c611 ^ t612 ^ (t613 ^ c613)): x612
    |> idv(v: (t610 ^ c610) ^ c611 ^ c612 ^ t613): x613
    |> std/grid:stored { st[4].v: x610, st[5].v: x611, st[6].v: x612, st[7].v: x613 }
    |> sread(idx: 8): c620
    |> sread(idx: 9): c621
    |> sread(idx: 10): c622
    |> sread(idx: 11): c623
    |> xtime(a: c620): t620
    |> xtime(a: c621): t621
    |> xtime(a: c622): t622
    |> xtime(a: c623): t623
    |> idv(v: t620 ^ (t621 ^ c621) ^ c622 ^ c623): x620
    |> idv(v: c620 ^ t621 ^ (t622 ^ c622) ^ c623): x621
    |> idv(v: c620 ^ c621 ^ t622 ^ (t623 ^ c623)): x622
    |> idv(v: (t620 ^ c620) ^ c621 ^ c622 ^ t623): x623
    |> std/grid:stored { st[8].v: x620, st[9].v: x621, st[10].v: x622, st[11].v: x623 }
    |> sread(idx: 12): c630
    |> sread(idx: 13): c631
    |> sread(idx: 14): c632
    |> sread(idx: 15): c633
    |> xtime(a: c630): t630
    |> xtime(a: c631): t631
    |> xtime(a: c632): t632
    |> xtime(a: c633): t633
    |> idv(v: t630 ^ (t631 ^ c631) ^ c632 ^ c633): x630
    |> idv(v: c630 ^ t631 ^ (t632 ^ c632) ^ c633): x631
    |> idv(v: c630 ^ c631 ^ t632 ^ (t633 ^ c633)): x632
    |> idv(v: (t630 ^ c630) ^ c631 ^ c632 ^ t633): x633
    |> std/grid:stored { st[12].v: x630, st[13].v: x631, st[14].v: x632, st[15].v: x633 }
    |> sread(idx: 0): k60
    |> sread(idx: 1): k61
    |> sread(idx: 2): k62
    |> sread(idx: 3): k63
    |> sread(idx: 4): k64
    |> sread(idx: 5): k65
    |> sread(idx: 6): k66
    |> sread(idx: 7): k67
    |> sread(idx: 8): k68
    |> sread(idx: 9): k69
    |> sread(idx: 10): k610
    |> sread(idx: 11): k611
    |> sread(idx: 12): k612
    |> sread(idx: 13): k613
    |> sread(idx: 14): k614
    |> sread(idx: 15): k615
    |> std/grid:stored { st[0].v: k60 ^ rk[96].v , st[1].v: k61 ^ rk[97].v , st[2].v: k62 ^ rk[98].v , st[3].v: k63 ^ rk[99].v , st[4].v: k64 ^ rk[100].v , st[5].v: k65 ^ rk[101].v , st[6].v: k66 ^ rk[102].v , st[7].v: k67 ^ rk[103].v , st[8].v: k68 ^ rk[104].v , st[9].v: k69 ^ rk[105].v , st[10].v: k610 ^ rk[106].v , st[11].v: k611 ^ rk[107].v , st[12].v: k612 ^ rk[108].v , st[13].v: k613 ^ rk[109].v , st[14].v: k614 ^ rk[110].v , st[15].v: k615 ^ rk[111].v }
    |> ret0(): _ -> 0

pub tor rnd7 {} -> i64
rnd7 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb7_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb7_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb7_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb7_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb7_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb7_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb7_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb7_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb7_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb7_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb7_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb7_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb7_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb7_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb7_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb7_15
    |> std/grid:stored { st[0].v: sb7_0 , st[1].v: sb7_1 , st[2].v: sb7_2 , st[3].v: sb7_3 , st[4].v: sb7_4 , st[5].v: sb7_5 , st[6].v: sb7_6 , st[7].v: sb7_7 , st[8].v: sb7_8 , st[9].v: sb7_9 , st[10].v: sb7_10 , st[11].v: sb7_11 , st[12].v: sb7_12 , st[13].v: sb7_13 , st[14].v: sb7_14 , st[15].v: sb7_15 }
    |> sread(idx: 1): v7a
    |> sread(idx: 5): v7b
    |> sread(idx: 9): v7c
    |> sread(idx: 13): v7d
    |> sread(idx: 2): v7e
    |> sread(idx: 6): v7f
    |> sread(idx: 10): v7g
    |> sread(idx: 14): v7h
    |> sread(idx: 15): v7i
    |> sread(idx: 11): v7j
    |> sread(idx: 7): v7k
    |> sread(idx: 3): v7l
    |> std/grid:stored { st[1].v: v7b, st[5].v: v7c, st[9].v: v7d, st[13].v: v7a, st[2].v: v7g, st[6].v: v7h, st[10].v: v7e, st[14].v: v7f, st[15].v: v7j, st[11].v: v7k, st[7].v: v7l, st[3].v: v7i }
    |> sread(idx: 0): c700
    |> sread(idx: 1): c701
    |> sread(idx: 2): c702
    |> sread(idx: 3): c703
    |> xtime(a: c700): t700
    |> xtime(a: c701): t701
    |> xtime(a: c702): t702
    |> xtime(a: c703): t703
    |> idv(v: t700 ^ (t701 ^ c701) ^ c702 ^ c703): x700
    |> idv(v: c700 ^ t701 ^ (t702 ^ c702) ^ c703): x701
    |> idv(v: c700 ^ c701 ^ t702 ^ (t703 ^ c703)): x702
    |> idv(v: (t700 ^ c700) ^ c701 ^ c702 ^ t703): x703
    |> std/grid:stored { st[0].v: x700, st[1].v: x701, st[2].v: x702, st[3].v: x703 }
    |> sread(idx: 4): c710
    |> sread(idx: 5): c711
    |> sread(idx: 6): c712
    |> sread(idx: 7): c713
    |> xtime(a: c710): t710
    |> xtime(a: c711): t711
    |> xtime(a: c712): t712
    |> xtime(a: c713): t713
    |> idv(v: t710 ^ (t711 ^ c711) ^ c712 ^ c713): x710
    |> idv(v: c710 ^ t711 ^ (t712 ^ c712) ^ c713): x711
    |> idv(v: c710 ^ c711 ^ t712 ^ (t713 ^ c713)): x712
    |> idv(v: (t710 ^ c710) ^ c711 ^ c712 ^ t713): x713
    |> std/grid:stored { st[4].v: x710, st[5].v: x711, st[6].v: x712, st[7].v: x713 }
    |> sread(idx: 8): c720
    |> sread(idx: 9): c721
    |> sread(idx: 10): c722
    |> sread(idx: 11): c723
    |> xtime(a: c720): t720
    |> xtime(a: c721): t721
    |> xtime(a: c722): t722
    |> xtime(a: c723): t723
    |> idv(v: t720 ^ (t721 ^ c721) ^ c722 ^ c723): x720
    |> idv(v: c720 ^ t721 ^ (t722 ^ c722) ^ c723): x721
    |> idv(v: c720 ^ c721 ^ t722 ^ (t723 ^ c723)): x722
    |> idv(v: (t720 ^ c720) ^ c721 ^ c722 ^ t723): x723
    |> std/grid:stored { st[8].v: x720, st[9].v: x721, st[10].v: x722, st[11].v: x723 }
    |> sread(idx: 12): c730
    |> sread(idx: 13): c731
    |> sread(idx: 14): c732
    |> sread(idx: 15): c733
    |> xtime(a: c730): t730
    |> xtime(a: c731): t731
    |> xtime(a: c732): t732
    |> xtime(a: c733): t733
    |> idv(v: t730 ^ (t731 ^ c731) ^ c732 ^ c733): x730
    |> idv(v: c730 ^ t731 ^ (t732 ^ c732) ^ c733): x731
    |> idv(v: c730 ^ c731 ^ t732 ^ (t733 ^ c733)): x732
    |> idv(v: (t730 ^ c730) ^ c731 ^ c732 ^ t733): x733
    |> std/grid:stored { st[12].v: x730, st[13].v: x731, st[14].v: x732, st[15].v: x733 }
    |> sread(idx: 0): k70
    |> sread(idx: 1): k71
    |> sread(idx: 2): k72
    |> sread(idx: 3): k73
    |> sread(idx: 4): k74
    |> sread(idx: 5): k75
    |> sread(idx: 6): k76
    |> sread(idx: 7): k77
    |> sread(idx: 8): k78
    |> sread(idx: 9): k79
    |> sread(idx: 10): k710
    |> sread(idx: 11): k711
    |> sread(idx: 12): k712
    |> sread(idx: 13): k713
    |> sread(idx: 14): k714
    |> sread(idx: 15): k715
    |> std/grid:stored { st[0].v: k70 ^ rk[112].v , st[1].v: k71 ^ rk[113].v , st[2].v: k72 ^ rk[114].v , st[3].v: k73 ^ rk[115].v , st[4].v: k74 ^ rk[116].v , st[5].v: k75 ^ rk[117].v , st[6].v: k76 ^ rk[118].v , st[7].v: k77 ^ rk[119].v , st[8].v: k78 ^ rk[120].v , st[9].v: k79 ^ rk[121].v , st[10].v: k710 ^ rk[122].v , st[11].v: k711 ^ rk[123].v , st[12].v: k712 ^ rk[124].v , st[13].v: k713 ^ rk[125].v , st[14].v: k714 ^ rk[126].v , st[15].v: k715 ^ rk[127].v }
    |> ret0(): _ -> 0

pub tor rnd8 {} -> i64
rnd8 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb8_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb8_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb8_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb8_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb8_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb8_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb8_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb8_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb8_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb8_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb8_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb8_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb8_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb8_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb8_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb8_15
    |> std/grid:stored { st[0].v: sb8_0 , st[1].v: sb8_1 , st[2].v: sb8_2 , st[3].v: sb8_3 , st[4].v: sb8_4 , st[5].v: sb8_5 , st[6].v: sb8_6 , st[7].v: sb8_7 , st[8].v: sb8_8 , st[9].v: sb8_9 , st[10].v: sb8_10 , st[11].v: sb8_11 , st[12].v: sb8_12 , st[13].v: sb8_13 , st[14].v: sb8_14 , st[15].v: sb8_15 }
    |> sread(idx: 1): v8a
    |> sread(idx: 5): v8b
    |> sread(idx: 9): v8c
    |> sread(idx: 13): v8d
    |> sread(idx: 2): v8e
    |> sread(idx: 6): v8f
    |> sread(idx: 10): v8g
    |> sread(idx: 14): v8h
    |> sread(idx: 15): v8i
    |> sread(idx: 11): v8j
    |> sread(idx: 7): v8k
    |> sread(idx: 3): v8l
    |> std/grid:stored { st[1].v: v8b, st[5].v: v8c, st[9].v: v8d, st[13].v: v8a, st[2].v: v8g, st[6].v: v8h, st[10].v: v8e, st[14].v: v8f, st[15].v: v8j, st[11].v: v8k, st[7].v: v8l, st[3].v: v8i }
    |> sread(idx: 0): c800
    |> sread(idx: 1): c801
    |> sread(idx: 2): c802
    |> sread(idx: 3): c803
    |> xtime(a: c800): t800
    |> xtime(a: c801): t801
    |> xtime(a: c802): t802
    |> xtime(a: c803): t803
    |> idv(v: t800 ^ (t801 ^ c801) ^ c802 ^ c803): x800
    |> idv(v: c800 ^ t801 ^ (t802 ^ c802) ^ c803): x801
    |> idv(v: c800 ^ c801 ^ t802 ^ (t803 ^ c803)): x802
    |> idv(v: (t800 ^ c800) ^ c801 ^ c802 ^ t803): x803
    |> std/grid:stored { st[0].v: x800, st[1].v: x801, st[2].v: x802, st[3].v: x803 }
    |> sread(idx: 4): c810
    |> sread(idx: 5): c811
    |> sread(idx: 6): c812
    |> sread(idx: 7): c813
    |> xtime(a: c810): t810
    |> xtime(a: c811): t811
    |> xtime(a: c812): t812
    |> xtime(a: c813): t813
    |> idv(v: t810 ^ (t811 ^ c811) ^ c812 ^ c813): x810
    |> idv(v: c810 ^ t811 ^ (t812 ^ c812) ^ c813): x811
    |> idv(v: c810 ^ c811 ^ t812 ^ (t813 ^ c813)): x812
    |> idv(v: (t810 ^ c810) ^ c811 ^ c812 ^ t813): x813
    |> std/grid:stored { st[4].v: x810, st[5].v: x811, st[6].v: x812, st[7].v: x813 }
    |> sread(idx: 8): c820
    |> sread(idx: 9): c821
    |> sread(idx: 10): c822
    |> sread(idx: 11): c823
    |> xtime(a: c820): t820
    |> xtime(a: c821): t821
    |> xtime(a: c822): t822
    |> xtime(a: c823): t823
    |> idv(v: t820 ^ (t821 ^ c821) ^ c822 ^ c823): x820
    |> idv(v: c820 ^ t821 ^ (t822 ^ c822) ^ c823): x821
    |> idv(v: c820 ^ c821 ^ t822 ^ (t823 ^ c823)): x822
    |> idv(v: (t820 ^ c820) ^ c821 ^ c822 ^ t823): x823
    |> std/grid:stored { st[8].v: x820, st[9].v: x821, st[10].v: x822, st[11].v: x823 }
    |> sread(idx: 12): c830
    |> sread(idx: 13): c831
    |> sread(idx: 14): c832
    |> sread(idx: 15): c833
    |> xtime(a: c830): t830
    |> xtime(a: c831): t831
    |> xtime(a: c832): t832
    |> xtime(a: c833): t833
    |> idv(v: t830 ^ (t831 ^ c831) ^ c832 ^ c833): x830
    |> idv(v: c830 ^ t831 ^ (t832 ^ c832) ^ c833): x831
    |> idv(v: c830 ^ c831 ^ t832 ^ (t833 ^ c833)): x832
    |> idv(v: (t830 ^ c830) ^ c831 ^ c832 ^ t833): x833
    |> std/grid:stored { st[12].v: x830, st[13].v: x831, st[14].v: x832, st[15].v: x833 }
    |> sread(idx: 0): k80
    |> sread(idx: 1): k81
    |> sread(idx: 2): k82
    |> sread(idx: 3): k83
    |> sread(idx: 4): k84
    |> sread(idx: 5): k85
    |> sread(idx: 6): k86
    |> sread(idx: 7): k87
    |> sread(idx: 8): k88
    |> sread(idx: 9): k89
    |> sread(idx: 10): k810
    |> sread(idx: 11): k811
    |> sread(idx: 12): k812
    |> sread(idx: 13): k813
    |> sread(idx: 14): k814
    |> sread(idx: 15): k815
    |> std/grid:stored { st[0].v: k80 ^ rk[128].v , st[1].v: k81 ^ rk[129].v , st[2].v: k82 ^ rk[130].v , st[3].v: k83 ^ rk[131].v , st[4].v: k84 ^ rk[132].v , st[5].v: k85 ^ rk[133].v , st[6].v: k86 ^ rk[134].v , st[7].v: k87 ^ rk[135].v , st[8].v: k88 ^ rk[136].v , st[9].v: k89 ^ rk[137].v , st[10].v: k810 ^ rk[138].v , st[11].v: k811 ^ rk[139].v , st[12].v: k812 ^ rk[140].v , st[13].v: k813 ^ rk[141].v , st[14].v: k814 ^ rk[142].v , st[15].v: k815 ^ rk[143].v }
    |> ret0(): _ -> 0

pub tor rnd9 {} -> i64
rnd9 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb9_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb9_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb9_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb9_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb9_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb9_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb9_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb9_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb9_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb9_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb9_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb9_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb9_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb9_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb9_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb9_15
    |> std/grid:stored { st[0].v: sb9_0 , st[1].v: sb9_1 , st[2].v: sb9_2 , st[3].v: sb9_3 , st[4].v: sb9_4 , st[5].v: sb9_5 , st[6].v: sb9_6 , st[7].v: sb9_7 , st[8].v: sb9_8 , st[9].v: sb9_9 , st[10].v: sb9_10 , st[11].v: sb9_11 , st[12].v: sb9_12 , st[13].v: sb9_13 , st[14].v: sb9_14 , st[15].v: sb9_15 }
    |> sread(idx: 1): v9a
    |> sread(idx: 5): v9b
    |> sread(idx: 9): v9c
    |> sread(idx: 13): v9d
    |> sread(idx: 2): v9e
    |> sread(idx: 6): v9f
    |> sread(idx: 10): v9g
    |> sread(idx: 14): v9h
    |> sread(idx: 15): v9i
    |> sread(idx: 11): v9j
    |> sread(idx: 7): v9k
    |> sread(idx: 3): v9l
    |> std/grid:stored { st[1].v: v9b, st[5].v: v9c, st[9].v: v9d, st[13].v: v9a, st[2].v: v9g, st[6].v: v9h, st[10].v: v9e, st[14].v: v9f, st[15].v: v9j, st[11].v: v9k, st[7].v: v9l, st[3].v: v9i }
    |> sread(idx: 0): c900
    |> sread(idx: 1): c901
    |> sread(idx: 2): c902
    |> sread(idx: 3): c903
    |> xtime(a: c900): t900
    |> xtime(a: c901): t901
    |> xtime(a: c902): t902
    |> xtime(a: c903): t903
    |> idv(v: t900 ^ (t901 ^ c901) ^ c902 ^ c903): x900
    |> idv(v: c900 ^ t901 ^ (t902 ^ c902) ^ c903): x901
    |> idv(v: c900 ^ c901 ^ t902 ^ (t903 ^ c903)): x902
    |> idv(v: (t900 ^ c900) ^ c901 ^ c902 ^ t903): x903
    |> std/grid:stored { st[0].v: x900, st[1].v: x901, st[2].v: x902, st[3].v: x903 }
    |> sread(idx: 4): c910
    |> sread(idx: 5): c911
    |> sread(idx: 6): c912
    |> sread(idx: 7): c913
    |> xtime(a: c910): t910
    |> xtime(a: c911): t911
    |> xtime(a: c912): t912
    |> xtime(a: c913): t913
    |> idv(v: t910 ^ (t911 ^ c911) ^ c912 ^ c913): x910
    |> idv(v: c910 ^ t911 ^ (t912 ^ c912) ^ c913): x911
    |> idv(v: c910 ^ c911 ^ t912 ^ (t913 ^ c913)): x912
    |> idv(v: (t910 ^ c910) ^ c911 ^ c912 ^ t913): x913
    |> std/grid:stored { st[4].v: x910, st[5].v: x911, st[6].v: x912, st[7].v: x913 }
    |> sread(idx: 8): c920
    |> sread(idx: 9): c921
    |> sread(idx: 10): c922
    |> sread(idx: 11): c923
    |> xtime(a: c920): t920
    |> xtime(a: c921): t921
    |> xtime(a: c922): t922
    |> xtime(a: c923): t923
    |> idv(v: t920 ^ (t921 ^ c921) ^ c922 ^ c923): x920
    |> idv(v: c920 ^ t921 ^ (t922 ^ c922) ^ c923): x921
    |> idv(v: c920 ^ c921 ^ t922 ^ (t923 ^ c923)): x922
    |> idv(v: (t920 ^ c920) ^ c921 ^ c922 ^ t923): x923
    |> std/grid:stored { st[8].v: x920, st[9].v: x921, st[10].v: x922, st[11].v: x923 }
    |> sread(idx: 12): c930
    |> sread(idx: 13): c931
    |> sread(idx: 14): c932
    |> sread(idx: 15): c933
    |> xtime(a: c930): t930
    |> xtime(a: c931): t931
    |> xtime(a: c932): t932
    |> xtime(a: c933): t933
    |> idv(v: t930 ^ (t931 ^ c931) ^ c932 ^ c933): x930
    |> idv(v: c930 ^ t931 ^ (t932 ^ c932) ^ c933): x931
    |> idv(v: c930 ^ c931 ^ t932 ^ (t933 ^ c933)): x932
    |> idv(v: (t930 ^ c930) ^ c931 ^ c932 ^ t933): x933
    |> std/grid:stored { st[12].v: x930, st[13].v: x931, st[14].v: x932, st[15].v: x933 }
    |> sread(idx: 0): k90
    |> sread(idx: 1): k91
    |> sread(idx: 2): k92
    |> sread(idx: 3): k93
    |> sread(idx: 4): k94
    |> sread(idx: 5): k95
    |> sread(idx: 6): k96
    |> sread(idx: 7): k97
    |> sread(idx: 8): k98
    |> sread(idx: 9): k99
    |> sread(idx: 10): k910
    |> sread(idx: 11): k911
    |> sread(idx: 12): k912
    |> sread(idx: 13): k913
    |> sread(idx: 14): k914
    |> sread(idx: 15): k915
    |> std/grid:stored { st[0].v: k90 ^ rk[144].v , st[1].v: k91 ^ rk[145].v , st[2].v: k92 ^ rk[146].v , st[3].v: k93 ^ rk[147].v , st[4].v: k94 ^ rk[148].v , st[5].v: k95 ^ rk[149].v , st[6].v: k96 ^ rk[150].v , st[7].v: k97 ^ rk[151].v , st[8].v: k98 ^ rk[152].v , st[9].v: k99 ^ rk[153].v , st[10].v: k910 ^ rk[154].v , st[11].v: k911 ^ rk[155].v , st[12].v: k912 ^ rk[156].v , st[13].v: k913 ^ rk[157].v , st[14].v: k914 ^ rk[158].v , st[15].v: k915 ^ rk[159].v }
    |> ret0(): _ -> 0

pub tor rnd10 {} -> i64
rnd10 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb10_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb10_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb10_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb10_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb10_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb10_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb10_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb10_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb10_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb10_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb10_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb10_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb10_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb10_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb10_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb10_15
    |> std/grid:stored { st[0].v: sb10_0 , st[1].v: sb10_1 , st[2].v: sb10_2 , st[3].v: sb10_3 , st[4].v: sb10_4 , st[5].v: sb10_5 , st[6].v: sb10_6 , st[7].v: sb10_7 , st[8].v: sb10_8 , st[9].v: sb10_9 , st[10].v: sb10_10 , st[11].v: sb10_11 , st[12].v: sb10_12 , st[13].v: sb10_13 , st[14].v: sb10_14 , st[15].v: sb10_15 }
    |> sread(idx: 1): v10a
    |> sread(idx: 5): v10b
    |> sread(idx: 9): v10c
    |> sread(idx: 13): v10d
    |> sread(idx: 2): v10e
    |> sread(idx: 6): v10f
    |> sread(idx: 10): v10g
    |> sread(idx: 14): v10h
    |> sread(idx: 15): v10i
    |> sread(idx: 11): v10j
    |> sread(idx: 7): v10k
    |> sread(idx: 3): v10l
    |> std/grid:stored { st[1].v: v10b, st[5].v: v10c, st[9].v: v10d, st[13].v: v10a, st[2].v: v10g, st[6].v: v10h, st[10].v: v10e, st[14].v: v10f, st[15].v: v10j, st[11].v: v10k, st[7].v: v10l, st[3].v: v10i }
    |> sread(idx: 0): k100
    |> sread(idx: 1): k101
    |> sread(idx: 2): k102
    |> sread(idx: 3): k103
    |> sread(idx: 4): k104
    |> sread(idx: 5): k105
    |> sread(idx: 6): k106
    |> sread(idx: 7): k107
    |> sread(idx: 8): k108
    |> sread(idx: 9): k109
    |> sread(idx: 10): k1010
    |> sread(idx: 11): k1011
    |> sread(idx: 12): k1012
    |> sread(idx: 13): k1013
    |> sread(idx: 14): k1014
    |> sread(idx: 15): k1015
    |> std/grid:stored { st[0].v: k100 ^ rk[160].v , st[1].v: k101 ^ rk[161].v , st[2].v: k102 ^ rk[162].v , st[3].v: k103 ^ rk[163].v , st[4].v: k104 ^ rk[164].v , st[5].v: k105 ^ rk[165].v , st[6].v: k106 ^ rk[166].v , st[7].v: k107 ^ rk[167].v , st[8].v: k108 ^ rk[168].v , st[9].v: k109 ^ rk[169].v , st[10].v: k1010 ^ rk[170].v , st[11].v: k1011 ^ rk[171].v , st[12].v: k1012 ^ rk[172].v , st[13].v: k1013 ^ rk[173].v , st[14].v: k1014 ^ rk[174].v , st[15].v: k1015 ^ rk[175].v }
    |> ret0(): _ -> 0

// aesenc — full AES-128 encrypt on st[] in place (st holds current block)
pub tor aesenc {} -> i64
aesenc = idv(v: 0): _
// initial AddRoundKey rk[0..15]
|> sread(idx: 0): i0
|> sread(idx: 1): i1
|> sread(idx: 2): i2
|> sread(idx: 3): i3
|> sread(idx: 4): i4
|> sread(idx: 5): i5
|> sread(idx: 6): i6
|> sread(idx: 7): i7
|> sread(idx: 8): i8
|> sread(idx: 9): i9
|> sread(idx: 10): i10
|> sread(idx: 11): i11
|> sread(idx: 12): i12
|> sread(idx: 13): i13
|> sread(idx: 14): i14
|> sread(idx: 15): i15
|> std/grid:stored { st[0].v: i0 ^ rk[0].v, st[1].v: i1 ^ rk[1].v, st[2].v: i2 ^ rk[2].v, st[3].v: i3 ^ rk[3].v, st[4].v: i4 ^ rk[4].v, st[5].v: i5 ^ rk[5].v, st[6].v: i6 ^ rk[6].v, st[7].v: i7 ^ rk[7].v, st[8].v: i8 ^ rk[8].v, st[9].v: i9 ^ rk[9].v, st[10].v: i10 ^ rk[10].v, st[11].v: i11 ^ rk[11].v, st[12].v: i12 ^ rk[12].v, st[13].v: i13 ^ rk[13].v, st[14].v: i14 ^ rk[14].v, st[15].v: i15 ^ rk[15].v }
|> rnd1(): _
|> rnd2(): _
|> rnd3(): _
|> rnd4(): _
|> rnd5(): _
|> rnd6(): _
|> rnd7(): _
|> rnd8(): _
|> rnd9(): _
|> rnd10(): _
|> ret0(): _ -> 0

pub tor aesdec {} -> i64
aesdec = idv(v: 0): _
    |> sread(idx: 0): aki00
    |> sread(idx: 1): aki01
    |> sread(idx: 2): aki02
    |> sread(idx: 3): aki03
    |> sread(idx: 4): aki04
    |> sread(idx: 5): aki05
    |> sread(idx: 6): aki06
    |> sread(idx: 7): aki07
    |> sread(idx: 8): aki08
    |> sread(idx: 9): aki09
    |> sread(idx: 10): aki010
    |> sread(idx: 11): aki011
    |> sread(idx: 12): aki012
    |> sread(idx: 13): aki013
    |> sread(idx: 14): aki014
    |> sread(idx: 15): aki015
    |> std/grid:stored { st[0].v: aki00 ^ rk[192].v , st[1].v: aki01 ^ rk[193].v , st[2].v: aki02 ^ rk[194].v , st[3].v: aki03 ^ rk[195].v , st[4].v: aki04 ^ rk[196].v , st[5].v: aki05 ^ rk[197].v , st[6].v: aki06 ^ rk[198].v , st[7].v: aki07 ^ rk[199].v , st[8].v: aki08 ^ rk[200].v , st[9].v: aki09 ^ rk[201].v , st[10].v: aki010 ^ rk[202].v , st[11].v: aki011 ^ rk[203].v , st[12].v: aki012 ^ rk[204].v , st[13].v: aki013 ^ rk[205].v , st[14].v: aki014 ^ rk[206].v , st[15].v: aki015 ^ rk[207].v }
    |> sread(idx: 13): ww113
    |> sread(idx: 9): ww19
    |> sread(idx: 5): ww15
    |> sread(idx: 1): ww11
    |> sread(idx: 2): ww12
    |> sread(idx: 10): ww110
    |> sread(idx: 6): ww16
    |> sread(idx: 14): ww114
    |> sread(idx: 3): ww13
    |> sread(idx: 7): ww17
    |> sread(idx: 11): ww111
    |> sread(idx: 15): ww115
    |> std/grid:stored { st[1].v: ww113, st[5].v: ww11, st[9].v: ww15, st[13].v: ww19, st[2].v: ww110, st[6].v: ww114, st[10].v: ww12, st[14].v: ww16, st[3].v: ww17, st[7].v: ww111, st[11].v: ww115, st[15].v: ww13 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isba20
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isba21
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isba22
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isba23
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isba24
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isba25
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isba26
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isba27
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isba28
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isba29
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isba210
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isba211
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isba212
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isba213
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isba214
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isba215
    |> std/grid:stored { st[0].v: isba20 , st[1].v: isba21 , st[2].v: isba22 , st[3].v: isba23 , st[4].v: isba24 , st[5].v: isba25 , st[6].v: isba26 , st[7].v: isba27 , st[8].v: isba28 , st[9].v: isba29 , st[10].v: isba210 , st[11].v: isba211 , st[12].v: isba212 , st[13].v: isba213 , st[14].v: isba214 , st[15].v: isba215 }
    |> sread(idx: 0): akr11a20
    |> sread(idx: 1): akr11a21
    |> sread(idx: 2): akr11a22
    |> sread(idx: 3): akr11a23
    |> sread(idx: 4): akr11a24
    |> sread(idx: 5): akr11a25
    |> sread(idx: 6): akr11a26
    |> sread(idx: 7): akr11a27
    |> sread(idx: 8): akr11a28
    |> sread(idx: 9): akr11a29
    |> sread(idx: 10): akr11a210
    |> sread(idx: 11): akr11a211
    |> sread(idx: 12): akr11a212
    |> sread(idx: 13): akr11a213
    |> sread(idx: 14): akr11a214
    |> sread(idx: 15): akr11a215
    |> std/grid:stored { st[0].v: akr11a20 ^ rk[176].v , st[1].v: akr11a21 ^ rk[177].v , st[2].v: akr11a22 ^ rk[178].v , st[3].v: akr11a23 ^ rk[179].v , st[4].v: akr11a24 ^ rk[180].v , st[5].v: akr11a25 ^ rk[181].v , st[6].v: akr11a26 ^ rk[182].v , st[7].v: akr11a27 ^ rk[183].v , st[8].v: akr11a28 ^ rk[184].v , st[9].v: akr11a29 ^ rk[185].v , st[10].v: akr11a210 ^ rk[186].v , st[11].v: akr11a211 ^ rk[187].v , st[12].v: akr11a212 ^ rk[188].v , st[13].v: akr11a213 ^ rk[189].v , st[14].v: akr11a214 ^ rk[190].v , st[15].v: akr11a215 ^ rk[191].v }
    |> sread(idx: 0): imr110n2a
    |> xtime(a: imr110n2a): x2r110n2a
    |> xtime(a: x2r110n2a): x4r110n2a
    |> xtime(a: x4r110n2a): x8r110n2a
    |> sread(idx: 1): imr110n2b
    |> xtime(a: imr110n2b): x2r110n2b
    |> xtime(a: x2r110n2b): x4r110n2b
    |> xtime(a: x4r110n2b): x8r110n2b
    |> sread(idx: 2): imr110n2c
    |> xtime(a: imr110n2c): x2r110n2c
    |> xtime(a: x2r110n2c): x4r110n2c
    |> xtime(a: x4r110n2c): x8r110n2c
    |> sread(idx: 3): imr110n2d
    |> xtime(a: imr110n2d): x2r110n2d
    |> xtime(a: x2r110n2d): x4r110n2d
    |> xtime(a: x4r110n2d): x8r110n2d
    |> idv(v: x8r110n2a ^ x4r110n2a ^ x2r110n2a ^ x8r110n2b ^ x2r110n2b ^ imr110n2b ^ x8r110n2c ^ x4r110n2c ^ imr110n2c ^ x8r110n2d ^ imr110n2d): yr110n20
    |> idv(v: x8r110n2a ^ imr110n2a ^ x8r110n2b ^ x4r110n2b ^ x2r110n2b ^ x8r110n2c ^ x2r110n2c ^ imr110n2c ^ x8r110n2d ^ x4r110n2d ^ imr110n2d): yr110n21
    |> idv(v: x8r110n2a ^ x4r110n2a ^ imr110n2a ^ x8r110n2b ^ imr110n2b ^ x8r110n2c ^ x4r110n2c ^ x2r110n2c ^ x8r110n2d ^ x2r110n2d ^ imr110n2d): yr110n22
    |> idv(v: x8r110n2a ^ x2r110n2a ^ imr110n2a ^ x8r110n2b ^ x4r110n2b ^ imr110n2b ^ x8r110n2c ^ imr110n2c ^ x8r110n2d ^ x4r110n2d ^ x2r110n2d): yr110n23
    |> std/grid:stored { st[0].v: yr110n20, st[1].v: yr110n21, st[2].v: yr110n22, st[3].v: yr110n23 }
    |> sread(idx: 4): imr111n2a
    |> xtime(a: imr111n2a): x2r111n2a
    |> xtime(a: x2r111n2a): x4r111n2a
    |> xtime(a: x4r111n2a): x8r111n2a
    |> sread(idx: 5): imr111n2b
    |> xtime(a: imr111n2b): x2r111n2b
    |> xtime(a: x2r111n2b): x4r111n2b
    |> xtime(a: x4r111n2b): x8r111n2b
    |> sread(idx: 6): imr111n2c
    |> xtime(a: imr111n2c): x2r111n2c
    |> xtime(a: x2r111n2c): x4r111n2c
    |> xtime(a: x4r111n2c): x8r111n2c
    |> sread(idx: 7): imr111n2d
    |> xtime(a: imr111n2d): x2r111n2d
    |> xtime(a: x2r111n2d): x4r111n2d
    |> xtime(a: x4r111n2d): x8r111n2d
    |> idv(v: x8r111n2a ^ x4r111n2a ^ x2r111n2a ^ x8r111n2b ^ x2r111n2b ^ imr111n2b ^ x8r111n2c ^ x4r111n2c ^ imr111n2c ^ x8r111n2d ^ imr111n2d): yr111n20
    |> idv(v: x8r111n2a ^ imr111n2a ^ x8r111n2b ^ x4r111n2b ^ x2r111n2b ^ x8r111n2c ^ x2r111n2c ^ imr111n2c ^ x8r111n2d ^ x4r111n2d ^ imr111n2d): yr111n21
    |> idv(v: x8r111n2a ^ x4r111n2a ^ imr111n2a ^ x8r111n2b ^ imr111n2b ^ x8r111n2c ^ x4r111n2c ^ x2r111n2c ^ x8r111n2d ^ x2r111n2d ^ imr111n2d): yr111n22
    |> idv(v: x8r111n2a ^ x2r111n2a ^ imr111n2a ^ x8r111n2b ^ x4r111n2b ^ imr111n2b ^ x8r111n2c ^ imr111n2c ^ x8r111n2d ^ x4r111n2d ^ x2r111n2d): yr111n23
    |> std/grid:stored { st[4].v: yr111n20, st[5].v: yr111n21, st[6].v: yr111n22, st[7].v: yr111n23 }
    |> sread(idx: 8): imr112n2a
    |> xtime(a: imr112n2a): x2r112n2a
    |> xtime(a: x2r112n2a): x4r112n2a
    |> xtime(a: x4r112n2a): x8r112n2a
    |> sread(idx: 9): imr112n2b
    |> xtime(a: imr112n2b): x2r112n2b
    |> xtime(a: x2r112n2b): x4r112n2b
    |> xtime(a: x4r112n2b): x8r112n2b
    |> sread(idx: 10): imr112n2c
    |> xtime(a: imr112n2c): x2r112n2c
    |> xtime(a: x2r112n2c): x4r112n2c
    |> xtime(a: x4r112n2c): x8r112n2c
    |> sread(idx: 11): imr112n2d
    |> xtime(a: imr112n2d): x2r112n2d
    |> xtime(a: x2r112n2d): x4r112n2d
    |> xtime(a: x4r112n2d): x8r112n2d
    |> idv(v: x8r112n2a ^ x4r112n2a ^ x2r112n2a ^ x8r112n2b ^ x2r112n2b ^ imr112n2b ^ x8r112n2c ^ x4r112n2c ^ imr112n2c ^ x8r112n2d ^ imr112n2d): yr112n20
    |> idv(v: x8r112n2a ^ imr112n2a ^ x8r112n2b ^ x4r112n2b ^ x2r112n2b ^ x8r112n2c ^ x2r112n2c ^ imr112n2c ^ x8r112n2d ^ x4r112n2d ^ imr112n2d): yr112n21
    |> idv(v: x8r112n2a ^ x4r112n2a ^ imr112n2a ^ x8r112n2b ^ imr112n2b ^ x8r112n2c ^ x4r112n2c ^ x2r112n2c ^ x8r112n2d ^ x2r112n2d ^ imr112n2d): yr112n22
    |> idv(v: x8r112n2a ^ x2r112n2a ^ imr112n2a ^ x8r112n2b ^ x4r112n2b ^ imr112n2b ^ x8r112n2c ^ imr112n2c ^ x8r112n2d ^ x4r112n2d ^ x2r112n2d): yr112n23
    |> std/grid:stored { st[8].v: yr112n20, st[9].v: yr112n21, st[10].v: yr112n22, st[11].v: yr112n23 }
    |> sread(idx: 12): imr113n2a
    |> xtime(a: imr113n2a): x2r113n2a
    |> xtime(a: x2r113n2a): x4r113n2a
    |> xtime(a: x4r113n2a): x8r113n2a
    |> sread(idx: 13): imr113n2b
    |> xtime(a: imr113n2b): x2r113n2b
    |> xtime(a: x2r113n2b): x4r113n2b
    |> xtime(a: x4r113n2b): x8r113n2b
    |> sread(idx: 14): imr113n2c
    |> xtime(a: imr113n2c): x2r113n2c
    |> xtime(a: x2r113n2c): x4r113n2c
    |> xtime(a: x4r113n2c): x8r113n2c
    |> sread(idx: 15): imr113n2d
    |> xtime(a: imr113n2d): x2r113n2d
    |> xtime(a: x2r113n2d): x4r113n2d
    |> xtime(a: x4r113n2d): x8r113n2d
    |> idv(v: x8r113n2a ^ x4r113n2a ^ x2r113n2a ^ x8r113n2b ^ x2r113n2b ^ imr113n2b ^ x8r113n2c ^ x4r113n2c ^ imr113n2c ^ x8r113n2d ^ imr113n2d): yr113n20
    |> idv(v: x8r113n2a ^ imr113n2a ^ x8r113n2b ^ x4r113n2b ^ x2r113n2b ^ x8r113n2c ^ x2r113n2c ^ imr113n2c ^ x8r113n2d ^ x4r113n2d ^ imr113n2d): yr113n21
    |> idv(v: x8r113n2a ^ x4r113n2a ^ imr113n2a ^ x8r113n2b ^ imr113n2b ^ x8r113n2c ^ x4r113n2c ^ x2r113n2c ^ x8r113n2d ^ x2r113n2d ^ imr113n2d): yr113n22
    |> idv(v: x8r113n2a ^ x2r113n2a ^ imr113n2a ^ x8r113n2b ^ x4r113n2b ^ imr113n2b ^ x8r113n2c ^ imr113n2c ^ x8r113n2d ^ x4r113n2d ^ x2r113n2d): yr113n23
    |> std/grid:stored { st[12].v: yr113n20, st[13].v: yr113n21, st[14].v: yr113n22, st[15].v: yr113n23 }
    |> sread(idx: 13): ww2r1113
    |> sread(idx: 9): ww2r119
    |> sread(idx: 5): ww2r115
    |> sread(idx: 1): ww2r111
    |> sread(idx: 2): ww2r112
    |> sread(idx: 10): ww2r1110
    |> sread(idx: 6): ww2r116
    |> sread(idx: 14): ww2r1114
    |> sread(idx: 3): ww2r113
    |> sread(idx: 7): ww2r117
    |> sread(idx: 11): ww2r1111
    |> sread(idx: 15): ww2r1115
    |> std/grid:stored { st[1].v: ww2r1113, st[5].v: ww2r111, st[9].v: ww2r115, st[13].v: ww2r119, st[2].v: ww2r1110, st[6].v: ww2r1114, st[10].v: ww2r112, st[14].v: ww2r116, st[3].v: ww2r117, st[7].v: ww2r1111, st[11].v: ww2r1115, st[15].v: ww2r113 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs11n30
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs11n31
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs11n32
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs11n33
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs11n34
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs11n35
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs11n36
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs11n37
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs11n38
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs11n39
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs11n310
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs11n311
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs11n312
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs11n313
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs11n314
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs11n315
    |> std/grid:stored { st[0].v: isbs11n30 , st[1].v: isbs11n31 , st[2].v: isbs11n32 , st[3].v: isbs11n33 , st[4].v: isbs11n34 , st[5].v: isbs11n35 , st[6].v: isbs11n36 , st[7].v: isbs11n37 , st[8].v: isbs11n38 , st[9].v: isbs11n39 , st[10].v: isbs11n310 , st[11].v: isbs11n311 , st[12].v: isbs11n312 , st[13].v: isbs11n313 , st[14].v: isbs11n314 , st[15].v: isbs11n315 }
    |> sread(idx: 0): akr10a30
    |> sread(idx: 1): akr10a31
    |> sread(idx: 2): akr10a32
    |> sread(idx: 3): akr10a33
    |> sread(idx: 4): akr10a34
    |> sread(idx: 5): akr10a35
    |> sread(idx: 6): akr10a36
    |> sread(idx: 7): akr10a37
    |> sread(idx: 8): akr10a38
    |> sread(idx: 9): akr10a39
    |> sread(idx: 10): akr10a310
    |> sread(idx: 11): akr10a311
    |> sread(idx: 12): akr10a312
    |> sread(idx: 13): akr10a313
    |> sread(idx: 14): akr10a314
    |> sread(idx: 15): akr10a315
    |> std/grid:stored { st[0].v: akr10a30 ^ rk[160].v , st[1].v: akr10a31 ^ rk[161].v , st[2].v: akr10a32 ^ rk[162].v , st[3].v: akr10a33 ^ rk[163].v , st[4].v: akr10a34 ^ rk[164].v , st[5].v: akr10a35 ^ rk[165].v , st[6].v: akr10a36 ^ rk[166].v , st[7].v: akr10a37 ^ rk[167].v , st[8].v: akr10a38 ^ rk[168].v , st[9].v: akr10a39 ^ rk[169].v , st[10].v: akr10a310 ^ rk[170].v , st[11].v: akr10a311 ^ rk[171].v , st[12].v: akr10a312 ^ rk[172].v , st[13].v: akr10a313 ^ rk[173].v , st[14].v: akr10a314 ^ rk[174].v , st[15].v: akr10a315 ^ rk[175].v }
    |> sread(idx: 0): imr100n3a
    |> xtime(a: imr100n3a): x2r100n3a
    |> xtime(a: x2r100n3a): x4r100n3a
    |> xtime(a: x4r100n3a): x8r100n3a
    |> sread(idx: 1): imr100n3b
    |> xtime(a: imr100n3b): x2r100n3b
    |> xtime(a: x2r100n3b): x4r100n3b
    |> xtime(a: x4r100n3b): x8r100n3b
    |> sread(idx: 2): imr100n3c
    |> xtime(a: imr100n3c): x2r100n3c
    |> xtime(a: x2r100n3c): x4r100n3c
    |> xtime(a: x4r100n3c): x8r100n3c
    |> sread(idx: 3): imr100n3d
    |> xtime(a: imr100n3d): x2r100n3d
    |> xtime(a: x2r100n3d): x4r100n3d
    |> xtime(a: x4r100n3d): x8r100n3d
    |> idv(v: x8r100n3a ^ x4r100n3a ^ x2r100n3a ^ x8r100n3b ^ x2r100n3b ^ imr100n3b ^ x8r100n3c ^ x4r100n3c ^ imr100n3c ^ x8r100n3d ^ imr100n3d): yr100n30
    |> idv(v: x8r100n3a ^ imr100n3a ^ x8r100n3b ^ x4r100n3b ^ x2r100n3b ^ x8r100n3c ^ x2r100n3c ^ imr100n3c ^ x8r100n3d ^ x4r100n3d ^ imr100n3d): yr100n31
    |> idv(v: x8r100n3a ^ x4r100n3a ^ imr100n3a ^ x8r100n3b ^ imr100n3b ^ x8r100n3c ^ x4r100n3c ^ x2r100n3c ^ x8r100n3d ^ x2r100n3d ^ imr100n3d): yr100n32
    |> idv(v: x8r100n3a ^ x2r100n3a ^ imr100n3a ^ x8r100n3b ^ x4r100n3b ^ imr100n3b ^ x8r100n3c ^ imr100n3c ^ x8r100n3d ^ x4r100n3d ^ x2r100n3d): yr100n33
    |> std/grid:stored { st[0].v: yr100n30, st[1].v: yr100n31, st[2].v: yr100n32, st[3].v: yr100n33 }
    |> sread(idx: 4): imr101n3a
    |> xtime(a: imr101n3a): x2r101n3a
    |> xtime(a: x2r101n3a): x4r101n3a
    |> xtime(a: x4r101n3a): x8r101n3a
    |> sread(idx: 5): imr101n3b
    |> xtime(a: imr101n3b): x2r101n3b
    |> xtime(a: x2r101n3b): x4r101n3b
    |> xtime(a: x4r101n3b): x8r101n3b
    |> sread(idx: 6): imr101n3c
    |> xtime(a: imr101n3c): x2r101n3c
    |> xtime(a: x2r101n3c): x4r101n3c
    |> xtime(a: x4r101n3c): x8r101n3c
    |> sread(idx: 7): imr101n3d
    |> xtime(a: imr101n3d): x2r101n3d
    |> xtime(a: x2r101n3d): x4r101n3d
    |> xtime(a: x4r101n3d): x8r101n3d
    |> idv(v: x8r101n3a ^ x4r101n3a ^ x2r101n3a ^ x8r101n3b ^ x2r101n3b ^ imr101n3b ^ x8r101n3c ^ x4r101n3c ^ imr101n3c ^ x8r101n3d ^ imr101n3d): yr101n30
    |> idv(v: x8r101n3a ^ imr101n3a ^ x8r101n3b ^ x4r101n3b ^ x2r101n3b ^ x8r101n3c ^ x2r101n3c ^ imr101n3c ^ x8r101n3d ^ x4r101n3d ^ imr101n3d): yr101n31
    |> idv(v: x8r101n3a ^ x4r101n3a ^ imr101n3a ^ x8r101n3b ^ imr101n3b ^ x8r101n3c ^ x4r101n3c ^ x2r101n3c ^ x8r101n3d ^ x2r101n3d ^ imr101n3d): yr101n32
    |> idv(v: x8r101n3a ^ x2r101n3a ^ imr101n3a ^ x8r101n3b ^ x4r101n3b ^ imr101n3b ^ x8r101n3c ^ imr101n3c ^ x8r101n3d ^ x4r101n3d ^ x2r101n3d): yr101n33
    |> std/grid:stored { st[4].v: yr101n30, st[5].v: yr101n31, st[6].v: yr101n32, st[7].v: yr101n33 }
    |> sread(idx: 8): imr102n3a
    |> xtime(a: imr102n3a): x2r102n3a
    |> xtime(a: x2r102n3a): x4r102n3a
    |> xtime(a: x4r102n3a): x8r102n3a
    |> sread(idx: 9): imr102n3b
    |> xtime(a: imr102n3b): x2r102n3b
    |> xtime(a: x2r102n3b): x4r102n3b
    |> xtime(a: x4r102n3b): x8r102n3b
    |> sread(idx: 10): imr102n3c
    |> xtime(a: imr102n3c): x2r102n3c
    |> xtime(a: x2r102n3c): x4r102n3c
    |> xtime(a: x4r102n3c): x8r102n3c
    |> sread(idx: 11): imr102n3d
    |> xtime(a: imr102n3d): x2r102n3d
    |> xtime(a: x2r102n3d): x4r102n3d
    |> xtime(a: x4r102n3d): x8r102n3d
    |> idv(v: x8r102n3a ^ x4r102n3a ^ x2r102n3a ^ x8r102n3b ^ x2r102n3b ^ imr102n3b ^ x8r102n3c ^ x4r102n3c ^ imr102n3c ^ x8r102n3d ^ imr102n3d): yr102n30
    |> idv(v: x8r102n3a ^ imr102n3a ^ x8r102n3b ^ x4r102n3b ^ x2r102n3b ^ x8r102n3c ^ x2r102n3c ^ imr102n3c ^ x8r102n3d ^ x4r102n3d ^ imr102n3d): yr102n31
    |> idv(v: x8r102n3a ^ x4r102n3a ^ imr102n3a ^ x8r102n3b ^ imr102n3b ^ x8r102n3c ^ x4r102n3c ^ x2r102n3c ^ x8r102n3d ^ x2r102n3d ^ imr102n3d): yr102n32
    |> idv(v: x8r102n3a ^ x2r102n3a ^ imr102n3a ^ x8r102n3b ^ x4r102n3b ^ imr102n3b ^ x8r102n3c ^ imr102n3c ^ x8r102n3d ^ x4r102n3d ^ x2r102n3d): yr102n33
    |> std/grid:stored { st[8].v: yr102n30, st[9].v: yr102n31, st[10].v: yr102n32, st[11].v: yr102n33 }
    |> sread(idx: 12): imr103n3a
    |> xtime(a: imr103n3a): x2r103n3a
    |> xtime(a: x2r103n3a): x4r103n3a
    |> xtime(a: x4r103n3a): x8r103n3a
    |> sread(idx: 13): imr103n3b
    |> xtime(a: imr103n3b): x2r103n3b
    |> xtime(a: x2r103n3b): x4r103n3b
    |> xtime(a: x4r103n3b): x8r103n3b
    |> sread(idx: 14): imr103n3c
    |> xtime(a: imr103n3c): x2r103n3c
    |> xtime(a: x2r103n3c): x4r103n3c
    |> xtime(a: x4r103n3c): x8r103n3c
    |> sread(idx: 15): imr103n3d
    |> xtime(a: imr103n3d): x2r103n3d
    |> xtime(a: x2r103n3d): x4r103n3d
    |> xtime(a: x4r103n3d): x8r103n3d
    |> idv(v: x8r103n3a ^ x4r103n3a ^ x2r103n3a ^ x8r103n3b ^ x2r103n3b ^ imr103n3b ^ x8r103n3c ^ x4r103n3c ^ imr103n3c ^ x8r103n3d ^ imr103n3d): yr103n30
    |> idv(v: x8r103n3a ^ imr103n3a ^ x8r103n3b ^ x4r103n3b ^ x2r103n3b ^ x8r103n3c ^ x2r103n3c ^ imr103n3c ^ x8r103n3d ^ x4r103n3d ^ imr103n3d): yr103n31
    |> idv(v: x8r103n3a ^ x4r103n3a ^ imr103n3a ^ x8r103n3b ^ imr103n3b ^ x8r103n3c ^ x4r103n3c ^ x2r103n3c ^ x8r103n3d ^ x2r103n3d ^ imr103n3d): yr103n32
    |> idv(v: x8r103n3a ^ x2r103n3a ^ imr103n3a ^ x8r103n3b ^ x4r103n3b ^ imr103n3b ^ x8r103n3c ^ imr103n3c ^ x8r103n3d ^ x4r103n3d ^ x2r103n3d): yr103n33
    |> std/grid:stored { st[12].v: yr103n30, st[13].v: yr103n31, st[14].v: yr103n32, st[15].v: yr103n33 }
    |> sread(idx: 13): ww3r1013
    |> sread(idx: 9): ww3r109
    |> sread(idx: 5): ww3r105
    |> sread(idx: 1): ww3r101
    |> sread(idx: 2): ww3r102
    |> sread(idx: 10): ww3r1010
    |> sread(idx: 6): ww3r106
    |> sread(idx: 14): ww3r1014
    |> sread(idx: 3): ww3r103
    |> sread(idx: 7): ww3r107
    |> sread(idx: 11): ww3r1011
    |> sread(idx: 15): ww3r1015
    |> std/grid:stored { st[1].v: ww3r1013, st[5].v: ww3r101, st[9].v: ww3r105, st[13].v: ww3r109, st[2].v: ww3r1010, st[6].v: ww3r1014, st[10].v: ww3r102, st[14].v: ww3r106, st[3].v: ww3r107, st[7].v: ww3r1011, st[11].v: ww3r1015, st[15].v: ww3r103 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs10n40
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs10n41
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs10n42
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs10n43
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs10n44
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs10n45
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs10n46
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs10n47
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs10n48
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs10n49
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs10n410
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs10n411
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs10n412
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs10n413
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs10n414
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs10n415
    |> std/grid:stored { st[0].v: isbs10n40 , st[1].v: isbs10n41 , st[2].v: isbs10n42 , st[3].v: isbs10n43 , st[4].v: isbs10n44 , st[5].v: isbs10n45 , st[6].v: isbs10n46 , st[7].v: isbs10n47 , st[8].v: isbs10n48 , st[9].v: isbs10n49 , st[10].v: isbs10n410 , st[11].v: isbs10n411 , st[12].v: isbs10n412 , st[13].v: isbs10n413 , st[14].v: isbs10n414 , st[15].v: isbs10n415 }
    |> sread(idx: 0): akr9a40
    |> sread(idx: 1): akr9a41
    |> sread(idx: 2): akr9a42
    |> sread(idx: 3): akr9a43
    |> sread(idx: 4): akr9a44
    |> sread(idx: 5): akr9a45
    |> sread(idx: 6): akr9a46
    |> sread(idx: 7): akr9a47
    |> sread(idx: 8): akr9a48
    |> sread(idx: 9): akr9a49
    |> sread(idx: 10): akr9a410
    |> sread(idx: 11): akr9a411
    |> sread(idx: 12): akr9a412
    |> sread(idx: 13): akr9a413
    |> sread(idx: 14): akr9a414
    |> sread(idx: 15): akr9a415
    |> std/grid:stored { st[0].v: akr9a40 ^ rk[144].v , st[1].v: akr9a41 ^ rk[145].v , st[2].v: akr9a42 ^ rk[146].v , st[3].v: akr9a43 ^ rk[147].v , st[4].v: akr9a44 ^ rk[148].v , st[5].v: akr9a45 ^ rk[149].v , st[6].v: akr9a46 ^ rk[150].v , st[7].v: akr9a47 ^ rk[151].v , st[8].v: akr9a48 ^ rk[152].v , st[9].v: akr9a49 ^ rk[153].v , st[10].v: akr9a410 ^ rk[154].v , st[11].v: akr9a411 ^ rk[155].v , st[12].v: akr9a412 ^ rk[156].v , st[13].v: akr9a413 ^ rk[157].v , st[14].v: akr9a414 ^ rk[158].v , st[15].v: akr9a415 ^ rk[159].v }
    |> sread(idx: 0): imr90n4a
    |> xtime(a: imr90n4a): x2r90n4a
    |> xtime(a: x2r90n4a): x4r90n4a
    |> xtime(a: x4r90n4a): x8r90n4a
    |> sread(idx: 1): imr90n4b
    |> xtime(a: imr90n4b): x2r90n4b
    |> xtime(a: x2r90n4b): x4r90n4b
    |> xtime(a: x4r90n4b): x8r90n4b
    |> sread(idx: 2): imr90n4c
    |> xtime(a: imr90n4c): x2r90n4c
    |> xtime(a: x2r90n4c): x4r90n4c
    |> xtime(a: x4r90n4c): x8r90n4c
    |> sread(idx: 3): imr90n4d
    |> xtime(a: imr90n4d): x2r90n4d
    |> xtime(a: x2r90n4d): x4r90n4d
    |> xtime(a: x4r90n4d): x8r90n4d
    |> idv(v: x8r90n4a ^ x4r90n4a ^ x2r90n4a ^ x8r90n4b ^ x2r90n4b ^ imr90n4b ^ x8r90n4c ^ x4r90n4c ^ imr90n4c ^ x8r90n4d ^ imr90n4d): yr90n40
    |> idv(v: x8r90n4a ^ imr90n4a ^ x8r90n4b ^ x4r90n4b ^ x2r90n4b ^ x8r90n4c ^ x2r90n4c ^ imr90n4c ^ x8r90n4d ^ x4r90n4d ^ imr90n4d): yr90n41
    |> idv(v: x8r90n4a ^ x4r90n4a ^ imr90n4a ^ x8r90n4b ^ imr90n4b ^ x8r90n4c ^ x4r90n4c ^ x2r90n4c ^ x8r90n4d ^ x2r90n4d ^ imr90n4d): yr90n42
    |> idv(v: x8r90n4a ^ x2r90n4a ^ imr90n4a ^ x8r90n4b ^ x4r90n4b ^ imr90n4b ^ x8r90n4c ^ imr90n4c ^ x8r90n4d ^ x4r90n4d ^ x2r90n4d): yr90n43
    |> std/grid:stored { st[0].v: yr90n40, st[1].v: yr90n41, st[2].v: yr90n42, st[3].v: yr90n43 }
    |> sread(idx: 4): imr91n4a
    |> xtime(a: imr91n4a): x2r91n4a
    |> xtime(a: x2r91n4a): x4r91n4a
    |> xtime(a: x4r91n4a): x8r91n4a
    |> sread(idx: 5): imr91n4b
    |> xtime(a: imr91n4b): x2r91n4b
    |> xtime(a: x2r91n4b): x4r91n4b
    |> xtime(a: x4r91n4b): x8r91n4b
    |> sread(idx: 6): imr91n4c
    |> xtime(a: imr91n4c): x2r91n4c
    |> xtime(a: x2r91n4c): x4r91n4c
    |> xtime(a: x4r91n4c): x8r91n4c
    |> sread(idx: 7): imr91n4d
    |> xtime(a: imr91n4d): x2r91n4d
    |> xtime(a: x2r91n4d): x4r91n4d
    |> xtime(a: x4r91n4d): x8r91n4d
    |> idv(v: x8r91n4a ^ x4r91n4a ^ x2r91n4a ^ x8r91n4b ^ x2r91n4b ^ imr91n4b ^ x8r91n4c ^ x4r91n4c ^ imr91n4c ^ x8r91n4d ^ imr91n4d): yr91n40
    |> idv(v: x8r91n4a ^ imr91n4a ^ x8r91n4b ^ x4r91n4b ^ x2r91n4b ^ x8r91n4c ^ x2r91n4c ^ imr91n4c ^ x8r91n4d ^ x4r91n4d ^ imr91n4d): yr91n41
    |> idv(v: x8r91n4a ^ x4r91n4a ^ imr91n4a ^ x8r91n4b ^ imr91n4b ^ x8r91n4c ^ x4r91n4c ^ x2r91n4c ^ x8r91n4d ^ x2r91n4d ^ imr91n4d): yr91n42
    |> idv(v: x8r91n4a ^ x2r91n4a ^ imr91n4a ^ x8r91n4b ^ x4r91n4b ^ imr91n4b ^ x8r91n4c ^ imr91n4c ^ x8r91n4d ^ x4r91n4d ^ x2r91n4d): yr91n43
    |> std/grid:stored { st[4].v: yr91n40, st[5].v: yr91n41, st[6].v: yr91n42, st[7].v: yr91n43 }
    |> sread(idx: 8): imr92n4a
    |> xtime(a: imr92n4a): x2r92n4a
    |> xtime(a: x2r92n4a): x4r92n4a
    |> xtime(a: x4r92n4a): x8r92n4a
    |> sread(idx: 9): imr92n4b
    |> xtime(a: imr92n4b): x2r92n4b
    |> xtime(a: x2r92n4b): x4r92n4b
    |> xtime(a: x4r92n4b): x8r92n4b
    |> sread(idx: 10): imr92n4c
    |> xtime(a: imr92n4c): x2r92n4c
    |> xtime(a: x2r92n4c): x4r92n4c
    |> xtime(a: x4r92n4c): x8r92n4c
    |> sread(idx: 11): imr92n4d
    |> xtime(a: imr92n4d): x2r92n4d
    |> xtime(a: x2r92n4d): x4r92n4d
    |> xtime(a: x4r92n4d): x8r92n4d
    |> idv(v: x8r92n4a ^ x4r92n4a ^ x2r92n4a ^ x8r92n4b ^ x2r92n4b ^ imr92n4b ^ x8r92n4c ^ x4r92n4c ^ imr92n4c ^ x8r92n4d ^ imr92n4d): yr92n40
    |> idv(v: x8r92n4a ^ imr92n4a ^ x8r92n4b ^ x4r92n4b ^ x2r92n4b ^ x8r92n4c ^ x2r92n4c ^ imr92n4c ^ x8r92n4d ^ x4r92n4d ^ imr92n4d): yr92n41
    |> idv(v: x8r92n4a ^ x4r92n4a ^ imr92n4a ^ x8r92n4b ^ imr92n4b ^ x8r92n4c ^ x4r92n4c ^ x2r92n4c ^ x8r92n4d ^ x2r92n4d ^ imr92n4d): yr92n42
    |> idv(v: x8r92n4a ^ x2r92n4a ^ imr92n4a ^ x8r92n4b ^ x4r92n4b ^ imr92n4b ^ x8r92n4c ^ imr92n4c ^ x8r92n4d ^ x4r92n4d ^ x2r92n4d): yr92n43
    |> std/grid:stored { st[8].v: yr92n40, st[9].v: yr92n41, st[10].v: yr92n42, st[11].v: yr92n43 }
    |> sread(idx: 12): imr93n4a
    |> xtime(a: imr93n4a): x2r93n4a
    |> xtime(a: x2r93n4a): x4r93n4a
    |> xtime(a: x4r93n4a): x8r93n4a
    |> sread(idx: 13): imr93n4b
    |> xtime(a: imr93n4b): x2r93n4b
    |> xtime(a: x2r93n4b): x4r93n4b
    |> xtime(a: x4r93n4b): x8r93n4b
    |> sread(idx: 14): imr93n4c
    |> xtime(a: imr93n4c): x2r93n4c
    |> xtime(a: x2r93n4c): x4r93n4c
    |> xtime(a: x4r93n4c): x8r93n4c
    |> sread(idx: 15): imr93n4d
    |> xtime(a: imr93n4d): x2r93n4d
    |> xtime(a: x2r93n4d): x4r93n4d
    |> xtime(a: x4r93n4d): x8r93n4d
    |> idv(v: x8r93n4a ^ x4r93n4a ^ x2r93n4a ^ x8r93n4b ^ x2r93n4b ^ imr93n4b ^ x8r93n4c ^ x4r93n4c ^ imr93n4c ^ x8r93n4d ^ imr93n4d): yr93n40
    |> idv(v: x8r93n4a ^ imr93n4a ^ x8r93n4b ^ x4r93n4b ^ x2r93n4b ^ x8r93n4c ^ x2r93n4c ^ imr93n4c ^ x8r93n4d ^ x4r93n4d ^ imr93n4d): yr93n41
    |> idv(v: x8r93n4a ^ x4r93n4a ^ imr93n4a ^ x8r93n4b ^ imr93n4b ^ x8r93n4c ^ x4r93n4c ^ x2r93n4c ^ x8r93n4d ^ x2r93n4d ^ imr93n4d): yr93n42
    |> idv(v: x8r93n4a ^ x2r93n4a ^ imr93n4a ^ x8r93n4b ^ x4r93n4b ^ imr93n4b ^ x8r93n4c ^ imr93n4c ^ x8r93n4d ^ x4r93n4d ^ x2r93n4d): yr93n43
    |> std/grid:stored { st[12].v: yr93n40, st[13].v: yr93n41, st[14].v: yr93n42, st[15].v: yr93n43 }
    |> sread(idx: 13): ww4r913
    |> sread(idx: 9): ww4r99
    |> sread(idx: 5): ww4r95
    |> sread(idx: 1): ww4r91
    |> sread(idx: 2): ww4r92
    |> sread(idx: 10): ww4r910
    |> sread(idx: 6): ww4r96
    |> sread(idx: 14): ww4r914
    |> sread(idx: 3): ww4r93
    |> sread(idx: 7): ww4r97
    |> sread(idx: 11): ww4r911
    |> sread(idx: 15): ww4r915
    |> std/grid:stored { st[1].v: ww4r913, st[5].v: ww4r91, st[9].v: ww4r95, st[13].v: ww4r99, st[2].v: ww4r910, st[6].v: ww4r914, st[10].v: ww4r92, st[14].v: ww4r96, st[3].v: ww4r97, st[7].v: ww4r911, st[11].v: ww4r915, st[15].v: ww4r93 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs9n50
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs9n51
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs9n52
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs9n53
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs9n54
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs9n55
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs9n56
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs9n57
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs9n58
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs9n59
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs9n510
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs9n511
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs9n512
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs9n513
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs9n514
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs9n515
    |> std/grid:stored { st[0].v: isbs9n50 , st[1].v: isbs9n51 , st[2].v: isbs9n52 , st[3].v: isbs9n53 , st[4].v: isbs9n54 , st[5].v: isbs9n55 , st[6].v: isbs9n56 , st[7].v: isbs9n57 , st[8].v: isbs9n58 , st[9].v: isbs9n59 , st[10].v: isbs9n510 , st[11].v: isbs9n511 , st[12].v: isbs9n512 , st[13].v: isbs9n513 , st[14].v: isbs9n514 , st[15].v: isbs9n515 }
    |> sread(idx: 0): akr8a50
    |> sread(idx: 1): akr8a51
    |> sread(idx: 2): akr8a52
    |> sread(idx: 3): akr8a53
    |> sread(idx: 4): akr8a54
    |> sread(idx: 5): akr8a55
    |> sread(idx: 6): akr8a56
    |> sread(idx: 7): akr8a57
    |> sread(idx: 8): akr8a58
    |> sread(idx: 9): akr8a59
    |> sread(idx: 10): akr8a510
    |> sread(idx: 11): akr8a511
    |> sread(idx: 12): akr8a512
    |> sread(idx: 13): akr8a513
    |> sread(idx: 14): akr8a514
    |> sread(idx: 15): akr8a515
    |> std/grid:stored { st[0].v: akr8a50 ^ rk[128].v , st[1].v: akr8a51 ^ rk[129].v , st[2].v: akr8a52 ^ rk[130].v , st[3].v: akr8a53 ^ rk[131].v , st[4].v: akr8a54 ^ rk[132].v , st[5].v: akr8a55 ^ rk[133].v , st[6].v: akr8a56 ^ rk[134].v , st[7].v: akr8a57 ^ rk[135].v , st[8].v: akr8a58 ^ rk[136].v , st[9].v: akr8a59 ^ rk[137].v , st[10].v: akr8a510 ^ rk[138].v , st[11].v: akr8a511 ^ rk[139].v , st[12].v: akr8a512 ^ rk[140].v , st[13].v: akr8a513 ^ rk[141].v , st[14].v: akr8a514 ^ rk[142].v , st[15].v: akr8a515 ^ rk[143].v }
    |> sread(idx: 0): imr80n5a
    |> xtime(a: imr80n5a): x2r80n5a
    |> xtime(a: x2r80n5a): x4r80n5a
    |> xtime(a: x4r80n5a): x8r80n5a
    |> sread(idx: 1): imr80n5b
    |> xtime(a: imr80n5b): x2r80n5b
    |> xtime(a: x2r80n5b): x4r80n5b
    |> xtime(a: x4r80n5b): x8r80n5b
    |> sread(idx: 2): imr80n5c
    |> xtime(a: imr80n5c): x2r80n5c
    |> xtime(a: x2r80n5c): x4r80n5c
    |> xtime(a: x4r80n5c): x8r80n5c
    |> sread(idx: 3): imr80n5d
    |> xtime(a: imr80n5d): x2r80n5d
    |> xtime(a: x2r80n5d): x4r80n5d
    |> xtime(a: x4r80n5d): x8r80n5d
    |> idv(v: x8r80n5a ^ x4r80n5a ^ x2r80n5a ^ x8r80n5b ^ x2r80n5b ^ imr80n5b ^ x8r80n5c ^ x4r80n5c ^ imr80n5c ^ x8r80n5d ^ imr80n5d): yr80n50
    |> idv(v: x8r80n5a ^ imr80n5a ^ x8r80n5b ^ x4r80n5b ^ x2r80n5b ^ x8r80n5c ^ x2r80n5c ^ imr80n5c ^ x8r80n5d ^ x4r80n5d ^ imr80n5d): yr80n51
    |> idv(v: x8r80n5a ^ x4r80n5a ^ imr80n5a ^ x8r80n5b ^ imr80n5b ^ x8r80n5c ^ x4r80n5c ^ x2r80n5c ^ x8r80n5d ^ x2r80n5d ^ imr80n5d): yr80n52
    |> idv(v: x8r80n5a ^ x2r80n5a ^ imr80n5a ^ x8r80n5b ^ x4r80n5b ^ imr80n5b ^ x8r80n5c ^ imr80n5c ^ x8r80n5d ^ x4r80n5d ^ x2r80n5d): yr80n53
    |> std/grid:stored { st[0].v: yr80n50, st[1].v: yr80n51, st[2].v: yr80n52, st[3].v: yr80n53 }
    |> sread(idx: 4): imr81n5a
    |> xtime(a: imr81n5a): x2r81n5a
    |> xtime(a: x2r81n5a): x4r81n5a
    |> xtime(a: x4r81n5a): x8r81n5a
    |> sread(idx: 5): imr81n5b
    |> xtime(a: imr81n5b): x2r81n5b
    |> xtime(a: x2r81n5b): x4r81n5b
    |> xtime(a: x4r81n5b): x8r81n5b
    |> sread(idx: 6): imr81n5c
    |> xtime(a: imr81n5c): x2r81n5c
    |> xtime(a: x2r81n5c): x4r81n5c
    |> xtime(a: x4r81n5c): x8r81n5c
    |> sread(idx: 7): imr81n5d
    |> xtime(a: imr81n5d): x2r81n5d
    |> xtime(a: x2r81n5d): x4r81n5d
    |> xtime(a: x4r81n5d): x8r81n5d
    |> idv(v: x8r81n5a ^ x4r81n5a ^ x2r81n5a ^ x8r81n5b ^ x2r81n5b ^ imr81n5b ^ x8r81n5c ^ x4r81n5c ^ imr81n5c ^ x8r81n5d ^ imr81n5d): yr81n50
    |> idv(v: x8r81n5a ^ imr81n5a ^ x8r81n5b ^ x4r81n5b ^ x2r81n5b ^ x8r81n5c ^ x2r81n5c ^ imr81n5c ^ x8r81n5d ^ x4r81n5d ^ imr81n5d): yr81n51
    |> idv(v: x8r81n5a ^ x4r81n5a ^ imr81n5a ^ x8r81n5b ^ imr81n5b ^ x8r81n5c ^ x4r81n5c ^ x2r81n5c ^ x8r81n5d ^ x2r81n5d ^ imr81n5d): yr81n52
    |> idv(v: x8r81n5a ^ x2r81n5a ^ imr81n5a ^ x8r81n5b ^ x4r81n5b ^ imr81n5b ^ x8r81n5c ^ imr81n5c ^ x8r81n5d ^ x4r81n5d ^ x2r81n5d): yr81n53
    |> std/grid:stored { st[4].v: yr81n50, st[5].v: yr81n51, st[6].v: yr81n52, st[7].v: yr81n53 }
    |> sread(idx: 8): imr82n5a
    |> xtime(a: imr82n5a): x2r82n5a
    |> xtime(a: x2r82n5a): x4r82n5a
    |> xtime(a: x4r82n5a): x8r82n5a
    |> sread(idx: 9): imr82n5b
    |> xtime(a: imr82n5b): x2r82n5b
    |> xtime(a: x2r82n5b): x4r82n5b
    |> xtime(a: x4r82n5b): x8r82n5b
    |> sread(idx: 10): imr82n5c
    |> xtime(a: imr82n5c): x2r82n5c
    |> xtime(a: x2r82n5c): x4r82n5c
    |> xtime(a: x4r82n5c): x8r82n5c
    |> sread(idx: 11): imr82n5d
    |> xtime(a: imr82n5d): x2r82n5d
    |> xtime(a: x2r82n5d): x4r82n5d
    |> xtime(a: x4r82n5d): x8r82n5d
    |> idv(v: x8r82n5a ^ x4r82n5a ^ x2r82n5a ^ x8r82n5b ^ x2r82n5b ^ imr82n5b ^ x8r82n5c ^ x4r82n5c ^ imr82n5c ^ x8r82n5d ^ imr82n5d): yr82n50
    |> idv(v: x8r82n5a ^ imr82n5a ^ x8r82n5b ^ x4r82n5b ^ x2r82n5b ^ x8r82n5c ^ x2r82n5c ^ imr82n5c ^ x8r82n5d ^ x4r82n5d ^ imr82n5d): yr82n51
    |> idv(v: x8r82n5a ^ x4r82n5a ^ imr82n5a ^ x8r82n5b ^ imr82n5b ^ x8r82n5c ^ x4r82n5c ^ x2r82n5c ^ x8r82n5d ^ x2r82n5d ^ imr82n5d): yr82n52
    |> idv(v: x8r82n5a ^ x2r82n5a ^ imr82n5a ^ x8r82n5b ^ x4r82n5b ^ imr82n5b ^ x8r82n5c ^ imr82n5c ^ x8r82n5d ^ x4r82n5d ^ x2r82n5d): yr82n53
    |> std/grid:stored { st[8].v: yr82n50, st[9].v: yr82n51, st[10].v: yr82n52, st[11].v: yr82n53 }
    |> sread(idx: 12): imr83n5a
    |> xtime(a: imr83n5a): x2r83n5a
    |> xtime(a: x2r83n5a): x4r83n5a
    |> xtime(a: x4r83n5a): x8r83n5a
    |> sread(idx: 13): imr83n5b
    |> xtime(a: imr83n5b): x2r83n5b
    |> xtime(a: x2r83n5b): x4r83n5b
    |> xtime(a: x4r83n5b): x8r83n5b
    |> sread(idx: 14): imr83n5c
    |> xtime(a: imr83n5c): x2r83n5c
    |> xtime(a: x2r83n5c): x4r83n5c
    |> xtime(a: x4r83n5c): x8r83n5c
    |> sread(idx: 15): imr83n5d
    |> xtime(a: imr83n5d): x2r83n5d
    |> xtime(a: x2r83n5d): x4r83n5d
    |> xtime(a: x4r83n5d): x8r83n5d
    |> idv(v: x8r83n5a ^ x4r83n5a ^ x2r83n5a ^ x8r83n5b ^ x2r83n5b ^ imr83n5b ^ x8r83n5c ^ x4r83n5c ^ imr83n5c ^ x8r83n5d ^ imr83n5d): yr83n50
    |> idv(v: x8r83n5a ^ imr83n5a ^ x8r83n5b ^ x4r83n5b ^ x2r83n5b ^ x8r83n5c ^ x2r83n5c ^ imr83n5c ^ x8r83n5d ^ x4r83n5d ^ imr83n5d): yr83n51
    |> idv(v: x8r83n5a ^ x4r83n5a ^ imr83n5a ^ x8r83n5b ^ imr83n5b ^ x8r83n5c ^ x4r83n5c ^ x2r83n5c ^ x8r83n5d ^ x2r83n5d ^ imr83n5d): yr83n52
    |> idv(v: x8r83n5a ^ x2r83n5a ^ imr83n5a ^ x8r83n5b ^ x4r83n5b ^ imr83n5b ^ x8r83n5c ^ imr83n5c ^ x8r83n5d ^ x4r83n5d ^ x2r83n5d): yr83n53
    |> std/grid:stored { st[12].v: yr83n50, st[13].v: yr83n51, st[14].v: yr83n52, st[15].v: yr83n53 }
    |> sread(idx: 13): ww5r813
    |> sread(idx: 9): ww5r89
    |> sread(idx: 5): ww5r85
    |> sread(idx: 1): ww5r81
    |> sread(idx: 2): ww5r82
    |> sread(idx: 10): ww5r810
    |> sread(idx: 6): ww5r86
    |> sread(idx: 14): ww5r814
    |> sread(idx: 3): ww5r83
    |> sread(idx: 7): ww5r87
    |> sread(idx: 11): ww5r811
    |> sread(idx: 15): ww5r815
    |> std/grid:stored { st[1].v: ww5r813, st[5].v: ww5r81, st[9].v: ww5r85, st[13].v: ww5r89, st[2].v: ww5r810, st[6].v: ww5r814, st[10].v: ww5r82, st[14].v: ww5r86, st[3].v: ww5r87, st[7].v: ww5r811, st[11].v: ww5r815, st[15].v: ww5r83 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs8n60
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs8n61
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs8n62
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs8n63
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs8n64
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs8n65
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs8n66
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs8n67
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs8n68
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs8n69
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs8n610
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs8n611
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs8n612
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs8n613
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs8n614
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs8n615
    |> std/grid:stored { st[0].v: isbs8n60 , st[1].v: isbs8n61 , st[2].v: isbs8n62 , st[3].v: isbs8n63 , st[4].v: isbs8n64 , st[5].v: isbs8n65 , st[6].v: isbs8n66 , st[7].v: isbs8n67 , st[8].v: isbs8n68 , st[9].v: isbs8n69 , st[10].v: isbs8n610 , st[11].v: isbs8n611 , st[12].v: isbs8n612 , st[13].v: isbs8n613 , st[14].v: isbs8n614 , st[15].v: isbs8n615 }
    |> sread(idx: 0): akr7a60
    |> sread(idx: 1): akr7a61
    |> sread(idx: 2): akr7a62
    |> sread(idx: 3): akr7a63
    |> sread(idx: 4): akr7a64
    |> sread(idx: 5): akr7a65
    |> sread(idx: 6): akr7a66
    |> sread(idx: 7): akr7a67
    |> sread(idx: 8): akr7a68
    |> sread(idx: 9): akr7a69
    |> sread(idx: 10): akr7a610
    |> sread(idx: 11): akr7a611
    |> sread(idx: 12): akr7a612
    |> sread(idx: 13): akr7a613
    |> sread(idx: 14): akr7a614
    |> sread(idx: 15): akr7a615
    |> std/grid:stored { st[0].v: akr7a60 ^ rk[112].v , st[1].v: akr7a61 ^ rk[113].v , st[2].v: akr7a62 ^ rk[114].v , st[3].v: akr7a63 ^ rk[115].v , st[4].v: akr7a64 ^ rk[116].v , st[5].v: akr7a65 ^ rk[117].v , st[6].v: akr7a66 ^ rk[118].v , st[7].v: akr7a67 ^ rk[119].v , st[8].v: akr7a68 ^ rk[120].v , st[9].v: akr7a69 ^ rk[121].v , st[10].v: akr7a610 ^ rk[122].v , st[11].v: akr7a611 ^ rk[123].v , st[12].v: akr7a612 ^ rk[124].v , st[13].v: akr7a613 ^ rk[125].v , st[14].v: akr7a614 ^ rk[126].v , st[15].v: akr7a615 ^ rk[127].v }
    |> sread(idx: 0): imr70n6a
    |> xtime(a: imr70n6a): x2r70n6a
    |> xtime(a: x2r70n6a): x4r70n6a
    |> xtime(a: x4r70n6a): x8r70n6a
    |> sread(idx: 1): imr70n6b
    |> xtime(a: imr70n6b): x2r70n6b
    |> xtime(a: x2r70n6b): x4r70n6b
    |> xtime(a: x4r70n6b): x8r70n6b
    |> sread(idx: 2): imr70n6c
    |> xtime(a: imr70n6c): x2r70n6c
    |> xtime(a: x2r70n6c): x4r70n6c
    |> xtime(a: x4r70n6c): x8r70n6c
    |> sread(idx: 3): imr70n6d
    |> xtime(a: imr70n6d): x2r70n6d
    |> xtime(a: x2r70n6d): x4r70n6d
    |> xtime(a: x4r70n6d): x8r70n6d
    |> idv(v: x8r70n6a ^ x4r70n6a ^ x2r70n6a ^ x8r70n6b ^ x2r70n6b ^ imr70n6b ^ x8r70n6c ^ x4r70n6c ^ imr70n6c ^ x8r70n6d ^ imr70n6d): yr70n60
    |> idv(v: x8r70n6a ^ imr70n6a ^ x8r70n6b ^ x4r70n6b ^ x2r70n6b ^ x8r70n6c ^ x2r70n6c ^ imr70n6c ^ x8r70n6d ^ x4r70n6d ^ imr70n6d): yr70n61
    |> idv(v: x8r70n6a ^ x4r70n6a ^ imr70n6a ^ x8r70n6b ^ imr70n6b ^ x8r70n6c ^ x4r70n6c ^ x2r70n6c ^ x8r70n6d ^ x2r70n6d ^ imr70n6d): yr70n62
    |> idv(v: x8r70n6a ^ x2r70n6a ^ imr70n6a ^ x8r70n6b ^ x4r70n6b ^ imr70n6b ^ x8r70n6c ^ imr70n6c ^ x8r70n6d ^ x4r70n6d ^ x2r70n6d): yr70n63
    |> std/grid:stored { st[0].v: yr70n60, st[1].v: yr70n61, st[2].v: yr70n62, st[3].v: yr70n63 }
    |> sread(idx: 4): imr71n6a
    |> xtime(a: imr71n6a): x2r71n6a
    |> xtime(a: x2r71n6a): x4r71n6a
    |> xtime(a: x4r71n6a): x8r71n6a
    |> sread(idx: 5): imr71n6b
    |> xtime(a: imr71n6b): x2r71n6b
    |> xtime(a: x2r71n6b): x4r71n6b
    |> xtime(a: x4r71n6b): x8r71n6b
    |> sread(idx: 6): imr71n6c
    |> xtime(a: imr71n6c): x2r71n6c
    |> xtime(a: x2r71n6c): x4r71n6c
    |> xtime(a: x4r71n6c): x8r71n6c
    |> sread(idx: 7): imr71n6d
    |> xtime(a: imr71n6d): x2r71n6d
    |> xtime(a: x2r71n6d): x4r71n6d
    |> xtime(a: x4r71n6d): x8r71n6d
    |> idv(v: x8r71n6a ^ x4r71n6a ^ x2r71n6a ^ x8r71n6b ^ x2r71n6b ^ imr71n6b ^ x8r71n6c ^ x4r71n6c ^ imr71n6c ^ x8r71n6d ^ imr71n6d): yr71n60
    |> idv(v: x8r71n6a ^ imr71n6a ^ x8r71n6b ^ x4r71n6b ^ x2r71n6b ^ x8r71n6c ^ x2r71n6c ^ imr71n6c ^ x8r71n6d ^ x4r71n6d ^ imr71n6d): yr71n61
    |> idv(v: x8r71n6a ^ x4r71n6a ^ imr71n6a ^ x8r71n6b ^ imr71n6b ^ x8r71n6c ^ x4r71n6c ^ x2r71n6c ^ x8r71n6d ^ x2r71n6d ^ imr71n6d): yr71n62
    |> idv(v: x8r71n6a ^ x2r71n6a ^ imr71n6a ^ x8r71n6b ^ x4r71n6b ^ imr71n6b ^ x8r71n6c ^ imr71n6c ^ x8r71n6d ^ x4r71n6d ^ x2r71n6d): yr71n63
    |> std/grid:stored { st[4].v: yr71n60, st[5].v: yr71n61, st[6].v: yr71n62, st[7].v: yr71n63 }
    |> sread(idx: 8): imr72n6a
    |> xtime(a: imr72n6a): x2r72n6a
    |> xtime(a: x2r72n6a): x4r72n6a
    |> xtime(a: x4r72n6a): x8r72n6a
    |> sread(idx: 9): imr72n6b
    |> xtime(a: imr72n6b): x2r72n6b
    |> xtime(a: x2r72n6b): x4r72n6b
    |> xtime(a: x4r72n6b): x8r72n6b
    |> sread(idx: 10): imr72n6c
    |> xtime(a: imr72n6c): x2r72n6c
    |> xtime(a: x2r72n6c): x4r72n6c
    |> xtime(a: x4r72n6c): x8r72n6c
    |> sread(idx: 11): imr72n6d
    |> xtime(a: imr72n6d): x2r72n6d
    |> xtime(a: x2r72n6d): x4r72n6d
    |> xtime(a: x4r72n6d): x8r72n6d
    |> idv(v: x8r72n6a ^ x4r72n6a ^ x2r72n6a ^ x8r72n6b ^ x2r72n6b ^ imr72n6b ^ x8r72n6c ^ x4r72n6c ^ imr72n6c ^ x8r72n6d ^ imr72n6d): yr72n60
    |> idv(v: x8r72n6a ^ imr72n6a ^ x8r72n6b ^ x4r72n6b ^ x2r72n6b ^ x8r72n6c ^ x2r72n6c ^ imr72n6c ^ x8r72n6d ^ x4r72n6d ^ imr72n6d): yr72n61
    |> idv(v: x8r72n6a ^ x4r72n6a ^ imr72n6a ^ x8r72n6b ^ imr72n6b ^ x8r72n6c ^ x4r72n6c ^ x2r72n6c ^ x8r72n6d ^ x2r72n6d ^ imr72n6d): yr72n62
    |> idv(v: x8r72n6a ^ x2r72n6a ^ imr72n6a ^ x8r72n6b ^ x4r72n6b ^ imr72n6b ^ x8r72n6c ^ imr72n6c ^ x8r72n6d ^ x4r72n6d ^ x2r72n6d): yr72n63
    |> std/grid:stored { st[8].v: yr72n60, st[9].v: yr72n61, st[10].v: yr72n62, st[11].v: yr72n63 }
    |> sread(idx: 12): imr73n6a
    |> xtime(a: imr73n6a): x2r73n6a
    |> xtime(a: x2r73n6a): x4r73n6a
    |> xtime(a: x4r73n6a): x8r73n6a
    |> sread(idx: 13): imr73n6b
    |> xtime(a: imr73n6b): x2r73n6b
    |> xtime(a: x2r73n6b): x4r73n6b
    |> xtime(a: x4r73n6b): x8r73n6b
    |> sread(idx: 14): imr73n6c
    |> xtime(a: imr73n6c): x2r73n6c
    |> xtime(a: x2r73n6c): x4r73n6c
    |> xtime(a: x4r73n6c): x8r73n6c
    |> sread(idx: 15): imr73n6d
    |> xtime(a: imr73n6d): x2r73n6d
    |> xtime(a: x2r73n6d): x4r73n6d
    |> xtime(a: x4r73n6d): x8r73n6d
    |> idv(v: x8r73n6a ^ x4r73n6a ^ x2r73n6a ^ x8r73n6b ^ x2r73n6b ^ imr73n6b ^ x8r73n6c ^ x4r73n6c ^ imr73n6c ^ x8r73n6d ^ imr73n6d): yr73n60
    |> idv(v: x8r73n6a ^ imr73n6a ^ x8r73n6b ^ x4r73n6b ^ x2r73n6b ^ x8r73n6c ^ x2r73n6c ^ imr73n6c ^ x8r73n6d ^ x4r73n6d ^ imr73n6d): yr73n61
    |> idv(v: x8r73n6a ^ x4r73n6a ^ imr73n6a ^ x8r73n6b ^ imr73n6b ^ x8r73n6c ^ x4r73n6c ^ x2r73n6c ^ x8r73n6d ^ x2r73n6d ^ imr73n6d): yr73n62
    |> idv(v: x8r73n6a ^ x2r73n6a ^ imr73n6a ^ x8r73n6b ^ x4r73n6b ^ imr73n6b ^ x8r73n6c ^ imr73n6c ^ x8r73n6d ^ x4r73n6d ^ x2r73n6d): yr73n63
    |> std/grid:stored { st[12].v: yr73n60, st[13].v: yr73n61, st[14].v: yr73n62, st[15].v: yr73n63 }
    |> sread(idx: 13): ww6r713
    |> sread(idx: 9): ww6r79
    |> sread(idx: 5): ww6r75
    |> sread(idx: 1): ww6r71
    |> sread(idx: 2): ww6r72
    |> sread(idx: 10): ww6r710
    |> sread(idx: 6): ww6r76
    |> sread(idx: 14): ww6r714
    |> sread(idx: 3): ww6r73
    |> sread(idx: 7): ww6r77
    |> sread(idx: 11): ww6r711
    |> sread(idx: 15): ww6r715
    |> std/grid:stored { st[1].v: ww6r713, st[5].v: ww6r71, st[9].v: ww6r75, st[13].v: ww6r79, st[2].v: ww6r710, st[6].v: ww6r714, st[10].v: ww6r72, st[14].v: ww6r76, st[3].v: ww6r77, st[7].v: ww6r711, st[11].v: ww6r715, st[15].v: ww6r73 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs7n70
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs7n71
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs7n72
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs7n73
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs7n74
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs7n75
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs7n76
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs7n77
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs7n78
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs7n79
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs7n710
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs7n711
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs7n712
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs7n713
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs7n714
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs7n715
    |> std/grid:stored { st[0].v: isbs7n70 , st[1].v: isbs7n71 , st[2].v: isbs7n72 , st[3].v: isbs7n73 , st[4].v: isbs7n74 , st[5].v: isbs7n75 , st[6].v: isbs7n76 , st[7].v: isbs7n77 , st[8].v: isbs7n78 , st[9].v: isbs7n79 , st[10].v: isbs7n710 , st[11].v: isbs7n711 , st[12].v: isbs7n712 , st[13].v: isbs7n713 , st[14].v: isbs7n714 , st[15].v: isbs7n715 }
    |> sread(idx: 0): akr6a70
    |> sread(idx: 1): akr6a71
    |> sread(idx: 2): akr6a72
    |> sread(idx: 3): akr6a73
    |> sread(idx: 4): akr6a74
    |> sread(idx: 5): akr6a75
    |> sread(idx: 6): akr6a76
    |> sread(idx: 7): akr6a77
    |> sread(idx: 8): akr6a78
    |> sread(idx: 9): akr6a79
    |> sread(idx: 10): akr6a710
    |> sread(idx: 11): akr6a711
    |> sread(idx: 12): akr6a712
    |> sread(idx: 13): akr6a713
    |> sread(idx: 14): akr6a714
    |> sread(idx: 15): akr6a715
    |> std/grid:stored { st[0].v: akr6a70 ^ rk[96].v , st[1].v: akr6a71 ^ rk[97].v , st[2].v: akr6a72 ^ rk[98].v , st[3].v: akr6a73 ^ rk[99].v , st[4].v: akr6a74 ^ rk[100].v , st[5].v: akr6a75 ^ rk[101].v , st[6].v: akr6a76 ^ rk[102].v , st[7].v: akr6a77 ^ rk[103].v , st[8].v: akr6a78 ^ rk[104].v , st[9].v: akr6a79 ^ rk[105].v , st[10].v: akr6a710 ^ rk[106].v , st[11].v: akr6a711 ^ rk[107].v , st[12].v: akr6a712 ^ rk[108].v , st[13].v: akr6a713 ^ rk[109].v , st[14].v: akr6a714 ^ rk[110].v , st[15].v: akr6a715 ^ rk[111].v }
    |> sread(idx: 0): imr60n7a
    |> xtime(a: imr60n7a): x2r60n7a
    |> xtime(a: x2r60n7a): x4r60n7a
    |> xtime(a: x4r60n7a): x8r60n7a
    |> sread(idx: 1): imr60n7b
    |> xtime(a: imr60n7b): x2r60n7b
    |> xtime(a: x2r60n7b): x4r60n7b
    |> xtime(a: x4r60n7b): x8r60n7b
    |> sread(idx: 2): imr60n7c
    |> xtime(a: imr60n7c): x2r60n7c
    |> xtime(a: x2r60n7c): x4r60n7c
    |> xtime(a: x4r60n7c): x8r60n7c
    |> sread(idx: 3): imr60n7d
    |> xtime(a: imr60n7d): x2r60n7d
    |> xtime(a: x2r60n7d): x4r60n7d
    |> xtime(a: x4r60n7d): x8r60n7d
    |> idv(v: x8r60n7a ^ x4r60n7a ^ x2r60n7a ^ x8r60n7b ^ x2r60n7b ^ imr60n7b ^ x8r60n7c ^ x4r60n7c ^ imr60n7c ^ x8r60n7d ^ imr60n7d): yr60n70
    |> idv(v: x8r60n7a ^ imr60n7a ^ x8r60n7b ^ x4r60n7b ^ x2r60n7b ^ x8r60n7c ^ x2r60n7c ^ imr60n7c ^ x8r60n7d ^ x4r60n7d ^ imr60n7d): yr60n71
    |> idv(v: x8r60n7a ^ x4r60n7a ^ imr60n7a ^ x8r60n7b ^ imr60n7b ^ x8r60n7c ^ x4r60n7c ^ x2r60n7c ^ x8r60n7d ^ x2r60n7d ^ imr60n7d): yr60n72
    |> idv(v: x8r60n7a ^ x2r60n7a ^ imr60n7a ^ x8r60n7b ^ x4r60n7b ^ imr60n7b ^ x8r60n7c ^ imr60n7c ^ x8r60n7d ^ x4r60n7d ^ x2r60n7d): yr60n73
    |> std/grid:stored { st[0].v: yr60n70, st[1].v: yr60n71, st[2].v: yr60n72, st[3].v: yr60n73 }
    |> sread(idx: 4): imr61n7a
    |> xtime(a: imr61n7a): x2r61n7a
    |> xtime(a: x2r61n7a): x4r61n7a
    |> xtime(a: x4r61n7a): x8r61n7a
    |> sread(idx: 5): imr61n7b
    |> xtime(a: imr61n7b): x2r61n7b
    |> xtime(a: x2r61n7b): x4r61n7b
    |> xtime(a: x4r61n7b): x8r61n7b
    |> sread(idx: 6): imr61n7c
    |> xtime(a: imr61n7c): x2r61n7c
    |> xtime(a: x2r61n7c): x4r61n7c
    |> xtime(a: x4r61n7c): x8r61n7c
    |> sread(idx: 7): imr61n7d
    |> xtime(a: imr61n7d): x2r61n7d
    |> xtime(a: x2r61n7d): x4r61n7d
    |> xtime(a: x4r61n7d): x8r61n7d
    |> idv(v: x8r61n7a ^ x4r61n7a ^ x2r61n7a ^ x8r61n7b ^ x2r61n7b ^ imr61n7b ^ x8r61n7c ^ x4r61n7c ^ imr61n7c ^ x8r61n7d ^ imr61n7d): yr61n70
    |> idv(v: x8r61n7a ^ imr61n7a ^ x8r61n7b ^ x4r61n7b ^ x2r61n7b ^ x8r61n7c ^ x2r61n7c ^ imr61n7c ^ x8r61n7d ^ x4r61n7d ^ imr61n7d): yr61n71
    |> idv(v: x8r61n7a ^ x4r61n7a ^ imr61n7a ^ x8r61n7b ^ imr61n7b ^ x8r61n7c ^ x4r61n7c ^ x2r61n7c ^ x8r61n7d ^ x2r61n7d ^ imr61n7d): yr61n72
    |> idv(v: x8r61n7a ^ x2r61n7a ^ imr61n7a ^ x8r61n7b ^ x4r61n7b ^ imr61n7b ^ x8r61n7c ^ imr61n7c ^ x8r61n7d ^ x4r61n7d ^ x2r61n7d): yr61n73
    |> std/grid:stored { st[4].v: yr61n70, st[5].v: yr61n71, st[6].v: yr61n72, st[7].v: yr61n73 }
    |> sread(idx: 8): imr62n7a
    |> xtime(a: imr62n7a): x2r62n7a
    |> xtime(a: x2r62n7a): x4r62n7a
    |> xtime(a: x4r62n7a): x8r62n7a
    |> sread(idx: 9): imr62n7b
    |> xtime(a: imr62n7b): x2r62n7b
    |> xtime(a: x2r62n7b): x4r62n7b
    |> xtime(a: x4r62n7b): x8r62n7b
    |> sread(idx: 10): imr62n7c
    |> xtime(a: imr62n7c): x2r62n7c
    |> xtime(a: x2r62n7c): x4r62n7c
    |> xtime(a: x4r62n7c): x8r62n7c
    |> sread(idx: 11): imr62n7d
    |> xtime(a: imr62n7d): x2r62n7d
    |> xtime(a: x2r62n7d): x4r62n7d
    |> xtime(a: x4r62n7d): x8r62n7d
    |> idv(v: x8r62n7a ^ x4r62n7a ^ x2r62n7a ^ x8r62n7b ^ x2r62n7b ^ imr62n7b ^ x8r62n7c ^ x4r62n7c ^ imr62n7c ^ x8r62n7d ^ imr62n7d): yr62n70
    |> idv(v: x8r62n7a ^ imr62n7a ^ x8r62n7b ^ x4r62n7b ^ x2r62n7b ^ x8r62n7c ^ x2r62n7c ^ imr62n7c ^ x8r62n7d ^ x4r62n7d ^ imr62n7d): yr62n71
    |> idv(v: x8r62n7a ^ x4r62n7a ^ imr62n7a ^ x8r62n7b ^ imr62n7b ^ x8r62n7c ^ x4r62n7c ^ x2r62n7c ^ x8r62n7d ^ x2r62n7d ^ imr62n7d): yr62n72
    |> idv(v: x8r62n7a ^ x2r62n7a ^ imr62n7a ^ x8r62n7b ^ x4r62n7b ^ imr62n7b ^ x8r62n7c ^ imr62n7c ^ x8r62n7d ^ x4r62n7d ^ x2r62n7d): yr62n73
    |> std/grid:stored { st[8].v: yr62n70, st[9].v: yr62n71, st[10].v: yr62n72, st[11].v: yr62n73 }
    |> sread(idx: 12): imr63n7a
    |> xtime(a: imr63n7a): x2r63n7a
    |> xtime(a: x2r63n7a): x4r63n7a
    |> xtime(a: x4r63n7a): x8r63n7a
    |> sread(idx: 13): imr63n7b
    |> xtime(a: imr63n7b): x2r63n7b
    |> xtime(a: x2r63n7b): x4r63n7b
    |> xtime(a: x4r63n7b): x8r63n7b
    |> sread(idx: 14): imr63n7c
    |> xtime(a: imr63n7c): x2r63n7c
    |> xtime(a: x2r63n7c): x4r63n7c
    |> xtime(a: x4r63n7c): x8r63n7c
    |> sread(idx: 15): imr63n7d
    |> xtime(a: imr63n7d): x2r63n7d
    |> xtime(a: x2r63n7d): x4r63n7d
    |> xtime(a: x4r63n7d): x8r63n7d
    |> idv(v: x8r63n7a ^ x4r63n7a ^ x2r63n7a ^ x8r63n7b ^ x2r63n7b ^ imr63n7b ^ x8r63n7c ^ x4r63n7c ^ imr63n7c ^ x8r63n7d ^ imr63n7d): yr63n70
    |> idv(v: x8r63n7a ^ imr63n7a ^ x8r63n7b ^ x4r63n7b ^ x2r63n7b ^ x8r63n7c ^ x2r63n7c ^ imr63n7c ^ x8r63n7d ^ x4r63n7d ^ imr63n7d): yr63n71
    |> idv(v: x8r63n7a ^ x4r63n7a ^ imr63n7a ^ x8r63n7b ^ imr63n7b ^ x8r63n7c ^ x4r63n7c ^ x2r63n7c ^ x8r63n7d ^ x2r63n7d ^ imr63n7d): yr63n72
    |> idv(v: x8r63n7a ^ x2r63n7a ^ imr63n7a ^ x8r63n7b ^ x4r63n7b ^ imr63n7b ^ x8r63n7c ^ imr63n7c ^ x8r63n7d ^ x4r63n7d ^ x2r63n7d): yr63n73
    |> std/grid:stored { st[12].v: yr63n70, st[13].v: yr63n71, st[14].v: yr63n72, st[15].v: yr63n73 }
    |> sread(idx: 13): ww7r613
    |> sread(idx: 9): ww7r69
    |> sread(idx: 5): ww7r65
    |> sread(idx: 1): ww7r61
    |> sread(idx: 2): ww7r62
    |> sread(idx: 10): ww7r610
    |> sread(idx: 6): ww7r66
    |> sread(idx: 14): ww7r614
    |> sread(idx: 3): ww7r63
    |> sread(idx: 7): ww7r67
    |> sread(idx: 11): ww7r611
    |> sread(idx: 15): ww7r615
    |> std/grid:stored { st[1].v: ww7r613, st[5].v: ww7r61, st[9].v: ww7r65, st[13].v: ww7r69, st[2].v: ww7r610, st[6].v: ww7r614, st[10].v: ww7r62, st[14].v: ww7r66, st[3].v: ww7r67, st[7].v: ww7r611, st[11].v: ww7r615, st[15].v: ww7r63 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs6n80
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs6n81
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs6n82
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs6n83
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs6n84
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs6n85
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs6n86
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs6n87
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs6n88
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs6n89
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs6n810
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs6n811
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs6n812
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs6n813
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs6n814
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs6n815
    |> std/grid:stored { st[0].v: isbs6n80 , st[1].v: isbs6n81 , st[2].v: isbs6n82 , st[3].v: isbs6n83 , st[4].v: isbs6n84 , st[5].v: isbs6n85 , st[6].v: isbs6n86 , st[7].v: isbs6n87 , st[8].v: isbs6n88 , st[9].v: isbs6n89 , st[10].v: isbs6n810 , st[11].v: isbs6n811 , st[12].v: isbs6n812 , st[13].v: isbs6n813 , st[14].v: isbs6n814 , st[15].v: isbs6n815 }
    |> sread(idx: 0): akr5a80
    |> sread(idx: 1): akr5a81
    |> sread(idx: 2): akr5a82
    |> sread(idx: 3): akr5a83
    |> sread(idx: 4): akr5a84
    |> sread(idx: 5): akr5a85
    |> sread(idx: 6): akr5a86
    |> sread(idx: 7): akr5a87
    |> sread(idx: 8): akr5a88
    |> sread(idx: 9): akr5a89
    |> sread(idx: 10): akr5a810
    |> sread(idx: 11): akr5a811
    |> sread(idx: 12): akr5a812
    |> sread(idx: 13): akr5a813
    |> sread(idx: 14): akr5a814
    |> sread(idx: 15): akr5a815
    |> std/grid:stored { st[0].v: akr5a80 ^ rk[80].v , st[1].v: akr5a81 ^ rk[81].v , st[2].v: akr5a82 ^ rk[82].v , st[3].v: akr5a83 ^ rk[83].v , st[4].v: akr5a84 ^ rk[84].v , st[5].v: akr5a85 ^ rk[85].v , st[6].v: akr5a86 ^ rk[86].v , st[7].v: akr5a87 ^ rk[87].v , st[8].v: akr5a88 ^ rk[88].v , st[9].v: akr5a89 ^ rk[89].v , st[10].v: akr5a810 ^ rk[90].v , st[11].v: akr5a811 ^ rk[91].v , st[12].v: akr5a812 ^ rk[92].v , st[13].v: akr5a813 ^ rk[93].v , st[14].v: akr5a814 ^ rk[94].v , st[15].v: akr5a815 ^ rk[95].v }
    |> sread(idx: 0): imr50n8a
    |> xtime(a: imr50n8a): x2r50n8a
    |> xtime(a: x2r50n8a): x4r50n8a
    |> xtime(a: x4r50n8a): x8r50n8a
    |> sread(idx: 1): imr50n8b
    |> xtime(a: imr50n8b): x2r50n8b
    |> xtime(a: x2r50n8b): x4r50n8b
    |> xtime(a: x4r50n8b): x8r50n8b
    |> sread(idx: 2): imr50n8c
    |> xtime(a: imr50n8c): x2r50n8c
    |> xtime(a: x2r50n8c): x4r50n8c
    |> xtime(a: x4r50n8c): x8r50n8c
    |> sread(idx: 3): imr50n8d
    |> xtime(a: imr50n8d): x2r50n8d
    |> xtime(a: x2r50n8d): x4r50n8d
    |> xtime(a: x4r50n8d): x8r50n8d
    |> idv(v: x8r50n8a ^ x4r50n8a ^ x2r50n8a ^ x8r50n8b ^ x2r50n8b ^ imr50n8b ^ x8r50n8c ^ x4r50n8c ^ imr50n8c ^ x8r50n8d ^ imr50n8d): yr50n80
    |> idv(v: x8r50n8a ^ imr50n8a ^ x8r50n8b ^ x4r50n8b ^ x2r50n8b ^ x8r50n8c ^ x2r50n8c ^ imr50n8c ^ x8r50n8d ^ x4r50n8d ^ imr50n8d): yr50n81
    |> idv(v: x8r50n8a ^ x4r50n8a ^ imr50n8a ^ x8r50n8b ^ imr50n8b ^ x8r50n8c ^ x4r50n8c ^ x2r50n8c ^ x8r50n8d ^ x2r50n8d ^ imr50n8d): yr50n82
    |> idv(v: x8r50n8a ^ x2r50n8a ^ imr50n8a ^ x8r50n8b ^ x4r50n8b ^ imr50n8b ^ x8r50n8c ^ imr50n8c ^ x8r50n8d ^ x4r50n8d ^ x2r50n8d): yr50n83
    |> std/grid:stored { st[0].v: yr50n80, st[1].v: yr50n81, st[2].v: yr50n82, st[3].v: yr50n83 }
    |> sread(idx: 4): imr51n8a
    |> xtime(a: imr51n8a): x2r51n8a
    |> xtime(a: x2r51n8a): x4r51n8a
    |> xtime(a: x4r51n8a): x8r51n8a
    |> sread(idx: 5): imr51n8b
    |> xtime(a: imr51n8b): x2r51n8b
    |> xtime(a: x2r51n8b): x4r51n8b
    |> xtime(a: x4r51n8b): x8r51n8b
    |> sread(idx: 6): imr51n8c
    |> xtime(a: imr51n8c): x2r51n8c
    |> xtime(a: x2r51n8c): x4r51n8c
    |> xtime(a: x4r51n8c): x8r51n8c
    |> sread(idx: 7): imr51n8d
    |> xtime(a: imr51n8d): x2r51n8d
    |> xtime(a: x2r51n8d): x4r51n8d
    |> xtime(a: x4r51n8d): x8r51n8d
    |> idv(v: x8r51n8a ^ x4r51n8a ^ x2r51n8a ^ x8r51n8b ^ x2r51n8b ^ imr51n8b ^ x8r51n8c ^ x4r51n8c ^ imr51n8c ^ x8r51n8d ^ imr51n8d): yr51n80
    |> idv(v: x8r51n8a ^ imr51n8a ^ x8r51n8b ^ x4r51n8b ^ x2r51n8b ^ x8r51n8c ^ x2r51n8c ^ imr51n8c ^ x8r51n8d ^ x4r51n8d ^ imr51n8d): yr51n81
    |> idv(v: x8r51n8a ^ x4r51n8a ^ imr51n8a ^ x8r51n8b ^ imr51n8b ^ x8r51n8c ^ x4r51n8c ^ x2r51n8c ^ x8r51n8d ^ x2r51n8d ^ imr51n8d): yr51n82
    |> idv(v: x8r51n8a ^ x2r51n8a ^ imr51n8a ^ x8r51n8b ^ x4r51n8b ^ imr51n8b ^ x8r51n8c ^ imr51n8c ^ x8r51n8d ^ x4r51n8d ^ x2r51n8d): yr51n83
    |> std/grid:stored { st[4].v: yr51n80, st[5].v: yr51n81, st[6].v: yr51n82, st[7].v: yr51n83 }
    |> sread(idx: 8): imr52n8a
    |> xtime(a: imr52n8a): x2r52n8a
    |> xtime(a: x2r52n8a): x4r52n8a
    |> xtime(a: x4r52n8a): x8r52n8a
    |> sread(idx: 9): imr52n8b
    |> xtime(a: imr52n8b): x2r52n8b
    |> xtime(a: x2r52n8b): x4r52n8b
    |> xtime(a: x4r52n8b): x8r52n8b
    |> sread(idx: 10): imr52n8c
    |> xtime(a: imr52n8c): x2r52n8c
    |> xtime(a: x2r52n8c): x4r52n8c
    |> xtime(a: x4r52n8c): x8r52n8c
    |> sread(idx: 11): imr52n8d
    |> xtime(a: imr52n8d): x2r52n8d
    |> xtime(a: x2r52n8d): x4r52n8d
    |> xtime(a: x4r52n8d): x8r52n8d
    |> idv(v: x8r52n8a ^ x4r52n8a ^ x2r52n8a ^ x8r52n8b ^ x2r52n8b ^ imr52n8b ^ x8r52n8c ^ x4r52n8c ^ imr52n8c ^ x8r52n8d ^ imr52n8d): yr52n80
    |> idv(v: x8r52n8a ^ imr52n8a ^ x8r52n8b ^ x4r52n8b ^ x2r52n8b ^ x8r52n8c ^ x2r52n8c ^ imr52n8c ^ x8r52n8d ^ x4r52n8d ^ imr52n8d): yr52n81
    |> idv(v: x8r52n8a ^ x4r52n8a ^ imr52n8a ^ x8r52n8b ^ imr52n8b ^ x8r52n8c ^ x4r52n8c ^ x2r52n8c ^ x8r52n8d ^ x2r52n8d ^ imr52n8d): yr52n82
    |> idv(v: x8r52n8a ^ x2r52n8a ^ imr52n8a ^ x8r52n8b ^ x4r52n8b ^ imr52n8b ^ x8r52n8c ^ imr52n8c ^ x8r52n8d ^ x4r52n8d ^ x2r52n8d): yr52n83
    |> std/grid:stored { st[8].v: yr52n80, st[9].v: yr52n81, st[10].v: yr52n82, st[11].v: yr52n83 }
    |> sread(idx: 12): imr53n8a
    |> xtime(a: imr53n8a): x2r53n8a
    |> xtime(a: x2r53n8a): x4r53n8a
    |> xtime(a: x4r53n8a): x8r53n8a
    |> sread(idx: 13): imr53n8b
    |> xtime(a: imr53n8b): x2r53n8b
    |> xtime(a: x2r53n8b): x4r53n8b
    |> xtime(a: x4r53n8b): x8r53n8b
    |> sread(idx: 14): imr53n8c
    |> xtime(a: imr53n8c): x2r53n8c
    |> xtime(a: x2r53n8c): x4r53n8c
    |> xtime(a: x4r53n8c): x8r53n8c
    |> sread(idx: 15): imr53n8d
    |> xtime(a: imr53n8d): x2r53n8d
    |> xtime(a: x2r53n8d): x4r53n8d
    |> xtime(a: x4r53n8d): x8r53n8d
    |> idv(v: x8r53n8a ^ x4r53n8a ^ x2r53n8a ^ x8r53n8b ^ x2r53n8b ^ imr53n8b ^ x8r53n8c ^ x4r53n8c ^ imr53n8c ^ x8r53n8d ^ imr53n8d): yr53n80
    |> idv(v: x8r53n8a ^ imr53n8a ^ x8r53n8b ^ x4r53n8b ^ x2r53n8b ^ x8r53n8c ^ x2r53n8c ^ imr53n8c ^ x8r53n8d ^ x4r53n8d ^ imr53n8d): yr53n81
    |> idv(v: x8r53n8a ^ x4r53n8a ^ imr53n8a ^ x8r53n8b ^ imr53n8b ^ x8r53n8c ^ x4r53n8c ^ x2r53n8c ^ x8r53n8d ^ x2r53n8d ^ imr53n8d): yr53n82
    |> idv(v: x8r53n8a ^ x2r53n8a ^ imr53n8a ^ x8r53n8b ^ x4r53n8b ^ imr53n8b ^ x8r53n8c ^ imr53n8c ^ x8r53n8d ^ x4r53n8d ^ x2r53n8d): yr53n83
    |> std/grid:stored { st[12].v: yr53n80, st[13].v: yr53n81, st[14].v: yr53n82, st[15].v: yr53n83 }
    |> sread(idx: 13): ww8r513
    |> sread(idx: 9): ww8r59
    |> sread(idx: 5): ww8r55
    |> sread(idx: 1): ww8r51
    |> sread(idx: 2): ww8r52
    |> sread(idx: 10): ww8r510
    |> sread(idx: 6): ww8r56
    |> sread(idx: 14): ww8r514
    |> sread(idx: 3): ww8r53
    |> sread(idx: 7): ww8r57
    |> sread(idx: 11): ww8r511
    |> sread(idx: 15): ww8r515
    |> std/grid:stored { st[1].v: ww8r513, st[5].v: ww8r51, st[9].v: ww8r55, st[13].v: ww8r59, st[2].v: ww8r510, st[6].v: ww8r514, st[10].v: ww8r52, st[14].v: ww8r56, st[3].v: ww8r57, st[7].v: ww8r511, st[11].v: ww8r515, st[15].v: ww8r53 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs5n90
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs5n91
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs5n92
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs5n93
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs5n94
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs5n95
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs5n96
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs5n97
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs5n98
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs5n99
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs5n910
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs5n911
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs5n912
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs5n913
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs5n914
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs5n915
    |> std/grid:stored { st[0].v: isbs5n90 , st[1].v: isbs5n91 , st[2].v: isbs5n92 , st[3].v: isbs5n93 , st[4].v: isbs5n94 , st[5].v: isbs5n95 , st[6].v: isbs5n96 , st[7].v: isbs5n97 , st[8].v: isbs5n98 , st[9].v: isbs5n99 , st[10].v: isbs5n910 , st[11].v: isbs5n911 , st[12].v: isbs5n912 , st[13].v: isbs5n913 , st[14].v: isbs5n914 , st[15].v: isbs5n915 }
    |> sread(idx: 0): akr4a90
    |> sread(idx: 1): akr4a91
    |> sread(idx: 2): akr4a92
    |> sread(idx: 3): akr4a93
    |> sread(idx: 4): akr4a94
    |> sread(idx: 5): akr4a95
    |> sread(idx: 6): akr4a96
    |> sread(idx: 7): akr4a97
    |> sread(idx: 8): akr4a98
    |> sread(idx: 9): akr4a99
    |> sread(idx: 10): akr4a910
    |> sread(idx: 11): akr4a911
    |> sread(idx: 12): akr4a912
    |> sread(idx: 13): akr4a913
    |> sread(idx: 14): akr4a914
    |> sread(idx: 15): akr4a915
    |> std/grid:stored { st[0].v: akr4a90 ^ rk[64].v , st[1].v: akr4a91 ^ rk[65].v , st[2].v: akr4a92 ^ rk[66].v , st[3].v: akr4a93 ^ rk[67].v , st[4].v: akr4a94 ^ rk[68].v , st[5].v: akr4a95 ^ rk[69].v , st[6].v: akr4a96 ^ rk[70].v , st[7].v: akr4a97 ^ rk[71].v , st[8].v: akr4a98 ^ rk[72].v , st[9].v: akr4a99 ^ rk[73].v , st[10].v: akr4a910 ^ rk[74].v , st[11].v: akr4a911 ^ rk[75].v , st[12].v: akr4a912 ^ rk[76].v , st[13].v: akr4a913 ^ rk[77].v , st[14].v: akr4a914 ^ rk[78].v , st[15].v: akr4a915 ^ rk[79].v }
    |> sread(idx: 0): imr40n9a
    |> xtime(a: imr40n9a): x2r40n9a
    |> xtime(a: x2r40n9a): x4r40n9a
    |> xtime(a: x4r40n9a): x8r40n9a
    |> sread(idx: 1): imr40n9b
    |> xtime(a: imr40n9b): x2r40n9b
    |> xtime(a: x2r40n9b): x4r40n9b
    |> xtime(a: x4r40n9b): x8r40n9b
    |> sread(idx: 2): imr40n9c
    |> xtime(a: imr40n9c): x2r40n9c
    |> xtime(a: x2r40n9c): x4r40n9c
    |> xtime(a: x4r40n9c): x8r40n9c
    |> sread(idx: 3): imr40n9d
    |> xtime(a: imr40n9d): x2r40n9d
    |> xtime(a: x2r40n9d): x4r40n9d
    |> xtime(a: x4r40n9d): x8r40n9d
    |> idv(v: x8r40n9a ^ x4r40n9a ^ x2r40n9a ^ x8r40n9b ^ x2r40n9b ^ imr40n9b ^ x8r40n9c ^ x4r40n9c ^ imr40n9c ^ x8r40n9d ^ imr40n9d): yr40n90
    |> idv(v: x8r40n9a ^ imr40n9a ^ x8r40n9b ^ x4r40n9b ^ x2r40n9b ^ x8r40n9c ^ x2r40n9c ^ imr40n9c ^ x8r40n9d ^ x4r40n9d ^ imr40n9d): yr40n91
    |> idv(v: x8r40n9a ^ x4r40n9a ^ imr40n9a ^ x8r40n9b ^ imr40n9b ^ x8r40n9c ^ x4r40n9c ^ x2r40n9c ^ x8r40n9d ^ x2r40n9d ^ imr40n9d): yr40n92
    |> idv(v: x8r40n9a ^ x2r40n9a ^ imr40n9a ^ x8r40n9b ^ x4r40n9b ^ imr40n9b ^ x8r40n9c ^ imr40n9c ^ x8r40n9d ^ x4r40n9d ^ x2r40n9d): yr40n93
    |> std/grid:stored { st[0].v: yr40n90, st[1].v: yr40n91, st[2].v: yr40n92, st[3].v: yr40n93 }
    |> sread(idx: 4): imr41n9a
    |> xtime(a: imr41n9a): x2r41n9a
    |> xtime(a: x2r41n9a): x4r41n9a
    |> xtime(a: x4r41n9a): x8r41n9a
    |> sread(idx: 5): imr41n9b
    |> xtime(a: imr41n9b): x2r41n9b
    |> xtime(a: x2r41n9b): x4r41n9b
    |> xtime(a: x4r41n9b): x8r41n9b
    |> sread(idx: 6): imr41n9c
    |> xtime(a: imr41n9c): x2r41n9c
    |> xtime(a: x2r41n9c): x4r41n9c
    |> xtime(a: x4r41n9c): x8r41n9c
    |> sread(idx: 7): imr41n9d
    |> xtime(a: imr41n9d): x2r41n9d
    |> xtime(a: x2r41n9d): x4r41n9d
    |> xtime(a: x4r41n9d): x8r41n9d
    |> idv(v: x8r41n9a ^ x4r41n9a ^ x2r41n9a ^ x8r41n9b ^ x2r41n9b ^ imr41n9b ^ x8r41n9c ^ x4r41n9c ^ imr41n9c ^ x8r41n9d ^ imr41n9d): yr41n90
    |> idv(v: x8r41n9a ^ imr41n9a ^ x8r41n9b ^ x4r41n9b ^ x2r41n9b ^ x8r41n9c ^ x2r41n9c ^ imr41n9c ^ x8r41n9d ^ x4r41n9d ^ imr41n9d): yr41n91
    |> idv(v: x8r41n9a ^ x4r41n9a ^ imr41n9a ^ x8r41n9b ^ imr41n9b ^ x8r41n9c ^ x4r41n9c ^ x2r41n9c ^ x8r41n9d ^ x2r41n9d ^ imr41n9d): yr41n92
    |> idv(v: x8r41n9a ^ x2r41n9a ^ imr41n9a ^ x8r41n9b ^ x4r41n9b ^ imr41n9b ^ x8r41n9c ^ imr41n9c ^ x8r41n9d ^ x4r41n9d ^ x2r41n9d): yr41n93
    |> std/grid:stored { st[4].v: yr41n90, st[5].v: yr41n91, st[6].v: yr41n92, st[7].v: yr41n93 }
    |> sread(idx: 8): imr42n9a
    |> xtime(a: imr42n9a): x2r42n9a
    |> xtime(a: x2r42n9a): x4r42n9a
    |> xtime(a: x4r42n9a): x8r42n9a
    |> sread(idx: 9): imr42n9b
    |> xtime(a: imr42n9b): x2r42n9b
    |> xtime(a: x2r42n9b): x4r42n9b
    |> xtime(a: x4r42n9b): x8r42n9b
    |> sread(idx: 10): imr42n9c
    |> xtime(a: imr42n9c): x2r42n9c
    |> xtime(a: x2r42n9c): x4r42n9c
    |> xtime(a: x4r42n9c): x8r42n9c
    |> sread(idx: 11): imr42n9d
    |> xtime(a: imr42n9d): x2r42n9d
    |> xtime(a: x2r42n9d): x4r42n9d
    |> xtime(a: x4r42n9d): x8r42n9d
    |> idv(v: x8r42n9a ^ x4r42n9a ^ x2r42n9a ^ x8r42n9b ^ x2r42n9b ^ imr42n9b ^ x8r42n9c ^ x4r42n9c ^ imr42n9c ^ x8r42n9d ^ imr42n9d): yr42n90
    |> idv(v: x8r42n9a ^ imr42n9a ^ x8r42n9b ^ x4r42n9b ^ x2r42n9b ^ x8r42n9c ^ x2r42n9c ^ imr42n9c ^ x8r42n9d ^ x4r42n9d ^ imr42n9d): yr42n91
    |> idv(v: x8r42n9a ^ x4r42n9a ^ imr42n9a ^ x8r42n9b ^ imr42n9b ^ x8r42n9c ^ x4r42n9c ^ x2r42n9c ^ x8r42n9d ^ x2r42n9d ^ imr42n9d): yr42n92
    |> idv(v: x8r42n9a ^ x2r42n9a ^ imr42n9a ^ x8r42n9b ^ x4r42n9b ^ imr42n9b ^ x8r42n9c ^ imr42n9c ^ x8r42n9d ^ x4r42n9d ^ x2r42n9d): yr42n93
    |> std/grid:stored { st[8].v: yr42n90, st[9].v: yr42n91, st[10].v: yr42n92, st[11].v: yr42n93 }
    |> sread(idx: 12): imr43n9a
    |> xtime(a: imr43n9a): x2r43n9a
    |> xtime(a: x2r43n9a): x4r43n9a
    |> xtime(a: x4r43n9a): x8r43n9a
    |> sread(idx: 13): imr43n9b
    |> xtime(a: imr43n9b): x2r43n9b
    |> xtime(a: x2r43n9b): x4r43n9b
    |> xtime(a: x4r43n9b): x8r43n9b
    |> sread(idx: 14): imr43n9c
    |> xtime(a: imr43n9c): x2r43n9c
    |> xtime(a: x2r43n9c): x4r43n9c
    |> xtime(a: x4r43n9c): x8r43n9c
    |> sread(idx: 15): imr43n9d
    |> xtime(a: imr43n9d): x2r43n9d
    |> xtime(a: x2r43n9d): x4r43n9d
    |> xtime(a: x4r43n9d): x8r43n9d
    |> idv(v: x8r43n9a ^ x4r43n9a ^ x2r43n9a ^ x8r43n9b ^ x2r43n9b ^ imr43n9b ^ x8r43n9c ^ x4r43n9c ^ imr43n9c ^ x8r43n9d ^ imr43n9d): yr43n90
    |> idv(v: x8r43n9a ^ imr43n9a ^ x8r43n9b ^ x4r43n9b ^ x2r43n9b ^ x8r43n9c ^ x2r43n9c ^ imr43n9c ^ x8r43n9d ^ x4r43n9d ^ imr43n9d): yr43n91
    |> idv(v: x8r43n9a ^ x4r43n9a ^ imr43n9a ^ x8r43n9b ^ imr43n9b ^ x8r43n9c ^ x4r43n9c ^ x2r43n9c ^ x8r43n9d ^ x2r43n9d ^ imr43n9d): yr43n92
    |> idv(v: x8r43n9a ^ x2r43n9a ^ imr43n9a ^ x8r43n9b ^ x4r43n9b ^ imr43n9b ^ x8r43n9c ^ imr43n9c ^ x8r43n9d ^ x4r43n9d ^ x2r43n9d): yr43n93
    |> std/grid:stored { st[12].v: yr43n90, st[13].v: yr43n91, st[14].v: yr43n92, st[15].v: yr43n93 }
    |> sread(idx: 13): ww9r413
    |> sread(idx: 9): ww9r49
    |> sread(idx: 5): ww9r45
    |> sread(idx: 1): ww9r41
    |> sread(idx: 2): ww9r42
    |> sread(idx: 10): ww9r410
    |> sread(idx: 6): ww9r46
    |> sread(idx: 14): ww9r414
    |> sread(idx: 3): ww9r43
    |> sread(idx: 7): ww9r47
    |> sread(idx: 11): ww9r411
    |> sread(idx: 15): ww9r415
    |> std/grid:stored { st[1].v: ww9r413, st[5].v: ww9r41, st[9].v: ww9r45, st[13].v: ww9r49, st[2].v: ww9r410, st[6].v: ww9r414, st[10].v: ww9r42, st[14].v: ww9r46, st[3].v: ww9r47, st[7].v: ww9r411, st[11].v: ww9r415, st[15].v: ww9r43 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs4n100
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs4n101
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs4n102
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs4n103
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs4n104
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs4n105
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs4n106
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs4n107
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs4n108
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs4n109
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs4n1010
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs4n1011
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs4n1012
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs4n1013
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs4n1014
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs4n1015
    |> std/grid:stored { st[0].v: isbs4n100 , st[1].v: isbs4n101 , st[2].v: isbs4n102 , st[3].v: isbs4n103 , st[4].v: isbs4n104 , st[5].v: isbs4n105 , st[6].v: isbs4n106 , st[7].v: isbs4n107 , st[8].v: isbs4n108 , st[9].v: isbs4n109 , st[10].v: isbs4n1010 , st[11].v: isbs4n1011 , st[12].v: isbs4n1012 , st[13].v: isbs4n1013 , st[14].v: isbs4n1014 , st[15].v: isbs4n1015 }
    |> sread(idx: 0): akr3a100
    |> sread(idx: 1): akr3a101
    |> sread(idx: 2): akr3a102
    |> sread(idx: 3): akr3a103
    |> sread(idx: 4): akr3a104
    |> sread(idx: 5): akr3a105
    |> sread(idx: 6): akr3a106
    |> sread(idx: 7): akr3a107
    |> sread(idx: 8): akr3a108
    |> sread(idx: 9): akr3a109
    |> sread(idx: 10): akr3a1010
    |> sread(idx: 11): akr3a1011
    |> sread(idx: 12): akr3a1012
    |> sread(idx: 13): akr3a1013
    |> sread(idx: 14): akr3a1014
    |> sread(idx: 15): akr3a1015
    |> std/grid:stored { st[0].v: akr3a100 ^ rk[48].v , st[1].v: akr3a101 ^ rk[49].v , st[2].v: akr3a102 ^ rk[50].v , st[3].v: akr3a103 ^ rk[51].v , st[4].v: akr3a104 ^ rk[52].v , st[5].v: akr3a105 ^ rk[53].v , st[6].v: akr3a106 ^ rk[54].v , st[7].v: akr3a107 ^ rk[55].v , st[8].v: akr3a108 ^ rk[56].v , st[9].v: akr3a109 ^ rk[57].v , st[10].v: akr3a1010 ^ rk[58].v , st[11].v: akr3a1011 ^ rk[59].v , st[12].v: akr3a1012 ^ rk[60].v , st[13].v: akr3a1013 ^ rk[61].v , st[14].v: akr3a1014 ^ rk[62].v , st[15].v: akr3a1015 ^ rk[63].v }
    |> sread(idx: 0): imr30n10a
    |> xtime(a: imr30n10a): x2r30n10a
    |> xtime(a: x2r30n10a): x4r30n10a
    |> xtime(a: x4r30n10a): x8r30n10a
    |> sread(idx: 1): imr30n10b
    |> xtime(a: imr30n10b): x2r30n10b
    |> xtime(a: x2r30n10b): x4r30n10b
    |> xtime(a: x4r30n10b): x8r30n10b
    |> sread(idx: 2): imr30n10c
    |> xtime(a: imr30n10c): x2r30n10c
    |> xtime(a: x2r30n10c): x4r30n10c
    |> xtime(a: x4r30n10c): x8r30n10c
    |> sread(idx: 3): imr30n10d
    |> xtime(a: imr30n10d): x2r30n10d
    |> xtime(a: x2r30n10d): x4r30n10d
    |> xtime(a: x4r30n10d): x8r30n10d
    |> idv(v: x8r30n10a ^ x4r30n10a ^ x2r30n10a ^ x8r30n10b ^ x2r30n10b ^ imr30n10b ^ x8r30n10c ^ x4r30n10c ^ imr30n10c ^ x8r30n10d ^ imr30n10d): yr30n100
    |> idv(v: x8r30n10a ^ imr30n10a ^ x8r30n10b ^ x4r30n10b ^ x2r30n10b ^ x8r30n10c ^ x2r30n10c ^ imr30n10c ^ x8r30n10d ^ x4r30n10d ^ imr30n10d): yr30n101
    |> idv(v: x8r30n10a ^ x4r30n10a ^ imr30n10a ^ x8r30n10b ^ imr30n10b ^ x8r30n10c ^ x4r30n10c ^ x2r30n10c ^ x8r30n10d ^ x2r30n10d ^ imr30n10d): yr30n102
    |> idv(v: x8r30n10a ^ x2r30n10a ^ imr30n10a ^ x8r30n10b ^ x4r30n10b ^ imr30n10b ^ x8r30n10c ^ imr30n10c ^ x8r30n10d ^ x4r30n10d ^ x2r30n10d): yr30n103
    |> std/grid:stored { st[0].v: yr30n100, st[1].v: yr30n101, st[2].v: yr30n102, st[3].v: yr30n103 }
    |> sread(idx: 4): imr31n10a
    |> xtime(a: imr31n10a): x2r31n10a
    |> xtime(a: x2r31n10a): x4r31n10a
    |> xtime(a: x4r31n10a): x8r31n10a
    |> sread(idx: 5): imr31n10b
    |> xtime(a: imr31n10b): x2r31n10b
    |> xtime(a: x2r31n10b): x4r31n10b
    |> xtime(a: x4r31n10b): x8r31n10b
    |> sread(idx: 6): imr31n10c
    |> xtime(a: imr31n10c): x2r31n10c
    |> xtime(a: x2r31n10c): x4r31n10c
    |> xtime(a: x4r31n10c): x8r31n10c
    |> sread(idx: 7): imr31n10d
    |> xtime(a: imr31n10d): x2r31n10d
    |> xtime(a: x2r31n10d): x4r31n10d
    |> xtime(a: x4r31n10d): x8r31n10d
    |> idv(v: x8r31n10a ^ x4r31n10a ^ x2r31n10a ^ x8r31n10b ^ x2r31n10b ^ imr31n10b ^ x8r31n10c ^ x4r31n10c ^ imr31n10c ^ x8r31n10d ^ imr31n10d): yr31n100
    |> idv(v: x8r31n10a ^ imr31n10a ^ x8r31n10b ^ x4r31n10b ^ x2r31n10b ^ x8r31n10c ^ x2r31n10c ^ imr31n10c ^ x8r31n10d ^ x4r31n10d ^ imr31n10d): yr31n101
    |> idv(v: x8r31n10a ^ x4r31n10a ^ imr31n10a ^ x8r31n10b ^ imr31n10b ^ x8r31n10c ^ x4r31n10c ^ x2r31n10c ^ x8r31n10d ^ x2r31n10d ^ imr31n10d): yr31n102
    |> idv(v: x8r31n10a ^ x2r31n10a ^ imr31n10a ^ x8r31n10b ^ x4r31n10b ^ imr31n10b ^ x8r31n10c ^ imr31n10c ^ x8r31n10d ^ x4r31n10d ^ x2r31n10d): yr31n103
    |> std/grid:stored { st[4].v: yr31n100, st[5].v: yr31n101, st[6].v: yr31n102, st[7].v: yr31n103 }
    |> sread(idx: 8): imr32n10a
    |> xtime(a: imr32n10a): x2r32n10a
    |> xtime(a: x2r32n10a): x4r32n10a
    |> xtime(a: x4r32n10a): x8r32n10a
    |> sread(idx: 9): imr32n10b
    |> xtime(a: imr32n10b): x2r32n10b
    |> xtime(a: x2r32n10b): x4r32n10b
    |> xtime(a: x4r32n10b): x8r32n10b
    |> sread(idx: 10): imr32n10c
    |> xtime(a: imr32n10c): x2r32n10c
    |> xtime(a: x2r32n10c): x4r32n10c
    |> xtime(a: x4r32n10c): x8r32n10c
    |> sread(idx: 11): imr32n10d
    |> xtime(a: imr32n10d): x2r32n10d
    |> xtime(a: x2r32n10d): x4r32n10d
    |> xtime(a: x4r32n10d): x8r32n10d
    |> idv(v: x8r32n10a ^ x4r32n10a ^ x2r32n10a ^ x8r32n10b ^ x2r32n10b ^ imr32n10b ^ x8r32n10c ^ x4r32n10c ^ imr32n10c ^ x8r32n10d ^ imr32n10d): yr32n100
    |> idv(v: x8r32n10a ^ imr32n10a ^ x8r32n10b ^ x4r32n10b ^ x2r32n10b ^ x8r32n10c ^ x2r32n10c ^ imr32n10c ^ x8r32n10d ^ x4r32n10d ^ imr32n10d): yr32n101
    |> idv(v: x8r32n10a ^ x4r32n10a ^ imr32n10a ^ x8r32n10b ^ imr32n10b ^ x8r32n10c ^ x4r32n10c ^ x2r32n10c ^ x8r32n10d ^ x2r32n10d ^ imr32n10d): yr32n102
    |> idv(v: x8r32n10a ^ x2r32n10a ^ imr32n10a ^ x8r32n10b ^ x4r32n10b ^ imr32n10b ^ x8r32n10c ^ imr32n10c ^ x8r32n10d ^ x4r32n10d ^ x2r32n10d): yr32n103
    |> std/grid:stored { st[8].v: yr32n100, st[9].v: yr32n101, st[10].v: yr32n102, st[11].v: yr32n103 }
    |> sread(idx: 12): imr33n10a
    |> xtime(a: imr33n10a): x2r33n10a
    |> xtime(a: x2r33n10a): x4r33n10a
    |> xtime(a: x4r33n10a): x8r33n10a
    |> sread(idx: 13): imr33n10b
    |> xtime(a: imr33n10b): x2r33n10b
    |> xtime(a: x2r33n10b): x4r33n10b
    |> xtime(a: x4r33n10b): x8r33n10b
    |> sread(idx: 14): imr33n10c
    |> xtime(a: imr33n10c): x2r33n10c
    |> xtime(a: x2r33n10c): x4r33n10c
    |> xtime(a: x4r33n10c): x8r33n10c
    |> sread(idx: 15): imr33n10d
    |> xtime(a: imr33n10d): x2r33n10d
    |> xtime(a: x2r33n10d): x4r33n10d
    |> xtime(a: x4r33n10d): x8r33n10d
    |> idv(v: x8r33n10a ^ x4r33n10a ^ x2r33n10a ^ x8r33n10b ^ x2r33n10b ^ imr33n10b ^ x8r33n10c ^ x4r33n10c ^ imr33n10c ^ x8r33n10d ^ imr33n10d): yr33n100
    |> idv(v: x8r33n10a ^ imr33n10a ^ x8r33n10b ^ x4r33n10b ^ x2r33n10b ^ x8r33n10c ^ x2r33n10c ^ imr33n10c ^ x8r33n10d ^ x4r33n10d ^ imr33n10d): yr33n101
    |> idv(v: x8r33n10a ^ x4r33n10a ^ imr33n10a ^ x8r33n10b ^ imr33n10b ^ x8r33n10c ^ x4r33n10c ^ x2r33n10c ^ x8r33n10d ^ x2r33n10d ^ imr33n10d): yr33n102
    |> idv(v: x8r33n10a ^ x2r33n10a ^ imr33n10a ^ x8r33n10b ^ x4r33n10b ^ imr33n10b ^ x8r33n10c ^ imr33n10c ^ x8r33n10d ^ x4r33n10d ^ x2r33n10d): yr33n103
    |> std/grid:stored { st[12].v: yr33n100, st[13].v: yr33n101, st[14].v: yr33n102, st[15].v: yr33n103 }
    |> sread(idx: 13): ww10r313
    |> sread(idx: 9): ww10r39
    |> sread(idx: 5): ww10r35
    |> sread(idx: 1): ww10r31
    |> sread(idx: 2): ww10r32
    |> sread(idx: 10): ww10r310
    |> sread(idx: 6): ww10r36
    |> sread(idx: 14): ww10r314
    |> sread(idx: 3): ww10r33
    |> sread(idx: 7): ww10r37
    |> sread(idx: 11): ww10r311
    |> sread(idx: 15): ww10r315
    |> std/grid:stored { st[1].v: ww10r313, st[5].v: ww10r31, st[9].v: ww10r35, st[13].v: ww10r39, st[2].v: ww10r310, st[6].v: ww10r314, st[10].v: ww10r32, st[14].v: ww10r36, st[3].v: ww10r37, st[7].v: ww10r311, st[11].v: ww10r315, st[15].v: ww10r33 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs3n110
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs3n111
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs3n112
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs3n113
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs3n114
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs3n115
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs3n116
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs3n117
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs3n118
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs3n119
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs3n1110
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs3n1111
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs3n1112
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs3n1113
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs3n1114
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs3n1115
    |> std/grid:stored { st[0].v: isbs3n110 , st[1].v: isbs3n111 , st[2].v: isbs3n112 , st[3].v: isbs3n113 , st[4].v: isbs3n114 , st[5].v: isbs3n115 , st[6].v: isbs3n116 , st[7].v: isbs3n117 , st[8].v: isbs3n118 , st[9].v: isbs3n119 , st[10].v: isbs3n1110 , st[11].v: isbs3n1111 , st[12].v: isbs3n1112 , st[13].v: isbs3n1113 , st[14].v: isbs3n1114 , st[15].v: isbs3n1115 }
    |> sread(idx: 0): akr2a110
    |> sread(idx: 1): akr2a111
    |> sread(idx: 2): akr2a112
    |> sread(idx: 3): akr2a113
    |> sread(idx: 4): akr2a114
    |> sread(idx: 5): akr2a115
    |> sread(idx: 6): akr2a116
    |> sread(idx: 7): akr2a117
    |> sread(idx: 8): akr2a118
    |> sread(idx: 9): akr2a119
    |> sread(idx: 10): akr2a1110
    |> sread(idx: 11): akr2a1111
    |> sread(idx: 12): akr2a1112
    |> sread(idx: 13): akr2a1113
    |> sread(idx: 14): akr2a1114
    |> sread(idx: 15): akr2a1115
    |> std/grid:stored { st[0].v: akr2a110 ^ rk[32].v , st[1].v: akr2a111 ^ rk[33].v , st[2].v: akr2a112 ^ rk[34].v , st[3].v: akr2a113 ^ rk[35].v , st[4].v: akr2a114 ^ rk[36].v , st[5].v: akr2a115 ^ rk[37].v , st[6].v: akr2a116 ^ rk[38].v , st[7].v: akr2a117 ^ rk[39].v , st[8].v: akr2a118 ^ rk[40].v , st[9].v: akr2a119 ^ rk[41].v , st[10].v: akr2a1110 ^ rk[42].v , st[11].v: akr2a1111 ^ rk[43].v , st[12].v: akr2a1112 ^ rk[44].v , st[13].v: akr2a1113 ^ rk[45].v , st[14].v: akr2a1114 ^ rk[46].v , st[15].v: akr2a1115 ^ rk[47].v }
    |> sread(idx: 0): imr20n11a
    |> xtime(a: imr20n11a): x2r20n11a
    |> xtime(a: x2r20n11a): x4r20n11a
    |> xtime(a: x4r20n11a): x8r20n11a
    |> sread(idx: 1): imr20n11b
    |> xtime(a: imr20n11b): x2r20n11b
    |> xtime(a: x2r20n11b): x4r20n11b
    |> xtime(a: x4r20n11b): x8r20n11b
    |> sread(idx: 2): imr20n11c
    |> xtime(a: imr20n11c): x2r20n11c
    |> xtime(a: x2r20n11c): x4r20n11c
    |> xtime(a: x4r20n11c): x8r20n11c
    |> sread(idx: 3): imr20n11d
    |> xtime(a: imr20n11d): x2r20n11d
    |> xtime(a: x2r20n11d): x4r20n11d
    |> xtime(a: x4r20n11d): x8r20n11d
    |> idv(v: x8r20n11a ^ x4r20n11a ^ x2r20n11a ^ x8r20n11b ^ x2r20n11b ^ imr20n11b ^ x8r20n11c ^ x4r20n11c ^ imr20n11c ^ x8r20n11d ^ imr20n11d): yr20n110
    |> idv(v: x8r20n11a ^ imr20n11a ^ x8r20n11b ^ x4r20n11b ^ x2r20n11b ^ x8r20n11c ^ x2r20n11c ^ imr20n11c ^ x8r20n11d ^ x4r20n11d ^ imr20n11d): yr20n111
    |> idv(v: x8r20n11a ^ x4r20n11a ^ imr20n11a ^ x8r20n11b ^ imr20n11b ^ x8r20n11c ^ x4r20n11c ^ x2r20n11c ^ x8r20n11d ^ x2r20n11d ^ imr20n11d): yr20n112
    |> idv(v: x8r20n11a ^ x2r20n11a ^ imr20n11a ^ x8r20n11b ^ x4r20n11b ^ imr20n11b ^ x8r20n11c ^ imr20n11c ^ x8r20n11d ^ x4r20n11d ^ x2r20n11d): yr20n113
    |> std/grid:stored { st[0].v: yr20n110, st[1].v: yr20n111, st[2].v: yr20n112, st[3].v: yr20n113 }
    |> sread(idx: 4): imr21n11a
    |> xtime(a: imr21n11a): x2r21n11a
    |> xtime(a: x2r21n11a): x4r21n11a
    |> xtime(a: x4r21n11a): x8r21n11a
    |> sread(idx: 5): imr21n11b
    |> xtime(a: imr21n11b): x2r21n11b
    |> xtime(a: x2r21n11b): x4r21n11b
    |> xtime(a: x4r21n11b): x8r21n11b
    |> sread(idx: 6): imr21n11c
    |> xtime(a: imr21n11c): x2r21n11c
    |> xtime(a: x2r21n11c): x4r21n11c
    |> xtime(a: x4r21n11c): x8r21n11c
    |> sread(idx: 7): imr21n11d
    |> xtime(a: imr21n11d): x2r21n11d
    |> xtime(a: x2r21n11d): x4r21n11d
    |> xtime(a: x4r21n11d): x8r21n11d
    |> idv(v: x8r21n11a ^ x4r21n11a ^ x2r21n11a ^ x8r21n11b ^ x2r21n11b ^ imr21n11b ^ x8r21n11c ^ x4r21n11c ^ imr21n11c ^ x8r21n11d ^ imr21n11d): yr21n110
    |> idv(v: x8r21n11a ^ imr21n11a ^ x8r21n11b ^ x4r21n11b ^ x2r21n11b ^ x8r21n11c ^ x2r21n11c ^ imr21n11c ^ x8r21n11d ^ x4r21n11d ^ imr21n11d): yr21n111
    |> idv(v: x8r21n11a ^ x4r21n11a ^ imr21n11a ^ x8r21n11b ^ imr21n11b ^ x8r21n11c ^ x4r21n11c ^ x2r21n11c ^ x8r21n11d ^ x2r21n11d ^ imr21n11d): yr21n112
    |> idv(v: x8r21n11a ^ x2r21n11a ^ imr21n11a ^ x8r21n11b ^ x4r21n11b ^ imr21n11b ^ x8r21n11c ^ imr21n11c ^ x8r21n11d ^ x4r21n11d ^ x2r21n11d): yr21n113
    |> std/grid:stored { st[4].v: yr21n110, st[5].v: yr21n111, st[6].v: yr21n112, st[7].v: yr21n113 }
    |> sread(idx: 8): imr22n11a
    |> xtime(a: imr22n11a): x2r22n11a
    |> xtime(a: x2r22n11a): x4r22n11a
    |> xtime(a: x4r22n11a): x8r22n11a
    |> sread(idx: 9): imr22n11b
    |> xtime(a: imr22n11b): x2r22n11b
    |> xtime(a: x2r22n11b): x4r22n11b
    |> xtime(a: x4r22n11b): x8r22n11b
    |> sread(idx: 10): imr22n11c
    |> xtime(a: imr22n11c): x2r22n11c
    |> xtime(a: x2r22n11c): x4r22n11c
    |> xtime(a: x4r22n11c): x8r22n11c
    |> sread(idx: 11): imr22n11d
    |> xtime(a: imr22n11d): x2r22n11d
    |> xtime(a: x2r22n11d): x4r22n11d
    |> xtime(a: x4r22n11d): x8r22n11d
    |> idv(v: x8r22n11a ^ x4r22n11a ^ x2r22n11a ^ x8r22n11b ^ x2r22n11b ^ imr22n11b ^ x8r22n11c ^ x4r22n11c ^ imr22n11c ^ x8r22n11d ^ imr22n11d): yr22n110
    |> idv(v: x8r22n11a ^ imr22n11a ^ x8r22n11b ^ x4r22n11b ^ x2r22n11b ^ x8r22n11c ^ x2r22n11c ^ imr22n11c ^ x8r22n11d ^ x4r22n11d ^ imr22n11d): yr22n111
    |> idv(v: x8r22n11a ^ x4r22n11a ^ imr22n11a ^ x8r22n11b ^ imr22n11b ^ x8r22n11c ^ x4r22n11c ^ x2r22n11c ^ x8r22n11d ^ x2r22n11d ^ imr22n11d): yr22n112
    |> idv(v: x8r22n11a ^ x2r22n11a ^ imr22n11a ^ x8r22n11b ^ x4r22n11b ^ imr22n11b ^ x8r22n11c ^ imr22n11c ^ x8r22n11d ^ x4r22n11d ^ x2r22n11d): yr22n113
    |> std/grid:stored { st[8].v: yr22n110, st[9].v: yr22n111, st[10].v: yr22n112, st[11].v: yr22n113 }
    |> sread(idx: 12): imr23n11a
    |> xtime(a: imr23n11a): x2r23n11a
    |> xtime(a: x2r23n11a): x4r23n11a
    |> xtime(a: x4r23n11a): x8r23n11a
    |> sread(idx: 13): imr23n11b
    |> xtime(a: imr23n11b): x2r23n11b
    |> xtime(a: x2r23n11b): x4r23n11b
    |> xtime(a: x4r23n11b): x8r23n11b
    |> sread(idx: 14): imr23n11c
    |> xtime(a: imr23n11c): x2r23n11c
    |> xtime(a: x2r23n11c): x4r23n11c
    |> xtime(a: x4r23n11c): x8r23n11c
    |> sread(idx: 15): imr23n11d
    |> xtime(a: imr23n11d): x2r23n11d
    |> xtime(a: x2r23n11d): x4r23n11d
    |> xtime(a: x4r23n11d): x8r23n11d
    |> idv(v: x8r23n11a ^ x4r23n11a ^ x2r23n11a ^ x8r23n11b ^ x2r23n11b ^ imr23n11b ^ x8r23n11c ^ x4r23n11c ^ imr23n11c ^ x8r23n11d ^ imr23n11d): yr23n110
    |> idv(v: x8r23n11a ^ imr23n11a ^ x8r23n11b ^ x4r23n11b ^ x2r23n11b ^ x8r23n11c ^ x2r23n11c ^ imr23n11c ^ x8r23n11d ^ x4r23n11d ^ imr23n11d): yr23n111
    |> idv(v: x8r23n11a ^ x4r23n11a ^ imr23n11a ^ x8r23n11b ^ imr23n11b ^ x8r23n11c ^ x4r23n11c ^ x2r23n11c ^ x8r23n11d ^ x2r23n11d ^ imr23n11d): yr23n112
    |> idv(v: x8r23n11a ^ x2r23n11a ^ imr23n11a ^ x8r23n11b ^ x4r23n11b ^ imr23n11b ^ x8r23n11c ^ imr23n11c ^ x8r23n11d ^ x4r23n11d ^ x2r23n11d): yr23n113
    |> std/grid:stored { st[12].v: yr23n110, st[13].v: yr23n111, st[14].v: yr23n112, st[15].v: yr23n113 }
    |> sread(idx: 13): ww11r213
    |> sread(idx: 9): ww11r29
    |> sread(idx: 5): ww11r25
    |> sread(idx: 1): ww11r21
    |> sread(idx: 2): ww11r22
    |> sread(idx: 10): ww11r210
    |> sread(idx: 6): ww11r26
    |> sread(idx: 14): ww11r214
    |> sread(idx: 3): ww11r23
    |> sread(idx: 7): ww11r27
    |> sread(idx: 11): ww11r211
    |> sread(idx: 15): ww11r215
    |> std/grid:stored { st[1].v: ww11r213, st[5].v: ww11r21, st[9].v: ww11r25, st[13].v: ww11r29, st[2].v: ww11r210, st[6].v: ww11r214, st[10].v: ww11r22, st[14].v: ww11r26, st[3].v: ww11r27, st[7].v: ww11r211, st[11].v: ww11r215, st[15].v: ww11r23 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs2n120
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs2n121
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs2n122
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs2n123
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs2n124
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs2n125
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs2n126
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs2n127
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs2n128
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs2n129
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs2n1210
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs2n1211
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs2n1212
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs2n1213
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs2n1214
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs2n1215
    |> std/grid:stored { st[0].v: isbs2n120 , st[1].v: isbs2n121 , st[2].v: isbs2n122 , st[3].v: isbs2n123 , st[4].v: isbs2n124 , st[5].v: isbs2n125 , st[6].v: isbs2n126 , st[7].v: isbs2n127 , st[8].v: isbs2n128 , st[9].v: isbs2n129 , st[10].v: isbs2n1210 , st[11].v: isbs2n1211 , st[12].v: isbs2n1212 , st[13].v: isbs2n1213 , st[14].v: isbs2n1214 , st[15].v: isbs2n1215 }
    |> sread(idx: 0): akr1a120
    |> sread(idx: 1): akr1a121
    |> sread(idx: 2): akr1a122
    |> sread(idx: 3): akr1a123
    |> sread(idx: 4): akr1a124
    |> sread(idx: 5): akr1a125
    |> sread(idx: 6): akr1a126
    |> sread(idx: 7): akr1a127
    |> sread(idx: 8): akr1a128
    |> sread(idx: 9): akr1a129
    |> sread(idx: 10): akr1a1210
    |> sread(idx: 11): akr1a1211
    |> sread(idx: 12): akr1a1212
    |> sread(idx: 13): akr1a1213
    |> sread(idx: 14): akr1a1214
    |> sread(idx: 15): akr1a1215
    |> std/grid:stored { st[0].v: akr1a120 ^ rk[16].v , st[1].v: akr1a121 ^ rk[17].v , st[2].v: akr1a122 ^ rk[18].v , st[3].v: akr1a123 ^ rk[19].v , st[4].v: akr1a124 ^ rk[20].v , st[5].v: akr1a125 ^ rk[21].v , st[6].v: akr1a126 ^ rk[22].v , st[7].v: akr1a127 ^ rk[23].v , st[8].v: akr1a128 ^ rk[24].v , st[9].v: akr1a129 ^ rk[25].v , st[10].v: akr1a1210 ^ rk[26].v , st[11].v: akr1a1211 ^ rk[27].v , st[12].v: akr1a1212 ^ rk[28].v , st[13].v: akr1a1213 ^ rk[29].v , st[14].v: akr1a1214 ^ rk[30].v , st[15].v: akr1a1215 ^ rk[31].v }
    |> sread(idx: 0): imr10n12a
    |> xtime(a: imr10n12a): x2r10n12a
    |> xtime(a: x2r10n12a): x4r10n12a
    |> xtime(a: x4r10n12a): x8r10n12a
    |> sread(idx: 1): imr10n12b
    |> xtime(a: imr10n12b): x2r10n12b
    |> xtime(a: x2r10n12b): x4r10n12b
    |> xtime(a: x4r10n12b): x8r10n12b
    |> sread(idx: 2): imr10n12c
    |> xtime(a: imr10n12c): x2r10n12c
    |> xtime(a: x2r10n12c): x4r10n12c
    |> xtime(a: x4r10n12c): x8r10n12c
    |> sread(idx: 3): imr10n12d
    |> xtime(a: imr10n12d): x2r10n12d
    |> xtime(a: x2r10n12d): x4r10n12d
    |> xtime(a: x4r10n12d): x8r10n12d
    |> idv(v: x8r10n12a ^ x4r10n12a ^ x2r10n12a ^ x8r10n12b ^ x2r10n12b ^ imr10n12b ^ x8r10n12c ^ x4r10n12c ^ imr10n12c ^ x8r10n12d ^ imr10n12d): yr10n120
    |> idv(v: x8r10n12a ^ imr10n12a ^ x8r10n12b ^ x4r10n12b ^ x2r10n12b ^ x8r10n12c ^ x2r10n12c ^ imr10n12c ^ x8r10n12d ^ x4r10n12d ^ imr10n12d): yr10n121
    |> idv(v: x8r10n12a ^ x4r10n12a ^ imr10n12a ^ x8r10n12b ^ imr10n12b ^ x8r10n12c ^ x4r10n12c ^ x2r10n12c ^ x8r10n12d ^ x2r10n12d ^ imr10n12d): yr10n122
    |> idv(v: x8r10n12a ^ x2r10n12a ^ imr10n12a ^ x8r10n12b ^ x4r10n12b ^ imr10n12b ^ x8r10n12c ^ imr10n12c ^ x8r10n12d ^ x4r10n12d ^ x2r10n12d): yr10n123
    |> std/grid:stored { st[0].v: yr10n120, st[1].v: yr10n121, st[2].v: yr10n122, st[3].v: yr10n123 }
    |> sread(idx: 4): imr11n12a
    |> xtime(a: imr11n12a): x2r11n12a
    |> xtime(a: x2r11n12a): x4r11n12a
    |> xtime(a: x4r11n12a): x8r11n12a
    |> sread(idx: 5): imr11n12b
    |> xtime(a: imr11n12b): x2r11n12b
    |> xtime(a: x2r11n12b): x4r11n12b
    |> xtime(a: x4r11n12b): x8r11n12b
    |> sread(idx: 6): imr11n12c
    |> xtime(a: imr11n12c): x2r11n12c
    |> xtime(a: x2r11n12c): x4r11n12c
    |> xtime(a: x4r11n12c): x8r11n12c
    |> sread(idx: 7): imr11n12d
    |> xtime(a: imr11n12d): x2r11n12d
    |> xtime(a: x2r11n12d): x4r11n12d
    |> xtime(a: x4r11n12d): x8r11n12d
    |> idv(v: x8r11n12a ^ x4r11n12a ^ x2r11n12a ^ x8r11n12b ^ x2r11n12b ^ imr11n12b ^ x8r11n12c ^ x4r11n12c ^ imr11n12c ^ x8r11n12d ^ imr11n12d): yr11n120
    |> idv(v: x8r11n12a ^ imr11n12a ^ x8r11n12b ^ x4r11n12b ^ x2r11n12b ^ x8r11n12c ^ x2r11n12c ^ imr11n12c ^ x8r11n12d ^ x4r11n12d ^ imr11n12d): yr11n121
    |> idv(v: x8r11n12a ^ x4r11n12a ^ imr11n12a ^ x8r11n12b ^ imr11n12b ^ x8r11n12c ^ x4r11n12c ^ x2r11n12c ^ x8r11n12d ^ x2r11n12d ^ imr11n12d): yr11n122
    |> idv(v: x8r11n12a ^ x2r11n12a ^ imr11n12a ^ x8r11n12b ^ x4r11n12b ^ imr11n12b ^ x8r11n12c ^ imr11n12c ^ x8r11n12d ^ x4r11n12d ^ x2r11n12d): yr11n123
    |> std/grid:stored { st[4].v: yr11n120, st[5].v: yr11n121, st[6].v: yr11n122, st[7].v: yr11n123 }
    |> sread(idx: 8): imr12n12a
    |> xtime(a: imr12n12a): x2r12n12a
    |> xtime(a: x2r12n12a): x4r12n12a
    |> xtime(a: x4r12n12a): x8r12n12a
    |> sread(idx: 9): imr12n12b
    |> xtime(a: imr12n12b): x2r12n12b
    |> xtime(a: x2r12n12b): x4r12n12b
    |> xtime(a: x4r12n12b): x8r12n12b
    |> sread(idx: 10): imr12n12c
    |> xtime(a: imr12n12c): x2r12n12c
    |> xtime(a: x2r12n12c): x4r12n12c
    |> xtime(a: x4r12n12c): x8r12n12c
    |> sread(idx: 11): imr12n12d
    |> xtime(a: imr12n12d): x2r12n12d
    |> xtime(a: x2r12n12d): x4r12n12d
    |> xtime(a: x4r12n12d): x8r12n12d
    |> idv(v: x8r12n12a ^ x4r12n12a ^ x2r12n12a ^ x8r12n12b ^ x2r12n12b ^ imr12n12b ^ x8r12n12c ^ x4r12n12c ^ imr12n12c ^ x8r12n12d ^ imr12n12d): yr12n120
    |> idv(v: x8r12n12a ^ imr12n12a ^ x8r12n12b ^ x4r12n12b ^ x2r12n12b ^ x8r12n12c ^ x2r12n12c ^ imr12n12c ^ x8r12n12d ^ x4r12n12d ^ imr12n12d): yr12n121
    |> idv(v: x8r12n12a ^ x4r12n12a ^ imr12n12a ^ x8r12n12b ^ imr12n12b ^ x8r12n12c ^ x4r12n12c ^ x2r12n12c ^ x8r12n12d ^ x2r12n12d ^ imr12n12d): yr12n122
    |> idv(v: x8r12n12a ^ x2r12n12a ^ imr12n12a ^ x8r12n12b ^ x4r12n12b ^ imr12n12b ^ x8r12n12c ^ imr12n12c ^ x8r12n12d ^ x4r12n12d ^ x2r12n12d): yr12n123
    |> std/grid:stored { st[8].v: yr12n120, st[9].v: yr12n121, st[10].v: yr12n122, st[11].v: yr12n123 }
    |> sread(idx: 12): imr13n12a
    |> xtime(a: imr13n12a): x2r13n12a
    |> xtime(a: x2r13n12a): x4r13n12a
    |> xtime(a: x4r13n12a): x8r13n12a
    |> sread(idx: 13): imr13n12b
    |> xtime(a: imr13n12b): x2r13n12b
    |> xtime(a: x2r13n12b): x4r13n12b
    |> xtime(a: x4r13n12b): x8r13n12b
    |> sread(idx: 14): imr13n12c
    |> xtime(a: imr13n12c): x2r13n12c
    |> xtime(a: x2r13n12c): x4r13n12c
    |> xtime(a: x4r13n12c): x8r13n12c
    |> sread(idx: 15): imr13n12d
    |> xtime(a: imr13n12d): x2r13n12d
    |> xtime(a: x2r13n12d): x4r13n12d
    |> xtime(a: x4r13n12d): x8r13n12d
    |> idv(v: x8r13n12a ^ x4r13n12a ^ x2r13n12a ^ x8r13n12b ^ x2r13n12b ^ imr13n12b ^ x8r13n12c ^ x4r13n12c ^ imr13n12c ^ x8r13n12d ^ imr13n12d): yr13n120
    |> idv(v: x8r13n12a ^ imr13n12a ^ x8r13n12b ^ x4r13n12b ^ x2r13n12b ^ x8r13n12c ^ x2r13n12c ^ imr13n12c ^ x8r13n12d ^ x4r13n12d ^ imr13n12d): yr13n121
    |> idv(v: x8r13n12a ^ x4r13n12a ^ imr13n12a ^ x8r13n12b ^ imr13n12b ^ x8r13n12c ^ x4r13n12c ^ x2r13n12c ^ x8r13n12d ^ x2r13n12d ^ imr13n12d): yr13n122
    |> idv(v: x8r13n12a ^ x2r13n12a ^ imr13n12a ^ x8r13n12b ^ x4r13n12b ^ imr13n12b ^ x8r13n12c ^ imr13n12c ^ x8r13n12d ^ x4r13n12d ^ x2r13n12d): yr13n123
    |> std/grid:stored { st[12].v: yr13n120, st[13].v: yr13n121, st[14].v: yr13n122, st[15].v: yr13n123 }
    |> sread(idx: 13): ww12r113
    |> sread(idx: 9): ww12r19
    |> sread(idx: 5): ww12r15
    |> sread(idx: 1): ww12r11
    |> sread(idx: 2): ww12r12
    |> sread(idx: 10): ww12r110
    |> sread(idx: 6): ww12r16
    |> sread(idx: 14): ww12r114
    |> sread(idx: 3): ww12r13
    |> sread(idx: 7): ww12r17
    |> sread(idx: 11): ww12r111
    |> sread(idx: 15): ww12r115
    |> std/grid:stored { st[1].v: ww12r113, st[5].v: ww12r11, st[9].v: ww12r15, st[13].v: ww12r19, st[2].v: ww12r110, st[6].v: ww12r114, st[10].v: ww12r12, st[14].v: ww12r16, st[3].v: ww12r17, st[7].v: ww12r111, st[11].v: ww12r115, st[15].v: ww12r13 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs1n130
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs1n131
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs1n132
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs1n133
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs1n134
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs1n135
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs1n136
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs1n137
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs1n138
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs1n139
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs1n1310
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs1n1311
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs1n1312
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs1n1313
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs1n1314
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs1n1315
    |> std/grid:stored { st[0].v: isbs1n130 , st[1].v: isbs1n131 , st[2].v: isbs1n132 , st[3].v: isbs1n133 , st[4].v: isbs1n134 , st[5].v: isbs1n135 , st[6].v: isbs1n136 , st[7].v: isbs1n137 , st[8].v: isbs1n138 , st[9].v: isbs1n139 , st[10].v: isbs1n1310 , st[11].v: isbs1n1311 , st[12].v: isbs1n1312 , st[13].v: isbs1n1313 , st[14].v: isbs1n1314 , st[15].v: isbs1n1315 }
    |> sread(idx: 0): akfin130
    |> sread(idx: 1): akfin131
    |> sread(idx: 2): akfin132
    |> sread(idx: 3): akfin133
    |> sread(idx: 4): akfin134
    |> sread(idx: 5): akfin135
    |> sread(idx: 6): akfin136
    |> sread(idx: 7): akfin137
    |> sread(idx: 8): akfin138
    |> sread(idx: 9): akfin139
    |> sread(idx: 10): akfin1310
    |> sread(idx: 11): akfin1311
    |> sread(idx: 12): akfin1312
    |> sread(idx: 13): akfin1313
    |> sread(idx: 14): akfin1314
    |> sread(idx: 15): akfin1315
    |> std/grid:stored { st[0].v: akfin130 ^ rk[0].v , st[1].v: akfin131 ^ rk[1].v , st[2].v: akfin132 ^ rk[2].v , st[3].v: akfin133 ^ rk[3].v , st[4].v: akfin134 ^ rk[4].v , st[5].v: akfin135 ^ rk[5].v , st[6].v: akfin136 ^ rk[6].v , st[7].v: akfin137 ^ rk[7].v , st[8].v: akfin138 ^ rk[8].v , st[9].v: akfin139 ^ rk[9].v , st[10].v: akfin1310 ^ rk[10].v , st[11].v: akfin1311 ^ rk[11].v , st[12].v: akfin1312 ^ rk[12].v , st[13].v: akfin1313 ^ rk[13].v , st[14].v: akfin1314 ^ rk[14].v , st[15].v: akfin1315 ^ rk[15].v }
    |> ret0(): _ -> 0
// byte -> 2 hex chars at hx[pos],hx[pos+1]
pub tor hexb { v: u32, pos: i64 } -> i64
hexb = idv(v: (v >> @as(u5, 4)) & 15): hi
|> idv(v: v & 15): lo
|> std/grid:stored { hx[@as(usize, @intCast(pos))].b: hexv[@as(usize, @intCast(hi))].b, hx[@as(usize, @intCast(pos + 1))].b: hexv[@as(usize, @intCast(lo))].b }
|> ret0(): _ -> 0

// hxout — encode st[0..15] -> hx[0..31]
pub tor hxout {} -> i64
hxout = hexb(v: st[0].v, pos: 0): _
|> hexb(v: st[1].v, pos: 2): _
|> hexb(v: st[2].v, pos: 4): _
|> hexb(v: st[3].v, pos: 6): _
|> hexb(v: st[4].v, pos: 8): _
|> hexb(v: st[5].v, pos: 10): _
|> hexb(v: st[6].v, pos: 12): _
|> hexb(v: st[7].v, pos: 14): _
|> hexb(v: st[8].v, pos: 16): _
|> hexb(v: st[9].v, pos: 18): _
|> hexb(v: st[10].v, pos: 20): _
|> hexb(v: st[11].v, pos: 22): _
|> hexb(v: st[12].v, pos: 24): _
|> hexb(v: st[13].v, pos: 26): _
|> hexb(v: st[14].v, pos: 28): _
|> hexb(v: st[15].v, pos: 30): _
|> ret0(): _ -> 0

// keyfill — rk[0..15] = key bytes 0..15 (AES-128 key = i)
pub tor keyfill { k: i64 } -> i64
keyfill = if(k >= 24)
| then -> 0
| else
    |> std/grid:stored { rk[@as(usize, @intCast(k))].v: @as(u32, @intCast(k)) }
    |> keyfill(k: k + 1): q -> q

// blkfill — st[0..15] = block bytes i*17
pub tor blkfill { k: i64 } -> i64
blkfill = if(k >= 16)
| then -> 0
| else
    |> std/grid:stored { st[@as(usize, @intCast(k))].v: @as(u32, @intCast(k * 17)) }
    |> blkfill(k: k + 1): q -> q

// driver
std/grid:stored { hexv[0].b: 48, hexv[1].b: 49, hexv[2].b: 50, hexv[3].b: 51, hexv[4].b: 52, hexv[5].b: 53, hexv[6].b: 54, hexv[7].b: 55 }
|> std/grid:stored { hexv[8].b: 56, hexv[9].b: 57, hexv[10].b: 97, hexv[11].b: 98, hexv[12].b: 99, hexv[13].b: 100, hexv[14].b: 101, hexv[15].b: 102 }
|> std/grid:stored { sbox[0].v: 99, sbox[1].v: 124, sbox[2].v: 119, sbox[3].v: 123, sbox[4].v: 242, sbox[5].v: 107, sbox[6].v: 111, sbox[7].v: 197, sbox[8].v: 48, sbox[9].v: 1, sbox[10].v: 103, sbox[11].v: 43, sbox[12].v: 254, sbox[13].v: 215, sbox[14].v: 171, sbox[15].v: 118 }
|> std/grid:stored { sbox[16].v: 202, sbox[17].v: 130, sbox[18].v: 201, sbox[19].v: 125, sbox[20].v: 250, sbox[21].v: 89, sbox[22].v: 71, sbox[23].v: 240, sbox[24].v: 173, sbox[25].v: 212, sbox[26].v: 162, sbox[27].v: 175, sbox[28].v: 156, sbox[29].v: 164, sbox[30].v: 114, sbox[31].v: 192 }
|> std/grid:stored { sbox[32].v: 183, sbox[33].v: 253, sbox[34].v: 147, sbox[35].v: 38, sbox[36].v: 54, sbox[37].v: 63, sbox[38].v: 247, sbox[39].v: 204, sbox[40].v: 52, sbox[41].v: 165, sbox[42].v: 229, sbox[43].v: 241, sbox[44].v: 113, sbox[45].v: 216, sbox[46].v: 49, sbox[47].v: 21 }
|> std/grid:stored { sbox[48].v: 4, sbox[49].v: 199, sbox[50].v: 35, sbox[51].v: 195, sbox[52].v: 24, sbox[53].v: 150, sbox[54].v: 5, sbox[55].v: 154, sbox[56].v: 7, sbox[57].v: 18, sbox[58].v: 128, sbox[59].v: 226, sbox[60].v: 235, sbox[61].v: 39, sbox[62].v: 178, sbox[63].v: 117 }
|> std/grid:stored { sbox[64].v: 9, sbox[65].v: 131, sbox[66].v: 44, sbox[67].v: 26, sbox[68].v: 27, sbox[69].v: 110, sbox[70].v: 90, sbox[71].v: 160, sbox[72].v: 82, sbox[73].v: 59, sbox[74].v: 214, sbox[75].v: 179, sbox[76].v: 41, sbox[77].v: 227, sbox[78].v: 47, sbox[79].v: 132 }
|> std/grid:stored { sbox[80].v: 83, sbox[81].v: 209, sbox[82].v: 0, sbox[83].v: 237, sbox[84].v: 32, sbox[85].v: 252, sbox[86].v: 177, sbox[87].v: 91, sbox[88].v: 106, sbox[89].v: 203, sbox[90].v: 190, sbox[91].v: 57, sbox[92].v: 74, sbox[93].v: 76, sbox[94].v: 88, sbox[95].v: 207 }
|> std/grid:stored { sbox[96].v: 208, sbox[97].v: 239, sbox[98].v: 170, sbox[99].v: 251, sbox[100].v: 67, sbox[101].v: 77, sbox[102].v: 51, sbox[103].v: 133, sbox[104].v: 69, sbox[105].v: 249, sbox[106].v: 2, sbox[107].v: 127, sbox[108].v: 80, sbox[109].v: 60, sbox[110].v: 159, sbox[111].v: 168 }
|> std/grid:stored { sbox[112].v: 81, sbox[113].v: 163, sbox[114].v: 64, sbox[115].v: 143, sbox[116].v: 146, sbox[117].v: 157, sbox[118].v: 56, sbox[119].v: 245, sbox[120].v: 188, sbox[121].v: 182, sbox[122].v: 218, sbox[123].v: 33, sbox[124].v: 16, sbox[125].v: 255, sbox[126].v: 243, sbox[127].v: 210 }
|> std/grid:stored { sbox[128].v: 205, sbox[129].v: 12, sbox[130].v: 19, sbox[131].v: 236, sbox[132].v: 95, sbox[133].v: 151, sbox[134].v: 68, sbox[135].v: 23, sbox[136].v: 196, sbox[137].v: 167, sbox[138].v: 126, sbox[139].v: 61, sbox[140].v: 100, sbox[141].v: 93, sbox[142].v: 25, sbox[143].v: 115 }
|> std/grid:stored { sbox[144].v: 96, sbox[145].v: 129, sbox[146].v: 79, sbox[147].v: 220, sbox[148].v: 34, sbox[149].v: 42, sbox[150].v: 144, sbox[151].v: 136, sbox[152].v: 70, sbox[153].v: 238, sbox[154].v: 184, sbox[155].v: 20, sbox[156].v: 222, sbox[157].v: 94, sbox[158].v: 11, sbox[159].v: 219 }
|> std/grid:stored { sbox[160].v: 224, sbox[161].v: 50, sbox[162].v: 58, sbox[163].v: 10, sbox[164].v: 73, sbox[165].v: 6, sbox[166].v: 36, sbox[167].v: 92, sbox[168].v: 194, sbox[169].v: 211, sbox[170].v: 172, sbox[171].v: 98, sbox[172].v: 145, sbox[173].v: 149, sbox[174].v: 228, sbox[175].v: 121 }
|> std/grid:stored { sbox[176].v: 231, sbox[177].v: 200, sbox[178].v: 55, sbox[179].v: 109, sbox[180].v: 141, sbox[181].v: 213, sbox[182].v: 78, sbox[183].v: 169, sbox[184].v: 108, sbox[185].v: 86, sbox[186].v: 244, sbox[187].v: 234, sbox[188].v: 101, sbox[189].v: 122, sbox[190].v: 174, sbox[191].v: 8 }
|> std/grid:stored { sbox[192].v: 186, sbox[193].v: 120, sbox[194].v: 37, sbox[195].v: 46, sbox[196].v: 28, sbox[197].v: 166, sbox[198].v: 180, sbox[199].v: 198, sbox[200].v: 232, sbox[201].v: 221, sbox[202].v: 116, sbox[203].v: 31, sbox[204].v: 75, sbox[205].v: 189, sbox[206].v: 139, sbox[207].v: 138 }
|> std/grid:stored { sbox[208].v: 112, sbox[209].v: 62, sbox[210].v: 181, sbox[211].v: 102, sbox[212].v: 72, sbox[213].v: 3, sbox[214].v: 246, sbox[215].v: 14, sbox[216].v: 97, sbox[217].v: 53, sbox[218].v: 87, sbox[219].v: 185, sbox[220].v: 134, sbox[221].v: 193, sbox[222].v: 29, sbox[223].v: 158 }
|> std/grid:stored { sbox[224].v: 225, sbox[225].v: 248, sbox[226].v: 152, sbox[227].v: 17, sbox[228].v: 105, sbox[229].v: 217, sbox[230].v: 142, sbox[231].v: 148, sbox[232].v: 155, sbox[233].v: 30, sbox[234].v: 135, sbox[235].v: 233, sbox[236].v: 206, sbox[237].v: 85, sbox[238].v: 40, sbox[239].v: 223 }
|> std/grid:stored { sbox[240].v: 140, sbox[241].v: 161, sbox[242].v: 137, sbox[243].v: 13, sbox[244].v: 191, sbox[245].v: 230, sbox[246].v: 66, sbox[247].v: 104, sbox[248].v: 65, sbox[249].v: 153, sbox[250].v: 45, sbox[251].v: 15, sbox[252].v: 176, sbox[253].v: 84, sbox[254].v: 187, sbox[255].v: 22 }
|> keyfill(k: 0): _
|> invfill(i: 0): _
|> ekword(isrot: 1, i: 6, rcv: 1): _
|> ekword(isrot: 0, i: 7, rcv: 1): _
|> ekword(isrot: 0, i: 8, rcv: 1): _
|> ekword(isrot: 0, i: 9, rcv: 1): _
|> ekword(isrot: 0, i: 10, rcv: 1): _
|> ekword(isrot: 0, i: 11, rcv: 1): _
|> ekword(isrot: 1, i: 12, rcv: 2): _
|> ekword(isrot: 0, i: 13, rcv: 2): _
|> ekword(isrot: 0, i: 14, rcv: 2): _
|> ekword(isrot: 0, i: 15, rcv: 2): _
|> ekword(isrot: 0, i: 16, rcv: 2): _
|> ekword(isrot: 0, i: 17, rcv: 2): _
|> ekword(isrot: 1, i: 18, rcv: 4): _
|> ekword(isrot: 0, i: 19, rcv: 4): _
|> ekword(isrot: 0, i: 20, rcv: 4): _
|> ekword(isrot: 0, i: 21, rcv: 4): _
|> ekword(isrot: 0, i: 22, rcv: 4): _
|> ekword(isrot: 0, i: 23, rcv: 4): _
|> ekword(isrot: 1, i: 24, rcv: 8): _
|> ekword(isrot: 0, i: 25, rcv: 8): _
|> ekword(isrot: 0, i: 26, rcv: 8): _
|> ekword(isrot: 0, i: 27, rcv: 8): _
|> ekword(isrot: 0, i: 28, rcv: 8): _
|> ekword(isrot: 0, i: 29, rcv: 8): _
|> ekword(isrot: 1, i: 30, rcv: 16): _
|> ekword(isrot: 0, i: 31, rcv: 16): _
|> ekword(isrot: 0, i: 32, rcv: 16): _
|> ekword(isrot: 0, i: 33, rcv: 16): _
|> ekword(isrot: 0, i: 34, rcv: 16): _
|> ekword(isrot: 0, i: 35, rcv: 16): _
|> ekword(isrot: 1, i: 36, rcv: 32): _
|> ekword(isrot: 0, i: 37, rcv: 32): _
|> ekword(isrot: 0, i: 38, rcv: 32): _
|> ekword(isrot: 0, i: 39, rcv: 32): _
|> ekword(isrot: 0, i: 40, rcv: 32): _
|> ekword(isrot: 0, i: 41, rcv: 32): _
|> ekword(isrot: 1, i: 42, rcv: 64): _
|> ekword(isrot: 0, i: 43, rcv: 64): _
|> ekword(isrot: 0, i: 44, rcv: 64): _
|> ekword(isrot: 0, i: 45, rcv: 64): _
|> ekword(isrot: 0, i: 46, rcv: 64): _
|> ekword(isrot: 0, i: 47, rcv: 64): _
|> ekword(isrot: 1, i: 48, rcv: 128): _
|> ekword(isrot: 0, i: 49, rcv: 128): _
|> ekword(isrot: 0, i: 50, rcv: 128): _
|> ekword(isrot: 0, i: 51, rcv: 128): _
|> blkfill(k: 0): _
|> for(0..100000)
    ! each _
        |> aesdec(): _
    | done
|> hxout(): _
|> std/io:print(hxview)

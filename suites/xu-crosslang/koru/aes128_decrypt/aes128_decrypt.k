import std/io
import std/grid
import std/store

std/grid:new(sbox, size: 256) { v: 0[u32] }
std/grid:new(inv, size: 256) { v: 0[u32] }
std/grid:new(rk, size: 176) { v: 0[u32] }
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
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4))].v): b0
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4 + 1))].v): b1
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4 + 2))].v): b2
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4 + 3))].v): b3
    |> std/grid:stored { rk[@as(usize, @intCast(i * 4))].v: b0 ^ nt0, rk[@as(usize, @intCast(i * 4 + 1))].v: b1 ^ sb2, rk[@as(usize, @intCast(i * 4 + 2))].v: b2 ^ sb3, rk[@as(usize, @intCast(i * 4 + 3))].v: b3 ^ sb0 }
    |> ret0(): _ -> 0
| else
    // plain path: t = last word bytes, xor into base
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4))].v): t0
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 1))].v): t1
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 2))].v): t2
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 3))].v): t3
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4))].v): b0
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4 + 1))].v): b1
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4 + 2))].v): b2
    |> idv(v: rk[@as(usize, @intCast((i - 4) * 4 + 3))].v): b3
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
    |> sread(idx: 0): aki0
    |> sread(idx: 1): aki1
    |> sread(idx: 2): aki2
    |> sread(idx: 3): aki3
    |> sread(idx: 4): aki4
    |> sread(idx: 5): aki5
    |> sread(idx: 6): aki6
    |> sread(idx: 7): aki7
    |> sread(idx: 8): aki8
    |> sread(idx: 9): aki9
    |> sread(idx: 10): aki10
    |> sread(idx: 11): aki11
    |> sread(idx: 12): aki12
    |> sread(idx: 13): aki13
    |> sread(idx: 14): aki14
    |> sread(idx: 15): aki15
    |> std/grid:stored { st[0].v: aki0 ^ rk[160].v , st[1].v: aki1 ^ rk[161].v , st[2].v: aki2 ^ rk[162].v , st[3].v: aki3 ^ rk[163].v , st[4].v: aki4 ^ rk[164].v , st[5].v: aki5 ^ rk[165].v , st[6].v: aki6 ^ rk[166].v , st[7].v: aki7 ^ rk[167].v , st[8].v: aki8 ^ rk[168].v , st[9].v: aki9 ^ rk[169].v , st[10].v: aki10 ^ rk[170].v , st[11].v: aki11 ^ rk[171].v , st[12].v: aki12 ^ rk[172].v , st[13].v: aki13 ^ rk[173].v , st[14].v: aki14 ^ rk[174].v , st[15].v: aki15 ^ rk[175].v }
    |> sread(idx: 13): ws013
    |> sread(idx: 9): ws09
    |> sread(idx: 5): ws05
    |> sread(idx: 1): ws01
    |> sread(idx: 2): ws02
    |> sread(idx: 10): ws010
    |> sread(idx: 6): ws06
    |> sread(idx: 14): ws014
    |> sread(idx: 3): ws03
    |> sread(idx: 7): ws07
    |> sread(idx: 11): ws011
    |> sread(idx: 15): ws015
    |> std/grid:stored { st[1].v: ws013, st[5].v: ws01, st[9].v: ws05, st[13].v: ws09, st[2].v: ws010, st[6].v: ws014, st[10].v: ws02, st[14].v: ws06, st[3].v: ws07, st[7].v: ws011, st[11].v: ws015, st[15].v: ws03 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isba0
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isba1
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isba2
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isba3
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isba4
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isba5
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isba6
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isba7
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isba8
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isba9
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isba10
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isba11
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isba12
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isba13
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isba14
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isba15
    |> std/grid:stored { st[0].v: isba0 , st[1].v: isba1 , st[2].v: isba2 , st[3].v: isba3 , st[4].v: isba4 , st[5].v: isba5 , st[6].v: isba6 , st[7].v: isba7 , st[8].v: isba8 , st[9].v: isba9 , st[10].v: isba10 , st[11].v: isba11 , st[12].v: isba12 , st[13].v: isba13 , st[14].v: isba14 , st[15].v: isba15 }
    |> sread(idx: 0): aki90
    |> sread(idx: 1): aki91
    |> sread(idx: 2): aki92
    |> sread(idx: 3): aki93
    |> sread(idx: 4): aki94
    |> sread(idx: 5): aki95
    |> sread(idx: 6): aki96
    |> sread(idx: 7): aki97
    |> sread(idx: 8): aki98
    |> sread(idx: 9): aki99
    |> sread(idx: 10): aki910
    |> sread(idx: 11): aki911
    |> sread(idx: 12): aki912
    |> sread(idx: 13): aki913
    |> sread(idx: 14): aki914
    |> sread(idx: 15): aki915
    |> std/grid:stored { st[0].v: aki90 ^ rk[144].v , st[1].v: aki91 ^ rk[145].v , st[2].v: aki92 ^ rk[146].v , st[3].v: aki93 ^ rk[147].v , st[4].v: aki94 ^ rk[148].v , st[5].v: aki95 ^ rk[149].v , st[6].v: aki96 ^ rk[150].v , st[7].v: aki97 ^ rk[151].v , st[8].v: aki98 ^ rk[152].v , st[9].v: aki99 ^ rk[153].v , st[10].v: aki910 ^ rk[154].v , st[11].v: aki911 ^ rk[155].v , st[12].v: aki912 ^ rk[156].v , st[13].v: aki913 ^ rk[157].v , st[14].v: aki914 ^ rk[158].v , st[15].v: aki915 ^ rk[159].v }
    |> sread(idx: 0): imi9aa
    |> xtime(a: imi9aa): x2i9aa
    |> xtime(a: x2i9aa): x4i9aa
    |> xtime(a: x4i9aa): x8i9aa
    |> sread(idx: 1): imi9ab
    |> xtime(a: imi9ab): x2i9ab
    |> xtime(a: x2i9ab): x4i9ab
    |> xtime(a: x4i9ab): x8i9ab
    |> sread(idx: 2): imi9ac
    |> xtime(a: imi9ac): x2i9ac
    |> xtime(a: x2i9ac): x4i9ac
    |> xtime(a: x4i9ac): x8i9ac
    |> sread(idx: 3): imi9ad
    |> xtime(a: imi9ad): x2i9ad
    |> xtime(a: x2i9ad): x4i9ad
    |> xtime(a: x4i9ad): x8i9ad
    |> idv(v: x8i9aa ^ x4i9aa ^ x2i9aa ^ x8i9ab ^ x2i9ab ^ imi9ab ^ x8i9ac ^ x4i9ac ^ imi9ac ^ x8i9ad ^ imi9ad): yi9a0
    |> idv(v: x8i9aa ^ imi9aa ^ x8i9ab ^ x4i9ab ^ x2i9ab ^ x8i9ac ^ x2i9ac ^ imi9ac ^ x8i9ad ^ x4i9ad ^ imi9ad): yi9a1
    |> idv(v: x8i9aa ^ x4i9aa ^ imi9aa ^ x8i9ab ^ imi9ab ^ x8i9ac ^ x4i9ac ^ x2i9ac ^ x8i9ad ^ x2i9ad ^ imi9ad): yi9a2
    |> idv(v: x8i9aa ^ x2i9aa ^ imi9aa ^ x8i9ab ^ x4i9ab ^ imi9ab ^ x8i9ac ^ imi9ac ^ x8i9ad ^ x4i9ad ^ x2i9ad): yi9a3
    |> std/grid:stored { st[0].v: yi9a0, st[1].v: yi9a1, st[2].v: yi9a2, st[3].v: yi9a3 }
    |> sread(idx: 4): imi9ba
    |> xtime(a: imi9ba): x2i9ba
    |> xtime(a: x2i9ba): x4i9ba
    |> xtime(a: x4i9ba): x8i9ba
    |> sread(idx: 5): imi9bb
    |> xtime(a: imi9bb): x2i9bb
    |> xtime(a: x2i9bb): x4i9bb
    |> xtime(a: x4i9bb): x8i9bb
    |> sread(idx: 6): imi9bc
    |> xtime(a: imi9bc): x2i9bc
    |> xtime(a: x2i9bc): x4i9bc
    |> xtime(a: x4i9bc): x8i9bc
    |> sread(idx: 7): imi9bd
    |> xtime(a: imi9bd): x2i9bd
    |> xtime(a: x2i9bd): x4i9bd
    |> xtime(a: x4i9bd): x8i9bd
    |> idv(v: x8i9ba ^ x4i9ba ^ x2i9ba ^ x8i9bb ^ x2i9bb ^ imi9bb ^ x8i9bc ^ x4i9bc ^ imi9bc ^ x8i9bd ^ imi9bd): yi9b0
    |> idv(v: x8i9ba ^ imi9ba ^ x8i9bb ^ x4i9bb ^ x2i9bb ^ x8i9bc ^ x2i9bc ^ imi9bc ^ x8i9bd ^ x4i9bd ^ imi9bd): yi9b1
    |> idv(v: x8i9ba ^ x4i9ba ^ imi9ba ^ x8i9bb ^ imi9bb ^ x8i9bc ^ x4i9bc ^ x2i9bc ^ x8i9bd ^ x2i9bd ^ imi9bd): yi9b2
    |> idv(v: x8i9ba ^ x2i9ba ^ imi9ba ^ x8i9bb ^ x4i9bb ^ imi9bb ^ x8i9bc ^ imi9bc ^ x8i9bd ^ x4i9bd ^ x2i9bd): yi9b3
    |> std/grid:stored { st[4].v: yi9b0, st[5].v: yi9b1, st[6].v: yi9b2, st[7].v: yi9b3 }
    |> sread(idx: 8): imi9ca
    |> xtime(a: imi9ca): x2i9ca
    |> xtime(a: x2i9ca): x4i9ca
    |> xtime(a: x4i9ca): x8i9ca
    |> sread(idx: 9): imi9cb
    |> xtime(a: imi9cb): x2i9cb
    |> xtime(a: x2i9cb): x4i9cb
    |> xtime(a: x4i9cb): x8i9cb
    |> sread(idx: 10): imi9cc
    |> xtime(a: imi9cc): x2i9cc
    |> xtime(a: x2i9cc): x4i9cc
    |> xtime(a: x4i9cc): x8i9cc
    |> sread(idx: 11): imi9cd
    |> xtime(a: imi9cd): x2i9cd
    |> xtime(a: x2i9cd): x4i9cd
    |> xtime(a: x4i9cd): x8i9cd
    |> idv(v: x8i9ca ^ x4i9ca ^ x2i9ca ^ x8i9cb ^ x2i9cb ^ imi9cb ^ x8i9cc ^ x4i9cc ^ imi9cc ^ x8i9cd ^ imi9cd): yi9c0
    |> idv(v: x8i9ca ^ imi9ca ^ x8i9cb ^ x4i9cb ^ x2i9cb ^ x8i9cc ^ x2i9cc ^ imi9cc ^ x8i9cd ^ x4i9cd ^ imi9cd): yi9c1
    |> idv(v: x8i9ca ^ x4i9ca ^ imi9ca ^ x8i9cb ^ imi9cb ^ x8i9cc ^ x4i9cc ^ x2i9cc ^ x8i9cd ^ x2i9cd ^ imi9cd): yi9c2
    |> idv(v: x8i9ca ^ x2i9ca ^ imi9ca ^ x8i9cb ^ x4i9cb ^ imi9cb ^ x8i9cc ^ imi9cc ^ x8i9cd ^ x4i9cd ^ x2i9cd): yi9c3
    |> std/grid:stored { st[8].v: yi9c0, st[9].v: yi9c1, st[10].v: yi9c2, st[11].v: yi9c3 }
    |> sread(idx: 12): imi9da
    |> xtime(a: imi9da): x2i9da
    |> xtime(a: x2i9da): x4i9da
    |> xtime(a: x4i9da): x8i9da
    |> sread(idx: 13): imi9db
    |> xtime(a: imi9db): x2i9db
    |> xtime(a: x2i9db): x4i9db
    |> xtime(a: x4i9db): x8i9db
    |> sread(idx: 14): imi9dc
    |> xtime(a: imi9dc): x2i9dc
    |> xtime(a: x2i9dc): x4i9dc
    |> xtime(a: x4i9dc): x8i9dc
    |> sread(idx: 15): imi9dd
    |> xtime(a: imi9dd): x2i9dd
    |> xtime(a: x2i9dd): x4i9dd
    |> xtime(a: x4i9dd): x8i9dd
    |> idv(v: x8i9da ^ x4i9da ^ x2i9da ^ x8i9db ^ x2i9db ^ imi9db ^ x8i9dc ^ x4i9dc ^ imi9dc ^ x8i9dd ^ imi9dd): yi9d0
    |> idv(v: x8i9da ^ imi9da ^ x8i9db ^ x4i9db ^ x2i9db ^ x8i9dc ^ x2i9dc ^ imi9dc ^ x8i9dd ^ x4i9dd ^ imi9dd): yi9d1
    |> idv(v: x8i9da ^ x4i9da ^ imi9da ^ x8i9db ^ imi9db ^ x8i9dc ^ x4i9dc ^ x2i9dc ^ x8i9dd ^ x2i9dd ^ imi9dd): yi9d2
    |> idv(v: x8i9da ^ x2i9da ^ imi9da ^ x8i9db ^ x4i9db ^ imi9db ^ x8i9dc ^ imi9dc ^ x8i9dd ^ x4i9dd ^ x2i9dd): yi9d3
    |> std/grid:stored { st[12].v: yi9d0, st[13].v: yi9d1, st[14].v: yi9d2, st[15].v: yi9d3 }
    |> sread(idx: 13): ws113
    |> sread(idx: 9): ws19
    |> sread(idx: 5): ws15
    |> sread(idx: 1): ws11
    |> sread(idx: 2): ws12
    |> sread(idx: 10): ws110
    |> sread(idx: 6): ws16
    |> sread(idx: 14): ws114
    |> sread(idx: 3): ws13
    |> sread(idx: 7): ws17
    |> sread(idx: 11): ws111
    |> sread(idx: 15): ws115
    |> std/grid:stored { st[1].v: ws113, st[5].v: ws11, st[9].v: ws15, st[13].v: ws19, st[2].v: ws110, st[6].v: ws114, st[10].v: ws12, st[14].v: ws16, st[3].v: ws17, st[7].v: ws111, st[11].v: ws115, st[15].v: ws13 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbb0
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbb1
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbb2
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbb3
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbb4
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbb5
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbb6
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbb7
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbb8
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbb9
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbb10
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbb11
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbb12
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbb13
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbb14
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbb15
    |> std/grid:stored { st[0].v: isbb0 , st[1].v: isbb1 , st[2].v: isbb2 , st[3].v: isbb3 , st[4].v: isbb4 , st[5].v: isbb5 , st[6].v: isbb6 , st[7].v: isbb7 , st[8].v: isbb8 , st[9].v: isbb9 , st[10].v: isbb10 , st[11].v: isbb11 , st[12].v: isbb12 , st[13].v: isbb13 , st[14].v: isbb14 , st[15].v: isbb15 }
    |> sread(idx: 0): akr80
    |> sread(idx: 1): akr81
    |> sread(idx: 2): akr82
    |> sread(idx: 3): akr83
    |> sread(idx: 4): akr84
    |> sread(idx: 5): akr85
    |> sread(idx: 6): akr86
    |> sread(idx: 7): akr87
    |> sread(idx: 8): akr88
    |> sread(idx: 9): akr89
    |> sread(idx: 10): akr810
    |> sread(idx: 11): akr811
    |> sread(idx: 12): akr812
    |> sread(idx: 13): akr813
    |> sread(idx: 14): akr814
    |> sread(idx: 15): akr815
    |> std/grid:stored { st[0].v: akr80 ^ rk[128].v , st[1].v: akr81 ^ rk[129].v , st[2].v: akr82 ^ rk[130].v , st[3].v: akr83 ^ rk[131].v , st[4].v: akr84 ^ rk[132].v , st[5].v: akr85 ^ rk[133].v , st[6].v: akr86 ^ rk[134].v , st[7].v: akr87 ^ rk[135].v , st[8].v: akr88 ^ rk[136].v , st[9].v: akr89 ^ rk[137].v , st[10].v: akr810 ^ rk[138].v , st[11].v: akr811 ^ rk[139].v , st[12].v: akr812 ^ rk[140].v , st[13].v: akr813 ^ rk[141].v , st[14].v: akr814 ^ rk[142].v , st[15].v: akr815 ^ rk[143].v }
    |> sread(idx: 0): imr8aa
    |> xtime(a: imr8aa): x2r8aa
    |> xtime(a: x2r8aa): x4r8aa
    |> xtime(a: x4r8aa): x8r8aa
    |> sread(idx: 1): imr8ab
    |> xtime(a: imr8ab): x2r8ab
    |> xtime(a: x2r8ab): x4r8ab
    |> xtime(a: x4r8ab): x8r8ab
    |> sread(idx: 2): imr8ac
    |> xtime(a: imr8ac): x2r8ac
    |> xtime(a: x2r8ac): x4r8ac
    |> xtime(a: x4r8ac): x8r8ac
    |> sread(idx: 3): imr8ad
    |> xtime(a: imr8ad): x2r8ad
    |> xtime(a: x2r8ad): x4r8ad
    |> xtime(a: x4r8ad): x8r8ad
    |> idv(v: x8r8aa ^ x4r8aa ^ x2r8aa ^ x8r8ab ^ x2r8ab ^ imr8ab ^ x8r8ac ^ x4r8ac ^ imr8ac ^ x8r8ad ^ imr8ad): yr8a0
    |> idv(v: x8r8aa ^ imr8aa ^ x8r8ab ^ x4r8ab ^ x2r8ab ^ x8r8ac ^ x2r8ac ^ imr8ac ^ x8r8ad ^ x4r8ad ^ imr8ad): yr8a1
    |> idv(v: x8r8aa ^ x4r8aa ^ imr8aa ^ x8r8ab ^ imr8ab ^ x8r8ac ^ x4r8ac ^ x2r8ac ^ x8r8ad ^ x2r8ad ^ imr8ad): yr8a2
    |> idv(v: x8r8aa ^ x2r8aa ^ imr8aa ^ x8r8ab ^ x4r8ab ^ imr8ab ^ x8r8ac ^ imr8ac ^ x8r8ad ^ x4r8ad ^ x2r8ad): yr8a3
    |> std/grid:stored { st[0].v: yr8a0, st[1].v: yr8a1, st[2].v: yr8a2, st[3].v: yr8a3 }
    |> sread(idx: 4): imr8ba
    |> xtime(a: imr8ba): x2r8ba
    |> xtime(a: x2r8ba): x4r8ba
    |> xtime(a: x4r8ba): x8r8ba
    |> sread(idx: 5): imr8bb
    |> xtime(a: imr8bb): x2r8bb
    |> xtime(a: x2r8bb): x4r8bb
    |> xtime(a: x4r8bb): x8r8bb
    |> sread(idx: 6): imr8bc
    |> xtime(a: imr8bc): x2r8bc
    |> xtime(a: x2r8bc): x4r8bc
    |> xtime(a: x4r8bc): x8r8bc
    |> sread(idx: 7): imr8bd
    |> xtime(a: imr8bd): x2r8bd
    |> xtime(a: x2r8bd): x4r8bd
    |> xtime(a: x4r8bd): x8r8bd
    |> idv(v: x8r8ba ^ x4r8ba ^ x2r8ba ^ x8r8bb ^ x2r8bb ^ imr8bb ^ x8r8bc ^ x4r8bc ^ imr8bc ^ x8r8bd ^ imr8bd): yr8b0
    |> idv(v: x8r8ba ^ imr8ba ^ x8r8bb ^ x4r8bb ^ x2r8bb ^ x8r8bc ^ x2r8bc ^ imr8bc ^ x8r8bd ^ x4r8bd ^ imr8bd): yr8b1
    |> idv(v: x8r8ba ^ x4r8ba ^ imr8ba ^ x8r8bb ^ imr8bb ^ x8r8bc ^ x4r8bc ^ x2r8bc ^ x8r8bd ^ x2r8bd ^ imr8bd): yr8b2
    |> idv(v: x8r8ba ^ x2r8ba ^ imr8ba ^ x8r8bb ^ x4r8bb ^ imr8bb ^ x8r8bc ^ imr8bc ^ x8r8bd ^ x4r8bd ^ x2r8bd): yr8b3
    |> std/grid:stored { st[4].v: yr8b0, st[5].v: yr8b1, st[6].v: yr8b2, st[7].v: yr8b3 }
    |> sread(idx: 8): imr8ca
    |> xtime(a: imr8ca): x2r8ca
    |> xtime(a: x2r8ca): x4r8ca
    |> xtime(a: x4r8ca): x8r8ca
    |> sread(idx: 9): imr8cb
    |> xtime(a: imr8cb): x2r8cb
    |> xtime(a: x2r8cb): x4r8cb
    |> xtime(a: x4r8cb): x8r8cb
    |> sread(idx: 10): imr8cc
    |> xtime(a: imr8cc): x2r8cc
    |> xtime(a: x2r8cc): x4r8cc
    |> xtime(a: x4r8cc): x8r8cc
    |> sread(idx: 11): imr8cd
    |> xtime(a: imr8cd): x2r8cd
    |> xtime(a: x2r8cd): x4r8cd
    |> xtime(a: x4r8cd): x8r8cd
    |> idv(v: x8r8ca ^ x4r8ca ^ x2r8ca ^ x8r8cb ^ x2r8cb ^ imr8cb ^ x8r8cc ^ x4r8cc ^ imr8cc ^ x8r8cd ^ imr8cd): yr8c0
    |> idv(v: x8r8ca ^ imr8ca ^ x8r8cb ^ x4r8cb ^ x2r8cb ^ x8r8cc ^ x2r8cc ^ imr8cc ^ x8r8cd ^ x4r8cd ^ imr8cd): yr8c1
    |> idv(v: x8r8ca ^ x4r8ca ^ imr8ca ^ x8r8cb ^ imr8cb ^ x8r8cc ^ x4r8cc ^ x2r8cc ^ x8r8cd ^ x2r8cd ^ imr8cd): yr8c2
    |> idv(v: x8r8ca ^ x2r8ca ^ imr8ca ^ x8r8cb ^ x4r8cb ^ imr8cb ^ x8r8cc ^ imr8cc ^ x8r8cd ^ x4r8cd ^ x2r8cd): yr8c3
    |> std/grid:stored { st[8].v: yr8c0, st[9].v: yr8c1, st[10].v: yr8c2, st[11].v: yr8c3 }
    |> sread(idx: 12): imr8da
    |> xtime(a: imr8da): x2r8da
    |> xtime(a: x2r8da): x4r8da
    |> xtime(a: x4r8da): x8r8da
    |> sread(idx: 13): imr8db
    |> xtime(a: imr8db): x2r8db
    |> xtime(a: x2r8db): x4r8db
    |> xtime(a: x4r8db): x8r8db
    |> sread(idx: 14): imr8dc
    |> xtime(a: imr8dc): x2r8dc
    |> xtime(a: x2r8dc): x4r8dc
    |> xtime(a: x4r8dc): x8r8dc
    |> sread(idx: 15): imr8dd
    |> xtime(a: imr8dd): x2r8dd
    |> xtime(a: x2r8dd): x4r8dd
    |> xtime(a: x4r8dd): x8r8dd
    |> idv(v: x8r8da ^ x4r8da ^ x2r8da ^ x8r8db ^ x2r8db ^ imr8db ^ x8r8dc ^ x4r8dc ^ imr8dc ^ x8r8dd ^ imr8dd): yr8d0
    |> idv(v: x8r8da ^ imr8da ^ x8r8db ^ x4r8db ^ x2r8db ^ x8r8dc ^ x2r8dc ^ imr8dc ^ x8r8dd ^ x4r8dd ^ imr8dd): yr8d1
    |> idv(v: x8r8da ^ x4r8da ^ imr8da ^ x8r8db ^ imr8db ^ x8r8dc ^ x4r8dc ^ x2r8dc ^ x8r8dd ^ x2r8dd ^ imr8dd): yr8d2
    |> idv(v: x8r8da ^ x2r8da ^ imr8da ^ x8r8db ^ x4r8db ^ imr8db ^ x8r8dc ^ imr8dc ^ x8r8dd ^ x4r8dd ^ x2r8dd): yr8d3
    |> std/grid:stored { st[12].v: yr8d0, st[13].v: yr8d1, st[14].v: yr8d2, st[15].v: yr8d3 }
    |> sread(idx: 13): ws213
    |> sread(idx: 9): ws29
    |> sread(idx: 5): ws25
    |> sread(idx: 1): ws21
    |> sread(idx: 2): ws22
    |> sread(idx: 10): ws210
    |> sread(idx: 6): ws26
    |> sread(idx: 14): ws214
    |> sread(idx: 3): ws23
    |> sread(idx: 7): ws27
    |> sread(idx: 11): ws211
    |> sread(idx: 15): ws215
    |> std/grid:stored { st[1].v: ws213, st[5].v: ws21, st[9].v: ws25, st[13].v: ws29, st[2].v: ws210, st[6].v: ws214, st[10].v: ws22, st[14].v: ws26, st[3].v: ws27, st[7].v: ws211, st[11].v: ws215, st[15].v: ws23 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr80
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr81
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr82
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr83
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr84
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr85
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr86
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr87
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr88
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr89
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr810
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr811
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr812
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr813
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr814
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr815
    |> std/grid:stored { st[0].v: isbr80 , st[1].v: isbr81 , st[2].v: isbr82 , st[3].v: isbr83 , st[4].v: isbr84 , st[5].v: isbr85 , st[6].v: isbr86 , st[7].v: isbr87 , st[8].v: isbr88 , st[9].v: isbr89 , st[10].v: isbr810 , st[11].v: isbr811 , st[12].v: isbr812 , st[13].v: isbr813 , st[14].v: isbr814 , st[15].v: isbr815 }
    |> sread(idx: 0): akr70
    |> sread(idx: 1): akr71
    |> sread(idx: 2): akr72
    |> sread(idx: 3): akr73
    |> sread(idx: 4): akr74
    |> sread(idx: 5): akr75
    |> sread(idx: 6): akr76
    |> sread(idx: 7): akr77
    |> sread(idx: 8): akr78
    |> sread(idx: 9): akr79
    |> sread(idx: 10): akr710
    |> sread(idx: 11): akr711
    |> sread(idx: 12): akr712
    |> sread(idx: 13): akr713
    |> sread(idx: 14): akr714
    |> sread(idx: 15): akr715
    |> std/grid:stored { st[0].v: akr70 ^ rk[112].v , st[1].v: akr71 ^ rk[113].v , st[2].v: akr72 ^ rk[114].v , st[3].v: akr73 ^ rk[115].v , st[4].v: akr74 ^ rk[116].v , st[5].v: akr75 ^ rk[117].v , st[6].v: akr76 ^ rk[118].v , st[7].v: akr77 ^ rk[119].v , st[8].v: akr78 ^ rk[120].v , st[9].v: akr79 ^ rk[121].v , st[10].v: akr710 ^ rk[122].v , st[11].v: akr711 ^ rk[123].v , st[12].v: akr712 ^ rk[124].v , st[13].v: akr713 ^ rk[125].v , st[14].v: akr714 ^ rk[126].v , st[15].v: akr715 ^ rk[127].v }
    |> sread(idx: 0): imr7aa
    |> xtime(a: imr7aa): x2r7aa
    |> xtime(a: x2r7aa): x4r7aa
    |> xtime(a: x4r7aa): x8r7aa
    |> sread(idx: 1): imr7ab
    |> xtime(a: imr7ab): x2r7ab
    |> xtime(a: x2r7ab): x4r7ab
    |> xtime(a: x4r7ab): x8r7ab
    |> sread(idx: 2): imr7ac
    |> xtime(a: imr7ac): x2r7ac
    |> xtime(a: x2r7ac): x4r7ac
    |> xtime(a: x4r7ac): x8r7ac
    |> sread(idx: 3): imr7ad
    |> xtime(a: imr7ad): x2r7ad
    |> xtime(a: x2r7ad): x4r7ad
    |> xtime(a: x4r7ad): x8r7ad
    |> idv(v: x8r7aa ^ x4r7aa ^ x2r7aa ^ x8r7ab ^ x2r7ab ^ imr7ab ^ x8r7ac ^ x4r7ac ^ imr7ac ^ x8r7ad ^ imr7ad): yr7a0
    |> idv(v: x8r7aa ^ imr7aa ^ x8r7ab ^ x4r7ab ^ x2r7ab ^ x8r7ac ^ x2r7ac ^ imr7ac ^ x8r7ad ^ x4r7ad ^ imr7ad): yr7a1
    |> idv(v: x8r7aa ^ x4r7aa ^ imr7aa ^ x8r7ab ^ imr7ab ^ x8r7ac ^ x4r7ac ^ x2r7ac ^ x8r7ad ^ x2r7ad ^ imr7ad): yr7a2
    |> idv(v: x8r7aa ^ x2r7aa ^ imr7aa ^ x8r7ab ^ x4r7ab ^ imr7ab ^ x8r7ac ^ imr7ac ^ x8r7ad ^ x4r7ad ^ x2r7ad): yr7a3
    |> std/grid:stored { st[0].v: yr7a0, st[1].v: yr7a1, st[2].v: yr7a2, st[3].v: yr7a3 }
    |> sread(idx: 4): imr7ba
    |> xtime(a: imr7ba): x2r7ba
    |> xtime(a: x2r7ba): x4r7ba
    |> xtime(a: x4r7ba): x8r7ba
    |> sread(idx: 5): imr7bb
    |> xtime(a: imr7bb): x2r7bb
    |> xtime(a: x2r7bb): x4r7bb
    |> xtime(a: x4r7bb): x8r7bb
    |> sread(idx: 6): imr7bc
    |> xtime(a: imr7bc): x2r7bc
    |> xtime(a: x2r7bc): x4r7bc
    |> xtime(a: x4r7bc): x8r7bc
    |> sread(idx: 7): imr7bd
    |> xtime(a: imr7bd): x2r7bd
    |> xtime(a: x2r7bd): x4r7bd
    |> xtime(a: x4r7bd): x8r7bd
    |> idv(v: x8r7ba ^ x4r7ba ^ x2r7ba ^ x8r7bb ^ x2r7bb ^ imr7bb ^ x8r7bc ^ x4r7bc ^ imr7bc ^ x8r7bd ^ imr7bd): yr7b0
    |> idv(v: x8r7ba ^ imr7ba ^ x8r7bb ^ x4r7bb ^ x2r7bb ^ x8r7bc ^ x2r7bc ^ imr7bc ^ x8r7bd ^ x4r7bd ^ imr7bd): yr7b1
    |> idv(v: x8r7ba ^ x4r7ba ^ imr7ba ^ x8r7bb ^ imr7bb ^ x8r7bc ^ x4r7bc ^ x2r7bc ^ x8r7bd ^ x2r7bd ^ imr7bd): yr7b2
    |> idv(v: x8r7ba ^ x2r7ba ^ imr7ba ^ x8r7bb ^ x4r7bb ^ imr7bb ^ x8r7bc ^ imr7bc ^ x8r7bd ^ x4r7bd ^ x2r7bd): yr7b3
    |> std/grid:stored { st[4].v: yr7b0, st[5].v: yr7b1, st[6].v: yr7b2, st[7].v: yr7b3 }
    |> sread(idx: 8): imr7ca
    |> xtime(a: imr7ca): x2r7ca
    |> xtime(a: x2r7ca): x4r7ca
    |> xtime(a: x4r7ca): x8r7ca
    |> sread(idx: 9): imr7cb
    |> xtime(a: imr7cb): x2r7cb
    |> xtime(a: x2r7cb): x4r7cb
    |> xtime(a: x4r7cb): x8r7cb
    |> sread(idx: 10): imr7cc
    |> xtime(a: imr7cc): x2r7cc
    |> xtime(a: x2r7cc): x4r7cc
    |> xtime(a: x4r7cc): x8r7cc
    |> sread(idx: 11): imr7cd
    |> xtime(a: imr7cd): x2r7cd
    |> xtime(a: x2r7cd): x4r7cd
    |> xtime(a: x4r7cd): x8r7cd
    |> idv(v: x8r7ca ^ x4r7ca ^ x2r7ca ^ x8r7cb ^ x2r7cb ^ imr7cb ^ x8r7cc ^ x4r7cc ^ imr7cc ^ x8r7cd ^ imr7cd): yr7c0
    |> idv(v: x8r7ca ^ imr7ca ^ x8r7cb ^ x4r7cb ^ x2r7cb ^ x8r7cc ^ x2r7cc ^ imr7cc ^ x8r7cd ^ x4r7cd ^ imr7cd): yr7c1
    |> idv(v: x8r7ca ^ x4r7ca ^ imr7ca ^ x8r7cb ^ imr7cb ^ x8r7cc ^ x4r7cc ^ x2r7cc ^ x8r7cd ^ x2r7cd ^ imr7cd): yr7c2
    |> idv(v: x8r7ca ^ x2r7ca ^ imr7ca ^ x8r7cb ^ x4r7cb ^ imr7cb ^ x8r7cc ^ imr7cc ^ x8r7cd ^ x4r7cd ^ x2r7cd): yr7c3
    |> std/grid:stored { st[8].v: yr7c0, st[9].v: yr7c1, st[10].v: yr7c2, st[11].v: yr7c3 }
    |> sread(idx: 12): imr7da
    |> xtime(a: imr7da): x2r7da
    |> xtime(a: x2r7da): x4r7da
    |> xtime(a: x4r7da): x8r7da
    |> sread(idx: 13): imr7db
    |> xtime(a: imr7db): x2r7db
    |> xtime(a: x2r7db): x4r7db
    |> xtime(a: x4r7db): x8r7db
    |> sread(idx: 14): imr7dc
    |> xtime(a: imr7dc): x2r7dc
    |> xtime(a: x2r7dc): x4r7dc
    |> xtime(a: x4r7dc): x8r7dc
    |> sread(idx: 15): imr7dd
    |> xtime(a: imr7dd): x2r7dd
    |> xtime(a: x2r7dd): x4r7dd
    |> xtime(a: x4r7dd): x8r7dd
    |> idv(v: x8r7da ^ x4r7da ^ x2r7da ^ x8r7db ^ x2r7db ^ imr7db ^ x8r7dc ^ x4r7dc ^ imr7dc ^ x8r7dd ^ imr7dd): yr7d0
    |> idv(v: x8r7da ^ imr7da ^ x8r7db ^ x4r7db ^ x2r7db ^ x8r7dc ^ x2r7dc ^ imr7dc ^ x8r7dd ^ x4r7dd ^ imr7dd): yr7d1
    |> idv(v: x8r7da ^ x4r7da ^ imr7da ^ x8r7db ^ imr7db ^ x8r7dc ^ x4r7dc ^ x2r7dc ^ x8r7dd ^ x2r7dd ^ imr7dd): yr7d2
    |> idv(v: x8r7da ^ x2r7da ^ imr7da ^ x8r7db ^ x4r7db ^ imr7db ^ x8r7dc ^ imr7dc ^ x8r7dd ^ x4r7dd ^ x2r7dd): yr7d3
    |> std/grid:stored { st[12].v: yr7d0, st[13].v: yr7d1, st[14].v: yr7d2, st[15].v: yr7d3 }
    |> sread(idx: 13): ws313
    |> sread(idx: 9): ws39
    |> sread(idx: 5): ws35
    |> sread(idx: 1): ws31
    |> sread(idx: 2): ws32
    |> sread(idx: 10): ws310
    |> sread(idx: 6): ws36
    |> sread(idx: 14): ws314
    |> sread(idx: 3): ws33
    |> sread(idx: 7): ws37
    |> sread(idx: 11): ws311
    |> sread(idx: 15): ws315
    |> std/grid:stored { st[1].v: ws313, st[5].v: ws31, st[9].v: ws35, st[13].v: ws39, st[2].v: ws310, st[6].v: ws314, st[10].v: ws32, st[14].v: ws36, st[3].v: ws37, st[7].v: ws311, st[11].v: ws315, st[15].v: ws33 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr70
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr71
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr72
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr73
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr74
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr75
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr76
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr77
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr78
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr79
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr710
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr711
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr712
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr713
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr714
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr715
    |> std/grid:stored { st[0].v: isbr70 , st[1].v: isbr71 , st[2].v: isbr72 , st[3].v: isbr73 , st[4].v: isbr74 , st[5].v: isbr75 , st[6].v: isbr76 , st[7].v: isbr77 , st[8].v: isbr78 , st[9].v: isbr79 , st[10].v: isbr710 , st[11].v: isbr711 , st[12].v: isbr712 , st[13].v: isbr713 , st[14].v: isbr714 , st[15].v: isbr715 }
    |> sread(idx: 0): akr60
    |> sread(idx: 1): akr61
    |> sread(idx: 2): akr62
    |> sread(idx: 3): akr63
    |> sread(idx: 4): akr64
    |> sread(idx: 5): akr65
    |> sread(idx: 6): akr66
    |> sread(idx: 7): akr67
    |> sread(idx: 8): akr68
    |> sread(idx: 9): akr69
    |> sread(idx: 10): akr610
    |> sread(idx: 11): akr611
    |> sread(idx: 12): akr612
    |> sread(idx: 13): akr613
    |> sread(idx: 14): akr614
    |> sread(idx: 15): akr615
    |> std/grid:stored { st[0].v: akr60 ^ rk[96].v , st[1].v: akr61 ^ rk[97].v , st[2].v: akr62 ^ rk[98].v , st[3].v: akr63 ^ rk[99].v , st[4].v: akr64 ^ rk[100].v , st[5].v: akr65 ^ rk[101].v , st[6].v: akr66 ^ rk[102].v , st[7].v: akr67 ^ rk[103].v , st[8].v: akr68 ^ rk[104].v , st[9].v: akr69 ^ rk[105].v , st[10].v: akr610 ^ rk[106].v , st[11].v: akr611 ^ rk[107].v , st[12].v: akr612 ^ rk[108].v , st[13].v: akr613 ^ rk[109].v , st[14].v: akr614 ^ rk[110].v , st[15].v: akr615 ^ rk[111].v }
    |> sread(idx: 0): imr6aa
    |> xtime(a: imr6aa): x2r6aa
    |> xtime(a: x2r6aa): x4r6aa
    |> xtime(a: x4r6aa): x8r6aa
    |> sread(idx: 1): imr6ab
    |> xtime(a: imr6ab): x2r6ab
    |> xtime(a: x2r6ab): x4r6ab
    |> xtime(a: x4r6ab): x8r6ab
    |> sread(idx: 2): imr6ac
    |> xtime(a: imr6ac): x2r6ac
    |> xtime(a: x2r6ac): x4r6ac
    |> xtime(a: x4r6ac): x8r6ac
    |> sread(idx: 3): imr6ad
    |> xtime(a: imr6ad): x2r6ad
    |> xtime(a: x2r6ad): x4r6ad
    |> xtime(a: x4r6ad): x8r6ad
    |> idv(v: x8r6aa ^ x4r6aa ^ x2r6aa ^ x8r6ab ^ x2r6ab ^ imr6ab ^ x8r6ac ^ x4r6ac ^ imr6ac ^ x8r6ad ^ imr6ad): yr6a0
    |> idv(v: x8r6aa ^ imr6aa ^ x8r6ab ^ x4r6ab ^ x2r6ab ^ x8r6ac ^ x2r6ac ^ imr6ac ^ x8r6ad ^ x4r6ad ^ imr6ad): yr6a1
    |> idv(v: x8r6aa ^ x4r6aa ^ imr6aa ^ x8r6ab ^ imr6ab ^ x8r6ac ^ x4r6ac ^ x2r6ac ^ x8r6ad ^ x2r6ad ^ imr6ad): yr6a2
    |> idv(v: x8r6aa ^ x2r6aa ^ imr6aa ^ x8r6ab ^ x4r6ab ^ imr6ab ^ x8r6ac ^ imr6ac ^ x8r6ad ^ x4r6ad ^ x2r6ad): yr6a3
    |> std/grid:stored { st[0].v: yr6a0, st[1].v: yr6a1, st[2].v: yr6a2, st[3].v: yr6a3 }
    |> sread(idx: 4): imr6ba
    |> xtime(a: imr6ba): x2r6ba
    |> xtime(a: x2r6ba): x4r6ba
    |> xtime(a: x4r6ba): x8r6ba
    |> sread(idx: 5): imr6bb
    |> xtime(a: imr6bb): x2r6bb
    |> xtime(a: x2r6bb): x4r6bb
    |> xtime(a: x4r6bb): x8r6bb
    |> sread(idx: 6): imr6bc
    |> xtime(a: imr6bc): x2r6bc
    |> xtime(a: x2r6bc): x4r6bc
    |> xtime(a: x4r6bc): x8r6bc
    |> sread(idx: 7): imr6bd
    |> xtime(a: imr6bd): x2r6bd
    |> xtime(a: x2r6bd): x4r6bd
    |> xtime(a: x4r6bd): x8r6bd
    |> idv(v: x8r6ba ^ x4r6ba ^ x2r6ba ^ x8r6bb ^ x2r6bb ^ imr6bb ^ x8r6bc ^ x4r6bc ^ imr6bc ^ x8r6bd ^ imr6bd): yr6b0
    |> idv(v: x8r6ba ^ imr6ba ^ x8r6bb ^ x4r6bb ^ x2r6bb ^ x8r6bc ^ x2r6bc ^ imr6bc ^ x8r6bd ^ x4r6bd ^ imr6bd): yr6b1
    |> idv(v: x8r6ba ^ x4r6ba ^ imr6ba ^ x8r6bb ^ imr6bb ^ x8r6bc ^ x4r6bc ^ x2r6bc ^ x8r6bd ^ x2r6bd ^ imr6bd): yr6b2
    |> idv(v: x8r6ba ^ x2r6ba ^ imr6ba ^ x8r6bb ^ x4r6bb ^ imr6bb ^ x8r6bc ^ imr6bc ^ x8r6bd ^ x4r6bd ^ x2r6bd): yr6b3
    |> std/grid:stored { st[4].v: yr6b0, st[5].v: yr6b1, st[6].v: yr6b2, st[7].v: yr6b3 }
    |> sread(idx: 8): imr6ca
    |> xtime(a: imr6ca): x2r6ca
    |> xtime(a: x2r6ca): x4r6ca
    |> xtime(a: x4r6ca): x8r6ca
    |> sread(idx: 9): imr6cb
    |> xtime(a: imr6cb): x2r6cb
    |> xtime(a: x2r6cb): x4r6cb
    |> xtime(a: x4r6cb): x8r6cb
    |> sread(idx: 10): imr6cc
    |> xtime(a: imr6cc): x2r6cc
    |> xtime(a: x2r6cc): x4r6cc
    |> xtime(a: x4r6cc): x8r6cc
    |> sread(idx: 11): imr6cd
    |> xtime(a: imr6cd): x2r6cd
    |> xtime(a: x2r6cd): x4r6cd
    |> xtime(a: x4r6cd): x8r6cd
    |> idv(v: x8r6ca ^ x4r6ca ^ x2r6ca ^ x8r6cb ^ x2r6cb ^ imr6cb ^ x8r6cc ^ x4r6cc ^ imr6cc ^ x8r6cd ^ imr6cd): yr6c0
    |> idv(v: x8r6ca ^ imr6ca ^ x8r6cb ^ x4r6cb ^ x2r6cb ^ x8r6cc ^ x2r6cc ^ imr6cc ^ x8r6cd ^ x4r6cd ^ imr6cd): yr6c1
    |> idv(v: x8r6ca ^ x4r6ca ^ imr6ca ^ x8r6cb ^ imr6cb ^ x8r6cc ^ x4r6cc ^ x2r6cc ^ x8r6cd ^ x2r6cd ^ imr6cd): yr6c2
    |> idv(v: x8r6ca ^ x2r6ca ^ imr6ca ^ x8r6cb ^ x4r6cb ^ imr6cb ^ x8r6cc ^ imr6cc ^ x8r6cd ^ x4r6cd ^ x2r6cd): yr6c3
    |> std/grid:stored { st[8].v: yr6c0, st[9].v: yr6c1, st[10].v: yr6c2, st[11].v: yr6c3 }
    |> sread(idx: 12): imr6da
    |> xtime(a: imr6da): x2r6da
    |> xtime(a: x2r6da): x4r6da
    |> xtime(a: x4r6da): x8r6da
    |> sread(idx: 13): imr6db
    |> xtime(a: imr6db): x2r6db
    |> xtime(a: x2r6db): x4r6db
    |> xtime(a: x4r6db): x8r6db
    |> sread(idx: 14): imr6dc
    |> xtime(a: imr6dc): x2r6dc
    |> xtime(a: x2r6dc): x4r6dc
    |> xtime(a: x4r6dc): x8r6dc
    |> sread(idx: 15): imr6dd
    |> xtime(a: imr6dd): x2r6dd
    |> xtime(a: x2r6dd): x4r6dd
    |> xtime(a: x4r6dd): x8r6dd
    |> idv(v: x8r6da ^ x4r6da ^ x2r6da ^ x8r6db ^ x2r6db ^ imr6db ^ x8r6dc ^ x4r6dc ^ imr6dc ^ x8r6dd ^ imr6dd): yr6d0
    |> idv(v: x8r6da ^ imr6da ^ x8r6db ^ x4r6db ^ x2r6db ^ x8r6dc ^ x2r6dc ^ imr6dc ^ x8r6dd ^ x4r6dd ^ imr6dd): yr6d1
    |> idv(v: x8r6da ^ x4r6da ^ imr6da ^ x8r6db ^ imr6db ^ x8r6dc ^ x4r6dc ^ x2r6dc ^ x8r6dd ^ x2r6dd ^ imr6dd): yr6d2
    |> idv(v: x8r6da ^ x2r6da ^ imr6da ^ x8r6db ^ x4r6db ^ imr6db ^ x8r6dc ^ imr6dc ^ x8r6dd ^ x4r6dd ^ x2r6dd): yr6d3
    |> std/grid:stored { st[12].v: yr6d0, st[13].v: yr6d1, st[14].v: yr6d2, st[15].v: yr6d3 }
    |> sread(idx: 13): ws413
    |> sread(idx: 9): ws49
    |> sread(idx: 5): ws45
    |> sread(idx: 1): ws41
    |> sread(idx: 2): ws42
    |> sread(idx: 10): ws410
    |> sread(idx: 6): ws46
    |> sread(idx: 14): ws414
    |> sread(idx: 3): ws43
    |> sread(idx: 7): ws47
    |> sread(idx: 11): ws411
    |> sread(idx: 15): ws415
    |> std/grid:stored { st[1].v: ws413, st[5].v: ws41, st[9].v: ws45, st[13].v: ws49, st[2].v: ws410, st[6].v: ws414, st[10].v: ws42, st[14].v: ws46, st[3].v: ws47, st[7].v: ws411, st[11].v: ws415, st[15].v: ws43 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr60
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr61
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr62
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr63
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr64
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr65
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr66
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr67
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr68
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr69
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr610
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr611
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr612
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr613
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr614
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr615
    |> std/grid:stored { st[0].v: isbr60 , st[1].v: isbr61 , st[2].v: isbr62 , st[3].v: isbr63 , st[4].v: isbr64 , st[5].v: isbr65 , st[6].v: isbr66 , st[7].v: isbr67 , st[8].v: isbr68 , st[9].v: isbr69 , st[10].v: isbr610 , st[11].v: isbr611 , st[12].v: isbr612 , st[13].v: isbr613 , st[14].v: isbr614 , st[15].v: isbr615 }
    |> sread(idx: 0): akr50
    |> sread(idx: 1): akr51
    |> sread(idx: 2): akr52
    |> sread(idx: 3): akr53
    |> sread(idx: 4): akr54
    |> sread(idx: 5): akr55
    |> sread(idx: 6): akr56
    |> sread(idx: 7): akr57
    |> sread(idx: 8): akr58
    |> sread(idx: 9): akr59
    |> sread(idx: 10): akr510
    |> sread(idx: 11): akr511
    |> sread(idx: 12): akr512
    |> sread(idx: 13): akr513
    |> sread(idx: 14): akr514
    |> sread(idx: 15): akr515
    |> std/grid:stored { st[0].v: akr50 ^ rk[80].v , st[1].v: akr51 ^ rk[81].v , st[2].v: akr52 ^ rk[82].v , st[3].v: akr53 ^ rk[83].v , st[4].v: akr54 ^ rk[84].v , st[5].v: akr55 ^ rk[85].v , st[6].v: akr56 ^ rk[86].v , st[7].v: akr57 ^ rk[87].v , st[8].v: akr58 ^ rk[88].v , st[9].v: akr59 ^ rk[89].v , st[10].v: akr510 ^ rk[90].v , st[11].v: akr511 ^ rk[91].v , st[12].v: akr512 ^ rk[92].v , st[13].v: akr513 ^ rk[93].v , st[14].v: akr514 ^ rk[94].v , st[15].v: akr515 ^ rk[95].v }
    |> sread(idx: 0): imr5aa
    |> xtime(a: imr5aa): x2r5aa
    |> xtime(a: x2r5aa): x4r5aa
    |> xtime(a: x4r5aa): x8r5aa
    |> sread(idx: 1): imr5ab
    |> xtime(a: imr5ab): x2r5ab
    |> xtime(a: x2r5ab): x4r5ab
    |> xtime(a: x4r5ab): x8r5ab
    |> sread(idx: 2): imr5ac
    |> xtime(a: imr5ac): x2r5ac
    |> xtime(a: x2r5ac): x4r5ac
    |> xtime(a: x4r5ac): x8r5ac
    |> sread(idx: 3): imr5ad
    |> xtime(a: imr5ad): x2r5ad
    |> xtime(a: x2r5ad): x4r5ad
    |> xtime(a: x4r5ad): x8r5ad
    |> idv(v: x8r5aa ^ x4r5aa ^ x2r5aa ^ x8r5ab ^ x2r5ab ^ imr5ab ^ x8r5ac ^ x4r5ac ^ imr5ac ^ x8r5ad ^ imr5ad): yr5a0
    |> idv(v: x8r5aa ^ imr5aa ^ x8r5ab ^ x4r5ab ^ x2r5ab ^ x8r5ac ^ x2r5ac ^ imr5ac ^ x8r5ad ^ x4r5ad ^ imr5ad): yr5a1
    |> idv(v: x8r5aa ^ x4r5aa ^ imr5aa ^ x8r5ab ^ imr5ab ^ x8r5ac ^ x4r5ac ^ x2r5ac ^ x8r5ad ^ x2r5ad ^ imr5ad): yr5a2
    |> idv(v: x8r5aa ^ x2r5aa ^ imr5aa ^ x8r5ab ^ x4r5ab ^ imr5ab ^ x8r5ac ^ imr5ac ^ x8r5ad ^ x4r5ad ^ x2r5ad): yr5a3
    |> std/grid:stored { st[0].v: yr5a0, st[1].v: yr5a1, st[2].v: yr5a2, st[3].v: yr5a3 }
    |> sread(idx: 4): imr5ba
    |> xtime(a: imr5ba): x2r5ba
    |> xtime(a: x2r5ba): x4r5ba
    |> xtime(a: x4r5ba): x8r5ba
    |> sread(idx: 5): imr5bb
    |> xtime(a: imr5bb): x2r5bb
    |> xtime(a: x2r5bb): x4r5bb
    |> xtime(a: x4r5bb): x8r5bb
    |> sread(idx: 6): imr5bc
    |> xtime(a: imr5bc): x2r5bc
    |> xtime(a: x2r5bc): x4r5bc
    |> xtime(a: x4r5bc): x8r5bc
    |> sread(idx: 7): imr5bd
    |> xtime(a: imr5bd): x2r5bd
    |> xtime(a: x2r5bd): x4r5bd
    |> xtime(a: x4r5bd): x8r5bd
    |> idv(v: x8r5ba ^ x4r5ba ^ x2r5ba ^ x8r5bb ^ x2r5bb ^ imr5bb ^ x8r5bc ^ x4r5bc ^ imr5bc ^ x8r5bd ^ imr5bd): yr5b0
    |> idv(v: x8r5ba ^ imr5ba ^ x8r5bb ^ x4r5bb ^ x2r5bb ^ x8r5bc ^ x2r5bc ^ imr5bc ^ x8r5bd ^ x4r5bd ^ imr5bd): yr5b1
    |> idv(v: x8r5ba ^ x4r5ba ^ imr5ba ^ x8r5bb ^ imr5bb ^ x8r5bc ^ x4r5bc ^ x2r5bc ^ x8r5bd ^ x2r5bd ^ imr5bd): yr5b2
    |> idv(v: x8r5ba ^ x2r5ba ^ imr5ba ^ x8r5bb ^ x4r5bb ^ imr5bb ^ x8r5bc ^ imr5bc ^ x8r5bd ^ x4r5bd ^ x2r5bd): yr5b3
    |> std/grid:stored { st[4].v: yr5b0, st[5].v: yr5b1, st[6].v: yr5b2, st[7].v: yr5b3 }
    |> sread(idx: 8): imr5ca
    |> xtime(a: imr5ca): x2r5ca
    |> xtime(a: x2r5ca): x4r5ca
    |> xtime(a: x4r5ca): x8r5ca
    |> sread(idx: 9): imr5cb
    |> xtime(a: imr5cb): x2r5cb
    |> xtime(a: x2r5cb): x4r5cb
    |> xtime(a: x4r5cb): x8r5cb
    |> sread(idx: 10): imr5cc
    |> xtime(a: imr5cc): x2r5cc
    |> xtime(a: x2r5cc): x4r5cc
    |> xtime(a: x4r5cc): x8r5cc
    |> sread(idx: 11): imr5cd
    |> xtime(a: imr5cd): x2r5cd
    |> xtime(a: x2r5cd): x4r5cd
    |> xtime(a: x4r5cd): x8r5cd
    |> idv(v: x8r5ca ^ x4r5ca ^ x2r5ca ^ x8r5cb ^ x2r5cb ^ imr5cb ^ x8r5cc ^ x4r5cc ^ imr5cc ^ x8r5cd ^ imr5cd): yr5c0
    |> idv(v: x8r5ca ^ imr5ca ^ x8r5cb ^ x4r5cb ^ x2r5cb ^ x8r5cc ^ x2r5cc ^ imr5cc ^ x8r5cd ^ x4r5cd ^ imr5cd): yr5c1
    |> idv(v: x8r5ca ^ x4r5ca ^ imr5ca ^ x8r5cb ^ imr5cb ^ x8r5cc ^ x4r5cc ^ x2r5cc ^ x8r5cd ^ x2r5cd ^ imr5cd): yr5c2
    |> idv(v: x8r5ca ^ x2r5ca ^ imr5ca ^ x8r5cb ^ x4r5cb ^ imr5cb ^ x8r5cc ^ imr5cc ^ x8r5cd ^ x4r5cd ^ x2r5cd): yr5c3
    |> std/grid:stored { st[8].v: yr5c0, st[9].v: yr5c1, st[10].v: yr5c2, st[11].v: yr5c3 }
    |> sread(idx: 12): imr5da
    |> xtime(a: imr5da): x2r5da
    |> xtime(a: x2r5da): x4r5da
    |> xtime(a: x4r5da): x8r5da
    |> sread(idx: 13): imr5db
    |> xtime(a: imr5db): x2r5db
    |> xtime(a: x2r5db): x4r5db
    |> xtime(a: x4r5db): x8r5db
    |> sread(idx: 14): imr5dc
    |> xtime(a: imr5dc): x2r5dc
    |> xtime(a: x2r5dc): x4r5dc
    |> xtime(a: x4r5dc): x8r5dc
    |> sread(idx: 15): imr5dd
    |> xtime(a: imr5dd): x2r5dd
    |> xtime(a: x2r5dd): x4r5dd
    |> xtime(a: x4r5dd): x8r5dd
    |> idv(v: x8r5da ^ x4r5da ^ x2r5da ^ x8r5db ^ x2r5db ^ imr5db ^ x8r5dc ^ x4r5dc ^ imr5dc ^ x8r5dd ^ imr5dd): yr5d0
    |> idv(v: x8r5da ^ imr5da ^ x8r5db ^ x4r5db ^ x2r5db ^ x8r5dc ^ x2r5dc ^ imr5dc ^ x8r5dd ^ x4r5dd ^ imr5dd): yr5d1
    |> idv(v: x8r5da ^ x4r5da ^ imr5da ^ x8r5db ^ imr5db ^ x8r5dc ^ x4r5dc ^ x2r5dc ^ x8r5dd ^ x2r5dd ^ imr5dd): yr5d2
    |> idv(v: x8r5da ^ x2r5da ^ imr5da ^ x8r5db ^ x4r5db ^ imr5db ^ x8r5dc ^ imr5dc ^ x8r5dd ^ x4r5dd ^ x2r5dd): yr5d3
    |> std/grid:stored { st[12].v: yr5d0, st[13].v: yr5d1, st[14].v: yr5d2, st[15].v: yr5d3 }
    |> sread(idx: 13): ws513
    |> sread(idx: 9): ws59
    |> sread(idx: 5): ws55
    |> sread(idx: 1): ws51
    |> sread(idx: 2): ws52
    |> sread(idx: 10): ws510
    |> sread(idx: 6): ws56
    |> sread(idx: 14): ws514
    |> sread(idx: 3): ws53
    |> sread(idx: 7): ws57
    |> sread(idx: 11): ws511
    |> sread(idx: 15): ws515
    |> std/grid:stored { st[1].v: ws513, st[5].v: ws51, st[9].v: ws55, st[13].v: ws59, st[2].v: ws510, st[6].v: ws514, st[10].v: ws52, st[14].v: ws56, st[3].v: ws57, st[7].v: ws511, st[11].v: ws515, st[15].v: ws53 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr50
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr51
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr52
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr53
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr54
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr55
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr56
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr57
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr58
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr59
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr510
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr511
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr512
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr513
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr514
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr515
    |> std/grid:stored { st[0].v: isbr50 , st[1].v: isbr51 , st[2].v: isbr52 , st[3].v: isbr53 , st[4].v: isbr54 , st[5].v: isbr55 , st[6].v: isbr56 , st[7].v: isbr57 , st[8].v: isbr58 , st[9].v: isbr59 , st[10].v: isbr510 , st[11].v: isbr511 , st[12].v: isbr512 , st[13].v: isbr513 , st[14].v: isbr514 , st[15].v: isbr515 }
    |> sread(idx: 0): akr40
    |> sread(idx: 1): akr41
    |> sread(idx: 2): akr42
    |> sread(idx: 3): akr43
    |> sread(idx: 4): akr44
    |> sread(idx: 5): akr45
    |> sread(idx: 6): akr46
    |> sread(idx: 7): akr47
    |> sread(idx: 8): akr48
    |> sread(idx: 9): akr49
    |> sread(idx: 10): akr410
    |> sread(idx: 11): akr411
    |> sread(idx: 12): akr412
    |> sread(idx: 13): akr413
    |> sread(idx: 14): akr414
    |> sread(idx: 15): akr415
    |> std/grid:stored { st[0].v: akr40 ^ rk[64].v , st[1].v: akr41 ^ rk[65].v , st[2].v: akr42 ^ rk[66].v , st[3].v: akr43 ^ rk[67].v , st[4].v: akr44 ^ rk[68].v , st[5].v: akr45 ^ rk[69].v , st[6].v: akr46 ^ rk[70].v , st[7].v: akr47 ^ rk[71].v , st[8].v: akr48 ^ rk[72].v , st[9].v: akr49 ^ rk[73].v , st[10].v: akr410 ^ rk[74].v , st[11].v: akr411 ^ rk[75].v , st[12].v: akr412 ^ rk[76].v , st[13].v: akr413 ^ rk[77].v , st[14].v: akr414 ^ rk[78].v , st[15].v: akr415 ^ rk[79].v }
    |> sread(idx: 0): imr4aa
    |> xtime(a: imr4aa): x2r4aa
    |> xtime(a: x2r4aa): x4r4aa
    |> xtime(a: x4r4aa): x8r4aa
    |> sread(idx: 1): imr4ab
    |> xtime(a: imr4ab): x2r4ab
    |> xtime(a: x2r4ab): x4r4ab
    |> xtime(a: x4r4ab): x8r4ab
    |> sread(idx: 2): imr4ac
    |> xtime(a: imr4ac): x2r4ac
    |> xtime(a: x2r4ac): x4r4ac
    |> xtime(a: x4r4ac): x8r4ac
    |> sread(idx: 3): imr4ad
    |> xtime(a: imr4ad): x2r4ad
    |> xtime(a: x2r4ad): x4r4ad
    |> xtime(a: x4r4ad): x8r4ad
    |> idv(v: x8r4aa ^ x4r4aa ^ x2r4aa ^ x8r4ab ^ x2r4ab ^ imr4ab ^ x8r4ac ^ x4r4ac ^ imr4ac ^ x8r4ad ^ imr4ad): yr4a0
    |> idv(v: x8r4aa ^ imr4aa ^ x8r4ab ^ x4r4ab ^ x2r4ab ^ x8r4ac ^ x2r4ac ^ imr4ac ^ x8r4ad ^ x4r4ad ^ imr4ad): yr4a1
    |> idv(v: x8r4aa ^ x4r4aa ^ imr4aa ^ x8r4ab ^ imr4ab ^ x8r4ac ^ x4r4ac ^ x2r4ac ^ x8r4ad ^ x2r4ad ^ imr4ad): yr4a2
    |> idv(v: x8r4aa ^ x2r4aa ^ imr4aa ^ x8r4ab ^ x4r4ab ^ imr4ab ^ x8r4ac ^ imr4ac ^ x8r4ad ^ x4r4ad ^ x2r4ad): yr4a3
    |> std/grid:stored { st[0].v: yr4a0, st[1].v: yr4a1, st[2].v: yr4a2, st[3].v: yr4a3 }
    |> sread(idx: 4): imr4ba
    |> xtime(a: imr4ba): x2r4ba
    |> xtime(a: x2r4ba): x4r4ba
    |> xtime(a: x4r4ba): x8r4ba
    |> sread(idx: 5): imr4bb
    |> xtime(a: imr4bb): x2r4bb
    |> xtime(a: x2r4bb): x4r4bb
    |> xtime(a: x4r4bb): x8r4bb
    |> sread(idx: 6): imr4bc
    |> xtime(a: imr4bc): x2r4bc
    |> xtime(a: x2r4bc): x4r4bc
    |> xtime(a: x4r4bc): x8r4bc
    |> sread(idx: 7): imr4bd
    |> xtime(a: imr4bd): x2r4bd
    |> xtime(a: x2r4bd): x4r4bd
    |> xtime(a: x4r4bd): x8r4bd
    |> idv(v: x8r4ba ^ x4r4ba ^ x2r4ba ^ x8r4bb ^ x2r4bb ^ imr4bb ^ x8r4bc ^ x4r4bc ^ imr4bc ^ x8r4bd ^ imr4bd): yr4b0
    |> idv(v: x8r4ba ^ imr4ba ^ x8r4bb ^ x4r4bb ^ x2r4bb ^ x8r4bc ^ x2r4bc ^ imr4bc ^ x8r4bd ^ x4r4bd ^ imr4bd): yr4b1
    |> idv(v: x8r4ba ^ x4r4ba ^ imr4ba ^ x8r4bb ^ imr4bb ^ x8r4bc ^ x4r4bc ^ x2r4bc ^ x8r4bd ^ x2r4bd ^ imr4bd): yr4b2
    |> idv(v: x8r4ba ^ x2r4ba ^ imr4ba ^ x8r4bb ^ x4r4bb ^ imr4bb ^ x8r4bc ^ imr4bc ^ x8r4bd ^ x4r4bd ^ x2r4bd): yr4b3
    |> std/grid:stored { st[4].v: yr4b0, st[5].v: yr4b1, st[6].v: yr4b2, st[7].v: yr4b3 }
    |> sread(idx: 8): imr4ca
    |> xtime(a: imr4ca): x2r4ca
    |> xtime(a: x2r4ca): x4r4ca
    |> xtime(a: x4r4ca): x8r4ca
    |> sread(idx: 9): imr4cb
    |> xtime(a: imr4cb): x2r4cb
    |> xtime(a: x2r4cb): x4r4cb
    |> xtime(a: x4r4cb): x8r4cb
    |> sread(idx: 10): imr4cc
    |> xtime(a: imr4cc): x2r4cc
    |> xtime(a: x2r4cc): x4r4cc
    |> xtime(a: x4r4cc): x8r4cc
    |> sread(idx: 11): imr4cd
    |> xtime(a: imr4cd): x2r4cd
    |> xtime(a: x2r4cd): x4r4cd
    |> xtime(a: x4r4cd): x8r4cd
    |> idv(v: x8r4ca ^ x4r4ca ^ x2r4ca ^ x8r4cb ^ x2r4cb ^ imr4cb ^ x8r4cc ^ x4r4cc ^ imr4cc ^ x8r4cd ^ imr4cd): yr4c0
    |> idv(v: x8r4ca ^ imr4ca ^ x8r4cb ^ x4r4cb ^ x2r4cb ^ x8r4cc ^ x2r4cc ^ imr4cc ^ x8r4cd ^ x4r4cd ^ imr4cd): yr4c1
    |> idv(v: x8r4ca ^ x4r4ca ^ imr4ca ^ x8r4cb ^ imr4cb ^ x8r4cc ^ x4r4cc ^ x2r4cc ^ x8r4cd ^ x2r4cd ^ imr4cd): yr4c2
    |> idv(v: x8r4ca ^ x2r4ca ^ imr4ca ^ x8r4cb ^ x4r4cb ^ imr4cb ^ x8r4cc ^ imr4cc ^ x8r4cd ^ x4r4cd ^ x2r4cd): yr4c3
    |> std/grid:stored { st[8].v: yr4c0, st[9].v: yr4c1, st[10].v: yr4c2, st[11].v: yr4c3 }
    |> sread(idx: 12): imr4da
    |> xtime(a: imr4da): x2r4da
    |> xtime(a: x2r4da): x4r4da
    |> xtime(a: x4r4da): x8r4da
    |> sread(idx: 13): imr4db
    |> xtime(a: imr4db): x2r4db
    |> xtime(a: x2r4db): x4r4db
    |> xtime(a: x4r4db): x8r4db
    |> sread(idx: 14): imr4dc
    |> xtime(a: imr4dc): x2r4dc
    |> xtime(a: x2r4dc): x4r4dc
    |> xtime(a: x4r4dc): x8r4dc
    |> sread(idx: 15): imr4dd
    |> xtime(a: imr4dd): x2r4dd
    |> xtime(a: x2r4dd): x4r4dd
    |> xtime(a: x4r4dd): x8r4dd
    |> idv(v: x8r4da ^ x4r4da ^ x2r4da ^ x8r4db ^ x2r4db ^ imr4db ^ x8r4dc ^ x4r4dc ^ imr4dc ^ x8r4dd ^ imr4dd): yr4d0
    |> idv(v: x8r4da ^ imr4da ^ x8r4db ^ x4r4db ^ x2r4db ^ x8r4dc ^ x2r4dc ^ imr4dc ^ x8r4dd ^ x4r4dd ^ imr4dd): yr4d1
    |> idv(v: x8r4da ^ x4r4da ^ imr4da ^ x8r4db ^ imr4db ^ x8r4dc ^ x4r4dc ^ x2r4dc ^ x8r4dd ^ x2r4dd ^ imr4dd): yr4d2
    |> idv(v: x8r4da ^ x2r4da ^ imr4da ^ x8r4db ^ x4r4db ^ imr4db ^ x8r4dc ^ imr4dc ^ x8r4dd ^ x4r4dd ^ x2r4dd): yr4d3
    |> std/grid:stored { st[12].v: yr4d0, st[13].v: yr4d1, st[14].v: yr4d2, st[15].v: yr4d3 }
    |> sread(idx: 13): ws613
    |> sread(idx: 9): ws69
    |> sread(idx: 5): ws65
    |> sread(idx: 1): ws61
    |> sread(idx: 2): ws62
    |> sread(idx: 10): ws610
    |> sread(idx: 6): ws66
    |> sread(idx: 14): ws614
    |> sread(idx: 3): ws63
    |> sread(idx: 7): ws67
    |> sread(idx: 11): ws611
    |> sread(idx: 15): ws615
    |> std/grid:stored { st[1].v: ws613, st[5].v: ws61, st[9].v: ws65, st[13].v: ws69, st[2].v: ws610, st[6].v: ws614, st[10].v: ws62, st[14].v: ws66, st[3].v: ws67, st[7].v: ws611, st[11].v: ws615, st[15].v: ws63 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr40
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr41
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr42
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr43
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr44
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr45
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr46
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr47
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr48
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr49
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr410
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr411
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr412
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr413
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr414
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr415
    |> std/grid:stored { st[0].v: isbr40 , st[1].v: isbr41 , st[2].v: isbr42 , st[3].v: isbr43 , st[4].v: isbr44 , st[5].v: isbr45 , st[6].v: isbr46 , st[7].v: isbr47 , st[8].v: isbr48 , st[9].v: isbr49 , st[10].v: isbr410 , st[11].v: isbr411 , st[12].v: isbr412 , st[13].v: isbr413 , st[14].v: isbr414 , st[15].v: isbr415 }
    |> sread(idx: 0): akr30
    |> sread(idx: 1): akr31
    |> sread(idx: 2): akr32
    |> sread(idx: 3): akr33
    |> sread(idx: 4): akr34
    |> sread(idx: 5): akr35
    |> sread(idx: 6): akr36
    |> sread(idx: 7): akr37
    |> sread(idx: 8): akr38
    |> sread(idx: 9): akr39
    |> sread(idx: 10): akr310
    |> sread(idx: 11): akr311
    |> sread(idx: 12): akr312
    |> sread(idx: 13): akr313
    |> sread(idx: 14): akr314
    |> sread(idx: 15): akr315
    |> std/grid:stored { st[0].v: akr30 ^ rk[48].v , st[1].v: akr31 ^ rk[49].v , st[2].v: akr32 ^ rk[50].v , st[3].v: akr33 ^ rk[51].v , st[4].v: akr34 ^ rk[52].v , st[5].v: akr35 ^ rk[53].v , st[6].v: akr36 ^ rk[54].v , st[7].v: akr37 ^ rk[55].v , st[8].v: akr38 ^ rk[56].v , st[9].v: akr39 ^ rk[57].v , st[10].v: akr310 ^ rk[58].v , st[11].v: akr311 ^ rk[59].v , st[12].v: akr312 ^ rk[60].v , st[13].v: akr313 ^ rk[61].v , st[14].v: akr314 ^ rk[62].v , st[15].v: akr315 ^ rk[63].v }
    |> sread(idx: 0): imr3aa
    |> xtime(a: imr3aa): x2r3aa
    |> xtime(a: x2r3aa): x4r3aa
    |> xtime(a: x4r3aa): x8r3aa
    |> sread(idx: 1): imr3ab
    |> xtime(a: imr3ab): x2r3ab
    |> xtime(a: x2r3ab): x4r3ab
    |> xtime(a: x4r3ab): x8r3ab
    |> sread(idx: 2): imr3ac
    |> xtime(a: imr3ac): x2r3ac
    |> xtime(a: x2r3ac): x4r3ac
    |> xtime(a: x4r3ac): x8r3ac
    |> sread(idx: 3): imr3ad
    |> xtime(a: imr3ad): x2r3ad
    |> xtime(a: x2r3ad): x4r3ad
    |> xtime(a: x4r3ad): x8r3ad
    |> idv(v: x8r3aa ^ x4r3aa ^ x2r3aa ^ x8r3ab ^ x2r3ab ^ imr3ab ^ x8r3ac ^ x4r3ac ^ imr3ac ^ x8r3ad ^ imr3ad): yr3a0
    |> idv(v: x8r3aa ^ imr3aa ^ x8r3ab ^ x4r3ab ^ x2r3ab ^ x8r3ac ^ x2r3ac ^ imr3ac ^ x8r3ad ^ x4r3ad ^ imr3ad): yr3a1
    |> idv(v: x8r3aa ^ x4r3aa ^ imr3aa ^ x8r3ab ^ imr3ab ^ x8r3ac ^ x4r3ac ^ x2r3ac ^ x8r3ad ^ x2r3ad ^ imr3ad): yr3a2
    |> idv(v: x8r3aa ^ x2r3aa ^ imr3aa ^ x8r3ab ^ x4r3ab ^ imr3ab ^ x8r3ac ^ imr3ac ^ x8r3ad ^ x4r3ad ^ x2r3ad): yr3a3
    |> std/grid:stored { st[0].v: yr3a0, st[1].v: yr3a1, st[2].v: yr3a2, st[3].v: yr3a3 }
    |> sread(idx: 4): imr3ba
    |> xtime(a: imr3ba): x2r3ba
    |> xtime(a: x2r3ba): x4r3ba
    |> xtime(a: x4r3ba): x8r3ba
    |> sread(idx: 5): imr3bb
    |> xtime(a: imr3bb): x2r3bb
    |> xtime(a: x2r3bb): x4r3bb
    |> xtime(a: x4r3bb): x8r3bb
    |> sread(idx: 6): imr3bc
    |> xtime(a: imr3bc): x2r3bc
    |> xtime(a: x2r3bc): x4r3bc
    |> xtime(a: x4r3bc): x8r3bc
    |> sread(idx: 7): imr3bd
    |> xtime(a: imr3bd): x2r3bd
    |> xtime(a: x2r3bd): x4r3bd
    |> xtime(a: x4r3bd): x8r3bd
    |> idv(v: x8r3ba ^ x4r3ba ^ x2r3ba ^ x8r3bb ^ x2r3bb ^ imr3bb ^ x8r3bc ^ x4r3bc ^ imr3bc ^ x8r3bd ^ imr3bd): yr3b0
    |> idv(v: x8r3ba ^ imr3ba ^ x8r3bb ^ x4r3bb ^ x2r3bb ^ x8r3bc ^ x2r3bc ^ imr3bc ^ x8r3bd ^ x4r3bd ^ imr3bd): yr3b1
    |> idv(v: x8r3ba ^ x4r3ba ^ imr3ba ^ x8r3bb ^ imr3bb ^ x8r3bc ^ x4r3bc ^ x2r3bc ^ x8r3bd ^ x2r3bd ^ imr3bd): yr3b2
    |> idv(v: x8r3ba ^ x2r3ba ^ imr3ba ^ x8r3bb ^ x4r3bb ^ imr3bb ^ x8r3bc ^ imr3bc ^ x8r3bd ^ x4r3bd ^ x2r3bd): yr3b3
    |> std/grid:stored { st[4].v: yr3b0, st[5].v: yr3b1, st[6].v: yr3b2, st[7].v: yr3b3 }
    |> sread(idx: 8): imr3ca
    |> xtime(a: imr3ca): x2r3ca
    |> xtime(a: x2r3ca): x4r3ca
    |> xtime(a: x4r3ca): x8r3ca
    |> sread(idx: 9): imr3cb
    |> xtime(a: imr3cb): x2r3cb
    |> xtime(a: x2r3cb): x4r3cb
    |> xtime(a: x4r3cb): x8r3cb
    |> sread(idx: 10): imr3cc
    |> xtime(a: imr3cc): x2r3cc
    |> xtime(a: x2r3cc): x4r3cc
    |> xtime(a: x4r3cc): x8r3cc
    |> sread(idx: 11): imr3cd
    |> xtime(a: imr3cd): x2r3cd
    |> xtime(a: x2r3cd): x4r3cd
    |> xtime(a: x4r3cd): x8r3cd
    |> idv(v: x8r3ca ^ x4r3ca ^ x2r3ca ^ x8r3cb ^ x2r3cb ^ imr3cb ^ x8r3cc ^ x4r3cc ^ imr3cc ^ x8r3cd ^ imr3cd): yr3c0
    |> idv(v: x8r3ca ^ imr3ca ^ x8r3cb ^ x4r3cb ^ x2r3cb ^ x8r3cc ^ x2r3cc ^ imr3cc ^ x8r3cd ^ x4r3cd ^ imr3cd): yr3c1
    |> idv(v: x8r3ca ^ x4r3ca ^ imr3ca ^ x8r3cb ^ imr3cb ^ x8r3cc ^ x4r3cc ^ x2r3cc ^ x8r3cd ^ x2r3cd ^ imr3cd): yr3c2
    |> idv(v: x8r3ca ^ x2r3ca ^ imr3ca ^ x8r3cb ^ x4r3cb ^ imr3cb ^ x8r3cc ^ imr3cc ^ x8r3cd ^ x4r3cd ^ x2r3cd): yr3c3
    |> std/grid:stored { st[8].v: yr3c0, st[9].v: yr3c1, st[10].v: yr3c2, st[11].v: yr3c3 }
    |> sread(idx: 12): imr3da
    |> xtime(a: imr3da): x2r3da
    |> xtime(a: x2r3da): x4r3da
    |> xtime(a: x4r3da): x8r3da
    |> sread(idx: 13): imr3db
    |> xtime(a: imr3db): x2r3db
    |> xtime(a: x2r3db): x4r3db
    |> xtime(a: x4r3db): x8r3db
    |> sread(idx: 14): imr3dc
    |> xtime(a: imr3dc): x2r3dc
    |> xtime(a: x2r3dc): x4r3dc
    |> xtime(a: x4r3dc): x8r3dc
    |> sread(idx: 15): imr3dd
    |> xtime(a: imr3dd): x2r3dd
    |> xtime(a: x2r3dd): x4r3dd
    |> xtime(a: x4r3dd): x8r3dd
    |> idv(v: x8r3da ^ x4r3da ^ x2r3da ^ x8r3db ^ x2r3db ^ imr3db ^ x8r3dc ^ x4r3dc ^ imr3dc ^ x8r3dd ^ imr3dd): yr3d0
    |> idv(v: x8r3da ^ imr3da ^ x8r3db ^ x4r3db ^ x2r3db ^ x8r3dc ^ x2r3dc ^ imr3dc ^ x8r3dd ^ x4r3dd ^ imr3dd): yr3d1
    |> idv(v: x8r3da ^ x4r3da ^ imr3da ^ x8r3db ^ imr3db ^ x8r3dc ^ x4r3dc ^ x2r3dc ^ x8r3dd ^ x2r3dd ^ imr3dd): yr3d2
    |> idv(v: x8r3da ^ x2r3da ^ imr3da ^ x8r3db ^ x4r3db ^ imr3db ^ x8r3dc ^ imr3dc ^ x8r3dd ^ x4r3dd ^ x2r3dd): yr3d3
    |> std/grid:stored { st[12].v: yr3d0, st[13].v: yr3d1, st[14].v: yr3d2, st[15].v: yr3d3 }
    |> sread(idx: 13): ws713
    |> sread(idx: 9): ws79
    |> sread(idx: 5): ws75
    |> sread(idx: 1): ws71
    |> sread(idx: 2): ws72
    |> sread(idx: 10): ws710
    |> sread(idx: 6): ws76
    |> sread(idx: 14): ws714
    |> sread(idx: 3): ws73
    |> sread(idx: 7): ws77
    |> sread(idx: 11): ws711
    |> sread(idx: 15): ws715
    |> std/grid:stored { st[1].v: ws713, st[5].v: ws71, st[9].v: ws75, st[13].v: ws79, st[2].v: ws710, st[6].v: ws714, st[10].v: ws72, st[14].v: ws76, st[3].v: ws77, st[7].v: ws711, st[11].v: ws715, st[15].v: ws73 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr30
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr31
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr32
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr33
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr34
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr35
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr36
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr37
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr38
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr39
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr310
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr311
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr312
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr313
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr314
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr315
    |> std/grid:stored { st[0].v: isbr30 , st[1].v: isbr31 , st[2].v: isbr32 , st[3].v: isbr33 , st[4].v: isbr34 , st[5].v: isbr35 , st[6].v: isbr36 , st[7].v: isbr37 , st[8].v: isbr38 , st[9].v: isbr39 , st[10].v: isbr310 , st[11].v: isbr311 , st[12].v: isbr312 , st[13].v: isbr313 , st[14].v: isbr314 , st[15].v: isbr315 }
    |> sread(idx: 0): akr20
    |> sread(idx: 1): akr21
    |> sread(idx: 2): akr22
    |> sread(idx: 3): akr23
    |> sread(idx: 4): akr24
    |> sread(idx: 5): akr25
    |> sread(idx: 6): akr26
    |> sread(idx: 7): akr27
    |> sread(idx: 8): akr28
    |> sread(idx: 9): akr29
    |> sread(idx: 10): akr210
    |> sread(idx: 11): akr211
    |> sread(idx: 12): akr212
    |> sread(idx: 13): akr213
    |> sread(idx: 14): akr214
    |> sread(idx: 15): akr215
    |> std/grid:stored { st[0].v: akr20 ^ rk[32].v , st[1].v: akr21 ^ rk[33].v , st[2].v: akr22 ^ rk[34].v , st[3].v: akr23 ^ rk[35].v , st[4].v: akr24 ^ rk[36].v , st[5].v: akr25 ^ rk[37].v , st[6].v: akr26 ^ rk[38].v , st[7].v: akr27 ^ rk[39].v , st[8].v: akr28 ^ rk[40].v , st[9].v: akr29 ^ rk[41].v , st[10].v: akr210 ^ rk[42].v , st[11].v: akr211 ^ rk[43].v , st[12].v: akr212 ^ rk[44].v , st[13].v: akr213 ^ rk[45].v , st[14].v: akr214 ^ rk[46].v , st[15].v: akr215 ^ rk[47].v }
    |> sread(idx: 0): imr2aa
    |> xtime(a: imr2aa): x2r2aa
    |> xtime(a: x2r2aa): x4r2aa
    |> xtime(a: x4r2aa): x8r2aa
    |> sread(idx: 1): imr2ab
    |> xtime(a: imr2ab): x2r2ab
    |> xtime(a: x2r2ab): x4r2ab
    |> xtime(a: x4r2ab): x8r2ab
    |> sread(idx: 2): imr2ac
    |> xtime(a: imr2ac): x2r2ac
    |> xtime(a: x2r2ac): x4r2ac
    |> xtime(a: x4r2ac): x8r2ac
    |> sread(idx: 3): imr2ad
    |> xtime(a: imr2ad): x2r2ad
    |> xtime(a: x2r2ad): x4r2ad
    |> xtime(a: x4r2ad): x8r2ad
    |> idv(v: x8r2aa ^ x4r2aa ^ x2r2aa ^ x8r2ab ^ x2r2ab ^ imr2ab ^ x8r2ac ^ x4r2ac ^ imr2ac ^ x8r2ad ^ imr2ad): yr2a0
    |> idv(v: x8r2aa ^ imr2aa ^ x8r2ab ^ x4r2ab ^ x2r2ab ^ x8r2ac ^ x2r2ac ^ imr2ac ^ x8r2ad ^ x4r2ad ^ imr2ad): yr2a1
    |> idv(v: x8r2aa ^ x4r2aa ^ imr2aa ^ x8r2ab ^ imr2ab ^ x8r2ac ^ x4r2ac ^ x2r2ac ^ x8r2ad ^ x2r2ad ^ imr2ad): yr2a2
    |> idv(v: x8r2aa ^ x2r2aa ^ imr2aa ^ x8r2ab ^ x4r2ab ^ imr2ab ^ x8r2ac ^ imr2ac ^ x8r2ad ^ x4r2ad ^ x2r2ad): yr2a3
    |> std/grid:stored { st[0].v: yr2a0, st[1].v: yr2a1, st[2].v: yr2a2, st[3].v: yr2a3 }
    |> sread(idx: 4): imr2ba
    |> xtime(a: imr2ba): x2r2ba
    |> xtime(a: x2r2ba): x4r2ba
    |> xtime(a: x4r2ba): x8r2ba
    |> sread(idx: 5): imr2bb
    |> xtime(a: imr2bb): x2r2bb
    |> xtime(a: x2r2bb): x4r2bb
    |> xtime(a: x4r2bb): x8r2bb
    |> sread(idx: 6): imr2bc
    |> xtime(a: imr2bc): x2r2bc
    |> xtime(a: x2r2bc): x4r2bc
    |> xtime(a: x4r2bc): x8r2bc
    |> sread(idx: 7): imr2bd
    |> xtime(a: imr2bd): x2r2bd
    |> xtime(a: x2r2bd): x4r2bd
    |> xtime(a: x4r2bd): x8r2bd
    |> idv(v: x8r2ba ^ x4r2ba ^ x2r2ba ^ x8r2bb ^ x2r2bb ^ imr2bb ^ x8r2bc ^ x4r2bc ^ imr2bc ^ x8r2bd ^ imr2bd): yr2b0
    |> idv(v: x8r2ba ^ imr2ba ^ x8r2bb ^ x4r2bb ^ x2r2bb ^ x8r2bc ^ x2r2bc ^ imr2bc ^ x8r2bd ^ x4r2bd ^ imr2bd): yr2b1
    |> idv(v: x8r2ba ^ x4r2ba ^ imr2ba ^ x8r2bb ^ imr2bb ^ x8r2bc ^ x4r2bc ^ x2r2bc ^ x8r2bd ^ x2r2bd ^ imr2bd): yr2b2
    |> idv(v: x8r2ba ^ x2r2ba ^ imr2ba ^ x8r2bb ^ x4r2bb ^ imr2bb ^ x8r2bc ^ imr2bc ^ x8r2bd ^ x4r2bd ^ x2r2bd): yr2b3
    |> std/grid:stored { st[4].v: yr2b0, st[5].v: yr2b1, st[6].v: yr2b2, st[7].v: yr2b3 }
    |> sread(idx: 8): imr2ca
    |> xtime(a: imr2ca): x2r2ca
    |> xtime(a: x2r2ca): x4r2ca
    |> xtime(a: x4r2ca): x8r2ca
    |> sread(idx: 9): imr2cb
    |> xtime(a: imr2cb): x2r2cb
    |> xtime(a: x2r2cb): x4r2cb
    |> xtime(a: x4r2cb): x8r2cb
    |> sread(idx: 10): imr2cc
    |> xtime(a: imr2cc): x2r2cc
    |> xtime(a: x2r2cc): x4r2cc
    |> xtime(a: x4r2cc): x8r2cc
    |> sread(idx: 11): imr2cd
    |> xtime(a: imr2cd): x2r2cd
    |> xtime(a: x2r2cd): x4r2cd
    |> xtime(a: x4r2cd): x8r2cd
    |> idv(v: x8r2ca ^ x4r2ca ^ x2r2ca ^ x8r2cb ^ x2r2cb ^ imr2cb ^ x8r2cc ^ x4r2cc ^ imr2cc ^ x8r2cd ^ imr2cd): yr2c0
    |> idv(v: x8r2ca ^ imr2ca ^ x8r2cb ^ x4r2cb ^ x2r2cb ^ x8r2cc ^ x2r2cc ^ imr2cc ^ x8r2cd ^ x4r2cd ^ imr2cd): yr2c1
    |> idv(v: x8r2ca ^ x4r2ca ^ imr2ca ^ x8r2cb ^ imr2cb ^ x8r2cc ^ x4r2cc ^ x2r2cc ^ x8r2cd ^ x2r2cd ^ imr2cd): yr2c2
    |> idv(v: x8r2ca ^ x2r2ca ^ imr2ca ^ x8r2cb ^ x4r2cb ^ imr2cb ^ x8r2cc ^ imr2cc ^ x8r2cd ^ x4r2cd ^ x2r2cd): yr2c3
    |> std/grid:stored { st[8].v: yr2c0, st[9].v: yr2c1, st[10].v: yr2c2, st[11].v: yr2c3 }
    |> sread(idx: 12): imr2da
    |> xtime(a: imr2da): x2r2da
    |> xtime(a: x2r2da): x4r2da
    |> xtime(a: x4r2da): x8r2da
    |> sread(idx: 13): imr2db
    |> xtime(a: imr2db): x2r2db
    |> xtime(a: x2r2db): x4r2db
    |> xtime(a: x4r2db): x8r2db
    |> sread(idx: 14): imr2dc
    |> xtime(a: imr2dc): x2r2dc
    |> xtime(a: x2r2dc): x4r2dc
    |> xtime(a: x4r2dc): x8r2dc
    |> sread(idx: 15): imr2dd
    |> xtime(a: imr2dd): x2r2dd
    |> xtime(a: x2r2dd): x4r2dd
    |> xtime(a: x4r2dd): x8r2dd
    |> idv(v: x8r2da ^ x4r2da ^ x2r2da ^ x8r2db ^ x2r2db ^ imr2db ^ x8r2dc ^ x4r2dc ^ imr2dc ^ x8r2dd ^ imr2dd): yr2d0
    |> idv(v: x8r2da ^ imr2da ^ x8r2db ^ x4r2db ^ x2r2db ^ x8r2dc ^ x2r2dc ^ imr2dc ^ x8r2dd ^ x4r2dd ^ imr2dd): yr2d1
    |> idv(v: x8r2da ^ x4r2da ^ imr2da ^ x8r2db ^ imr2db ^ x8r2dc ^ x4r2dc ^ x2r2dc ^ x8r2dd ^ x2r2dd ^ imr2dd): yr2d2
    |> idv(v: x8r2da ^ x2r2da ^ imr2da ^ x8r2db ^ x4r2db ^ imr2db ^ x8r2dc ^ imr2dc ^ x8r2dd ^ x4r2dd ^ x2r2dd): yr2d3
    |> std/grid:stored { st[12].v: yr2d0, st[13].v: yr2d1, st[14].v: yr2d2, st[15].v: yr2d3 }
    |> sread(idx: 13): ws813
    |> sread(idx: 9): ws89
    |> sread(idx: 5): ws85
    |> sread(idx: 1): ws81
    |> sread(idx: 2): ws82
    |> sread(idx: 10): ws810
    |> sread(idx: 6): ws86
    |> sread(idx: 14): ws814
    |> sread(idx: 3): ws83
    |> sread(idx: 7): ws87
    |> sread(idx: 11): ws811
    |> sread(idx: 15): ws815
    |> std/grid:stored { st[1].v: ws813, st[5].v: ws81, st[9].v: ws85, st[13].v: ws89, st[2].v: ws810, st[6].v: ws814, st[10].v: ws82, st[14].v: ws86, st[3].v: ws87, st[7].v: ws811, st[11].v: ws815, st[15].v: ws83 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr20
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr21
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr22
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr23
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr24
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr25
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr26
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr27
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr28
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr29
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr210
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr211
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr212
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr213
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr214
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr215
    |> std/grid:stored { st[0].v: isbr20 , st[1].v: isbr21 , st[2].v: isbr22 , st[3].v: isbr23 , st[4].v: isbr24 , st[5].v: isbr25 , st[6].v: isbr26 , st[7].v: isbr27 , st[8].v: isbr28 , st[9].v: isbr29 , st[10].v: isbr210 , st[11].v: isbr211 , st[12].v: isbr212 , st[13].v: isbr213 , st[14].v: isbr214 , st[15].v: isbr215 }
    |> sread(idx: 0): akr10
    |> sread(idx: 1): akr11
    |> sread(idx: 2): akr12
    |> sread(idx: 3): akr13
    |> sread(idx: 4): akr14
    |> sread(idx: 5): akr15
    |> sread(idx: 6): akr16
    |> sread(idx: 7): akr17
    |> sread(idx: 8): akr18
    |> sread(idx: 9): akr19
    |> sread(idx: 10): akr110
    |> sread(idx: 11): akr111
    |> sread(idx: 12): akr112
    |> sread(idx: 13): akr113
    |> sread(idx: 14): akr114
    |> sread(idx: 15): akr115
    |> std/grid:stored { st[0].v: akr10 ^ rk[16].v , st[1].v: akr11 ^ rk[17].v , st[2].v: akr12 ^ rk[18].v , st[3].v: akr13 ^ rk[19].v , st[4].v: akr14 ^ rk[20].v , st[5].v: akr15 ^ rk[21].v , st[6].v: akr16 ^ rk[22].v , st[7].v: akr17 ^ rk[23].v , st[8].v: akr18 ^ rk[24].v , st[9].v: akr19 ^ rk[25].v , st[10].v: akr110 ^ rk[26].v , st[11].v: akr111 ^ rk[27].v , st[12].v: akr112 ^ rk[28].v , st[13].v: akr113 ^ rk[29].v , st[14].v: akr114 ^ rk[30].v , st[15].v: akr115 ^ rk[31].v }
    |> sread(idx: 0): imr1aa
    |> xtime(a: imr1aa): x2r1aa
    |> xtime(a: x2r1aa): x4r1aa
    |> xtime(a: x4r1aa): x8r1aa
    |> sread(idx: 1): imr1ab
    |> xtime(a: imr1ab): x2r1ab
    |> xtime(a: x2r1ab): x4r1ab
    |> xtime(a: x4r1ab): x8r1ab
    |> sread(idx: 2): imr1ac
    |> xtime(a: imr1ac): x2r1ac
    |> xtime(a: x2r1ac): x4r1ac
    |> xtime(a: x4r1ac): x8r1ac
    |> sread(idx: 3): imr1ad
    |> xtime(a: imr1ad): x2r1ad
    |> xtime(a: x2r1ad): x4r1ad
    |> xtime(a: x4r1ad): x8r1ad
    |> idv(v: x8r1aa ^ x4r1aa ^ x2r1aa ^ x8r1ab ^ x2r1ab ^ imr1ab ^ x8r1ac ^ x4r1ac ^ imr1ac ^ x8r1ad ^ imr1ad): yr1a0
    |> idv(v: x8r1aa ^ imr1aa ^ x8r1ab ^ x4r1ab ^ x2r1ab ^ x8r1ac ^ x2r1ac ^ imr1ac ^ x8r1ad ^ x4r1ad ^ imr1ad): yr1a1
    |> idv(v: x8r1aa ^ x4r1aa ^ imr1aa ^ x8r1ab ^ imr1ab ^ x8r1ac ^ x4r1ac ^ x2r1ac ^ x8r1ad ^ x2r1ad ^ imr1ad): yr1a2
    |> idv(v: x8r1aa ^ x2r1aa ^ imr1aa ^ x8r1ab ^ x4r1ab ^ imr1ab ^ x8r1ac ^ imr1ac ^ x8r1ad ^ x4r1ad ^ x2r1ad): yr1a3
    |> std/grid:stored { st[0].v: yr1a0, st[1].v: yr1a1, st[2].v: yr1a2, st[3].v: yr1a3 }
    |> sread(idx: 4): imr1ba
    |> xtime(a: imr1ba): x2r1ba
    |> xtime(a: x2r1ba): x4r1ba
    |> xtime(a: x4r1ba): x8r1ba
    |> sread(idx: 5): imr1bb
    |> xtime(a: imr1bb): x2r1bb
    |> xtime(a: x2r1bb): x4r1bb
    |> xtime(a: x4r1bb): x8r1bb
    |> sread(idx: 6): imr1bc
    |> xtime(a: imr1bc): x2r1bc
    |> xtime(a: x2r1bc): x4r1bc
    |> xtime(a: x4r1bc): x8r1bc
    |> sread(idx: 7): imr1bd
    |> xtime(a: imr1bd): x2r1bd
    |> xtime(a: x2r1bd): x4r1bd
    |> xtime(a: x4r1bd): x8r1bd
    |> idv(v: x8r1ba ^ x4r1ba ^ x2r1ba ^ x8r1bb ^ x2r1bb ^ imr1bb ^ x8r1bc ^ x4r1bc ^ imr1bc ^ x8r1bd ^ imr1bd): yr1b0
    |> idv(v: x8r1ba ^ imr1ba ^ x8r1bb ^ x4r1bb ^ x2r1bb ^ x8r1bc ^ x2r1bc ^ imr1bc ^ x8r1bd ^ x4r1bd ^ imr1bd): yr1b1
    |> idv(v: x8r1ba ^ x4r1ba ^ imr1ba ^ x8r1bb ^ imr1bb ^ x8r1bc ^ x4r1bc ^ x2r1bc ^ x8r1bd ^ x2r1bd ^ imr1bd): yr1b2
    |> idv(v: x8r1ba ^ x2r1ba ^ imr1ba ^ x8r1bb ^ x4r1bb ^ imr1bb ^ x8r1bc ^ imr1bc ^ x8r1bd ^ x4r1bd ^ x2r1bd): yr1b3
    |> std/grid:stored { st[4].v: yr1b0, st[5].v: yr1b1, st[6].v: yr1b2, st[7].v: yr1b3 }
    |> sread(idx: 8): imr1ca
    |> xtime(a: imr1ca): x2r1ca
    |> xtime(a: x2r1ca): x4r1ca
    |> xtime(a: x4r1ca): x8r1ca
    |> sread(idx: 9): imr1cb
    |> xtime(a: imr1cb): x2r1cb
    |> xtime(a: x2r1cb): x4r1cb
    |> xtime(a: x4r1cb): x8r1cb
    |> sread(idx: 10): imr1cc
    |> xtime(a: imr1cc): x2r1cc
    |> xtime(a: x2r1cc): x4r1cc
    |> xtime(a: x4r1cc): x8r1cc
    |> sread(idx: 11): imr1cd
    |> xtime(a: imr1cd): x2r1cd
    |> xtime(a: x2r1cd): x4r1cd
    |> xtime(a: x4r1cd): x8r1cd
    |> idv(v: x8r1ca ^ x4r1ca ^ x2r1ca ^ x8r1cb ^ x2r1cb ^ imr1cb ^ x8r1cc ^ x4r1cc ^ imr1cc ^ x8r1cd ^ imr1cd): yr1c0
    |> idv(v: x8r1ca ^ imr1ca ^ x8r1cb ^ x4r1cb ^ x2r1cb ^ x8r1cc ^ x2r1cc ^ imr1cc ^ x8r1cd ^ x4r1cd ^ imr1cd): yr1c1
    |> idv(v: x8r1ca ^ x4r1ca ^ imr1ca ^ x8r1cb ^ imr1cb ^ x8r1cc ^ x4r1cc ^ x2r1cc ^ x8r1cd ^ x2r1cd ^ imr1cd): yr1c2
    |> idv(v: x8r1ca ^ x2r1ca ^ imr1ca ^ x8r1cb ^ x4r1cb ^ imr1cb ^ x8r1cc ^ imr1cc ^ x8r1cd ^ x4r1cd ^ x2r1cd): yr1c3
    |> std/grid:stored { st[8].v: yr1c0, st[9].v: yr1c1, st[10].v: yr1c2, st[11].v: yr1c3 }
    |> sread(idx: 12): imr1da
    |> xtime(a: imr1da): x2r1da
    |> xtime(a: x2r1da): x4r1da
    |> xtime(a: x4r1da): x8r1da
    |> sread(idx: 13): imr1db
    |> xtime(a: imr1db): x2r1db
    |> xtime(a: x2r1db): x4r1db
    |> xtime(a: x4r1db): x8r1db
    |> sread(idx: 14): imr1dc
    |> xtime(a: imr1dc): x2r1dc
    |> xtime(a: x2r1dc): x4r1dc
    |> xtime(a: x4r1dc): x8r1dc
    |> sread(idx: 15): imr1dd
    |> xtime(a: imr1dd): x2r1dd
    |> xtime(a: x2r1dd): x4r1dd
    |> xtime(a: x4r1dd): x8r1dd
    |> idv(v: x8r1da ^ x4r1da ^ x2r1da ^ x8r1db ^ x2r1db ^ imr1db ^ x8r1dc ^ x4r1dc ^ imr1dc ^ x8r1dd ^ imr1dd): yr1d0
    |> idv(v: x8r1da ^ imr1da ^ x8r1db ^ x4r1db ^ x2r1db ^ x8r1dc ^ x2r1dc ^ imr1dc ^ x8r1dd ^ x4r1dd ^ imr1dd): yr1d1
    |> idv(v: x8r1da ^ x4r1da ^ imr1da ^ x8r1db ^ imr1db ^ x8r1dc ^ x4r1dc ^ x2r1dc ^ x8r1dd ^ x2r1dd ^ imr1dd): yr1d2
    |> idv(v: x8r1da ^ x2r1da ^ imr1da ^ x8r1db ^ x4r1db ^ imr1db ^ x8r1dc ^ imr1dc ^ x8r1dd ^ x4r1dd ^ x2r1dd): yr1d3
    |> std/grid:stored { st[12].v: yr1d0, st[13].v: yr1d1, st[14].v: yr1d2, st[15].v: yr1d3 }
    |> sread(idx: 13): ws913
    |> sread(idx: 9): ws99
    |> sread(idx: 5): ws95
    |> sread(idx: 1): ws91
    |> sread(idx: 2): ws92
    |> sread(idx: 10): ws910
    |> sread(idx: 6): ws96
    |> sread(idx: 14): ws914
    |> sread(idx: 3): ws93
    |> sread(idx: 7): ws97
    |> sread(idx: 11): ws911
    |> sread(idx: 15): ws915
    |> std/grid:stored { st[1].v: ws913, st[5].v: ws91, st[9].v: ws95, st[13].v: ws99, st[2].v: ws910, st[6].v: ws914, st[10].v: ws92, st[14].v: ws96, st[3].v: ws97, st[7].v: ws911, st[11].v: ws915, st[15].v: ws93 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbr10
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbr11
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbr12
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbr13
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbr14
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbr15
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbr16
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbr17
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbr18
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbr19
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbr110
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbr111
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbr112
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbr113
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbr114
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbr115
    |> std/grid:stored { st[0].v: isbr10 , st[1].v: isbr11 , st[2].v: isbr12 , st[3].v: isbr13 , st[4].v: isbr14 , st[5].v: isbr15 , st[6].v: isbr16 , st[7].v: isbr17 , st[8].v: isbr18 , st[9].v: isbr19 , st[10].v: isbr110 , st[11].v: isbr111 , st[12].v: isbr112 , st[13].v: isbr113 , st[14].v: isbr114 , st[15].v: isbr115 }
    |> sread(idx: 0): akf0
    |> sread(idx: 1): akf1
    |> sread(idx: 2): akf2
    |> sread(idx: 3): akf3
    |> sread(idx: 4): akf4
    |> sread(idx: 5): akf5
    |> sread(idx: 6): akf6
    |> sread(idx: 7): akf7
    |> sread(idx: 8): akf8
    |> sread(idx: 9): akf9
    |> sread(idx: 10): akf10
    |> sread(idx: 11): akf11
    |> sread(idx: 12): akf12
    |> sread(idx: 13): akf13
    |> sread(idx: 14): akf14
    |> sread(idx: 15): akf15
    |> std/grid:stored { st[0].v: akf0 ^ rk[0].v , st[1].v: akf1 ^ rk[1].v , st[2].v: akf2 ^ rk[2].v , st[3].v: akf3 ^ rk[3].v , st[4].v: akf4 ^ rk[4].v , st[5].v: akf5 ^ rk[5].v , st[6].v: akf6 ^ rk[6].v , st[7].v: akf7 ^ rk[7].v , st[8].v: akf8 ^ rk[8].v , st[9].v: akf9 ^ rk[9].v , st[10].v: akf10 ^ rk[10].v , st[11].v: akf11 ^ rk[11].v , st[12].v: akf12 ^ rk[12].v , st[13].v: akf13 ^ rk[13].v , st[14].v: akf14 ^ rk[14].v , st[15].v: akf15 ^ rk[15].v }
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
keyfill = if(k >= 16)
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
|> ekword(isrot: 1, i: 4, rcv: 1): _
|> ekword(isrot: 0, i: 5, rcv: 1): _
|> ekword(isrot: 0, i: 6, rcv: 1): _
|> ekword(isrot: 0, i: 7, rcv: 1): _
|> ekword(isrot: 1, i: 8, rcv: 2): _
|> ekword(isrot: 0, i: 9, rcv: 2): _
|> ekword(isrot: 0, i: 10, rcv: 2): _
|> ekword(isrot: 0, i: 11, rcv: 2): _
|> ekword(isrot: 1, i: 12, rcv: 4): _
|> ekword(isrot: 0, i: 13, rcv: 4): _
|> ekword(isrot: 0, i: 14, rcv: 4): _
|> ekword(isrot: 0, i: 15, rcv: 4): _
|> ekword(isrot: 1, i: 16, rcv: 8): _
|> ekword(isrot: 0, i: 17, rcv: 8): _
|> ekword(isrot: 0, i: 18, rcv: 8): _
|> ekword(isrot: 0, i: 19, rcv: 8): _
|> ekword(isrot: 1, i: 20, rcv: 16): _
|> ekword(isrot: 0, i: 21, rcv: 16): _
|> ekword(isrot: 0, i: 22, rcv: 16): _
|> ekword(isrot: 0, i: 23, rcv: 16): _
|> ekword(isrot: 1, i: 24, rcv: 32): _
|> ekword(isrot: 0, i: 25, rcv: 32): _
|> ekword(isrot: 0, i: 26, rcv: 32): _
|> ekword(isrot: 0, i: 27, rcv: 32): _
|> ekword(isrot: 1, i: 28, rcv: 64): _
|> ekword(isrot: 0, i: 29, rcv: 64): _
|> ekword(isrot: 0, i: 30, rcv: 64): _
|> ekword(isrot: 0, i: 31, rcv: 64): _
|> ekword(isrot: 1, i: 32, rcv: 128): _
|> ekword(isrot: 0, i: 33, rcv: 128): _
|> ekword(isrot: 0, i: 34, rcv: 128): _
|> ekword(isrot: 0, i: 35, rcv: 128): _
|> ekword(isrot: 1, i: 36, rcv: 27): _
|> ekword(isrot: 0, i: 37, rcv: 27): _
|> ekword(isrot: 0, i: 38, rcv: 27): _
|> ekword(isrot: 0, i: 39, rcv: 27): _
|> ekword(isrot: 1, i: 40, rcv: 54): _
|> ekword(isrot: 0, i: 41, rcv: 54): _
|> ekword(isrot: 0, i: 42, rcv: 54): _
|> ekword(isrot: 0, i: 43, rcv: 54): _
|> blkfill(k: 0): _
|> for(0..100000)
    ! each _
        |> aesdec(): _
    | done
|> hxout(): _
|> std/io:print(hxview)

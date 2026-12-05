import std/io
import std/grid
import std/store

std/grid:new(sbox, size: 256) { v: 0[u32] }
std/grid:new(inv, size: 256) { v: 0[u32] }
std/grid:new(rk, size: 240) { v: 0[u32] }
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
pub tor ekword { mode: i64, i: i64, rcv: u32 } -> i64
ekword = if(mode == 2)
| then
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4))].v): a0
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 1))].v): a1
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 2))].v): a2
    |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 3))].v): a3
    |> idv(v: sbox[@as(usize, @intCast(a0))].v): nt0
    |> idv(v: sbox[@as(usize, @intCast(a1))].v): nt1
    |> idv(v: sbox[@as(usize, @intCast(a2))].v): nt2
    |> idv(v: sbox[@as(usize, @intCast(a3))].v): nt3
    |> idv(v: rk[@as(usize, @intCast((i - 8) * 4))].v): b0
    |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 1))].v): b1
    |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 2))].v): b2
    |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 3))].v): b3
    |> std/grid:stored { rk[@as(usize, @intCast(i * 4))].v: b0 ^ nt0, rk[@as(usize, @intCast(i * 4 + 1))].v: b1 ^ nt1, rk[@as(usize, @intCast(i * 4 + 2))].v: b2 ^ nt2, rk[@as(usize, @intCast(i * 4 + 3))].v: b3 ^ nt3 }
    |> ret0(): _ -> 0
| else
    |> if(mode == 1)
        | then
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4))].v): a0
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 1))].v): a1
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 2))].v): a2
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 3))].v): a3
            |> idv(v: sbox[@as(usize, @intCast(a1))].v): sb1
            |> idv(v: sbox[@as(usize, @intCast(a2))].v): sb2
            |> idv(v: sbox[@as(usize, @intCast(a3))].v): sb3
            |> idv(v: sbox[@as(usize, @intCast(a0))].v): sb0
            |> idv(v: sb1 ^ rcv): nt0
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4))].v): b0
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 1))].v): b1
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 2))].v): b2
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 3))].v): b3
            |> std/grid:stored { rk[@as(usize, @intCast(i * 4))].v: b0 ^ nt0, rk[@as(usize, @intCast(i * 4 + 1))].v: b1 ^ sb2, rk[@as(usize, @intCast(i * 4 + 2))].v: b2 ^ sb3, rk[@as(usize, @intCast(i * 4 + 3))].v: b3 ^ sb0 }
            |> ret0(): _ -> 0
        | else
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4))].v): t0
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 1))].v): t1
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 2))].v): t2
            |> idv(v: rk[@as(usize, @intCast((i - 1) * 4 + 3))].v): t3
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4))].v): b0
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 1))].v): b1
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 2))].v): b2
            |> idv(v: rk[@as(usize, @intCast((i - 8) * 4 + 3))].v): b3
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

pub tor dkinit {} -> i64
dkinit = idv(v: 0): _
    |> sread(idx: 0): akai0
    |> sread(idx: 1): akai1
    |> sread(idx: 2): akai2
    |> sread(idx: 3): akai3
    |> sread(idx: 4): akai4
    |> sread(idx: 5): akai5
    |> sread(idx: 6): akai6
    |> sread(idx: 7): akai7
    |> sread(idx: 8): akai8
    |> sread(idx: 9): akai9
    |> sread(idx: 10): akai10
    |> sread(idx: 11): akai11
    |> sread(idx: 12): akai12
    |> sread(idx: 13): akai13
    |> sread(idx: 14): akai14
    |> sread(idx: 15): akai15
    |> std/grid:stored { st[0].v: akai0 ^ rk[224].v , st[1].v: akai1 ^ rk[225].v , st[2].v: akai2 ^ rk[226].v , st[3].v: akai3 ^ rk[227].v , st[4].v: akai4 ^ rk[228].v , st[5].v: akai5 ^ rk[229].v , st[6].v: akai6 ^ rk[230].v , st[7].v: akai7 ^ rk[231].v , st[8].v: akai8 ^ rk[232].v , st[9].v: akai9 ^ rk[233].v , st[10].v: akai10 ^ rk[234].v , st[11].v: akai11 ^ rk[235].v , st[12].v: akai12 ^ rk[236].v , st[13].v: akai13 ^ rk[237].v , st[14].v: akai14 ^ rk[238].v , st[15].v: akai15 ^ rk[239].v }
    |> sread(idx: 13): wwi13
    |> sread(idx: 9): wwi9
    |> sread(idx: 5): wwi5
    |> sread(idx: 1): wwi1
    |> sread(idx: 2): wwi2
    |> sread(idx: 10): wwi10
    |> sread(idx: 6): wwi6
    |> sread(idx: 14): wwi14
    |> sread(idx: 3): wwi3
    |> sread(idx: 7): wwi7
    |> sread(idx: 11): wwi11
    |> sread(idx: 15): wwi15
    |> std/grid:stored { st[1].v: wwi13, st[5].v: wwi1, st[9].v: wwi5, st[13].v: wwi9, st[2].v: wwi10, st[6].v: wwi14, st[10].v: wwi2, st[14].v: wwi6, st[3].v: wwi7, st[7].v: wwi11, st[11].v: wwi15, st[15].v: wwi3 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbai20
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbai21
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbai22
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbai23
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbai24
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbai25
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbai26
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbai27
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbai28
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbai29
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbai210
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbai211
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbai212
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbai213
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbai214
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbai215
    |> std/grid:stored { st[0].v: isbai20 , st[1].v: isbai21 , st[2].v: isbai22 , st[3].v: isbai23 , st[4].v: isbai24 , st[5].v: isbai25 , st[6].v: isbai26 , st[7].v: isbai27 , st[8].v: isbai28 , st[9].v: isbai29 , st[10].v: isbai210 , st[11].v: isbai211 , st[12].v: isbai212 , st[13].v: isbai213 , st[14].v: isbai214 , st[15].v: isbai215 }
    |> ret0(): _ -> 0

pub tor dkr13 {} -> i64
dkr13 = idv(v: 0): _
    |> sread(idx: 0): aka130
    |> sread(idx: 1): aka131
    |> sread(idx: 2): aka132
    |> sread(idx: 3): aka133
    |> sread(idx: 4): aka134
    |> sread(idx: 5): aka135
    |> sread(idx: 6): aka136
    |> sread(idx: 7): aka137
    |> sread(idx: 8): aka138
    |> sread(idx: 9): aka139
    |> sread(idx: 10): aka1310
    |> sread(idx: 11): aka1311
    |> sread(idx: 12): aka1312
    |> sread(idx: 13): aka1313
    |> sread(idx: 14): aka1314
    |> sread(idx: 15): aka1315
    |> std/grid:stored { st[0].v: aka130 ^ rk[208].v , st[1].v: aka131 ^ rk[209].v , st[2].v: aka132 ^ rk[210].v , st[3].v: aka133 ^ rk[211].v , st[4].v: aka134 ^ rk[212].v , st[5].v: aka135 ^ rk[213].v , st[6].v: aka136 ^ rk[214].v , st[7].v: aka137 ^ rk[215].v , st[8].v: aka138 ^ rk[216].v , st[9].v: aka139 ^ rk[217].v , st[10].v: aka1310 ^ rk[218].v , st[11].v: aka1311 ^ rk[219].v , st[12].v: aka1312 ^ rk[220].v , st[13].v: aka1313 ^ rk[221].v , st[14].v: aka1314 ^ rk[222].v , st[15].v: aka1315 ^ rk[223].v }
    |> sread(idx: 0): imm130a
    |> xtime(a: imm130a): x2m130a
    |> xtime(a: x2m130a): x4m130a
    |> xtime(a: x4m130a): x8m130a
    |> sread(idx: 1): imm130b
    |> xtime(a: imm130b): x2m130b
    |> xtime(a: x2m130b): x4m130b
    |> xtime(a: x4m130b): x8m130b
    |> sread(idx: 2): imm130c
    |> xtime(a: imm130c): x2m130c
    |> xtime(a: x2m130c): x4m130c
    |> xtime(a: x4m130c): x8m130c
    |> sread(idx: 3): imm130d
    |> xtime(a: imm130d): x2m130d
    |> xtime(a: x2m130d): x4m130d
    |> xtime(a: x4m130d): x8m130d
    |> idv(v: x8m130a ^ x4m130a ^ x2m130a ^ x8m130b ^ x2m130b ^ imm130b ^ x8m130c ^ x4m130c ^ imm130c ^ x8m130d ^ imm130d): ym1300
    |> idv(v: x8m130a ^ imm130a ^ x8m130b ^ x4m130b ^ x2m130b ^ x8m130c ^ x2m130c ^ imm130c ^ x8m130d ^ x4m130d ^ imm130d): ym1301
    |> idv(v: x8m130a ^ x4m130a ^ imm130a ^ x8m130b ^ imm130b ^ x8m130c ^ x4m130c ^ x2m130c ^ x8m130d ^ x2m130d ^ imm130d): ym1302
    |> idv(v: x8m130a ^ x2m130a ^ imm130a ^ x8m130b ^ x4m130b ^ imm130b ^ x8m130c ^ imm130c ^ x8m130d ^ x4m130d ^ x2m130d): ym1303
    |> std/grid:stored { st[0].v: ym1300, st[1].v: ym1301, st[2].v: ym1302, st[3].v: ym1303 }
    |> sread(idx: 4): imm131a
    |> xtime(a: imm131a): x2m131a
    |> xtime(a: x2m131a): x4m131a
    |> xtime(a: x4m131a): x8m131a
    |> sread(idx: 5): imm131b
    |> xtime(a: imm131b): x2m131b
    |> xtime(a: x2m131b): x4m131b
    |> xtime(a: x4m131b): x8m131b
    |> sread(idx: 6): imm131c
    |> xtime(a: imm131c): x2m131c
    |> xtime(a: x2m131c): x4m131c
    |> xtime(a: x4m131c): x8m131c
    |> sread(idx: 7): imm131d
    |> xtime(a: imm131d): x2m131d
    |> xtime(a: x2m131d): x4m131d
    |> xtime(a: x4m131d): x8m131d
    |> idv(v: x8m131a ^ x4m131a ^ x2m131a ^ x8m131b ^ x2m131b ^ imm131b ^ x8m131c ^ x4m131c ^ imm131c ^ x8m131d ^ imm131d): ym1310
    |> idv(v: x8m131a ^ imm131a ^ x8m131b ^ x4m131b ^ x2m131b ^ x8m131c ^ x2m131c ^ imm131c ^ x8m131d ^ x4m131d ^ imm131d): ym1311
    |> idv(v: x8m131a ^ x4m131a ^ imm131a ^ x8m131b ^ imm131b ^ x8m131c ^ x4m131c ^ x2m131c ^ x8m131d ^ x2m131d ^ imm131d): ym1312
    |> idv(v: x8m131a ^ x2m131a ^ imm131a ^ x8m131b ^ x4m131b ^ imm131b ^ x8m131c ^ imm131c ^ x8m131d ^ x4m131d ^ x2m131d): ym1313
    |> std/grid:stored { st[4].v: ym1310, st[5].v: ym1311, st[6].v: ym1312, st[7].v: ym1313 }
    |> sread(idx: 8): imm132a
    |> xtime(a: imm132a): x2m132a
    |> xtime(a: x2m132a): x4m132a
    |> xtime(a: x4m132a): x8m132a
    |> sread(idx: 9): imm132b
    |> xtime(a: imm132b): x2m132b
    |> xtime(a: x2m132b): x4m132b
    |> xtime(a: x4m132b): x8m132b
    |> sread(idx: 10): imm132c
    |> xtime(a: imm132c): x2m132c
    |> xtime(a: x2m132c): x4m132c
    |> xtime(a: x4m132c): x8m132c
    |> sread(idx: 11): imm132d
    |> xtime(a: imm132d): x2m132d
    |> xtime(a: x2m132d): x4m132d
    |> xtime(a: x4m132d): x8m132d
    |> idv(v: x8m132a ^ x4m132a ^ x2m132a ^ x8m132b ^ x2m132b ^ imm132b ^ x8m132c ^ x4m132c ^ imm132c ^ x8m132d ^ imm132d): ym1320
    |> idv(v: x8m132a ^ imm132a ^ x8m132b ^ x4m132b ^ x2m132b ^ x8m132c ^ x2m132c ^ imm132c ^ x8m132d ^ x4m132d ^ imm132d): ym1321
    |> idv(v: x8m132a ^ x4m132a ^ imm132a ^ x8m132b ^ imm132b ^ x8m132c ^ x4m132c ^ x2m132c ^ x8m132d ^ x2m132d ^ imm132d): ym1322
    |> idv(v: x8m132a ^ x2m132a ^ imm132a ^ x8m132b ^ x4m132b ^ imm132b ^ x8m132c ^ imm132c ^ x8m132d ^ x4m132d ^ x2m132d): ym1323
    |> std/grid:stored { st[8].v: ym1320, st[9].v: ym1321, st[10].v: ym1322, st[11].v: ym1323 }
    |> sread(idx: 12): imm133a
    |> xtime(a: imm133a): x2m133a
    |> xtime(a: x2m133a): x4m133a
    |> xtime(a: x4m133a): x8m133a
    |> sread(idx: 13): imm133b
    |> xtime(a: imm133b): x2m133b
    |> xtime(a: x2m133b): x4m133b
    |> xtime(a: x4m133b): x8m133b
    |> sread(idx: 14): imm133c
    |> xtime(a: imm133c): x2m133c
    |> xtime(a: x2m133c): x4m133c
    |> xtime(a: x4m133c): x8m133c
    |> sread(idx: 15): imm133d
    |> xtime(a: imm133d): x2m133d
    |> xtime(a: x2m133d): x4m133d
    |> xtime(a: x4m133d): x8m133d
    |> idv(v: x8m133a ^ x4m133a ^ x2m133a ^ x8m133b ^ x2m133b ^ imm133b ^ x8m133c ^ x4m133c ^ imm133c ^ x8m133d ^ imm133d): ym1330
    |> idv(v: x8m133a ^ imm133a ^ x8m133b ^ x4m133b ^ x2m133b ^ x8m133c ^ x2m133c ^ imm133c ^ x8m133d ^ x4m133d ^ imm133d): ym1331
    |> idv(v: x8m133a ^ x4m133a ^ imm133a ^ x8m133b ^ imm133b ^ x8m133c ^ x4m133c ^ x2m133c ^ x8m133d ^ x2m133d ^ imm133d): ym1332
    |> idv(v: x8m133a ^ x2m133a ^ imm133a ^ x8m133b ^ x4m133b ^ imm133b ^ x8m133c ^ imm133c ^ x8m133d ^ x4m133d ^ x2m133d): ym1333
    |> std/grid:stored { st[12].v: ym1330, st[13].v: ym1331, st[14].v: ym1332, st[15].v: ym1333 }
    |> sread(idx: 13): ww1313
    |> sread(idx: 9): ww139
    |> sread(idx: 5): ww135
    |> sread(idx: 1): ww131
    |> sread(idx: 2): ww132
    |> sread(idx: 10): ww1310
    |> sread(idx: 6): ww136
    |> sread(idx: 14): ww1314
    |> sread(idx: 3): ww133
    |> sread(idx: 7): ww137
    |> sread(idx: 11): ww1311
    |> sread(idx: 15): ww1315
    |> std/grid:stored { st[1].v: ww1313, st[5].v: ww131, st[9].v: ww135, st[13].v: ww139, st[2].v: ww1310, st[6].v: ww1314, st[10].v: ww132, st[14].v: ww136, st[3].v: ww137, st[7].v: ww1311, st[11].v: ww1315, st[15].v: ww133 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs130
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs131
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs132
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs133
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs134
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs135
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs136
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs137
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs138
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs139
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs1310
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs1311
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs1312
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs1313
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs1314
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs1315
    |> std/grid:stored { st[0].v: isbs130 , st[1].v: isbs131 , st[2].v: isbs132 , st[3].v: isbs133 , st[4].v: isbs134 , st[5].v: isbs135 , st[6].v: isbs136 , st[7].v: isbs137 , st[8].v: isbs138 , st[9].v: isbs139 , st[10].v: isbs1310 , st[11].v: isbs1311 , st[12].v: isbs1312 , st[13].v: isbs1313 , st[14].v: isbs1314 , st[15].v: isbs1315 }
    |> ret0(): _ -> 0

pub tor dkr12 {} -> i64
dkr12 = idv(v: 0): _
    |> sread(idx: 0): aka120
    |> sread(idx: 1): aka121
    |> sread(idx: 2): aka122
    |> sread(idx: 3): aka123
    |> sread(idx: 4): aka124
    |> sread(idx: 5): aka125
    |> sread(idx: 6): aka126
    |> sread(idx: 7): aka127
    |> sread(idx: 8): aka128
    |> sread(idx: 9): aka129
    |> sread(idx: 10): aka1210
    |> sread(idx: 11): aka1211
    |> sread(idx: 12): aka1212
    |> sread(idx: 13): aka1213
    |> sread(idx: 14): aka1214
    |> sread(idx: 15): aka1215
    |> std/grid:stored { st[0].v: aka120 ^ rk[192].v , st[1].v: aka121 ^ rk[193].v , st[2].v: aka122 ^ rk[194].v , st[3].v: aka123 ^ rk[195].v , st[4].v: aka124 ^ rk[196].v , st[5].v: aka125 ^ rk[197].v , st[6].v: aka126 ^ rk[198].v , st[7].v: aka127 ^ rk[199].v , st[8].v: aka128 ^ rk[200].v , st[9].v: aka129 ^ rk[201].v , st[10].v: aka1210 ^ rk[202].v , st[11].v: aka1211 ^ rk[203].v , st[12].v: aka1212 ^ rk[204].v , st[13].v: aka1213 ^ rk[205].v , st[14].v: aka1214 ^ rk[206].v , st[15].v: aka1215 ^ rk[207].v }
    |> sread(idx: 0): imm120a
    |> xtime(a: imm120a): x2m120a
    |> xtime(a: x2m120a): x4m120a
    |> xtime(a: x4m120a): x8m120a
    |> sread(idx: 1): imm120b
    |> xtime(a: imm120b): x2m120b
    |> xtime(a: x2m120b): x4m120b
    |> xtime(a: x4m120b): x8m120b
    |> sread(idx: 2): imm120c
    |> xtime(a: imm120c): x2m120c
    |> xtime(a: x2m120c): x4m120c
    |> xtime(a: x4m120c): x8m120c
    |> sread(idx: 3): imm120d
    |> xtime(a: imm120d): x2m120d
    |> xtime(a: x2m120d): x4m120d
    |> xtime(a: x4m120d): x8m120d
    |> idv(v: x8m120a ^ x4m120a ^ x2m120a ^ x8m120b ^ x2m120b ^ imm120b ^ x8m120c ^ x4m120c ^ imm120c ^ x8m120d ^ imm120d): ym1200
    |> idv(v: x8m120a ^ imm120a ^ x8m120b ^ x4m120b ^ x2m120b ^ x8m120c ^ x2m120c ^ imm120c ^ x8m120d ^ x4m120d ^ imm120d): ym1201
    |> idv(v: x8m120a ^ x4m120a ^ imm120a ^ x8m120b ^ imm120b ^ x8m120c ^ x4m120c ^ x2m120c ^ x8m120d ^ x2m120d ^ imm120d): ym1202
    |> idv(v: x8m120a ^ x2m120a ^ imm120a ^ x8m120b ^ x4m120b ^ imm120b ^ x8m120c ^ imm120c ^ x8m120d ^ x4m120d ^ x2m120d): ym1203
    |> std/grid:stored { st[0].v: ym1200, st[1].v: ym1201, st[2].v: ym1202, st[3].v: ym1203 }
    |> sread(idx: 4): imm121a
    |> xtime(a: imm121a): x2m121a
    |> xtime(a: x2m121a): x4m121a
    |> xtime(a: x4m121a): x8m121a
    |> sread(idx: 5): imm121b
    |> xtime(a: imm121b): x2m121b
    |> xtime(a: x2m121b): x4m121b
    |> xtime(a: x4m121b): x8m121b
    |> sread(idx: 6): imm121c
    |> xtime(a: imm121c): x2m121c
    |> xtime(a: x2m121c): x4m121c
    |> xtime(a: x4m121c): x8m121c
    |> sread(idx: 7): imm121d
    |> xtime(a: imm121d): x2m121d
    |> xtime(a: x2m121d): x4m121d
    |> xtime(a: x4m121d): x8m121d
    |> idv(v: x8m121a ^ x4m121a ^ x2m121a ^ x8m121b ^ x2m121b ^ imm121b ^ x8m121c ^ x4m121c ^ imm121c ^ x8m121d ^ imm121d): ym1210
    |> idv(v: x8m121a ^ imm121a ^ x8m121b ^ x4m121b ^ x2m121b ^ x8m121c ^ x2m121c ^ imm121c ^ x8m121d ^ x4m121d ^ imm121d): ym1211
    |> idv(v: x8m121a ^ x4m121a ^ imm121a ^ x8m121b ^ imm121b ^ x8m121c ^ x4m121c ^ x2m121c ^ x8m121d ^ x2m121d ^ imm121d): ym1212
    |> idv(v: x8m121a ^ x2m121a ^ imm121a ^ x8m121b ^ x4m121b ^ imm121b ^ x8m121c ^ imm121c ^ x8m121d ^ x4m121d ^ x2m121d): ym1213
    |> std/grid:stored { st[4].v: ym1210, st[5].v: ym1211, st[6].v: ym1212, st[7].v: ym1213 }
    |> sread(idx: 8): imm122a
    |> xtime(a: imm122a): x2m122a
    |> xtime(a: x2m122a): x4m122a
    |> xtime(a: x4m122a): x8m122a
    |> sread(idx: 9): imm122b
    |> xtime(a: imm122b): x2m122b
    |> xtime(a: x2m122b): x4m122b
    |> xtime(a: x4m122b): x8m122b
    |> sread(idx: 10): imm122c
    |> xtime(a: imm122c): x2m122c
    |> xtime(a: x2m122c): x4m122c
    |> xtime(a: x4m122c): x8m122c
    |> sread(idx: 11): imm122d
    |> xtime(a: imm122d): x2m122d
    |> xtime(a: x2m122d): x4m122d
    |> xtime(a: x4m122d): x8m122d
    |> idv(v: x8m122a ^ x4m122a ^ x2m122a ^ x8m122b ^ x2m122b ^ imm122b ^ x8m122c ^ x4m122c ^ imm122c ^ x8m122d ^ imm122d): ym1220
    |> idv(v: x8m122a ^ imm122a ^ x8m122b ^ x4m122b ^ x2m122b ^ x8m122c ^ x2m122c ^ imm122c ^ x8m122d ^ x4m122d ^ imm122d): ym1221
    |> idv(v: x8m122a ^ x4m122a ^ imm122a ^ x8m122b ^ imm122b ^ x8m122c ^ x4m122c ^ x2m122c ^ x8m122d ^ x2m122d ^ imm122d): ym1222
    |> idv(v: x8m122a ^ x2m122a ^ imm122a ^ x8m122b ^ x4m122b ^ imm122b ^ x8m122c ^ imm122c ^ x8m122d ^ x4m122d ^ x2m122d): ym1223
    |> std/grid:stored { st[8].v: ym1220, st[9].v: ym1221, st[10].v: ym1222, st[11].v: ym1223 }
    |> sread(idx: 12): imm123a
    |> xtime(a: imm123a): x2m123a
    |> xtime(a: x2m123a): x4m123a
    |> xtime(a: x4m123a): x8m123a
    |> sread(idx: 13): imm123b
    |> xtime(a: imm123b): x2m123b
    |> xtime(a: x2m123b): x4m123b
    |> xtime(a: x4m123b): x8m123b
    |> sread(idx: 14): imm123c
    |> xtime(a: imm123c): x2m123c
    |> xtime(a: x2m123c): x4m123c
    |> xtime(a: x4m123c): x8m123c
    |> sread(idx: 15): imm123d
    |> xtime(a: imm123d): x2m123d
    |> xtime(a: x2m123d): x4m123d
    |> xtime(a: x4m123d): x8m123d
    |> idv(v: x8m123a ^ x4m123a ^ x2m123a ^ x8m123b ^ x2m123b ^ imm123b ^ x8m123c ^ x4m123c ^ imm123c ^ x8m123d ^ imm123d): ym1230
    |> idv(v: x8m123a ^ imm123a ^ x8m123b ^ x4m123b ^ x2m123b ^ x8m123c ^ x2m123c ^ imm123c ^ x8m123d ^ x4m123d ^ imm123d): ym1231
    |> idv(v: x8m123a ^ x4m123a ^ imm123a ^ x8m123b ^ imm123b ^ x8m123c ^ x4m123c ^ x2m123c ^ x8m123d ^ x2m123d ^ imm123d): ym1232
    |> idv(v: x8m123a ^ x2m123a ^ imm123a ^ x8m123b ^ x4m123b ^ imm123b ^ x8m123c ^ imm123c ^ x8m123d ^ x4m123d ^ x2m123d): ym1233
    |> std/grid:stored { st[12].v: ym1230, st[13].v: ym1231, st[14].v: ym1232, st[15].v: ym1233 }
    |> sread(idx: 13): ww1213
    |> sread(idx: 9): ww129
    |> sread(idx: 5): ww125
    |> sread(idx: 1): ww121
    |> sread(idx: 2): ww122
    |> sread(idx: 10): ww1210
    |> sread(idx: 6): ww126
    |> sread(idx: 14): ww1214
    |> sread(idx: 3): ww123
    |> sread(idx: 7): ww127
    |> sread(idx: 11): ww1211
    |> sread(idx: 15): ww1215
    |> std/grid:stored { st[1].v: ww1213, st[5].v: ww121, st[9].v: ww125, st[13].v: ww129, st[2].v: ww1210, st[6].v: ww1214, st[10].v: ww122, st[14].v: ww126, st[3].v: ww127, st[7].v: ww1211, st[11].v: ww1215, st[15].v: ww123 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs120
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs121
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs122
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs123
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs124
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs125
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs126
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs127
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs128
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs129
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs1210
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs1211
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs1212
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs1213
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs1214
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs1215
    |> std/grid:stored { st[0].v: isbs120 , st[1].v: isbs121 , st[2].v: isbs122 , st[3].v: isbs123 , st[4].v: isbs124 , st[5].v: isbs125 , st[6].v: isbs126 , st[7].v: isbs127 , st[8].v: isbs128 , st[9].v: isbs129 , st[10].v: isbs1210 , st[11].v: isbs1211 , st[12].v: isbs1212 , st[13].v: isbs1213 , st[14].v: isbs1214 , st[15].v: isbs1215 }
    |> ret0(): _ -> 0

pub tor dkr11 {} -> i64
dkr11 = idv(v: 0): _
    |> sread(idx: 0): aka110
    |> sread(idx: 1): aka111
    |> sread(idx: 2): aka112
    |> sread(idx: 3): aka113
    |> sread(idx: 4): aka114
    |> sread(idx: 5): aka115
    |> sread(idx: 6): aka116
    |> sread(idx: 7): aka117
    |> sread(idx: 8): aka118
    |> sread(idx: 9): aka119
    |> sread(idx: 10): aka1110
    |> sread(idx: 11): aka1111
    |> sread(idx: 12): aka1112
    |> sread(idx: 13): aka1113
    |> sread(idx: 14): aka1114
    |> sread(idx: 15): aka1115
    |> std/grid:stored { st[0].v: aka110 ^ rk[176].v , st[1].v: aka111 ^ rk[177].v , st[2].v: aka112 ^ rk[178].v , st[3].v: aka113 ^ rk[179].v , st[4].v: aka114 ^ rk[180].v , st[5].v: aka115 ^ rk[181].v , st[6].v: aka116 ^ rk[182].v , st[7].v: aka117 ^ rk[183].v , st[8].v: aka118 ^ rk[184].v , st[9].v: aka119 ^ rk[185].v , st[10].v: aka1110 ^ rk[186].v , st[11].v: aka1111 ^ rk[187].v , st[12].v: aka1112 ^ rk[188].v , st[13].v: aka1113 ^ rk[189].v , st[14].v: aka1114 ^ rk[190].v , st[15].v: aka1115 ^ rk[191].v }
    |> sread(idx: 0): imm110a
    |> xtime(a: imm110a): x2m110a
    |> xtime(a: x2m110a): x4m110a
    |> xtime(a: x4m110a): x8m110a
    |> sread(idx: 1): imm110b
    |> xtime(a: imm110b): x2m110b
    |> xtime(a: x2m110b): x4m110b
    |> xtime(a: x4m110b): x8m110b
    |> sread(idx: 2): imm110c
    |> xtime(a: imm110c): x2m110c
    |> xtime(a: x2m110c): x4m110c
    |> xtime(a: x4m110c): x8m110c
    |> sread(idx: 3): imm110d
    |> xtime(a: imm110d): x2m110d
    |> xtime(a: x2m110d): x4m110d
    |> xtime(a: x4m110d): x8m110d
    |> idv(v: x8m110a ^ x4m110a ^ x2m110a ^ x8m110b ^ x2m110b ^ imm110b ^ x8m110c ^ x4m110c ^ imm110c ^ x8m110d ^ imm110d): ym1100
    |> idv(v: x8m110a ^ imm110a ^ x8m110b ^ x4m110b ^ x2m110b ^ x8m110c ^ x2m110c ^ imm110c ^ x8m110d ^ x4m110d ^ imm110d): ym1101
    |> idv(v: x8m110a ^ x4m110a ^ imm110a ^ x8m110b ^ imm110b ^ x8m110c ^ x4m110c ^ x2m110c ^ x8m110d ^ x2m110d ^ imm110d): ym1102
    |> idv(v: x8m110a ^ x2m110a ^ imm110a ^ x8m110b ^ x4m110b ^ imm110b ^ x8m110c ^ imm110c ^ x8m110d ^ x4m110d ^ x2m110d): ym1103
    |> std/grid:stored { st[0].v: ym1100, st[1].v: ym1101, st[2].v: ym1102, st[3].v: ym1103 }
    |> sread(idx: 4): imm111a
    |> xtime(a: imm111a): x2m111a
    |> xtime(a: x2m111a): x4m111a
    |> xtime(a: x4m111a): x8m111a
    |> sread(idx: 5): imm111b
    |> xtime(a: imm111b): x2m111b
    |> xtime(a: x2m111b): x4m111b
    |> xtime(a: x4m111b): x8m111b
    |> sread(idx: 6): imm111c
    |> xtime(a: imm111c): x2m111c
    |> xtime(a: x2m111c): x4m111c
    |> xtime(a: x4m111c): x8m111c
    |> sread(idx: 7): imm111d
    |> xtime(a: imm111d): x2m111d
    |> xtime(a: x2m111d): x4m111d
    |> xtime(a: x4m111d): x8m111d
    |> idv(v: x8m111a ^ x4m111a ^ x2m111a ^ x8m111b ^ x2m111b ^ imm111b ^ x8m111c ^ x4m111c ^ imm111c ^ x8m111d ^ imm111d): ym1110
    |> idv(v: x8m111a ^ imm111a ^ x8m111b ^ x4m111b ^ x2m111b ^ x8m111c ^ x2m111c ^ imm111c ^ x8m111d ^ x4m111d ^ imm111d): ym1111
    |> idv(v: x8m111a ^ x4m111a ^ imm111a ^ x8m111b ^ imm111b ^ x8m111c ^ x4m111c ^ x2m111c ^ x8m111d ^ x2m111d ^ imm111d): ym1112
    |> idv(v: x8m111a ^ x2m111a ^ imm111a ^ x8m111b ^ x4m111b ^ imm111b ^ x8m111c ^ imm111c ^ x8m111d ^ x4m111d ^ x2m111d): ym1113
    |> std/grid:stored { st[4].v: ym1110, st[5].v: ym1111, st[6].v: ym1112, st[7].v: ym1113 }
    |> sread(idx: 8): imm112a
    |> xtime(a: imm112a): x2m112a
    |> xtime(a: x2m112a): x4m112a
    |> xtime(a: x4m112a): x8m112a
    |> sread(idx: 9): imm112b
    |> xtime(a: imm112b): x2m112b
    |> xtime(a: x2m112b): x4m112b
    |> xtime(a: x4m112b): x8m112b
    |> sread(idx: 10): imm112c
    |> xtime(a: imm112c): x2m112c
    |> xtime(a: x2m112c): x4m112c
    |> xtime(a: x4m112c): x8m112c
    |> sread(idx: 11): imm112d
    |> xtime(a: imm112d): x2m112d
    |> xtime(a: x2m112d): x4m112d
    |> xtime(a: x4m112d): x8m112d
    |> idv(v: x8m112a ^ x4m112a ^ x2m112a ^ x8m112b ^ x2m112b ^ imm112b ^ x8m112c ^ x4m112c ^ imm112c ^ x8m112d ^ imm112d): ym1120
    |> idv(v: x8m112a ^ imm112a ^ x8m112b ^ x4m112b ^ x2m112b ^ x8m112c ^ x2m112c ^ imm112c ^ x8m112d ^ x4m112d ^ imm112d): ym1121
    |> idv(v: x8m112a ^ x4m112a ^ imm112a ^ x8m112b ^ imm112b ^ x8m112c ^ x4m112c ^ x2m112c ^ x8m112d ^ x2m112d ^ imm112d): ym1122
    |> idv(v: x8m112a ^ x2m112a ^ imm112a ^ x8m112b ^ x4m112b ^ imm112b ^ x8m112c ^ imm112c ^ x8m112d ^ x4m112d ^ x2m112d): ym1123
    |> std/grid:stored { st[8].v: ym1120, st[9].v: ym1121, st[10].v: ym1122, st[11].v: ym1123 }
    |> sread(idx: 12): imm113a
    |> xtime(a: imm113a): x2m113a
    |> xtime(a: x2m113a): x4m113a
    |> xtime(a: x4m113a): x8m113a
    |> sread(idx: 13): imm113b
    |> xtime(a: imm113b): x2m113b
    |> xtime(a: x2m113b): x4m113b
    |> xtime(a: x4m113b): x8m113b
    |> sread(idx: 14): imm113c
    |> xtime(a: imm113c): x2m113c
    |> xtime(a: x2m113c): x4m113c
    |> xtime(a: x4m113c): x8m113c
    |> sread(idx: 15): imm113d
    |> xtime(a: imm113d): x2m113d
    |> xtime(a: x2m113d): x4m113d
    |> xtime(a: x4m113d): x8m113d
    |> idv(v: x8m113a ^ x4m113a ^ x2m113a ^ x8m113b ^ x2m113b ^ imm113b ^ x8m113c ^ x4m113c ^ imm113c ^ x8m113d ^ imm113d): ym1130
    |> idv(v: x8m113a ^ imm113a ^ x8m113b ^ x4m113b ^ x2m113b ^ x8m113c ^ x2m113c ^ imm113c ^ x8m113d ^ x4m113d ^ imm113d): ym1131
    |> idv(v: x8m113a ^ x4m113a ^ imm113a ^ x8m113b ^ imm113b ^ x8m113c ^ x4m113c ^ x2m113c ^ x8m113d ^ x2m113d ^ imm113d): ym1132
    |> idv(v: x8m113a ^ x2m113a ^ imm113a ^ x8m113b ^ x4m113b ^ imm113b ^ x8m113c ^ imm113c ^ x8m113d ^ x4m113d ^ x2m113d): ym1133
    |> std/grid:stored { st[12].v: ym1130, st[13].v: ym1131, st[14].v: ym1132, st[15].v: ym1133 }
    |> sread(idx: 13): ww1113
    |> sread(idx: 9): ww119
    |> sread(idx: 5): ww115
    |> sread(idx: 1): ww111
    |> sread(idx: 2): ww112
    |> sread(idx: 10): ww1110
    |> sread(idx: 6): ww116
    |> sread(idx: 14): ww1114
    |> sread(idx: 3): ww113
    |> sread(idx: 7): ww117
    |> sread(idx: 11): ww1111
    |> sread(idx: 15): ww1115
    |> std/grid:stored { st[1].v: ww1113, st[5].v: ww111, st[9].v: ww115, st[13].v: ww119, st[2].v: ww1110, st[6].v: ww1114, st[10].v: ww112, st[14].v: ww116, st[3].v: ww117, st[7].v: ww1111, st[11].v: ww1115, st[15].v: ww113 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs110
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs111
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs112
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs113
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs114
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs115
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs116
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs117
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs118
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs119
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs1110
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs1111
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs1112
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs1113
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs1114
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs1115
    |> std/grid:stored { st[0].v: isbs110 , st[1].v: isbs111 , st[2].v: isbs112 , st[3].v: isbs113 , st[4].v: isbs114 , st[5].v: isbs115 , st[6].v: isbs116 , st[7].v: isbs117 , st[8].v: isbs118 , st[9].v: isbs119 , st[10].v: isbs1110 , st[11].v: isbs1111 , st[12].v: isbs1112 , st[13].v: isbs1113 , st[14].v: isbs1114 , st[15].v: isbs1115 }
    |> ret0(): _ -> 0

pub tor dkr10 {} -> i64
dkr10 = idv(v: 0): _
    |> sread(idx: 0): aka100
    |> sread(idx: 1): aka101
    |> sread(idx: 2): aka102
    |> sread(idx: 3): aka103
    |> sread(idx: 4): aka104
    |> sread(idx: 5): aka105
    |> sread(idx: 6): aka106
    |> sread(idx: 7): aka107
    |> sread(idx: 8): aka108
    |> sread(idx: 9): aka109
    |> sread(idx: 10): aka1010
    |> sread(idx: 11): aka1011
    |> sread(idx: 12): aka1012
    |> sread(idx: 13): aka1013
    |> sread(idx: 14): aka1014
    |> sread(idx: 15): aka1015
    |> std/grid:stored { st[0].v: aka100 ^ rk[160].v , st[1].v: aka101 ^ rk[161].v , st[2].v: aka102 ^ rk[162].v , st[3].v: aka103 ^ rk[163].v , st[4].v: aka104 ^ rk[164].v , st[5].v: aka105 ^ rk[165].v , st[6].v: aka106 ^ rk[166].v , st[7].v: aka107 ^ rk[167].v , st[8].v: aka108 ^ rk[168].v , st[9].v: aka109 ^ rk[169].v , st[10].v: aka1010 ^ rk[170].v , st[11].v: aka1011 ^ rk[171].v , st[12].v: aka1012 ^ rk[172].v , st[13].v: aka1013 ^ rk[173].v , st[14].v: aka1014 ^ rk[174].v , st[15].v: aka1015 ^ rk[175].v }
    |> sread(idx: 0): imm100a
    |> xtime(a: imm100a): x2m100a
    |> xtime(a: x2m100a): x4m100a
    |> xtime(a: x4m100a): x8m100a
    |> sread(idx: 1): imm100b
    |> xtime(a: imm100b): x2m100b
    |> xtime(a: x2m100b): x4m100b
    |> xtime(a: x4m100b): x8m100b
    |> sread(idx: 2): imm100c
    |> xtime(a: imm100c): x2m100c
    |> xtime(a: x2m100c): x4m100c
    |> xtime(a: x4m100c): x8m100c
    |> sread(idx: 3): imm100d
    |> xtime(a: imm100d): x2m100d
    |> xtime(a: x2m100d): x4m100d
    |> xtime(a: x4m100d): x8m100d
    |> idv(v: x8m100a ^ x4m100a ^ x2m100a ^ x8m100b ^ x2m100b ^ imm100b ^ x8m100c ^ x4m100c ^ imm100c ^ x8m100d ^ imm100d): ym1000
    |> idv(v: x8m100a ^ imm100a ^ x8m100b ^ x4m100b ^ x2m100b ^ x8m100c ^ x2m100c ^ imm100c ^ x8m100d ^ x4m100d ^ imm100d): ym1001
    |> idv(v: x8m100a ^ x4m100a ^ imm100a ^ x8m100b ^ imm100b ^ x8m100c ^ x4m100c ^ x2m100c ^ x8m100d ^ x2m100d ^ imm100d): ym1002
    |> idv(v: x8m100a ^ x2m100a ^ imm100a ^ x8m100b ^ x4m100b ^ imm100b ^ x8m100c ^ imm100c ^ x8m100d ^ x4m100d ^ x2m100d): ym1003
    |> std/grid:stored { st[0].v: ym1000, st[1].v: ym1001, st[2].v: ym1002, st[3].v: ym1003 }
    |> sread(idx: 4): imm101a
    |> xtime(a: imm101a): x2m101a
    |> xtime(a: x2m101a): x4m101a
    |> xtime(a: x4m101a): x8m101a
    |> sread(idx: 5): imm101b
    |> xtime(a: imm101b): x2m101b
    |> xtime(a: x2m101b): x4m101b
    |> xtime(a: x4m101b): x8m101b
    |> sread(idx: 6): imm101c
    |> xtime(a: imm101c): x2m101c
    |> xtime(a: x2m101c): x4m101c
    |> xtime(a: x4m101c): x8m101c
    |> sread(idx: 7): imm101d
    |> xtime(a: imm101d): x2m101d
    |> xtime(a: x2m101d): x4m101d
    |> xtime(a: x4m101d): x8m101d
    |> idv(v: x8m101a ^ x4m101a ^ x2m101a ^ x8m101b ^ x2m101b ^ imm101b ^ x8m101c ^ x4m101c ^ imm101c ^ x8m101d ^ imm101d): ym1010
    |> idv(v: x8m101a ^ imm101a ^ x8m101b ^ x4m101b ^ x2m101b ^ x8m101c ^ x2m101c ^ imm101c ^ x8m101d ^ x4m101d ^ imm101d): ym1011
    |> idv(v: x8m101a ^ x4m101a ^ imm101a ^ x8m101b ^ imm101b ^ x8m101c ^ x4m101c ^ x2m101c ^ x8m101d ^ x2m101d ^ imm101d): ym1012
    |> idv(v: x8m101a ^ x2m101a ^ imm101a ^ x8m101b ^ x4m101b ^ imm101b ^ x8m101c ^ imm101c ^ x8m101d ^ x4m101d ^ x2m101d): ym1013
    |> std/grid:stored { st[4].v: ym1010, st[5].v: ym1011, st[6].v: ym1012, st[7].v: ym1013 }
    |> sread(idx: 8): imm102a
    |> xtime(a: imm102a): x2m102a
    |> xtime(a: x2m102a): x4m102a
    |> xtime(a: x4m102a): x8m102a
    |> sread(idx: 9): imm102b
    |> xtime(a: imm102b): x2m102b
    |> xtime(a: x2m102b): x4m102b
    |> xtime(a: x4m102b): x8m102b
    |> sread(idx: 10): imm102c
    |> xtime(a: imm102c): x2m102c
    |> xtime(a: x2m102c): x4m102c
    |> xtime(a: x4m102c): x8m102c
    |> sread(idx: 11): imm102d
    |> xtime(a: imm102d): x2m102d
    |> xtime(a: x2m102d): x4m102d
    |> xtime(a: x4m102d): x8m102d
    |> idv(v: x8m102a ^ x4m102a ^ x2m102a ^ x8m102b ^ x2m102b ^ imm102b ^ x8m102c ^ x4m102c ^ imm102c ^ x8m102d ^ imm102d): ym1020
    |> idv(v: x8m102a ^ imm102a ^ x8m102b ^ x4m102b ^ x2m102b ^ x8m102c ^ x2m102c ^ imm102c ^ x8m102d ^ x4m102d ^ imm102d): ym1021
    |> idv(v: x8m102a ^ x4m102a ^ imm102a ^ x8m102b ^ imm102b ^ x8m102c ^ x4m102c ^ x2m102c ^ x8m102d ^ x2m102d ^ imm102d): ym1022
    |> idv(v: x8m102a ^ x2m102a ^ imm102a ^ x8m102b ^ x4m102b ^ imm102b ^ x8m102c ^ imm102c ^ x8m102d ^ x4m102d ^ x2m102d): ym1023
    |> std/grid:stored { st[8].v: ym1020, st[9].v: ym1021, st[10].v: ym1022, st[11].v: ym1023 }
    |> sread(idx: 12): imm103a
    |> xtime(a: imm103a): x2m103a
    |> xtime(a: x2m103a): x4m103a
    |> xtime(a: x4m103a): x8m103a
    |> sread(idx: 13): imm103b
    |> xtime(a: imm103b): x2m103b
    |> xtime(a: x2m103b): x4m103b
    |> xtime(a: x4m103b): x8m103b
    |> sread(idx: 14): imm103c
    |> xtime(a: imm103c): x2m103c
    |> xtime(a: x2m103c): x4m103c
    |> xtime(a: x4m103c): x8m103c
    |> sread(idx: 15): imm103d
    |> xtime(a: imm103d): x2m103d
    |> xtime(a: x2m103d): x4m103d
    |> xtime(a: x4m103d): x8m103d
    |> idv(v: x8m103a ^ x4m103a ^ x2m103a ^ x8m103b ^ x2m103b ^ imm103b ^ x8m103c ^ x4m103c ^ imm103c ^ x8m103d ^ imm103d): ym1030
    |> idv(v: x8m103a ^ imm103a ^ x8m103b ^ x4m103b ^ x2m103b ^ x8m103c ^ x2m103c ^ imm103c ^ x8m103d ^ x4m103d ^ imm103d): ym1031
    |> idv(v: x8m103a ^ x4m103a ^ imm103a ^ x8m103b ^ imm103b ^ x8m103c ^ x4m103c ^ x2m103c ^ x8m103d ^ x2m103d ^ imm103d): ym1032
    |> idv(v: x8m103a ^ x2m103a ^ imm103a ^ x8m103b ^ x4m103b ^ imm103b ^ x8m103c ^ imm103c ^ x8m103d ^ x4m103d ^ x2m103d): ym1033
    |> std/grid:stored { st[12].v: ym1030, st[13].v: ym1031, st[14].v: ym1032, st[15].v: ym1033 }
    |> sread(idx: 13): ww1013
    |> sread(idx: 9): ww109
    |> sread(idx: 5): ww105
    |> sread(idx: 1): ww101
    |> sread(idx: 2): ww102
    |> sread(idx: 10): ww1010
    |> sread(idx: 6): ww106
    |> sread(idx: 14): ww1014
    |> sread(idx: 3): ww103
    |> sread(idx: 7): ww107
    |> sread(idx: 11): ww1011
    |> sread(idx: 15): ww1015
    |> std/grid:stored { st[1].v: ww1013, st[5].v: ww101, st[9].v: ww105, st[13].v: ww109, st[2].v: ww1010, st[6].v: ww1014, st[10].v: ww102, st[14].v: ww106, st[3].v: ww107, st[7].v: ww1011, st[11].v: ww1015, st[15].v: ww103 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs100
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs101
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs102
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs103
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs104
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs105
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs106
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs107
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs108
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs109
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs1010
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs1011
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs1012
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs1013
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs1014
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs1015
    |> std/grid:stored { st[0].v: isbs100 , st[1].v: isbs101 , st[2].v: isbs102 , st[3].v: isbs103 , st[4].v: isbs104 , st[5].v: isbs105 , st[6].v: isbs106 , st[7].v: isbs107 , st[8].v: isbs108 , st[9].v: isbs109 , st[10].v: isbs1010 , st[11].v: isbs1011 , st[12].v: isbs1012 , st[13].v: isbs1013 , st[14].v: isbs1014 , st[15].v: isbs1015 }
    |> ret0(): _ -> 0

pub tor dkr9 {} -> i64
dkr9 = idv(v: 0): _
    |> sread(idx: 0): aka90
    |> sread(idx: 1): aka91
    |> sread(idx: 2): aka92
    |> sread(idx: 3): aka93
    |> sread(idx: 4): aka94
    |> sread(idx: 5): aka95
    |> sread(idx: 6): aka96
    |> sread(idx: 7): aka97
    |> sread(idx: 8): aka98
    |> sread(idx: 9): aka99
    |> sread(idx: 10): aka910
    |> sread(idx: 11): aka911
    |> sread(idx: 12): aka912
    |> sread(idx: 13): aka913
    |> sread(idx: 14): aka914
    |> sread(idx: 15): aka915
    |> std/grid:stored { st[0].v: aka90 ^ rk[144].v , st[1].v: aka91 ^ rk[145].v , st[2].v: aka92 ^ rk[146].v , st[3].v: aka93 ^ rk[147].v , st[4].v: aka94 ^ rk[148].v , st[5].v: aka95 ^ rk[149].v , st[6].v: aka96 ^ rk[150].v , st[7].v: aka97 ^ rk[151].v , st[8].v: aka98 ^ rk[152].v , st[9].v: aka99 ^ rk[153].v , st[10].v: aka910 ^ rk[154].v , st[11].v: aka911 ^ rk[155].v , st[12].v: aka912 ^ rk[156].v , st[13].v: aka913 ^ rk[157].v , st[14].v: aka914 ^ rk[158].v , st[15].v: aka915 ^ rk[159].v }
    |> sread(idx: 0): imm90a
    |> xtime(a: imm90a): x2m90a
    |> xtime(a: x2m90a): x4m90a
    |> xtime(a: x4m90a): x8m90a
    |> sread(idx: 1): imm90b
    |> xtime(a: imm90b): x2m90b
    |> xtime(a: x2m90b): x4m90b
    |> xtime(a: x4m90b): x8m90b
    |> sread(idx: 2): imm90c
    |> xtime(a: imm90c): x2m90c
    |> xtime(a: x2m90c): x4m90c
    |> xtime(a: x4m90c): x8m90c
    |> sread(idx: 3): imm90d
    |> xtime(a: imm90d): x2m90d
    |> xtime(a: x2m90d): x4m90d
    |> xtime(a: x4m90d): x8m90d
    |> idv(v: x8m90a ^ x4m90a ^ x2m90a ^ x8m90b ^ x2m90b ^ imm90b ^ x8m90c ^ x4m90c ^ imm90c ^ x8m90d ^ imm90d): ym900
    |> idv(v: x8m90a ^ imm90a ^ x8m90b ^ x4m90b ^ x2m90b ^ x8m90c ^ x2m90c ^ imm90c ^ x8m90d ^ x4m90d ^ imm90d): ym901
    |> idv(v: x8m90a ^ x4m90a ^ imm90a ^ x8m90b ^ imm90b ^ x8m90c ^ x4m90c ^ x2m90c ^ x8m90d ^ x2m90d ^ imm90d): ym902
    |> idv(v: x8m90a ^ x2m90a ^ imm90a ^ x8m90b ^ x4m90b ^ imm90b ^ x8m90c ^ imm90c ^ x8m90d ^ x4m90d ^ x2m90d): ym903
    |> std/grid:stored { st[0].v: ym900, st[1].v: ym901, st[2].v: ym902, st[3].v: ym903 }
    |> sread(idx: 4): imm91a
    |> xtime(a: imm91a): x2m91a
    |> xtime(a: x2m91a): x4m91a
    |> xtime(a: x4m91a): x8m91a
    |> sread(idx: 5): imm91b
    |> xtime(a: imm91b): x2m91b
    |> xtime(a: x2m91b): x4m91b
    |> xtime(a: x4m91b): x8m91b
    |> sread(idx: 6): imm91c
    |> xtime(a: imm91c): x2m91c
    |> xtime(a: x2m91c): x4m91c
    |> xtime(a: x4m91c): x8m91c
    |> sread(idx: 7): imm91d
    |> xtime(a: imm91d): x2m91d
    |> xtime(a: x2m91d): x4m91d
    |> xtime(a: x4m91d): x8m91d
    |> idv(v: x8m91a ^ x4m91a ^ x2m91a ^ x8m91b ^ x2m91b ^ imm91b ^ x8m91c ^ x4m91c ^ imm91c ^ x8m91d ^ imm91d): ym910
    |> idv(v: x8m91a ^ imm91a ^ x8m91b ^ x4m91b ^ x2m91b ^ x8m91c ^ x2m91c ^ imm91c ^ x8m91d ^ x4m91d ^ imm91d): ym911
    |> idv(v: x8m91a ^ x4m91a ^ imm91a ^ x8m91b ^ imm91b ^ x8m91c ^ x4m91c ^ x2m91c ^ x8m91d ^ x2m91d ^ imm91d): ym912
    |> idv(v: x8m91a ^ x2m91a ^ imm91a ^ x8m91b ^ x4m91b ^ imm91b ^ x8m91c ^ imm91c ^ x8m91d ^ x4m91d ^ x2m91d): ym913
    |> std/grid:stored { st[4].v: ym910, st[5].v: ym911, st[6].v: ym912, st[7].v: ym913 }
    |> sread(idx: 8): imm92a
    |> xtime(a: imm92a): x2m92a
    |> xtime(a: x2m92a): x4m92a
    |> xtime(a: x4m92a): x8m92a
    |> sread(idx: 9): imm92b
    |> xtime(a: imm92b): x2m92b
    |> xtime(a: x2m92b): x4m92b
    |> xtime(a: x4m92b): x8m92b
    |> sread(idx: 10): imm92c
    |> xtime(a: imm92c): x2m92c
    |> xtime(a: x2m92c): x4m92c
    |> xtime(a: x4m92c): x8m92c
    |> sread(idx: 11): imm92d
    |> xtime(a: imm92d): x2m92d
    |> xtime(a: x2m92d): x4m92d
    |> xtime(a: x4m92d): x8m92d
    |> idv(v: x8m92a ^ x4m92a ^ x2m92a ^ x8m92b ^ x2m92b ^ imm92b ^ x8m92c ^ x4m92c ^ imm92c ^ x8m92d ^ imm92d): ym920
    |> idv(v: x8m92a ^ imm92a ^ x8m92b ^ x4m92b ^ x2m92b ^ x8m92c ^ x2m92c ^ imm92c ^ x8m92d ^ x4m92d ^ imm92d): ym921
    |> idv(v: x8m92a ^ x4m92a ^ imm92a ^ x8m92b ^ imm92b ^ x8m92c ^ x4m92c ^ x2m92c ^ x8m92d ^ x2m92d ^ imm92d): ym922
    |> idv(v: x8m92a ^ x2m92a ^ imm92a ^ x8m92b ^ x4m92b ^ imm92b ^ x8m92c ^ imm92c ^ x8m92d ^ x4m92d ^ x2m92d): ym923
    |> std/grid:stored { st[8].v: ym920, st[9].v: ym921, st[10].v: ym922, st[11].v: ym923 }
    |> sread(idx: 12): imm93a
    |> xtime(a: imm93a): x2m93a
    |> xtime(a: x2m93a): x4m93a
    |> xtime(a: x4m93a): x8m93a
    |> sread(idx: 13): imm93b
    |> xtime(a: imm93b): x2m93b
    |> xtime(a: x2m93b): x4m93b
    |> xtime(a: x4m93b): x8m93b
    |> sread(idx: 14): imm93c
    |> xtime(a: imm93c): x2m93c
    |> xtime(a: x2m93c): x4m93c
    |> xtime(a: x4m93c): x8m93c
    |> sread(idx: 15): imm93d
    |> xtime(a: imm93d): x2m93d
    |> xtime(a: x2m93d): x4m93d
    |> xtime(a: x4m93d): x8m93d
    |> idv(v: x8m93a ^ x4m93a ^ x2m93a ^ x8m93b ^ x2m93b ^ imm93b ^ x8m93c ^ x4m93c ^ imm93c ^ x8m93d ^ imm93d): ym930
    |> idv(v: x8m93a ^ imm93a ^ x8m93b ^ x4m93b ^ x2m93b ^ x8m93c ^ x2m93c ^ imm93c ^ x8m93d ^ x4m93d ^ imm93d): ym931
    |> idv(v: x8m93a ^ x4m93a ^ imm93a ^ x8m93b ^ imm93b ^ x8m93c ^ x4m93c ^ x2m93c ^ x8m93d ^ x2m93d ^ imm93d): ym932
    |> idv(v: x8m93a ^ x2m93a ^ imm93a ^ x8m93b ^ x4m93b ^ imm93b ^ x8m93c ^ imm93c ^ x8m93d ^ x4m93d ^ x2m93d): ym933
    |> std/grid:stored { st[12].v: ym930, st[13].v: ym931, st[14].v: ym932, st[15].v: ym933 }
    |> sread(idx: 13): ww913
    |> sread(idx: 9): ww99
    |> sread(idx: 5): ww95
    |> sread(idx: 1): ww91
    |> sread(idx: 2): ww92
    |> sread(idx: 10): ww910
    |> sread(idx: 6): ww96
    |> sread(idx: 14): ww914
    |> sread(idx: 3): ww93
    |> sread(idx: 7): ww97
    |> sread(idx: 11): ww911
    |> sread(idx: 15): ww915
    |> std/grid:stored { st[1].v: ww913, st[5].v: ww91, st[9].v: ww95, st[13].v: ww99, st[2].v: ww910, st[6].v: ww914, st[10].v: ww92, st[14].v: ww96, st[3].v: ww97, st[7].v: ww911, st[11].v: ww915, st[15].v: ww93 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs90
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs91
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs92
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs93
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs94
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs95
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs96
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs97
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs98
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs99
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs910
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs911
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs912
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs913
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs914
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs915
    |> std/grid:stored { st[0].v: isbs90 , st[1].v: isbs91 , st[2].v: isbs92 , st[3].v: isbs93 , st[4].v: isbs94 , st[5].v: isbs95 , st[6].v: isbs96 , st[7].v: isbs97 , st[8].v: isbs98 , st[9].v: isbs99 , st[10].v: isbs910 , st[11].v: isbs911 , st[12].v: isbs912 , st[13].v: isbs913 , st[14].v: isbs914 , st[15].v: isbs915 }
    |> ret0(): _ -> 0

pub tor dkr8 {} -> i64
dkr8 = idv(v: 0): _
    |> sread(idx: 0): aka80
    |> sread(idx: 1): aka81
    |> sread(idx: 2): aka82
    |> sread(idx: 3): aka83
    |> sread(idx: 4): aka84
    |> sread(idx: 5): aka85
    |> sread(idx: 6): aka86
    |> sread(idx: 7): aka87
    |> sread(idx: 8): aka88
    |> sread(idx: 9): aka89
    |> sread(idx: 10): aka810
    |> sread(idx: 11): aka811
    |> sread(idx: 12): aka812
    |> sread(idx: 13): aka813
    |> sread(idx: 14): aka814
    |> sread(idx: 15): aka815
    |> std/grid:stored { st[0].v: aka80 ^ rk[128].v , st[1].v: aka81 ^ rk[129].v , st[2].v: aka82 ^ rk[130].v , st[3].v: aka83 ^ rk[131].v , st[4].v: aka84 ^ rk[132].v , st[5].v: aka85 ^ rk[133].v , st[6].v: aka86 ^ rk[134].v , st[7].v: aka87 ^ rk[135].v , st[8].v: aka88 ^ rk[136].v , st[9].v: aka89 ^ rk[137].v , st[10].v: aka810 ^ rk[138].v , st[11].v: aka811 ^ rk[139].v , st[12].v: aka812 ^ rk[140].v , st[13].v: aka813 ^ rk[141].v , st[14].v: aka814 ^ rk[142].v , st[15].v: aka815 ^ rk[143].v }
    |> sread(idx: 0): imm80a
    |> xtime(a: imm80a): x2m80a
    |> xtime(a: x2m80a): x4m80a
    |> xtime(a: x4m80a): x8m80a
    |> sread(idx: 1): imm80b
    |> xtime(a: imm80b): x2m80b
    |> xtime(a: x2m80b): x4m80b
    |> xtime(a: x4m80b): x8m80b
    |> sread(idx: 2): imm80c
    |> xtime(a: imm80c): x2m80c
    |> xtime(a: x2m80c): x4m80c
    |> xtime(a: x4m80c): x8m80c
    |> sread(idx: 3): imm80d
    |> xtime(a: imm80d): x2m80d
    |> xtime(a: x2m80d): x4m80d
    |> xtime(a: x4m80d): x8m80d
    |> idv(v: x8m80a ^ x4m80a ^ x2m80a ^ x8m80b ^ x2m80b ^ imm80b ^ x8m80c ^ x4m80c ^ imm80c ^ x8m80d ^ imm80d): ym800
    |> idv(v: x8m80a ^ imm80a ^ x8m80b ^ x4m80b ^ x2m80b ^ x8m80c ^ x2m80c ^ imm80c ^ x8m80d ^ x4m80d ^ imm80d): ym801
    |> idv(v: x8m80a ^ x4m80a ^ imm80a ^ x8m80b ^ imm80b ^ x8m80c ^ x4m80c ^ x2m80c ^ x8m80d ^ x2m80d ^ imm80d): ym802
    |> idv(v: x8m80a ^ x2m80a ^ imm80a ^ x8m80b ^ x4m80b ^ imm80b ^ x8m80c ^ imm80c ^ x8m80d ^ x4m80d ^ x2m80d): ym803
    |> std/grid:stored { st[0].v: ym800, st[1].v: ym801, st[2].v: ym802, st[3].v: ym803 }
    |> sread(idx: 4): imm81a
    |> xtime(a: imm81a): x2m81a
    |> xtime(a: x2m81a): x4m81a
    |> xtime(a: x4m81a): x8m81a
    |> sread(idx: 5): imm81b
    |> xtime(a: imm81b): x2m81b
    |> xtime(a: x2m81b): x4m81b
    |> xtime(a: x4m81b): x8m81b
    |> sread(idx: 6): imm81c
    |> xtime(a: imm81c): x2m81c
    |> xtime(a: x2m81c): x4m81c
    |> xtime(a: x4m81c): x8m81c
    |> sread(idx: 7): imm81d
    |> xtime(a: imm81d): x2m81d
    |> xtime(a: x2m81d): x4m81d
    |> xtime(a: x4m81d): x8m81d
    |> idv(v: x8m81a ^ x4m81a ^ x2m81a ^ x8m81b ^ x2m81b ^ imm81b ^ x8m81c ^ x4m81c ^ imm81c ^ x8m81d ^ imm81d): ym810
    |> idv(v: x8m81a ^ imm81a ^ x8m81b ^ x4m81b ^ x2m81b ^ x8m81c ^ x2m81c ^ imm81c ^ x8m81d ^ x4m81d ^ imm81d): ym811
    |> idv(v: x8m81a ^ x4m81a ^ imm81a ^ x8m81b ^ imm81b ^ x8m81c ^ x4m81c ^ x2m81c ^ x8m81d ^ x2m81d ^ imm81d): ym812
    |> idv(v: x8m81a ^ x2m81a ^ imm81a ^ x8m81b ^ x4m81b ^ imm81b ^ x8m81c ^ imm81c ^ x8m81d ^ x4m81d ^ x2m81d): ym813
    |> std/grid:stored { st[4].v: ym810, st[5].v: ym811, st[6].v: ym812, st[7].v: ym813 }
    |> sread(idx: 8): imm82a
    |> xtime(a: imm82a): x2m82a
    |> xtime(a: x2m82a): x4m82a
    |> xtime(a: x4m82a): x8m82a
    |> sread(idx: 9): imm82b
    |> xtime(a: imm82b): x2m82b
    |> xtime(a: x2m82b): x4m82b
    |> xtime(a: x4m82b): x8m82b
    |> sread(idx: 10): imm82c
    |> xtime(a: imm82c): x2m82c
    |> xtime(a: x2m82c): x4m82c
    |> xtime(a: x4m82c): x8m82c
    |> sread(idx: 11): imm82d
    |> xtime(a: imm82d): x2m82d
    |> xtime(a: x2m82d): x4m82d
    |> xtime(a: x4m82d): x8m82d
    |> idv(v: x8m82a ^ x4m82a ^ x2m82a ^ x8m82b ^ x2m82b ^ imm82b ^ x8m82c ^ x4m82c ^ imm82c ^ x8m82d ^ imm82d): ym820
    |> idv(v: x8m82a ^ imm82a ^ x8m82b ^ x4m82b ^ x2m82b ^ x8m82c ^ x2m82c ^ imm82c ^ x8m82d ^ x4m82d ^ imm82d): ym821
    |> idv(v: x8m82a ^ x4m82a ^ imm82a ^ x8m82b ^ imm82b ^ x8m82c ^ x4m82c ^ x2m82c ^ x8m82d ^ x2m82d ^ imm82d): ym822
    |> idv(v: x8m82a ^ x2m82a ^ imm82a ^ x8m82b ^ x4m82b ^ imm82b ^ x8m82c ^ imm82c ^ x8m82d ^ x4m82d ^ x2m82d): ym823
    |> std/grid:stored { st[8].v: ym820, st[9].v: ym821, st[10].v: ym822, st[11].v: ym823 }
    |> sread(idx: 12): imm83a
    |> xtime(a: imm83a): x2m83a
    |> xtime(a: x2m83a): x4m83a
    |> xtime(a: x4m83a): x8m83a
    |> sread(idx: 13): imm83b
    |> xtime(a: imm83b): x2m83b
    |> xtime(a: x2m83b): x4m83b
    |> xtime(a: x4m83b): x8m83b
    |> sread(idx: 14): imm83c
    |> xtime(a: imm83c): x2m83c
    |> xtime(a: x2m83c): x4m83c
    |> xtime(a: x4m83c): x8m83c
    |> sread(idx: 15): imm83d
    |> xtime(a: imm83d): x2m83d
    |> xtime(a: x2m83d): x4m83d
    |> xtime(a: x4m83d): x8m83d
    |> idv(v: x8m83a ^ x4m83a ^ x2m83a ^ x8m83b ^ x2m83b ^ imm83b ^ x8m83c ^ x4m83c ^ imm83c ^ x8m83d ^ imm83d): ym830
    |> idv(v: x8m83a ^ imm83a ^ x8m83b ^ x4m83b ^ x2m83b ^ x8m83c ^ x2m83c ^ imm83c ^ x8m83d ^ x4m83d ^ imm83d): ym831
    |> idv(v: x8m83a ^ x4m83a ^ imm83a ^ x8m83b ^ imm83b ^ x8m83c ^ x4m83c ^ x2m83c ^ x8m83d ^ x2m83d ^ imm83d): ym832
    |> idv(v: x8m83a ^ x2m83a ^ imm83a ^ x8m83b ^ x4m83b ^ imm83b ^ x8m83c ^ imm83c ^ x8m83d ^ x4m83d ^ x2m83d): ym833
    |> std/grid:stored { st[12].v: ym830, st[13].v: ym831, st[14].v: ym832, st[15].v: ym833 }
    |> sread(idx: 13): ww813
    |> sread(idx: 9): ww89
    |> sread(idx: 5): ww85
    |> sread(idx: 1): ww81
    |> sread(idx: 2): ww82
    |> sread(idx: 10): ww810
    |> sread(idx: 6): ww86
    |> sread(idx: 14): ww814
    |> sread(idx: 3): ww83
    |> sread(idx: 7): ww87
    |> sread(idx: 11): ww811
    |> sread(idx: 15): ww815
    |> std/grid:stored { st[1].v: ww813, st[5].v: ww81, st[9].v: ww85, st[13].v: ww89, st[2].v: ww810, st[6].v: ww814, st[10].v: ww82, st[14].v: ww86, st[3].v: ww87, st[7].v: ww811, st[11].v: ww815, st[15].v: ww83 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs80
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs81
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs82
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs83
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs84
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs85
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs86
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs87
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs88
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs89
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs810
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs811
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs812
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs813
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs814
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs815
    |> std/grid:stored { st[0].v: isbs80 , st[1].v: isbs81 , st[2].v: isbs82 , st[3].v: isbs83 , st[4].v: isbs84 , st[5].v: isbs85 , st[6].v: isbs86 , st[7].v: isbs87 , st[8].v: isbs88 , st[9].v: isbs89 , st[10].v: isbs810 , st[11].v: isbs811 , st[12].v: isbs812 , st[13].v: isbs813 , st[14].v: isbs814 , st[15].v: isbs815 }
    |> ret0(): _ -> 0

pub tor dkr7 {} -> i64
dkr7 = idv(v: 0): _
    |> sread(idx: 0): aka70
    |> sread(idx: 1): aka71
    |> sread(idx: 2): aka72
    |> sread(idx: 3): aka73
    |> sread(idx: 4): aka74
    |> sread(idx: 5): aka75
    |> sread(idx: 6): aka76
    |> sread(idx: 7): aka77
    |> sread(idx: 8): aka78
    |> sread(idx: 9): aka79
    |> sread(idx: 10): aka710
    |> sread(idx: 11): aka711
    |> sread(idx: 12): aka712
    |> sread(idx: 13): aka713
    |> sread(idx: 14): aka714
    |> sread(idx: 15): aka715
    |> std/grid:stored { st[0].v: aka70 ^ rk[112].v , st[1].v: aka71 ^ rk[113].v , st[2].v: aka72 ^ rk[114].v , st[3].v: aka73 ^ rk[115].v , st[4].v: aka74 ^ rk[116].v , st[5].v: aka75 ^ rk[117].v , st[6].v: aka76 ^ rk[118].v , st[7].v: aka77 ^ rk[119].v , st[8].v: aka78 ^ rk[120].v , st[9].v: aka79 ^ rk[121].v , st[10].v: aka710 ^ rk[122].v , st[11].v: aka711 ^ rk[123].v , st[12].v: aka712 ^ rk[124].v , st[13].v: aka713 ^ rk[125].v , st[14].v: aka714 ^ rk[126].v , st[15].v: aka715 ^ rk[127].v }
    |> sread(idx: 0): imm70a
    |> xtime(a: imm70a): x2m70a
    |> xtime(a: x2m70a): x4m70a
    |> xtime(a: x4m70a): x8m70a
    |> sread(idx: 1): imm70b
    |> xtime(a: imm70b): x2m70b
    |> xtime(a: x2m70b): x4m70b
    |> xtime(a: x4m70b): x8m70b
    |> sread(idx: 2): imm70c
    |> xtime(a: imm70c): x2m70c
    |> xtime(a: x2m70c): x4m70c
    |> xtime(a: x4m70c): x8m70c
    |> sread(idx: 3): imm70d
    |> xtime(a: imm70d): x2m70d
    |> xtime(a: x2m70d): x4m70d
    |> xtime(a: x4m70d): x8m70d
    |> idv(v: x8m70a ^ x4m70a ^ x2m70a ^ x8m70b ^ x2m70b ^ imm70b ^ x8m70c ^ x4m70c ^ imm70c ^ x8m70d ^ imm70d): ym700
    |> idv(v: x8m70a ^ imm70a ^ x8m70b ^ x4m70b ^ x2m70b ^ x8m70c ^ x2m70c ^ imm70c ^ x8m70d ^ x4m70d ^ imm70d): ym701
    |> idv(v: x8m70a ^ x4m70a ^ imm70a ^ x8m70b ^ imm70b ^ x8m70c ^ x4m70c ^ x2m70c ^ x8m70d ^ x2m70d ^ imm70d): ym702
    |> idv(v: x8m70a ^ x2m70a ^ imm70a ^ x8m70b ^ x4m70b ^ imm70b ^ x8m70c ^ imm70c ^ x8m70d ^ x4m70d ^ x2m70d): ym703
    |> std/grid:stored { st[0].v: ym700, st[1].v: ym701, st[2].v: ym702, st[3].v: ym703 }
    |> sread(idx: 4): imm71a
    |> xtime(a: imm71a): x2m71a
    |> xtime(a: x2m71a): x4m71a
    |> xtime(a: x4m71a): x8m71a
    |> sread(idx: 5): imm71b
    |> xtime(a: imm71b): x2m71b
    |> xtime(a: x2m71b): x4m71b
    |> xtime(a: x4m71b): x8m71b
    |> sread(idx: 6): imm71c
    |> xtime(a: imm71c): x2m71c
    |> xtime(a: x2m71c): x4m71c
    |> xtime(a: x4m71c): x8m71c
    |> sread(idx: 7): imm71d
    |> xtime(a: imm71d): x2m71d
    |> xtime(a: x2m71d): x4m71d
    |> xtime(a: x4m71d): x8m71d
    |> idv(v: x8m71a ^ x4m71a ^ x2m71a ^ x8m71b ^ x2m71b ^ imm71b ^ x8m71c ^ x4m71c ^ imm71c ^ x8m71d ^ imm71d): ym710
    |> idv(v: x8m71a ^ imm71a ^ x8m71b ^ x4m71b ^ x2m71b ^ x8m71c ^ x2m71c ^ imm71c ^ x8m71d ^ x4m71d ^ imm71d): ym711
    |> idv(v: x8m71a ^ x4m71a ^ imm71a ^ x8m71b ^ imm71b ^ x8m71c ^ x4m71c ^ x2m71c ^ x8m71d ^ x2m71d ^ imm71d): ym712
    |> idv(v: x8m71a ^ x2m71a ^ imm71a ^ x8m71b ^ x4m71b ^ imm71b ^ x8m71c ^ imm71c ^ x8m71d ^ x4m71d ^ x2m71d): ym713
    |> std/grid:stored { st[4].v: ym710, st[5].v: ym711, st[6].v: ym712, st[7].v: ym713 }
    |> sread(idx: 8): imm72a
    |> xtime(a: imm72a): x2m72a
    |> xtime(a: x2m72a): x4m72a
    |> xtime(a: x4m72a): x8m72a
    |> sread(idx: 9): imm72b
    |> xtime(a: imm72b): x2m72b
    |> xtime(a: x2m72b): x4m72b
    |> xtime(a: x4m72b): x8m72b
    |> sread(idx: 10): imm72c
    |> xtime(a: imm72c): x2m72c
    |> xtime(a: x2m72c): x4m72c
    |> xtime(a: x4m72c): x8m72c
    |> sread(idx: 11): imm72d
    |> xtime(a: imm72d): x2m72d
    |> xtime(a: x2m72d): x4m72d
    |> xtime(a: x4m72d): x8m72d
    |> idv(v: x8m72a ^ x4m72a ^ x2m72a ^ x8m72b ^ x2m72b ^ imm72b ^ x8m72c ^ x4m72c ^ imm72c ^ x8m72d ^ imm72d): ym720
    |> idv(v: x8m72a ^ imm72a ^ x8m72b ^ x4m72b ^ x2m72b ^ x8m72c ^ x2m72c ^ imm72c ^ x8m72d ^ x4m72d ^ imm72d): ym721
    |> idv(v: x8m72a ^ x4m72a ^ imm72a ^ x8m72b ^ imm72b ^ x8m72c ^ x4m72c ^ x2m72c ^ x8m72d ^ x2m72d ^ imm72d): ym722
    |> idv(v: x8m72a ^ x2m72a ^ imm72a ^ x8m72b ^ x4m72b ^ imm72b ^ x8m72c ^ imm72c ^ x8m72d ^ x4m72d ^ x2m72d): ym723
    |> std/grid:stored { st[8].v: ym720, st[9].v: ym721, st[10].v: ym722, st[11].v: ym723 }
    |> sread(idx: 12): imm73a
    |> xtime(a: imm73a): x2m73a
    |> xtime(a: x2m73a): x4m73a
    |> xtime(a: x4m73a): x8m73a
    |> sread(idx: 13): imm73b
    |> xtime(a: imm73b): x2m73b
    |> xtime(a: x2m73b): x4m73b
    |> xtime(a: x4m73b): x8m73b
    |> sread(idx: 14): imm73c
    |> xtime(a: imm73c): x2m73c
    |> xtime(a: x2m73c): x4m73c
    |> xtime(a: x4m73c): x8m73c
    |> sread(idx: 15): imm73d
    |> xtime(a: imm73d): x2m73d
    |> xtime(a: x2m73d): x4m73d
    |> xtime(a: x4m73d): x8m73d
    |> idv(v: x8m73a ^ x4m73a ^ x2m73a ^ x8m73b ^ x2m73b ^ imm73b ^ x8m73c ^ x4m73c ^ imm73c ^ x8m73d ^ imm73d): ym730
    |> idv(v: x8m73a ^ imm73a ^ x8m73b ^ x4m73b ^ x2m73b ^ x8m73c ^ x2m73c ^ imm73c ^ x8m73d ^ x4m73d ^ imm73d): ym731
    |> idv(v: x8m73a ^ x4m73a ^ imm73a ^ x8m73b ^ imm73b ^ x8m73c ^ x4m73c ^ x2m73c ^ x8m73d ^ x2m73d ^ imm73d): ym732
    |> idv(v: x8m73a ^ x2m73a ^ imm73a ^ x8m73b ^ x4m73b ^ imm73b ^ x8m73c ^ imm73c ^ x8m73d ^ x4m73d ^ x2m73d): ym733
    |> std/grid:stored { st[12].v: ym730, st[13].v: ym731, st[14].v: ym732, st[15].v: ym733 }
    |> sread(idx: 13): ww713
    |> sread(idx: 9): ww79
    |> sread(idx: 5): ww75
    |> sread(idx: 1): ww71
    |> sread(idx: 2): ww72
    |> sread(idx: 10): ww710
    |> sread(idx: 6): ww76
    |> sread(idx: 14): ww714
    |> sread(idx: 3): ww73
    |> sread(idx: 7): ww77
    |> sread(idx: 11): ww711
    |> sread(idx: 15): ww715
    |> std/grid:stored { st[1].v: ww713, st[5].v: ww71, st[9].v: ww75, st[13].v: ww79, st[2].v: ww710, st[6].v: ww714, st[10].v: ww72, st[14].v: ww76, st[3].v: ww77, st[7].v: ww711, st[11].v: ww715, st[15].v: ww73 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs70
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs71
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs72
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs73
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs74
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs75
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs76
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs77
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs78
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs79
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs710
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs711
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs712
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs713
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs714
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs715
    |> std/grid:stored { st[0].v: isbs70 , st[1].v: isbs71 , st[2].v: isbs72 , st[3].v: isbs73 , st[4].v: isbs74 , st[5].v: isbs75 , st[6].v: isbs76 , st[7].v: isbs77 , st[8].v: isbs78 , st[9].v: isbs79 , st[10].v: isbs710 , st[11].v: isbs711 , st[12].v: isbs712 , st[13].v: isbs713 , st[14].v: isbs714 , st[15].v: isbs715 }
    |> ret0(): _ -> 0

pub tor dkr6 {} -> i64
dkr6 = idv(v: 0): _
    |> sread(idx: 0): aka60
    |> sread(idx: 1): aka61
    |> sread(idx: 2): aka62
    |> sread(idx: 3): aka63
    |> sread(idx: 4): aka64
    |> sread(idx: 5): aka65
    |> sread(idx: 6): aka66
    |> sread(idx: 7): aka67
    |> sread(idx: 8): aka68
    |> sread(idx: 9): aka69
    |> sread(idx: 10): aka610
    |> sread(idx: 11): aka611
    |> sread(idx: 12): aka612
    |> sread(idx: 13): aka613
    |> sread(idx: 14): aka614
    |> sread(idx: 15): aka615
    |> std/grid:stored { st[0].v: aka60 ^ rk[96].v , st[1].v: aka61 ^ rk[97].v , st[2].v: aka62 ^ rk[98].v , st[3].v: aka63 ^ rk[99].v , st[4].v: aka64 ^ rk[100].v , st[5].v: aka65 ^ rk[101].v , st[6].v: aka66 ^ rk[102].v , st[7].v: aka67 ^ rk[103].v , st[8].v: aka68 ^ rk[104].v , st[9].v: aka69 ^ rk[105].v , st[10].v: aka610 ^ rk[106].v , st[11].v: aka611 ^ rk[107].v , st[12].v: aka612 ^ rk[108].v , st[13].v: aka613 ^ rk[109].v , st[14].v: aka614 ^ rk[110].v , st[15].v: aka615 ^ rk[111].v }
    |> sread(idx: 0): imm60a
    |> xtime(a: imm60a): x2m60a
    |> xtime(a: x2m60a): x4m60a
    |> xtime(a: x4m60a): x8m60a
    |> sread(idx: 1): imm60b
    |> xtime(a: imm60b): x2m60b
    |> xtime(a: x2m60b): x4m60b
    |> xtime(a: x4m60b): x8m60b
    |> sread(idx: 2): imm60c
    |> xtime(a: imm60c): x2m60c
    |> xtime(a: x2m60c): x4m60c
    |> xtime(a: x4m60c): x8m60c
    |> sread(idx: 3): imm60d
    |> xtime(a: imm60d): x2m60d
    |> xtime(a: x2m60d): x4m60d
    |> xtime(a: x4m60d): x8m60d
    |> idv(v: x8m60a ^ x4m60a ^ x2m60a ^ x8m60b ^ x2m60b ^ imm60b ^ x8m60c ^ x4m60c ^ imm60c ^ x8m60d ^ imm60d): ym600
    |> idv(v: x8m60a ^ imm60a ^ x8m60b ^ x4m60b ^ x2m60b ^ x8m60c ^ x2m60c ^ imm60c ^ x8m60d ^ x4m60d ^ imm60d): ym601
    |> idv(v: x8m60a ^ x4m60a ^ imm60a ^ x8m60b ^ imm60b ^ x8m60c ^ x4m60c ^ x2m60c ^ x8m60d ^ x2m60d ^ imm60d): ym602
    |> idv(v: x8m60a ^ x2m60a ^ imm60a ^ x8m60b ^ x4m60b ^ imm60b ^ x8m60c ^ imm60c ^ x8m60d ^ x4m60d ^ x2m60d): ym603
    |> std/grid:stored { st[0].v: ym600, st[1].v: ym601, st[2].v: ym602, st[3].v: ym603 }
    |> sread(idx: 4): imm61a
    |> xtime(a: imm61a): x2m61a
    |> xtime(a: x2m61a): x4m61a
    |> xtime(a: x4m61a): x8m61a
    |> sread(idx: 5): imm61b
    |> xtime(a: imm61b): x2m61b
    |> xtime(a: x2m61b): x4m61b
    |> xtime(a: x4m61b): x8m61b
    |> sread(idx: 6): imm61c
    |> xtime(a: imm61c): x2m61c
    |> xtime(a: x2m61c): x4m61c
    |> xtime(a: x4m61c): x8m61c
    |> sread(idx: 7): imm61d
    |> xtime(a: imm61d): x2m61d
    |> xtime(a: x2m61d): x4m61d
    |> xtime(a: x4m61d): x8m61d
    |> idv(v: x8m61a ^ x4m61a ^ x2m61a ^ x8m61b ^ x2m61b ^ imm61b ^ x8m61c ^ x4m61c ^ imm61c ^ x8m61d ^ imm61d): ym610
    |> idv(v: x8m61a ^ imm61a ^ x8m61b ^ x4m61b ^ x2m61b ^ x8m61c ^ x2m61c ^ imm61c ^ x8m61d ^ x4m61d ^ imm61d): ym611
    |> idv(v: x8m61a ^ x4m61a ^ imm61a ^ x8m61b ^ imm61b ^ x8m61c ^ x4m61c ^ x2m61c ^ x8m61d ^ x2m61d ^ imm61d): ym612
    |> idv(v: x8m61a ^ x2m61a ^ imm61a ^ x8m61b ^ x4m61b ^ imm61b ^ x8m61c ^ imm61c ^ x8m61d ^ x4m61d ^ x2m61d): ym613
    |> std/grid:stored { st[4].v: ym610, st[5].v: ym611, st[6].v: ym612, st[7].v: ym613 }
    |> sread(idx: 8): imm62a
    |> xtime(a: imm62a): x2m62a
    |> xtime(a: x2m62a): x4m62a
    |> xtime(a: x4m62a): x8m62a
    |> sread(idx: 9): imm62b
    |> xtime(a: imm62b): x2m62b
    |> xtime(a: x2m62b): x4m62b
    |> xtime(a: x4m62b): x8m62b
    |> sread(idx: 10): imm62c
    |> xtime(a: imm62c): x2m62c
    |> xtime(a: x2m62c): x4m62c
    |> xtime(a: x4m62c): x8m62c
    |> sread(idx: 11): imm62d
    |> xtime(a: imm62d): x2m62d
    |> xtime(a: x2m62d): x4m62d
    |> xtime(a: x4m62d): x8m62d
    |> idv(v: x8m62a ^ x4m62a ^ x2m62a ^ x8m62b ^ x2m62b ^ imm62b ^ x8m62c ^ x4m62c ^ imm62c ^ x8m62d ^ imm62d): ym620
    |> idv(v: x8m62a ^ imm62a ^ x8m62b ^ x4m62b ^ x2m62b ^ x8m62c ^ x2m62c ^ imm62c ^ x8m62d ^ x4m62d ^ imm62d): ym621
    |> idv(v: x8m62a ^ x4m62a ^ imm62a ^ x8m62b ^ imm62b ^ x8m62c ^ x4m62c ^ x2m62c ^ x8m62d ^ x2m62d ^ imm62d): ym622
    |> idv(v: x8m62a ^ x2m62a ^ imm62a ^ x8m62b ^ x4m62b ^ imm62b ^ x8m62c ^ imm62c ^ x8m62d ^ x4m62d ^ x2m62d): ym623
    |> std/grid:stored { st[8].v: ym620, st[9].v: ym621, st[10].v: ym622, st[11].v: ym623 }
    |> sread(idx: 12): imm63a
    |> xtime(a: imm63a): x2m63a
    |> xtime(a: x2m63a): x4m63a
    |> xtime(a: x4m63a): x8m63a
    |> sread(idx: 13): imm63b
    |> xtime(a: imm63b): x2m63b
    |> xtime(a: x2m63b): x4m63b
    |> xtime(a: x4m63b): x8m63b
    |> sread(idx: 14): imm63c
    |> xtime(a: imm63c): x2m63c
    |> xtime(a: x2m63c): x4m63c
    |> xtime(a: x4m63c): x8m63c
    |> sread(idx: 15): imm63d
    |> xtime(a: imm63d): x2m63d
    |> xtime(a: x2m63d): x4m63d
    |> xtime(a: x4m63d): x8m63d
    |> idv(v: x8m63a ^ x4m63a ^ x2m63a ^ x8m63b ^ x2m63b ^ imm63b ^ x8m63c ^ x4m63c ^ imm63c ^ x8m63d ^ imm63d): ym630
    |> idv(v: x8m63a ^ imm63a ^ x8m63b ^ x4m63b ^ x2m63b ^ x8m63c ^ x2m63c ^ imm63c ^ x8m63d ^ x4m63d ^ imm63d): ym631
    |> idv(v: x8m63a ^ x4m63a ^ imm63a ^ x8m63b ^ imm63b ^ x8m63c ^ x4m63c ^ x2m63c ^ x8m63d ^ x2m63d ^ imm63d): ym632
    |> idv(v: x8m63a ^ x2m63a ^ imm63a ^ x8m63b ^ x4m63b ^ imm63b ^ x8m63c ^ imm63c ^ x8m63d ^ x4m63d ^ x2m63d): ym633
    |> std/grid:stored { st[12].v: ym630, st[13].v: ym631, st[14].v: ym632, st[15].v: ym633 }
    |> sread(idx: 13): ww613
    |> sread(idx: 9): ww69
    |> sread(idx: 5): ww65
    |> sread(idx: 1): ww61
    |> sread(idx: 2): ww62
    |> sread(idx: 10): ww610
    |> sread(idx: 6): ww66
    |> sread(idx: 14): ww614
    |> sread(idx: 3): ww63
    |> sread(idx: 7): ww67
    |> sread(idx: 11): ww611
    |> sread(idx: 15): ww615
    |> std/grid:stored { st[1].v: ww613, st[5].v: ww61, st[9].v: ww65, st[13].v: ww69, st[2].v: ww610, st[6].v: ww614, st[10].v: ww62, st[14].v: ww66, st[3].v: ww67, st[7].v: ww611, st[11].v: ww615, st[15].v: ww63 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs60
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs61
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs62
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs63
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs64
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs65
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs66
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs67
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs68
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs69
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs610
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs611
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs612
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs613
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs614
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs615
    |> std/grid:stored { st[0].v: isbs60 , st[1].v: isbs61 , st[2].v: isbs62 , st[3].v: isbs63 , st[4].v: isbs64 , st[5].v: isbs65 , st[6].v: isbs66 , st[7].v: isbs67 , st[8].v: isbs68 , st[9].v: isbs69 , st[10].v: isbs610 , st[11].v: isbs611 , st[12].v: isbs612 , st[13].v: isbs613 , st[14].v: isbs614 , st[15].v: isbs615 }
    |> ret0(): _ -> 0

pub tor dkr5 {} -> i64
dkr5 = idv(v: 0): _
    |> sread(idx: 0): aka50
    |> sread(idx: 1): aka51
    |> sread(idx: 2): aka52
    |> sread(idx: 3): aka53
    |> sread(idx: 4): aka54
    |> sread(idx: 5): aka55
    |> sread(idx: 6): aka56
    |> sread(idx: 7): aka57
    |> sread(idx: 8): aka58
    |> sread(idx: 9): aka59
    |> sread(idx: 10): aka510
    |> sread(idx: 11): aka511
    |> sread(idx: 12): aka512
    |> sread(idx: 13): aka513
    |> sread(idx: 14): aka514
    |> sread(idx: 15): aka515
    |> std/grid:stored { st[0].v: aka50 ^ rk[80].v , st[1].v: aka51 ^ rk[81].v , st[2].v: aka52 ^ rk[82].v , st[3].v: aka53 ^ rk[83].v , st[4].v: aka54 ^ rk[84].v , st[5].v: aka55 ^ rk[85].v , st[6].v: aka56 ^ rk[86].v , st[7].v: aka57 ^ rk[87].v , st[8].v: aka58 ^ rk[88].v , st[9].v: aka59 ^ rk[89].v , st[10].v: aka510 ^ rk[90].v , st[11].v: aka511 ^ rk[91].v , st[12].v: aka512 ^ rk[92].v , st[13].v: aka513 ^ rk[93].v , st[14].v: aka514 ^ rk[94].v , st[15].v: aka515 ^ rk[95].v }
    |> sread(idx: 0): imm50a
    |> xtime(a: imm50a): x2m50a
    |> xtime(a: x2m50a): x4m50a
    |> xtime(a: x4m50a): x8m50a
    |> sread(idx: 1): imm50b
    |> xtime(a: imm50b): x2m50b
    |> xtime(a: x2m50b): x4m50b
    |> xtime(a: x4m50b): x8m50b
    |> sread(idx: 2): imm50c
    |> xtime(a: imm50c): x2m50c
    |> xtime(a: x2m50c): x4m50c
    |> xtime(a: x4m50c): x8m50c
    |> sread(idx: 3): imm50d
    |> xtime(a: imm50d): x2m50d
    |> xtime(a: x2m50d): x4m50d
    |> xtime(a: x4m50d): x8m50d
    |> idv(v: x8m50a ^ x4m50a ^ x2m50a ^ x8m50b ^ x2m50b ^ imm50b ^ x8m50c ^ x4m50c ^ imm50c ^ x8m50d ^ imm50d): ym500
    |> idv(v: x8m50a ^ imm50a ^ x8m50b ^ x4m50b ^ x2m50b ^ x8m50c ^ x2m50c ^ imm50c ^ x8m50d ^ x4m50d ^ imm50d): ym501
    |> idv(v: x8m50a ^ x4m50a ^ imm50a ^ x8m50b ^ imm50b ^ x8m50c ^ x4m50c ^ x2m50c ^ x8m50d ^ x2m50d ^ imm50d): ym502
    |> idv(v: x8m50a ^ x2m50a ^ imm50a ^ x8m50b ^ x4m50b ^ imm50b ^ x8m50c ^ imm50c ^ x8m50d ^ x4m50d ^ x2m50d): ym503
    |> std/grid:stored { st[0].v: ym500, st[1].v: ym501, st[2].v: ym502, st[3].v: ym503 }
    |> sread(idx: 4): imm51a
    |> xtime(a: imm51a): x2m51a
    |> xtime(a: x2m51a): x4m51a
    |> xtime(a: x4m51a): x8m51a
    |> sread(idx: 5): imm51b
    |> xtime(a: imm51b): x2m51b
    |> xtime(a: x2m51b): x4m51b
    |> xtime(a: x4m51b): x8m51b
    |> sread(idx: 6): imm51c
    |> xtime(a: imm51c): x2m51c
    |> xtime(a: x2m51c): x4m51c
    |> xtime(a: x4m51c): x8m51c
    |> sread(idx: 7): imm51d
    |> xtime(a: imm51d): x2m51d
    |> xtime(a: x2m51d): x4m51d
    |> xtime(a: x4m51d): x8m51d
    |> idv(v: x8m51a ^ x4m51a ^ x2m51a ^ x8m51b ^ x2m51b ^ imm51b ^ x8m51c ^ x4m51c ^ imm51c ^ x8m51d ^ imm51d): ym510
    |> idv(v: x8m51a ^ imm51a ^ x8m51b ^ x4m51b ^ x2m51b ^ x8m51c ^ x2m51c ^ imm51c ^ x8m51d ^ x4m51d ^ imm51d): ym511
    |> idv(v: x8m51a ^ x4m51a ^ imm51a ^ x8m51b ^ imm51b ^ x8m51c ^ x4m51c ^ x2m51c ^ x8m51d ^ x2m51d ^ imm51d): ym512
    |> idv(v: x8m51a ^ x2m51a ^ imm51a ^ x8m51b ^ x4m51b ^ imm51b ^ x8m51c ^ imm51c ^ x8m51d ^ x4m51d ^ x2m51d): ym513
    |> std/grid:stored { st[4].v: ym510, st[5].v: ym511, st[6].v: ym512, st[7].v: ym513 }
    |> sread(idx: 8): imm52a
    |> xtime(a: imm52a): x2m52a
    |> xtime(a: x2m52a): x4m52a
    |> xtime(a: x4m52a): x8m52a
    |> sread(idx: 9): imm52b
    |> xtime(a: imm52b): x2m52b
    |> xtime(a: x2m52b): x4m52b
    |> xtime(a: x4m52b): x8m52b
    |> sread(idx: 10): imm52c
    |> xtime(a: imm52c): x2m52c
    |> xtime(a: x2m52c): x4m52c
    |> xtime(a: x4m52c): x8m52c
    |> sread(idx: 11): imm52d
    |> xtime(a: imm52d): x2m52d
    |> xtime(a: x2m52d): x4m52d
    |> xtime(a: x4m52d): x8m52d
    |> idv(v: x8m52a ^ x4m52a ^ x2m52a ^ x8m52b ^ x2m52b ^ imm52b ^ x8m52c ^ x4m52c ^ imm52c ^ x8m52d ^ imm52d): ym520
    |> idv(v: x8m52a ^ imm52a ^ x8m52b ^ x4m52b ^ x2m52b ^ x8m52c ^ x2m52c ^ imm52c ^ x8m52d ^ x4m52d ^ imm52d): ym521
    |> idv(v: x8m52a ^ x4m52a ^ imm52a ^ x8m52b ^ imm52b ^ x8m52c ^ x4m52c ^ x2m52c ^ x8m52d ^ x2m52d ^ imm52d): ym522
    |> idv(v: x8m52a ^ x2m52a ^ imm52a ^ x8m52b ^ x4m52b ^ imm52b ^ x8m52c ^ imm52c ^ x8m52d ^ x4m52d ^ x2m52d): ym523
    |> std/grid:stored { st[8].v: ym520, st[9].v: ym521, st[10].v: ym522, st[11].v: ym523 }
    |> sread(idx: 12): imm53a
    |> xtime(a: imm53a): x2m53a
    |> xtime(a: x2m53a): x4m53a
    |> xtime(a: x4m53a): x8m53a
    |> sread(idx: 13): imm53b
    |> xtime(a: imm53b): x2m53b
    |> xtime(a: x2m53b): x4m53b
    |> xtime(a: x4m53b): x8m53b
    |> sread(idx: 14): imm53c
    |> xtime(a: imm53c): x2m53c
    |> xtime(a: x2m53c): x4m53c
    |> xtime(a: x4m53c): x8m53c
    |> sread(idx: 15): imm53d
    |> xtime(a: imm53d): x2m53d
    |> xtime(a: x2m53d): x4m53d
    |> xtime(a: x4m53d): x8m53d
    |> idv(v: x8m53a ^ x4m53a ^ x2m53a ^ x8m53b ^ x2m53b ^ imm53b ^ x8m53c ^ x4m53c ^ imm53c ^ x8m53d ^ imm53d): ym530
    |> idv(v: x8m53a ^ imm53a ^ x8m53b ^ x4m53b ^ x2m53b ^ x8m53c ^ x2m53c ^ imm53c ^ x8m53d ^ x4m53d ^ imm53d): ym531
    |> idv(v: x8m53a ^ x4m53a ^ imm53a ^ x8m53b ^ imm53b ^ x8m53c ^ x4m53c ^ x2m53c ^ x8m53d ^ x2m53d ^ imm53d): ym532
    |> idv(v: x8m53a ^ x2m53a ^ imm53a ^ x8m53b ^ x4m53b ^ imm53b ^ x8m53c ^ imm53c ^ x8m53d ^ x4m53d ^ x2m53d): ym533
    |> std/grid:stored { st[12].v: ym530, st[13].v: ym531, st[14].v: ym532, st[15].v: ym533 }
    |> sread(idx: 13): ww513
    |> sread(idx: 9): ww59
    |> sread(idx: 5): ww55
    |> sread(idx: 1): ww51
    |> sread(idx: 2): ww52
    |> sread(idx: 10): ww510
    |> sread(idx: 6): ww56
    |> sread(idx: 14): ww514
    |> sread(idx: 3): ww53
    |> sread(idx: 7): ww57
    |> sread(idx: 11): ww511
    |> sread(idx: 15): ww515
    |> std/grid:stored { st[1].v: ww513, st[5].v: ww51, st[9].v: ww55, st[13].v: ww59, st[2].v: ww510, st[6].v: ww514, st[10].v: ww52, st[14].v: ww56, st[3].v: ww57, st[7].v: ww511, st[11].v: ww515, st[15].v: ww53 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs50
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs51
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs52
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs53
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs54
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs55
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs56
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs57
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs58
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs59
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs510
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs511
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs512
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs513
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs514
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs515
    |> std/grid:stored { st[0].v: isbs50 , st[1].v: isbs51 , st[2].v: isbs52 , st[3].v: isbs53 , st[4].v: isbs54 , st[5].v: isbs55 , st[6].v: isbs56 , st[7].v: isbs57 , st[8].v: isbs58 , st[9].v: isbs59 , st[10].v: isbs510 , st[11].v: isbs511 , st[12].v: isbs512 , st[13].v: isbs513 , st[14].v: isbs514 , st[15].v: isbs515 }
    |> ret0(): _ -> 0

pub tor dkr4 {} -> i64
dkr4 = idv(v: 0): _
    |> sread(idx: 0): aka40
    |> sread(idx: 1): aka41
    |> sread(idx: 2): aka42
    |> sread(idx: 3): aka43
    |> sread(idx: 4): aka44
    |> sread(idx: 5): aka45
    |> sread(idx: 6): aka46
    |> sread(idx: 7): aka47
    |> sread(idx: 8): aka48
    |> sread(idx: 9): aka49
    |> sread(idx: 10): aka410
    |> sread(idx: 11): aka411
    |> sread(idx: 12): aka412
    |> sread(idx: 13): aka413
    |> sread(idx: 14): aka414
    |> sread(idx: 15): aka415
    |> std/grid:stored { st[0].v: aka40 ^ rk[64].v , st[1].v: aka41 ^ rk[65].v , st[2].v: aka42 ^ rk[66].v , st[3].v: aka43 ^ rk[67].v , st[4].v: aka44 ^ rk[68].v , st[5].v: aka45 ^ rk[69].v , st[6].v: aka46 ^ rk[70].v , st[7].v: aka47 ^ rk[71].v , st[8].v: aka48 ^ rk[72].v , st[9].v: aka49 ^ rk[73].v , st[10].v: aka410 ^ rk[74].v , st[11].v: aka411 ^ rk[75].v , st[12].v: aka412 ^ rk[76].v , st[13].v: aka413 ^ rk[77].v , st[14].v: aka414 ^ rk[78].v , st[15].v: aka415 ^ rk[79].v }
    |> sread(idx: 0): imm40a
    |> xtime(a: imm40a): x2m40a
    |> xtime(a: x2m40a): x4m40a
    |> xtime(a: x4m40a): x8m40a
    |> sread(idx: 1): imm40b
    |> xtime(a: imm40b): x2m40b
    |> xtime(a: x2m40b): x4m40b
    |> xtime(a: x4m40b): x8m40b
    |> sread(idx: 2): imm40c
    |> xtime(a: imm40c): x2m40c
    |> xtime(a: x2m40c): x4m40c
    |> xtime(a: x4m40c): x8m40c
    |> sread(idx: 3): imm40d
    |> xtime(a: imm40d): x2m40d
    |> xtime(a: x2m40d): x4m40d
    |> xtime(a: x4m40d): x8m40d
    |> idv(v: x8m40a ^ x4m40a ^ x2m40a ^ x8m40b ^ x2m40b ^ imm40b ^ x8m40c ^ x4m40c ^ imm40c ^ x8m40d ^ imm40d): ym400
    |> idv(v: x8m40a ^ imm40a ^ x8m40b ^ x4m40b ^ x2m40b ^ x8m40c ^ x2m40c ^ imm40c ^ x8m40d ^ x4m40d ^ imm40d): ym401
    |> idv(v: x8m40a ^ x4m40a ^ imm40a ^ x8m40b ^ imm40b ^ x8m40c ^ x4m40c ^ x2m40c ^ x8m40d ^ x2m40d ^ imm40d): ym402
    |> idv(v: x8m40a ^ x2m40a ^ imm40a ^ x8m40b ^ x4m40b ^ imm40b ^ x8m40c ^ imm40c ^ x8m40d ^ x4m40d ^ x2m40d): ym403
    |> std/grid:stored { st[0].v: ym400, st[1].v: ym401, st[2].v: ym402, st[3].v: ym403 }
    |> sread(idx: 4): imm41a
    |> xtime(a: imm41a): x2m41a
    |> xtime(a: x2m41a): x4m41a
    |> xtime(a: x4m41a): x8m41a
    |> sread(idx: 5): imm41b
    |> xtime(a: imm41b): x2m41b
    |> xtime(a: x2m41b): x4m41b
    |> xtime(a: x4m41b): x8m41b
    |> sread(idx: 6): imm41c
    |> xtime(a: imm41c): x2m41c
    |> xtime(a: x2m41c): x4m41c
    |> xtime(a: x4m41c): x8m41c
    |> sread(idx: 7): imm41d
    |> xtime(a: imm41d): x2m41d
    |> xtime(a: x2m41d): x4m41d
    |> xtime(a: x4m41d): x8m41d
    |> idv(v: x8m41a ^ x4m41a ^ x2m41a ^ x8m41b ^ x2m41b ^ imm41b ^ x8m41c ^ x4m41c ^ imm41c ^ x8m41d ^ imm41d): ym410
    |> idv(v: x8m41a ^ imm41a ^ x8m41b ^ x4m41b ^ x2m41b ^ x8m41c ^ x2m41c ^ imm41c ^ x8m41d ^ x4m41d ^ imm41d): ym411
    |> idv(v: x8m41a ^ x4m41a ^ imm41a ^ x8m41b ^ imm41b ^ x8m41c ^ x4m41c ^ x2m41c ^ x8m41d ^ x2m41d ^ imm41d): ym412
    |> idv(v: x8m41a ^ x2m41a ^ imm41a ^ x8m41b ^ x4m41b ^ imm41b ^ x8m41c ^ imm41c ^ x8m41d ^ x4m41d ^ x2m41d): ym413
    |> std/grid:stored { st[4].v: ym410, st[5].v: ym411, st[6].v: ym412, st[7].v: ym413 }
    |> sread(idx: 8): imm42a
    |> xtime(a: imm42a): x2m42a
    |> xtime(a: x2m42a): x4m42a
    |> xtime(a: x4m42a): x8m42a
    |> sread(idx: 9): imm42b
    |> xtime(a: imm42b): x2m42b
    |> xtime(a: x2m42b): x4m42b
    |> xtime(a: x4m42b): x8m42b
    |> sread(idx: 10): imm42c
    |> xtime(a: imm42c): x2m42c
    |> xtime(a: x2m42c): x4m42c
    |> xtime(a: x4m42c): x8m42c
    |> sread(idx: 11): imm42d
    |> xtime(a: imm42d): x2m42d
    |> xtime(a: x2m42d): x4m42d
    |> xtime(a: x4m42d): x8m42d
    |> idv(v: x8m42a ^ x4m42a ^ x2m42a ^ x8m42b ^ x2m42b ^ imm42b ^ x8m42c ^ x4m42c ^ imm42c ^ x8m42d ^ imm42d): ym420
    |> idv(v: x8m42a ^ imm42a ^ x8m42b ^ x4m42b ^ x2m42b ^ x8m42c ^ x2m42c ^ imm42c ^ x8m42d ^ x4m42d ^ imm42d): ym421
    |> idv(v: x8m42a ^ x4m42a ^ imm42a ^ x8m42b ^ imm42b ^ x8m42c ^ x4m42c ^ x2m42c ^ x8m42d ^ x2m42d ^ imm42d): ym422
    |> idv(v: x8m42a ^ x2m42a ^ imm42a ^ x8m42b ^ x4m42b ^ imm42b ^ x8m42c ^ imm42c ^ x8m42d ^ x4m42d ^ x2m42d): ym423
    |> std/grid:stored { st[8].v: ym420, st[9].v: ym421, st[10].v: ym422, st[11].v: ym423 }
    |> sread(idx: 12): imm43a
    |> xtime(a: imm43a): x2m43a
    |> xtime(a: x2m43a): x4m43a
    |> xtime(a: x4m43a): x8m43a
    |> sread(idx: 13): imm43b
    |> xtime(a: imm43b): x2m43b
    |> xtime(a: x2m43b): x4m43b
    |> xtime(a: x4m43b): x8m43b
    |> sread(idx: 14): imm43c
    |> xtime(a: imm43c): x2m43c
    |> xtime(a: x2m43c): x4m43c
    |> xtime(a: x4m43c): x8m43c
    |> sread(idx: 15): imm43d
    |> xtime(a: imm43d): x2m43d
    |> xtime(a: x2m43d): x4m43d
    |> xtime(a: x4m43d): x8m43d
    |> idv(v: x8m43a ^ x4m43a ^ x2m43a ^ x8m43b ^ x2m43b ^ imm43b ^ x8m43c ^ x4m43c ^ imm43c ^ x8m43d ^ imm43d): ym430
    |> idv(v: x8m43a ^ imm43a ^ x8m43b ^ x4m43b ^ x2m43b ^ x8m43c ^ x2m43c ^ imm43c ^ x8m43d ^ x4m43d ^ imm43d): ym431
    |> idv(v: x8m43a ^ x4m43a ^ imm43a ^ x8m43b ^ imm43b ^ x8m43c ^ x4m43c ^ x2m43c ^ x8m43d ^ x2m43d ^ imm43d): ym432
    |> idv(v: x8m43a ^ x2m43a ^ imm43a ^ x8m43b ^ x4m43b ^ imm43b ^ x8m43c ^ imm43c ^ x8m43d ^ x4m43d ^ x2m43d): ym433
    |> std/grid:stored { st[12].v: ym430, st[13].v: ym431, st[14].v: ym432, st[15].v: ym433 }
    |> sread(idx: 13): ww413
    |> sread(idx: 9): ww49
    |> sread(idx: 5): ww45
    |> sread(idx: 1): ww41
    |> sread(idx: 2): ww42
    |> sread(idx: 10): ww410
    |> sread(idx: 6): ww46
    |> sread(idx: 14): ww414
    |> sread(idx: 3): ww43
    |> sread(idx: 7): ww47
    |> sread(idx: 11): ww411
    |> sread(idx: 15): ww415
    |> std/grid:stored { st[1].v: ww413, st[5].v: ww41, st[9].v: ww45, st[13].v: ww49, st[2].v: ww410, st[6].v: ww414, st[10].v: ww42, st[14].v: ww46, st[3].v: ww47, st[7].v: ww411, st[11].v: ww415, st[15].v: ww43 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs40
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs41
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs42
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs43
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs44
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs45
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs46
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs47
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs48
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs49
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs410
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs411
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs412
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs413
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs414
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs415
    |> std/grid:stored { st[0].v: isbs40 , st[1].v: isbs41 , st[2].v: isbs42 , st[3].v: isbs43 , st[4].v: isbs44 , st[5].v: isbs45 , st[6].v: isbs46 , st[7].v: isbs47 , st[8].v: isbs48 , st[9].v: isbs49 , st[10].v: isbs410 , st[11].v: isbs411 , st[12].v: isbs412 , st[13].v: isbs413 , st[14].v: isbs414 , st[15].v: isbs415 }
    |> ret0(): _ -> 0

pub tor dkr3 {} -> i64
dkr3 = idv(v: 0): _
    |> sread(idx: 0): aka30
    |> sread(idx: 1): aka31
    |> sread(idx: 2): aka32
    |> sread(idx: 3): aka33
    |> sread(idx: 4): aka34
    |> sread(idx: 5): aka35
    |> sread(idx: 6): aka36
    |> sread(idx: 7): aka37
    |> sread(idx: 8): aka38
    |> sread(idx: 9): aka39
    |> sread(idx: 10): aka310
    |> sread(idx: 11): aka311
    |> sread(idx: 12): aka312
    |> sread(idx: 13): aka313
    |> sread(idx: 14): aka314
    |> sread(idx: 15): aka315
    |> std/grid:stored { st[0].v: aka30 ^ rk[48].v , st[1].v: aka31 ^ rk[49].v , st[2].v: aka32 ^ rk[50].v , st[3].v: aka33 ^ rk[51].v , st[4].v: aka34 ^ rk[52].v , st[5].v: aka35 ^ rk[53].v , st[6].v: aka36 ^ rk[54].v , st[7].v: aka37 ^ rk[55].v , st[8].v: aka38 ^ rk[56].v , st[9].v: aka39 ^ rk[57].v , st[10].v: aka310 ^ rk[58].v , st[11].v: aka311 ^ rk[59].v , st[12].v: aka312 ^ rk[60].v , st[13].v: aka313 ^ rk[61].v , st[14].v: aka314 ^ rk[62].v , st[15].v: aka315 ^ rk[63].v }
    |> sread(idx: 0): imm30a
    |> xtime(a: imm30a): x2m30a
    |> xtime(a: x2m30a): x4m30a
    |> xtime(a: x4m30a): x8m30a
    |> sread(idx: 1): imm30b
    |> xtime(a: imm30b): x2m30b
    |> xtime(a: x2m30b): x4m30b
    |> xtime(a: x4m30b): x8m30b
    |> sread(idx: 2): imm30c
    |> xtime(a: imm30c): x2m30c
    |> xtime(a: x2m30c): x4m30c
    |> xtime(a: x4m30c): x8m30c
    |> sread(idx: 3): imm30d
    |> xtime(a: imm30d): x2m30d
    |> xtime(a: x2m30d): x4m30d
    |> xtime(a: x4m30d): x8m30d
    |> idv(v: x8m30a ^ x4m30a ^ x2m30a ^ x8m30b ^ x2m30b ^ imm30b ^ x8m30c ^ x4m30c ^ imm30c ^ x8m30d ^ imm30d): ym300
    |> idv(v: x8m30a ^ imm30a ^ x8m30b ^ x4m30b ^ x2m30b ^ x8m30c ^ x2m30c ^ imm30c ^ x8m30d ^ x4m30d ^ imm30d): ym301
    |> idv(v: x8m30a ^ x4m30a ^ imm30a ^ x8m30b ^ imm30b ^ x8m30c ^ x4m30c ^ x2m30c ^ x8m30d ^ x2m30d ^ imm30d): ym302
    |> idv(v: x8m30a ^ x2m30a ^ imm30a ^ x8m30b ^ x4m30b ^ imm30b ^ x8m30c ^ imm30c ^ x8m30d ^ x4m30d ^ x2m30d): ym303
    |> std/grid:stored { st[0].v: ym300, st[1].v: ym301, st[2].v: ym302, st[3].v: ym303 }
    |> sread(idx: 4): imm31a
    |> xtime(a: imm31a): x2m31a
    |> xtime(a: x2m31a): x4m31a
    |> xtime(a: x4m31a): x8m31a
    |> sread(idx: 5): imm31b
    |> xtime(a: imm31b): x2m31b
    |> xtime(a: x2m31b): x4m31b
    |> xtime(a: x4m31b): x8m31b
    |> sread(idx: 6): imm31c
    |> xtime(a: imm31c): x2m31c
    |> xtime(a: x2m31c): x4m31c
    |> xtime(a: x4m31c): x8m31c
    |> sread(idx: 7): imm31d
    |> xtime(a: imm31d): x2m31d
    |> xtime(a: x2m31d): x4m31d
    |> xtime(a: x4m31d): x8m31d
    |> idv(v: x8m31a ^ x4m31a ^ x2m31a ^ x8m31b ^ x2m31b ^ imm31b ^ x8m31c ^ x4m31c ^ imm31c ^ x8m31d ^ imm31d): ym310
    |> idv(v: x8m31a ^ imm31a ^ x8m31b ^ x4m31b ^ x2m31b ^ x8m31c ^ x2m31c ^ imm31c ^ x8m31d ^ x4m31d ^ imm31d): ym311
    |> idv(v: x8m31a ^ x4m31a ^ imm31a ^ x8m31b ^ imm31b ^ x8m31c ^ x4m31c ^ x2m31c ^ x8m31d ^ x2m31d ^ imm31d): ym312
    |> idv(v: x8m31a ^ x2m31a ^ imm31a ^ x8m31b ^ x4m31b ^ imm31b ^ x8m31c ^ imm31c ^ x8m31d ^ x4m31d ^ x2m31d): ym313
    |> std/grid:stored { st[4].v: ym310, st[5].v: ym311, st[6].v: ym312, st[7].v: ym313 }
    |> sread(idx: 8): imm32a
    |> xtime(a: imm32a): x2m32a
    |> xtime(a: x2m32a): x4m32a
    |> xtime(a: x4m32a): x8m32a
    |> sread(idx: 9): imm32b
    |> xtime(a: imm32b): x2m32b
    |> xtime(a: x2m32b): x4m32b
    |> xtime(a: x4m32b): x8m32b
    |> sread(idx: 10): imm32c
    |> xtime(a: imm32c): x2m32c
    |> xtime(a: x2m32c): x4m32c
    |> xtime(a: x4m32c): x8m32c
    |> sread(idx: 11): imm32d
    |> xtime(a: imm32d): x2m32d
    |> xtime(a: x2m32d): x4m32d
    |> xtime(a: x4m32d): x8m32d
    |> idv(v: x8m32a ^ x4m32a ^ x2m32a ^ x8m32b ^ x2m32b ^ imm32b ^ x8m32c ^ x4m32c ^ imm32c ^ x8m32d ^ imm32d): ym320
    |> idv(v: x8m32a ^ imm32a ^ x8m32b ^ x4m32b ^ x2m32b ^ x8m32c ^ x2m32c ^ imm32c ^ x8m32d ^ x4m32d ^ imm32d): ym321
    |> idv(v: x8m32a ^ x4m32a ^ imm32a ^ x8m32b ^ imm32b ^ x8m32c ^ x4m32c ^ x2m32c ^ x8m32d ^ x2m32d ^ imm32d): ym322
    |> idv(v: x8m32a ^ x2m32a ^ imm32a ^ x8m32b ^ x4m32b ^ imm32b ^ x8m32c ^ imm32c ^ x8m32d ^ x4m32d ^ x2m32d): ym323
    |> std/grid:stored { st[8].v: ym320, st[9].v: ym321, st[10].v: ym322, st[11].v: ym323 }
    |> sread(idx: 12): imm33a
    |> xtime(a: imm33a): x2m33a
    |> xtime(a: x2m33a): x4m33a
    |> xtime(a: x4m33a): x8m33a
    |> sread(idx: 13): imm33b
    |> xtime(a: imm33b): x2m33b
    |> xtime(a: x2m33b): x4m33b
    |> xtime(a: x4m33b): x8m33b
    |> sread(idx: 14): imm33c
    |> xtime(a: imm33c): x2m33c
    |> xtime(a: x2m33c): x4m33c
    |> xtime(a: x4m33c): x8m33c
    |> sread(idx: 15): imm33d
    |> xtime(a: imm33d): x2m33d
    |> xtime(a: x2m33d): x4m33d
    |> xtime(a: x4m33d): x8m33d
    |> idv(v: x8m33a ^ x4m33a ^ x2m33a ^ x8m33b ^ x2m33b ^ imm33b ^ x8m33c ^ x4m33c ^ imm33c ^ x8m33d ^ imm33d): ym330
    |> idv(v: x8m33a ^ imm33a ^ x8m33b ^ x4m33b ^ x2m33b ^ x8m33c ^ x2m33c ^ imm33c ^ x8m33d ^ x4m33d ^ imm33d): ym331
    |> idv(v: x8m33a ^ x4m33a ^ imm33a ^ x8m33b ^ imm33b ^ x8m33c ^ x4m33c ^ x2m33c ^ x8m33d ^ x2m33d ^ imm33d): ym332
    |> idv(v: x8m33a ^ x2m33a ^ imm33a ^ x8m33b ^ x4m33b ^ imm33b ^ x8m33c ^ imm33c ^ x8m33d ^ x4m33d ^ x2m33d): ym333
    |> std/grid:stored { st[12].v: ym330, st[13].v: ym331, st[14].v: ym332, st[15].v: ym333 }
    |> sread(idx: 13): ww313
    |> sread(idx: 9): ww39
    |> sread(idx: 5): ww35
    |> sread(idx: 1): ww31
    |> sread(idx: 2): ww32
    |> sread(idx: 10): ww310
    |> sread(idx: 6): ww36
    |> sread(idx: 14): ww314
    |> sread(idx: 3): ww33
    |> sread(idx: 7): ww37
    |> sread(idx: 11): ww311
    |> sread(idx: 15): ww315
    |> std/grid:stored { st[1].v: ww313, st[5].v: ww31, st[9].v: ww35, st[13].v: ww39, st[2].v: ww310, st[6].v: ww314, st[10].v: ww32, st[14].v: ww36, st[3].v: ww37, st[7].v: ww311, st[11].v: ww315, st[15].v: ww33 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs30
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs31
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs32
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs33
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs34
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs35
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs36
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs37
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs38
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs39
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs310
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs311
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs312
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs313
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs314
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs315
    |> std/grid:stored { st[0].v: isbs30 , st[1].v: isbs31 , st[2].v: isbs32 , st[3].v: isbs33 , st[4].v: isbs34 , st[5].v: isbs35 , st[6].v: isbs36 , st[7].v: isbs37 , st[8].v: isbs38 , st[9].v: isbs39 , st[10].v: isbs310 , st[11].v: isbs311 , st[12].v: isbs312 , st[13].v: isbs313 , st[14].v: isbs314 , st[15].v: isbs315 }
    |> ret0(): _ -> 0

pub tor dkr2 {} -> i64
dkr2 = idv(v: 0): _
    |> sread(idx: 0): aka20
    |> sread(idx: 1): aka21
    |> sread(idx: 2): aka22
    |> sread(idx: 3): aka23
    |> sread(idx: 4): aka24
    |> sread(idx: 5): aka25
    |> sread(idx: 6): aka26
    |> sread(idx: 7): aka27
    |> sread(idx: 8): aka28
    |> sread(idx: 9): aka29
    |> sread(idx: 10): aka210
    |> sread(idx: 11): aka211
    |> sread(idx: 12): aka212
    |> sread(idx: 13): aka213
    |> sread(idx: 14): aka214
    |> sread(idx: 15): aka215
    |> std/grid:stored { st[0].v: aka20 ^ rk[32].v , st[1].v: aka21 ^ rk[33].v , st[2].v: aka22 ^ rk[34].v , st[3].v: aka23 ^ rk[35].v , st[4].v: aka24 ^ rk[36].v , st[5].v: aka25 ^ rk[37].v , st[6].v: aka26 ^ rk[38].v , st[7].v: aka27 ^ rk[39].v , st[8].v: aka28 ^ rk[40].v , st[9].v: aka29 ^ rk[41].v , st[10].v: aka210 ^ rk[42].v , st[11].v: aka211 ^ rk[43].v , st[12].v: aka212 ^ rk[44].v , st[13].v: aka213 ^ rk[45].v , st[14].v: aka214 ^ rk[46].v , st[15].v: aka215 ^ rk[47].v }
    |> sread(idx: 0): imm20a
    |> xtime(a: imm20a): x2m20a
    |> xtime(a: x2m20a): x4m20a
    |> xtime(a: x4m20a): x8m20a
    |> sread(idx: 1): imm20b
    |> xtime(a: imm20b): x2m20b
    |> xtime(a: x2m20b): x4m20b
    |> xtime(a: x4m20b): x8m20b
    |> sread(idx: 2): imm20c
    |> xtime(a: imm20c): x2m20c
    |> xtime(a: x2m20c): x4m20c
    |> xtime(a: x4m20c): x8m20c
    |> sread(idx: 3): imm20d
    |> xtime(a: imm20d): x2m20d
    |> xtime(a: x2m20d): x4m20d
    |> xtime(a: x4m20d): x8m20d
    |> idv(v: x8m20a ^ x4m20a ^ x2m20a ^ x8m20b ^ x2m20b ^ imm20b ^ x8m20c ^ x4m20c ^ imm20c ^ x8m20d ^ imm20d): ym200
    |> idv(v: x8m20a ^ imm20a ^ x8m20b ^ x4m20b ^ x2m20b ^ x8m20c ^ x2m20c ^ imm20c ^ x8m20d ^ x4m20d ^ imm20d): ym201
    |> idv(v: x8m20a ^ x4m20a ^ imm20a ^ x8m20b ^ imm20b ^ x8m20c ^ x4m20c ^ x2m20c ^ x8m20d ^ x2m20d ^ imm20d): ym202
    |> idv(v: x8m20a ^ x2m20a ^ imm20a ^ x8m20b ^ x4m20b ^ imm20b ^ x8m20c ^ imm20c ^ x8m20d ^ x4m20d ^ x2m20d): ym203
    |> std/grid:stored { st[0].v: ym200, st[1].v: ym201, st[2].v: ym202, st[3].v: ym203 }
    |> sread(idx: 4): imm21a
    |> xtime(a: imm21a): x2m21a
    |> xtime(a: x2m21a): x4m21a
    |> xtime(a: x4m21a): x8m21a
    |> sread(idx: 5): imm21b
    |> xtime(a: imm21b): x2m21b
    |> xtime(a: x2m21b): x4m21b
    |> xtime(a: x4m21b): x8m21b
    |> sread(idx: 6): imm21c
    |> xtime(a: imm21c): x2m21c
    |> xtime(a: x2m21c): x4m21c
    |> xtime(a: x4m21c): x8m21c
    |> sread(idx: 7): imm21d
    |> xtime(a: imm21d): x2m21d
    |> xtime(a: x2m21d): x4m21d
    |> xtime(a: x4m21d): x8m21d
    |> idv(v: x8m21a ^ x4m21a ^ x2m21a ^ x8m21b ^ x2m21b ^ imm21b ^ x8m21c ^ x4m21c ^ imm21c ^ x8m21d ^ imm21d): ym210
    |> idv(v: x8m21a ^ imm21a ^ x8m21b ^ x4m21b ^ x2m21b ^ x8m21c ^ x2m21c ^ imm21c ^ x8m21d ^ x4m21d ^ imm21d): ym211
    |> idv(v: x8m21a ^ x4m21a ^ imm21a ^ x8m21b ^ imm21b ^ x8m21c ^ x4m21c ^ x2m21c ^ x8m21d ^ x2m21d ^ imm21d): ym212
    |> idv(v: x8m21a ^ x2m21a ^ imm21a ^ x8m21b ^ x4m21b ^ imm21b ^ x8m21c ^ imm21c ^ x8m21d ^ x4m21d ^ x2m21d): ym213
    |> std/grid:stored { st[4].v: ym210, st[5].v: ym211, st[6].v: ym212, st[7].v: ym213 }
    |> sread(idx: 8): imm22a
    |> xtime(a: imm22a): x2m22a
    |> xtime(a: x2m22a): x4m22a
    |> xtime(a: x4m22a): x8m22a
    |> sread(idx: 9): imm22b
    |> xtime(a: imm22b): x2m22b
    |> xtime(a: x2m22b): x4m22b
    |> xtime(a: x4m22b): x8m22b
    |> sread(idx: 10): imm22c
    |> xtime(a: imm22c): x2m22c
    |> xtime(a: x2m22c): x4m22c
    |> xtime(a: x4m22c): x8m22c
    |> sread(idx: 11): imm22d
    |> xtime(a: imm22d): x2m22d
    |> xtime(a: x2m22d): x4m22d
    |> xtime(a: x4m22d): x8m22d
    |> idv(v: x8m22a ^ x4m22a ^ x2m22a ^ x8m22b ^ x2m22b ^ imm22b ^ x8m22c ^ x4m22c ^ imm22c ^ x8m22d ^ imm22d): ym220
    |> idv(v: x8m22a ^ imm22a ^ x8m22b ^ x4m22b ^ x2m22b ^ x8m22c ^ x2m22c ^ imm22c ^ x8m22d ^ x4m22d ^ imm22d): ym221
    |> idv(v: x8m22a ^ x4m22a ^ imm22a ^ x8m22b ^ imm22b ^ x8m22c ^ x4m22c ^ x2m22c ^ x8m22d ^ x2m22d ^ imm22d): ym222
    |> idv(v: x8m22a ^ x2m22a ^ imm22a ^ x8m22b ^ x4m22b ^ imm22b ^ x8m22c ^ imm22c ^ x8m22d ^ x4m22d ^ x2m22d): ym223
    |> std/grid:stored { st[8].v: ym220, st[9].v: ym221, st[10].v: ym222, st[11].v: ym223 }
    |> sread(idx: 12): imm23a
    |> xtime(a: imm23a): x2m23a
    |> xtime(a: x2m23a): x4m23a
    |> xtime(a: x4m23a): x8m23a
    |> sread(idx: 13): imm23b
    |> xtime(a: imm23b): x2m23b
    |> xtime(a: x2m23b): x4m23b
    |> xtime(a: x4m23b): x8m23b
    |> sread(idx: 14): imm23c
    |> xtime(a: imm23c): x2m23c
    |> xtime(a: x2m23c): x4m23c
    |> xtime(a: x4m23c): x8m23c
    |> sread(idx: 15): imm23d
    |> xtime(a: imm23d): x2m23d
    |> xtime(a: x2m23d): x4m23d
    |> xtime(a: x4m23d): x8m23d
    |> idv(v: x8m23a ^ x4m23a ^ x2m23a ^ x8m23b ^ x2m23b ^ imm23b ^ x8m23c ^ x4m23c ^ imm23c ^ x8m23d ^ imm23d): ym230
    |> idv(v: x8m23a ^ imm23a ^ x8m23b ^ x4m23b ^ x2m23b ^ x8m23c ^ x2m23c ^ imm23c ^ x8m23d ^ x4m23d ^ imm23d): ym231
    |> idv(v: x8m23a ^ x4m23a ^ imm23a ^ x8m23b ^ imm23b ^ x8m23c ^ x4m23c ^ x2m23c ^ x8m23d ^ x2m23d ^ imm23d): ym232
    |> idv(v: x8m23a ^ x2m23a ^ imm23a ^ x8m23b ^ x4m23b ^ imm23b ^ x8m23c ^ imm23c ^ x8m23d ^ x4m23d ^ x2m23d): ym233
    |> std/grid:stored { st[12].v: ym230, st[13].v: ym231, st[14].v: ym232, st[15].v: ym233 }
    |> sread(idx: 13): ww213
    |> sread(idx: 9): ww29
    |> sread(idx: 5): ww25
    |> sread(idx: 1): ww21
    |> sread(idx: 2): ww22
    |> sread(idx: 10): ww210
    |> sread(idx: 6): ww26
    |> sread(idx: 14): ww214
    |> sread(idx: 3): ww23
    |> sread(idx: 7): ww27
    |> sread(idx: 11): ww211
    |> sread(idx: 15): ww215
    |> std/grid:stored { st[1].v: ww213, st[5].v: ww21, st[9].v: ww25, st[13].v: ww29, st[2].v: ww210, st[6].v: ww214, st[10].v: ww22, st[14].v: ww26, st[3].v: ww27, st[7].v: ww211, st[11].v: ww215, st[15].v: ww23 }
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs20
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs21
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs22
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs23
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs24
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs25
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs26
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs27
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs28
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs29
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs210
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs211
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs212
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs213
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs214
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs215
    |> std/grid:stored { st[0].v: isbs20 , st[1].v: isbs21 , st[2].v: isbs22 , st[3].v: isbs23 , st[4].v: isbs24 , st[5].v: isbs25 , st[6].v: isbs26 , st[7].v: isbs27 , st[8].v: isbs28 , st[9].v: isbs29 , st[10].v: isbs210 , st[11].v: isbs211 , st[12].v: isbs212 , st[13].v: isbs213 , st[14].v: isbs214 , st[15].v: isbs215 }
    |> ret0(): _ -> 0

pub tor dkr1 {} -> i64
dkr1 = idv(v: 0): _
    |> sread(idx: 0): aka10
    |> sread(idx: 1): aka11
    |> sread(idx: 2): aka12
    |> sread(idx: 3): aka13
    |> sread(idx: 4): aka14
    |> sread(idx: 5): aka15
    |> sread(idx: 6): aka16
    |> sread(idx: 7): aka17
    |> sread(idx: 8): aka18
    |> sread(idx: 9): aka19
    |> sread(idx: 10): aka110
    |> sread(idx: 11): aka111
    |> sread(idx: 12): aka112
    |> sread(idx: 13): aka113
    |> sread(idx: 14): aka114
    |> sread(idx: 15): aka115
    |> std/grid:stored { st[0].v: aka10 ^ rk[16].v , st[1].v: aka11 ^ rk[17].v , st[2].v: aka12 ^ rk[18].v , st[3].v: aka13 ^ rk[19].v , st[4].v: aka14 ^ rk[20].v , st[5].v: aka15 ^ rk[21].v , st[6].v: aka16 ^ rk[22].v , st[7].v: aka17 ^ rk[23].v , st[8].v: aka18 ^ rk[24].v , st[9].v: aka19 ^ rk[25].v , st[10].v: aka110 ^ rk[26].v , st[11].v: aka111 ^ rk[27].v , st[12].v: aka112 ^ rk[28].v , st[13].v: aka113 ^ rk[29].v , st[14].v: aka114 ^ rk[30].v , st[15].v: aka115 ^ rk[31].v }
    |> sread(idx: 0): imm10a
    |> xtime(a: imm10a): x2m10a
    |> xtime(a: x2m10a): x4m10a
    |> xtime(a: x4m10a): x8m10a
    |> sread(idx: 1): imm10b
    |> xtime(a: imm10b): x2m10b
    |> xtime(a: x2m10b): x4m10b
    |> xtime(a: x4m10b): x8m10b
    |> sread(idx: 2): imm10c
    |> xtime(a: imm10c): x2m10c
    |> xtime(a: x2m10c): x4m10c
    |> xtime(a: x4m10c): x8m10c
    |> sread(idx: 3): imm10d
    |> xtime(a: imm10d): x2m10d
    |> xtime(a: x2m10d): x4m10d
    |> xtime(a: x4m10d): x8m10d
    |> idv(v: x8m10a ^ x4m10a ^ x2m10a ^ x8m10b ^ x2m10b ^ imm10b ^ x8m10c ^ x4m10c ^ imm10c ^ x8m10d ^ imm10d): ym100
    |> idv(v: x8m10a ^ imm10a ^ x8m10b ^ x4m10b ^ x2m10b ^ x8m10c ^ x2m10c ^ imm10c ^ x8m10d ^ x4m10d ^ imm10d): ym101
    |> idv(v: x8m10a ^ x4m10a ^ imm10a ^ x8m10b ^ imm10b ^ x8m10c ^ x4m10c ^ x2m10c ^ x8m10d ^ x2m10d ^ imm10d): ym102
    |> idv(v: x8m10a ^ x2m10a ^ imm10a ^ x8m10b ^ x4m10b ^ imm10b ^ x8m10c ^ imm10c ^ x8m10d ^ x4m10d ^ x2m10d): ym103
    |> std/grid:stored { st[0].v: ym100, st[1].v: ym101, st[2].v: ym102, st[3].v: ym103 }
    |> sread(idx: 4): imm11a
    |> xtime(a: imm11a): x2m11a
    |> xtime(a: x2m11a): x4m11a
    |> xtime(a: x4m11a): x8m11a
    |> sread(idx: 5): imm11b
    |> xtime(a: imm11b): x2m11b
    |> xtime(a: x2m11b): x4m11b
    |> xtime(a: x4m11b): x8m11b
    |> sread(idx: 6): imm11c
    |> xtime(a: imm11c): x2m11c
    |> xtime(a: x2m11c): x4m11c
    |> xtime(a: x4m11c): x8m11c
    |> sread(idx: 7): imm11d
    |> xtime(a: imm11d): x2m11d
    |> xtime(a: x2m11d): x4m11d
    |> xtime(a: x4m11d): x8m11d
    |> idv(v: x8m11a ^ x4m11a ^ x2m11a ^ x8m11b ^ x2m11b ^ imm11b ^ x8m11c ^ x4m11c ^ imm11c ^ x8m11d ^ imm11d): ym110
    |> idv(v: x8m11a ^ imm11a ^ x8m11b ^ x4m11b ^ x2m11b ^ x8m11c ^ x2m11c ^ imm11c ^ x8m11d ^ x4m11d ^ imm11d): ym111
    |> idv(v: x8m11a ^ x4m11a ^ imm11a ^ x8m11b ^ imm11b ^ x8m11c ^ x4m11c ^ x2m11c ^ x8m11d ^ x2m11d ^ imm11d): ym112
    |> idv(v: x8m11a ^ x2m11a ^ imm11a ^ x8m11b ^ x4m11b ^ imm11b ^ x8m11c ^ imm11c ^ x8m11d ^ x4m11d ^ x2m11d): ym113
    |> std/grid:stored { st[4].v: ym110, st[5].v: ym111, st[6].v: ym112, st[7].v: ym113 }
    |> sread(idx: 8): imm12a
    |> xtime(a: imm12a): x2m12a
    |> xtime(a: x2m12a): x4m12a
    |> xtime(a: x4m12a): x8m12a
    |> sread(idx: 9): imm12b
    |> xtime(a: imm12b): x2m12b
    |> xtime(a: x2m12b): x4m12b
    |> xtime(a: x4m12b): x8m12b
    |> sread(idx: 10): imm12c
    |> xtime(a: imm12c): x2m12c
    |> xtime(a: x2m12c): x4m12c
    |> xtime(a: x4m12c): x8m12c
    |> sread(idx: 11): imm12d
    |> xtime(a: imm12d): x2m12d
    |> xtime(a: x2m12d): x4m12d
    |> xtime(a: x4m12d): x8m12d
    |> idv(v: x8m12a ^ x4m12a ^ x2m12a ^ x8m12b ^ x2m12b ^ imm12b ^ x8m12c ^ x4m12c ^ imm12c ^ x8m12d ^ imm12d): ym120
    |> idv(v: x8m12a ^ imm12a ^ x8m12b ^ x4m12b ^ x2m12b ^ x8m12c ^ x2m12c ^ imm12c ^ x8m12d ^ x4m12d ^ imm12d): ym121
    |> idv(v: x8m12a ^ x4m12a ^ imm12a ^ x8m12b ^ imm12b ^ x8m12c ^ x4m12c ^ x2m12c ^ x8m12d ^ x2m12d ^ imm12d): ym122
    |> idv(v: x8m12a ^ x2m12a ^ imm12a ^ x8m12b ^ x4m12b ^ imm12b ^ x8m12c ^ imm12c ^ x8m12d ^ x4m12d ^ x2m12d): ym123
    |> std/grid:stored { st[8].v: ym120, st[9].v: ym121, st[10].v: ym122, st[11].v: ym123 }
    |> sread(idx: 12): imm13a
    |> xtime(a: imm13a): x2m13a
    |> xtime(a: x2m13a): x4m13a
    |> xtime(a: x4m13a): x8m13a
    |> sread(idx: 13): imm13b
    |> xtime(a: imm13b): x2m13b
    |> xtime(a: x2m13b): x4m13b
    |> xtime(a: x4m13b): x8m13b
    |> sread(idx: 14): imm13c
    |> xtime(a: imm13c): x2m13c
    |> xtime(a: x2m13c): x4m13c
    |> xtime(a: x4m13c): x8m13c
    |> sread(idx: 15): imm13d
    |> xtime(a: imm13d): x2m13d
    |> xtime(a: x2m13d): x4m13d
    |> xtime(a: x4m13d): x8m13d
    |> idv(v: x8m13a ^ x4m13a ^ x2m13a ^ x8m13b ^ x2m13b ^ imm13b ^ x8m13c ^ x4m13c ^ imm13c ^ x8m13d ^ imm13d): ym130
    |> idv(v: x8m13a ^ imm13a ^ x8m13b ^ x4m13b ^ x2m13b ^ x8m13c ^ x2m13c ^ imm13c ^ x8m13d ^ x4m13d ^ imm13d): ym131
    |> idv(v: x8m13a ^ x4m13a ^ imm13a ^ x8m13b ^ imm13b ^ x8m13c ^ x4m13c ^ x2m13c ^ x8m13d ^ x2m13d ^ imm13d): ym132
    |> idv(v: x8m13a ^ x2m13a ^ imm13a ^ x8m13b ^ x4m13b ^ imm13b ^ x8m13c ^ imm13c ^ x8m13d ^ x4m13d ^ x2m13d): ym133
    |> std/grid:stored { st[12].v: ym130, st[13].v: ym131, st[14].v: ym132, st[15].v: ym133 }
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
    |> idv(v: inv[@as(usize, @intCast(st[0].v))].v): isbs10
    |> idv(v: inv[@as(usize, @intCast(st[1].v))].v): isbs11
    |> idv(v: inv[@as(usize, @intCast(st[2].v))].v): isbs12
    |> idv(v: inv[@as(usize, @intCast(st[3].v))].v): isbs13
    |> idv(v: inv[@as(usize, @intCast(st[4].v))].v): isbs14
    |> idv(v: inv[@as(usize, @intCast(st[5].v))].v): isbs15
    |> idv(v: inv[@as(usize, @intCast(st[6].v))].v): isbs16
    |> idv(v: inv[@as(usize, @intCast(st[7].v))].v): isbs17
    |> idv(v: inv[@as(usize, @intCast(st[8].v))].v): isbs18
    |> idv(v: inv[@as(usize, @intCast(st[9].v))].v): isbs19
    |> idv(v: inv[@as(usize, @intCast(st[10].v))].v): isbs110
    |> idv(v: inv[@as(usize, @intCast(st[11].v))].v): isbs111
    |> idv(v: inv[@as(usize, @intCast(st[12].v))].v): isbs112
    |> idv(v: inv[@as(usize, @intCast(st[13].v))].v): isbs113
    |> idv(v: inv[@as(usize, @intCast(st[14].v))].v): isbs114
    |> idv(v: inv[@as(usize, @intCast(st[15].v))].v): isbs115
    |> std/grid:stored { st[0].v: isbs10 , st[1].v: isbs11 , st[2].v: isbs12 , st[3].v: isbs13 , st[4].v: isbs14 , st[5].v: isbs15 , st[6].v: isbs16 , st[7].v: isbs17 , st[8].v: isbs18 , st[9].v: isbs19 , st[10].v: isbs110 , st[11].v: isbs111 , st[12].v: isbs112 , st[13].v: isbs113 , st[14].v: isbs114 , st[15].v: isbs115 }
    |> ret0(): _ -> 0

pub tor dkfin {} -> i64
dkfin = idv(v: 0): _
    |> sread(idx: 0): akaf0
    |> sread(idx: 1): akaf1
    |> sread(idx: 2): akaf2
    |> sread(idx: 3): akaf3
    |> sread(idx: 4): akaf4
    |> sread(idx: 5): akaf5
    |> sread(idx: 6): akaf6
    |> sread(idx: 7): akaf7
    |> sread(idx: 8): akaf8
    |> sread(idx: 9): akaf9
    |> sread(idx: 10): akaf10
    |> sread(idx: 11): akaf11
    |> sread(idx: 12): akaf12
    |> sread(idx: 13): akaf13
    |> sread(idx: 14): akaf14
    |> sread(idx: 15): akaf15
    |> std/grid:stored { st[0].v: akaf0 ^ rk[0].v , st[1].v: akaf1 ^ rk[1].v , st[2].v: akaf2 ^ rk[2].v , st[3].v: akaf3 ^ rk[3].v , st[4].v: akaf4 ^ rk[4].v , st[5].v: akaf5 ^ rk[5].v , st[6].v: akaf6 ^ rk[6].v , st[7].v: akaf7 ^ rk[7].v , st[8].v: akaf8 ^ rk[8].v , st[9].v: akaf9 ^ rk[9].v , st[10].v: akaf10 ^ rk[10].v , st[11].v: akaf11 ^ rk[11].v , st[12].v: akaf12 ^ rk[12].v , st[13].v: akaf13 ^ rk[13].v , st[14].v: akaf14 ^ rk[14].v , st[15].v: akaf15 ^ rk[15].v }
    |> ret0(): _ -> 0
pub tor aesdec2 {} -> i64
aesdec2 = dkinit(): _
|> dkr13(): _
|> dkr12(): _
|> dkr11(): _
|> dkr10(): _
|> dkr9(): _
|> dkr8(): _
|> dkr7(): _
|> dkr6(): _
|> dkr5(): _
|> dkr4(): _
|> dkr3(): _
|> dkr2(): _
|> dkr1(): _
|> dkfin(): _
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
keyfill = if(k >= 32)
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
|> ekword(mode: 1, i: 8, rcv: 1): _
|> ekword(mode: 0, i: 9, rcv: 1): _
|> ekword(mode: 0, i: 10, rcv: 1): _
|> ekword(mode: 0, i: 11, rcv: 1): _
|> ekword(mode: 2, i: 12, rcv: 1): _
|> ekword(mode: 0, i: 13, rcv: 1): _
|> ekword(mode: 0, i: 14, rcv: 1): _
|> ekword(mode: 0, i: 15, rcv: 1): _
|> ekword(mode: 1, i: 16, rcv: 2): _
|> ekword(mode: 0, i: 17, rcv: 2): _
|> ekword(mode: 0, i: 18, rcv: 2): _
|> ekword(mode: 0, i: 19, rcv: 2): _
|> ekword(mode: 2, i: 20, rcv: 2): _
|> ekword(mode: 0, i: 21, rcv: 2): _
|> ekword(mode: 0, i: 22, rcv: 2): _
|> ekword(mode: 0, i: 23, rcv: 2): _
|> ekword(mode: 1, i: 24, rcv: 4): _
|> ekword(mode: 0, i: 25, rcv: 4): _
|> ekword(mode: 0, i: 26, rcv: 4): _
|> ekword(mode: 0, i: 27, rcv: 4): _
|> ekword(mode: 2, i: 28, rcv: 4): _
|> ekword(mode: 0, i: 29, rcv: 4): _
|> ekword(mode: 0, i: 30, rcv: 4): _
|> ekword(mode: 0, i: 31, rcv: 4): _
|> ekword(mode: 1, i: 32, rcv: 8): _
|> ekword(mode: 0, i: 33, rcv: 8): _
|> ekword(mode: 0, i: 34, rcv: 8): _
|> ekword(mode: 0, i: 35, rcv: 8): _
|> ekword(mode: 2, i: 36, rcv: 8): _
|> ekword(mode: 0, i: 37, rcv: 8): _
|> ekword(mode: 0, i: 38, rcv: 8): _
|> ekword(mode: 0, i: 39, rcv: 8): _
|> ekword(mode: 1, i: 40, rcv: 16): _
|> ekword(mode: 0, i: 41, rcv: 16): _
|> ekword(mode: 0, i: 42, rcv: 16): _
|> ekword(mode: 0, i: 43, rcv: 16): _
|> ekword(mode: 2, i: 44, rcv: 16): _
|> ekword(mode: 0, i: 45, rcv: 16): _
|> ekword(mode: 0, i: 46, rcv: 16): _
|> ekword(mode: 0, i: 47, rcv: 16): _
|> ekword(mode: 1, i: 48, rcv: 32): _
|> ekword(mode: 0, i: 49, rcv: 32): _
|> ekword(mode: 0, i: 50, rcv: 32): _
|> ekword(mode: 0, i: 51, rcv: 32): _
|> ekword(mode: 2, i: 52, rcv: 32): _
|> ekword(mode: 0, i: 53, rcv: 32): _
|> ekword(mode: 0, i: 54, rcv: 32): _
|> ekword(mode: 0, i: 55, rcv: 32): _
|> ekword(mode: 1, i: 56, rcv: 64): _
|> ekword(mode: 0, i: 57, rcv: 64): _
|> ekword(mode: 0, i: 58, rcv: 64): _
|> ekword(mode: 0, i: 59, rcv: 64): _
|> blkfill(k: 0): _
|> for(0..100000)
    ! each _
        |> aesdec2(): _
    | done
|> hxout(): _
|> std/io:print(hxview)

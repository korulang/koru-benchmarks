import std/io
import std/grid
import std/store

std/grid:new(sbox, size: 256) { v: 0[u32] }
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
    |> sread(idx: 0): c1000
    |> sread(idx: 1): c1001
    |> sread(idx: 2): c1002
    |> sread(idx: 3): c1003
    |> xtime(a: c1000): t1000
    |> xtime(a: c1001): t1001
    |> xtime(a: c1002): t1002
    |> xtime(a: c1003): t1003
    |> idv(v: t1000 ^ (t1001 ^ c1001) ^ c1002 ^ c1003): x1000
    |> idv(v: c1000 ^ t1001 ^ (t1002 ^ c1002) ^ c1003): x1001
    |> idv(v: c1000 ^ c1001 ^ t1002 ^ (t1003 ^ c1003)): x1002
    |> idv(v: (t1000 ^ c1000) ^ c1001 ^ c1002 ^ t1003): x1003
    |> std/grid:stored { st[0].v: x1000, st[1].v: x1001, st[2].v: x1002, st[3].v: x1003 }
    |> sread(idx: 4): c1010
    |> sread(idx: 5): c1011
    |> sread(idx: 6): c1012
    |> sread(idx: 7): c1013
    |> xtime(a: c1010): t1010
    |> xtime(a: c1011): t1011
    |> xtime(a: c1012): t1012
    |> xtime(a: c1013): t1013
    |> idv(v: t1010 ^ (t1011 ^ c1011) ^ c1012 ^ c1013): x1010
    |> idv(v: c1010 ^ t1011 ^ (t1012 ^ c1012) ^ c1013): x1011
    |> idv(v: c1010 ^ c1011 ^ t1012 ^ (t1013 ^ c1013)): x1012
    |> idv(v: (t1010 ^ c1010) ^ c1011 ^ c1012 ^ t1013): x1013
    |> std/grid:stored { st[4].v: x1010, st[5].v: x1011, st[6].v: x1012, st[7].v: x1013 }
    |> sread(idx: 8): c1020
    |> sread(idx: 9): c1021
    |> sread(idx: 10): c1022
    |> sread(idx: 11): c1023
    |> xtime(a: c1020): t1020
    |> xtime(a: c1021): t1021
    |> xtime(a: c1022): t1022
    |> xtime(a: c1023): t1023
    |> idv(v: t1020 ^ (t1021 ^ c1021) ^ c1022 ^ c1023): x1020
    |> idv(v: c1020 ^ t1021 ^ (t1022 ^ c1022) ^ c1023): x1021
    |> idv(v: c1020 ^ c1021 ^ t1022 ^ (t1023 ^ c1023)): x1022
    |> idv(v: (t1020 ^ c1020) ^ c1021 ^ c1022 ^ t1023): x1023
    |> std/grid:stored { st[8].v: x1020, st[9].v: x1021, st[10].v: x1022, st[11].v: x1023 }
    |> sread(idx: 12): c1030
    |> sread(idx: 13): c1031
    |> sread(idx: 14): c1032
    |> sread(idx: 15): c1033
    |> xtime(a: c1030): t1030
    |> xtime(a: c1031): t1031
    |> xtime(a: c1032): t1032
    |> xtime(a: c1033): t1033
    |> idv(v: t1030 ^ (t1031 ^ c1031) ^ c1032 ^ c1033): x1030
    |> idv(v: c1030 ^ t1031 ^ (t1032 ^ c1032) ^ c1033): x1031
    |> idv(v: c1030 ^ c1031 ^ t1032 ^ (t1033 ^ c1033)): x1032
    |> idv(v: (t1030 ^ c1030) ^ c1031 ^ c1032 ^ t1033): x1033
    |> std/grid:stored { st[12].v: x1030, st[13].v: x1031, st[14].v: x1032, st[15].v: x1033 }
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
pub tor rnd11 {} -> i64
rnd11 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb11_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb11_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb11_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb11_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb11_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb11_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb11_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb11_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb11_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb11_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb11_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb11_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb11_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb11_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb11_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb11_15
    |> std/grid:stored { st[0].v: sb11_0 , st[1].v: sb11_1 , st[2].v: sb11_2 , st[3].v: sb11_3 , st[4].v: sb11_4 , st[5].v: sb11_5 , st[6].v: sb11_6 , st[7].v: sb11_7 , st[8].v: sb11_8 , st[9].v: sb11_9 , st[10].v: sb11_10 , st[11].v: sb11_11 , st[12].v: sb11_12 , st[13].v: sb11_13 , st[14].v: sb11_14 , st[15].v: sb11_15 }
    |> sread(idx: 1): v11a
    |> sread(idx: 5): v11b
    |> sread(idx: 9): v11c
    |> sread(idx: 13): v11d
    |> sread(idx: 2): v11e
    |> sread(idx: 6): v11f
    |> sread(idx: 10): v11g
    |> sread(idx: 14): v11h
    |> sread(idx: 15): v11i
    |> sread(idx: 11): v11j
    |> sread(idx: 7): v11k
    |> sread(idx: 3): v11l
    |> std/grid:stored { st[1].v: v11b, st[5].v: v11c, st[9].v: v11d, st[13].v: v11a, st[2].v: v11g, st[6].v: v11h, st[10].v: v11e, st[14].v: v11f, st[15].v: v11j, st[11].v: v11k, st[7].v: v11l, st[3].v: v11i }
    |> sread(idx: 0): c1100
    |> sread(idx: 1): c1101
    |> sread(idx: 2): c1102
    |> sread(idx: 3): c1103
    |> xtime(a: c1100): t1100
    |> xtime(a: c1101): t1101
    |> xtime(a: c1102): t1102
    |> xtime(a: c1103): t1103
    |> idv(v: t1100 ^ (t1101 ^ c1101) ^ c1102 ^ c1103): x1100
    |> idv(v: c1100 ^ t1101 ^ (t1102 ^ c1102) ^ c1103): x1101
    |> idv(v: c1100 ^ c1101 ^ t1102 ^ (t1103 ^ c1103)): x1102
    |> idv(v: (t1100 ^ c1100) ^ c1101 ^ c1102 ^ t1103): x1103
    |> std/grid:stored { st[0].v: x1100, st[1].v: x1101, st[2].v: x1102, st[3].v: x1103 }
    |> sread(idx: 4): c1110
    |> sread(idx: 5): c1111
    |> sread(idx: 6): c1112
    |> sread(idx: 7): c1113
    |> xtime(a: c1110): t1110
    |> xtime(a: c1111): t1111
    |> xtime(a: c1112): t1112
    |> xtime(a: c1113): t1113
    |> idv(v: t1110 ^ (t1111 ^ c1111) ^ c1112 ^ c1113): x1110
    |> idv(v: c1110 ^ t1111 ^ (t1112 ^ c1112) ^ c1113): x1111
    |> idv(v: c1110 ^ c1111 ^ t1112 ^ (t1113 ^ c1113)): x1112
    |> idv(v: (t1110 ^ c1110) ^ c1111 ^ c1112 ^ t1113): x1113
    |> std/grid:stored { st[4].v: x1110, st[5].v: x1111, st[6].v: x1112, st[7].v: x1113 }
    |> sread(idx: 8): c1120
    |> sread(idx: 9): c1121
    |> sread(idx: 10): c1122
    |> sread(idx: 11): c1123
    |> xtime(a: c1120): t1120
    |> xtime(a: c1121): t1121
    |> xtime(a: c1122): t1122
    |> xtime(a: c1123): t1123
    |> idv(v: t1120 ^ (t1121 ^ c1121) ^ c1122 ^ c1123): x1120
    |> idv(v: c1120 ^ t1121 ^ (t1122 ^ c1122) ^ c1123): x1121
    |> idv(v: c1120 ^ c1121 ^ t1122 ^ (t1123 ^ c1123)): x1122
    |> idv(v: (t1120 ^ c1120) ^ c1121 ^ c1122 ^ t1123): x1123
    |> std/grid:stored { st[8].v: x1120, st[9].v: x1121, st[10].v: x1122, st[11].v: x1123 }
    |> sread(idx: 12): c1130
    |> sread(idx: 13): c1131
    |> sread(idx: 14): c1132
    |> sread(idx: 15): c1133
    |> xtime(a: c1130): t1130
    |> xtime(a: c1131): t1131
    |> xtime(a: c1132): t1132
    |> xtime(a: c1133): t1133
    |> idv(v: t1130 ^ (t1131 ^ c1131) ^ c1132 ^ c1133): x1130
    |> idv(v: c1130 ^ t1131 ^ (t1132 ^ c1132) ^ c1133): x1131
    |> idv(v: c1130 ^ c1131 ^ t1132 ^ (t1133 ^ c1133)): x1132
    |> idv(v: (t1130 ^ c1130) ^ c1131 ^ c1132 ^ t1133): x1133
    |> std/grid:stored { st[12].v: x1130, st[13].v: x1131, st[14].v: x1132, st[15].v: x1133 }
    |> sread(idx: 0): k110
    |> sread(idx: 1): k111
    |> sread(idx: 2): k112
    |> sread(idx: 3): k113
    |> sread(idx: 4): k114
    |> sread(idx: 5): k115
    |> sread(idx: 6): k116
    |> sread(idx: 7): k117
    |> sread(idx: 8): k118
    |> sread(idx: 9): k119
    |> sread(idx: 10): k1110
    |> sread(idx: 11): k1111
    |> sread(idx: 12): k1112
    |> sread(idx: 13): k1113
    |> sread(idx: 14): k1114
    |> sread(idx: 15): k1115
    |> std/grid:stored { st[0].v: k110 ^ rk[176].v , st[1].v: k111 ^ rk[177].v , st[2].v: k112 ^ rk[178].v , st[3].v: k113 ^ rk[179].v , st[4].v: k114 ^ rk[180].v , st[5].v: k115 ^ rk[181].v , st[6].v: k116 ^ rk[182].v , st[7].v: k117 ^ rk[183].v , st[8].v: k118 ^ rk[184].v , st[9].v: k119 ^ rk[185].v , st[10].v: k1110 ^ rk[186].v , st[11].v: k1111 ^ rk[187].v , st[12].v: k1112 ^ rk[188].v , st[13].v: k1113 ^ rk[189].v , st[14].v: k1114 ^ rk[190].v , st[15].v: k1115 ^ rk[191].v }
    |> ret0(): _ -> 0
pub tor rnd12 {} -> i64
rnd12 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb12_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb12_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb12_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb12_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb12_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb12_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb12_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb12_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb12_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb12_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb12_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb12_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb12_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb12_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb12_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb12_15
    |> std/grid:stored { st[0].v: sb12_0 , st[1].v: sb12_1 , st[2].v: sb12_2 , st[3].v: sb12_3 , st[4].v: sb12_4 , st[5].v: sb12_5 , st[6].v: sb12_6 , st[7].v: sb12_7 , st[8].v: sb12_8 , st[9].v: sb12_9 , st[10].v: sb12_10 , st[11].v: sb12_11 , st[12].v: sb12_12 , st[13].v: sb12_13 , st[14].v: sb12_14 , st[15].v: sb12_15 }
    |> sread(idx: 1): v12a
    |> sread(idx: 5): v12b
    |> sread(idx: 9): v12c
    |> sread(idx: 13): v12d
    |> sread(idx: 2): v12e
    |> sread(idx: 6): v12f
    |> sread(idx: 10): v12g
    |> sread(idx: 14): v12h
    |> sread(idx: 15): v12i
    |> sread(idx: 11): v12j
    |> sread(idx: 7): v12k
    |> sread(idx: 3): v12l
    |> std/grid:stored { st[1].v: v12b, st[5].v: v12c, st[9].v: v12d, st[13].v: v12a, st[2].v: v12g, st[6].v: v12h, st[10].v: v12e, st[14].v: v12f, st[15].v: v12j, st[11].v: v12k, st[7].v: v12l, st[3].v: v12i }
    |> sread(idx: 0): c1200
    |> sread(idx: 1): c1201
    |> sread(idx: 2): c1202
    |> sread(idx: 3): c1203
    |> xtime(a: c1200): t1200
    |> xtime(a: c1201): t1201
    |> xtime(a: c1202): t1202
    |> xtime(a: c1203): t1203
    |> idv(v: t1200 ^ (t1201 ^ c1201) ^ c1202 ^ c1203): x1200
    |> idv(v: c1200 ^ t1201 ^ (t1202 ^ c1202) ^ c1203): x1201
    |> idv(v: c1200 ^ c1201 ^ t1202 ^ (t1203 ^ c1203)): x1202
    |> idv(v: (t1200 ^ c1200) ^ c1201 ^ c1202 ^ t1203): x1203
    |> std/grid:stored { st[0].v: x1200, st[1].v: x1201, st[2].v: x1202, st[3].v: x1203 }
    |> sread(idx: 4): c1210
    |> sread(idx: 5): c1211
    |> sread(idx: 6): c1212
    |> sread(idx: 7): c1213
    |> xtime(a: c1210): t1210
    |> xtime(a: c1211): t1211
    |> xtime(a: c1212): t1212
    |> xtime(a: c1213): t1213
    |> idv(v: t1210 ^ (t1211 ^ c1211) ^ c1212 ^ c1213): x1210
    |> idv(v: c1210 ^ t1211 ^ (t1212 ^ c1212) ^ c1213): x1211
    |> idv(v: c1210 ^ c1211 ^ t1212 ^ (t1213 ^ c1213)): x1212
    |> idv(v: (t1210 ^ c1210) ^ c1211 ^ c1212 ^ t1213): x1213
    |> std/grid:stored { st[4].v: x1210, st[5].v: x1211, st[6].v: x1212, st[7].v: x1213 }
    |> sread(idx: 8): c1220
    |> sread(idx: 9): c1221
    |> sread(idx: 10): c1222
    |> sread(idx: 11): c1223
    |> xtime(a: c1220): t1220
    |> xtime(a: c1221): t1221
    |> xtime(a: c1222): t1222
    |> xtime(a: c1223): t1223
    |> idv(v: t1220 ^ (t1221 ^ c1221) ^ c1222 ^ c1223): x1220
    |> idv(v: c1220 ^ t1221 ^ (t1222 ^ c1222) ^ c1223): x1221
    |> idv(v: c1220 ^ c1221 ^ t1222 ^ (t1223 ^ c1223)): x1222
    |> idv(v: (t1220 ^ c1220) ^ c1221 ^ c1222 ^ t1223): x1223
    |> std/grid:stored { st[8].v: x1220, st[9].v: x1221, st[10].v: x1222, st[11].v: x1223 }
    |> sread(idx: 12): c1230
    |> sread(idx: 13): c1231
    |> sread(idx: 14): c1232
    |> sread(idx: 15): c1233
    |> xtime(a: c1230): t1230
    |> xtime(a: c1231): t1231
    |> xtime(a: c1232): t1232
    |> xtime(a: c1233): t1233
    |> idv(v: t1230 ^ (t1231 ^ c1231) ^ c1232 ^ c1233): x1230
    |> idv(v: c1230 ^ t1231 ^ (t1232 ^ c1232) ^ c1233): x1231
    |> idv(v: c1230 ^ c1231 ^ t1232 ^ (t1233 ^ c1233)): x1232
    |> idv(v: (t1230 ^ c1230) ^ c1231 ^ c1232 ^ t1233): x1233
    |> std/grid:stored { st[12].v: x1230, st[13].v: x1231, st[14].v: x1232, st[15].v: x1233 }
    |> sread(idx: 0): k120
    |> sread(idx: 1): k121
    |> sread(idx: 2): k122
    |> sread(idx: 3): k123
    |> sread(idx: 4): k124
    |> sread(idx: 5): k125
    |> sread(idx: 6): k126
    |> sread(idx: 7): k127
    |> sread(idx: 8): k128
    |> sread(idx: 9): k129
    |> sread(idx: 10): k1210
    |> sread(idx: 11): k1211
    |> sread(idx: 12): k1212
    |> sread(idx: 13): k1213
    |> sread(idx: 14): k1214
    |> sread(idx: 15): k1215
    |> std/grid:stored { st[0].v: k120 ^ rk[192].v , st[1].v: k121 ^ rk[193].v , st[2].v: k122 ^ rk[194].v , st[3].v: k123 ^ rk[195].v , st[4].v: k124 ^ rk[196].v , st[5].v: k125 ^ rk[197].v , st[6].v: k126 ^ rk[198].v , st[7].v: k127 ^ rk[199].v , st[8].v: k128 ^ rk[200].v , st[9].v: k129 ^ rk[201].v , st[10].v: k1210 ^ rk[202].v , st[11].v: k1211 ^ rk[203].v , st[12].v: k1212 ^ rk[204].v , st[13].v: k1213 ^ rk[205].v , st[14].v: k1214 ^ rk[206].v , st[15].v: k1215 ^ rk[207].v }
    |> ret0(): _ -> 0
pub tor rnd13 {} -> i64
rnd13 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb13_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb13_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb13_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb13_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb13_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb13_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb13_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb13_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb13_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb13_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb13_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb13_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb13_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb13_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb13_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb13_15
    |> std/grid:stored { st[0].v: sb13_0 , st[1].v: sb13_1 , st[2].v: sb13_2 , st[3].v: sb13_3 , st[4].v: sb13_4 , st[5].v: sb13_5 , st[6].v: sb13_6 , st[7].v: sb13_7 , st[8].v: sb13_8 , st[9].v: sb13_9 , st[10].v: sb13_10 , st[11].v: sb13_11 , st[12].v: sb13_12 , st[13].v: sb13_13 , st[14].v: sb13_14 , st[15].v: sb13_15 }
    |> sread(idx: 1): v13a
    |> sread(idx: 5): v13b
    |> sread(idx: 9): v13c
    |> sread(idx: 13): v13d
    |> sread(idx: 2): v13e
    |> sread(idx: 6): v13f
    |> sread(idx: 10): v13g
    |> sread(idx: 14): v13h
    |> sread(idx: 15): v13i
    |> sread(idx: 11): v13j
    |> sread(idx: 7): v13k
    |> sread(idx: 3): v13l
    |> std/grid:stored { st[1].v: v13b, st[5].v: v13c, st[9].v: v13d, st[13].v: v13a, st[2].v: v13g, st[6].v: v13h, st[10].v: v13e, st[14].v: v13f, st[15].v: v13j, st[11].v: v13k, st[7].v: v13l, st[3].v: v13i }
    |> sread(idx: 0): c1300
    |> sread(idx: 1): c1301
    |> sread(idx: 2): c1302
    |> sread(idx: 3): c1303
    |> xtime(a: c1300): t1300
    |> xtime(a: c1301): t1301
    |> xtime(a: c1302): t1302
    |> xtime(a: c1303): t1303
    |> idv(v: t1300 ^ (t1301 ^ c1301) ^ c1302 ^ c1303): x1300
    |> idv(v: c1300 ^ t1301 ^ (t1302 ^ c1302) ^ c1303): x1301
    |> idv(v: c1300 ^ c1301 ^ t1302 ^ (t1303 ^ c1303)): x1302
    |> idv(v: (t1300 ^ c1300) ^ c1301 ^ c1302 ^ t1303): x1303
    |> std/grid:stored { st[0].v: x1300, st[1].v: x1301, st[2].v: x1302, st[3].v: x1303 }
    |> sread(idx: 4): c1310
    |> sread(idx: 5): c1311
    |> sread(idx: 6): c1312
    |> sread(idx: 7): c1313
    |> xtime(a: c1310): t1310
    |> xtime(a: c1311): t1311
    |> xtime(a: c1312): t1312
    |> xtime(a: c1313): t1313
    |> idv(v: t1310 ^ (t1311 ^ c1311) ^ c1312 ^ c1313): x1310
    |> idv(v: c1310 ^ t1311 ^ (t1312 ^ c1312) ^ c1313): x1311
    |> idv(v: c1310 ^ c1311 ^ t1312 ^ (t1313 ^ c1313)): x1312
    |> idv(v: (t1310 ^ c1310) ^ c1311 ^ c1312 ^ t1313): x1313
    |> std/grid:stored { st[4].v: x1310, st[5].v: x1311, st[6].v: x1312, st[7].v: x1313 }
    |> sread(idx: 8): c1320
    |> sread(idx: 9): c1321
    |> sread(idx: 10): c1322
    |> sread(idx: 11): c1323
    |> xtime(a: c1320): t1320
    |> xtime(a: c1321): t1321
    |> xtime(a: c1322): t1322
    |> xtime(a: c1323): t1323
    |> idv(v: t1320 ^ (t1321 ^ c1321) ^ c1322 ^ c1323): x1320
    |> idv(v: c1320 ^ t1321 ^ (t1322 ^ c1322) ^ c1323): x1321
    |> idv(v: c1320 ^ c1321 ^ t1322 ^ (t1323 ^ c1323)): x1322
    |> idv(v: (t1320 ^ c1320) ^ c1321 ^ c1322 ^ t1323): x1323
    |> std/grid:stored { st[8].v: x1320, st[9].v: x1321, st[10].v: x1322, st[11].v: x1323 }
    |> sread(idx: 12): c1330
    |> sread(idx: 13): c1331
    |> sread(idx: 14): c1332
    |> sread(idx: 15): c1333
    |> xtime(a: c1330): t1330
    |> xtime(a: c1331): t1331
    |> xtime(a: c1332): t1332
    |> xtime(a: c1333): t1333
    |> idv(v: t1330 ^ (t1331 ^ c1331) ^ c1332 ^ c1333): x1330
    |> idv(v: c1330 ^ t1331 ^ (t1332 ^ c1332) ^ c1333): x1331
    |> idv(v: c1330 ^ c1331 ^ t1332 ^ (t1333 ^ c1333)): x1332
    |> idv(v: (t1330 ^ c1330) ^ c1331 ^ c1332 ^ t1333): x1333
    |> std/grid:stored { st[12].v: x1330, st[13].v: x1331, st[14].v: x1332, st[15].v: x1333 }
    |> sread(idx: 0): k130
    |> sread(idx: 1): k131
    |> sread(idx: 2): k132
    |> sread(idx: 3): k133
    |> sread(idx: 4): k134
    |> sread(idx: 5): k135
    |> sread(idx: 6): k136
    |> sread(idx: 7): k137
    |> sread(idx: 8): k138
    |> sread(idx: 9): k139
    |> sread(idx: 10): k1310
    |> sread(idx: 11): k1311
    |> sread(idx: 12): k1312
    |> sread(idx: 13): k1313
    |> sread(idx: 14): k1314
    |> sread(idx: 15): k1315
    |> std/grid:stored { st[0].v: k130 ^ rk[208].v , st[1].v: k131 ^ rk[209].v , st[2].v: k132 ^ rk[210].v , st[3].v: k133 ^ rk[211].v , st[4].v: k134 ^ rk[212].v , st[5].v: k135 ^ rk[213].v , st[6].v: k136 ^ rk[214].v , st[7].v: k137 ^ rk[215].v , st[8].v: k138 ^ rk[216].v , st[9].v: k139 ^ rk[217].v , st[10].v: k1310 ^ rk[218].v , st[11].v: k1311 ^ rk[219].v , st[12].v: k1312 ^ rk[220].v , st[13].v: k1313 ^ rk[221].v , st[14].v: k1314 ^ rk[222].v , st[15].v: k1315 ^ rk[223].v }
    |> ret0(): _ -> 0
pub tor rnd14 {} -> i64
rnd14 = idv(v: 0): _
    |> idv(v: sbox[@as(usize, @intCast(st[0].v))].v): sb14_0
    |> idv(v: sbox[@as(usize, @intCast(st[1].v))].v): sb14_1
    |> idv(v: sbox[@as(usize, @intCast(st[2].v))].v): sb14_2
    |> idv(v: sbox[@as(usize, @intCast(st[3].v))].v): sb14_3
    |> idv(v: sbox[@as(usize, @intCast(st[4].v))].v): sb14_4
    |> idv(v: sbox[@as(usize, @intCast(st[5].v))].v): sb14_5
    |> idv(v: sbox[@as(usize, @intCast(st[6].v))].v): sb14_6
    |> idv(v: sbox[@as(usize, @intCast(st[7].v))].v): sb14_7
    |> idv(v: sbox[@as(usize, @intCast(st[8].v))].v): sb14_8
    |> idv(v: sbox[@as(usize, @intCast(st[9].v))].v): sb14_9
    |> idv(v: sbox[@as(usize, @intCast(st[10].v))].v): sb14_10
    |> idv(v: sbox[@as(usize, @intCast(st[11].v))].v): sb14_11
    |> idv(v: sbox[@as(usize, @intCast(st[12].v))].v): sb14_12
    |> idv(v: sbox[@as(usize, @intCast(st[13].v))].v): sb14_13
    |> idv(v: sbox[@as(usize, @intCast(st[14].v))].v): sb14_14
    |> idv(v: sbox[@as(usize, @intCast(st[15].v))].v): sb14_15
    |> std/grid:stored { st[0].v: sb14_0 , st[1].v: sb14_1 , st[2].v: sb14_2 , st[3].v: sb14_3 , st[4].v: sb14_4 , st[5].v: sb14_5 , st[6].v: sb14_6 , st[7].v: sb14_7 , st[8].v: sb14_8 , st[9].v: sb14_9 , st[10].v: sb14_10 , st[11].v: sb14_11 , st[12].v: sb14_12 , st[13].v: sb14_13 , st[14].v: sb14_14 , st[15].v: sb14_15 }
    |> sread(idx: 1): v14a
    |> sread(idx: 5): v14b
    |> sread(idx: 9): v14c
    |> sread(idx: 13): v14d
    |> sread(idx: 2): v14e
    |> sread(idx: 6): v14f
    |> sread(idx: 10): v14g
    |> sread(idx: 14): v14h
    |> sread(idx: 15): v14i
    |> sread(idx: 11): v14j
    |> sread(idx: 7): v14k
    |> sread(idx: 3): v14l
    |> std/grid:stored { st[1].v: v14b, st[5].v: v14c, st[9].v: v14d, st[13].v: v14a, st[2].v: v14g, st[6].v: v14h, st[10].v: v14e, st[14].v: v14f, st[15].v: v14j, st[11].v: v14k, st[7].v: v14l, st[3].v: v14i }
    |> sread(idx: 0): k140
    |> sread(idx: 1): k141
    |> sread(idx: 2): k142
    |> sread(idx: 3): k143
    |> sread(idx: 4): k144
    |> sread(idx: 5): k145
    |> sread(idx: 6): k146
    |> sread(idx: 7): k147
    |> sread(idx: 8): k148
    |> sread(idx: 9): k149
    |> sread(idx: 10): k1410
    |> sread(idx: 11): k1411
    |> sread(idx: 12): k1412
    |> sread(idx: 13): k1413
    |> sread(idx: 14): k1414
    |> sread(idx: 15): k1415
    |> std/grid:stored { st[0].v: k140 ^ rk[224].v , st[1].v: k141 ^ rk[225].v , st[2].v: k142 ^ rk[226].v , st[3].v: k143 ^ rk[227].v , st[4].v: k144 ^ rk[228].v , st[5].v: k145 ^ rk[229].v , st[6].v: k146 ^ rk[230].v , st[7].v: k147 ^ rk[231].v , st[8].v: k148 ^ rk[232].v , st[9].v: k149 ^ rk[233].v , st[10].v: k1410 ^ rk[234].v , st[11].v: k1411 ^ rk[235].v , st[12].v: k1412 ^ rk[236].v , st[13].v: k1413 ^ rk[237].v , st[14].v: k1414 ^ rk[238].v , st[15].v: k1415 ^ rk[239].v }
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
|> rnd11(): _
|> rnd12(): _
|> rnd13(): _
|> rnd14(): _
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
        |> aesenc(): _
    | done
|> hxout(): _
|> std/io:print(hxview)

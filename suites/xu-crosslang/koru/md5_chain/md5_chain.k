import std/io
import std/grid
import std/store

std/grid:new(m, size: 44) { b: 0[u8] }
std/grid:new(xw, size: 16) { v: 0[u32] }
std/grid:new(st, size: 4) { v: 0[u32] }
std/grid:new(hx, size: 32) { b: 0[u8] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: u32 } -> u32
idv -> v

pub tor idvu { v: u32 } -> u32
idvu -> v

pub tor sread { idx: i64 } -> u32
sread = idvu(v: st[@as(usize, @intCast(idx))].v): t -> t

pub tor swrite { idx: i64, val: u32 } -> i64
swrite = std/grid:stored { st[@as(usize, @intCast(idx))].v: val }
    |> ret0(): _ -> 0

pub tor rotl { v: u32, s: i64 } -> u32
rotl = idvu(v: ((v << @as(u5, @intCast(s))) | (v >> @as(u5, @intCast(32 - s))))): r -> r

// xsetup — xw[0..7] = LE u32 of m[4k..4k+3]; xw[8..15] fixed
pub tor xsetup {} -> i64
xsetup = idvu(v: @as(u32, @intCast(m[0].b)) +% @as(u32, @intCast(m[1].b)) *% 256 +% @as(u32, @intCast(m[2].b)) *% 65536 +% @as(u32, @intCast(m[3].b)) *% 16777216): x0
    |> std/grid:stored { xw[0].v: x0 }
    |> idvu(v: @as(u32, @intCast(m[4].b)) +% @as(u32, @intCast(m[5].b)) *% 256 +% @as(u32, @intCast(m[6].b)) *% 65536 +% @as(u32, @intCast(m[7].b)) *% 16777216): x1
    |> std/grid:stored { xw[1].v: x1 }
    |> idvu(v: @as(u32, @intCast(m[8].b)) +% @as(u32, @intCast(m[9].b)) *% 256 +% @as(u32, @intCast(m[10].b)) *% 65536 +% @as(u32, @intCast(m[11].b)) *% 16777216): x2
    |> std/grid:stored { xw[2].v: x2 }
    |> idvu(v: @as(u32, @intCast(m[12].b)) +% @as(u32, @intCast(m[13].b)) *% 256 +% @as(u32, @intCast(m[14].b)) *% 65536 +% @as(u32, @intCast(m[15].b)) *% 16777216): x3
    |> std/grid:stored { xw[3].v: x3 }
    |> idvu(v: @as(u32, @intCast(m[16].b)) +% @as(u32, @intCast(m[17].b)) *% 256 +% @as(u32, @intCast(m[18].b)) *% 65536 +% @as(u32, @intCast(m[19].b)) *% 16777216): x4
    |> std/grid:stored { xw[4].v: x4 }
    |> idvu(v: @as(u32, @intCast(m[20].b)) +% @as(u32, @intCast(m[21].b)) *% 256 +% @as(u32, @intCast(m[22].b)) *% 65536 +% @as(u32, @intCast(m[23].b)) *% 16777216): x5
    |> std/grid:stored { xw[5].v: x5 }
    |> idvu(v: @as(u32, @intCast(m[24].b)) +% @as(u32, @intCast(m[25].b)) *% 256 +% @as(u32, @intCast(m[26].b)) *% 65536 +% @as(u32, @intCast(m[27].b)) *% 16777216): x6
    |> std/grid:stored { xw[6].v: x6 }
    |> idvu(v: @as(u32, @intCast(m[28].b)) +% @as(u32, @intCast(m[29].b)) *% 256 +% @as(u32, @intCast(m[30].b)) *% 65536 +% @as(u32, @intCast(m[31].b)) *% 16777216): x7
    |> std/grid:stored { xw[7].v: x7 }
    |> std/grid:stored { xw[8].v: 128, xw[9].v: 0, xw[10].v: 0, xw[11].v: 0, xw[12].v: 0, xw[13].v: 0, xw[14].v: 256, xw[15].v: 0 }
    |> ret0(): _ -> 0

pub tor rnd0 {} -> i64
rnd0 = sread(idx: 0): tv0
    |> sread(idx: 1): bv0
    |> sread(idx: 2): cv0
    |> sread(idx: 3): dv0
    |> idvu(v: bv0 & cv0): f10
    |> idvu(v: ~bv0 & dv0): f20
    |> idvu(v: f10 | f20): fv0
    |> idvu(v: tv0 +% fv0 +% xw[0].v +% 3614090360): acc0
    |> rotl(v: acc0, s: 7): rl0
    |> idvu(v: rl0 +% bv0): nv0
    |> swrite(idx: 0, val: nv0): _
    |> sread(idx: 3): tv1
    |> sread(idx: 0): bv1
    |> sread(idx: 1): cv1
    |> sread(idx: 2): dv1
    |> idvu(v: bv1 & cv1): f11
    |> idvu(v: ~bv1 & dv1): f21
    |> idvu(v: f11 | f21): fv1
    |> idvu(v: tv1 +% fv1 +% xw[1].v +% 3905402710): acc1
    |> rotl(v: acc1, s: 12): rl1
    |> idvu(v: rl1 +% bv1): nv1
    |> swrite(idx: 3, val: nv1): _
    |> sread(idx: 2): tv2
    |> sread(idx: 3): bv2
    |> sread(idx: 0): cv2
    |> sread(idx: 1): dv2
    |> idvu(v: bv2 & cv2): f12
    |> idvu(v: ~bv2 & dv2): f22
    |> idvu(v: f12 | f22): fv2
    |> idvu(v: tv2 +% fv2 +% xw[2].v +% 606105819): acc2
    |> rotl(v: acc2, s: 17): rl2
    |> idvu(v: rl2 +% bv2): nv2
    |> swrite(idx: 2, val: nv2): _
    |> sread(idx: 1): tv3
    |> sread(idx: 2): bv3
    |> sread(idx: 3): cv3
    |> sread(idx: 0): dv3
    |> idvu(v: bv3 & cv3): f13
    |> idvu(v: ~bv3 & dv3): f23
    |> idvu(v: f13 | f23): fv3
    |> idvu(v: tv3 +% fv3 +% xw[3].v +% 3250441966): acc3
    |> rotl(v: acc3, s: 22): rl3
    |> idvu(v: rl3 +% bv3): nv3
    |> swrite(idx: 1, val: nv3): _
    |> sread(idx: 0): tv4
    |> sread(idx: 1): bv4
    |> sread(idx: 2): cv4
    |> sread(idx: 3): dv4
    |> idvu(v: bv4 & cv4): f14
    |> idvu(v: ~bv4 & dv4): f24
    |> idvu(v: f14 | f24): fv4
    |> idvu(v: tv4 +% fv4 +% xw[4].v +% 4118548399): acc4
    |> rotl(v: acc4, s: 7): rl4
    |> idvu(v: rl4 +% bv4): nv4
    |> swrite(idx: 0, val: nv4): _
    |> sread(idx: 3): tv5
    |> sread(idx: 0): bv5
    |> sread(idx: 1): cv5
    |> sread(idx: 2): dv5
    |> idvu(v: bv5 & cv5): f15
    |> idvu(v: ~bv5 & dv5): f25
    |> idvu(v: f15 | f25): fv5
    |> idvu(v: tv5 +% fv5 +% xw[5].v +% 1200080426): acc5
    |> rotl(v: acc5, s: 12): rl5
    |> idvu(v: rl5 +% bv5): nv5
    |> swrite(idx: 3, val: nv5): _
    |> sread(idx: 2): tv6
    |> sread(idx: 3): bv6
    |> sread(idx: 0): cv6
    |> sread(idx: 1): dv6
    |> idvu(v: bv6 & cv6): f16
    |> idvu(v: ~bv6 & dv6): f26
    |> idvu(v: f16 | f26): fv6
    |> idvu(v: tv6 +% fv6 +% xw[6].v +% 2821735955): acc6
    |> rotl(v: acc6, s: 17): rl6
    |> idvu(v: rl6 +% bv6): nv6
    |> swrite(idx: 2, val: nv6): _
    |> sread(idx: 1): tv7
    |> sread(idx: 2): bv7
    |> sread(idx: 3): cv7
    |> sread(idx: 0): dv7
    |> idvu(v: bv7 & cv7): f17
    |> idvu(v: ~bv7 & dv7): f27
    |> idvu(v: f17 | f27): fv7
    |> idvu(v: tv7 +% fv7 +% xw[7].v +% 4249261313): acc7
    |> rotl(v: acc7, s: 22): rl7
    |> idvu(v: rl7 +% bv7): nv7
    |> swrite(idx: 1, val: nv7): _
    |> sread(idx: 0): tv8
    |> sread(idx: 1): bv8
    |> sread(idx: 2): cv8
    |> sread(idx: 3): dv8
    |> idvu(v: bv8 & cv8): f18
    |> idvu(v: ~bv8 & dv8): f28
    |> idvu(v: f18 | f28): fv8
    |> idvu(v: tv8 +% fv8 +% xw[8].v +% 1770035416): acc8
    |> rotl(v: acc8, s: 7): rl8
    |> idvu(v: rl8 +% bv8): nv8
    |> swrite(idx: 0, val: nv8): _
    |> sread(idx: 3): tv9
    |> sread(idx: 0): bv9
    |> sread(idx: 1): cv9
    |> sread(idx: 2): dv9
    |> idvu(v: bv9 & cv9): f19
    |> idvu(v: ~bv9 & dv9): f29
    |> idvu(v: f19 | f29): fv9
    |> idvu(v: tv9 +% fv9 +% xw[9].v +% 2336552879): acc9
    |> rotl(v: acc9, s: 12): rl9
    |> idvu(v: rl9 +% bv9): nv9
    |> swrite(idx: 3, val: nv9): _
    |> sread(idx: 2): tv10
    |> sread(idx: 3): bv10
    |> sread(idx: 0): cv10
    |> sread(idx: 1): dv10
    |> idvu(v: bv10 & cv10): f110
    |> idvu(v: ~bv10 & dv10): f210
    |> idvu(v: f110 | f210): fv10
    |> idvu(v: tv10 +% fv10 +% xw[10].v +% 4294925233): acc10
    |> rotl(v: acc10, s: 17): rl10
    |> idvu(v: rl10 +% bv10): nv10
    |> swrite(idx: 2, val: nv10): _
    |> sread(idx: 1): tv11
    |> sread(idx: 2): bv11
    |> sread(idx: 3): cv11
    |> sread(idx: 0): dv11
    |> idvu(v: bv11 & cv11): f111
    |> idvu(v: ~bv11 & dv11): f211
    |> idvu(v: f111 | f211): fv11
    |> idvu(v: tv11 +% fv11 +% xw[11].v +% 2304563134): acc11
    |> rotl(v: acc11, s: 22): rl11
    |> idvu(v: rl11 +% bv11): nv11
    |> swrite(idx: 1, val: nv11): _
    |> sread(idx: 0): tv12
    |> sread(idx: 1): bv12
    |> sread(idx: 2): cv12
    |> sread(idx: 3): dv12
    |> idvu(v: bv12 & cv12): f112
    |> idvu(v: ~bv12 & dv12): f212
    |> idvu(v: f112 | f212): fv12
    |> idvu(v: tv12 +% fv12 +% xw[12].v +% 1804603682): acc12
    |> rotl(v: acc12, s: 7): rl12
    |> idvu(v: rl12 +% bv12): nv12
    |> swrite(idx: 0, val: nv12): _
    |> sread(idx: 3): tv13
    |> sread(idx: 0): bv13
    |> sread(idx: 1): cv13
    |> sread(idx: 2): dv13
    |> idvu(v: bv13 & cv13): f113
    |> idvu(v: ~bv13 & dv13): f213
    |> idvu(v: f113 | f213): fv13
    |> idvu(v: tv13 +% fv13 +% xw[13].v +% 4254626195): acc13
    |> rotl(v: acc13, s: 12): rl13
    |> idvu(v: rl13 +% bv13): nv13
    |> swrite(idx: 3, val: nv13): _
    |> sread(idx: 2): tv14
    |> sread(idx: 3): bv14
    |> sread(idx: 0): cv14
    |> sread(idx: 1): dv14
    |> idvu(v: bv14 & cv14): f114
    |> idvu(v: ~bv14 & dv14): f214
    |> idvu(v: f114 | f214): fv14
    |> idvu(v: tv14 +% fv14 +% xw[14].v +% 2792965006): acc14
    |> rotl(v: acc14, s: 17): rl14
    |> idvu(v: rl14 +% bv14): nv14
    |> swrite(idx: 2, val: nv14): _
    |> sread(idx: 1): tv15
    |> sread(idx: 2): bv15
    |> sread(idx: 3): cv15
    |> sread(idx: 0): dv15
    |> idvu(v: bv15 & cv15): f115
    |> idvu(v: ~bv15 & dv15): f215
    |> idvu(v: f115 | f215): fv15
    |> idvu(v: tv15 +% fv15 +% xw[15].v +% 1236535329): acc15
    |> rotl(v: acc15, s: 22): rl15
    |> idvu(v: rl15 +% bv15): nv15
    |> swrite(idx: 1, val: nv15): _
    |> ret0(): _ -> 0

pub tor rnd1 {} -> i64
rnd1 = sread(idx: 0): tv16
    |> sread(idx: 1): bv16
    |> sread(idx: 2): cv16
    |> sread(idx: 3): dv16
    |> idvu(v: bv16 & dv16): f116
    |> idvu(v: cv16 & ~dv16): f216
    |> idvu(v: f116 | f216): fv16
    |> idvu(v: tv16 +% fv16 +% xw[1].v +% 4129170786): acc16
    |> rotl(v: acc16, s: 5): rl16
    |> idvu(v: rl16 +% bv16): nv16
    |> swrite(idx: 0, val: nv16): _
    |> sread(idx: 3): tv17
    |> sread(idx: 0): bv17
    |> sread(idx: 1): cv17
    |> sread(idx: 2): dv17
    |> idvu(v: bv17 & dv17): f117
    |> idvu(v: cv17 & ~dv17): f217
    |> idvu(v: f117 | f217): fv17
    |> idvu(v: tv17 +% fv17 +% xw[6].v +% 3225465664): acc17
    |> rotl(v: acc17, s: 9): rl17
    |> idvu(v: rl17 +% bv17): nv17
    |> swrite(idx: 3, val: nv17): _
    |> sread(idx: 2): tv18
    |> sread(idx: 3): bv18
    |> sread(idx: 0): cv18
    |> sread(idx: 1): dv18
    |> idvu(v: bv18 & dv18): f118
    |> idvu(v: cv18 & ~dv18): f218
    |> idvu(v: f118 | f218): fv18
    |> idvu(v: tv18 +% fv18 +% xw[11].v +% 643717713): acc18
    |> rotl(v: acc18, s: 14): rl18
    |> idvu(v: rl18 +% bv18): nv18
    |> swrite(idx: 2, val: nv18): _
    |> sread(idx: 1): tv19
    |> sread(idx: 2): bv19
    |> sread(idx: 3): cv19
    |> sread(idx: 0): dv19
    |> idvu(v: bv19 & dv19): f119
    |> idvu(v: cv19 & ~dv19): f219
    |> idvu(v: f119 | f219): fv19
    |> idvu(v: tv19 +% fv19 +% xw[0].v +% 3921069994): acc19
    |> rotl(v: acc19, s: 20): rl19
    |> idvu(v: rl19 +% bv19): nv19
    |> swrite(idx: 1, val: nv19): _
    |> sread(idx: 0): tv20
    |> sread(idx: 1): bv20
    |> sread(idx: 2): cv20
    |> sread(idx: 3): dv20
    |> idvu(v: bv20 & dv20): f120
    |> idvu(v: cv20 & ~dv20): f220
    |> idvu(v: f120 | f220): fv20
    |> idvu(v: tv20 +% fv20 +% xw[5].v +% 3593408605): acc20
    |> rotl(v: acc20, s: 5): rl20
    |> idvu(v: rl20 +% bv20): nv20
    |> swrite(idx: 0, val: nv20): _
    |> sread(idx: 3): tv21
    |> sread(idx: 0): bv21
    |> sread(idx: 1): cv21
    |> sread(idx: 2): dv21
    |> idvu(v: bv21 & dv21): f121
    |> idvu(v: cv21 & ~dv21): f221
    |> idvu(v: f121 | f221): fv21
    |> idvu(v: tv21 +% fv21 +% xw[10].v +% 38016083): acc21
    |> rotl(v: acc21, s: 9): rl21
    |> idvu(v: rl21 +% bv21): nv21
    |> swrite(idx: 3, val: nv21): _
    |> sread(idx: 2): tv22
    |> sread(idx: 3): bv22
    |> sread(idx: 0): cv22
    |> sread(idx: 1): dv22
    |> idvu(v: bv22 & dv22): f122
    |> idvu(v: cv22 & ~dv22): f222
    |> idvu(v: f122 | f222): fv22
    |> idvu(v: tv22 +% fv22 +% xw[15].v +% 3634488961): acc22
    |> rotl(v: acc22, s: 14): rl22
    |> idvu(v: rl22 +% bv22): nv22
    |> swrite(idx: 2, val: nv22): _
    |> sread(idx: 1): tv23
    |> sread(idx: 2): bv23
    |> sread(idx: 3): cv23
    |> sread(idx: 0): dv23
    |> idvu(v: bv23 & dv23): f123
    |> idvu(v: cv23 & ~dv23): f223
    |> idvu(v: f123 | f223): fv23
    |> idvu(v: tv23 +% fv23 +% xw[4].v +% 3889429448): acc23
    |> rotl(v: acc23, s: 20): rl23
    |> idvu(v: rl23 +% bv23): nv23
    |> swrite(idx: 1, val: nv23): _
    |> sread(idx: 0): tv24
    |> sread(idx: 1): bv24
    |> sread(idx: 2): cv24
    |> sread(idx: 3): dv24
    |> idvu(v: bv24 & dv24): f124
    |> idvu(v: cv24 & ~dv24): f224
    |> idvu(v: f124 | f224): fv24
    |> idvu(v: tv24 +% fv24 +% xw[9].v +% 568446438): acc24
    |> rotl(v: acc24, s: 5): rl24
    |> idvu(v: rl24 +% bv24): nv24
    |> swrite(idx: 0, val: nv24): _
    |> sread(idx: 3): tv25
    |> sread(idx: 0): bv25
    |> sread(idx: 1): cv25
    |> sread(idx: 2): dv25
    |> idvu(v: bv25 & dv25): f125
    |> idvu(v: cv25 & ~dv25): f225
    |> idvu(v: f125 | f225): fv25
    |> idvu(v: tv25 +% fv25 +% xw[14].v +% 3275163606): acc25
    |> rotl(v: acc25, s: 9): rl25
    |> idvu(v: rl25 +% bv25): nv25
    |> swrite(idx: 3, val: nv25): _
    |> sread(idx: 2): tv26
    |> sread(idx: 3): bv26
    |> sread(idx: 0): cv26
    |> sread(idx: 1): dv26
    |> idvu(v: bv26 & dv26): f126
    |> idvu(v: cv26 & ~dv26): f226
    |> idvu(v: f126 | f226): fv26
    |> idvu(v: tv26 +% fv26 +% xw[3].v +% 4107603335): acc26
    |> rotl(v: acc26, s: 14): rl26
    |> idvu(v: rl26 +% bv26): nv26
    |> swrite(idx: 2, val: nv26): _
    |> sread(idx: 1): tv27
    |> sread(idx: 2): bv27
    |> sread(idx: 3): cv27
    |> sread(idx: 0): dv27
    |> idvu(v: bv27 & dv27): f127
    |> idvu(v: cv27 & ~dv27): f227
    |> idvu(v: f127 | f227): fv27
    |> idvu(v: tv27 +% fv27 +% xw[8].v +% 1163531501): acc27
    |> rotl(v: acc27, s: 20): rl27
    |> idvu(v: rl27 +% bv27): nv27
    |> swrite(idx: 1, val: nv27): _
    |> sread(idx: 0): tv28
    |> sread(idx: 1): bv28
    |> sread(idx: 2): cv28
    |> sread(idx: 3): dv28
    |> idvu(v: bv28 & dv28): f128
    |> idvu(v: cv28 & ~dv28): f228
    |> idvu(v: f128 | f228): fv28
    |> idvu(v: tv28 +% fv28 +% xw[13].v +% 2850285829): acc28
    |> rotl(v: acc28, s: 5): rl28
    |> idvu(v: rl28 +% bv28): nv28
    |> swrite(idx: 0, val: nv28): _
    |> sread(idx: 3): tv29
    |> sread(idx: 0): bv29
    |> sread(idx: 1): cv29
    |> sread(idx: 2): dv29
    |> idvu(v: bv29 & dv29): f129
    |> idvu(v: cv29 & ~dv29): f229
    |> idvu(v: f129 | f229): fv29
    |> idvu(v: tv29 +% fv29 +% xw[2].v +% 4243563512): acc29
    |> rotl(v: acc29, s: 9): rl29
    |> idvu(v: rl29 +% bv29): nv29
    |> swrite(idx: 3, val: nv29): _
    |> sread(idx: 2): tv30
    |> sread(idx: 3): bv30
    |> sread(idx: 0): cv30
    |> sread(idx: 1): dv30
    |> idvu(v: bv30 & dv30): f130
    |> idvu(v: cv30 & ~dv30): f230
    |> idvu(v: f130 | f230): fv30
    |> idvu(v: tv30 +% fv30 +% xw[7].v +% 1735328473): acc30
    |> rotl(v: acc30, s: 14): rl30
    |> idvu(v: rl30 +% bv30): nv30
    |> swrite(idx: 2, val: nv30): _
    |> sread(idx: 1): tv31
    |> sread(idx: 2): bv31
    |> sread(idx: 3): cv31
    |> sread(idx: 0): dv31
    |> idvu(v: bv31 & dv31): f131
    |> idvu(v: cv31 & ~dv31): f231
    |> idvu(v: f131 | f231): fv31
    |> idvu(v: tv31 +% fv31 +% xw[12].v +% 2368359562): acc31
    |> rotl(v: acc31, s: 20): rl31
    |> idvu(v: rl31 +% bv31): nv31
    |> swrite(idx: 1, val: nv31): _
    |> ret0(): _ -> 0

pub tor rnd2 {} -> i64
rnd2 = sread(idx: 0): tv32
    |> sread(idx: 1): bv32
    |> sread(idx: 2): cv32
    |> sread(idx: 3): dv32
    |> idvu(v: bv32 ^ cv32 ^ dv32): fv32
    |> idvu(v: tv32 +% fv32 +% xw[5].v +% 4294588738): acc32
    |> rotl(v: acc32, s: 4): rl32
    |> idvu(v: rl32 +% bv32): nv32
    |> swrite(idx: 0, val: nv32): _
    |> sread(idx: 3): tv33
    |> sread(idx: 0): bv33
    |> sread(idx: 1): cv33
    |> sread(idx: 2): dv33
    |> idvu(v: bv33 ^ cv33 ^ dv33): fv33
    |> idvu(v: tv33 +% fv33 +% xw[8].v +% 2272392833): acc33
    |> rotl(v: acc33, s: 11): rl33
    |> idvu(v: rl33 +% bv33): nv33
    |> swrite(idx: 3, val: nv33): _
    |> sread(idx: 2): tv34
    |> sread(idx: 3): bv34
    |> sread(idx: 0): cv34
    |> sread(idx: 1): dv34
    |> idvu(v: bv34 ^ cv34 ^ dv34): fv34
    |> idvu(v: tv34 +% fv34 +% xw[11].v +% 1839030562): acc34
    |> rotl(v: acc34, s: 16): rl34
    |> idvu(v: rl34 +% bv34): nv34
    |> swrite(idx: 2, val: nv34): _
    |> sread(idx: 1): tv35
    |> sread(idx: 2): bv35
    |> sread(idx: 3): cv35
    |> sread(idx: 0): dv35
    |> idvu(v: bv35 ^ cv35 ^ dv35): fv35
    |> idvu(v: tv35 +% fv35 +% xw[14].v +% 4259657740): acc35
    |> rotl(v: acc35, s: 23): rl35
    |> idvu(v: rl35 +% bv35): nv35
    |> swrite(idx: 1, val: nv35): _
    |> sread(idx: 0): tv36
    |> sread(idx: 1): bv36
    |> sread(idx: 2): cv36
    |> sread(idx: 3): dv36
    |> idvu(v: bv36 ^ cv36 ^ dv36): fv36
    |> idvu(v: tv36 +% fv36 +% xw[1].v +% 2763975236): acc36
    |> rotl(v: acc36, s: 4): rl36
    |> idvu(v: rl36 +% bv36): nv36
    |> swrite(idx: 0, val: nv36): _
    |> sread(idx: 3): tv37
    |> sread(idx: 0): bv37
    |> sread(idx: 1): cv37
    |> sread(idx: 2): dv37
    |> idvu(v: bv37 ^ cv37 ^ dv37): fv37
    |> idvu(v: tv37 +% fv37 +% xw[4].v +% 1272893353): acc37
    |> rotl(v: acc37, s: 11): rl37
    |> idvu(v: rl37 +% bv37): nv37
    |> swrite(idx: 3, val: nv37): _
    |> sread(idx: 2): tv38
    |> sread(idx: 3): bv38
    |> sread(idx: 0): cv38
    |> sread(idx: 1): dv38
    |> idvu(v: bv38 ^ cv38 ^ dv38): fv38
    |> idvu(v: tv38 +% fv38 +% xw[7].v +% 4139469664): acc38
    |> rotl(v: acc38, s: 16): rl38
    |> idvu(v: rl38 +% bv38): nv38
    |> swrite(idx: 2, val: nv38): _
    |> sread(idx: 1): tv39
    |> sread(idx: 2): bv39
    |> sread(idx: 3): cv39
    |> sread(idx: 0): dv39
    |> idvu(v: bv39 ^ cv39 ^ dv39): fv39
    |> idvu(v: tv39 +% fv39 +% xw[10].v +% 3200236656): acc39
    |> rotl(v: acc39, s: 23): rl39
    |> idvu(v: rl39 +% bv39): nv39
    |> swrite(idx: 1, val: nv39): _
    |> sread(idx: 0): tv40
    |> sread(idx: 1): bv40
    |> sread(idx: 2): cv40
    |> sread(idx: 3): dv40
    |> idvu(v: bv40 ^ cv40 ^ dv40): fv40
    |> idvu(v: tv40 +% fv40 +% xw[13].v +% 681279174): acc40
    |> rotl(v: acc40, s: 4): rl40
    |> idvu(v: rl40 +% bv40): nv40
    |> swrite(idx: 0, val: nv40): _
    |> sread(idx: 3): tv41
    |> sread(idx: 0): bv41
    |> sread(idx: 1): cv41
    |> sread(idx: 2): dv41
    |> idvu(v: bv41 ^ cv41 ^ dv41): fv41
    |> idvu(v: tv41 +% fv41 +% xw[0].v +% 3936430074): acc41
    |> rotl(v: acc41, s: 11): rl41
    |> idvu(v: rl41 +% bv41): nv41
    |> swrite(idx: 3, val: nv41): _
    |> sread(idx: 2): tv42
    |> sread(idx: 3): bv42
    |> sread(idx: 0): cv42
    |> sread(idx: 1): dv42
    |> idvu(v: bv42 ^ cv42 ^ dv42): fv42
    |> idvu(v: tv42 +% fv42 +% xw[3].v +% 3572445317): acc42
    |> rotl(v: acc42, s: 16): rl42
    |> idvu(v: rl42 +% bv42): nv42
    |> swrite(idx: 2, val: nv42): _
    |> sread(idx: 1): tv43
    |> sread(idx: 2): bv43
    |> sread(idx: 3): cv43
    |> sread(idx: 0): dv43
    |> idvu(v: bv43 ^ cv43 ^ dv43): fv43
    |> idvu(v: tv43 +% fv43 +% xw[6].v +% 76029189): acc43
    |> rotl(v: acc43, s: 23): rl43
    |> idvu(v: rl43 +% bv43): nv43
    |> swrite(idx: 1, val: nv43): _
    |> sread(idx: 0): tv44
    |> sread(idx: 1): bv44
    |> sread(idx: 2): cv44
    |> sread(idx: 3): dv44
    |> idvu(v: bv44 ^ cv44 ^ dv44): fv44
    |> idvu(v: tv44 +% fv44 +% xw[9].v +% 3654602809): acc44
    |> rotl(v: acc44, s: 4): rl44
    |> idvu(v: rl44 +% bv44): nv44
    |> swrite(idx: 0, val: nv44): _
    |> sread(idx: 3): tv45
    |> sread(idx: 0): bv45
    |> sread(idx: 1): cv45
    |> sread(idx: 2): dv45
    |> idvu(v: bv45 ^ cv45 ^ dv45): fv45
    |> idvu(v: tv45 +% fv45 +% xw[12].v +% 3873151461): acc45
    |> rotl(v: acc45, s: 11): rl45
    |> idvu(v: rl45 +% bv45): nv45
    |> swrite(idx: 3, val: nv45): _
    |> sread(idx: 2): tv46
    |> sread(idx: 3): bv46
    |> sread(idx: 0): cv46
    |> sread(idx: 1): dv46
    |> idvu(v: bv46 ^ cv46 ^ dv46): fv46
    |> idvu(v: tv46 +% fv46 +% xw[15].v +% 530742520): acc46
    |> rotl(v: acc46, s: 16): rl46
    |> idvu(v: rl46 +% bv46): nv46
    |> swrite(idx: 2, val: nv46): _
    |> sread(idx: 1): tv47
    |> sread(idx: 2): bv47
    |> sread(idx: 3): cv47
    |> sread(idx: 0): dv47
    |> idvu(v: bv47 ^ cv47 ^ dv47): fv47
    |> idvu(v: tv47 +% fv47 +% xw[2].v +% 3299628645): acc47
    |> rotl(v: acc47, s: 23): rl47
    |> idvu(v: rl47 +% bv47): nv47
    |> swrite(idx: 1, val: nv47): _
    |> ret0(): _ -> 0

pub tor rnd3 {} -> i64
rnd3 = sread(idx: 0): tv48
    |> sread(idx: 1): bv48
    |> sread(idx: 2): cv48
    |> sread(idx: 3): dv48
    |> idvu(v: cv48 ^ (bv48 | ~dv48)): fv48
    |> idvu(v: tv48 +% fv48 +% xw[0].v +% 4096336452): acc48
    |> rotl(v: acc48, s: 6): rl48
    |> idvu(v: rl48 +% bv48): nv48
    |> swrite(idx: 0, val: nv48): _
    |> sread(idx: 3): tv49
    |> sread(idx: 0): bv49
    |> sread(idx: 1): cv49
    |> sread(idx: 2): dv49
    |> idvu(v: cv49 ^ (bv49 | ~dv49)): fv49
    |> idvu(v: tv49 +% fv49 +% xw[7].v +% 1126891415): acc49
    |> rotl(v: acc49, s: 10): rl49
    |> idvu(v: rl49 +% bv49): nv49
    |> swrite(idx: 3, val: nv49): _
    |> sread(idx: 2): tv50
    |> sread(idx: 3): bv50
    |> sread(idx: 0): cv50
    |> sread(idx: 1): dv50
    |> idvu(v: cv50 ^ (bv50 | ~dv50)): fv50
    |> idvu(v: tv50 +% fv50 +% xw[14].v +% 2878612391): acc50
    |> rotl(v: acc50, s: 15): rl50
    |> idvu(v: rl50 +% bv50): nv50
    |> swrite(idx: 2, val: nv50): _
    |> sread(idx: 1): tv51
    |> sread(idx: 2): bv51
    |> sread(idx: 3): cv51
    |> sread(idx: 0): dv51
    |> idvu(v: cv51 ^ (bv51 | ~dv51)): fv51
    |> idvu(v: tv51 +% fv51 +% xw[5].v +% 4237533241): acc51
    |> rotl(v: acc51, s: 21): rl51
    |> idvu(v: rl51 +% bv51): nv51
    |> swrite(idx: 1, val: nv51): _
    |> sread(idx: 0): tv52
    |> sread(idx: 1): bv52
    |> sread(idx: 2): cv52
    |> sread(idx: 3): dv52
    |> idvu(v: cv52 ^ (bv52 | ~dv52)): fv52
    |> idvu(v: tv52 +% fv52 +% xw[12].v +% 1700485571): acc52
    |> rotl(v: acc52, s: 6): rl52
    |> idvu(v: rl52 +% bv52): nv52
    |> swrite(idx: 0, val: nv52): _
    |> sread(idx: 3): tv53
    |> sread(idx: 0): bv53
    |> sread(idx: 1): cv53
    |> sread(idx: 2): dv53
    |> idvu(v: cv53 ^ (bv53 | ~dv53)): fv53
    |> idvu(v: tv53 +% fv53 +% xw[3].v +% 2399980690): acc53
    |> rotl(v: acc53, s: 10): rl53
    |> idvu(v: rl53 +% bv53): nv53
    |> swrite(idx: 3, val: nv53): _
    |> sread(idx: 2): tv54
    |> sread(idx: 3): bv54
    |> sread(idx: 0): cv54
    |> sread(idx: 1): dv54
    |> idvu(v: cv54 ^ (bv54 | ~dv54)): fv54
    |> idvu(v: tv54 +% fv54 +% xw[10].v +% 4293915773): acc54
    |> rotl(v: acc54, s: 15): rl54
    |> idvu(v: rl54 +% bv54): nv54
    |> swrite(idx: 2, val: nv54): _
    |> sread(idx: 1): tv55
    |> sread(idx: 2): bv55
    |> sread(idx: 3): cv55
    |> sread(idx: 0): dv55
    |> idvu(v: cv55 ^ (bv55 | ~dv55)): fv55
    |> idvu(v: tv55 +% fv55 +% xw[1].v +% 2240044497): acc55
    |> rotl(v: acc55, s: 21): rl55
    |> idvu(v: rl55 +% bv55): nv55
    |> swrite(idx: 1, val: nv55): _
    |> sread(idx: 0): tv56
    |> sread(idx: 1): bv56
    |> sread(idx: 2): cv56
    |> sread(idx: 3): dv56
    |> idvu(v: cv56 ^ (bv56 | ~dv56)): fv56
    |> idvu(v: tv56 +% fv56 +% xw[8].v +% 1873313359): acc56
    |> rotl(v: acc56, s: 6): rl56
    |> idvu(v: rl56 +% bv56): nv56
    |> swrite(idx: 0, val: nv56): _
    |> sread(idx: 3): tv57
    |> sread(idx: 0): bv57
    |> sread(idx: 1): cv57
    |> sread(idx: 2): dv57
    |> idvu(v: cv57 ^ (bv57 | ~dv57)): fv57
    |> idvu(v: tv57 +% fv57 +% xw[15].v +% 4264355552): acc57
    |> rotl(v: acc57, s: 10): rl57
    |> idvu(v: rl57 +% bv57): nv57
    |> swrite(idx: 3, val: nv57): _
    |> sread(idx: 2): tv58
    |> sread(idx: 3): bv58
    |> sread(idx: 0): cv58
    |> sread(idx: 1): dv58
    |> idvu(v: cv58 ^ (bv58 | ~dv58)): fv58
    |> idvu(v: tv58 +% fv58 +% xw[6].v +% 2734768916): acc58
    |> rotl(v: acc58, s: 15): rl58
    |> idvu(v: rl58 +% bv58): nv58
    |> swrite(idx: 2, val: nv58): _
    |> sread(idx: 1): tv59
    |> sread(idx: 2): bv59
    |> sread(idx: 3): cv59
    |> sread(idx: 0): dv59
    |> idvu(v: cv59 ^ (bv59 | ~dv59)): fv59
    |> idvu(v: tv59 +% fv59 +% xw[13].v +% 1309151649): acc59
    |> rotl(v: acc59, s: 21): rl59
    |> idvu(v: rl59 +% bv59): nv59
    |> swrite(idx: 1, val: nv59): _
    |> sread(idx: 0): tv60
    |> sread(idx: 1): bv60
    |> sread(idx: 2): cv60
    |> sread(idx: 3): dv60
    |> idvu(v: cv60 ^ (bv60 | ~dv60)): fv60
    |> idvu(v: tv60 +% fv60 +% xw[4].v +% 4149444226): acc60
    |> rotl(v: acc60, s: 6): rl60
    |> idvu(v: rl60 +% bv60): nv60
    |> swrite(idx: 0, val: nv60): _
    |> sread(idx: 3): tv61
    |> sread(idx: 0): bv61
    |> sread(idx: 1): cv61
    |> sread(idx: 2): dv61
    |> idvu(v: cv61 ^ (bv61 | ~dv61)): fv61
    |> idvu(v: tv61 +% fv61 +% xw[11].v +% 3174756917): acc61
    |> rotl(v: acc61, s: 10): rl61
    |> idvu(v: rl61 +% bv61): nv61
    |> swrite(idx: 3, val: nv61): _
    |> sread(idx: 2): tv62
    |> sread(idx: 3): bv62
    |> sread(idx: 0): cv62
    |> sread(idx: 1): dv62
    |> idvu(v: cv62 ^ (bv62 | ~dv62)): fv62
    |> idvu(v: tv62 +% fv62 +% xw[2].v +% 718787259): acc62
    |> rotl(v: acc62, s: 15): rl62
    |> idvu(v: rl62 +% bv62): nv62
    |> swrite(idx: 2, val: nv62): _
    |> sread(idx: 1): tv63
    |> sread(idx: 2): bv63
    |> sread(idx: 3): cv63
    |> sread(idx: 0): dv63
    |> idvu(v: cv63 ^ (bv63 | ~dv63)): fv63
    |> idvu(v: tv63 +% fv63 +% xw[9].v +% 3951481745): acc63
    |> rotl(v: acc63, s: 21): rl63
    |> idvu(v: rl63 +% bv63): nv63
    |> swrite(idx: 1, val: nv63): _
    |> ret0(): _ -> 0


// stbyte — byte at bit-shift s of st[w]
pub tor stbyte { w: i64, s: i64 } -> u32
stbyte = idvu(v: (st[@as(usize, @intCast(w))].v >> @as(u5, @intCast(s))) & 255): t -> t

// hexd — nibble -> hex char code
pub tor hexd { d: u32 } -> i64
hexd = if(d < 10)
| then -> @as(i64, @intCast(d)) + 48
| else -> @as(i64, @intCast(d)) + 87

// hxb — one digest byte -> 2 hex chars at m[pos],m[pos+1]
pub tor hxb { w: i64, s: i64, pos: i64 } -> i64
hxb = stbyte(w, s): by
    |> idvu(v: (by >> @as(u5, 4)) & 15): hi
    |> idvu(v: by & 15): lo
    |> hexd(d: hi): hc
    |> hexd(d: lo): lc
    |> std/grid:stored { m[@as(usize, @intCast(pos))].b: @as(u8, @intCast(hc)), m[@as(usize, @intCast(pos + 1))].b: @as(u8, @intCast(lc)) }
    |> ret0(): _ -> 0

// hxw — state word w -> 8 hex chars at m[8w..8w+7]
pub tor hxw { w: i64 } -> i64
hxw = hxb(w, s: 0, pos: 8 * w): _
    |> hxb(w, s: 8, pos: 8 * w + 2): _
    |> hxb(w, s: 16, pos: 8 * w + 4): _
    |> hxb(w, s: 24, pos: 8 * w + 6): _
    |> ret0(): _ -> 0

// feed — encode all 4 state words to m[0..31]
pub tor feed {} -> i64
feed = hxw(w: 0): _
    |> hxw(w: 1): _
    |> hxw(w: 2): _
    |> hxw(w: 3): _
    |> ret0(): _ -> 0

// md5one — reset state, schedule, 4 round groups, hex-encode to m
pub tor md5one {} -> i64
md5one = std/grid:stored { st[0].v: 1732584193, st[1].v: 4023233417, st[2].v: 2562383102, st[3].v: 271733878 }
    |> xsetup(): _
    |> rnd0(): _
    |> rnd1(): _
    |> rnd2(): _
    |> rnd3(): _
    |> std/grid:stored { st[0].v: 1732584193 +% st[0].v, st[1].v: 4023233417 +% st[1].v, st[2].v: 2562383102 +% st[2].v, st[3].v: 271733878 +% st[3].v }
    |> feed(): _
    |> ret0(): _ -> 0

// hxview — string view over hx buffer for printing... use m directly
std/grid:slice(mview) { m.b }

// xsetup0 — 43-byte fox message: xw[0..9] full, xw[10] partial+0x80, xw[14]=344
pub tor xsetup0 {} -> i64
xsetup0 = idvu(v: @as(u32, @intCast(m[0].b)) +% @as(u32, @intCast(m[1].b)) *% 256 +% @as(u32, @intCast(m[2].b)) *% 65536 +% @as(u32, @intCast(m[3].b)) *% 16777216): x0
    |> std/grid:stored { xw[0].v: x0 }
    |> idvu(v: @as(u32, @intCast(m[4].b)) +% @as(u32, @intCast(m[5].b)) *% 256 +% @as(u32, @intCast(m[6].b)) *% 65536 +% @as(u32, @intCast(m[7].b)) *% 16777216): x1
    |> std/grid:stored { xw[1].v: x1 }
    |> idvu(v: @as(u32, @intCast(m[8].b)) +% @as(u32, @intCast(m[9].b)) *% 256 +% @as(u32, @intCast(m[10].b)) *% 65536 +% @as(u32, @intCast(m[11].b)) *% 16777216): x2
    |> std/grid:stored { xw[2].v: x2 }
    |> idvu(v: @as(u32, @intCast(m[12].b)) +% @as(u32, @intCast(m[13].b)) *% 256 +% @as(u32, @intCast(m[14].b)) *% 65536 +% @as(u32, @intCast(m[15].b)) *% 16777216): x3
    |> std/grid:stored { xw[3].v: x3 }
    |> idvu(v: @as(u32, @intCast(m[16].b)) +% @as(u32, @intCast(m[17].b)) *% 256 +% @as(u32, @intCast(m[18].b)) *% 65536 +% @as(u32, @intCast(m[19].b)) *% 16777216): x4
    |> std/grid:stored { xw[4].v: x4 }
    |> idvu(v: @as(u32, @intCast(m[20].b)) +% @as(u32, @intCast(m[21].b)) *% 256 +% @as(u32, @intCast(m[22].b)) *% 65536 +% @as(u32, @intCast(m[23].b)) *% 16777216): x5
    |> std/grid:stored { xw[5].v: x5 }
    |> idvu(v: @as(u32, @intCast(m[24].b)) +% @as(u32, @intCast(m[25].b)) *% 256 +% @as(u32, @intCast(m[26].b)) *% 65536 +% @as(u32, @intCast(m[27].b)) *% 16777216): x6
    |> std/grid:stored { xw[6].v: x6 }
    |> idvu(v: @as(u32, @intCast(m[28].b)) +% @as(u32, @intCast(m[29].b)) *% 256 +% @as(u32, @intCast(m[30].b)) *% 65536 +% @as(u32, @intCast(m[31].b)) *% 16777216): x7
    |> std/grid:stored { xw[7].v: x7 }
    |> idvu(v: @as(u32, @intCast(m[32].b)) +% @as(u32, @intCast(m[33].b)) *% 256 +% @as(u32, @intCast(m[34].b)) *% 65536 +% @as(u32, @intCast(m[35].b)) *% 16777216): x8
    |> std/grid:stored { xw[8].v: x8 }
    |> idvu(v: @as(u32, @intCast(m[36].b)) +% @as(u32, @intCast(m[37].b)) *% 256 +% @as(u32, @intCast(m[38].b)) *% 65536 +% @as(u32, @intCast(m[39].b)) *% 16777216): x9
    |> std/grid:stored { xw[9].v: x9 }
    // xw[10] = m[40] + m[41]*256 + m[42]*65536 + 128*16777216
    |> idvu(v: @as(u32, @intCast(m[40].b)) +% @as(u32, @intCast(m[41].b)) *% 256 +% @as(u32, @intCast(m[42].b)) *% 65536 +% 2147483648): x10
    |> std/grid:stored { xw[10].v: x10 }
    |> std/grid:stored { xw[11].v: 0, xw[12].v: 0, xw[13].v: 0, xw[14].v: 344, xw[15].v: 0 }
    |> ret0(): _ -> 0

std/grid:slice(hxview) { hx.b }

pub tor hcopy { i: i64 } -> i64
hcopy = if(i >= 32)
| then -> 0
| else
    |> std/grid:stored { hx[@as(usize, @intCast(i))].b: m[@as(usize, @intCast(i))].b }
    |> hcopy(i: i + 1): q -> q

// foxmsg — fill m[0..42] with the 43-char seed
std/grid:stored { m[0].b: 84, m[1].b: 104, m[2].b: 101, m[3].b: 32, m[4].b: 113, m[5].b: 117, m[6].b: 105, m[7].b: 99, m[8].b: 107 }
|> std/grid:stored { m[9].b: 32, m[10].b: 98, m[11].b: 114, m[12].b: 111, m[13].b: 119, m[14].b: 110, m[15].b: 32, m[16].b: 102, m[17].b: 111 }
|> std/grid:stored { m[18].b: 120, m[19].b: 32, m[20].b: 106, m[21].b: 117, m[22].b: 109, m[23].b: 112, m[24].b: 115, m[25].b: 32, m[26].b: 111 }
|> std/grid:stored { m[27].b: 118, m[28].b: 101, m[29].b: 114, m[30].b: 32, m[31].b: 116, m[32].b: 104, m[33].b: 101, m[34].b: 32, m[35].b: 108 }
|> std/grid:stored { m[36].b: 97, m[37].b: 122, m[38].b: 121, m[39].b: 32, m[40].b: 100, m[41].b: 111, m[42].b: 103 }
|> std/grid:stored { st[0].v: 1732584193, st[1].v: 4023233417, st[2].v: 2562383102, st[3].v: 271733878 }
|> xsetup0(): _
|> rnd0(): _
|> rnd1(): _
|> rnd2(): _
|> rnd3(): _
|> std/grid:stored { st[0].v: 1732584193 +% st[0].v, st[1].v: 4023233417 +% st[1].v, st[2].v: 2562383102 +% st[2].v, st[3].v: 271733878 +% st[3].v }
|> feed(): _
|> for(0..99999)
    ! each _
        |> md5one(): _
    | done
|> hcopy(i: 0): _
|> std/io:print(hxview)

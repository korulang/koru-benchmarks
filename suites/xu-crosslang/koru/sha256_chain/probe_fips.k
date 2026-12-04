// sha256 fips probe — "abc" single-block correctness gate for the
// sha256_chain port. w[0..63] and K[0..63] are LITERAL (schedule +
// padding precomputed in python — this gate isolates the 64-round
// compression only; schedule/padding/chain driver come after green).
// hh grid carries a..h (liveness barrier, hash_sha256 pattern);
// idvu binds u32 intermediates.

import std/io
import std/grid

std/grid:new(w, size: 64) { v: 0[u32] }
std/grid:new(kt, size: 64) { v: 0[u32] }
std/grid:new(hh, size: 8) { v: 0[u32] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idvu { v: u32 } -> u32
idvu -> v

// rnd — one compression round, self-loop t=0..63. Reads hh[0..7]=a..h,
// ktab[t], w[t]; binds all new values before the 8 stores so reads see
// old state. rotr(x,n) = (x>>n)+(x<<(32-n)) — disjoint halves, +% = |.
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

std/grid:stored { w[0].v: 0x61626380, w[1].v: 0x00000000, w[2].v: 0x00000000, w[3].v: 0x00000000, w[4].v: 0x00000000, w[5].v: 0x00000000, w[6].v: 0x00000000, w[7].v: 0x00000000 }
    |> std/grid:stored { w[8].v: 0x00000000, w[9].v: 0x00000000, w[10].v: 0x00000000, w[11].v: 0x00000000, w[12].v: 0x00000000, w[13].v: 0x00000000, w[14].v: 0x00000000, w[15].v: 0x00000018 }
    |> std/grid:stored { w[16].v: 0x61626380, w[17].v: 0x000f0000, w[18].v: 0x7da86405, w[19].v: 0x600003c6, w[20].v: 0x3e9d7b78, w[21].v: 0x0183fc00, w[22].v: 0x12dcbfdb, w[23].v: 0xe2e2c38e }
    |> std/grid:stored { w[24].v: 0xc8215c1a, w[25].v: 0xb73679a2, w[26].v: 0xe5bc3909, w[27].v: 0x32663c5b, w[28].v: 0x9d209d67, w[29].v: 0xec8726cb, w[30].v: 0x702138a4, w[31].v: 0xd3b7973b }
    |> std/grid:stored { w[32].v: 0x93f5997f, w[33].v: 0x3b68ba73, w[34].v: 0xaff4ffc1, w[35].v: 0xf10a5c62, w[36].v: 0x0a8b3996, w[37].v: 0x72af830a, w[38].v: 0x9409e33e, w[39].v: 0x24641522 }
    |> std/grid:stored { w[40].v: 0x9f47bf94, w[41].v: 0xf0a64f5a, w[42].v: 0x3e246a79, w[43].v: 0x27333ba3, w[44].v: 0x0c4763f2, w[45].v: 0x840abf27, w[46].v: 0x7a290d5d, w[47].v: 0x065c43da }
    |> std/grid:stored { w[48].v: 0xfb3e89cb, w[49].v: 0xcc7617db, w[50].v: 0xb9e66c34, w[51].v: 0xa9993667, w[52].v: 0x84badedd, w[53].v: 0xc21462bc, w[54].v: 0x1487472c, w[55].v: 0xb20f7a99 }
    |> std/grid:stored { w[56].v: 0xef57b9cd, w[57].v: 0xebe6b238, w[58].v: 0x9fe3095e, w[59].v: 0x78bc8d4b, w[60].v: 0xa43fcf15, w[61].v: 0x668b2ff8, w[62].v: 0xeeaba2cc, w[63].v: 0x12b1edeb }
    |> std/grid:stored { kt[0].v: 0x428a2f98, kt[1].v: 0x71374491, kt[2].v: 0xb5c0fbcf, kt[3].v: 0xe9b5dba5, kt[4].v: 0x3956c25b, kt[5].v: 0x59f111f1, kt[6].v: 0x923f82a4, kt[7].v: 0xab1c5ed5 }
    |> std/grid:stored { kt[8].v: 0xd807aa98, kt[9].v: 0x12835b01, kt[10].v: 0x243185be, kt[11].v: 0x550c7dc3, kt[12].v: 0x72be5d74, kt[13].v: 0x80deb1fe, kt[14].v: 0x9bdc06a7, kt[15].v: 0xc19bf174 }
    |> std/grid:stored { kt[16].v: 0xe49b69c1, kt[17].v: 0xefbe4786, kt[18].v: 0x0fc19dc6, kt[19].v: 0x240ca1cc, kt[20].v: 0x2de92c6f, kt[21].v: 0x4a7484aa, kt[22].v: 0x5cb0a9dc, kt[23].v: 0x76f988da }
    |> std/grid:stored { kt[24].v: 0x983e5152, kt[25].v: 0xa831c66d, kt[26].v: 0xb00327c8, kt[27].v: 0xbf597fc7, kt[28].v: 0xc6e00bf3, kt[29].v: 0xd5a79147, kt[30].v: 0x06ca6351, kt[31].v: 0x14292967 }
    |> std/grid:stored { kt[32].v: 0x27b70a85, kt[33].v: 0x2e1b2138, kt[34].v: 0x4d2c6dfc, kt[35].v: 0x53380d13, kt[36].v: 0x650a7354, kt[37].v: 0x766a0abb, kt[38].v: 0x81c2c92e, kt[39].v: 0x92722c85 }
    |> std/grid:stored { kt[40].v: 0xa2bfe8a1, kt[41].v: 0xa81a664b, kt[42].v: 0xc24b8b70, kt[43].v: 0xc76c51a3, kt[44].v: 0xd192e819, kt[45].v: 0xd6990624, kt[46].v: 0xf40e3585, kt[47].v: 0x106aa070 }
    |> std/grid:stored { kt[48].v: 0x19a4c116, kt[49].v: 0x1e376c08, kt[50].v: 0x2748774c, kt[51].v: 0x34b0bcb5, kt[52].v: 0x391c0cb3, kt[53].v: 0x4ed8aa4a, kt[54].v: 0x5b9cca4f, kt[55].v: 0x682e6ff3 }
    |> std/grid:stored { kt[56].v: 0x748f82ee, kt[57].v: 0x78a5636f, kt[58].v: 0x84c87814, kt[59].v: 0x8cc70208, kt[60].v: 0x90befffa, kt[61].v: 0xa4506ceb, kt[62].v: 0xbef9a3f7, kt[63].v: 0xc67178f2 }
    |> std/grid:stored { hh[0].v: 0x6a09e667, hh[1].v: 0xbb67ae85, hh[2].v: 0x3c6ef372, hh[3].v: 0xa54ff53a, hh[4].v: 0x510e527f, hh[5].v: 0x9b05688c, hh[6].v: 0x1f83d9ab, hh[7].v: 0x5be0cd19 }
    |> rnd(t: 0): _
    |> std/grid:stored { hh[0].v: hh[0].v +% 0x6a09e667 }
    |> std/grid:stored { hh[1].v: hh[1].v +% 0xbb67ae85 }
    |> std/grid:stored { hh[2].v: hh[2].v +% 0x3c6ef372 }
    |> std/grid:stored { hh[3].v: hh[3].v +% 0xa54ff53a }
    |> std/grid:stored { hh[4].v: hh[4].v +% 0x510e527f }
    |> std/grid:stored { hh[5].v: hh[5].v +% 0x9b05688c }
    |> std/grid:stored { hh[6].v: hh[6].v +% 0x1f83d9ab }
    |> std/grid:stored { hh[7].v: hh[7].v +% 0x5be0cd19 }
    |> idvu(v: hh[0].v): h0
    |> idvu(v: hh[1].v): h1
    |> idvu(v: hh[2].v): h2
    |> idvu(v: hh[3].v): h3
    |> idvu(v: hh[4].v): h4
    |> idvu(v: hh[5].v): h5
    |> idvu(v: hh[6].v): h6
    |> idvu(v: hh[7].v): h7
    |> std/io:print.ln("{{ h0:d }} {{ h1:d }} {{ h2:d }} {{ h3:d }}")
    |> std/io:print.ln("{{ h4:d }} {{ h5:d }} {{ h6:d }} {{ h7:d }}")

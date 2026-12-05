import std/io
import std/grid

std/grid:new(CX, size: 16) { v: 0.0[f64] }
std/grid:new(CY, size: 16) { v: 0.0[f64] }
std/grid:new(CZ, size: 16) { v: 0.0[f64] }
std/grid:new(CR, size: 16) { v: 0.0[f64] }
std/grid:new(SR, size: 16) { v: 0.0[f64] }
std/grid:new(SG, size: 16) { v: 0.0[f64] }
std/grid:new(SB, size: 16) { v: 0.0[f64] }
std/grid:new(RF, size: 16) { v: 0.0[f64] }
std/grid:new(RT, size: 24) { v: 0.0[f64] }
std/grid:new(II, size: 8) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// RT: 0=u 1=v 2=ox 3=oy 4=oz 5=dx 6=dy 7=dz 8=att 9=pr 10=pg 11=pb
//     12=best_t 13=best_i 14=depth 15=px 16=py 17=hit_count(f64) 18=tmp 19=tmp2
//     20=nx 21=ny 22=nz 23=spec
// II: 0=rng 1=hit_count(i64) 2=total_out(i64 scaled) 3=j 4=px 5=py

// ---- sphere setup: sphere 0 literal + LCG fill 1..15 ----
std/grid:stored { CX[0].v: 0.0, CY[0].v: -1001.5, CZ[0].v: -6.0, CR[0].v: 1000.0 }
std/grid:stored { SR[0].v: 0.45, SG[0].v: 0.48, SB[0].v: 0.52, RF[0].v: 0.25, II[0].v: 44556677 }

pub tor idv { v: i64 } -> i64
idv -> v

pub tor idf { v: f64 } -> f64
idf -> v

pub tor lcg { d: i64 } -> i64
lcg = idv(v: (II[0].v * 1103515245 + 12345) & 2147483647): r
    |> std/grid:stored { II[0].v: r }
    |> ret0(): _ -> 0

// rndf{mod,div}: returns f64(rng%mod)/div after advancing rng
pub tor rndf { mod: i64, div: f64 } -> f64
rndf = lcg(d: 0): _
    |> idv(v: @rem(II[0].v, mod)): r
    |> idf(v: @as(f64, @floatFromInt(r)) / div): f -> f

pub tor sfill { i: i64 } -> i64
sfill = if(i >= 16)
| then -> 0
| else
    |> idv(v: @divTrunc(i - 1, 5)): row
    |> idv(v: @rem(i - 1, 5)): col
    |> lcg(d: 0): _
    |> idf(v: -3.2 + @as(f64, @floatFromInt(col)) * 1.6 + @as(f64, @floatFromInt(@rem(II[0].v, 41) - 20)) / 128.0): cxv
    |> std/grid:stored { CX[@as(usize, @intCast(i))].v: cxv }
    |> lcg(d: 0): _
    |> idf(v: -0.7 + @as(f64, @floatFromInt(row)) * 1.1 + @as(f64, @floatFromInt(@rem(II[0].v, 33) - 16)) / 128.0): cyv
    |> std/grid:stored { CY[@as(usize, @intCast(i))].v: cyv }
    |> lcg(d: 0): _
    |> idf(v: -4.2 - @as(f64, @floatFromInt(row)) * 1.8 - @as(f64, @floatFromInt(@rem(II[0].v, 33))) / 64.0): czv
    |> std/grid:stored { CZ[@as(usize, @intCast(i))].v: czv }
    |> lcg(d: 0): _
    |> idf(v: 0.45 + @as(f64, @floatFromInt(@rem(II[0].v, 17))) / 64.0): crv
    |> std/grid:stored { CR[@as(usize, @intCast(i))].v: crv }
    |> lcg(d: 0): _
    |> idf(v: 0.25 + @as(f64, @floatFromInt(@rem(II[0].v, 48))) / 64.0): srv
    |> std/grid:stored { SR[@as(usize, @intCast(i))].v: srv }
    |> lcg(d: 0): _
    |> idf(v: 0.25 + @as(f64, @floatFromInt(@rem(II[0].v, 48))) / 64.0): sgv
    |> std/grid:stored { SG[@as(usize, @intCast(i))].v: sgv }
    |> lcg(d: 0): _
    |> idf(v: 0.25 + @as(f64, @floatFromInt(@rem(II[0].v, 48))) / 64.0): sbv
    |> std/grid:stored { SB[@as(usize, @intCast(i))].v: sbv }
    |> idf(v: 0.2 + @as(f64, @floatFromInt(@rem(i, 4))) * 0.15): rfv
    |> std/grid:stored { RF[@as(usize, @intCast(i))].v: rfv }
    |> sfill(i: i + 1): r -> r

// ---- per-pixel init: RT[0]=u RT[1]=v ray state ----
pub tor pinit { px: i64, py: i64 } -> i64
pinit = idf(v: (@as(f64, @floatFromInt(px)) + 0.5) / 320.0 - 0.5) : t1
    |> idf(v: t1 * 2.0): u
    |> idf(v: 0.5 - (@as(f64, @floatFromInt(py)) + 0.5) / 240.0): t2
    |> idf(v: t2 * 1.5): v
    |> idf(v: @sqrt(u * u + v * v + 1.0)): sl
    |> idf(v: 1.0 / sl): il
    |> std/grid:stored { RT[0].v: u, RT[1].v: v, RT[2].v: 0.0, RT[3].v: 0.2, RT[4].v: 0.0 }
    |> std/grid:stored { RT[5].v: u * il, RT[6].v: v * il, RT[7].v: 0.0 - il }
    |> std/grid:stored { RT[8].v: 1.0, RT[9].v: 0.0, RT[10].v: 0.0, RT[11].v: 0.0 }
    |> ret0(): _ -> 0

// ---- sphere intersect: i in param; updates RT[12]=best_t RT[13]=best_i ----
pub tor isect { i: i64 } -> i64
isect = idf(v: RT[2].v - CX[@as(usize, @intCast(i))].v): ocx
    |> idf(v: RT[3].v - CY[@as(usize, @intCast(i))].v): ocy
    |> idf(v: RT[4].v - CZ[@as(usize, @intCast(i))].v): ocz
    |> idf(v: ocx * RT[5].v + ocy * RT[6].v + ocz * RT[7].v): b
    |> idf(v: ocx * ocx + ocy * ocy + ocz * ocz - CR[@as(usize, @intCast(i))].v * CR[@as(usize, @intCast(i))].v): c
    |> idf(v: b * b - c): disc
    |> ifi1(i, disc, b): _
    |> ret0(): _ -> 0

pub tor ifi1 { i: i64, disc: f64, b: f64 } -> i64
ifi1 = if(disc > 0.0)
| then
    |> idf(v: @sqrt(disc)): sd
    |> idf(v: 0.0 - b - sd): t
    |> ifi2(i, t): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifi2 { i: i64, t: f64 } -> i64
ifi2 = if(t > 0.0005)
| then
    |> ifi3(i, t): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifi3 { i: i64, t: f64 } -> i64
ifi3 = if(t < RT[12].v)
| then
    |> std/grid:stored { RT[12].v: t, RT[13].v: @as(f64, @floatFromInt(i)) }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor iall { i: i64 } -> i64
iall = if(i >= 16)
| then -> 0
| else
    |> isect(i): _
    |> iall(i: i + 1): r -> r

// ---- shadow ray: j loop, II[6]=in_shadow ----
pub tor shad { j: i64 } -> i64
shad = if(II[6].v != 0)
| then -> 0
| else
    |> ifsh2(j): r -> r

pub tor ifsh2 { j: i64 } -> i64
ifsh2 = if(j >= 16)
| then -> 0
| else
    |> idf(v: RT[17].v - CX[@as(usize, @intCast(j))].v): ocx
    |> idf(v: RT[18].v - CY[@as(usize, @intCast(j))].v): ocy
    |> idf(v: RT[19].v - CZ[@as(usize, @intCast(j))].v): ocz
    |> idf(v: ocx * 0.5773502691896258 + ocy * 0.5773502691896258 + ocz * 0.5773502691896258): b
    |> idf(v: ocx * ocx + ocy * ocy + ocz * ocz - CR[@as(usize, @intCast(j))].v * CR[@as(usize, @intCast(j))].v): c
    |> idf(v: b * b - c): disc
    |> ifs1(j, disc, b): _
    |> shad(j: j + 1): r -> r

pub tor ifs1 { j: i64, disc: f64, b: f64 } -> i64
ifs1 = if(disc > 0.0)
| then
    |> idf(v: @sqrt(disc)): sd
    |> idf(v: 0.0 - b - sd): t
    |> ifs2(j, t): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifs2 { j: i64, t: f64 } -> i64
ifs2 = if(t > 0.0005)
| then
    |> std/grid:stored { II[6].v: 1 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- one bounce: RT[12]=best_t RT[13]=best_i set by iall ----
pub tor bounce { d: i64 } -> i64
bounce = if(RT[13].v < 0.0)
| then
    // sky: pr+=att*(0.2+0.4*sky) etc, total_lum += pr+pg+pb, pixel done
    |> idf(v: 0.5 * (RT[6].v + 1.0)): sky
    |> idf(v: RT[8].v * (0.2 + 0.4 * sky)): ar
    |> idf(v: RT[9].v + ar): nr
    |> idf(v: RT[8].v * (0.3 + 0.4 * sky)): ag
    |> idf(v: RT[10].v + ag): ng
    |> idf(v: RT[8].v * (0.5 + 0.4 * sky)): ab
    |> idf(v: RT[11].v + ab): nb
    |> std/grid:stored { RT[9].v: nr, RT[10].v: ng, RT[11].v: nb }
    |> idf(v: RT[15].v + nr + ng + nb): tl
    |> std/grid:stored { RT[15].v: tl }
    |> ret0(): _ -> 0
| else
    |> hitp(d): _
    |> ret0(): _ -> 0

pub tor hitp { d: i64 } -> i64
hitp = idv(v: II[1].v + 1): hc
    |> std/grid:stored { II[1].v: hc }
    |> idf(v: RT[2].v + RT[5].v * RT[12].v): hx
    |> idf(v: RT[3].v + RT[6].v * RT[12].v): hy
    |> idf(v: RT[4].v + RT[7].v * RT[12].v): hz
    |> idf(v: 1.0 / CR[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v): ir
    |> idf(v: (hx - CX[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v) * ir): nx
    |> idf(v: (hy - CY[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v) * ir): ny
    |> idf(v: (hz - CZ[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v) * ir): nz
    |> std/grid:stored { RT[20].v: nx, RT[21].v: ny, RT[22].v: nz }
    |> std/grid:stored { RT[17].v: hx + nx * 0.002, RT[18].v: hy + ny * 0.002, RT[19].v: hz + nz * 0.002 }
    |> std/grid:stored { II[6].v: 0 }
    |> shad(j: 0): _
    |> difsp(d): _
    |> ret0(): _ -> 0

// difsp: compute diff->RT[14], spec->RT[23], then shadeacc
pub tor difsp { d: i64 } -> i64
difsp = if(II[6].v == 0)
| then
    |> idf(v: RT[20].v * 0.5773502691896258 + RT[21].v * 0.5773502691896258 + RT[22].v * 0.5773502691896258): ndotl
    |> idfd(ndotl, d): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { RT[14].v: 0.0, RT[23].v: 0.0 }
    |> shadeacc(d): _
    |> ret0(): _ -> 0

pub tor idfd { ndotl: f64, d: i64 } -> i64
idfd = if(ndotl > 0.0)
| then
    |> idf(v: 0.5773502691896258 - RT[5].v): hx2
    |> idf(v: 0.5773502691896258 - RT[6].v): hy2
    |> idf(v: 0.5773502691896258 - RT[7].v): hz2
    |> idf(v: @sqrt(hx2 * hx2 + hy2 * hy2 + hz2 * hz2)): hl
    |> idf(v: 1.0 / hl): hi
    |> idf(v: (RT[20].v * hx2 + RT[21].v * hy2 + RT[22].v * hz2) * hi): ndoth
    |> idfsp(ndoth, ndotl, d): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { RT[14].v: 0.0, RT[23].v: 0.0 }
    |> shadeacc(d): _
    |> ret0(): _ -> 0

pub tor idfsp { ndoth: f64, ndotl: f64, d: i64 } -> i64
idfsp = if(ndoth > 0.0)
| then
    |> idf(v: ndoth * ndoth): s2
    |> idf(v: s2 * s2): s4
    |> idf(v: s4 * s4 * 0.5): sp
    |> std/grid:stored { RT[14].v: ndotl, RT[23].v: sp }
    |> shadeacc(d): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { RT[14].v: ndotl, RT[23].v: 0.0 }
    |> shadeacc(d): _
    |> ret0(): _ -> 0

// shadeacc: pr/pg/pb += att*(1-kr)*(s*shade+spec); att*=kr; reflect or stop
pub tor shadeacc { d: i64 } -> i64
shadeacc = idf(v: 0.1 + 0.75 * RT[14].v): shade
    |> idf(v: RF[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v): kr
    |> idf(v: 1.0 - kr): ikr
    |> idf(v: RT[8].v * ikr): att2
    |> idf(v: SR[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v * shade + RT[23].v): sr2
    |> idf(v: att2 * sr2): pr2
    |> idf(v: RT[9].v + pr2): nr
    |> idf(v: SG[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v * shade + RT[23].v): sg2
    |> idf(v: att2 * sg2): pg2
    |> idf(v: RT[10].v + pg2): ng
    |> idf(v: SB[@as(usize, @intCast(@as(i64, @intFromFloat(RT[13].v))))].v * shade + RT[23].v): sb2
    |> idf(v: att2 * sb2): pb2
    |> idf(v: RT[11].v + pb2): nb
    |> idf(v: RT[8].v * kr): na
    |> std/grid:stored { RT[9].v: nr, RT[10].v: ng, RT[11].v: nb, RT[8].v: na }
    |> ifa1(att: na, d): _
    |> ret0(): _ -> 0

pub tor ifa1 { att: f64, d: i64 } -> i64
ifa1 = if(att < 0.02)
| then
    // done with pixel: total_lum += pr+pg+pb
    |> idf(v: RT[15].v + RT[9].v + RT[10].v + RT[11].v): tl
    |> std/grid:stored { RT[15].v: tl }
    |> ret0(): _ -> 0
| else
    // reflect d about n, origin = shadow origin, recurse
    |> idf(v: RT[5].v * RT[20].v + RT[6].v * RT[21].v + RT[7].v * RT[22].v): dpn
    |> idf(v: 2.0 * dpn): d2
    |> idf(v: RT[5].v - d2 * RT[20].v): ndx
    |> idf(v: RT[6].v - d2 * RT[21].v): ndy
    |> idf(v: RT[7].v - d2 * RT[22].v): ndz
    |> std/grid:stored { RT[2].v: RT[17].v, RT[3].v: RT[18].v, RT[4].v: RT[19].v }
    |> std/grid:stored { RT[5].v: ndx, RT[6].v: ndy, RT[7].v: ndz }
    |> dloop(d: d + 1): _
    |> ret0(): _ -> 0

// dloop{d}: depth guard then intersect+ bounce — d passed via RT? use param chain
pub tor dloop { d: i64 } -> i64
dloop = if(d >= 3)
| then
    |> idf(v: RT[15].v + RT[9].v + RT[10].v + RT[11].v): tl
    |> std/grid:stored { RT[15].v: tl }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { RT[12].v: 1.0e18, RT[13].v: -1.0 }
    |> iall(i: 0): _
    |> bounce(d): _
    |> ret0(): _ -> 0

// pixel driver: px loop inside py row
pub tor pix { px: i64, py: i64 } -> i64
pix = if(px >= 320)
| then -> 0
| else
    |> pinit(px, py): _
    |> dloop(d: 0): _
    |> pix(px: px + 1, py): r -> r

pub tor pyrow { py: i64 } -> i64
pyrow = if(py >= 240)
| then -> 0
| else
    |> pix(px: 0, py): _
    |> pyrow(py: py + 1): r -> r

// main
sfill(i: 1): _
|> pyrow(py: 0): _
|> std/io:print.ln("{{ II[1].v:d }}")
|> std/io:print.ln("{{ @floor(RT[15].v * 10.0 + 0.5):f }}")

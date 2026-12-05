import std/io
import std/grid

std/grid:new(IMG, size: 262144) { v: 0[i64] }
std/grid:new(BLU, size: 262144) { v: 0[i64] }
std/grid:new(EDG, size: 262144) { v: 0[i64] }
std/grid:new(ST, size: 12) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=rng 1=y 2=x 3=p 4=edge_cnt 5=v 6=tmp 7=tmp2 8=chk 9=tmp3 10=tmp4 11=tmp5
// ---- image gen ----
pub tor geny { y: i64 } -> i64
geny = if(y >= 512)
| then -> 0
| else
    |> std/grid:stored { ST[1].v: y, ST[2].v: 0 }
    |> genx(y): _
    |> geny(y: y + 1): r -> r

pub tor genx { y: i64 } -> i64
genx = if(ST[2].v >= 512)
| then -> 0
| else
    |> idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): nr
    |> std/grid:stored { ST[0].v: nr }
    // v0 = ((x*3+y*5)>>3)&255
    |> idv(v: ((ST[2].v * 3 + y * 5) >> 3) & 255): v0
    // circle test: dx=x-256 dy=y-256 d2=dx*dx+dy*dy
    |> idv(v: ST[2].v - 256): dx
    |> idv(v: y - 256): dy
    |> idv(v: dx * dx + dy * dy): d2
    // rect test flags -> ST[9]=inrect ST[10]=inpattern
    |> ifgr(dx, dy, y, v0, d2): _
    |> ret0(): _ -> 0

pub tor ifgr { dx: i64, dy: i64, y: i64, v0: i64, d2: i64 } -> i64
ifgr = if(d2 < 16384)
| then
    |> std/grid:stored { ST[5].v: (v0 + 110) & 255 }
    |> ifgp(y, v0): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[5].v: v0 }
    |> ifgp(y, v0): _
    |> ret0(): _ -> 0

pub tor ifgp { y: i64, v0: i64 } -> i64
ifgp = idv(v: ST[2].v): x
    // inrect = (x>=80 && x<200 && y>=80 && y<220) — compute via bounds
    |> idv(v: x - 80): rx
    |> ifgp1(rx, y, x): _
    |> ret0(): _ -> 0

pub tor ifgp1 { rx: i64, y: i64, x: i64 } -> i64
ifgp1 = if(rx < 0)
| then
    |> std/grid:stored { ST[9].v: 0 }
    |> ifgp2(y, x): _
    |> ret0(): _ -> 0
| else
    |> ifgp1b(rx, y, x): _
    |> ret0(): _ -> 0

pub tor ifgp1b { rx: i64, y: i64, x: i64 } -> i64
ifgp1b = if(rx >= 120)
| then
    |> std/grid:stored { ST[9].v: 0 }
    |> ifgp2(y, x): _
    |> ret0(): _ -> 0
| else
    |> ifgp1c(y, x): _
    |> ret0(): _ -> 0

pub tor ifgp1c { y: i64, x: i64 } -> i64
ifgp1c = idv(v: y - 80): ry
    |> ifgp1d(ry, x): _
    |> ret0(): _ -> 0

pub tor ifgp1d { ry: i64, x: i64 } -> i64
ifgp1d = if(ry < 0)
| then
    |> std/grid:stored { ST[9].v: 0 }
    |> ifgp2(y: ST[1].v, x): _
    |> ret0(): _ -> 0
| else
    |> ifgp1e(ry, x): _
    |> ret0(): _ -> 0

pub tor ifgp1e { ry: i64, x: i64 } -> i64
ifgp1e = if(ry >= 140)
| then
    |> std/grid:stored { ST[9].v: 0 }
    |> ifgp2(y: ST[1].v, x): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[9].v: 1 }
    |> ifgp2(y: ST[1].v, x): _
    |> ret0(): _ -> 0

pub tor ifgp2 { y: i64, x: i64 } -> i64
ifgp2 = idv(v: @rem((x >> 5) + (y >> 5), 4)): rem
    |> ifgp3(rem, x, y): _
    |> ret0(): _ -> 0

pub tor ifgp3 { rem: i64, x: i64, y: i64 } -> i64
ifgp3 = if(rem == 0)
| then
    |> idv(v: ST[5].v ^ 96): vx
    |> std/grid:stored { ST[6].v: vx & 255 }
    |> ifgp4(x, y): _
    |> ret0(): _ -> 0
| else
    |> ifgp4b(x, y): _
    |> ret0(): _ -> 0

pub tor ifgp4b { x: i64, y: i64 } -> i64
ifgp4b = if(ST[9].v == 1)
| then
    |> idv(v: ST[5].v ^ 96): vx
    |> std/grid:stored { ST[6].v: vx & 255 }
    |> ifgp4(x, y): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[6].v: ST[5].v }
    |> ifgp4(x, y): _
    |> ret0(): _ -> 0

pub tor ifgp4 { x: i64, y: i64 } -> i64
ifgp4 = idv(v: ST[6].v + (ST[0].v & 15)): vv
    |> std/grid:stored { IMG[@as(usize, @intCast(y * 512 + x))].v: vv & 255, ST[2].v: ST[2].v + 1 }
    |> genx(y): r -> r

// ---- pass driver: p<6 — border copy, blur, edges, blend ----
// ST[3]=p; borders: BLU[0..511]=IMG, BLU[(511)*512+x]=IMG, BLU[y*512]=IMG[y*512], BLU[y*512+511]=IMG[...]
pub tor pass { p: i64 } -> i64
pass = if(p >= 6)
| then -> 0
| else
    |> std/grid:stored { ST[3].v: p }
    |> bordx(x: 0): _
    |> bordy(y: 1): _
    |> blury(y: 1): _
    |> edgy(y: 1): _
    |> blendy(y: 0): _
    |> pass(p: p + 1): r -> r

// top+bottom rows
pub tor bordx { x: i64 } -> i64
bordx = if(x >= 512)
| then -> 0
| else
    |> idv(v: IMG[@as(usize, @intCast(x))].v): t
    |> idv(v: IMG[@as(usize, @intCast(511 * 512 + x))].v): b
    |> std/grid:stored { BLU[@as(usize, @intCast(x))].v: t, BLU[@as(usize, @intCast(511 * 512 + x))].v: b }
    |> bordx(x: x + 1): r -> r

// left+right cols for y=1..510
pub tor bordy { y: i64 } -> i64
bordy = if(y >= 511)
| then -> 0
| else
    |> idv(v: IMG[@as(usize, @intCast(y * 512))].v): l
    |> idv(v: IMG[@as(usize, @intCast(y * 512 + 511))].v): rr
    |> std/grid:stored { BLU[@as(usize, @intCast(y * 512))].v: l, BLU[@as(usize, @intCast(y * 512 + 511))].v: rr }
    |> bordy(y: y + 1): r -> r

// blur interior y=1..510 x=1..510: s=9-tap sum >>4
pub tor blury { y: i64 } -> i64
blury = if(y >= 511)
| then -> 0
| else
    |> std/grid:stored { ST[1].v: y, ST[2].v: 1 }
    |> blurx(y): _
    |> blury(y: y + 1): r -> r

pub tor blurx { y: i64 } -> i64
blurx = if(ST[2].v >= 511)
| then -> 0
| else
    |> idv(v: ST[2].v): x
    |> idv(v: y * 512 + x): idx
    // 9 taps: idx-w-1,idx-w,idx-w+1, idx-1,idx,idx+1, idx+w-1,idx+w,idx+w+1
    |> idv(v: IMG[@as(usize, @intCast(idx - 513))].v + 2 * IMG[@as(usize, @intCast(idx - 512))].v + IMG[@as(usize, @intCast(idx - 511))].v
        + 2 * IMG[@as(usize, @intCast(idx - 1))].v + 4 * IMG[@as(usize, @intCast(idx))].v + 2 * IMG[@as(usize, @intCast(idx + 1))].v
        + IMG[@as(usize, @intCast(idx + 511))].v + 2 * IMG[@as(usize, @intCast(idx + 512))].v + IMG[@as(usize, @intCast(idx + 513))].v): s
    |> std/grid:stored { BLU[@as(usize, @intCast(idx))].v: s >> 4, ST[2].v: x + 1 }
    |> blurx(y): r -> r

// edges interior: gx,gy -> mag=min(gx+gy,255); edge_cnt if mag>=64
pub tor edgy { y: i64 } -> i64
edgy = if(y >= 511)
| then -> 0
| else
    |> std/grid:stored { ST[1].v: y, ST[2].v: 1 }
    |> edgex(y): _
    |> edgy(y: y + 1): r -> r


// edgex{y}: Sobel on BLU -> EDG, edge_cnt
pub tor edgex { y: i64 } -> i64
edgex = if(ST[2].v >= 511)
| then -> 0
| else
    |> idv(v: ST[2].v): x
    |> idv(v: y * 512 + x): idx
    // gx = -ul +ur -2l +2r -dl +dr ; gy = -ul -2u -ur +dl +2d +dr
    |> idf2(v: -BLU[@as(usize, @intCast(idx - 513))].v + BLU[@as(usize, @intCast(idx - 511))].v
        - 2 * BLU[@as(usize, @intCast(idx - 1))].v + 2 * BLU[@as(usize, @intCast(idx + 1))].v
        - BLU[@as(usize, @intCast(idx + 511))].v + BLU[@as(usize, @intCast(idx + 513))].v): gx
    |> idf2(v: -BLU[@as(usize, @intCast(idx - 513))].v - 2 * BLU[@as(usize, @intCast(idx - 512))].v - BLU[@as(usize, @intCast(idx - 511))].v
        + BLU[@as(usize, @intCast(idx + 511))].v + 2 * BLU[@as(usize, @intCast(idx + 512))].v + BLU[@as(usize, @intCast(idx + 513))].v): gy
    |> ifex1(gx, gy, idx, y, x): _
    |> ret0(): _ -> 0

pub tor idf2 { v: i64 } -> i64
idf2 -> v

pub tor ifex1 { gx: i64, gy: i64, idx: i64, y: i64, x: i64 } -> i64
ifex1 = idv(v: gx): ax
    |> ifex2(ax, gy, idx, y, x): _
    |> ret0(): _ -> 0

pub tor ifex2 { ax: i64, gy: i64, idx: i64, y: i64, x: i64 } -> i64
ifex2 = if(ax < 0)
| then
    |> idv(v: 0 - ax): nx
    |> ifex3(ax: nx, gy, idx, y, x): _
    |> ret0(): _ -> 0
| else
    |> ifex3(ax, gy, idx, y, x): _
    |> ret0(): _ -> 0

pub tor ifex3 { ax: i64, gy: i64, idx: i64, y: i64, x: i64 } -> i64
ifex3 = idv(v: gy): ay
    |> ifex4(ax, ay, idx, y, x): _
    |> ret0(): _ -> 0

pub tor ifex4 { ax: i64, ay: i64, idx: i64, y: i64, x: i64 } -> i64
ifex4 = if(ay < 0)
| then
    |> idv(v: ax + (0 - ay)): mg
    |> ifex5(mg, idx, y, x): _
    |> ret0(): _ -> 0
| else
    |> idv(v: ax + ay): mg
    |> ifex5(mg, idx, y, x): _
    |> ret0(): _ -> 0

pub tor ifex5 { mg: i64, idx: i64, y: i64, x: i64 } -> i64
ifex5 = if(mg > 255)
| then
    |> std/grid:stored { EDG[@as(usize, @intCast(idx))].v: 255 }
    |> ifex6(mg: 255, idx, y, x): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { EDG[@as(usize, @intCast(idx))].v: mg }
    |> ifex6(mg, idx, y, x): _
    |> ret0(): _ -> 0

pub tor ifex6 { mg: i64, idx: i64, y: i64, x: i64 } -> i64
ifex6 = if(mg >= 64)
| then
    |> std/grid:stored { ST[4].v: ST[4].v + 1 }
    |> ifex7(idx, y, x): _
    |> ret0(): _ -> 0
| else
    |> ifex7(idx, y, x): _
    |> ret0(): _ -> 0

pub tor ifex7 { idx: i64, y: i64, x: i64 } -> i64
ifex7 = std/grid:stored { ST[2].v: x + 1 }
    |> edgex(y): r -> r

// blendy{y}: IMG[i] = (BLU[i]*3 + EDG[i]) >> 2 for all i
pub tor blendy { y: i64 } -> i64
blendy = if(y >= 512)
| then -> 0
| else
    |> std/grid:stored { ST[1].v: y, ST[2].v: 0 }
    |> blendx(y): _
    |> blendy(y: y + 1): r -> r

pub tor blendx { y: i64 } -> i64
blendx = if(ST[2].v >= 512)
| then -> 0
| else
    |> idv(v: y * 512 + ST[2].v): idx
    |> idv(v: (BLU[@as(usize, @intCast(idx))].v * 3 + EDG[@as(usize, @intCast(idx))].v) >> 2): nv
    |> std/grid:stored { IMG[@as(usize, @intCast(idx))].v: nv, ST[2].v: ST[2].v + 1 }
    |> blendx(y): r -> r

// ck{i}: ck=(ck*131+EDG[i])%mod over all 262144
pub tor ck { i: i64, c: i64 } -> i64
ck = if(i >= 262144)
| then -> c
| else
    |> idv(v: @rem(c * 131 + EDG[@as(usize, @intCast(i))].v, 1000000007)): nc
    |> ck(i: i + 1, c: nc): r -> r

std/grid:stored { ST[0].v: 51515151, ST[4].v: 0 }
|> geny(y: 0): _
|> pass(p: 0): _
|> ck(i: 0, c: 0): c
|> std/io:print.ln("{{ ST[4].v:d }}")
|> std/io:print.ln("{{ c:d }}")

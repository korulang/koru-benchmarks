import std/io
import std/grid

std/grid:new(PX, size: 512) { v: 0[i64] }
std/grid:new(PY, size: 512) { v: 0[i64] }
std/grid:new(VX, size: 512) { v: 0[i64] }
std/grid:new(VY, size: 512) { v: 0[i64] }
std/grid:new(RAD, size: 512) { v: 0[i64] }
std/grid:new(NXTB, size: 512) { v: -1[i64] }
std/grid:new(HEAD, size: 256) { v: -1[i64] }
std/grid:new(ACC, size: 24) { v: 0[i64] }
std/grid:new(G, size: 20) { v: 0[i64] }
std/grid:new(SQ, size: 4) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=i 2=step 3=collisions 4=c 5=ck 6=tmp 7=j 8=dist 9=half 10=sx 11=sy 12=ix 13=iy 14=vn 15=rsq
// G:   0=x 1=y 2=r 3=cx 4=cy 5=cell 6=ny 7=nx 8=y0 9=y1 10=x0 11=x1 12=dx 13=dy 14=dist2 15=rsum
// SQ:  0=n 1=x 2=y

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- isqrt64: x=n, y=(x+1)>>1; while y<x { x=y; y=(x+n/x)>>1 } ----
pub tor isqrt { nn: i64 } -> i64
isqrt = if(nn <= 0)
| then -> 0
| else
    |> std/grid:stored { SQ[0].v: nn, SQ[1].v: nn, SQ[2].v: @divTrunc(nn + 1, 2) }
    |> isq(): q -> q

pub tor isq {} -> i64
isq = idv(v: SQ[2].v): y
    |> idv(v: SQ[1].v): x
    |> isq2(y, x): q -> q

pub tor isq2 { y: i64, x: i64 } -> i64
isq2 = if(y < x)
| then
    |> std/grid:stored { SQ[1].v: y, SQ[2].v: @divTrunc(y + @divTrunc(SQ[0].v, y), 2) }
    |> isq(): q -> q
| else
    |> idv(v: x): r -> r

// ---- sdiv: num>=0 -> num/den else -((-num)/den) ----
pub tor sdiv { num: i64, den: i64 } -> i64
sdiv = idv(v: if(num >= 0) @divTrunc(num, den) else 0 - @divTrunc(0 - num, den)): r -> r

// ---- generation: 512 bodies ----
pub tor gen { i: i64 } -> i64
gen = if(i >= 512)
| then -> 0
| else
    |> idv(v: @divTrunc(i, 32)): row
    |> idv(v: @rem(i, 32)): col
    |> lcg(): r1
    |> idv(v: 1024 + col * 2000 + @rem(r1, 200)): pxv
    |> std/grid:stored { PX[@as(usize, @intCast(i))].v: pxv }
    |> lcg(): r2
    |> idv(v: 1024 + row * 4000 + @rem(r2, 200)): pyv
    |> std/grid:stored { PY[@as(usize, @intCast(i))].v: pyv }
    |> lcg(): r3
    |> idv(v: @rem(r3, 321) - 160): vxv
    |> std/grid:stored { VX[@as(usize, @intCast(i))].v: vxv }
    |> lcg(): r4
    |> idv(v: @rem(r4, 321) - 160): vyv
    |> std/grid:stored { VY[@as(usize, @intCast(i))].v: vyv }
    |> lcg(): r5
    |> idv(v: 384 + @rem(r5, 257)): radv
    |> std/grid:stored { RAD[@as(usize, @intCast(i))].v: radv, NXTB[@as(usize, @intCast(i))].v: -1 }
    |> gen(i: i + 1): q -> q

// ---- head reset ----
pub tor hreset { c: i64 } -> i64
hreset = if(c >= 256)
| then -> 0
| else
    |> std/grid:stored { HEAD[@as(usize, @intCast(c))].v: -1 }
    |> hreset(c: c + 1): q -> q

// ---- insert pass ----
pub tor step { s: i64 } -> i64
step = if(s >= 500)
| then -> 0
| else
    |> hreset(c: 0): _
    |> insall(i: 0): _
    |> colall(i: 0): _
    |> step(s: s + 1): q -> q

pub tor insall { i: i64 } -> i64
insall = if(i >= 512)
| then -> 0
| else
    |> idv(v: PX[@as(usize, @intCast(i))].v + VX[@as(usize, @intCast(i))].v): xv
    |> idv(v: PY[@as(usize, @intCast(i))].v + VY[@as(usize, @intCast(i))].v): yv
    |> idv(v: RAD[@as(usize, @intCast(i))].v): rv
    |> std/grid:stored { G[0].v: xv, G[1].v: yv, G[2].v: rv, ACC[1].v: i }
    |> bx1(): _ -> 0

// x bounds: if x<r -> x=r,vx=-vx -> by1 ; else bx2
pub tor bx1 {} -> i64
bx1 = if(G[0].v < G[2].v)
| then
    |> std/grid:stored { G[0].v: G[2].v, VX[@as(usize, @intCast(ACC[1].v))].v: 0 - VX[@as(usize, @intCast(ACC[1].v))].v }
    |> by1(): _ -> 0
| else
    |> bx2(): _ -> 0

pub tor bx2 {} -> i64
bx2 = if(G[0].v > 65536 - G[2].v)
| then
    |> std/grid:stored { G[0].v: 65536 - G[2].v, VX[@as(usize, @intCast(ACC[1].v))].v: 0 - VX[@as(usize, @intCast(ACC[1].v))].v }
    |> by1(): _ -> 0
| else
    |> by1(): _ -> 0

// y bounds
pub tor by1 {} -> i64
by1 = if(G[1].v < G[2].v)
| then
    |> std/grid:stored { G[1].v: G[2].v, VY[@as(usize, @intCast(ACC[1].v))].v: 0 - VY[@as(usize, @intCast(ACC[1].v))].v }
    |> storepos(): _ -> 0
| else
    |> by2(): _ -> 0

pub tor by2 {} -> i64
by2 = if(G[1].v > 65536 - G[2].v)
| then
    |> std/grid:stored { G[1].v: 65536 - G[2].v, VY[@as(usize, @intCast(ACC[1].v))].v: 0 - VY[@as(usize, @intCast(ACC[1].v))].v }
    |> storepos(): _ -> 0
| else
    |> storepos(): _ -> 0

pub tor storepos {} -> i64
storepos = idv(v: @divTrunc(G[0].v, 4096)): cx0
    |> cxcl(cx0): _
    |> idv(v: @divTrunc(G[1].v, 4096)): cy0
    |> cycl(cy0): _
    |> std/grid:stored { PX[@as(usize, @intCast(ACC[1].v))].v: G[0].v, PY[@as(usize, @intCast(ACC[1].v))].v: G[1].v }
    |> cellcalc(): _ -> 0

pub tor cxcl { cx0: i64 } -> i64
cxcl = if(cx0 > 15)
| then
    |> std/grid:stored { G[3].v: 15 }: _ -> 0
| else
    |> std/grid:stored { G[3].v: cx0 }: _ -> 0

pub tor cycl { cy0: i64 } -> i64
cycl = if(cy0 > 15)
| then
    |> std/grid:stored { G[4].v: 15 }: _ -> 0
| else
    |> std/grid:stored { G[4].v: cy0 }: _ -> 0

pub tor cellcalc {} -> i64
cellcalc = idv(v: G[4].v * 16 + G[3].v): cell
    |> std/grid:stored { G[5].v: cell, NXTB[@as(usize, @intCast(ACC[1].v))].v: HEAD[@as(usize, @intCast(cell))].v }
    |> std/grid:stored { HEAD[@as(usize, @intCast(cell))].v: ACC[1].v }
    |> insall(i: ACC[1].v + 1): q -> q

// ---- collide pass ----
pub tor colall { i: i64 } -> i64
colall = if(i >= 512)
| then -> 0
| else
    |> std/grid:stored { ACC[1].v: i }
    |> idv(v: @divTrunc(PX[@as(usize, @intCast(i))].v, 4096)): cx0
    |> cx2(cx0): _
    |> idv(v: @divTrunc(PY[@as(usize, @intCast(i))].v, 4096)): cy0
    |> cy2(cy0): _
    |> idv(v: G[4].v - 1): y0a
    |> idv(v: if(y0a < 0) 0 else y0a): y0b
    |> std/grid:stored { G[8].v: y0b }
    |> idv(v: G[4].v + 1): y1a
    |> idv(v: if(y1a > 15) 15 else y1a): y1b
    |> std/grid:stored { G[9].v: y1b }
    |> idv(v: G[3].v - 1): x0a
    |> idv(v: if(x0a < 0) 0 else x0a): x0b
    |> std/grid:stored { G[10].v: x0b }
    |> idv(v: G[3].v + 1): x1a
    |> idv(v: if(x1a > 15) 15 else x1a): x1b
    |> std/grid:stored { G[11].v: x1b }
    |> std/grid:stored { G[6].v: G[8].v, G[7].v: G[10].v }
    |> nys(): _ -> 0

pub tor cx2 { cx0: i64 } -> i64
cx2 = if(cx0 > 15)
| then
    |> std/grid:stored { G[3].v: 15 }: _ -> 0
| else
    |> std/grid:stored { G[3].v: cx0 }: _ -> 0

pub tor cy2 { cy0: i64 } -> i64
cy2 = if(cy0 > 15)
| then
    |> std/grid:stored { G[4].v: 15 }: _ -> 0
| else
    |> std/grid:stored { G[4].v: cy0 }: _ -> 0

pub tor nys {} -> i64
nys = if(G[6].v > G[9].v)
| then
    |> colall(i: ACC[1].v + 1): q -> q
| else
    |> std/grid:stored { G[7].v: G[10].v }
    |> nxs(): _ -> 0

pub tor nxs {} -> i64
nxs = if(G[7].v > G[11].v)
| then
    |> std/grid:stored { G[6].v: G[6].v + 1 }
    |> nys(): _ -> 0
| else
    |> idv(v: HEAD[@as(usize, @intCast(G[6].v * 16 + G[7].v))].v): j0
    |> std/grid:stored { ACC[7].v: j0 }
    |> jwalk(): _ -> 0

pub tor jwalk {} -> i64
jwalk = idv(v: ACC[7].v): j
    |> std/grid:stored { ACC[7].v: j }
    |> jwc(): q -> q

pub tor jwc {} -> i64
jwc = if(ACC[7].v == -1)
| then
    |> std/grid:stored { G[7].v: G[7].v + 1 }
    |> nxs(): _ -> 0
| else
    |> jle(j: ACC[7].v): _ -> 0

pub tor jle { j: i64 } -> i64
jle = if(j <= ACC[1].v)
| then
    |> idv(v: NXTB[@as(usize, @intCast(j))].v): nj
    |> std/grid:stored { ACC[7].v: nj }
    |> jwalk(): q -> q
| else
    |> resolve(): _
    |> jcont(): q -> q

pub tor jcont {} -> i64
jcont = idv(v: NXTB[@as(usize, @intCast(ACC[7].v))].v): nj
    |> std/grid:stored { ACC[7].v: nj }
    |> jwalk(): q -> q

// ---- resolve pair (i=ACC1, j=ACC7) ----
pub tor resolve {} -> i64
resolve = idv(v: PX[@as(usize, @intCast(ACC[7].v))].v - PX[@as(usize, @intCast(ACC[1].v))].v): dxv
    |> std/grid:stored { G[12].v: dxv }
    |> idv(v: PY[@as(usize, @intCast(ACC[7].v))].v - PY[@as(usize, @intCast(ACC[1].v))].v): dyv
    |> std/grid:stored { G[13].v: dyv }
    |> idv(v: RAD[@as(usize, @intCast(ACC[1].v))].v + RAD[@as(usize, @intCast(ACC[7].v))].v): rsum
    |> std/grid:stored { G[15].v: rsum }
    |> idv(v: G[12].v * G[12].v + G[13].v * G[13].v): d2
    |> std/grid:stored { G[14].v: d2, ACC[15].v: rsum * rsum }
    |> resA(): _ -> 0

pub tor resA {} -> i64
resA = if(G[14].v < ACC[15].v)
| then
    |> resB(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor resB {} -> i64
resB = if(G[14].v > 0)
| then
    |> std/grid:stored { ACC[3].v: ACC[3].v + 1 }
    |> isqrt(nn: G[14].v): dd
    |> std/grid:stored { ACC[8].v: dd }
    |> ifd(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd {} -> i64
ifd = if(ACC[8].v < 1)
| then
    |> std/grid:stored { ACC[8].v: 1 }
    |> halfcalc(): _ -> 0
| else
    |> halfcalc(): _ -> 0

pub tor halfcalc {} -> i64
halfcalc = idv(v: @divTrunc(G[15].v - ACC[8].v + 1, 2)): hv
    |> std/grid:stored { ACC[9].v: hv }
    |> sdiv(num: G[12].v * ACC[9].v, den: ACC[8].v): sxv
    |> std/grid:stored { ACC[10].v: sxv }
    |> sdiv(num: G[13].v * ACC[9].v, den: ACC[8].v): syv
    |> std/grid:stored { ACC[11].v: syv }
    |> std/grid:stored { PX[@as(usize, @intCast(ACC[1].v))].v: PX[@as(usize, @intCast(ACC[1].v))].v - ACC[10].v, PY[@as(usize, @intCast(ACC[1].v))].v: PY[@as(usize, @intCast(ACC[1].v))].v - ACC[11].v }
    |> std/grid:stored { PX[@as(usize, @intCast(ACC[7].v))].v: PX[@as(usize, @intCast(ACC[7].v))].v + ACC[10].v, PY[@as(usize, @intCast(ACC[7].v))].v: PY[@as(usize, @intCast(ACC[7].v))].v + ACC[11].v }
    |> vcalc(): _ -> 0

pub tor vcalc {} -> i64
vcalc = idv(v: (VX[@as(usize, @intCast(ACC[7].v))].v - VX[@as(usize, @intCast(ACC[1].v))].v) * G[12].v + (VY[@as(usize, @intCast(ACC[7].v))].v - VY[@as(usize, @intCast(ACC[1].v))].v) * G[13].v): vnv
    |> std/grid:stored { ACC[14].v: vnv }
    |> ifvn(): _ -> 0

pub tor ifvn {} -> i64
ifvn = if(ACC[14].v < 0)
| then
    |> sdiv(num: ACC[14].v * G[12].v, den: G[14].v): ixv
    |> std/grid:stored { ACC[12].v: ixv }
    |> sdiv(num: ACC[14].v * G[13].v, den: G[14].v): iyv
    |> std/grid:stored { ACC[13].v: iyv }
    |> std/grid:stored { VX[@as(usize, @intCast(ACC[1].v))].v: VX[@as(usize, @intCast(ACC[1].v))].v + ACC[12].v, VY[@as(usize, @intCast(ACC[1].v))].v: VY[@as(usize, @intCast(ACC[1].v))].v + ACC[13].v }
    |> std/grid:stored { VX[@as(usize, @intCast(ACC[7].v))].v: VX[@as(usize, @intCast(ACC[7].v))].v - ACC[12].v, VY[@as(usize, @intCast(ACC[7].v))].v: VY[@as(usize, @intCast(ACC[7].v))].v - ACC[13].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- checksum + main ----
pub tor cksum { i: i64 } -> i64
cksum = if(i >= 512)
| then -> 0
| else
    |> idv(v: (PX[@as(usize, @intCast(i))].v + 100000) * 7 + (PY[@as(usize, @intCast(i))].v + 100000) * 13 + (VX[@as(usize, @intCast(i))].v + 100000) * 17 + (VY[@as(usize, @intCast(i))].v + 100000)): vv
    |> idv(v: @rem(ACC[5].v * 31 + @rem(vv, 1000000007), 1000000007)): nck
    |> std/grid:stored { ACC[5].v: nck }
    |> cksum(i: i + 1): q -> q

std/grid:stored { ACC[0].v: 62626262 }
|> gen(i: 0): _
|> step(s: 0): _
|> cksum(i: 0): _
|> std/io:print.ln("{{ ACC[3].v:d }}")
|> std/io:print.ln("{{ ACC[5].v:d }}")

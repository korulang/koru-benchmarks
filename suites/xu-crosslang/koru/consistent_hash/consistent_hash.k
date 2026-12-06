import std/io
import std/grid

std/grid:new(ALIVE, size: 48) { v: 0[i64] }
std/grid:new(LOAD, size: 48) { v: 0[i64] }
std/grid:new(RT, size: 6144) { v: 0[i64] }
std/grid:new(RN, size: 6144) { v: 0[i64] }
std/grid:new(KEY, size: 150000) { v: 0[i64] }
std/grid:new(PREV, size: 150000) { v: 0[i64] }
std/grid:new(ACC, size: 24) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=ck 1=i 2=p 3=step 4=sz 5=nid 6=v 7=lo 8=hi 9=mid 10=tok 11=owner 12=moved 13=total_moved 14=salt 15=tmp
// G:   0=h 1=i2 2=n2 3=l 4=best 5=r 6=tt

// ---- mix32: h=x&mask; h^=h>>16; h=h*mul&mask; x3; h^=h>>16 ----
pub tor mix32 { x: i64 } -> i64
mix32 = idv(v: @rem(x, 4294967296)): h0
    |> idv(v: h0 ^ @divTrunc(h0, 65536)): h1
    |> idv(v: @rem(h1 * 73244475, 4294967296)): h2
    |> idv(v: h2 ^ @divTrunc(h2, 65536)): h3
    |> idv(v: @rem(h3 * 73244475, 4294967296)): h4
    |> idv(v: h4 ^ @divTrunc(h4, 65536)): h -> h

// ---- sift_max_ring(i=start, n) ----
pub tor sift { i: i64, n: i64 } -> i64
sift = if(i * 2 + 1 >= n)
| then -> 0
| else
    |> std/grid:stored { G[1].v: i, G[2].v: n, G[3].v: i * 2 + 1 }
    |> smb(): _ -> 0

pub tor smb {} -> i64
smb = idv(v: G[3].v): l
    |> idv(v: l + 1): r
    |> std/grid:stored { G[4].v: l, G[5].v: r }
    |> siftr(): _ -> 0

// if r<n && rt[r]>rt[best] -> best=r ; then if rt[i]<rt[best] swap+recurse else done
pub tor siftr {} -> i64
siftr = if(G[5].v < G[2].v)
| then
    |> siftrt(): _ -> 0
| else
    |> sifti(): _ -> 0

pub tor siftrt {} -> i64
siftrt = if(RT[@as(usize, @intCast(G[5].v))].v > RT[@as(usize, @intCast(G[4].v))].v)
| then
    |> std/grid:stored { G[4].v: G[5].v }
    |> sifti(): _ -> 0
| else
    |> sifti(): _ -> 0

pub tor sifti {} -> i64
sifti = if(RT[@as(usize, @intCast(G[1].v))].v < RT[@as(usize, @intCast(G[4].v))].v)
| then
    |> std/grid:stored { G[6].v: RT[@as(usize, @intCast(G[1].v))].v }
    |> std/grid:stored { RT[@as(usize, @intCast(G[1].v))].v: RT[@as(usize, @intCast(G[4].v))].v }
    |> std/grid:stored { RT[@as(usize, @intCast(G[4].v))].v: G[6].v }
    |> idv(v: RN[@as(usize, @intCast(G[1].v))].v): tn
    |> std/grid:stored { RN[@as(usize, @intCast(G[1].v))].v: RN[@as(usize, @intCast(G[4].v))].v, RN[@as(usize, @intCast(G[4].v))].v: tn }
    |> sift(i: G[4].v, n: G[2].v): q -> q
| else
    |> ret0(): _ -> 0

// ---- heapsort ----
pub tor hsort { start: i64, n: i64 } -> i64
hsort = if(start >= 0)
| then
    |> sift(i: start, n): _
    |> hsort(start: start - 1, n): q -> q
| else
    |> hend(end: n - 1, n): q -> q

pub tor hend { end: i64, n: i64 } -> i64
hend = if(end > 0)
| then
    |> std/grid:stored { G[6].v: RT[0].v }
    |> std/grid:stored { RT[0].v: RT[@as(usize, @intCast(end))].v, RT[@as(usize, @intCast(end))].v: G[6].v }
    |> idv(v: RN[0].v): tn0
    |> std/grid:stored { RN[0].v: RN[@as(usize, @intCast(end))].v, RN[@as(usize, @intCast(end))].v: tn0 }
    |> sift(i: 0, n: end): _
    |> hend(end: end - 1, n): q -> q
| else
    |> ret0(): _ -> 0

// ---- build_ring: fill RT/RN from alive nodes, heapsort, return sz ----
pub tor buildn { nid: i64 } -> i64
buildn = if(nid >= 48)
| then
    |> hsort(start: @divTrunc(ACC[4].v, 2) - 1, n: ACC[4].v): _
    |> ret0(): _ -> 0
| else
    |> buildv(nid): _ -> 0

pub tor buildv { nid: i64 } -> i64
buildv = if(ALIVE[@as(usize, @intCast(nid))].v == 1)
| then
    |> std/grid:stored { ACC[6].v: 0, ACC[5].v: nid }
    |> bvloop(): _ -> 0
| else
    |> buildn(nid: nid + 1): q -> q

pub tor bvloop {} -> i64
bvloop = if(ACC[6].v >= 128)
| then
    |> buildn(nid: ACC[5].v + 1): q -> q
| else
    |> idv(v: (ACC[5].v << 10) | ACC[6].v): xv
    |> mix32(x: xv ^ 2654435769): h
    |> std/grid:stored { RT[@as(usize, @intCast(ACC[4].v))].v: h, RN[@as(usize, @intCast(ACC[4].v))].v: ACC[5].v, ACC[4].v: ACC[4].v + 1, ACC[6].v: ACC[6].v + 1 }
    |> bvloop(): q -> q

// ---- route_tok: binary search first rt>=tok, wrap, return node ----
pub tor route { lo: i64, hi: i64, tok: i64, sz: i64 } -> i64
route = if(lo < hi)
| then
    |> idv(v: @divTrunc(lo + hi, 2)): mid
    |> rtstep(lo, hi, tok, sz, mid): q -> q
| else
    |> routedone(lo, tok, sz): q -> q

pub tor rtstep { lo: i64, hi: i64, tok: i64, sz: i64, mid: i64 } -> i64
rtstep = if(RT[@as(usize, @intCast(mid))].v < tok)
| then
    |> route(lo: mid + 1, hi, tok, sz): q -> q
| else
    |> route(lo, hi: mid, tok, sz): q -> q

pub tor routedone { lo: i64, tok: i64, sz: i64 } -> i64
routedone = if(lo == sz)
| then
    |> idv(v: RN[0].v): r -> r
| else
    |> idv(v: RN[@as(usize, @intCast(lo))].v): r -> r

// ---- init keys ----
pub tor initk { i: i64 } -> i64
initk = if(i >= 150000)
| then -> 0
| else
    |> idv(v: @rem(i * 2654435761 + 12345, 4294967296)): xv
    |> mix32(x: xv): h
    |> std/grid:stored { KEY[@as(usize, @intCast(i))].v: h, PREV[@as(usize, @intCast(i))].v: 0 }
    |> initk(i: i + 1): q -> q

// ---- route pass p: salt=p*7919, t=mix32((key+salt)&mask), owner=route, load++, ck ----
pub tor rpass { p: i64 } -> i64
rpass = if(p >= 4)
| then -> 0
| else
    |> std/grid:stored { ACC[2].v: p, ACC[14].v: p * 7919, ACC[1].v: 0 }
    |> rpi(): _ -> 0

pub tor rpi {} -> i64
rpi = if(ACC[1].v >= 150000)
| then
    |> rpass(p: ACC[2].v + 1): q -> q
| else
    |> idv(v: @rem(KEY[@as(usize, @intCast(ACC[1].v))].v + ACC[14].v, 4294967296)): tv
    |> mix32(x: tv): t
    |> route(lo: 0, hi: ACC[4].v, tok: t, sz: ACC[4].v): ow
    |> std/grid:stored { ACC[11].v: ow }
    |> std/grid:stored { LOAD[@as(usize, @intCast(ow))].v: LOAD[@as(usize, @intCast(ow))].v + 1 }
    |> idv(v: @rem(ACC[0].v * 31 + ACC[11].v + 1, 1000000007)): nck
    |> std/grid:stored { ACC[0].v: nck, ACC[1].v: ACC[1].v + 1 }
    |> rpi(): q -> q

// ---- prev_owner init pass ----
pub tor prevp { i: i64 } -> i64
prevp = if(i >= 150000)
| then -> 0
| else
    |> route(lo: 0, hi: ACC[4].v, tok: KEY[@as(usize, @intCast(i))].v, sz: ACC[4].v): ow
    |> std/grid:stored { PREV[@as(usize, @intCast(i))].v: ow }
    |> prevp(i: i + 1): q -> q

// ---- rebuild steps ----
pub tor rstep { st: i64 } -> i64
rstep = if(st >= 4)
| then -> 0
| else
    |> mutate(st): _
    |> std/grid:stored { ACC[4].v: 0 }
    |> buildn(nid: 0): _
    |> hsort(start: @divTrunc(ACC[4].v, 2) - 1, n: ACC[4].v): _
    |> std/grid:stored { ACC[1].v: 0, ACC[12].v: 0, ACC[3].v: st }
    |> mvi(): _ -> 0

pub tor mutate { st: i64 } -> i64
mutate = if(st == 0)
| then
    |> std/grid:stored { ALIVE[32].v: 1, ALIVE[33].v: 1, ALIVE[34].v: 1, ALIVE[35].v: 1 }
    |> ret0(): _ -> 0
| else
    |> mutate1(st): _ -> 0

pub tor mutate1 { st: i64 } -> i64
mutate1 = if(st == 1)
| then
    |> std/grid:stored { ALIVE[5].v: 0, ALIVE[19].v: 0 }
    |> ret0(): _ -> 0
| else
    |> mutate2(st): _ -> 0

pub tor mutate2 { st: i64 } -> i64
mutate2 = if(st == 2)
| then
    |> std/grid:stored { ALIVE[36].v: 1, ALIVE[37].v: 1, ALIVE[38].v: 1, ALIVE[39].v: 1, ALIVE[40].v: 1, ALIVE[41].v: 1 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ALIVE[2].v: 0, ALIVE[11].v: 0, ALIVE[24].v: 0, ALIVE[33].v: 0 }
    |> ret0(): _ -> 0

pub tor mvi {} -> i64
mvi = if(ACC[1].v >= 150000)
| then
    |> idv(v: ACC[13].v + ACC[12].v): tm
    |> std/grid:stored { ACC[13].v: tm, ACC[0].v: @rem(ACC[0].v * 37 + ACC[12].v, 1000000007) }
    |> rstep(st: ACC[3].v + 1): q -> q
| else
    |> route(lo: 0, hi: ACC[4].v, tok: KEY[@as(usize, @intCast(ACC[1].v))].v, sz: ACC[4].v): ow
    |> mvcmp(ow): _ -> 0

pub tor mvcmp { ow: i64 } -> i64
mvcmp = if(ow != PREV[@as(usize, @intCast(ACC[1].v))].v)
| then
    |> std/grid:stored { ACC[12].v: ACC[12].v + 1, PREV[@as(usize, @intCast(ACC[1].v))].v: ow }
    |> mvck(ow): _ -> 0
| else
    |> mvck(ow): _ -> 0

pub tor mvck { ow: i64 } -> i64
mvck = idv(v: @rem(ACC[0].v * 31 + ow + 1, 1000000007)): nck
    |> std/grid:stored { ACC[0].v: nck, ACC[1].v: ACC[1].v + 1 }
    |> mvi(): q -> q

// ---- node_load fold + main ----
pub tor nfold { nid: i64 } -> i64
nfold = if(nid >= 48)
| then -> 0
| else
    |> idv(v: @rem(ACC[0].v * 31 + LOAD[@as(usize, @intCast(nid))].v, 1000000007)): nck
    |> std/grid:stored { ACC[0].v: nck }
    |> nfold(nid: nid + 1): q -> q

// init alive: nid<32 -> 1
pub tor inita { nid: i64 } -> i64
inita = if(nid >= 48)
| then -> 0
| else
    |> std/grid:stored { ALIVE[@as(usize, @intCast(nid))].v: if(nid < 32) 1 else 0, LOAD[@as(usize, @intCast(nid))].v: 0 }
    |> inita(nid: nid + 1): q -> q

std/grid:stored { ACC[0].v: 0, ACC[4].v: 0 }
|> inita(nid: 0): _
|> initk(i: 0): _
|> std/grid:stored { ACC[4].v: 0, ACC[5].v: 0 }
|> buildv(nid: 0): _
|> hsort(start: @divTrunc(ACC[4].v, 2) - 1, n: ACC[4].v): _
|> rpass(p: 0): _
|> prevp(i: 0): _
|> rstep(st: 0): _
|> nfold(nid: 0): _
|> std/io:print.ln("{{ ACC[13].v:d }}")
|> std/io:print.ln("{{ ACC[0].v:d }}")

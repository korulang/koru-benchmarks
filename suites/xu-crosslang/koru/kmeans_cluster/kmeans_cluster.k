import std/io
import std/grid

std/grid:new(GT, size: 128) { v: 0.0[f64] }
std/grid:new(PTS, size: 65536) { v: 0.0[f64] }
std/grid:new(CENT, size: 128) { v: 0.0[f64] }
std/grid:new(SUMC, size: 128) { v: 0.0[f64] }
std/grid:new(CNT, size: 16) { v: 0[i64] }
std/grid:new(ASSIGN, size: 8192) { v: 0[i64] }
std/grid:new(RNG, size: 1) { v: 84848484[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }
std/grid:new(INER, size: 1) { v: 0.0[f64] }
std/grid:new(BEST, size: 1) { v: 1.0e18[f64] }
std/grid:new(D64, size: 1) { v: 0.0[f64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idf { v: f64 } -> f64
idf -> v

// ST: 0=c 1=i 2=dim 3=it 4=idx 5=c2 6=dim2 7=bestc 8=g 9=pidx 10=cb 11=ack 12=j

// gtc{c}: GT[c]=f64((rng%1000)-500)/16
pub tor gtc { c: i64 } -> i64
gtc = if(c >= 128)
| then -> 0
| else
    |> idv(v: (RNG[0].v * 1103515245 + 12345) & 2147483647): nr
    |> std/grid:stored { RNG[0].v: nr }
    |> idv(v: @rem(nr, 1000) - 500): d
    |> idf(v: @as(f64, @floatFromInt(d)) / 16.0): x
    |> std/grid:stored { GT[@as(usize, @intCast(c))].v: x }
    |> gtc(c: c + 1): r -> r

// pts{i}: dim loop -> PTS[i*8+dim]=GT[(i&15)*8+dim]+f64((rng%129)-64)/32
pub tor pts { i: i64 } -> i64
pts = if(i >= 8192)
| then -> 0
| else
    |> std/grid:stored { ST[2].v: 0 }
    |> ptsd(i): _
    |> pts(i: i + 1): r -> r

pub tor ptsd { i: i64 } -> i64
ptsd = if(ST[2].v >= 8)
| then -> 0
| else
    |> idv(v: (RNG[0].v * 1103515245 + 12345) & 2147483647): nr
    |> std/grid:stored { RNG[0].v: nr }
    |> idv(v: @rem(nr, 129) - 64): d
    |> idv(v: i * 8 + ST[2].v): pidx
    |> idv(v: (i & 15) * 8 + ST[2].v): gidx
    |> idf(v: GT[@as(usize, @intCast(gidx))].v + @as(f64, @floatFromInt(d)) / 32.0): x
    |> std/grid:stored { PTS[@as(usize, @intCast(pidx))].v: x, ST[2].v: ST[2].v + 1 }
    |> ptsd(i): r -> r

// centi{c}: CENT[c]=PTS[c]
pub tor centi { c: i64 } -> i64
centi = if(c >= 128)
| then -> 0
| else
    |> idf(v: PTS[@as(usize, @intCast(c))].v): x
    |> std/grid:stored { CENT[@as(usize, @intCast(c))].v: x }
    |> centi(c: c + 1): r -> r

// ---- Lloyd ----
pub tor iter { it: i64 } -> i64
iter = if(it >= 25)
| then -> 0
| else
    // reset SUMC/CNT
    |> std/grid:stored { ST[4].v: 0 }
    |> zsum(): _
    |> std/grid:stored { ST[4].v: 0 }
    |> zcnt(): _
    |> std/grid:stored { INER[0].v: 0.0 }
    // assign all points
    |> std/grid:stored { ST[1].v: 0 }
    |> asign(): _
    // update centroids
    |> std/grid:stored { ST[4].v: 0 }
    |> upd(): _
    |> iter(it: it + 1): r -> r

pub tor zsum {} -> i64
zsum = if(ST[4].v >= 128)
| then -> 0
| else
    |> std/grid:stored { SUMC[@as(usize, @intCast(ST[4].v))].v: 0.0, ST[4].v: ST[4].v + 1 }
    |> zsum(): r -> r

pub tor zcnt {} -> i64
zcnt = if(ST[4].v >= 16)
| then -> 0
| else
    |> std/grid:stored { CNT[@as(usize, @intCast(ST[4].v))].v: 0, ST[4].v: ST[4].v + 1 }
    |> zcnt(): r -> r

// asign{i}: find best centroid for point i, accumulate
pub tor asign {} -> i64
asign = if(ST[1].v >= 8192)
| then -> 0
| else
    // BEST=1e18, bestc=0, dist accum in F64 cell? use INER? need per-point dist — use SUMC? use dedicated D64
    |> std/grid:stored { BEST[0].v: 1.0e18, ST[7].v: 0, ST[5].v: 0 }
    // c2 loop 0..15 computing dist
    |> cloop(): _
    // assign[i]=bestc; cnt[bestc]++; inertia+=best_d; sum_c[bestc*d+dim]+=pts
    |> idv(v: ST[1].v * 8): pb
    |> std/grid:stored { ASSIGN[@as(usize, @intCast(ST[1].v))].v: ST[7].v }
    |> idv(v: CNT[@as(usize, @intCast(ST[7].v))].v + 1): nc
    |> std/grid:stored { CNT[@as(usize, @intCast(ST[7].v))].v: nc }
    |> idf(v: INER[0].v + BEST[0].v): ni
    |> std/grid:stored { INER[0].v: ni }
    // sum_c accumulation: dim loop
    |> std/grid:stored { ST[6].v: 0 }
    |> asum(i: ST[1].v): _
    |> std/grid:stored { ST[1].v: ST[1].v + 1 }
    |> asign(): r -> r

pub tor asum { i: i64 } -> i64
asum = if(ST[6].v >= 8)
| then -> 0
| else
    |> idv(v: ST[7].v * 8 + ST[6].v): cb
    |> idv(v: i * 8 + ST[6].v): pb
    |> idf(v: SUMC[@as(usize, @intCast(cb))].v + PTS[@as(usize, @intCast(pb))].v): ns
    |> std/grid:stored { SUMC[@as(usize, @intCast(cb))].v: ns, ST[6].v: ST[6].v + 1 }
    |> asum(i): r -> r

// cloop{c2}: dist over dim, track best
pub tor cloop {} -> i64
cloop = if(ST[5].v >= 16)
| then -> 0
| else
    |> std/grid:stored { ST[6].v: 0, D64[0].v: 0.0 }
    |> cdist(): _
    // compare D64 vs BEST
    |> idf(v: D64[0].v): dd
    |> ifcb(dd): _
    |> std/grid:stored { ST[5].v: ST[5].v + 1 }
    |> cloop(): r -> r

pub tor cdist {} -> i64
cdist = if(ST[6].v >= 8)
| then -> 0
| else
    // pb = ST[1]*8+dim ; cb = ST[5]*8+dim
    |> idv(v: ST[1].v * 8 + ST[6].v): pb
    |> idv(v: ST[5].v * 8 + ST[6].v): cb
    |> idf(v: PTS[@as(usize, @intCast(pb))].v - CENT[@as(usize, @intCast(cb))].v): df
    |> idf(v: D64[0].v + df * df): nd
    |> std/grid:stored { D64[0].v: nd, ST[6].v: ST[6].v + 1 }
    |> cdist(): r -> r

pub tor ifcb { dd: f64 } -> i64
ifcb = if(dd < BEST[0].v)
| then
    |> std/grid:stored { BEST[0].v: dd, ST[7].v: ST[5].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// upd{c}: centroids update — c in ST[4]; if cnt>0 cent=sum_c/cnt
pub tor upd {} -> i64
upd = if(ST[4].v >= 16)
| then -> 0
| else
    |> idv(v: CNT[@as(usize, @intCast(ST[4].v))].v): cn
    |> ifup1(cn): _
    |> std/grid:stored { ST[4].v: ST[4].v + 1 }
    |> upd(): r -> r

pub tor ifup1 { cn: i64 } -> i64
ifup1 = if(cn > 0)
| then
    |> std/grid:stored { ST[6].v: 0 }
    |> upddim(): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor upddim {} -> i64
upddim = if(ST[6].v >= 8)
| then -> 0
| else
    |> idv(v: ST[4].v * 8 + ST[6].v): cb
    |> idf(v: @as(f64, @floatFromInt(CNT[@as(usize, @intCast(ST[4].v))].v))): cf
    |> idf(v: SUMC[@as(usize, @intCast(cb))].v / cf): nx
    |> std/grid:stored { CENT[@as(usize, @intCast(cb))].v: nx, ST[6].v: ST[6].v + 1 }
    |> upddim(): r -> r

// ack{i}: checksum over assign
pub tor ack { i: i64, c: i64 } -> i64
ack = if(i >= 8192)
| then -> c
| else
    |> idv(v: @rem(c * 31 + ASSIGN[@as(usize, @intCast(i))].v + 1, 1000000007)): nc
    |> ack(i: i + 1, c: nc): r -> r

std/grid:stored { ST[11].v: 0 }
|> gtc(c: 0): _
|> pts(i: 0): _
|> centi(c: 0): _
|> iter(it: 0): _
|> ack(i: 0, c: 0): ac
|> std/io:print.ln("{{ ac:d }}")
|> idf(v: @floor(INER[0].v + 0.5)): fi
|> idv(v: @as(i64, @intFromFloat(fi))): r
|> std/io:print.ln("{{ r:d }}")

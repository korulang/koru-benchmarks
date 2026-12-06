import std/io
import std/grid

std/grid:new(RND, size: 17) { v: 0[i64] }
std/grid:new(ST, size: 20) { v: 0[i64] }
std/grid:new(F64, size: 8) { v: 0.0[f64] }
std/grid:new(X, size: 10000) { v: 0.0[f64] }
std/grid:new(Y, size: 10000) { v: 0.0[f64] }
std/grid:new(VAL, size: 50000) { v: 0.0[f64] }
std/grid:new(COL, size: 50000) { v: 0[i64] }
std/grid:new(ROW, size: 10001) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idf { v: f64 } -> f64
idf -> v

// ST: 0=idx_i 1=idx_j | 2=genx-i 3=genval-i 4=rep 5=rr 6=ii 7=end 8=rowr 9=step 10=j 11=ck-i
// F64: 0..3 rng scratch | 4=s 5=acc 6=total

pub tor rinit { il: i64 } -> i64
rinit = if(il >= 17)
| then -> 0
| else
    |> idv(v: ST[12].v * 9069): js
    |> idv(v: @divTrunc(js, 65536) + ST[13].v * 9069): j1n
    |> idv(v: @rem(j1n, 32768)): j1m
    |> idv(v: @rem(js, 65536)): j0n
    |> std/grid:stored { RND[@as(usize, @intCast(il))].v: j0n + 65536 * j1m, ST[12].v: j0n, ST[13].v: j1m }
    |> rinit(il: il + 1): q -> q

pub tor nd {} -> f64
nd = idv(v: RND[@as(usize, @intCast(ST[0].v))].v - RND[@as(usize, @intCast(ST[1].v))].v): k
    |> ifnd1(k): _
    |> nd3(): r -> r

pub tor ifnd1 { k: i64 } -> i64
ifnd1 = if(k < 0)
| then
    |> idv(v: k + 2147483647): kn
    |> std/grid:stored { RND[@as(usize, @intCast(ST[1].v))].v: kn, F64[3].v: @as(f64, @floatFromInt(kn)) }
    |> ifnd2(): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { RND[@as(usize, @intCast(ST[1].v))].v: k, F64[3].v: @as(f64, @floatFromInt(k)) }
    |> ifnd2(): _
    |> ret0(): _ -> 0

pub tor ifnd2 {} -> i64
ifnd2 = idv(v: ST[0].v): ii
    |> ifnd2a(ii): _
    |> idv(v: ST[1].v): jj
    |> ifnd2b(jj): _
    |> ret0(): _ -> 0

pub tor ifnd2a { ii: i64 } -> i64
ifnd2a = if(ii == 0)
| then
    |> std/grid:stored { ST[0].v: 16 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[0].v: ii - 1 }
    |> ret0(): _ -> 0

pub tor ifnd2b { jj: i64 } -> i64
ifnd2b = if(jj == 0)
| then
    |> std/grid:stored { ST[1].v: 16 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[1].v: jj - 1 }
    |> ret0(): _ -> 0

pub tor nd3 {} -> f64
nd3 = idf(v: F64[3].v / 2147483647.0): r -> r

// ---- fill X (10000 doubles); Y/ROW zero-init by grid default ----
pub tor genx { i: i64 } -> i64
genx = if(i >= 10000)
| then -> 0
| else
    |> nd(): xv
    |> std/grid:stored { X[@as(usize, @intCast(i))].v: xv, ST[2].v: i + 1 }
    |> genx(i: ST[2].v): q -> q

// ---- fill VAL (50000 doubles) ----
pub tor genval { i: i64 } -> i64
genval = if(i >= 50000)
| then -> 0
| else
    |> nd(): vv
    |> std/grid:stored { VAL[@as(usize, @intCast(i))].v: vv }
    |> genval(i: i + 1): q -> q

// ---- CSR build: row[r+1]=row[r]+5; col[row_r+j]=(j*step)%10000, step=max(1,r/5) ----
pub tor csr { r: i64 } -> i64
csr = if(r >= 10000)
| then -> 0
| else
    |> idv(v: ROW[@as(usize, @intCast(r))].v): rowr
    |> idv(v: rowr + 5): rown
    |> std/grid:stored { ROW[@as(usize, @intCast(r + 1))].v: rown, ST[8].v: rowr, ST[11].v: r }
    |> idv(v: @divTrunc(r, 5)): stp
    |> idv(v: if(stp < 1) 1 else stp): stpc
    |> std/grid:stored { ST[9].v: stpc, ST[10].v: 0 }
    |> csri(): _ -> 0

pub tor csri {} -> i64
csri = if(ST[10].v >= 5)
| then
    |> csr(r: ST[11].v + 1): q -> q
| else
    |> idv(v: @rem(ST[10].v * ST[9].v, 10000)): cv
    |> std/grid:stored { COL[@as(usize, @intCast(ST[8].v + ST[10].v))].v: cv, ST[10].v: ST[10].v + 1 }
    |> csri(): q -> q

// ---- SpMV: 500 reps ----
pub tor spmv { rep: i64 } -> i64
spmv = if(rep >= 500)
| then -> 0
| else
    |> std/grid:stored { F64[4].v: 0.0, ST[5].v: 0, ST[4].v: rep }
    |> rr(r: 0): _
    |> afterrr(): _ -> 0

pub tor rr { r: i64 } -> i64
rr = if(r >= 10000)
| then -> 0
| else
    |> std/grid:stored { F64[4].v: 0.0, ST[5].v: r, ST[6].v: ROW[@as(usize, @intCast(r))].v, ST[7].v: ROW[@as(usize, @intCast(r + 1))].v }
    |> iil(): _ -> 0

pub tor iil {} -> i64
iil = if(ST[6].v >= ST[7].v)
| then
    |> std/grid:stored { Y[@as(usize, @intCast(ST[5].v))].v: F64[4].v }
    |> rr(r: ST[5].v + 1): q -> q
| else
    |> idf(v: F64[4].v + X[@as(usize, @intCast(COL[@as(usize, @intCast(ST[6].v))].v))].v * VAL[@as(usize, @intCast(ST[6].v))].v): ns
    |> std/grid:stored { F64[4].v: ns, ST[6].v: ST[6].v + 1 }
    |> iil(): q -> q

pub tor afterrr {} -> i64
afterrr = idf(v: F64[5].v + Y[@as(usize, @intCast(@rem(ST[4].v, 10000)))].v): na
    |> std/grid:stored { F64[5].v: na }
    |> spmv(rep: ST[4].v + 1): q -> q

// ---- total = acc + sum(y); print floor(total*1000+0.5) ----
pub tor tot { i: i64 } -> i64
tot = if(i >= 10000)
| then -> 0
| else
    |> idf(v: F64[6].v + Y[@as(usize, @intCast(i))].v): nt
    |> std/grid:stored { F64[6].v: nt }
    |> tot(i: i + 1): q -> q

std/grid:stored { ST[0].v: 4, ST[1].v: 16, ST[12].v: 35473, ST[13].v: 1 }
|> rinit(il: 0): _
|> genx(i: 0): _
|> genval(i: 0): _
|> csr(r: 0): _
|> std/grid:stored { F64[5].v: 0.0, F64[6].v: 0.0 }
|> spmv(rep: 0): _
|> idf(v: F64[5].v): ta
|> std/grid:stored { F64[6].v: ta }
|> tot(i: 0): _
|> idv(v: @as(i64, @intFromFloat(@floor(F64[6].v * 1000.0 + 0.5)))): out
|> std/io:print.ln("{{ out:d }}")

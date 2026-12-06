import std/io
import std/grid

std/grid:new(A0, size: 10000) { v: 0.0[f64] }
std/grid:new(A, size: 10000) { v: 0.0[f64] }
std/grid:new(PIV, size: 100) { v: 0[i64] }
std/grid:new(RND, size: 17) { v: 0[i64] }
std/grid:new(ST, size: 24) { v: 0[i64] }
std/grid:new(F64, size: 4) { v: 0.0[f64] }
std/grid:new(ACC, size: 1) { v: 0.0[f64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idf { v: f64 } -> f64
idf -> v

// ST: 0=idx_i 1=idx_j 2=i 3=rep 4=j 5=jp 6=i2 7=k 8=ii 9=jj 10=ps 11=iloop 12=j0 13=j1 14=tmpi
// F64: 0=t(pivot max) 1=aii 2=recp 3=wsum-part

// ---- RNG init: jseed=101010 -> j0=35473 j1=1 (after even->odd fix 101009) ----
pub tor rinit { il: i64 } -> i64
rinit = if(il >= 17)
| then -> 0
| else
    // jseed = j0*9069 ; j1n = (jseed/65536 + j1*9069) % 32768 ; j0n = jseed % 65536
    |> idv(v: ST[12].v * 9069): js
    |> idv(v: @divTrunc(js, 65536) + ST[13].v * 9069): j1n
    |> idv(v: @rem(j1n, 32768)): j1m
    |> idv(v: @rem(js, 65536)): j0n
    |> std/grid:stored { RND[@as(usize, @intCast(il))].v: j0n + 65536 * j1m, ST[12].v: j0n, ST[13].v: j1m }
    |> rinit(il: il + 1): q -> q

// ---- next_double -> f64 ----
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

// ---- fill A0 with rng ----
pub tor fill { i: i64 } -> i64
fill = if(i >= 10000)
| then -> 0
| else
    |> nd(): x
    |> std/grid:stored { A0[@as(usize, @intCast(i))].v: x }
    |> fill(i: i + 1): q -> q

// ---- copy A0 -> A ----
pub tor cpa { i: i64 } -> i64
cpa = if(i >= 10000)
| then -> 0
| else
    |> idf(v: A0[@as(usize, @intCast(i))].v): x
    |> std/grid:stored { A[@as(usize, @intCast(i))].v: x }
    |> cpa(i: i + 1): q -> q

// ---- LU factorization: j loop via ST[4] ----
pub tor lu {} -> i64
lu = if(ST[4].v >= 100)
| then -> 0
| else
    // pivot search: jp=j, t=|a[j*n+j]|, scan i=j+1..99
    |> std/grid:stored { ST[5].v: ST[4].v, ST[6].v: ST[4].v + 1, F64[0].v: @abs(A[@as(usize, @intCast(ST[4].v * 100 + ST[4].v))].v) }
    |> pscan(): _
    // piv[j]=jp; swap rows if jp!=j
    |> std/grid:stored { PIV[@as(usize, @intCast(ST[4].v))].v: ST[5].v }
    |> ifsw(): _
    // if j<99: recp + scale col + update submatrix
    |> idv(v: ST[4].v): jj0
    |> iflu1(j: jj0): _
    |> std/grid:stored { ST[4].v: ST[4].v + 1 }
    |> lu(): q -> q

pub tor pscan {} -> i64
pscan = if(ST[6].v >= 100)
| then -> 0
| else
    // ab = |a[i2*n+j]| ; if ab > t: jp=i2, t=ab
    |> idf(v: @abs(A[@as(usize, @intCast(ST[6].v * 100 + ST[4].v))].v)): ab
    |> idf(v: F64[0].v): tt
    |> ifps1(ab, tt): _
    |> std/grid:stored { ST[6].v: ST[6].v + 1 }
    |> pscan(): q -> q

pub tor ifps1 { ab: f64, tt: f64 } -> i64
ifps1 = if(ab > tt)
| then
    |> std/grid:stored { ST[5].v: ST[6].v, F64[0].v: ab }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// row swap j<->jp over k=0..99
pub tor ifsw {} -> i64
ifsw = idv(v: ST[5].v): jp
    |> idv(v: ST[4].v): j
    |> ifsw1(j, jp): _
    |> ret0(): _ -> 0

pub tor ifsw1 { j: i64, jp: i64 } -> i64
ifsw1 = if(jp == j)
| then -> 0
| else
    |> std/grid:stored { ST[7].v: 0 }
    |> swp(j, jp): _
    |> ret0(): _ -> 0

pub tor swp { j: i64, jp: i64 } -> i64
swp = if(ST[7].v >= 100)
| then -> 0
| else
    |> idf(v: A[@as(usize, @intCast(j * 100 + ST[7].v))].v): x1
    |> idf(v: A[@as(usize, @intCast(jp * 100 + ST[7].v))].v): x2
    |> std/grid:stored { A[@as(usize, @intCast(j * 100 + ST[7].v))].v: x2, A[@as(usize, @intCast(jp * 100 + ST[7].v))].v: x1, ST[7].v: ST[7].v + 1 }
    |> swp(j, jp): q -> q

pub tor iflu1 { j: i64 } -> i64
iflu1 = if(j >= 99)
| then -> 0
| else
    // recp = 1/a[j*n+j]
    |> idf(v: 1.0 / A[@as(usize, @intCast(j * 100 + j))].v): rp
    |> std/grid:stored { F64[2].v: rp, ST[8].v: j + 1 }
    // scale column: k=j+1..99 a[k*n+j]*=recp
    |> std/grid:stored { ST[7].v: j + 1 }
    |> lusc(j): _
    // update: ii=j+1..99, jj=j+1..99
    |> std/grid:stored { ST[8].v: j + 1 }
    |> luu(j): _
    |> ret0(): _ -> 0

pub tor lusc { j: i64 } -> i64
lusc = if(ST[7].v >= 100)
| then -> 0
| else
    |> idf(v: A[@as(usize, @intCast(ST[7].v * 100 + j))].v * F64[2].v): nx
    |> std/grid:stored { A[@as(usize, @intCast(ST[7].v * 100 + j))].v: nx, ST[7].v: ST[7].v + 1 }
    |> lusc(j): q -> q

pub tor luu { j: i64 } -> i64
luu = if(ST[8].v >= 100)
| then -> 0
| else
    // aii = a[ii*n+j]
    |> idf(v: A[@as(usize, @intCast(ST[8].v * 100 + j))].v): aii
    |> std/grid:stored { F64[1].v: aii, ST[9].v: j + 1 }
    |> luuj(j): _
    |> std/grid:stored { ST[8].v: ST[8].v + 1 }
    |> luu(j): q -> q

pub tor luuj { j: i64 } -> i64
luuj = if(ST[9].v >= 100)
| then -> 0
| else
    // a[ii*n+jj] -= aii * a[j*n+jj]
    |> idf(v: A[@as(usize, @intCast(ST[8].v * 100 + ST[9].v))].v - F64[1].v * A[@as(usize, @intCast(j * 100 + ST[9].v))].v): nx
    |> std/grid:stored { A[@as(usize, @intCast(ST[8].v * 100 + ST[9].v))].v: nx, ST[9].v: ST[9].v + 1 }
    |> luuj(j): q -> q

// ---- checksum pass: lu_acc += sum|a| ; ps=sum piv ----
pub tor cks { i: i64 } -> i64
cks = if(i >= 10000)
| then -> 0
| else
    |> idf(v: ACC[0].v + @abs(A[@as(usize, @intCast(i))].v)): na
    |> std/grid:stored { ACC[0].v: na }
    |> cks(i: i + 1): q -> q

pub tor psc { i: i64 } -> i64
psc = if(i >= 100)
| then -> 0
| else
    |> idv(v: @rem(ST[10].v + PIV[@as(usize, @intCast(i))].v, 1000000007)): np
    |> std/grid:stored { ST[10].v: np }
    |> psc(i: i + 1): q -> q

pub tor rep { r: i64 } -> i64
rep = if(r >= 30)
| then -> 0
| else
    |> cpa(i: 0): _
    |> std/grid:stored { ST[4].v: 0 }
    |> lu(): _
    |> cks(i: 0): _
    |> std/grid:stored { ST[10].v: 0 }
    |> psc(i: 0): _
    // piv_chk = (piv_chk + ps) % mod — ST[10] now holds ps-sum mod; add into ST[11]? use ST[19]
    |> idv(v: @rem(ST[19].v + ST[10].v, 1000000007)): npc
    |> std/grid:stored { ST[19].v: npc }
    |> rep(r: r + 1): q -> q

// init: jseed even->odd: 101010->101009; j0=101009%65536, j1=101009/65536
std/grid:stored { ST[0].v: 4, ST[1].v: 16, ST[12].v: 35473, ST[13].v: 1 }
|> rinit(il: 0): _
|> fill(i: 0): _
|> rep(r: 0): _
|> idf(v: @floor(ACC[0].v * 100.0 + 0.5)): fa
|> idv(v: @as(i64, @intFromFloat(fa)) + ST[19].v): out
|> std/io:print.ln("{{ out:d }}")

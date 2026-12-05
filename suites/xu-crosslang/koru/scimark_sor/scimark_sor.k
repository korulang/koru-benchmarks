import std/io
import std/grid

std/grid:new(M, size: 17) { v: 0[i64] }
std/grid:new(II, size: 1) { v: 4[i64] }
std/grid:new(JJ, size: 1) { v: 16[i64] }
std/grid:new(G, size: 10000) { v: 0.0[f64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// init: seed=113 -> jseed=113 (odd, <m1); j0=113%65536=113 j1=113/65536=0
// iloop 17: jseed=j0*9069... wait k0=9069%65536=9069 k1=9069/65536=0
// jseed=j0*k0; j1=(jseed/65536 + j0*k1 + j1*k0)%(65536/2=32768); j0=jseed%65536
// m[i]=j0+m2*j1 ; m2=65536
// need j0,j1 in cells: use II/JJ? no — dedicated cells via grids J0,J1
std/grid:new(J0, size: 1) { v: 0[i64] }
std/grid:new(J1, size: 1) { v: 0[i64] }
std/grid:new(JS, size: 1) { v: 0[i64] }

pub tor initf { il: i64 } -> i64
initf = if(il >= 17)
| then -> 0
| else
    // jseed = j0 * k0(9069)
    |> idv(v: J0[0].v * 9069): js
    |> std/grid:stored { JS[0].v: js }
    // j1 = (js/65536 + j0*k1(0) + j1*k0(9069)) % 32768
    |> idv(v: @divTrunc(js, 65536) + J0[0].v * 0 + J1[0].v * 9069): t1
    |> idv(v: @rem(t1, 32768)): nj1
    // j0 = js % 65536
    |> idv(v: @rem(js, 65536)): nj0
    |> std/grid:stored { J1[0].v: nj1, J0[0].v: nj0 }
    // m[il] = j0 + 65536*j1
    |> idv(v: nj0 + 65536 * nj1): mv
    |> std/grid:stored { M[@as(usize, @intCast(il))].v: mv }
    |> initf(il: il + 1): r -> r

// next_double -> returns f64? need x,y as f64: k = m[ii]-m[jj]; if<0 k+=m1; swap; dm1*k
// store k into KD cell (i64), convert at use
std/grid:new(KD, size: 1) { v: 0[i64] }

pub tor nd { d: i64 } -> i64
nd = idv(v: M[@as(usize, @intCast(II[0].v))].v - M[@as(usize, @intCast(JJ[0].v))].v): k
    |> ifnd1(k): _
    |> ret0(): _ -> 0

pub tor ifnd1 { k: i64 } -> i64
ifnd1 = if(k < 0)
| then
    |> std/grid:stored { KD[0].v: k + 2147483647 }
    |> swapii(): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { KD[0].v: k }
    |> swapii(): _
    |> ret0(): _ -> 0

pub tor swapii {} -> i64
swapii = idv(v: II[0].v): ii
    |> std/grid:stored { M[@as(usize, @intCast(JJ[0].v))].v: KD[0].v }
    |> ifs1(ii): _
    |> ifs2(): _
    |> ret0(): _ -> 0

pub tor ifs1 { ii: i64 } -> i64
ifs1 = if(ii == 0)
| then
    |> std/grid:stored { II[0].v: 16 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { II[0].v: ii - 1 }
    |> ret0(): _ -> 0

pub tor ifs2 {} -> i64
ifs2 = idv(v: JJ[0].v): jj
    |> ifs3(jj): _
    |> ret0(): _ -> 0

pub tor ifs3 { jj: i64 } -> i64
ifs3 = if(jj == 0)
| then
    |> std/grid:stored { JJ[0].v: 16 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { JJ[0].v: jj - 1 }
    |> ret0(): _ -> 0

pub tor idf { v: f64 } -> f64
idf -> v

// ---- SOR: G[10000] f64, n=100, 500 sweeps, omega=1.25 ----
std/grid:new(TOT, size: 1) { v: 0.0[f64] }

// fillg{i}: G[i] = next_double()
pub tor fillg { i: i64 } -> i64
fillg = if(i >= 10000)
| then -> 0
| else
    |> nd(d: 0): _
    |> idf(v: @as(f64, @floatFromInt(KD[0].v)) * (1.0 / 2147483647.0)): x
    |> std/grid:stored { G[@as(usize, @intCast(i))].v: x }
    |> fillg(i: i + 1): r -> r

// sor cell map: ST reuse — need i,j,p: use dedicated cells
std/grid:new(SP, size: 4) { v: 0[i64] }  // 0=p 1=i 2=j 3=idx

// sweep{p}: i=1..98, j=1..98 in-place update
pub tor sweep { p: i64 } -> i64
sweep = if(p >= 500)
| then -> 0
| else
    |> std/grid:stored { SP[1].v: 1 }
    |> irow(p): _
    |> sweep(p: p + 1): r -> r

pub tor irow { p: i64 } -> i64
irow = if(SP[1].v >= 99)
| then -> 0
| else
    |> std/grid:stored { SP[2].v: 1 }
    |> jcol(p): _
    |> std/grid:stored { SP[1].v: SP[1].v + 1 }
    |> irow(p): r -> r

pub tor jcol { p: i64 } -> i64
jcol = if(SP[2].v >= 99)
| then -> 0
| else
    |> idv(v: SP[1].v * 100 + SP[2].v): idx
    |> idf(v: G[@as(usize, @intCast(idx - 100))].v): gup
    |> idf(v: G[@as(usize, @intCast(idx + 100))].v): gdn
    |> idf(v: G[@as(usize, @intCast(idx - 1))].v): gl
    |> idf(v: G[@as(usize, @intCast(idx + 1))].v): gr
    |> idf(v: G[@as(usize, @intCast(idx))].v): gc
    |> idf(v: 0.3125 * (gup + gdn + gl + gr) + (-0.25) * gc): nv
    |> std/grid:stored { G[@as(usize, @intCast(idx))].v: nv }
    |> std/grid:stored { SP[2].v: SP[2].v + 1 }
    |> jcol(p): r -> r

// total{i}: sum G
pub tor tot { i: i64, acc: f64 } -> f64
tot = if(i >= 10000)
| then -> acc
| else
    |> idf(v: acc + G[@as(usize, @intCast(i))].v): na
    |> tot(i: i + 1, acc: na): r -> r

// init: seed=101010 -> jseed odd already; j0=101010%65536, j1=101010/65536
std/grid:stored { J0[0].v: 35473, J1[0].v: 1 }
|> initf(il: 0): _
|> fillg(i: 0): _
|> sweep(p: 0): _
|> tot(i: 0, acc: 0.0): tf
|> idf(v: @floor(tf * 1000.0 + 0.5)): fi
|> idv(v: @as(i64, @intFromFloat(fi))): r
|> std/io:print.ln("{{ r:d }}")

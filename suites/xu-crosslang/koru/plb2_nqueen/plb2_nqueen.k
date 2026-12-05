import std/io
import std/grid

std/grid:new(L, size: 32) { v: 0[i64] }
std/grid:new(C, size: 32) { v: 0[i64] }
std/grid:new(R, size: 32) { v: 0[i64] }
std/grid:new(M, size: 32) { v: 0[i64] }
std/grid:new(ST, size: 8) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=k 1=cnt 2=y0(32767) 3=y 4=z
// nq{k}: bitmask n-queens solver, n=15
pub tor nq { k: i64 } -> i64
nq = if(k < 0)
| then -> ST[1].v
| else
    |> idv(v: M[@as(usize, @intCast(k))].v): y
    |> std/grid:stored { ST[3].v: y }
    |> ifny(k, y): _
    |> nq(k: ST[0].v): r -> r

pub tor ifny { k: i64, y: i64 } -> i64
ifny = if(y == 0)
| then
    |> std/grid:stored { ST[0].v: k - 1 }
    |> ret0(): _ -> 0
| else
    // z = y & -y ; m[k] = y - z
    |> idv(v: y & (0 - y)): z
    |> std/grid:stored { M[@as(usize, @intCast(k))].v: y - z, ST[4].v: z }
    |> ifnk(k, z): _
    |> ret0(): _ -> 0

pub tor ifnk { k: i64, z: i64 } -> i64
ifnk = if(k == 14)
| then
    // cnt += 1 ; loop continues with same k (m[k] already updated)
    |> std/grid:stored { ST[1].v: ST[1].v + 1 }
    |> ret0(): _ -> 0
| else
    // descend: k+1, l/c/r/m updates
    |> std/grid:stored { ST[0].v: k + 1 }
    |> idv(v: k + 1): nk
    |> idv(v: L[@as(usize, @intCast(k))].v | z): ol
    |> idv(v: (ol << 1) & 32767): nl
    |> std/grid:stored { L[@as(usize, @intCast(nk))].v: nl }
    |> idv(v: C[@as(usize, @intCast(k))].v | z): nc
    |> std/grid:stored { C[@as(usize, @intCast(nk))].v: nc }
    |> idv(v: (R[@as(usize, @intCast(k))].v | z) >> 1): nr
    |> std/grid:stored { R[@as(usize, @intCast(nk))].v: nr }
    |> idv(v: 32767 ^ (nl | nc | nr)): nm
    |> std/grid:stored { M[@as(usize, @intCast(nk))].v: nm }
    |> ret0(): _ -> 0

std/grid:stored { M[0].v: 32767, ST[0].v: 0 }
|> nq(k: 0): r
|> std/io:print.ln("{{ r:d }}")

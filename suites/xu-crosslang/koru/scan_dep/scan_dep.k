import std/io
import std/grid

std/grid:new(A, size: 4096) { v: 0[i64] }
std/grid:new(ST, size: 4) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=i 1=t
pub tor fill { i: i64 } -> i64
fill = if(i >= 4096)
| then -> 0
| else
    |> std/grid:stored { A[@as(usize, @intCast(i))].v: i & 1023 }
    |> fill(i: i + 1): r -> r

// inner{i,t}: a[i] += a[i-1]&1023 for i=1..4095
pub tor inner { i: i64, t: i64 } -> i64
inner = if(i >= 4096)
| then -> 0
| else
    |> idv(v: A[@as(usize, @intCast(i))].v + (A[@as(usize, @intCast(i - 1))].v & 1023)): nv
    |> std/grid:stored { A[@as(usize, @intCast(i))].v: nv }
    |> inner(i: i + 1, t): r -> r

pub tor outer { t: i64 } -> i64
outer = if(t >= 20000)
| then -> 0
| else
    |> inner(i: 1, t): _
    |> outer(t: t + 1): r -> r

fill(i: 0): _
|> outer(t: 0): _
|> idv(v: A[4095].v): r
|> std/io:print.ln("{{ r:d }}")

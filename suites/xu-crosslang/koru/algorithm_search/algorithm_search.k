import std/io
import std/grid

std/grid:new(A, size: 131072) { v: 0[i64] }
std/grid:new(ST, size: 8) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=i(fill) 1=q 2=total 3=lo 4=hi 5=mid 6=v
// fill: a[i]=i*3
pub tor fill { i: i64 } -> i64
fill = if(i >= 131072)
| then -> 0
| else
    |> std/grid:stored { A[@as(usize, @intCast(i))].v: i * 3 }
    |> fill(i: i + 1): r -> r

// lower_bound(v): first idx where a[idx]>=v, in [0,131072)
pub tor lb { lo: i64, hi: i64, v: i64 } -> i64
lb = if(lo >= hi)
| then -> lo
| else
    |> idv(v: @divTrunc(lo + hi, 2)): mid
    |> idv(v: A[@as(usize, @intCast(mid))].v): av
    |> iflb1(lo, hi, v, mid, av): r -> r

pub tor iflb1 { lo: i64, hi: i64, v: i64, mid: i64, av: i64 } -> i64
iflb1 = if(av < v)
| then
    |> lb(lo: mid + 1, hi, v): r -> r
| else
    |> lb(lo, hi: mid, v): r -> r

// qloop{q}: v=((q*1103515245+12345)&0x3FFFF)*3; total += lb(v)
pub tor qloop { q: i64, total: i64 } -> i64
qloop = if(q >= 4000000)
| then -> total
| else
    |> idv(v: ((q * 1103515245 + 12345) & 262143) * 3): v
    |> lb(lo: 0, hi: 131072, v): idx
    |> idv(v: total + idx): nt
    |> qloop(q: q + 1, total: nt): r -> r

fill(i: 0): _
|> qloop(q: 0, total: 0): r
|> std/io:print.ln("{{ r:d }}")

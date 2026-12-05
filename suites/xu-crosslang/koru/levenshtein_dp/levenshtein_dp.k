import std/io
import std/grid

std/grid:new(A, size: 256) { v: 0[i64] }
std/grid:new(BB, size: 256) { v: 0[i64] }
std/grid:new(DP, size: 512) { v: 0[i64] }
std/grid:new(ST, size: 8) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// ST: 0=rng 1=sum 2=ck 3=la 4=lb 5=ai 6=tmp
std/grid:stored { ST[0].v: 987654321 }

pub tor idvi { v: i64 } -> i64
idvi -> v

pub tor lcg { d: i64 } -> i64
lcg = idvi(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r
    |> std/grid:stored { ST[0].v: r }
    |> ret0(): _ -> 0

pub tor rnd { d: i64 } -> i64
rnd = lcg(d: 0): _
    |> idvi(v: ST[0].v): r -> r

pub tor fillA { i: i64, la: i64 } -> i64
fillA = if(i >= la)
| then -> 0
| else
    |> rnd(d: 0): _
    |> idvi(v: 97 + ((ST[0].v >> 16) & 7)): av
    |> std/grid:stored { A[@as(usize, @intCast(i))].v: av }
    |> fillA(i: i + 1, la): r -> r

pub tor fillB { i: i64, la: i64, lb: i64 } -> i64
fillB = if(i >= lb)
| then -> 0
| else
    |> rnd(d: 0): _
    |> idvi(v: @rem(ST[0].v, 5)): m
    |> ifb(i, la, lb, m): r -> r

pub tor ifb { i: i64, la: i64, lb: i64, m: i64 } -> i64
ifb = if(i < la)
| then
    |> ifb2(i, la, lb, m): r -> r
| else
    |> ifb3(i, la, lb): r -> r

pub tor ifb2 { i: i64, la: i64, lb: i64, m: i64 } -> i64
ifb2 = if(m == 0)
| then
    |> std/grid:stored { BB[@as(usize, @intCast(i))].v: A[@as(usize, @intCast(i))].v }
    |> fillB(i: i + 1, la, lb): r -> r
| else
    |> ifb4(i, la, lb): r -> r

pub tor ifb3 { i: i64, la: i64, lb: i64 } -> i64
ifb3 = idvi(v: 97 + ((ST[0].v >> 16) & 7)): bv
    |> std/grid:stored { BB[@as(usize, @intCast(i))].v: bv }
    |> fillB(i: i + 1, la, lb): r -> r

pub tor ifb4 { i: i64, la: i64, lb: i64 } -> i64
ifb4 = idvi(v: 97 + ((ST[0].v >> 16) & 7)): bv
    |> std/grid:stored { BB[@as(usize, @intCast(i))].v: bv }
    |> fillB(i: i + 1, la, lb): r -> r

pub tor dpinit { j: i64, lb: i64 } -> i64
dpinit = if(j > lb)
| then -> 0
| else
    |> std/grid:stored { DP[@as(usize, @intCast(j))].v: j }
    |> dpinit(j: j + 1, lb): r -> r

pub tor min2 { x: i64, y: i64 } -> i64
min2 = if(x < y)
| then -> x
| else -> y

pub tor jcell { i: i64, j: i64 } -> i64
jcell = idvi(v: @rem(i, 2)): par
    |> idvi(v: par * 256): cur
    |> idvi(v: 256 - cur): prev
    |> idvi(v: DP[@as(usize, @intCast(prev + j))].v + 1): d1
    |> idvi(v: DP[@as(usize, @intCast(cur + j - 1))].v + 1): d2
    |> costc(i, j, cur, prev, d1, d2): r -> r

pub tor costc { i: i64, j: i64, cur: i64, prev: i64, d1: i64, d2: i64 } -> i64
costc = idvi(v: @intFromBool(ST[5].v == BB[@as(usize, @intCast(j - 1))].v)): eq
    |> idvi(v: 1 - eq): cost
    |> idvi(v: DP[@as(usize, @intCast(prev + j - 1))].v + cost): d3
    |> min2(x: d1, y: d2): m1
    |> min2(x: m1, y: d3): best
    |> std/grid:stored { DP[@as(usize, @intCast(cur + j))].v: best }
    |> ret0(): _ -> 0

pub tor jrow { i: i64, j: i64 } -> i64
jrow = if(j > ST[4].v)
| then -> 0
| else
    |> jcell(i, j): _
    |> jrow(i, j: j + 1): r -> r

pub tor icell { i: i64 } -> i64
icell = if(i > ST[3].v)
| then -> 0
| else
    |> std/grid:stored { ST[5].v: A[@as(usize, @intCast(i - 1))].v }
    |> idvi(v: @rem(i, 2) * 256): cur
    |> std/grid:stored { DP[@as(usize, @intCast(cur))].v: i }
    |> jrow(i, j: 1): _
    |> icell(i: i + 1): r -> r

pub tor rnd2 { p: i64 } -> i64
rnd2 = lcg(d: 0): _
    |> idvi(v: 120 + @rem(ST[0].v, 100)): la
    |> std/grid:stored { ST[3].v: la }
    |> lcg(d: 0): _
    |> idvi(v: 120 + @rem(ST[0].v, 100)): lb
    |> std/grid:stored { ST[4].v: lb }
    |> fillA(i: 0, la): _
    |> fillB(i: 0, la, lb): _
    |> dpinit(j: 0, lb): _
    |> icell(i: 1): _
    |> fin(p): _
    |> ret0(): _ -> 0

pub tor fin { p: i64 } -> i64
fin = idvi(v: @rem(ST[3].v, 2) * 256 + ST[4].v): di
    |> idvi(v: DP[@as(usize, @intCast(di))].v): d
    |> idvi(v: ST[1].v + d): ns
    |> std/grid:stored { ST[1].v: ns }
    |> idvi(v: @rem(ST[2].v * 1000003 + d, 1000000007)): nc
    |> std/grid:stored { ST[2].v: nc }
    |> ret0(): _ -> 0

pub tor drv { p: i64 } -> i64
drv = if(p >= 400)
| then -> 0
| else
    |> rnd2(p): _
    |> drv(p: p + 1): r -> r

std/grid:stored { ST[1].v: 0, ST[2].v: 0 }
drv(p: 0): _
|> std/io:print.ln("{{ ST[1].v:d }}")
|> std/io:print.ln("{{ ST[2].v:d }}")

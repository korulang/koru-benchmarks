import std/io
import std/grid

std/grid:new(NXT, size: 65536) { v: 0[i64] }
std/grid:new(ST, size: 4) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=i(fill) 1=k 2=s(steps)
// fill: nxt[i] = ((i*7)+1) & 65535
pub tor fill { i: i64 } -> i64
fill = if(i >= 65536)
| then -> 0
| else
    |> std/grid:stored { NXT[@as(usize, @intCast(i))].v: ((i * 7) + 1) & 65535 }
    |> fill(i: i + 1): r -> r

// chase{s}: k = nxt[k]; s++ until 20000000
pub tor chase { s: i64, k: i64 } -> i64
chase = if(s >= 20000000)
| then -> k
| else
    |> idv(v: NXT[@as(usize, @intCast(k))].v): nk
    |> chase(s: s + 1, k: nk): r -> r

fill(i: 0): _
|> chase(s: 0, k: 0): r
|> std/io:print.ln("{{ r:d }}")

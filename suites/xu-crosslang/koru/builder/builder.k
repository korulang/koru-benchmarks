import std/io
import std/grid

std/grid:new(BUF, size: 100000) { v: 0[i64] }
std/grid:new(ST, size: 4) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=i 1=c(sum) 2=j
pub tor wr { i: i64 } -> i64
wr = if(i >= 100000)
| then -> 0
| else
    |> std/grid:stored { BUF[@as(usize, @intCast(i))].v: 48 + (i % 10) }
    |> wr(i: i + 1): r -> r

pub tor sum { j: i64, c: i64 } -> i64
sum = if(j >= 100000)
| then -> c
| else
    |> idv(v: c + BUF[@as(usize, @intCast(j))].v): nc
    |> sum(j: j + 1, c: nc): r -> r

wr(i: 0): _
|> sum(j: 0, c: 0): r
|> std/io:print.ln("{{ r:d }}")
|> std/io:print.ln("100000")

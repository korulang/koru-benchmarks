import std/io
import std/grid

std/grid:new(M, size: 200000) { v: 0[i64] }
std/grid:new(ACC, size: 1) { v: 0[i64] }

pub tor ins { i: i64 } -> i64
ins = if(i >= 200000)
| then -> 0
| else
    |> std/grid:stored { M[@as(usize, @intCast(i))].v: 1 }
    |> ins(i: i + 1): r -> r

pub tor acc { i: i64 } -> i64
acc = if(i >= 200000)
| then -> 0
| else
    |> std/grid:stored { ACC[0].v: ACC[0].v + M[@as(usize, @intCast(i))].v + i }
    |> acc(i: i + 1): r -> r

ins(i: 0): _
|> acc(i: 0): _
|> std/io:print.ln("{{ ACC[0].v:d }}")

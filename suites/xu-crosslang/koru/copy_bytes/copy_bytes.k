import std/io
import std/grid

std/grid:new(SRC, size: 1048576) { v: 0[i64] }
std/grid:new(DST, size: 1048576) { v: 0[i64] }
std/grid:new(ACC, size: 1) { v: 0[i64] }

pub tor fill { i: i64 } -> i64
fill = if(i >= 1048576)
| then -> 0
| else
    |> std/grid:stored { SRC[@as(usize, @intCast(i))].v: i & 1023, DST[@as(usize, @intCast(i))].v: i & 1023 }
    |> fill(i: i + 1): r -> r

pub tor cpy { i: i64, t: i64 } -> i64
cpy = if(i >= 1048576)
| then -> 0
| else
    |> std/grid:stored { DST[@as(usize, @intCast(i))].v: SRC[@as(usize, @intCast(i))].v }
    |> cpy(i: i + 1, t): r -> r

pub tor drv { t: i64 } -> i64
drv = if(t >= 80)
| then -> 0
| else
    |> cpy(i: 0, t): _
    |> drv(t: t + 1): r -> r

pub tor acc { j: i64 } -> i64
acc = if(j >= 1048576)
| then -> 0
| else
    |> std/grid:stored { ACC[0].v: ACC[0].v + DST[@as(usize, @intCast(j))].v }
    |> acc(j: j + 1): r -> r

fill(i: 0): _
|> drv(t: 0): _
|> acc(j: 0): _
|> std/io:print.ln("{{ ACC[0].v:d }}")

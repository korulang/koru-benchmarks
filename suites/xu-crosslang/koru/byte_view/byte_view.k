import std/io
import std/grid

std/grid:new(S, size: 100000) { b: 0[u8] }
std/grid:new(RES, size: 2) { v: 0[i64] }

pub tor fill { i: i64 } -> i64
fill = if(i >= 10000)
| then -> 0
| else
    |> std/grid:stored { S[@as(usize, @intCast(i * 10))].b: 48, S[@as(usize, @intCast(i * 10 + 1))].b: 49, S[@as(usize, @intCast(i * 10 + 2))].b: 50, S[@as(usize, @intCast(i * 10 + 3))].b: 51, S[@as(usize, @intCast(i * 10 + 4))].b: 52 }
    |> std/grid:stored { S[@as(usize, @intCast(i * 10 + 5))].b: 53, S[@as(usize, @intCast(i * 10 + 6))].b: 54, S[@as(usize, @intCast(i * 10 + 7))].b: 55, S[@as(usize, @intCast(i * 10 + 8))].b: 56, S[@as(usize, @intCast(i * 10 + 9))].b: 57 }
    |> fill(i: i + 1): r -> r

pub tor fbyte { p: i64, t: i64 } -> i64
fbyte = if(p >= 100000)
| then -> 0
| else
    |> ifb(t, p): r -> r

pub tor ifb { t: i64, p: i64 } -> i64
ifb = if(S[@as(usize, @intCast(p))].b == @as(u8, @intCast(t)))
| then
    |> std/grid:stored { RES[0].v: RES[0].v + 1 }
    |> fbyte(p: 999999, t): _
    |> ret0(): _ -> 0
| else
    |> fbyte(p: p + 1, t): r -> r

pub tor fsub5 { p: i64 } -> i64
fsub5 = if(p >= 99996)
| then -> 0
| else
    |> ifs5(p): r -> r

pub tor ifs5 { p: i64 } -> i64
ifs5 = if(S[@as(usize, @intCast(p))].b == 56)
| then
    |> chk1(p): r -> r
| else
    |> fsub5(p: p + 1): r -> r

pub tor chk1 { p: i64 } -> i64
chk1 = if(S[@as(usize, @intCast(p + 1))].b == 57)
| then
    |> chk2(p): r -> r
| else
    |> fsub5(p: p + 1): r -> r

pub tor chk2 { p: i64 } -> i64
chk2 = if(S[@as(usize, @intCast(p + 2))].b == 48)
| then
    |> chk3(p): r -> r
| else
    |> fsub5(p: p + 2): r -> r

pub tor chk3 { p: i64 } -> i64
chk3 = if(S[@as(usize, @intCast(p + 3))].b == 49)
| then
    |> chk4(p): r -> r
| else
    |> fsub5(p: p + 3): r -> r

pub tor chk4 { p: i64 } -> i64
chk4 = if(S[@as(usize, @intCast(p + 4))].b == 50)
| then
    |> std/grid:stored { RES[1].v: RES[1].v + 1 }
    |> fsub5(p: 999999): _
    |> ret0(): _ -> 0
| else
    |> fsub5(p: p + 4): r -> r

pub tor ret0 {} -> i64
ret0 -> 0

pub tor drv { k: i64 } -> i64
drv = if(k >= 20)
| then -> 0
| else
    |> fbyte(p: 0, t: 57): _
    |> fsub5(p: 0): _
    |> drv(k: k + 1): r -> r

fill(i: 0): _
|> drv(k: 0): _
|> std/io:print.ln("{{ RES[0].v + RES[1].v:d }}")
|> std/io:print.ln("{{ 100000:d }}")

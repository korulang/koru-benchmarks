import std/io
import std/grid
import std/store

std/grid:new(s, size: 1000000) { b: 0[u8] }
std/store:new(st) { c: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// fill — s[i] = '0' + (i%10)  ("0123456789" repeated 100000x)
pub tor fill { i: i64 } -> i64
fill = if(i >= 1000000)
| then -> 0
| else
    |> std/grid:stored { s[@as(usize, @intCast(i))].b: @as(u8, @intCast(48 + @rem(i, 10))) }
    |> fill(i: i + 1): q -> q

// csum — c += s[i]
pub tor csum { i: i64 } -> i64
csum = if(i >= 1000000)
| then -> 0
| else
    |> idv2(v: @rem(st.c + @as(i64, @intCast(s[@as(usize, @intCast(i))].b)), 1000000007)): nc
    |> std/store:stored { st.c: nc }
    |> csum(i: i + 1): q -> q

pub tor idv2 { v: i64 } -> i64
idv2 -> v

fill(i: 0): _
|> csum(i: 0): _
|> std/io:print.ln("{{ st.c:d }}")
|> std/io:print.ln("1000000")

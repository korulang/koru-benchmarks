import std/io
import std/grid
import std/store
std/grid:new(a, size: 2000000) { v: 0[i64] }
std/store:new(st) { s: 0[i64] }
pub tor ret0 {} -> i64
ret0 -> 0
pub tor fill { i: i64 } -> i64
fill = if(i >= 2000000)
| then -> 0
| else
    |> std/grid:stored { a[@as(usize, @intCast(i))].v: i }
    |> fill(i: i + 1): q -> q
pub tor csum { i: i64 } -> i64
csum = if(i >= 2000000)
| then -> 0
| else
    |> idv(v: @rem(st.s + @rem(a[@as(usize, @intCast(i))].v, 8), 1000000007)): ns
    |> std/store:stored { st.s: ns }
    |> csum(i: i + 1): q -> q
pub tor idv { v: i64 } -> i64
idv -> v
fill(i: 0): _
|> csum(i: 0): _
|> std/io:print.ln("{{ st.s:d }}")

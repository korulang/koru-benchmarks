import std/io
import std/grid
import std/store
std/grid:new(a, size: 2000000) { v: 0[i64] }
std/store:new(st) { s: 0[i64] }
pub tor ret0 {} -> i64
ret0 -> 0

for(0..2000000)
! each i
    |> std/grid:stored { a[@as(usize, @intCast(i))].v: @as(i64, @intCast(i)) }
| done
|> for(0..2000000)
    ! each j
        |> idv(v: st.s + (a[@as(usize, @intCast(j))].v & 7)): ns
        |> std/store:stored { st.s: ns }
    | done
    |> std/io:print.ln("{{ st.s:d }}")

pub tor idv { v: i64 } -> i64
idv -> v

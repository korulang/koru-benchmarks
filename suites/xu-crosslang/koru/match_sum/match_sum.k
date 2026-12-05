import std/io
import std/grid
import std/store
std/grid:new(matchv, size: 8) { v: 0[i64] }
std/store:new(st) { s: 0[i64], i: 0[i64] }
pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
std/grid:stored { matchv[0].v: 1 }
std/grid:stored { matchv[1].v: 3 }
std/grid:stored { matchv[2].v: 5 }
std/grid:stored { matchv[3].v: 7 }
std/grid:stored { matchv[4].v: 11 }
std/grid:stored { matchv[5].v: 13 }
std/grid:stored { matchv[6].v: 17 }
std/grid:stored { matchv[7].v: 19 }
for(0..24000000)
! each _
    |> step(): _
| done
std/io:print.ln("{{ st.s:d }}")
std/io:print.ln("{{ st.i:d }}")
pub tor step {} -> i64
step = idv(v: @rem(st.s + matchv[@as(usize, @intCast(@rem(st.i, 8)))].v, 1000000007)): ns
    |> std/store:stored { st.s: ns, st.i: st.i + 1 }
    |> ret0(): _ -> 0

import std/io
import std/store
std/store:new(st) { s: 0[i64], i: 0[i64] }
pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
for(0..8000000)
! each _
    |> step(): _
| done
std/io:print.ln("{{ st.s:d }}")
pub tor step {} -> i64
step = idv(v: @rem(st.s + 1 + 3 * @rem(st.i, 2), 1000000007)): ns
    |> std/store:stored { st.s: ns, st.i: st.i + 1 }
    |> ret0(): _ -> 0

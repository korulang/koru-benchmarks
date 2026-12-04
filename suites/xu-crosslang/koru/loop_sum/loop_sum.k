// loop_sum — tight integer loop: s += i & 1023 for i in [0, 50_000_000).
// Faithful port of xu-bench tests/bench/loop_sum.xu (oracle 25574942656).
// i & 1023 == i mod 1024 for i >= 0 — same naive algorithm, same trip count.
import std/io

capture { acc: 0[i64] }
! as a |> for(0..50000000)
    ! each i |> captured { acc: a.acc + @mod(@as(i64, @intCast(i)), 1024) }
| captured r |> std/io:print.ln("{{ r.acc:d }}")

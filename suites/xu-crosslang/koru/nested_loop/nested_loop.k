// nested_loop — s += (i*j) & 1023 over i,j in [0,8000)^2 (64M pairs).
// Faithful port of xu-bench tests/bench/nested_loop.xu (oracle 32572980224).
// (i*j) & 1023 == (i*j) mod 1024 for non-negative products.
import std/io

pub tor row-sum { i: i64 } -> i64

row-sum = capture { inner: 0[i64] }
    ! as b |> for(0..8000)
        ! each j |> captured { inner: b.inner + @mod(i * @as(i64, @intCast(j)), 1024) }
    | captured r -> r.inner

capture { acc: 0[i64] }
! as a |> for(0..8000)
    ! each i |> row-sum(i: @as(i64, @intCast(i))): s |> captured { acc: a.acc + s }
| captured r |> std/io:print.ln("{{ r.acc:d }}")

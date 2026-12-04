// f64_sum — f64 ALU: s += f64(i & 1023) for i in [0, 20_000_000), print int(s).
// Faithful port of xu-bench tests/bench/f64_sum.xu (oracle 10229901696).
import std/io

pub tor as-int { x: f64 } -> i64
as-int -> @as(i64, @intFromFloat(x))

capture { acc: 0.0[f64] }
! as a |> for(0..20000000)
    ! each i |> captured { acc: a.acc + @as(f64, @floatFromInt(@mod(@as(i64, @intCast(i)), 1024))) }
| captured r |> as-int(x: r.acc): v |> std/io:print.ln("{{ v:d }}")

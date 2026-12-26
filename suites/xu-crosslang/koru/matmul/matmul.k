// matmul — naive i64 matmul, flat row-major, N=250, checksum = sum(C).
// Faithful port of xu-bench tests/bench/matmul.xu (oracle 4092083497262).
//
// Faithfulness notes:
// - Xu `[]int` x3 -> three std/grid of 62500 i64; c zeroed by grid:new,
//   matching push(0). Same flat shape as the C/Rust/Go ports.
// - Fill (i*31+j*7) & 1023 -> @mod(...,1024): identical for non-negative
//   operands; same for (i*17+j*13) & 1023.
// - Loop vars i,k stashed into capture fields ci/ck before inner for —
//   nested for-steps cannot see outer `each` bindings (measured KORU100).
// - i-k-j nest order kept; aik re-read per j (reference hoists it —
//   noted perf gap candidate, not semantic).
import std/io
import std/grid

std/grid:new(xa, size: 62500) { v: 0[i64] }
std/grid:new(xb, size: 62500) { v: 0[i64] }
std/grid:new(xc, size: 62500) { v: 0[i64] }

capture { ci: 0[i64], jv: 0[i64] }
! as f |> for(0..250)
    ! each i |> captured { ci: @as(i64, @intCast(i)) }
        |> for(0..250)
            ! each j |> captured { jv: @as(i64, @intCast(j)) }
                |> std/grid:stored { xa[(@as(usize, @intCast(f.ci)) * 250 + @as(usize, @intCast(f.jv)))].v: @mod(f.ci * 31 + f.jv * 7, 1024) }: _
                |> std/grid:stored { xb[(@as(usize, @intCast(f.ci)) * 250 + @as(usize, @intCast(f.jv)))].v: @mod(f.ci * 17 + f.jv * 13, 1024) }: _

capture { ci: 0[i64], ck: 0[i64], cj: 0[i64] }
! as f0 |> for(0..250)
    ! each i |> captured { ci: @as(i64, @intCast(i)) }
        |> for(0..250)
            ! each k |> captured { ck: @as(i64, @intCast(k)) }
                |> for(0..250)
                    ! each j |> captured { cj: @as(i64, @intCast(j)) }
                        |> std/grid:stored {
                            xc[(@as(usize, @intCast(f0.ci)) * 250 + @as(usize, @intCast(f0.cj)))].v:
                                xc[(@as(usize, @intCast(f0.ci)) * 250 + @as(usize, @intCast(f0.cj)))].v
                                + xa[(@as(usize, @intCast(f0.ci)) * 250 + @as(usize, @intCast(f0.ck)))].v
                                * xb[(@as(usize, @intCast(f0.ck)) * 250 + @as(usize, @intCast(f0.cj)))].v
                        }: _


capture { s: 0[i64] }
! as a |> for(0..62500)
    ! each t |> captured { s: a.s + xc[@as(usize, @intCast(t))].v }
| captured r |> std/io:print.ln("{{ r.s:d }}")

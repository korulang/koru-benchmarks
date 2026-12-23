// primes-sieve — 8-way parallel slice port: each worker owns a private
// 62.5 kbit slice of the odds-only field, cleared + re-marked per pass
// (the 2112 faithful=no shape), with prime discovery hoisted to a tiny
// 512-bit field sieved ONCE per worker instead of rediscovered 600x.
// Partition is [0,500000) into 8 x 62500-bit chunks; worker 0's chunk
// includes bit 0 (never marked) which reproduces the serial +1/pass.
// mark-slice computes each prime's first in-range AP position
// (from0 + ceil((lo-from0)/p)*p) and skips calls whose p^2 starts above
// the slice — every construct is pinned surface ([parallel]for, capture,
// *std/field:Field<field> borrow params, std/field:clear).
// Oracle: 600 * 78498 = 47098800.
import std/io
import std/field

const { sieve_bits: 500000 }
const { prime_bits: 512 }
const { pass_count: 600 }
const { workers: 8 }

pub tor finish { x: i64 } -> i64
finish = if(x >= 0)
| then -> x
| else -> 0

// mark prime j's AP positions inside [lo, hi): first mark >= lo is
// from0 + ceil(max(0, lo-from0)/p)*p; empty iff from0 >= hi (p < range).
pub tor mark-slice { f: *std/field:Field<field>, j: usize, lo: usize, hi: usize }

mark-slice = if(2 * j * (j + 1) < hi)
| then |> std/field:mark-multiples(f,
    from: @as(usize, @intCast(@as(i64, @intCast(2 * j * (j + 1))) + @divTrunc(@max(@as(i64, @intCast(lo)) - @as(i64, @intCast(2 * j * (j + 1))), 0) + @as(i64, @intCast(2 * j + 1)) - 1, @as(i64, @intCast(2 * j + 1))) * @as(i64, @intCast(2 * j + 1)))),
    stride: 2 * j + 1,
    limit: hi - 1)

// sieve the 512-bit discovery field once: only primes <= 31 mark bits < 500.
pub tor sieve-primes { lf: *std/field:Field<field> } -> i64

sieve-primes = for(1..16)
    ! each i |> std/field:test(f: lf, i): pv |> if(pv == 0)
        | then |> std/field:mark-multiples(f: lf, from: 2 * i * (i + 1), stride: 2 * i + 1, limit: 499)
    | done |> finish(x: 0)

pub tor sw-tick { passes: i64, acc: i64 }
| live { passes: i64, acc: i64 }
| expired i64

sw-tick = if(passes < pass_count)
| then => live { passes, acc }
| else => expired acc

// one worker's whole job: clear + slice-mark + count, pass_count times.
pub tor sw-run { w: usize, lo: usize, hi: usize, f: *std/field:Field<field>, lf: *std/field:Field<field> } -> i64

sw-run = #L sw-tick(passes: 0, acc: 0)
| live l |> std/field:clear(f) |> for(1..500)
    ! each j |> std/field:test(f: lf, i: j): qv |> if(qv == 0)
        | then |> mark-slice(f, j, lo, hi)
    | done |> std/field:count-zeros(f, lo, hi): c
        |> @L(passes: l.passes + 1, acc: l.acc + c)
| expired e -> e

pub tor sieve-main { w: usize, lf: *std/field:Field<field> } -> i64

sieve-main = std/field:new(bits: sieve_bits)
| field f |> sw-run(w, lo: ((w * sieve_bits) / workers), hi: (((w + 1) * sieve_bits) / workers), f, lf): total
    |> std/field:free(f)
    |> finish(x: total)

pub tor sieve-slice { w: usize } -> i64

sieve-slice = std/field:new(bits: prime_bits)
| field lf |> sieve-primes(lf): _
    |> sieve-main(w, lf): r
    |> std/field:free(f: lf)
    |> finish(x: r)

capture { acc: 0[i64] }
! as a |> [parallel]for(0..workers)
    ! each w |> sieve-slice(w): c
        |> captured { acc: a.acc + c }
| captured r |> std/io:print.ln("{{ r.acc:d }}")

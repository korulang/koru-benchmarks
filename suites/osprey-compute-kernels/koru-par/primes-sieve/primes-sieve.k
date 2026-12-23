// primes-sieve — pass-parallel port: partition the 600 PASSES across 8
// workers ([parallel]for + capture). Each worker owns a private
// full-range 500 kbit field, cleared + re-marked for its 75-pass share,
// with prime discovery hoisted to a 512-bit field sieved ONCE per worker
// (the faithful=no reuse shape, 2112_prime_sieve_reuse_loop) instead of
// rediscovered every pass. Call count matches the serial entry exactly —
// ~165 mark-multiples calls x 75 passes x 8 workers = 600 x 165 — only
// the pass loop is split; there is no slice math anywhere. The +1 per
// pass accounts for 2, which count-zeros over [1,500000) never sees.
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

// sieve the 512-bit discovery field once: only primes <= 31 mark bits < 500.
pub tor sieve-primes { lf: *std/field:Field<field> } -> i64

sieve-primes = for(1..16)
    ! each i |> std/field:test(f: lf, i): pv |> if(pv == 0)
        | then |> std/field:mark-multiples(f: lf, from: 2 * i * (i + 1), stride: 2 * i + 1, limit: 499)
    | done |> finish(x: 0)

pub tor pw-tick { passes: i64, acc: i64 }
| live { passes: i64, acc: i64 }
| expired i64

pw-tick = if(passes < pass_count / workers)
| then => live { passes, acc }
| else => expired acc

// one worker: its share of full-range sieve passes on a private field.
pub tor pw-run { f: *std/field:Field<field>, lf: *std/field:Field<field> } -> i64

pw-run = #L pw-tick(passes: 0, acc: 0)
| live l |> std/field:clear(f) |> for(1..500)
    ! each j |> std/field:test(f: lf, i: j): qv |> if(qv == 0)
        | then |> std/field:mark-multiples(f, from: 2 * j * (j + 1), stride: 2 * j + 1, limit: 499999)
    | done |> std/field:count-zeros(f, lo: 1, hi: 500000): c
        |> @L(passes: l.passes + 1, acc: l.acc + c + 1)
| expired e -> e

pub tor sieve-worker { lf: *std/field:Field<field> } -> i64

sieve-worker = std/field:new(bits: sieve_bits)
| field f |> pw-run(f, lf): total
    |> std/field:free(f)
    |> finish(x: total)

pub tor sieve-slice { w: usize } -> i64

sieve-slice = std/field:new(bits: prime_bits)
| field lf |> sieve-primes(lf): _
    |> sieve-worker(lf): r
    |> std/field:free(f: lf)
    |> finish(x: r)

capture { acc: 0[i64] }
! as a |> [parallel]for(0..workers)
    ! each w |> sieve-slice(w): c
        |> captured { acc: a.acc + c }
| captured r |> std/io:print.ln("{{ r.acc:d }}")

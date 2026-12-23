// primes-sieve — expert-tier kernel: every language fields its BEST sieve,
// disclosed via comparator labels (not the faithful trial-division port —
// that row already exists as `primes`). Koru's entry is std/field surface
// code: odds-only bit field, mark-multiples transform, count-zeros popcount.
// The excellence is compiled, not written — ~35 lines of obvious Koru that
// emits the same class of machine code as the drag-race entry that beat
// hand-tuned Rust and Zig (see /blog/a-35-line-prime-sieve-beats-rust).
//
// Workload: `passes` independent sieves of `sieve_bits` odd positions
// (bit b = odd number 2b+1, covering odds below 2*sieve_bits), each pass
// allocating and freeing its field — the faithful=yes drag-race discipline.
// Prints the summed prime count across all passes; oracle = passes * 78498
// (pi(1,000,000) = 78,498, primes <= 2*500000).
import std/io
import std/field

const { sieve_bits: 500000 }
const { pass_count: 600 }

pub tor tick { limit: i64, passes: i64, acc: i64 }
| live { limit: i64, passes: i64, acc: i64 }
| expired i64

tick = if(passes < limit)
| then => live { limit, passes, acc }
| else => expired acc

pub tor run { limit: i64 } -> i64

run = #L tick(limit, passes: 0, acc: 0)
| live l |> std/field:new(bits: sieve_bits)
    | field f |> for(1..500)
        ! each i |> std/field:test(f, i): pv |> if(pv == 0)
            | then |> std/field:mark-multiples(f, from: 2 * i * (i + 1), stride: 2 * i + 1, limit: sieve_bits - 1)
        | done |> std/field:count-zeros(f, lo: 1, hi: sieve_bits): c
            |> std/field:free(f)
            |> @L(l.limit, passes: l.passes + 1, acc: l.acc + c + 1)
| expired e -> e

run(limit: pass_count): total |> std/io:print.ln("{{ total:d }}")

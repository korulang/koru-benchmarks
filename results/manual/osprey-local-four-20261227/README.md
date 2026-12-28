# Local Osprey investigation, 27 December 2026

Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902`, including the parallel coins fix, and koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, both dirty. Apple M2 Pro, arm64, Zig 0.15.2 ReleaseFast. [All 17 comparisons](comparisons.tsv) and [samples, probe sources and checks](evidence.tar.gz).

Each comparison rotates four processes for 40 rounds using scripts/perf_closer.py with 0 and a newline on stdin. Every invocation checks the expected output. Intervals account for differences between identical copies. Times are whole-process medians in ms, including startup. A ratio below 1 favors the first entry. These diagnostic runs leave the main boards unchanged.

## Josephus

Ordinary Koru and both GCC and Clang take about 37.6 ms. Each uses a signed division and multiply-subtract for the remainder in the inner loop. A scratch edit of emitted Zig reduced 37.61 ms to 15.44 ms. The candidate uses compare, select and subtract. Its output agreed with the reference at every one of 9,999,999 steps.

Before step i the previous remainder is between 0 and i − 2. Adding 7 gives at most i + 5, below 2i once i ≥ 6. A single conditional subtraction then suffices. Earlier steps still need the remainder. Any compiler optimization must establish the initial bound, successive divisors, nonnegative operands, invariant step and absence of overflow. The probe tested this specific recurrence.

## Primes

Serial trial division measured 9.37 ms vs Clang 9.45 ms (unresolved) and 9.25 ms vs GCC 7.96 ms (GCC faster). Parallel trial division took 4.12 ms vs expert C's 2.63 ms. Expert C uses a wheel sieve. A scratch copy of the existing Koru std/field sieve used 100,000 odd positions, indices 1 through 223, and one pass, matching the original limit of 200,000. It returned 17,984 and measured 2.42 ms vs expert C 2.40 ms. The ratio interval of 0.94–1.10 leaves the difference unresolved. This is a separate algorithm comparison. Startup is included.

## Tak

Koru took 23.45 ms vs parallel Bend 52.63 ms, and 23.55 ms vs GCC 27.78 ms. The annotated Koru variant took 44.96 ms vs 23.61 ms unannotated. Removing the three marks leaves identical source. The marked code emits synchronous recursive calls with no worker dispatch. In src/emitter_helpers.zig, the flat recursion path declines marked continuations near line 19270 and the fork path declines permuted self-calls near 13392. The Linux Bend comparison varied by run order. These Mac results apply locally.

## Ackermann

Ordinary Koru took 24.26 ms vs GCC 30.21 ms, and 24.37 ms vs Clang 133.17 ms. The scratch Zig probe branches between the completion sentinel and the single known continuation, replacing an indirect return. It took 22.19 ms vs 24.17 ms. Checked all 44 combinations of m from 0 to 3 and n from 0 to 10 against the corresponding closed forms. A general optimization would have to prove that the set of return targets is exactly those two.

Both emitted Zig baselines were rebuilt with the same flags as their probes. Their instruction sections matched the corresponding locally built Koru executables. No compiler change was made. The archive includes the exact baseline and probe Zig files, the Koru sieve source and the validation script.

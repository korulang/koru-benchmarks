# Osprey on Hetzner, 27 December 2026

Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902` and koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, both with local changes. The evidence archive includes source hashes, the compiler diff and the runner used. The Koru build includes the worklist input fix for parallel coins. This is a Linux x86-64 board, separate from the Apple Silicon measurements.

**Koru recorded the lowest geomean across the 22 common kernels.** All 354 supplied entries passed the output checks on Linux and were timed. The expert sieve is the 23rd kernel and is reported separately.

[Per-kernel comparison](comparison.tsv) · [All 354 timings](timings.tsv) · [Interleaved checks](interleaved.tsv) · [Machine-readable board](board.json) · [Evidence archive](evidence.tar.gz)

## Whole-process times

Geometric means in milliseconds. Lower is faster. For each kernel the best-variant calculation selects the smallest arithmetic mean in each language. It allows parallel implementations and compiler optimizations. The median column repeats the selection with per-process medians to test sensitivity to outliers. C3 and Mojo have 4 and 19 entries respectively, so neither has a 22-kernel score.

| Entry | Mean-based | Median-based |
|---|---:|---:|
| Koru best | 4.20 | 4.12 |
| Koru ordinary serial | 11.77 | 12.10 |
| C best | 19.20 | 18.53 |
| Expert C | 21.56 | 20.91 |
| GCC -O3 | 28.61 | 27.40 |
| Bend best | 28.77 | 28.39 |
| Clang -O3 | 32.12 | 30.04 |
| Odin | 35.14 | 32.36 |
| Rust | 35.55 | 33.66 |
| Blood | 36.07 | 34.13 |
| Osprey | 56.25 | 53.12 |
| Haskell | 56.56 | 55.45 |
| OCaml | 41.91 | 39.28 |

Koru had the lower mean on 18 of 22 against best C, 16 against GCC when restricted to ordinary serial Koru, and 17 against Clang on the same basis. These counts use point estimates. Koru best includes serial, fold, parallel, arena and hoist. C best includes GCC and Clang, the expert ports, the reusable arena and the string map. Bend best includes the base, parallel and idiomatic variants. The board counts whole-program optimizations. Some entries differ in data structures, allocation, threading or algorithm. See the comparison labels in board.json.

- Binary trees took 322.17 ms for ordinary Koru and 308.84 ms for GCC -O3. Both serial and parallel Koru performed 19,659,600 allocations and frees in separate instrumented checks. The arena performed 1,200 builds and traversals. The compiler hoisted the invariant construction in the hoist variant, taking 2.79 ms for a program that builds one tree. Excluding that variant gives Koru 4.78 ms overall.
- The generated Koru code uses memoization for coins and simplifies the recursion in fib and hanoi. Whole-process times include startup. These results characterize the supplied programs and inputs.
- The four lower C means were on ackermann, josephus, primes and tak. On primes, expert C uses a wheel sieve while the Koru entry uses trial division. On the separate primes-sieve workload, parallel Koru took 19.29 ms against 175.34 ms for expert C. Input sizes and algorithms differ between these two rows.

## Protocol

One dedicated-vCPU CCX43 in Helsinki, 16 vCPUs, AMD EPYC Milan, Ubuntu 24.04.5. Zig 0.15.2 ReleaseFast. Built directly on the host. The temporary runner used the repository's build commands with an explicit field including parallel Bend. Osprey 0.11.0 accepts the unchanged sources. The newer 0.51.2 rejected tak. Two expert C sieve entries required linking libm. Blood 0.0.19 and Bend 2.0.41. Full tool versions appear in board.json.

All binaries were built and checked before timing. Each had to exit successfully and match the expected output after trimming surrounding whitespace, with stdin set to 0 followed by newline. The four tree probes ran on untimed copies. Hyperfine 1.19.0 ran without a shell, with 3 warmups and at least 10 runs per binary. One-minute load was 0.96 at the start and 1.71 at the end. Linux reported zero CPU steal time during the timed sweep. All 354 raw sample files were checked for successful exits and agreement with the reported means.

## Interleaved validation

We repeated the comparisons with the executables chosen by the main sweep, fixing those choices before the repeats. The project's perf_closer.py ran 24 rotating rounds, with two identical copies of each program, the same 0 input and an output check on every run. Its interval includes the noise observed between identical copies. An interval crossing a time ratio of 1 is unresolved.

| Comparison | Koru faster | C faster | Unresolved | Koru median geomean | C median geomean |
|---|---:|---:|---:|---:|---:|
| Best variants from sweep | 17 | 1 | 4 | 5.60 ms | 21.53 ms |
| Serial vs GCC -O3 | 10 | 1 | 11 | 11.96 ms | 29.24 ms |

The geomeans include all 22 shared kernels, even unresolved rows. In the first comparison C's clear win was primes. Ackermann, josephus, tak and textstats were unresolved. In the second comparison GCC's clear win was factorial. Timings from separate protocols stay separate.

**Tak was sensitive to run order.** The main sweep favored parallel Bend (22.32 ms mean) over ordinary Koru (37.72 ms). An alternating 40-round check found 20.93 ms for Koru and 38.49 ms for parallel Bend with empty stdin. The 24-round check with the board's 0 input found 20.85 ms and 37.44 ms respectively. Both programs take fixed arguments. The reversal makes a general claim about the winner unreliable. The Koru entry marked parallel emitted synchronous calls.

The server was created at 20:21:15 UTC and deletion was confirmed by 20:53:59 UTC. The project price API quoted USD 0.553875 gross per hour plus USD 0.00125 for IPv4, about USD 0.56 for the first hour. This is an estimate.

The evidence archive contains the original Hyperfine samples, command logs, compiler diff, source manifest, input and timing checks, generated code for selected kernels and the interleaved results. The initial peer build log includes the two link failures. The retry log and proof.tsv show the final passing entries. The input local.tsv records the earlier Mac coverage and serves only to select ports.

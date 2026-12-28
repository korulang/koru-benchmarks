# Local Osprey board, 28 December 2026

Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902` and koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, both with local changes. Apple M2 Pro, 12 CPUs, Darwin arm64. The snapshot includes the coins worklist fix and the Josephus, Tak and Ackermann optimizations.

**All 354 entries built, passed their output checks and were timed, including all 41 Koru entries.** Koru's best-variant geomean was 3.76 ms across the 22 shared kernels. C was next at 13.39 ms. Koru had the lower mean in 18 of 22 comparisons. The separate primes-sieve row has fewer ports and does not enter the geomeans.

[All Koru entries and changes from 27 December](koru.tsv) · [All timings](timings.tsv) · [Kernel comparisons](comparison.tsv) · [Geomeans](geomeans.tsv) · [Interleaved checks](interleaved.tsv) · [Final board](board.json) · [Evidence](evidence.tar.gz)

## Whole-process geomeans

Each kernel has equal weight. For each group, select the lowest mean among its supplied implementations per kernel, then take the geometric mean. The sensitivity column repeats selection with medians. Calculations use raw samples before display rounding. The harness JSON and comparison table round individual means to hundredths of a millisecond.

| Group | Mean-based ms | Median-based ms |
|---|---:|---:|
| Koru best, including hoist | 3.76 | 3.65 |
| Koru best without hoist | 4.31 | 4.19 |
| Koru ordinary serial | 8.28 | 8.14 |
| C best | 13.39 | 13.19 |
| GCC -O3 | 17.48 | 17.25 |
| Expert C | 18.77 | 18.52 |
| Clang -O3 | 23.55 | 23.23 |
| Odin | 26.07 | 25.72 |
| Rust | 27.28 | 26.95 |
| Blood | 29.18 | 28.82 |
| OCaml | 36.06 | 35.62 |
| Osprey | 36.37 | 35.99 |
| Haskell | 49.89 | 49.90 |
| Bend best | 50.23 | 50.01 |

Mojo covered 19 shared kernels and C3 covered four. The [group definitions](geomeans.tsv) include the parallel, fold, arena and hoist alternatives for Koru, the supplied compilers and specialist ports for C, and parallel and idiomatic Bend. The board allows compiler elimination. Many short runs include substantial process startup time. Several comparisons differ in algorithm, storage, teardown or parallelism. The board JSON carries the suite's per-entry qualifications.

## Changes since the previous Mac run

On the [27 December coverage](../koru-local-20261227/osprey.tsv), the best Koru geomean fell from 4.01 to 3.76 ms and ordinary serial fell from 8.87 to 8.28 ms. Adding the previously failing parallel coins entry leaves the best time unchanged. These are comparisons across workstation runs.

| Koru entry | Dec 27 mean ms | Dec 28 mean ms |
|---|---:|---:|
| Josephus | 36.80 | 11.61 |
| Tak, parallel marks | 44.37 | 22.61 |
| Tak, ordinary | 22.61 | 22.56 |
| Ackermann | 23.35 | 21.15 |
| Coins, parallel | Build failed | 21.60 |
| Coins, ordinary | 1.61 | 1.58 |

Both Tak entries emitted identical Zig and run synchronously. Ordinary coins uses a 64-slot memo table while parallel coins pushes work onto a queue. The fastest entries for fib and hanoi use compiler transformations of the recurrence. Ordinary serial Koru had a lower mean than GCC on 14 kernels and than the best C entry on 10. Several large wins contribute to its lower overall geomean.

## Overlap and binary trees

Rive's recorded performance run overlapped the original binarytrees window (00:43:09–00:44:38 CET). Rive's gate started at 00:43:10 and ended at 00:43:49, with a follow-up artifact at 00:44:02. The preceding Ackermann window ended at 00:43:08 and coins began at 00:44:38. We replaced the entire row with a second run of all 18 binaries at 01:02:59–01:04:28, regardless of which time was faster. [Original board](first.json) · [Before and after](repeat.tsv)

The best Koru geomean moved from 3.7589 to 3.7565 ms. Individual differences cannot be attributed solely to Rive. On the repeat, serial Koru took 388.42 ms and GCC took 320.22 ms. Parallel Koru took 75.39 ms. The two Koru implementations each allocated and freed 19,659,600 nodes in separate instrumented checks. Arena took 41.83 ms for 1,200 builds and traversals. Hoist took 2.06 ms after eliminating 1,199 builds. Its single tree allocated and freed 16,383 nodes.

## Method

The local runner separated compilation and timing using the repository's bench.sh commands. A temporary staging script changed during the arena build. That entry was rebuilt in a fresh directory and passed both checks before timing. Osprey 0.11.0 used a local linker wrapper for the two installed runtime archives. Koru used Zig 0.15.2 ReleaseFast and passed the harness's binary safety-string check. Each entry had to exit successfully and match its expected output after trimming surrounding whitespace on input 0 and a newline.

Hyperfine 2.0.0 ran one binary at a time without a shell, with three warmups and at least ten samples. All 97,741 retained samples had successful exit codes. The raw means matched the reported numbers within rounding. The evidence archive includes the initial and repeated tree samples, all other sample files, input and binary hashes, runner scripts, compiler changes, emitted Koru code, logs and interleaved checks. The repository's published board and benchmark sources were left unchanged.

## Interleaved validation

We fixed the selected implementations from the sweep and ran 24 rotating rounds with two copies per program. The runner checked each answer and widened the timing interval using variation between identical copies. An interval containing 1 leaves the comparison unresolved. The checks use a separate timing protocol, so their process medians stay separate from Hyperfine's means.

| Shared kernels | Koru faster | C faster | Unresolved | Koru median geomean, ms | C median geomean, ms |
|---|---:|---:|---:|---:|---:|
| Best variants | 17 | 2 | 3 | 5.27 | 14.89 |
| Ordinary serial vs GCC -O3 | 12 | 4 | 6 | 10.48 | 19.01 |

Against the best C variants, C led on primes and textstats. Exprtree, listops and wordfreq were unresolved. Expert C uses a wheel sieve on primes while Koru uses trial division. On the separate primes-sieve task, the main sweep measured 8.15 ms for parallel Koru and 199.84 ms for expert C. The tasks use different input sizes. An additional Tak check measured ordinary Koru at 23.18 ms against parallel Bend at 52.85 ms. The measurements describe this workstation only.

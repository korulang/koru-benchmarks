# Osprey local board · 28 December 2026

Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902` and koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, both with local changes. Apple M2 Pro, Darwin arm64, 05:06–05:27 CET.

All 355 entries across 23 kernels produced their expected output. The timing audit verified 106,008 successful samples. Compared with the [previous board](../osprey-local-20261228-refresh/README.md), only `src/codegen_utils.zig` and `src/loop_reduction.zig` changed in the measured source inputs. We rebuilt 42 Koru entries with a fresh ReleaseFast compiler and checked the other 313 binaries against the previous SHA-256 hashes. All timings are fresh.

| Group | Previous geomean (ms) | Current (ms) | Current using medians (ms) |
|---|---:|---:|---:|
| Koru, best variants | 3.541 | 2.957 | 2.873 |
| Koru excluding hoist | 4.004 | 3.345 | 3.252 |
| Koru, ordinary serial | 8.041 | 5.541 | 5.420 |
| C, best variants | 13.430 | 13.427 | 13.237 |
| GCC -O3 | 17.528 | 17.535 | 17.291 |
| Rust | 27.296 | 27.283 | 26.982 |
| Blood | 29.296 | 29.233 | 28.885 |
| Osprey | 36.249 | 36.353 | 35.976 |

The best Koru geomean fell 16.5% and ordinary serial fell 31.1%. Koru recorded a lower mean than the best C entry on 21 of 22 kernels, or 17 of 22 for ordinary serial alone. Listops (1.537 vs 1.545 ms) and primes (1.609 vs 1.572 ms) are too close to call confidently on this workstation. The standalone segmented scan diagnostic is outside this suite.

For each group, take the lowest mean per kernel across its eligible ports, then the geometric mean over 22 kernels. The sensitivity check repeats that calculation using medians. The separate primes-sieve workload is excluded. Mojo covers 19 shared kernels and C3 covers four. The default Koru group includes hoisting. Algorithms, allocation, teardown and parallelism can differ between ports. Compiler elimination is allowed.

Hyperfine 2.0.0 ran each binary directly with mode 0 input, three warmups and at least ten measured runs. Times include startup and output. Load varied on this shared machine. The measurements describe this local field. Comparisons of different runs cannot isolate the effect of an individual compiler change.

[All groups](geomeans.tsv) · [Kernel comparisons](comparison.tsv) · [Koru changes](koru.tsv) · [Every timing](timings.tsv) · [Board JSON](board.json) · [Source snapshot, checks, scripts and raw samples](evidence.tar.gz)

# Osprey local refresh · 28 December 2026

Apple M2 Pro, Darwin arm64, 02:17–02:38 CET. Koru main `87543e15e` and koru-benchmarks main `3bc8ab5`, both with local changes. The [evidence archive](evidence.tar.gz) contains source hashes, patches, runner scripts, generated Zig, output checks, binary hashes and timing samples.

All 355 entries across 23 kernels passed their output checks. The ranking uses the 22 common kernels. For each kernel, we took the lowest mean among the eligible entries in a group, then the geometric mean across kernels. Lower times are better.

| Group | Geomean (ms) |
|---|---:|
| Koru, best variants | 3.541 |
| Koru, best excluding hoist | 4.004 |
| Koru, ordinary serial | 8.041 |
| C, best variants | 13.430 |
| GCC -O3 | 17.528 |
| Odin | 26.074 |
| Rust | 27.296 |
| Blood | 29.296 |
| OCaml | 36.095 |
| Osprey | 36.249 |
| Bend, best variants | 50.208 |
| Haskell | 50.368 |

[All groups and port definitions](geomeans.tsv) · [Per-kernel comparison](comparison.tsv) · [Every timing](timings.tsv) · [Board JSON](board.json)

Koru's best entry had a lower mean than the best C entry on 21 of 22 kernels. Ordinary serial Koru had a lower mean than GCC on 17 and than the best C entry on 14. Many measurements include substantial process startup time. Several implementations differ in algorithm, storage, allocation, teardown or parallelism. The suite permits compiler elimination. Mojo covered 19 common kernels and C3 covered four. The separate primes-sieve workload is excluded from every geomean.

## Changes since the [earlier local run](../osprey-local-20261228/README.md)

The best Koru geomean fell from 3.7565 to 3.6549 ms on the previous 41-entry field. Including the new expert primes port brings it to 3.5407 ms. Ordinary serial fell from 8.2819 to 8.0411 ms. These comparisons across workstation runs include changes in machine load. The 800-iteration diagnostic version of listops is excluded. The standard eight-iteration Koru source now applies the final remainder in a single capture handler.

| Koru entry | Earlier mean (ms) | New mean (ms) |
|---|---:|---:|
| Binarytrees, arena | 41.827 | 30.614 |
| Exprtree | 3.689 | 2.741 |
| Textstats | 2.601 | 1.985 |
| Wordfreq | 1.785 | 1.615 |
| Listops | 1.569 | 1.517 |
| Primes, parallel | 3.278 | 3.229 |
| Primes, expert | — | 1.606 |
| Binarytrees, serial | 388.418 | 394.995 |

[All Koru changes](koru.tsv). Tree work checks verified 19,659,600 node allocations and frees in each of serial and parallel binarytrees. Arena performed 1,200 builds and checks. Hoist built one 16,383-node tree. The tree inlining optimization appeared in the generated arena and exprtree code.

## Validation

We rebuilt Koru and all 42 Koru ports with Zig 0.15.2 ReleaseFast. The 313 other binaries were reused after checking their source and executable hashes against the preceding run. Every entry ran against its expected output on input 0 followed by a newline. Hyperfine 2.0.0 timed each executable separately without a shell, using three warmups and at least ten samples. All 99,667 samples exited successfully and the raw means agreed with the board within rounding. The Rive performance log check found no recorded overlap.

The [interleaved check](interleaved.tsv) held the selections fixed and rotated two copies of each executable for 24 rounds. Each output was checked. The timing interval widens with the measured variation between identical copies. An interval spanning 1 leaves the result unresolved. The check uses process medians and is separate from the Hyperfine ranking.

| Pairing | Koru faster | Peer faster | Unresolved |
|---|---:|---:|---:|
| Best Koru vs best C | 19 | 0 | 3 |
| Serial Koru vs GCC -O3 | 13 | 3 | 6 |

GCC led serial Koru on binarytrees, coprime and primes. A separate Tak comparison measured ordinary Koru at 23.53 ms and parallel Bend at 52.41 ms.

The [600-round follow-up](short.tsv) covered the three unresolved best-variant comparisons plus exprtree and textstats. Koru led on wordfreq, exprtree and textstats. Listops and primes remained unresolved. Applying those follow-ups to the selected pairs gives 20 Koru leads, two unresolved and no clear C lead on this machine. No Linux measurements enter this report.

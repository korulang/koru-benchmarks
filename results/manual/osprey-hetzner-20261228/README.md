# Osprey on Hetzner · 28 December 2026

Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902` and koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, both with local changes. Helsinki CCX43, AMD EPYC Milan, 16 dedicated vCPUs, Ubuntu 24.04.5 x86-64. The source snapshot matches the [local board](../osprey-local-20261228-six/README.md).

All 355 entries across 23 kernels passed their output checks. The geometric mean uses the 22 common kernels. Koru's best-variant time fell 32.5% compared with the [previous Linux run](../osprey-hetzner-20261227/README.md). Holding the earlier entry list fixed gives a 27.6% reduction. Ordinary serial Koru improved by 43.0%.

| Group | Previous mean-based (ms) | Current mean-based (ms) | Current median-based (ms) |
|---|---:|---:|---:|
| Koru best | 4.196 | 2.832 | 2.853 |
| Koru best on the previous field | 4.196 | 3.036 | 3.061 |
| Koru excluding hoist | 4.781 | 3.181 | 3.187 |
| Koru ordinary serial | 11.768 | 6.709 | 6.909 |
| C best | 19.204 | 18.920 | 18.376 |
| Bend best | 28.768 | 28.481 | 28.365 |
| GCC -O3 | 28.609 | 28.767 | 27.581 |
| Rust | 35.550 | 35.163 | 33.965 |
| Blood | 36.072 | 36.292 | 34.320 |
| Osprey | 56.245 | 55.059 | 51.264 |

[All groups and included ports](geomeans.tsv) · [Per-kernel comparison](comparison.tsv) · [Koru changes](koru.tsv) · [All timings](timings.tsv) · [Interleaved checks](interleaved.tsv) · [Board JSON](board.json) · [Evidence and source snapshot](evidence.tar.gz)

## How to interpret the numbers

The sweep takes the smallest arithmetic mean per group per kernel, then the geometric mean across kernels. The median check repeats the selection using each program's median. The separate primes-sieve workload is excluded. C3 and Mojo cover 4 and 19 common kernels respectively. These are whole-process times including startup. Ports can differ in algorithm, parallelism, allocation and teardown. Compiler elimination is allowed. In particular, the hoisted binary-tree port performs 16,383 node allocations and frees while ordinary serial and parallel each perform 19,659,600. The arena port performs 1,200 builds and checks.

Compared with yesterday's Linux inputs, the snapshot changes three compiler files, the runner and Koru listops source, and adds Koru expert primes. The toolchain versions match. Changes between runs include host variation. Parallel digit sum rose from 3.42 to 5.46 ms even as ordinary digit sum fell from 16.84 to 1.10 ms. The new segmented scan diagnostic is outside this board.

## Repeated comparisons

The sweep favored Koru over best C on 20 kernels. C recorded lower means on Ackermann and Tak. We then fixed the selected programs and ran 24 rounds per comparison, rotating two copies of each binary with the same input. The interval accounts for variation between identical copies. An interval crossing 1 is unresolved.

| Alternating comparisons | Koru faster | Peer faster | Unresolved | Koru median geomean (ms) | Peer median geomean (ms) |
|---|---:|---:|---:|---:|---:|
| Best Koru vs best C | 20 | 0 | 2 | 3.418 | 22.273 |
| Ordinary serial Koru vs GCC -O3 | 16 | 0 | 6 | 6.892 | 31.839 |

The two unresolved best-variant comparisons were Ackermann and primes. On primes, expert Koru averaged 1.33 ms and expert C 1.54 ms in the sweep. The alternating interval for the Koru/C ratio was 0.53–1.34.

Tak remained order-sensitive. The whole-board sweep favored parallel Bend at 22.39 ms over ordinary Koru at 34.99 ms. Alternating those same binaries favored ordinary Koru at 21.05 ms against 38.70 ms for parallel Bend. The Koru entry labeled parallel also went from behind expert C in the sweep (33.28 vs 31.76 ms) to ahead when alternated (20.84 vs 25.17 ms).

## Run record

All ports were built on the host. An early competitor launch stopped at the compiler availability check. After the ReleaseFast compiler was ready, the runner built and validated the entire field before timing. Hyperfine 1.19.0 ran directly with stdin 0 followed by newline, three warmups and at least ten measured executions. All 95,603 samples passed the exit-code and timing audit. The main sweep ran 04:39–04:59 UTC. One-minute load was 0.95 at the start and 2.56 at the end. CPU steal time did not increase.

The server was created at 04:30:40 UTC and verified removed at 05:03:04 UTC. The estimated one-hour gross charge including IPv4 was USD 0.56, based on the project pricing API.

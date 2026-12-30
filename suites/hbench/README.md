# hbench

This suite contains 15 single-threaded workloads and five multithreaded workloads.
The [reference tree](reference/) is a complete export of
[hlangdev/hbench at 24dd672](https://github.com/hlangdev/hbench/tree/24dd672e17d645ca5cd2056866c8e2a8f31ab94b).
It includes the original implementations, harnesses, tests, documentation and
[BSD 3-Clause license](LICENSE). The Koru ports use the same numbered directory
names in [koru/](koru/). No sibling hbench checkout is needed.

## Reproduce

Run from the root of koru-benchmarks with Python 3, a C compiler, Zig and a
built Koru checkout in ../koru. Set KORUC and KORU_STDLIB to absolute paths
for a different checkout.

```sh
python3 suites/hbench/run.py --cc cc --check-only
python3 suites/hbench/run.py --cc cc --suite mt --check-only
python3 suites/hbench/run.py --cc cc --only 01_sieve --runs 5 --json /tmp/sieve.json
```

The adapter adds Koru to the [upstream Python runner](reference/scripts/run.py).
It defaults to C and Koru. Use `--langs koru` for a Koru-only check or
`--langs c,zig,koru` to include another installed toolchain. The repository's
`./run.sh 01_sieve` also discovers these programs. Each directory contains
one self-contained Koru source file and its expected output.

The adapter stages sources in a temporary directory and builds each Koru
program through `koruc build` with ReleaseFast by default. For a smaller
correctness build set `HBENCH_OPT=ReleaseSmall`. The build timeout defaults
to 600 seconds and can be set with KORU_BENCH_TIMEOUT. A missing selected
source, failing build or mismatched result fails the run. The adapter checks
the Koru fixtures against [expected.json](reference/benchmarks/expected.json).
The upstream runner checks the result on every invocation and interleaves
timed processes. Koru supports cold process timing here. See the
[measurement rules](reference/METHODOLOGY.md) before comparing numbers.

The C adapter adds `-ffp-contract=off`. Apple Clang 21 on arm64 with the
original `-O3` command counted 1,594,956 interior pixels in 04 and 6,380,122
in 16. With separate multiply and add operations it matched the upstream
1,594,960 and 6,380,124 and both hashes. The vendored runner retains its
original flags.

## Workloads

| Single-threaded | Parallel counterpart | What the comparison exercises |
| --- | --- | --- |
| [01 Sieve](koru/01_sieve/01_sieve.k) | | Strike odd multiples through 100 million, count and XOR primes |
| [02 N-body](koru/02_nbody/02_nbody.k) | | Advance five bodies for 20 million steps and scale the final energy |
| [03 Matmul](koru/03_matmul/03_matmul.k) | [17 Matmul](koru/17_mt_matmul/17_mt_matmul.k) | Dense row-major products, trace and stride-seven samples |
| [04 Mandelbrot](koru/04_mandelbrot/04_mandelbrot.k) | [16 Mandelbrot](koru/16_mt_mandelbrot/16_mt_mandelbrot.k) | Pack eight pixels per byte and check the image hashes |
| [05 Quicksort](koru/05_quicksort/05_quicksort.k) | | Sort two million unsigned values with Hoare partitioning and insertion sort |
| [06 SHA-256](koru/06_sha256/06_sha256.k) | | Hash the full 128 MiB stream |
| [07 Hashmap](koru/07_hashmap/07_hashmap.k) | | Grow, delete, reinsert and probe with linear probing and tombstones |
| [08 Binary trees](koru/08_binary_trees/08_binary_trees.k) | [20 Binary trees](koru/20_mt_binary_trees/20_mt_binary_trees.k) | Allocate, visit and dispose of trees while retaining a long-lived tree |
| [09 JSON](koru/09_json_parse/09_json_parse.k) | | Generate and parse the 100,000-record document |
| [10 Dijkstra](koru/10_dijkstra/10_dijkstra.k) | | Three shortest-path searches over 200,000 nodes and 1.2 million edges |
| [11 FFT](koru/11_fft/11_fft.k) | | Twelve 262,144-point transforms with stride-17 sampling |
| [12 Raytrace](koru/12_raytrace/12_raytrace.k) | [18 Raytrace](koru/18_mt_raytrace/18_mt_raytrace.k) | Trace reflections, shadows and antialiased samples |
| [13 LZ77](koru/13_lz77/13_lz77.k) | | Compress, decompress and compare all 16 MiB before hashing |
| [14 BLAKE3](koru/14_blake3/14_blake3.k) | [19 BLAKE3](koru/19_mt_blake3/19_mt_blake3.k) | Reproduce the upstream chunk and parent operations and output format |
| [15 Regex NFA](koru/15_regex_nfa/15_regex_nfa.k) | | Execute the 29-state matcher over 400,000 generated lines |

Rows 16–20 have their own input sizes or schedules and oracles. Each uses
16 workers. Timing the serial program repeatedly would measure a different
workload. Fixed-size grids provide storage in several ports, including the
Dijkstra heap and the two alternating regions for hashmap growth. Those
allocation strategies differ from C's dynamic buffers.

Rows 16–20 use one named Koru pump per worker, each on its own OS thread.
The main thread waits for 16 messages on a completion channel. Raytrace
assigns every sixteenth row to each worker and reduces rows in image order.
Binary trees keeps the long-lived tree alive through both rounds and sums
the 16 worker subtotals before checking and disposing of that tree.

The hash workloads reproduce the upstream flags and merge behavior. Their
checksums serve as benchmark fixtures.

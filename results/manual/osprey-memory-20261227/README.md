# Osprey binarytrees, 2026-12-27

Koru main 87543e15e495ab96c2f77e580726ee7d72cd6902 with working changes.
Benchmarks main 3bc8ab5650aac7c682898f13a8d225df54f5b2a6 with working changes.
Local Apple M2 Pro, macOS arm64, Zig 0.15.2. Other builds were active
during parts of the board run. These results are directional.

## Same std/tree source, different allocator

Both builds used the same serial binarytrees.k, the same compiler checkout
including pre-existing edits, and ReleaseFast. The earlier build always
used Zig's c_allocator with libc. The candidate uses raw_c_allocator for
ordinary alignments and retains c_allocator for stronger alignments.
Neither port imports std/mem. Both use std/tree through koru_allocator().

With scripts/perf_closer.py, 10 rounds of four interleaved streams, the
median fell from 482.87 to 396.21 ms. The candidate/reference ratio was
0.821 with a noise-adjusted interval of 0.781–0.846. See allocator-pair.json
for the samples, including the duplicate-binary noise controls.

## Filtered board

Run `./bench.sh binarytrees` from the benchmarks repository. The figures
below are means and standard deviations in ms, hyperfine -N with three
warmups and at least ten runs. This is a different run from the paired
comparison above. Each timed program returned 19659600.

| Port | Mean | SD | Work |
|---|---:|---:|---|
| koru | 392.30 | 7.02 | 19,659,600 node allocations and frees |
| cclang | 376.93 | 5.66 | Per-node malloc/free, Clang -O3 |
| koru-par | 79.27 | 8.37 | Same node count as serial, parallel for |
| koru-arena | 42.40 | 2.62 | 1,200 builds and checks, reusable grid of i32 indices |
| cexpert | 82.93 | 2.48 | Reusable C arena with pointer pairs |
| koru-hoist | 2.07 | 0.45 | One tree, 16,383 node allocations and frees |

The two arena representations differ in node width. Exclude the hoist case
from allocation rankings. Separate instrumented builds verified each Koru
work count. A control program that built one tree and multiplied its check
by 1,200 passed the checksum and failed the work check in the serial lane.

The Osprey language entry failed to link on this workstation (undefined
symbol _osp_alloc). The filtered run did not replace results/latest.json.

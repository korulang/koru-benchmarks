# Local Koru run, December 27, 2026

- Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902`, dirty, including std/mem and its regressions.
- koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, dirty, including the Osprey tree variants and ECS runner.
- Apple M2 Pro, Darwin arm64, 12 CPUs. Local workstation with variable background load. Other builds were active during part of LangArena. Treat small differences and rankings as provisional.

The runs used the ReleaseFast compiler snapshot and standard library from the regression run. Scratch copies of the harnesses restricted the field to Koru. Single-file ports shared a build directory with the previous source, executable and emitted Zig removed before each compile. Failed ports were rebuilt independently in fresh directories. Peer timings and published baselines were left alone.

## Regression suite

`KORU_OPTIMIZE=ReleaseFast ./run_regression.sh --no-cache` with leak checking, default native targets and local output. Zig reported 480 passes and 12 skips. Of 3,010 regression entries, 2,820 passed and 19 failed. The rest were 152 TODO, 3 skipped, 11 broken and 5 benchmark entries.

All eight std/mem cases passed. All 19 failures matched the same test and failure category in the December 24 snapshot at `6fe6075a0`. Five module tests that failed then now pass. The suite exited 1. The prose checks also flagged generated documentation drift, duplicate ID 230_042 and two missing mirror entries. The variant check reported 11 uncovered names.

[Regression differences and memory cases](regressions.tsv) · [Diagnostics and work counts](diagnostics.txt)

## Osprey

[40 timings and one compile failure](osprey.tsv) · [Harness output](osprey.json)

All 23 serial cases passed. Fourteen of 15 parallel cases passed. Parallel coins passed a value where the generated Zig required a pointer. Fold, arena and hoist each had one port and passed. The table uses whole-process means from hyperfine with three warmups and at least ten measurements, after the ReleaseFast and output checks.

| Binary trees | Mean ms | SD ms | Work verified on a separate instrumented copy |
|---|---:|---:|---|
| Serial | 394.29 | 7.33 | 19,659,600 node allocations and frees |
| Parallel | 75.10 | 5.53 | 19,659,600 node allocations and frees |
| Arena | 41.94 | 2.25 | 1,200 builds and traversals |
| Hoist | 2.05 | 0.35 | 16,383 node allocations and frees, one tree |

Hoist eliminates 1,199 builds. Its time cannot quantify an allocator speedup. Parallel tak took 44.37 ms against 22.61 ms serial.

## Xu

[All 124 wired cases](xu.tsv). The Xu runner accepted all 106 eligible cases using the same timing protocol as Osprey. The suite marks 18 cases ineligible. A separate execution compared stdout after trimming surrounding whitespace. 99 matched. Seven had the expected digits with a NUL terminator replacing the newline. Bash removed that byte before the harness comparison. Those rows are marked `terminator`.

## LangArena

[All 50 ports and five samples per measured port](langarena.tsv). A local driver verified ReleaseFast and the checksum, then measured five whole processes and checked each output. Times are minima in ms. 45 serial and two parallel ports passed. Clean rebuilds confirmed three failures. The compiler rejected an else on a bare return in graph_astar. Generated Zig had a missing return in json_parse_dom and an undeclared ai in parallel matmul_t4.

The object-tree minimum was 1,908.83 ms against 112.69 ms for the serial arena. The emitted object-tree build remained inside the loop despite the source comment. An untimed copy using the Osprey counter technique verified 75,497,436 allocations and frees (36 trees at depth 20). The arena probe verified 36 builds and traversals. These inputs differ from Osprey.

## JSON

[Correctness checks and repetitions](json.txt). Best of three 3-second runs in MB/s. Full extraction on uniform.json reached 1,281.7 and metadata extraction on doc.json reached 953.1. Recognition on doc.json reached 596.7 with the Zig backend and 575.0 with generated C. Recognition does less work than schema extraction. No Blood comparison was run.

## ECS

[All 24 in-process ports](ecs.json) passed their checksums in five interleaved process runs. The median for simple_iter was 6,421 ns per iteration over 10,000 entities.

[Boids](boids.json) passed four control cases. At 10,000, 100,000 and 1,000,000 entities, the respective medians were 0.101, 0.352 and 1.822 ms per step over five 100-step runs. These are simulation times. The separate experimental cross-language flock script was outside this run.

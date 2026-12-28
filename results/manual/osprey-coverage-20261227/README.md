# Osprey coverage and Tak on December 27, 2026

Koru main `87543e15e495ab96c2f77e580726ee7d72cd6902` and koru-benchmarks main `3bc8ab5650aac7c682898f13a8d225df54f5b2a6`, both dirty. Apple M2 Pro, local workstation.

## Coverage

[Matrix](coverage.tsv) with one row per kernel and one column per bench.sh implementation. A dash means no corresponding source. There are 354 supplied entries, including separate C build configurations. 353 passed. All 23 serial Koru ports and all 17 parallel Bend ports passed.

- The [same-day Koru run](../koru-local-20261227/osprey.tsv) supplied 40 passing measurements with output and build-mode checks, plus one parallel coins build failure. In the [clean retry](../koru-local-20261227/diagnostics.txt), both the queued and direct calls to ways passed Input by value to a handler expecting *const Input.
- A scratch copy of bench.sh built all 313 non-Koru entries. Each process had to exit successfully within 60 seconds on input 0 and match expected.txt after stripping surrounding whitespace. This checks answers, not work equivalence.
- The run selected GCC 16, OCaml 5.5.2 and the sibling Mojo pixi manifest explicitly. The Homebrew Osprey 0.11.0 binary omitted its runtime at link time. A local clang wrapper appended the installed libfiber_runtime.a and libhttp_runtime.a archives for Osprey only. No benchmark sources changed.
- For 22 common kernels, Koru, C, Rust, Haskell, OCaml, Osprey, Odin, Blood and Bend each have a passing entry on every kernel. Report primes-sieve separately because it lacks several ports. Show optional variants where present, with parallel coins marked failed. Recheck all selected entries on Linux before timing.

## Tak

[All 16 times](tak.tsv) are whole-process means in milliseconds from hyperfine with 3 warmups and at least 10 runs. Osprey ran separately after the link correction. Every executable returned 9 for tak(32,16,8).

Interleaved 40-round comparisons with two copies per binary using scripts/perf_closer.py confirmed Koru's lead on this machine. Koru took [0.436 times parallel Bend's time](bend-par.json) and [0.845 times GCC's time](cgcc3.json) by median. These local results cannot establish the order on Hetzner.

Koru serial emitted a flat recursion stack. The annotated variant emitted synchronous recursive calls and no worker dispatch. In Koru src/emitter_helpers.zig, the flat path declines parallel annotations around line 19270. The fork path declines permuted self-calls through wlUnsureSelfCall around lines 12747 and 13392. The annotated timing therefore does not measure worker scaling.

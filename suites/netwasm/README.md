# netwasm — NetWasm runtime-performance workloads, ported to Koru

Oracle suite built on the workload specifications published by
[NetWasm](https://www.netwasm.com/) (zion-sati/NetWasm,
`compiler-qualification/runtime-performance/`, commit
`af2bee0300942b9849dc2a774f3b0d801032f07f`, 2026-11-11). Their harness times
C#→Wasm builds under Wasmtime with checksum-equality against desktop .NET;
this suite ports the same workloads to Koru and keeps only the checksum
half of the contract — timing is `bench.sh`/hyperfine's job, same as every
other suite here.

## Why this suite

The workloads split cleanly on the axis where Koru's ownership model
differs from a tracing GC: three allocation-free compute kernels
(`crc32`, `sort`, `nbody`) whose timed region must not allocate, four GC
probes (`object-graph`, `ui-churn`, `binary-trees`, `nullable-boxes`), two
library-heavy probes (`short-copies`, `integer-formatting`), ten .NET-11
codegen probes (mostly runtime-specific — see Portability), and two
transaction workloads needing C#-decimal + string-keyed dictionary.

Reference checksums were produced by compiling the vendored C# under the
local .NET 9 SDK (`dotnet run -- <scenario> <count>`) — checksums are
toolchain-independent; only the tick column is not. Their published timings
are Apple M1 Max; this machine is M2 Pro — their numbers are a reference
column, not our baseline.

## Layout

```
reference/<family>/Program.cs   # vendored workload sources (see PROVENANCE.md)
koru/<name>/<name>.k             # the Koru port
koru/<name>/expected.txt         # the checksum oracle
```

`run.sh` picks up `*/koru/*/*.k` automatically. Scenario parameters are
pinned to `run.py`'s SCENARIOS table (crc32=16 passes, sort=10 rounds,
nbody=1M steps, object-graph=100000, ui-churn=500, binary-trees depth 14,
nullable-boxes=2000000, transaction 100000/seed 101, etc.).

## Status

| kernel | oracle | state |
|---|---|---|
| crc32 | 4183317524 | GREEN |
| sort | -1864252139799954748 | GREEN |
| nbody | -4628112044740627921 | GREEN — bit-exact f64 energy-bits oracle; hand-rolled tors (not std/kernel — its split kin/pot accumulators round in a different order than the reference's fused per-i energy fold) |
| object-graph, ui-churn, binary-trees, nullable-boxes | GCWORK line checksums | SKIPPED 2026-11-12 — these measure tracing-GC metrics (allocatedBytes / automatic collections / retainedBytes) over string-carrying objects; Koru has no tracing GC to race and no string runtime for `"node-" + i`. A port would benchmark our allocator, not GC behavior — "0 collections" is a different workload, not a win. |
| transaction / transaction-full | PROBE line | BLOCKED on C#-decimal (128-bit) + string-keyed map — std/num is arbitrary-precision canonical-string decimal, a different perf class; needs a faithful fixed-point decimal first |
| short-copies, integer-formatting | CORELIB checksums | not started — string ops, partially portable |
| net11 (10 scenarios) | NET11 checksums | mostly NOT portable — generic-virtual, default-interface, activator-exact are runtime-codegen probes with no Koru analog; conversions/sparse-set/offset-bounds/from-end/empty-span-guard/implied-branches/constant-strings are array/codegen probes worth attempting |

## Toolchain findings surfaced by these ports

For the compiler side (minimal repros belong in core koru per README):

1. **`std/store` field reads in tor-call ARG position see stale values.**
   Inside `for ! each`, `tor(x: st.field)` reads the declaration-time
   value on every iteration — probe printed 1 where 4 was expected.
   `std/store:stored` exprs DO see current values, and `capture` bindings
   read correctly in arg position (printed 4). Workaround used: carry
   loop state in self-call params or capture bindings. Probe:
   `/tmp/kprobe/probe.k` shape — two loops, one store-read-arg, one
   capture-read-arg.
2. **`x: x` args are refused as redundant puns; bare `x` is the spelling.**
   `refill(i: i + 1, rd: rd)` → PARSE005; `refill(i: i + 1, rd)` compiles.
   (Adjacent to PARKED #9b — the detector also misfires on `j: j + 1`.)
3. **`i2`/`j2` shadow Zig primitive int types** in emitted code
   (`name shadows primitive 'i2'`). Use `pi`/`pj` or similar.
4. **`part` is a reserved tag** — `pub tor part` fails KORU203
   ("part tag must be a single kebab name"). Renamed `qpart`.
5. **C# `long` wraps silently; Koru Debug panics.** The sort checksum is
   a rolling `acc*31+v` polynomial hash — astronomically past i64, wrapped
   mod 2^64 in C#. Needs `*%`/`+%` wrapping ops (landed in-port);
   expected.txt holds the wrapped value. Any port of unchecked-C#
   arithmetic should expect this class of Debug-only panic.
7. **Koru's f64 decimal parser is NOT correctly rounded.** Several
   17-digit literals land 1ulp off (nbody init: bodies 1/3 mass,
   1/2 vy). Positions and short decimals parse fine; the failures are
   input-specific. Chaotic workloads amplify one ulp into a wrong
   bit-checksum. Workaround in-port: `@bitCast(@as(i64, <bits>))`
   with Python-verified patterns. This deserves a core-koru bug —
   strtod-grade parsing is table stakes for an FP language.
8. **Mid-chain `|> if(cond) | then |> … | else →` with full arm chains
   parses and runs** (probe-verified) — this is what let `qpart` keep
   the partition's swap-conditional inline and the larger-side
   continuation a direct self-tail-call (O(1) stack, matching the C#
   while loop). Nested `if` inside an arm does NOT parse.

## Ballpark race — Koru ReleaseFast vs desktop .NET 9 Release (2026-11-12, M2 Pro)

Manual measurement, NOT the published protocol (hyperfine mean vs min-of-7
fresh processes; .NET side self-reports steady-state ticks after its own
3 warmups — JIT is not in the timed region). Reference column only:

| kernel | Koru ms | .NET ms | Koru/.NET |
|---|---|---|---|
| crc32 | 50.6 | 44.5 | 1.14x slower |
| sort | 47.9 | 48.0 | **1.00x — parity** (was 53.2/1.11x before slice views) |
| nbody | 29.4 | 47.4 | **1.61x faster** |

Decomposition (2026-11-12): ~2.8ms of Koru's crc32 time is seed+table
setup that the C# IKernel contract excludes from its timed region
(Reset/Run split — ctor work is untimed there, everything is timed in a
single-shot binary here). Passes-only ≈ 47.8ms → real gap ≈ 7%, the
rest is serial-dependent-loop codegen. Slice views (`std/grid:slice`)
in the crc32 hot loop changed nothing (50.8→50.6ms, noise) — its indices
are compiler-provable so cell access already lowered clean. **sort was
the find**: `val[i].v` cell access emits `__koru_at` + a bounds check
that survives ReleaseFast (Koru semantics, not Zig safety) — ~9 instrs
per scanned element with a `b.hi`→panic per access. Converting all hot
accesses to `src_s`/`val_s` slice views: 53.2→47.9ms, now parity with
.NET. The bounds-check-elimination gap between cell and slice access is
a real toolchain finding — cell access in unprovable-index hot loops
costs ~10% here. sort's one-time seed is ~1ms.

This is Koru-native vs C#-native — NOT the NetWasm claim (C#→Wasm under
Wasmtime). The wasm arm still needs a Koru wasm host (freestanding reactor
compiles; no WASI).

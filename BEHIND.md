# BEHIND — the running ledger of measured losses

Every time a board measures Koru behind a rival, the row lands here with its
numbers and receipt. A behind that is not written down is a behind nobody
closes. This file is the work queue for the benchmarking front.

**Discipline**

- Numbers are re-derived from `results/*.json` and suite `BOARD.md` files —
  never hand-typed into this ledger. When a board regenerates, update the
  table from the artifact, not from memory.
- Ratio convention: `rival / koru` on whole-program wall ms. **< 1.00 = Koru
  is behind.** Parity band 1.00–1.25, ahead > 1.25 (matches the xu board's
  0.8x/1.25x verdict bands, inverted).
- A row leaves this ledger only when a *newer* measurement shows parity or
  better — move it to `## Closed` with the receipt that closed it. Do not
  delete rows.
- Measurement tier matters: workstation runs at high load are `exploratory`
  (directional, not publishable); quiet-rig receipts are the only
  board-worthy numbers. Label every table with its tier.

---

## osprey-compute-kernels — the Christmas board

Source: `results/runs/20261223T201404Z_Trillian_arm64_8c348ca11.json`
(2026-12-23, Apple M2 Pro, **load_avg ≈ 133 — exploratory tier, directional
only**). 22 kernels; `primes-sieve` (kernel 23) landed after this run — see
below. Rivals shown = fastest measured column per kernel.

| kernel | koru ms | best rival ms | rival | ratio | note |
|---|---:|---:|---|---:|---|
| binarytrees | 2571.92 | 205.67 | cexpert | 0.08 | worst gap on the board; C columns carry `memory-protocol-artifact` label — like-for-like comparator is `carena`, still far behind |
| factorial | 52.99 | 14.84 | cexpert | 0.28 | expert-tier C ~3.6× faster |
| primes | 13.78 | 4.94 | cexpert | 0.36 | expert sieve; `primes-sieve` row is the designated expert-tier answer |
| coins | 162.18 | 74.51 | bend-idiomatic | 0.46 | |
| wordfreq | 7.99 | 4.77 | c | 0.60 | `c` is `memory-protocol-artifact` — like-for-like is `cmap`; re-check vs cmap before treating as real |
| textstats | 12.40 | 7.52 | blood | 0.61 | |
| collatz | 21.42 | 18.66 | cexpert | 0.87 | |
| gcdsum | 126.70 | 108.24 | blood | 0.85 | |
| listops | 2.12 | 1.89 | cclang | 0.89 | near-parity |
| mutual | 24.32 | 22.95 | c | 0.94 | near-parity |
| josephus | 49.86 | 47.17 | cclang | 0.95 | near-parity |
| digitsum | 12.17 | 11.71 | cexpert | 0.96 | near-parity |
| exprtree | 8.02 | 7.68 | cexpert | 0.96 | C column is `memory-lifecycle-artifact` (never frees) |

Ahead on the same run (for contrast): hanoi 18.3×, nestedloop 12.4×,
pascal 9.8×, fib 6.8×, ackermann 3.0×, powmod 2.6×, tak/isqrt/coprime
parity-or-better.

### primes-sieve — kernel 23, post-dates the run above

`koru-par` pass-partition: **7.8 ms** vs field best `c` ≈ 428 ms,
`cexpert` 198.3 ms, `rust` 47.4, `odin` 101.0, `blood` 108.6 — ~6× the
field, oracle 47098800 green (commit `7a931b3`, 2026-12-24). Single
workstation measurement; the quiet-rig run is the confirmation. Watch row:
if any rival ships a comparably partitioned sieve, this is the closest
race on the board.

## Streamed show field — Orisha/UDP live run, 2026-12-24

Source: `~/koru-christmas-proof-20261224-65920/full-live.Sfi0rR2J/`
(`live.jsonl`, 372 events, 23 kernels × reduced Mac field
**koru / c / cgcc3 / cmap / blood** — the docker rig's full column set was
not present; 23 cells absent-toolchain, 22 absent-source).

Behind vs `c` on that field: **wordfreq 0.50×** (3.85 vs 1.91 — worst),
**binarytrees 0.77×**, **digitsum 0.82×**, **collatz 0.83×**; listops/primes
within noise of parity. Behind vs `blood`: binarytrees 0.93×,
wordfreq 0.72×. Everything else ahead or parity — ackermann 5.7×,
fib 19.6×, hanoi 46.6×, nestedloop 28.6×, pascal 16.3×, primes-sieve
11.8× (plain `koru` column; the show should field `koru-par` at 7.8 ms).

## xu-crosslang — 124-workload board

Source of truth: `suites/xu-crosslang/BOARD.md` (regen 2026-12-06,
arm64 workstation, hyperfine -N warmup 3 min-runs 10, whole-program wall).
Tally: **32 WIN / 45 parity / 14 LOSS / 15 excluded / 34 n/a**.

LOSS rows (koru ms vs best peer ms):

| bench | koru | clang | rust | worst ratio |
|---|---:|---:|---:|---:|
| huffman_coding | 47.3 | 16.5 | 20.3 | 0.35 |
| md5_chain | 51.0 | 19.3 | 19.7 | 0.38 |
| levenshtein_dp | 40.9 | 17.9 | 48.0 | 0.44 |
| scimark_montecarlo | 32.5 | 12.2 | 48.9 | 0.38 |
| avl_tree | 90.5 | 46.6 | 74.4 | 0.51 |
| string_build | 6.8 | 2.1 | 2.5 | 0.31 |
| image_sobel_blur | 13.1 | 10.4 | 9.3 | 0.71 |
| hex_codec | 18.3 | 11.9 | 12.6 | 0.65 |
| csv_aggregate | 39.4 | 27.4 | 35.1 | 0.69 |
| toml_config_parse | 23.2 | 16.4 | 17.8 | 0.71 |
| array_ops | 14.4 | 8.7 | 10.5 | 0.60 |
| digitsum | 11.6 | 8.5 | 9.4 | 0.73 |
| heap_priority | 28.9 | 23.0 | 24.4 | 0.80 |
| nested_loop | 23.1 | 22.6 | 16.4 | 0.71 |

The 15 excluded rows are shortcut-audit exclusions (serial sims of
concurrency workloads, port-time shortcuts) — they are not losses, they
are unmeasured. `http_concurrent` is the one true structural gap.
`regexp_search_cap` is oracle-verified but untimed (72 s/run > hyperfine
cap).

## Closed

*(empty — first closable targets: wordfreq vs `cmap` like-for-like,
binarytrees vs `carena`, then the cexpert-tier rows factorial/primes/
binarytrees which are algorithm-or-codegen gaps, not measurement noise.)*

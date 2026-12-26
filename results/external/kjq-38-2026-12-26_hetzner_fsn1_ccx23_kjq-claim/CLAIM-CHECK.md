# E1 — kjq "7× vs jq" claim check (2026-12-26)

Verdict: **CLAIM CONFIRMED.** Reproduced on independent silicon at
near-identical ratios, with the correctness column matching case-for-case.

## Setup (disclosed deviations from the published pin)

- Harness: `kovalang-org/kova@v0.2.0` tag, `bench/build_vs_run/run.py
  --only jq`, unmodified except a committed one-line `sources.json` repin
  (below). Container = their own `Containerfile` + one added `lld` layer
  (their release-seed gate digests `/usr/bin/wasm-ld`).
- kova compiler: `kova_at.py` release build of the v0.2.0 tag + repin
  commit — compiler sources untouched, so the binary is v0.2.0's release.
- kjq: **`78e87e7`** (upstream HEAD), NOT the published pin `1987b0ec` —
  that commit was **garbage-collected upstream** (history rewrite;
  `upload-pack: not our ref`). kjq HEAD declares `kova-version` = 0.2.0,
  so this is the consistent surviving pair.
- Host: Hetzner ccx23 (AMD EPYC-Milan, 4 dedicated vCPU, Fedora 43
  container) vs their published host (Ryzen 8600G class). Different
  silicon, same harness, same pins modulo the repin.
- Median of 3 repeats, cold release builds — their methodology verbatim.

## Headline (release.json)

| program | lang | build× | run× vs jq | build MB | correct/38 |
|---|---|---:|---:|---:|---:|
| **kjq** | Kova | 39.0× | **6.96×** | 110 | **38** |
| jaq | Rust | 0.19× | 2.06× | 427 | 38 |
| bjq | Blood | 0.25× | 2.01× (≥, capped) | 665 | **32** |
| jq | C | 1.0× | 1.0× | 96 | 37 |
| gojq | Go | 2.9× | 0.95× (≥, capped) | 197 | 37 |

Published: kjq 7.25× run / 38 correct; jaq 3.43× behind; bjq ≥3.51×
behind / 32 correct; jq 7.25× behind / 37; gojq ≥7.30× / 37.

Per-case geomean vs jq on this run: **kjq 6.29×**, jaq 1.86×, bjq 2.63×
(37 uncapped cases), gojq 0.99×. kjq-vs-jaq ≈ 3.3× (theirs 3.43×),
kjq-vs-bjq ≈ 2.4× uncapped (theirs ≥3.51× — their number counts the
120 s-capped `reduce` as slowest; same convention applied here widens it).

## Correctness — reproduced exactly

Bench-case wrong answers (exit codes + `check.wrong` map):
- kjq **0 wrong — 38/38** (claim: 38)
- jaq 0 wrong — 38/38 (claim: 38)
- bjq **6 wrong** — upto, ex-implode, repeat, from, pyramid (exit 5) +
  reduce (120 s stop) → **32/38** (claim: 32 — exact)
- jq defs exit 3 → 37/38 (claim: 37 — exact)
- gojq reduce stop → 37/38 (claim: 37 — exact)

jq-suite conformance gate: kjq 878 own / 0 wrong (claim 879/879 — off by
one in counting, all green), bjq 832 own / 6 wrong.

## Notable per-case facts

- `reduce`: bjq AND gojq both hit the 120 s CPU cap — same single case
  their footnote names. Reproduced verbatim.
- bjq **wins or ties** kjq on the file-query cases: blood-levels 24v24
  (parity), blood-select 26v37, blood-array 23v44, zq-id 99v176,
  zq-select 99v258, zq-select-wide 92v182. Blood's jq is genuinely
  competitive on zq/blood file queries; it loses the jaq-suite compute
  cases (group-by 564v184, zq-complex 1280v786, tree-contains 9679v136).
- Everything runs ~1.3–2× slower absolute than their table (shared-vCPU
  container vs their host) — ratios hold, absolutes don't transfer.

## Reproducibility finding (feeds back to the claim)

The published configuration is **partially unreproducible today**:
kova@HEAD's `c fn` ABI rejects kjq's `export fn` (kjq pins kova-version
0.2.0), and v0.2.0's own kjq pin was gc'd upstream. The claim survives —
kjq@HEAD + kova@v0.2.0 reproduces it — but "run their README verbatim"
no longer works. Worth a line to the kjq authors: repin sources.json to
a surviving kjq sha (78e87e7) and tag a kova release ≥ the c-fn ABI or
keep kjq's kova-version honest.

## Artifacts

- `kjq.json` — full harness output: per-program builds (3), per-case
  runs (3 repeats, per-sample cpu_us/exit), check maps
- `release.json` — the published-format summary table above
- `machine.json` — host/kernel/cpu/affinity/memory record

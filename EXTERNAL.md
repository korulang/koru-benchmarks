# EXTERNAL — the claim funnel

Every external benchmark, shootout, or performance claim lands here before
anyone argues about it. The funnel has four exits. **"Ignore" is not one of
them** — dismissal requires written evidence, because the cost of a missed
outrageous claim is higher than the cost of checking it.

## The four exits

- **COVERED** — an existing board already measures this workload class.
  Verdict cites the suite and rows. Done; no new work.
- **RAISE** — reproduce at *their* terms: their inputs, their harness
  shape, their correctness gate, our implementation as a new column or
  port. Becomes a `WORK-QUEUE.md` item with a receipt requirement.
- **WATCH** — wrong category for our boards (a compiler project, not a
  workload; too immature; single-author toy) *or* interesting methodology
  worth stealing. Every WATCH names its re-check trigger.
- **DISMISS** — only with written evidence: broken methodology, vacuous
  workload, a claim that cannot survive its own harness. "It seems slow"
  is not evidence.

## Intake ledger

| date | repo / claim | what it is | coverage | verdict | evidence / next |
|---|---|---|---|---|---|
| 2026-12-26 | `kujolang/kujo` benchmarks/radix-cat | 1M-pixel image restore via two stable base-1000 radix passes; Kujo 10.39 ms vs Rattle 15.86 / Rust 17.39 / **Blood 18.47** (Lima guest, i7-9750H); packed-VM follow-up 6.85 ms w/ 6 rayon workers | **Not covered** — corrected by triage: Xu `sort_lcg` already runs two stable LSD radix passes and `lsm_compaction` sorts records by key+sequence, so radix-sort-of-integers is *not* the gap. The uncovered part is the specific workload: shuffled-pixel permutation + image-restore oracle. `image_sobel_blur` is convolution, not permutation | **RAISE** | Methodology is strong: 4-round position rotation, taskset, monotonic clocks (rejected a run on clock step-backward), `cpu-limits.txt` throttle record, untimed correctness gates, disclosed asymmetries (Kujo 32-bit packed cells vs 64-bit records). → WORK-QUEUE D1. Steal: cpu-limits + clock-sanity → A1. |
| 2026-12-26 | `kovalang-org/kjq` | jq-in-Kova claiming **7× vs jq** on 38 benchmarks (30 jaq + 5 zq + 3 blood), 879/879 jq conformance. Table includes **bjq** (`anomalyco/blood` apps/bjq — our Blood): 32/38 correct, ≥3.51× slower than kjq | **Not covered** — we measure JSON *parse/tokenize* (`awfy_json_parser`, `json_tokenizer`) but not jq *filter evaluation* — a different workload class (streaming tree-walk + builtin library) | **RAISE — cheapest raise available** | Their harness is `bench/build_vs_run` in `kovalang-org/kova`; wrong answer counts as slowest, so no skipping hard tests. Our horse is already in their race. → WORK-QUEUE E1. Bonus finding for blood-benchmarks: bjq is now publicly behind kjq on both speed *and* conformance (831 vs 879). **CLAIM CONFIRMED 2026-12-26** — `results/external/kjq-38-2026-12-26_hetzner_fsn1_ccx23_kjq-claim/`: kjq **6.96×** vs jq geomean (claim ~7×) on ccx23 EPYC vs their host; correctness column reproduced exactly (38/32/37/37/38); bjq ≥2.4× behind uncapped / 32 correct; both capped cases (`reduce`) match their footnote. Disclosed deviation: kjq@78e87e7 (published pin `1987b0ec` was **gc'd upstream** — their config is no longer verbatim-reproducible; kova@HEAD's `c fn` ABI also rejects it). Reproducibility note worth feeding back to kjq authors. |
| 2026-12-26 | `lfglabs-dev/lean-native` | Verified optimizing compiler backend for Lean 4 (LCNF→LNIR→LLVM, kernel-checked rewrites, GPU/MCU targets). Honest split: `main` ≈1.0× stock Lean median, **345× behind Expert C**; the headline 1.44 ms pipeline is `exp/int-12` prototype only | n/a — a compiler project, not a workload benchmark | **WATCH** | Methodology exemplar: publishes own losses, labels prototype-vs-main per claim, `TRUSTED.md` line-locked assumptions, axiom audit + mutation tests. Re-check trigger: `exp/int-*` merges to main with claims intact, or we ever court verified-compilation comparisons. |
| 2026-12-26 | `knopp/dl_region_slopbench` | Rust/Dart/TS on 2D integer region algebra (DlRegion-inspired): union/intersect/hit-test over seeded rectangle sets. Rust safe wins all (563 µs total); Dart AOT ~2×, `dartc` 2.47×, Bun ~2× | **Partially covered** — corrected by triage: Xu `physics_collision` (uniform-grid collision) and `raytrace_sphere` (ray intersection, measured peers on BOARD) cover computational geometry generally. The uncovered part is seeded integer rectangle-set union/intersection/hit-testing specifically | **RAISE (low priority)** | Legit small bench: same algorithm + seeded inputs + shared correctness suite, median of 3, M1 Max. Allocation/integer-heavy — exactly the class where managed languages lose. Adding a `koru/` column at their terms is a bounded port. → WORK-QUEUE E2, queued behind radix-cat and kjq. |

## Rules for running the funnel

1. Intake is cheap: URL + one-line "what it claims" is enough to start.
2. The coverage check names the suite and case — "we don't do that" is a
   claim that needs the case list, not a vibe.
3. RAISE items enter `WORK-QUEUE.md` with their receipt requirement;
   they do not jump the queue ahead of the behinds already measured.
4. WATCH entries carry their re-check trigger — a watch without a trigger
   is a dismiss wearing a costume.
5. This file is append-mostly. Verdicts may be revised with new evidence;
   the revision is noted inline, never silently overwritten.

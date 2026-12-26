# Benchmark pipeline triage review

Read-only audit of 5fdc18c. No builds or benchmark runs. References below use Xu for `suites/xu-crosslang` and Osprey for `suites/osprey-compute-kernels`.

## 1. External coverage — FLAG

The four routing decisions hold. Two coverage rationales overstate the gaps. I compared all 126 top-level entries in Xu `cases.json` with the 23 directories in Osprey `reference/cases/` and `koru/`, including `primes-sieve`. Xu has **125 workloads** plus `_meta`. Only `http_concurrent` (status `gap`) is missing from the 124 board rows (Xu BOARD.md:18–141).

| Intake | Finding |
|---|---|
| Kujo, EXTERNAL.md:26 | **FLAG, retain RAISE.** Xu's Koru `sort_lcg` already uses two stable LSD radix passes on 100,000 integers, despite being called a comparison sort here (Xu koru/sort_lcg/sort_lcg.k:1–15). Even `cases.json → lsm_compaction.audit` describes sorting records by key and sequence. Neither restores shuffled pixels. `image_sobel_blur.note` describes blur and edge detection. The gap is the pixel permutation and restoration oracle. |
| kjq, EXTERNAL.md:27 | **SOUND, RAISE.** No jq or JSON filter evaluation. Xu `awfy_json_parser.note` describes parsing and hashing a DOM, `json_tokenizer.note` describes tokenization, and `sql_query_exec.audit` covers grouping and sorting. No Osprey counterpart. |
| lean-native, EXTERNAL.md:28 | **SOUND, WATCH.** Neither inventory tests a Lean compiler backend or verifies its rewrites. The row distinguishes the prototype and gives a concrete trigger under EXTERNAL.md:15–17. |
| slopbench, EXTERNAL.md:29 | **FLAG, retain RAISE.** Computational geometry exists. Xu `physics_collision.audit` covers uniform-grid collision detection and `raytrace_sphere.note` covers ray tracing, with actual intersection tests in Xu koru/raytrace_sphere/raytrace_sphere.k:95–102. The latter has measured peers (Xu BOARD.md:99,106). Neither suite has seeded integer rectangle-set union, intersection and hit-testing. |

## 2. Queue boundedness — FLAG

All 12 entries inherit the generic receipt rule (WORK-QUEUE.md:4–6,105–107 and PIPELINE.md:42–49). The following checks distinguish a missing acceptance test from a missing artifact. Line numbers in the first column refer to WORK-QUEUE.md.

| Item and lane | One-session assessment |
|---|---|
| A1 R, 24–30 | **FLAG.** Three producers and a clock-fault test. One passing receipt can leave Docker and Orisha untested. Separate harness validation from propagation. Require a normal and a rejected clock sample, plus evidence for each producer. Load already exists on full runs (bench.sh:322–326,406). |
| A2 R, 31–37 | **FLAG.** Provisioning the whole field and validating the stream are separate jobs. Ten cells on one kernel can pass without any variant or the promised field. Freeze the expected field and compare same-run statuses and values across the rehearsal. |
| A3 R, 38–42 | **SOUND** for the stated minimum. Require the same run's `primes-sieve/koru-par` cell on both sides. Count this once if A2 already proves it. The historical plain cell is 37.30 ms, not 37.5 (live.jsonl:292). |
| B1 K, 46–49 | **FLAG.** Bounded, but filtered runs bypass JSON persistence (bench.sh:319–322,338–343). Archive output, oracle and machine context separately. Restrict the field to Koru, C and cmap or it invokes Blood too (bench.sh:167–172). The old cmap ratio is already 7.51/7.99 = 0.94, distinct from C's 0.60. |
| B2 K, 50–55 | **FLAG.** Stop after two profiles and allow independent or inconclusive causes. A common fix is speculative. Compare Xu `huffman_coding.perf_audit` with `scimark_montecarlo.note` (heap operations versus random numbers and circle tests). |
| B3 K, 56–60 | **SOUND** as attribution only. Record allocation and traversal evidence. Recheck the comparator before closure. BEHIND.md:33,107 calls carena like-for-like, while today's port allocates and frees nodes (Osprey koru/binarytrees/binarytrees.kz:16–39,53 and README.md:52–59). The old timing alone cannot establish protocol equivalence. |
| B4 K, 61–63 | **FLAG.** Two open-ended algorithm changes with no separate oracle or timing target. Split by kernel, preserving the original baseline and recording before/after against the same expert variant. BEHIND.md:35,51–58 already distinguishes primes from primes-sieve. |
| Q1 L, 67–70 | **FLAG.** Correct human lane and bounded decision. Record the ruling, intended remote revision and label as the decision receipt. The measurement schema alone cannot represent it (PIPELINE.md:42–44). |
| C1 R, 71–73 | **FLAG.** One run is bounded after Q1 and committed A1. The given command does not guarantee main or the full field. The script derives the branch from the sibling checkout, archives benchmark HEAD and forwards the field override (scripts/bench-on-hetzner.sh:34,123–127,140–149 and docker/Dockerfile:84–86). Default FIELD omits C3, Mojo, Haskell, OCaml and bend-par (bench.sh:167–172). Verify resolved compiler commit, expected matrix and missing cells before accepting the archive. |
| D1 K, 75–83 | **FLAG.** Explicitly unscoped suite with four implementations and an oracle. Separate fixture/oracle, Koru port and reference verification. Reserve B for local Blood work. Require restored-pixel equality and comparable timings under the original protocol (EXTERNAL.md:12–14,26). |
| E1 B, 90–96 | **FLAG.** Bounded bjq replay. Its timings alone cannot test kjq versus jq. Require matched kjq and jq runs with the same failure scoring and aggregation for the 7× claim. Keep 38 performance outcomes separate from the 879-case conformance suite (EXTERNAL.md:27). |
| E2 K, 97–101 | **FLAG.** Plausible single port, but no specific receipt for the raise (EXTERNAL.md:29,36–37). Require harness revision, seeds, checker results and per-operation medians against the same peers. |

## 3. Loss ledger — FLAG

Five spot checks use rival time divided by plain Koru time. Osprey keys below refer to `results/runs/20261223T201404Z_Trillian_arm64_8c348ca11.json → kernels.<kernel>.<column>.mean_ms`. The stream has its own source, `~/koru-christmas-proof-20261224-65920/full-live.Sfi0rR2J/live.jsonl` (BEHIND.md:62–65), run 1798150421645. Its 372 events include 70 measured, 23 missing-toolchain and 22 missing-source cells, matching the stated field.

| BEHIND.md | Evidence in ms | Result |
|---|---|---|
| 33 binarytrees | Osprey binarytrees, cexpert 205.67 / koru 2571.92 | SOUND 0.08 |
| 37 wordfreq | Osprey wordfreq, c 4.77 / koru 7.99 | SOUND 0.60 |
| 67–70 live wordfreq | live.jsonl:356,360,366,370 gives koru 7.64, c 4.80, cmap 6.44, blood 5.89 | FLAG C 0.63 and Blood 0.77, versus reported 3.85 and 1.91 ms, 0.50 and 0.72. Map comparator 0.84. |
| 84 huffman_coding | Xu BOARD.md:64 gives 47.3, 16.5, 20.3 | SOUND 16.5 / 47.3 = 0.35 |
| 92 csv_aggregate | Xu BOARD.md:49 gives 39.4, 27.4, 35.1 | FLAG 27.4 / 39.4 = 0.69543, rounding to 0.70 versus 0.69. No higher precision is supplied there. |

Additional discrepancies

- **Live losses change membership.** BEHIND.md:67–72 gives binarytrees 0.77 vs C and 0.93 vs Blood. Live lines 20,24,32 give 651.95/815.46 = 0.80 and 816.76/815.46 = 1.002, removing the Blood loss. Listops is behind both at 0.83 and 0.90 (212,216,224). C ratios for collatz and digitsum are 0.87 and 0.85 (52,56,84,88), versus 0.83 and 0.82.
- **Live wins also drift.** In BEHIND.md:70–72 order, C/Koru gives ackermann 5.8, fib 15.6, hanoi 36.8, nestedloop 25.3, pascal 20.9 and primes-sieve 11.5 (live lines 4/8,132/136,164/168,244/248,260/264,292/296). None matches the listed C comparison. Separately, BEHIND.md:53–55 calls 428 ms C field best despite listing 47.4 ms Rust.
- **Xu totals conflict internally.** BEHIND.md:78 faithfully copies Xu BOARD.md:142, but those counts sum to 140. Rows 18–141 yield **16** wins, 45 parity, 14 losses, 15 excluded and 34 n/a. BEHIND.md:12–14 also uses a stricter loss threshold than Xu BOARD.md:12–13. Xu `algorithm_search` at 216.3/268.9 = 0.804 is parity (line 28) yet a ledger loss by that rule. Keep source verdicts and ledger thresholds explicit.

## 4. Station coherence — FLAG

- **Ingress and triage.** All raises reach D1/E1/E2, WATCH has a trigger and all four lanes have work (EXTERNAL.md:26–29, PIPELINE.md:56–61). But automatic loss creation (PIPELINE.md:18–20) has no corresponding filtered receipt path (bench.sh:319–322), and WORK-QUEUE.md:15,105–107 relies on reporting. Worker discoveries have no triage rule at PIPELINE.md:20–27. A2, Q1 and C1 are infrastructure or decision work with no explicit intake route (WORK-QUEUE.md:31–37,65–73).
- **Staging drops losses.** PIPELINE.md:26–32,77–79 requires ranked work and ownership. WORK-QUEUE.md:44–63 maps just four of 13 Osprey rows and five of 14 Xu losses. Nine rows on each board lack an explicit assignment, including coins, textstats and avl_tree (BEHIND.md:33–45,84–97). Give each an owner or queued reference before K advances to D1.
- **Commissioning lacks an eligibility rule.** Top unchecked per free lane permits E1 and B1 immediately alongside A1 despite integrity-first language (PIPELINE.md:29–36,63–65 and WORK-QUEUE.md:22,87–90). Distinguish per-lane priority from hard prerequisites. Mark D1 unready, C1 blocked until its gates pass, and active items claimed with worker identity. A checkbox flipped only at receipt cannot distinguish waiting from running (PIPELINE.md:47–49).
- **Closure needs a comparison key.** PIPELINE.md:42–49,69–73 assigns the driver ledger updates, while WORK-QUEUE.md:4–6,105–107 allows partial reporting. Require the driver to link the exact run, kernel, variant, comparator, tier and oracle before moving a loss to Closed (BEHIND.md:15–20,105–109). A profile can finish B3 while its loss stays open. A cmap result cannot prove parity against fixed-array C. The stream and Xu sections also lack the explicit tier required by BEHIND.md:18–20,60–78.

## Overall verdict

**Not ready for automatic dispatch.** The single biggest risk is closing or assigning a loss using the wrong receipt. The cited stream already turns Blood parity into a binarytrees loss, and B1 can finish without producing the expected archive. Require a reproducible link from each verdict to its exact comparison before the driver accepts a receipt, then dispatch only bounded items with satisfied prerequisites.

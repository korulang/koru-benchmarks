# WORK-QUEUE — benchmark drive, nudge by nudge

The inventory that makes "drive the benchmarking forward" mechanical.
Revised after the first Astra triage (`TRIAGE-REVIEW.md`, 2026-12-26) —
items now carry explicit acceptance tests and status fields.

Every item is bounded enough for one worker. Pick-up contract: read the
item, do the work in a scratch/worktree where the repo rules require it,
seal a receipt, report the row back here or in `BEHIND.md`.

**Standing constraints (every item)**

- Never `zig build` koru or edit `koru_std/`/`src/` while a regression
  suite is live — `pgrep -fl "run_regression|zig build"` first.
- Workstation bench numbers are **exploratory tier** (this Mac runs hot);
  board-worthy numbers come from `scripts/bench-on-hetzner.sh` or another
  quiet rig. Label every result with its tier.
- A measured behind lands in `BEHIND.md` the same turn it is measured.
- Compiler defects found while porting/benching Koru code are fixed in
  `~/src/koru`, not routed around (repo law).
- koru `main` is 5 commits ahead of origin + dirty — the quiet rig clones
  GitHub `main`, so rig runs currently measure *older* koru than local.
  Item Q1 owns that decision.

**Receipt key (required to close any loss)** — every receipt must let a
reader reproduce the verdict: run id, kernel/workload, variant column,
comparator column, measurement tier, oracle status. A number without its
comparison key cannot close a `BEHIND.md` row. Statuses: `queued` →
`claimed:<worker>` → `done` (receipt path) — a checked box without a
receipt path is not done.

## A · Measurement integrity — do these first, they make every later number honest

- [x] **[R] A1a — Clock sanity + machine-context capture in `bench.sh` —
  DONE 2026-12-26 (driver).** Every timed cell is now bracketed by a
  monotonic-clock check: a backward step flags the cell `clock-fault`
  (excluded from timing, same treatment as UNVER) instead of being
  averaged. Machine context (cpu brand, loadavg, ncpu, cpu_freq_limit —
  `pmset -g therm` on Darwin, cpufreq on Linux) prints once per run so
  filtered runs carry it in their log, and `load_avg_start` +
  `cpu_freq_limit` + `clock_check` land in latest.json for full runs.
  Acceptance receipts: normal filtered run (`digitsum`, field=c) prints
  Context + measures 6.6 ms; `BENCH_FAKE_CLOCK_STEP=1` run flags the same
  cell `CLOCK` — reject path proven, not silently averaged.
- [ ] **[R] A1b — Propagate machine context to docker rig + Orisha host.**
  Same fields into the rig's per-kernel metadata and the stream host's
  per-round events. Separate item from A1a: one passing bench.sh receipt
  must not be allowed to imply the other two producers are covered.
  Acceptance: evidence from each of the three producers.
  **2026-12-26 status:** producer 1 (bench.sh) DONE via A1a. Producer 2
  (docker rig) VERIFIED-BY-CONSTRUCTION — `docker/Dockerfile:129`
  `COPY . /bench` ships the same bench.sh; `bench-on-hetzner.sh` runs
  `./bench.sh` in-container with `/root/kb/results` bind-mounted, so
  `machine_context()` executes on the rig's Linux env and its fields
  (`loadavg_start`, `cpu_freq_limit`, cpu, ncpu) land in the pulled
  `results/droplet/*.json` archive. First quiet-rig run doubles as the
  live receipt. Remaining scope: producer 3 — the Koru board host's
  per-round UDP event schema needs context fields; a .k program change,
  fleet-scale.
- [ ] **[R] A2 — Stream the full field, localhost rehearsal.** Freeze the
  expected field first (write it down: which columns, which statuses),
  then stream ≥10 measured columns on one kernel and diff spectator
  tables cell-for-cell against `results/latest.json` — same-run statuses
  AND values, not just "a stream happened". The Dec 24 proof covered
  koru/c/blood(+2 absent); the rig's full set is koru-par, koru-fold,
  koru-aos/soa, rust, odin, blood, bend(+variants), osprey, c3, mojo,
  haskell, ocaml.
- [ ] **[R] A3 — `koru-par` column in the show.** primes-sieve's honest
  number is koru-par 7.80 ms (plain `koru` 37.30 ms). Field variant
  columns so the live board doesn't undersell the language. Dedup with
  A2: if A2's frozen field already includes koru-par, this closes as a
  note on A2's receipt, not a second run. Receipt: streamed cell ==
  bench.sh cell for the same variant, same run.

## B · Loss closures — ordered by ratio × tractability (see BEHIND.md for numbers)

- [x] **[K] B1 — wordfreq: archive + verify — DONE 2026-12-26 (driver).**
  Receipt: `results/manual/b1-wordfreq-20261226T031102Z.{log,meta}` —
  run id manual/b1-wordfreq-20261226T031102Z, kernel wordfreq, columns
  koru/koru-fold/c/cmap, comparator cmap (like-for-like) + c (artifact),
  tier exploratory, oracle bench.sh built-in (all timed cells passed),
  machine M2 Pro loadavg ~7–9, koru_commit 8fa5ce685. Result: koru 1.8 /
  fold 1.6 / c 1.9 / cmap 3.0 ms — **koru beats cmap 1.67×, fold beats
  all**. BEHIND.md row closed. Uniform ~4× speedup vs Dec-23 receipt is
  machine-state (that run was load-133) + rebuilt koruc; ratios are the
  signal.
- [x] **[K] B2 — xu string/codec cluster attribution — DONE 2026-12-26
  (driver).** Receipt `results/manual/b2-xu-attribution-20261226.md` +
  recheck log. Verdict: NOT one shared cause — md5_chain closed as
  stale-board (fresh 0.89×); string_build is a port-fidelity gap (i64
  grid vs C's char buffer — spawned B6); huffman/scimark/levenshtein
  share the tor-chain inner-loop class with a proven fix shape —
  counted `for(0..N) ! each` (spawned B5). Deliverable allowed
  "inconclusive" per spec; it landed "decomposed."
- [x] **[K] B5 — Re-port tor-chain inner loops — CANCELLED 2026-12-26
  (driver call on seat receipt).** Leg 1 (levenshtein_dp → counted-for)
  came back oracle-exact but perf-neutral: 38.2→37.5 ms = noise at
  loadavg ~4–5, clang control flat. Hypothesis dead on two independent
  nulls — huffman already runs counted-for hot loops and still loses
  0.32×. The cluster's real class is the audits' "generic
  loop/codegen overhead + @rem" — compiler-side, spawned as B7.
  Worker reaped by seat.
- [x] **[K] B6 — string_build bytes port — DONE 2026-12-26 (worker
  t1jc, commit 0e4713e, seat-audited).** u8-grid port landed
  oracle-byte-exact; memory protocol fixed 8×→1× as designed. Honest
  bench: koru 6.4→5.6 ms (~12% real, small) — still ~3× behind clang.
  Worker residual endorsed by seat: at 8 MB the grid fits cache, so
  width was never the bottleneck; the trailing gap is emitted-code
  loop overhead = exactly B7's target. Feasibility note retained:
  `std/grid` element types are width-typed — `{ b: 0[u8] }` u8-grids
  already ship in md5_chain/aes*/strings_io ports; `std/bits` is the
  bit-packed alternative, unnecessary here.
- [x] **[K] B7 — Emitted-Zig attribution → COMPILER FIX LANDED
  2026-12-26.** Attribution named the mechanism (conditional grid store
  through address-taken global → per-iteration branch, ~21% mispredict =
  94% of the 2.6× gap; branchless parity 11.6 vs 11.4 ms proved it).
  Evidence packet: `results/manual/b7-scimark-attribution/`. Seat-minted
  worker shipped the emitter fix — **koru commit `a89cdd3f8`**,
  audit-verified: scimark 32.5→12.8 ms vs clang 11.5 (branch gone —
  csel+unconditional str), oracle-exact, 20 filtered regressions + new
  pin 697_027 green. HONEST PARTIAL: huffman 47.3→41.9, levenshtein
  40.9→37.7 — modest because their hot writes use computed indices the
  bounds proof correctly refuses. **Next arc (named by seat): multi-entry
  stored blocks + computed-index bounds proofs** — where the remaining
  cluster gap lives. Re-bench all four cluster benches on the fixed
  compiler before writing new ratios into BEHIND.md. **Re-bench DONE
  2026-12-26** (clean-worktree koruc @ a89cdd3f8): scimark 12.8/cl 11.5
  = 0.90 parity → CLOSED; huffman 41.9/cl 13.8 = 0.33, levenshtein
  37.8/cl 16.6 = 0.44, string_build 5.5/cl 1.8 = 0.33 — residuals
  unchanged, owned by t1jg computed-index arc.
- [x] **[K] B8+B9 — string_build attribution + port fix — DONE
  2026-12-26 (driver-run).** Attribution
  `results/manual/b8-string-build-attribution/`: residual was a
  per-element `@rem` in csum — clang control at identical semantics
  measured 5.6 ms ≈ koru 5.5 ms, so NO compiler gap (does not feed
  t1jg's arc). Port aligned to reference semantics (plain accumulate;
  rem provably dead: sum ≤5.7e7 < modulus ∀ inputs) → bench_xu 2.2 vs
  clang 2.0 = 0.91× parity, row CLOSED in BEHIND.md. Methodology note
  in packet: phase-isolated micro-binaries can DCE the loop under
  measurement — check disasm before trusting timers.
- [ ] **[K] B3 — binarytrees 0.08× vs cexpert — flagship gap (attribution
  only).** 2572 ms vs 205 ms. Bounded first step: where does the time go
  (per-node malloc/free vs cexpert layout? arena? codegen?). Record
  allocation and traversal evidence. **Comparator check required before
  closure**: today's Koru port allocates/frees nodes
  (koru/binarytrees/binarytrees.kz:16–39,53) while `carena`/`cexpert`
  comparators may use a different memory protocol — an old timing alone
  cannot establish protocol equivalence. Seal attribution; fix is a
  separate item.
- [ ] **[K] B4a — factorial 0.28× vs cexpert.** Split from B4: one kernel,
  preserve the original baseline, record before/after against the same
  expert variant. Algorithm work in the Koru port, not compiler work.
- [ ] **[K] B4b — primes 0.36× vs cexpert.** Same shape as B4a. Note:
  `primes-sieve` (7.8 ms koru-par) is the designated expert-tier answer —
  B4b is about the plain `primes` kernel's algorithm, a different row.

## C · The publishable run — gated on a decision, not work

- [ ] **[L] Q1 — koru `main` push ruling (Lars).** 5 unpushed transition-audit
  commits + 61 dirty files. The rig measures GitHub `main`; until ruled,
  every quiet-rig number describes last week's koru. Options: push main,
  or accept rig = origin/main and label receipts accordingly. **Receipt
  for this item is the ruling itself** — record the decision, the
  intended remote revision, and the label scheme for downstream receipts.
- [ ] **[R] C1 — Quiet-rig Christmas run (blocked: Q1 + A1a).**
  `SRC=local ./scripts/bench-on-hetzner.sh` — but the command alone does
  not guarantee main or the full field: the script derives the branch
  from the sibling checkout and the default FIELD omits c3, mojo,
  haskell, ocaml, bend-par (bench.sh:167–172). Before firing: resolve
  and record the compiler commit the rig will clone, freeze the expected
  column matrix, and know which cells will read absent. Then: self-destruct
  box, receipt pulled back, archive verified against the frozen matrix
  *before* anyone quotes a number.

## D · New surface — bigger, scope later

- [ ] **[K] D1 — radix-cat suite (unready — needs scoping first).**
  Triage corrected the gap: radix-sort-of-integers is NOT uncovered
  (`sort_lcg` already does two stable LSD passes); the uncovered workload
  is shuffled-pixel permutation + image-restore oracle. Split into three
  bounded sub-items when scoped: (a) fixture + oracle (1M-pixel golden
  retriever, shuffled stream, restored-pixel equality gate), (b) Koru
  port at their terms, (c) reference columns verified against the same
  oracle. Blood reference work follows blood-benchmarks conventions —
  coordinate, don't duplicate. Full intake: `EXTERNAL.md`.

## E · External raises — reproduce claims at their own terms

From `EXTERNAL.md`. These enter the queue *behind* the measured behinds —
they spread the board outward, they don't outrank closing known losses.

- [x] **[B] E1 — kjq-38 claim check — DONE 2026-12-26, CLAIM CONFIRMED.**
  Full pipeline on ccx23 (their Containerfile + lld layer, kova@v0.2.0
  release, kjq@78e87e7 after the published pin `1987b0ec` proved gc'd
  upstream — disclosed deviation). Receipt:
  `results/external/kjq-38-2026-12-26_hetzner_fsn1_ccx23_kjq-claim/`
  (CLAIM-CHECK.md + raw kjq.json/release.json/machine.json). kjq **6.96×**
  vs jq geomean (claim ~7×); correctness column exact 38/32/37/37/38;
  bjq 32/38 and ~2.4×+ behind kjq — Blood wins the zq/blood file-query
  rows, loses jaq-suite compute. Reproducibility note filed for kjq
  authors (pin gc'd + HEAD c-fn ABI drift).
- [ ] **[K] E2 — slopbench koru column.** knopp/dl_region_slopbench:
  seeded integer rectangle-set union/intersection/hit-testing (the
  uncovered slice — `physics_collision`/`raytrace_sphere` already cover
  geometry generally). Receipt must name: harness revision, seeds,
  checker results, per-operation medians vs the same Rust/Dart/TS peers.
  Queue behind D1.

## Coverage check — every measured behind has a disposition

Triage flagged that B-items covered only 4 of 13 Osprey rows and 5 of 14
Xu losses. Dispositions for the rest (all exploratory-tier, all still
open):

| row | disposition |
|---|---|
| osprey coins 0.46×, textstats 0.61× | deferred — queue behind B4; revisit after B2 attribution names (or clears) a shared cause |
| osprey collatz/gcdsum/listops/josephus/digitsum/exprtree/mutual/copn ~0.85–0.95 | near-parity band — fold into B2's attribution sweep if a shared cause emerges; no separate items |
| osprey factorial/primes | B4a / B4b |
| osprey binarytrees, wordfreq | B3 / B1 |
| xu huffman/md5/scimark-mc/string_build/levenshtein | B2 cluster — md5+scimark+string_build CLOSED; huffman/levenshtein → t1jg computed-index arc |
| xu avl_tree 0.46× | **B10 round-1 DONE** — attribution `results/manual/b10-avl-attribution/`: event-ABI tax (real calls/level, no TCO via global-store returns). Feeds t1jh ABI arc |
| xu hex_codec | **CLOSED 2026-12-26** — u8-grid port fix, 1.12× win (`results/manual/b10-hex-codec/`) |
| ~~xu array_ops 0.54×~~ | **CLOSED 2026-12-26** — counted-for + dead-rem + `&7` port fix: 1.11× win (`results/manual/b10-array-ops/`) |
| ~~xu csv/sobel/toml u8 sweep~~ | **B11 DONE** — width lever exhausted: only hex_codec's ref used narrow storage; csv u8 kept as strict improvement (0.69×); sobel/toml i64 is ref-faithful. ALL remaining xu losses now point at event-ABI on non-counted-for shapes → t1jh arc |
| ~~xu digitsum~~ | **B14 DONE — hypothesis REFUTED**: recursion fully deforestationd (iterative magic-divide loop ≈ clang instr-for-instr); 0.84 fresh residual = multi-entry CFG frontend noise, no ABI tax exists here. `results/manual/b14-digitsum/` |
| ~~deslop census pin refresh~~ | **DONE 2026-12-26** — koru `08b7bc6b8`: all four src//koru_std baselines re-pinned to committed measurements at a3383a683 (48-tier 992/1120, 32-tier 2311/2986, stdlib 536/517, host 1610/1475); foreign WIP excluded per convention; gate green |
| ~~xu huffman/levenshtein B12~~ | **DONE** — huffman 0.33→0.44× port-side (9f7d678); levenshtein honest hold = FIRST CLEAN ABI-RESIDUE PROOF: counted-for already, handlers inlined, folding +0% → residual is grid-access protocol (`__koru_at` bounds-check/read, struct-wrapped grids, i64 width) |
| ~~grid-access ABI attribution~~ | **B13 DONE + ARC LANDED** — t1jq bounds-elision `7b01eabf8`: levenshtein 0.44→**0.86** (inner loop 13 instrs/cell = clang census exactly). Suite re-measure: huffman 0.45 honest-null (negative pin held), toml 0.70 null (store-cell residue = follow-on scope), all other rows hold. `results/manual/b13-grid-access/` |
| ~~xu csv 0.69×~~ | **B15 DONE — 0.80** (f7ed7a5, 22.9ms beats rust; residue = kept data-dependent hashn/pval/probe/keyeq tori) |
| ~~xu toml 0.72×~~ | **B16 triaged — NOT a port candidate**: byte-scans already iterative in asm; residual = store-cell parser state + per-token dispatch = ABI residue (t1jm-extension territory). `results/manual/b16-toml-attribution/` |
| ~~xu sobel 0.76×~~ | **B17 DONE — 1.0× parity** (5d8c5d4): counted-for rewrite, oracle byte-exact, official board koru 6.5ms vs clang 6.4 / rust 6.7 (was ~9.2). Trap recorded in commit: slice-cell counter blocked vectorization, ST[].v field access fixed it. **ALL xu port rows closed** |
| xu nested_loop | reclassified parity-vs-C (rust-relative only) — no action |
| **B20 range-fixpoint defect** | **FILED** — regexp_search_cap.k hangs backend 12min+ on 7b01eabf8 vs 1m54s pre-arc; seat ruled DEFECT → t1jt prerequisite (widening-with-fuel). `results/manual/b20-range-fixpoint-hang/` |
| **B26 arith-select regression** | **CLOSED** — hotfix 6f707d0ef (result-type ascription); toml+csv compile-green verified on 4a6903b28 |
| **B21 dispatch cluster** | **ATTRIBUTED** — full-board discovery: math_bits 0.08/method_sum 0.09/fn_val_sum 0.09/match_sum 0.16/matmul 0.30/iface_sum 0.49 = store-cell+call-boundary shape → param-promotion arc's acceptance suite. `results/manual/b21-dispatch-cluster/` |
| ~~osprey sweep~~ | **DONE 2026-12-26 driver-side** — fresh re-measure: listops parity-closed; factorial/primes/coins/textstats were load/expert artifacts (vs c: parity-or-ahead). Survivors attributed: binarytrees 0.76 (B18 optional+allocator ABI), collatz 0.81 (B19 arithmetic if-conversion), digitsum 0.83 (B14 noise). `results/manual/b18-*/b19-*/` |
| xu heap_priority | CLOSED 2026-12-26 — 0.94× fixed-compiler, parity twice-measured |

## Reporting loop

After every item: update `BEHIND.md` (close or add rows **with the
receipt key**), note the receipt path + status here, and the next nudge
picks the top unchecked item *whose prerequisites are met*. Lane
priority is per-lane; hard prerequisites (Q1→C1, A1a→C1, D1-scoping→D1)
block regardless of lane. The seat or this session commissions; workers
never self-assign from this file.
| **B27 levenshtein regression** | **CLOSED** — 0144ed6b4 decl-memo pointer dangle; fc750d10d fix verified 19.4ms=parent, pin 697_036 |

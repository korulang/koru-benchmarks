# WORK-QUEUE — benchmark drive, nudge by nudge

The inventory that makes "drive the benchmarking forward" mechanical.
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

## A · Measurement integrity — do these first, they make every later number honest

- [ ] **[R] A1 — Clock + throttle discipline in the harness.** Borrow the
  radix-cat method: record host CPU speed limits / loadavg alongside each
  run's receipt, and sanity-check monotonic clocks (they rejected an entire
  run when the wall clock stepped backward). Touch points: `bench.sh`
  receipt fields, `docker/` rig env capture, and the Orisha stream host's
  per-round metadata. Done when a receipt carries machine-throttle
  context and a bad-clock run is flagged, not silently averaged.
- [ ] **[R] A2 — Stream the full field, not the Mac subset.** The Dec 24 live
  proof streamed only koru/c/blood (+2 absent). The show should field the
  same columns the rig does — koru-par, koru-fold, koru-aos/soa, rust,
  odin, blood, bend(+variants), osprey, c3, mojo, haskell, ocaml — so the
  audience sees the real board. Done when a localhost rehearsal streams
  ≥10 measured columns on a kernel and the spectator tables match
  `results/latest.json` cell-for-cell.
- [ ] **[R] A3 — `koru-par` column in the show.** primes-sieve's honest number
  is koru-par 7.8 ms; the stream showed plain `koru` at 37.5 ms. Field the
  variant columns (or at minimum koru-par on kernels that have them) so
  the live board doesn't undersell the language. Receipt: streamed cell ==
  bench.sh cell for the same variant.

## B · Loss closures — ordered by ratio × tractability (see BEHIND.md for numbers)

- [ ] **[K] B1 — wordfreq like-for-like recheck.** The `c` cell is labeled
  `memory-protocol-artifact`; the honest comparator is `cmap`. One
  filtered `bench.sh wordfreq` run answers whether 0.60× is real or a
  labeling artifact. Cheapest item on the board — do it first.
- [ ] **[K] B2 — xu string/codec cluster attribution.** huffman_coding 0.35×,
  md5_chain 0.38×, scimark_montecarlo 0.38×, string_build 0.31×,
  levenshtein_dp 0.44× — five losses in one neighborhood smells like one
  shared codegen gap (bounds checks? byte-loop shape? allocation?).
  First deliverable is attribution: profile two of them, name the shared
  cause, *then* fix once. Do not commission five separate fixes blind.
- [ ] **[K] B3 — binarytrees 0.08× vs cexpert — flagship gap.** 2572 ms vs
  205 ms is an order of magnitude, not noise. Bounded first step:
  attribute where the time goes (per-node malloc/free protocol vs
  cexpert's layout? GC/arena behavior? codegen?). Seal the attribution
  before any fix attempt.
- [ ] **[K] B4 — expert-tier algorithm rows.** factorial 0.28×, primes 0.36×
  vs cexpert — these are hand-optimized C comparators; closing them is
  algorithm work in the Koru ports, not compiler work. Queue behind B3.

## C · The publishable run — gated on a decision, not work

- [ ] **[L] Q1 — koru `main` push ruling (Lars).** 5 unpushed transition-audit
  commits + 61 dirty files. The rig measures GitHub `main`; until this is
  ruled, every quiet-rig number describes last week's koru. Options:
  push main, or accept rig = origin/main and label receipts accordingly.
- [ ] **[R] C1 — Quiet-rig Christmas run.** `SRC=local ./scripts/bench-on-hetzner.sh`
  once Q1 lands and A1 is in — 23 kernels × full column set, self-destruct
  box, receipt pulled back. This is the board everything else feeds.

## D · New surface — bigger, scope later

- [ ] **[K] D1 — radix-cat suite.** The kujolang/kujo benchmark (1M-pixel
  image restore via two stable radix passes) is a real workload our boards
  don't cover — memory-bound, image-shaped, and it already has four
  reference implementations incl. Blood. Porting it means: Koru radix.kujo
  + rust/c/blood reference columns + oracle (restored pixels). Scope it
  before commissioning; it is a suite, not a nudge. Full intake:
  `EXTERNAL.md`.

## E · External raises — reproduce claims at their own terms

From `EXTERNAL.md`. These enter the queue *behind* the measured behinds —
they spread the board outward, they don't outrank closing known losses.

- [ ] **[B] E1 — kjq-38 with our bjq.** kovalang-org/kjq benchmarks jq
  implementations on 38 public cases (jaq/zq/blood harness,
  `bench/build_vs_run` in kovalang-org/kova); bjq is already a contestant
  at 32/38 correct, ≥3.51× behind kjq. Bounded worker item: fetch the
  harness, build our bjq, run all 38, seal per-test CPU times + conformance
  count. Receipt answers both "is their 7× real" and "where does Blood's
  jq actually stand" — a public claim our ecosystem is already inside.
- [ ] **[K] E2 — slopbench koru column.** knopp/dl_region_slopbench: 2D integer
  region algebra, Rust/Dart/TS, same seeded inputs + shared correctness
  suite. Add a `koru/` implementation at their terms (their harness, their
  inputs, their checker). Allocation/integer-heavy — a workload class our
  boards lack. Queue behind D1.

## Reporting loop

After every item: update `BEHIND.md` (close or add rows), note the receipt
path here, and the next nudge picks the top unchecked item. The seat or
this session commissions; workers never self-assign from this file.

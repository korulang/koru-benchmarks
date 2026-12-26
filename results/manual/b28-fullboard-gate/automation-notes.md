# B28 — full-board-as-gate: automation notes (draft, finalize with board)

The xu board ritual, decomposed into mechanical vs judgment steps.

## Mechanical (automatable today)

1. **Compiler pin**: `git worktree add /tmp/koru-<sha> <commit> && zig build`
   — deterministic, ~4min.
2. **Board run**: `KORUC=<pin> ./bench_xu.sh` — already scripted;
   oracle verification is built in (WRONG/UNVER/NOT-RUN columns).
3. **Ratio computation**: koru/clang per row — pure arithmetic on the
   table; a `--tsv` emitter or awk pass suffices.
4. **Delta vs previous board**: join on bench name, flag |delta| > 20%.
5. **Compile-failure detection**: any `—` in koru column on a benchable
   row = automatic defect flag (B26 class — caught by eye this session).
6. **Watchdog**: per-bench compile+run timeout already exists implicitly
   (B20 hung 10min+ before anyone noticed — needs an explicit cap, e.g.
   300s compile / 120s run, kill+flag).

## Judgment (stays human/agent)

- Noise vs signal: loadavg at run time, min-runs sufficiency, whether a
  5% move is real (this session: 7-16% rangestate moves were honest
  range under load; 2x levenshtein was defect).
- benchable=false audit: cases.json shortcut-port exclusions (B21) —
  a ratio means different work; needs reading, not computing.
- Mechanism attribution: asm diffs, emitted-Zig inspection — the actual
  engineering.
- Defect vs honest-null ruling: same evidence, different dispositions
  (utf8 width null vs sieve width win — identical method, opposite truth).

## Proposed red-flag thresholds for the gate

- koru column `—`/WRONG/UNVER on benchable row -> BLOCK
- compile or run > 300s -> BLOCK (B20 class)
- |row delta| > 25% vs last clean board -> REVIEW (not auto-block;
  arcs legitimately move rows — collatz 0.81->1.21 was a win)
- oracle mismatch -> BLOCK always
- geomean of benchable rows regresses > 3% -> REVIEW

## Board experience notes (from this run)

- 124 rows took ~2.5h wall on a loaded machine — the gate needs a
  per-bench timeout AND a total budget; regexp_log_ops alone is ~5s
  x runs by design (documented in cases.json notes).
- The benchable=false class is INCOMPLETE: 15 marked, but the board
  shows ~6 more shortcut ports with extreme ratios (osprey_binarytrees
  228x!, coins/hanoi/pascal/osprey_fib flat-1.6ms rows) that are NOT
  marked. The gate should flag |ratio|>4x on unmarked rows for audit —
  that's how B21's class keeps leaking.
- Em-dash columns parse cleanly; "—" in koru column on a benchable
  row = automatic BLOCK (none this run).
- levenshtein_dp 20.1/16.6=1.21 confirms fc750d10d restored the
  bounds-elision win (was 0.43 on the regressed tree).

## What the gate arc should build

A `gate.sh` wrapper: pin compiler -> run board -> emit delta table +
flag column -> exit nonzero on BLOCK conditions. The judgment columns
(REVIEW items) print for the seat; BLOCKs stop the line. ~150 lines of
bash + the existing bench_xu.sh. The manual ritual already proves the
contract; the arc just makes it enforceable.

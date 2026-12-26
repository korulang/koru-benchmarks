# xu-crosslang measurement gate

`gate.sh` is the local pre-flight for the xu board. It pins the Koru
compiler to a commit, builds it in a detached worktree, runs
`bench_xu.sh`, joins the result against `cases.json` + the last baseline,
and prints a verdict. The gate flags; humans rule.

## Run

```sh
cd suites/xu-crosslang
./gate.sh                 # full board (~hours; same cost as bench_xu.sh)
./gate.sh fib             # name filter, same as bench_xu.sh
KORU_COMMIT=<sha> ./gate.sh
KORU_BENCH_MINRUNS=5 KORU_BENCH_WARMUP=1 ./gate.sh   # cheap smoke
```

Artifacts land in `results/gate/boards/board-<utc>-<sha>.{log,tsv,rows.tsv,report,verdict}`.
The machine board is `results/gate/baseline.tsv`; a non-BLOCK run replaces it.

## Verdicts

| verdict | meaning | exit |
|---|---|---|
| GREEN | no flags | 0 |
| REVIEW | \|delta\| > 25% vs baseline, benchable geomean ratio regression > 3%, or a benchable row produced no Koru timing (`hf-err`/`TIMEOUT`) | 0 |
| AUDIT | unmarked benchable row with \|koru/min(peer)\| > 4x | 0 |
| BLOCK | benchable row missing, `WRONG`, `UNVER`, build-failed, or compile `TIMEOUT` (> effective cap: 300s default, or the bench's `koru_build_timeout`) | 1 |

Thresholds come from `results/manual/b28-fullboard-gate/automation-notes.md`.
`benchable=false` rows are excluded from BLOCK/REVIEW/AUDIT; they still appear
in the TSV for coverage. `audit`/`collapse_audit` in `cases.json` mark a row
as already adjudicated for the >4x audit flag.

## Coverage notes

- `bench_xu.sh` now preserves `rows.tsv` via `KORU_BENCH_ROWS_OUT`, wraps the
  Koru build in a compile cap (`KORU_BENCH_BUILD_TIMEOUT`, default 300s),
  distinguishes oracle/hyperfine timeouts (`TIMEOUT`) from wrong answers
  (`WRONG`), skips `benchable=false` benches via `KORU_BENCH_SKIP_FILE`
  (gate-generated), and accepts per-bench `koru_args` and
  `koru_build_timeout` from `cases.json` through `KORU_BENCH_ARGS_FILE` /
  `KORU_BENCH_TIMEOUT_FILE` (gate-generated). `koru_build_timeout` is an
  adjudicated compile-cap exception — justify it in the row's `note`/`audit`.
- `cases.json` carries the B28 audit corrections: `coins` is honest
  unmemoized source auto-memoized by `loop_reduction`; `hanoi`, `pascal`,
  `osprey_fib`, `osprey_nestedloop`, `powmod` are `collapse=1` verified;
  `osprey_binarytrees` is the documented `hoistInvariantLoopPrefix` win;
  `aes*_key_setup` is real per-iteration key expansion; `myers_diff` is
  `benchable=false` because the pinned `koruc` emits a non-void handler that
  reaches end-of-body (Koru emitter defect, not a shortcut).

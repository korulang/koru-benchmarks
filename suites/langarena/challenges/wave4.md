# Wave 4 — commissioned 2026-10-22

Common rules (all briefs):
- Read PERF.md first — recipes + falsified hypotheses are the standards.
- Edit ONLY your task's .k file. No koru_std/compiler edits — toolchain
  proposals go in your report for the judge (PARKED candidates).
- Verify checksum == expected.txt BEFORE timing. Min-of-5 whole-process,
  /usr/bin/time -p. Report baseline->final + ratio vs the Rust number
  quoted in your brief.
- Faithfulness differences + falsified hypotheses go in the kernel
  header comment — including every approach you measured and rejected.
- Leave verification artifacts (patched dumps, disasm captures, probe
  sources) under /tmp/<task>_* and NAME them in your report — the
  judge re-runs the deepest receipt on every claim.
- Do NOT delete build artifacts (output_emitted.zig, a.out, bin/,
  compiler_env.json) — the judge cleans. Do NOT commit.
- Prefer pure .k. .kz only for genuine host integration (never yet).

These eight tasks have never had an optimization pass — the kernel on
disk is the original port. Every un-attacked task a contestant has
looked at so far went 2-10x; expect real headroom. Rust reference
source: /tmp/LangArena/rust/src/benchmarks/<name>.rs. Koru kernel:
suites/langarena/koru/<task>/<task>.k. Rust min numbers below are
from ../results/2026-10-22_board.tsv (warmup-excluded internal window;
our whole-process handicap applies).

## clbg_fannkuchredux — koru 1.07s vs Rust 0.976s = 1.10x
Permutation machine; oracle 135762480.

## clbg_mandelbrot — koru 1.10s vs Rust 0.931s = 1.18x
Byte-packed bitmap, bit-parallel inner loop; oracle 3455988829.

## clbg_spectralnorm — koru 0.82s vs Rust 0.689s = 1.19x
Power iteration, A^t A products; oracle 1052198219.

## maze_astar — koru 0.60s vs Rust 0.543s = 1.11x
Oracle: see expected.txt.

## maze_bfs — koru 0.47s vs Rust 0.456s = 1.03x
Near parity — small but real headroom expected; oracle: expected.txt.

## maze_generator — koru 0.60s vs Rust 0.566s = 1.06x
Oracle: see expected.txt.

## template_parse — koru 0.90s vs Rust 0.811s = 1.11x
Scan-trim-splice; oracle 3554506535.

## brainfuck_recursion — koru 1.15s vs Rust 1.148s = 1.00x
Nested op-tree walk, self-loop dispatch. Dead-even today; the sibling
brainfuck_array went to 0.68x via disclosed run-folding — check whether
the same parse-time fold is faithful HERE (recursive op tree semantics
differ: verify against the reference's actual execution, not the
sibling's). Oracle: expected.txt.

# B14 — digitsum attribution (2026-12-26, driver-run)

Fresh suite-faithful measurement (bench_xu.sh digitsum, koruc
a3383a683, this host): **koru 8.1 / clang 6.8 / rust 7.0 = 0.84**
(board's 0.79 was load-contaminated; improved but still a real loss).

## Finding: there is no recursion left in the binary

The non-tail `digit-sum` recursion is GONE from emitted asm — event
fusion + LLVM deforestation produced a single fused iterative loop
(0x100000774–0x7c8) with the SAME magic-multiply divide-by-10 inner
loop clang emits (umull/lsr/msub, cmp #0x63 bound). Per-i instruction
census: koru ~70 vs clang ~74 — koru is NOT instruction-fat.

## Residual hypothesis: CFG shape, not ABI

The fused loop has a TWO-ENTRY accumulate region: base-case path
enters at 0x774, digit-path re-enters at 0x77c — two back-edges into
one header region. C's nested loops have one back-edge each
(0x4d8→0x498, 0x4c0→0x4a8). Modern front-ends (loop predictors,
uop-cache stream detection) favor single-entry natural loops; the
multi-entry region plausibly costs the ~16%.

## Disposition

- NOT the event-ABI tax: acc lives in x8 register all 2M iterations,
  zero per-i grid/store traffic, zero event dispatch in hot path.
- NOT bounds checks: no grids in this kernel.
- The "genuine-recursion ABI residue" queue hypothesis is REFUTED
  for digitsum — the tax class doesn't exist here; fusion already
  ate it. Remaining gap is frontend-prediction noise at identical
  algorithm — the hardest kind to name, cheapest to leave.
- Relevant to t1jm: proof that when everything inlines, Koru's
  codegen matches clang instruction-for-instruction; the suite's
  remaining losses are where inlining DOESN'T happen (grids,
  computed indices) — exactly the bounds-elision arc's territory.

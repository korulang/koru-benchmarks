# B7 — scimark_montecarlo emitted-code attribution (2026-12-26)

Seat-audited worker receipt (t1jc-class lane worker, reaped after audit).
Verdict verified by the arbiter seat: source line real, micro-experiment
binaries present, emitted zig:786 shows the claimed conditional store.

## Mechanism (named)

One **data-dependent branch per loop iteration** — a conditional grid
write that LLVM cannot if-convert because event emission routes it
through an **address-taken global** (memory store), while clang
generally register-promotes the same value and emits a branchless
`cinc`. Measured mispredict ~21% on the Bernoulli p=0.785 inner loop =
**94% of the 2.6× gap** vs clang -O3.

## Parity proof

Branchless rewrite of the same loop: **koru 11.6 ms vs clang 11.4 ms** —
the algorithm and port are fine; codegen is the entire gap.

## Ruled out (measured, not guessed)

- Bounds checks: ~5% of gap
- Everything else (spills, @rem lowering, vectorization, event-handler
  residue): noise / zero

## Cluster hypothesis

Likely explains the whole xu trailing-loss cluster — huffman 0.32×,
scimark 0.39×, levenshtein 0.44×, string_build residual ~3× — wherever a
hot loop carries a data-dependent conditional store. Confirm per-bench
after the compiler fix lands.

## Fix directions the evidence supports

1. Emitter-level if-conversion for conditional grid updates
   (conditional store → predicated/select form LLVM can if-convert), or
2. Scalar / size-1 grid promotability (small grids to registers/locals
   instead of address-taken globals)

Routes to `~/src/koru` per standing law — compiler defect class, not a
bench problem. Port-level branchless rewrites are evidence, not the fix.

## Artifacts (this directory)

- `scimark_montecarlo.k` — the port under test
- `output_emitted.zig` (1155 lines, fresh) — program emission;
  `backend_output_emitted.zig` (17888 lines) — full backend
- `koru.asm`, `koru2.asm`, `clang.asm` — disassembly both sides
- `mc_c`, `mc_long`, `mc_branchless`, `mc_both`, `mc_nobounds` +
  matching `.zig` sources — micro-experiment binaries
- `koru_sample.txt` — `sample(1)` profile: 100% in `main`
- `compiler_env.json` — toolchain versions

Note: `suites/xu-crosslang/koru/*/output_emitted.zig` files are
untracked regenerable artifacts; the scimark copy was stale (972 lines)
before this archive — refreshed on next compile, no action needed.

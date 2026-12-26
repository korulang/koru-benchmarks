# B13 — levenshtein_dp grid-access ABI attribution (2026-12-26)

Driver-run asm diff, fixed compiler a89cdd3f8. levenshtein is the
B12 honest-hold benchmark: already counted-for, handlers inlined,
folding gained 0%. This prices what remains.

## Inner-loop instruction census (per DP cell)

| | koru | clang -O3 |
|---|---:|---:|
| instructions/cell | **24** | **13** |
| bounds-check branches | **3** (cmp+b.eq → panic) | **0** |
| load pairing | scalar ldr ×4 | ldp ×1 + ldr |
| row-invariant recompute | parity eor+cmp per cell | hoisted (tst/csel per row) |

koru.asm inner loop 0x1000009b8–0xa18; c.asm 0x1000006a8–0x6d8.
Measured bench ratio 37.8/16.6 = 2.28×; instruction ratio 24/13 =
1.85× — residual ~0.4× is outer-loop/row overhead + fetch slots.

## Decomposition

1. **Bounds checks ≈ 25% of the inner loop** (6 of 24 instrs).
   Three check sites guard ~5 accesses (DP reads ×3, BB, ST, DP
   write — LLVM merged some). All indices ARE statically provable
   here: j ∈ [1,lb] from counted-for, lb ∈ [120,247] via LCG mask,
   grids comptime-sized 512 — the relational-range wall t1jg hit,
   but this instance is tractable.
2. **Per-cell row-invariant work**: `i%2 → par → cur/prev` recomputes
   per cell though constant per row (LLVM kept the eor inside the
   loop; C hoists to a per-row tst/csel). Port could hoist manually
   — small win available port-side.
3. **Load pairing / addressing**: C's ldp + lsl#3 indexed loads vs
   koru's scalar ldrs — secondary, follows from check removal
   freeing scheduling slots.

## Prize sizing

If bounds checks elide cleanly: ~18 instrs/cell → ~1.38× of C,
closing roughly half the remaining 2.28× gap to ~1.4×. Combined
with row-invariant hoisting (port-side, free) the row could reach
parity band. Generalizes to EVERY grid workload — csv/toml/sobel/
array_ops all pay the same per-access tax.

## Arc recommendation

Grid-access bounds-check elision via range propagation
(counted-for bounds × comptime grid size × arithmetic bounds) —
the B7-ifconvert pattern applied to memory safety. Honest scope:
indices must be provable; data-dependent indices (huffman's
remaining residue, avl insert-side) still refuse — same discipline
as 6f629c3de.

# B10 — avl_tree attribution, round 1 (2026-12-26)

Driver-run. Fresh measure on clean-worktree koruc @ `a89cdd3f8`
(both landed arcs): **0.46×** — koru 96.7 / clang 44.6 / rust 72.0 ms
(loaded box, exploratory tier; board said 0.51×). 80K inserts +
300K searches over a SoA AVL (6 i64 grids + ST state grid, faithful
port of the C's structure).

## Verdict: NOT the computed-index arc — the event-handler ABI on
descent shapes. Three stacked mechanisms, one root.

### Mechanism 1 — recursion emits REAL calls per tree level

The port's `srch` is tor-recursion (`srch→ifs1→ifs2→ifs3→srch`).
LLVM inlined every helper (only 5 `*_event.__koru_handler_impl`
symbols survive: ins, srch, ifi2, rotr, rotl) — but `srch`'s self-call
could NOT inline (true recursion) and could NOT tail-call-optimize.

Why no TCO — this is the finding: the event ABI returns values through
**address-taken globals**, not registers. `ifs3`'s "tail" step stores
`ST[9]=child`, calls `srch`, then the caller reloads `ST[10]` as the
result. The call is never in tail position semantically — there is a
load-after-call — so `bl` + prologue/epilogue + spills happen **per
tree level**. 300K searches × ~17 levels ≈ **5.1M real calls**.

C's `search` is an iterative `while` — zero calls. (clang's `insert`
is recursive too, so insert-side recursion is matched; the search
side is where the call tax concentrates — 300K×17 vs 80K×17.)

### Mechanism 2 — state round-trips through globals every level

`srch_event` disasm (koru.asm 0xbb0–0xc3c), per level:

```
adrp+ldr   ST[9] (cur)      ← address-taken global, not a register
lsr+cmp+b.hs                ← bounds check on cur (→ simple_panic)
adrp+add+ldr KEYS[cur]      ← computed index, checked
cmp+branch                  ← key vs ki
adrp+add+ldr LEFT/RIGHT[cur]← second checked computed load
str        ST[9]=child      ← global store
bl         srch_event       ← REAL CALL
ldr        ST[10]           ← result via global, not x0
ret
```

≈20 instructions + call/ret + 2 global memory round-trips per level,
vs C's ~6 instructions all in registers. The `ST` grid (size-16) cells
`ST[9]`/`ST[10]` are effectively scalar locals trapped in memory —
the same "scalar cells not promotable" family as B7's fix-commission
second half (size-1 grids), here needing multi-entry promotion.

### Mechanism 3 — bounds checks on genuinely data-dependent indices

`cur` comes from `LEFT[cur]`/`RIGHT[cur]` — runtime data. The bounds
proof correctly refuses (same verdict t1jg reached for huffman/
levenshtein). Each checked access emits `lsr/cmp/b.hs` → panic path.
Per level: ~3 checked grid loads + 2 ST accesses.

### Why this explains the cluster residue

scimark's fix removed the *conditional store*; what remains cluster-
wide is the **per-element/per-level event protocol**: params through
structs, results through globals, recursion-as-calls. huffman and
levenshtein residuals (0.33×/0.44×, t1jg honestly refused) are
consistent with this same ABI tax on their hot shapes — not with
bounds proofs alone.

## Fix directions (for the re-scope call, not commissioned)

- **Compiler, ABI tier**: promote small-grid scalar cells (ST[9]/
  ST[10] class) to SSA values across inlined event bodies; enable
  tail-call elimination when the "return" is a global store the
  caller immediately reloads (store-forwarding TCO). This is the
  B7 fix-commission's deferred second half, now with a second
  independent workload demanding it.
- **Port level**: `srch` could be rewritten counted-for with a
  not-found flag (Koru `for` exists; early-exit via flag-check per
  iter — wasteful but measurable); `ins` cannot — true recursion
  needs the call. A port experiment quantifies how much of the 0.46×
  is search-call-tax vs insert.
- **Do NOT chase**: bounds-check removal on data-dependent indices —
  correctly refused, would need relational proofs at checker tier.

## ⚠️ CORRECTION 2026-12-26 (t1jj portquant receipt, commit bc7d0db)

This attribution overstated the compiler share. The port-quant
experiment rewrote the descent iteratively and recovered **85% of
the gap port-side** (63.8→39.0ms, 0.54→0.89). The tor-recursion was
a port-shape CHOICE, not compiler-mandatory — counted-for/iteration
was expressible all along. True ABI residue ≈ 4.3ms + insert-side
recursion (which cannot be iterativized without an explicit stack).
Mechanisms 1–3 above are real but mostly *avoidable*; the
compiler-mandatory remainder is the global-store return protocol +
scalar-cell trapping on genuinely recursive shapes.

## Artifacts

`a.out` (koru binary), `koru.asm` (974 lines — 5 handler impls +
runtime), `avl_c`+`c.asm` (clang -O3, insert recursive/matched,
search inlined loop), `output_emitted.zig` (91KB), `avl_tree.k`.
Timings: loaded-box exploratory; ratio is the signal.

# B25 — algorithm_search attribution (2026-12-26, driver-run)

Board: 188.0 vs clang 154.0 = 0.82 (~34ms — biggest absolute gap).

## Shape

fill(i) recursive tor (131K calls) + qloop 4M iterations, each:
LCG -> lb(lo,hi,v) binary search ~17 levels -> accumulate.
lb/iflb1 = mutual recursion through tori with idv dead-result hops.

## What the compiler already does (verified in emitted Zig)

- lb<->iflb1 FUSED into `__koru_self_loop` switch + union
  `__koru_mutual_frame` struct (param-promo machinery working)
- idv(mid)/idv(A[mid]) hops eliminated into blk expressions
- qloop self-fused into while(true) loop

## Residual mechanism (named)

Per binary-search level (~17 x 4M = 68M levels):
1. `__koru_at(@intCast(mid))` bounds check on A[mid] — mid=(lo+hi)/2
   with lo,hi flowing through the MUTUAL FRAME fields. Range analysis
   can't prove mid<131072 through frame-field dataflow (fields are
   union-written per iteration -> saturate) -> check stays. C has
   none (raw array).
2. Switch-dispatch + frame load/store per level vs C's ~8-instr
   branchless-ish level (cmov lo/hi update).

## Prize sizing

If frame-range proofs landed: ~1 cmp+branch saved per level ≈ maybe
15-25% of the gap. Rest is dispatch/frame overhead — same family as
the dispatch-bound class (utf8/http_router). NOT a port problem —
port is already oracle-faithful and uses the right shapes.

## Disposition

Range-analysis extension candidate (frame-field dataflow) OR accept
as dispatch-class residue. Cheapest test: hand-prove by rewriting
lb iteratively (port-side) — if port collapses to C shape and hits
parity, confirms compiler-side; if still 0.8, deeper mechanism.

## scimark_sor 0.82 — same family, quick read

Port uses size-1 grids as mutable cells (J0/J1/JS/KD/II/JJ) — every
PRNG step and stencil op pays cell RMW. SOR kernel = 5-point stencil
over grid + boundary clamps. Cell-state traffic per element =
dispatch/cell class; range-through-state arc helps index proofs
(J0/JJ-derived M[] indices) but not the RMW itself.

## http_router_parse 0.81 — dispatch class confirmed

188 pub tori + router tables (neh/npar/nwild grids) + reqbuf
400000x i64. Parser = per-token tor dispatch; cell/grid table
lookups with computed indices. Dispatch/cell-traffic family.

## arith-select regression found by filtered board (2026-12-26)

476c43a6f if-conversion emits comptime_int-literal selects
(if (c) 1 else 0) that Zig rejects — toml_config_parse +
csv_aggregate FAIL TO BUILD (backend stage). Collatz escaped
(typed arms). Hotfix needed before range-through-state arc.
Filtered board otherwise clean: all prior rows hold.

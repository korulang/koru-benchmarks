# B19 — osprey collatz attribution (2026-12-26, driver-run)

Fresh: koru 15.5 / c 12.7 = **0.81 real loss**. Recursion fully
deforestationd — same story as digitsum, hot loop is ~10 instrs.

## Mechanism: branchy 3n+1 select vs branchless csinc

Per collatz step (~17M steps total):

| | koru | clang |
|---|---|---|
| next-n select | `tbnz w0,#0` data-dependent BRANCH, two paths | `tst; csinc` — branchless select |
| instrs/step | ~8 | ~7 |
| mispredicts | ~25% of steps (odd ~50% x coin-flip) | zero |

Collatz parity is pseudo-random → the tbnz mispredicts constantly,
each miss flushes the pipeline (~15-20cy). C's `n%2==0 ? n/2 : 3n+1`
compiled to csinc because it's a pure value select; koru's emitted
shape keeps it as control flow (likely through the event-phi join).

## Disposition

FOURTH named mechanism — **arithmetic-select if-conversion gap**:
conditional VALUE selection (not store, not bounds check) staying
branched where LLVM would cmov/csel it given a different emitted
shape. Sibling of scimark's B7 (conditional store) but at the value
domain — same compiler-arc family, different proof obligation
(trivially safe: both arms already computed).

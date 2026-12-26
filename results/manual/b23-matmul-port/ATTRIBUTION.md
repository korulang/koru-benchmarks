# B23 — matmul attribution + port fix (2026-12-26, driver-run)

Board loss: 22.4 vs clang 6.8 = 0.30 (benchable:true, real).

## Mechanism: expressiveness-forced flattening

Port flattened i-k-j into ONE `for(0..15625000)` loop because nested
`for` steps couldn't see outer `each` bindings (KORU100). Per element:
4 div/mod ops (tt/62500, %62500, /250, %250) to reconstruct i,k,j +
3 bounds-checked grid accesses (xc RMW, xa, xb) with computed
indices. ~30+ instrs/FMA vs C's ~4.

## Fix: capture-stash scales to 3 fields

`capture {ci,ck,cj}` + 3 nested `for`/`each`/`captured` — the same
workaround the fill loop already used at 2 levels. KORU100 never
actually blocked 3 levels; nobody tried.

## Result

- Oracle exact: 4092083497262
- koru 22.4 -> **7.1ms** vs clang 7.0ms = **~1.0 PARITY** (was 0.30)
- Commit ea67f9f. Bounds-elision likely also helped (provable
  i,k,j indices in counted-fors).

## Lesson for the ledger

"KORU100 forces flattening" was a port-time assumption, not a
measured wall — the capture-stash idiom scales. Other flattened
ports may hide the same debt (worth grepping for divTrunc/rem
decomposition loops in the suite).

# B21 — xu dispatch-cluster attribution (2026-12-26, full-board discovery)

Fresh full-board on `7b01eabf8` surfaced the suite's REAL worst losses —
never in the Dec-6 behind set, invisible until the whole board re-ran:

| bench | koru | clang | rust | vsC |
|---|---:|---:|---:|---:|
| math_bits | 95.6 | 8.1 | 8.3 | **0.08** |
| method_sum | 29.1 | 2.7 | 3.0 | **0.09** |
| fn_val_sum | 32.1 | 3.0 | 3.2 | **0.09** |
| match_sum | 83.5 | 13.5 | 6.1 | **0.16** |
| matmul | 22.4 | 6.8 | 7.1 | 0.30 |
| iface_sum | 31.7 | 15.4 | 15.8 | 0.49 |

## Shared shape (the four *_sum + match_sum + iface_sum)

Identical skeleton: `std/store` cells `{s,i}` + 3 trivial tori
(`ret0`, `idv`, dispatcher) + `for(0..8000000)` — **8M iterations**,
each paying: 2 event dispatches (idv + ret0 calls) + 2 store-cell
read-modify-write round-trips + @rem arithmetic. C does the same in
~5 register ops.

Per-iter cost model: ~40 instrs event+store protocol vs ~5 C = the
~10x gap. **This is the param-promotion/call-boundary prize made
visible** — the parked large-ticket item now has its proving benches.

## math_bits (different sub-mechanism)

19 tori + lookup tables (65536-entry xtab, pow2/rev8 tables):
computed table indices → bounds checks correctly REFUSED by
7b01eabf8 (data-dependent), plus store-cell traffic. Same family,
different slice — likely needs the relational-proof tier or
lookup-table specialization.

## Disposition

B21 = the param-promotion arc's acceptance suite. When t1jt-family
param-promotion lands, THESE rows are the delta to watch — potential
0.08→0.5+ movement, bigger than anything bounds-elision moved.
matmul 0.30 and raytrace 0.71 likely grid-aliasing/vectorization
residue — separate attribution if param-promotion doesn't move them.

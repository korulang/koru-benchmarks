# B10 — hex_codec attribution + fix (2026-12-26)

Driver-run, same method as B8. Fresh sweep measure 0.58× (23.8 vs
best-peer rust 13.9, loaded box). Port: 568-byte payload hex
encode+decode ×25K iters.

## Verdict: port-spec asymmetry #3 — i64 grids for byte data. No compiler gap.

Koru's i64-cell grids made LLVM vectorize at **2×i64 lanes** (encode:
~15 NEON instrs / 2 elems; decode: ~40 / 8 elems) while clang -O3
vectorized the C at **16×u8 lanes** (ld2.16b/st2.16b, bsl selects for
hexval). Same algorithm, 8× narrower vectors.

## The fix (applied to suite)

`std/grid:new(...) { v: 0[i64] }` → `0[u8]` on all four data grids
(baseg/pay/enc/dec) + `@as(u8,@intCast(...))` on computed stores.
st.tot stays i64 (legit wide accumulator).

## Numbers (same-session hyperfine, this box)

| binary | wall ms |
|---|---:|
| koru i64 (pre-fix) | 16.0 |
| **koru u8 (fixed)** | **9.4** |
| clang -O3 reference | 10.6 |

bench_xu.sh official row post-fix: **koru 9.4 / clang 10.7 / rust 10.5
= 1.12× vs best peer — WIN, row closed.** Oracle 42600164 exact.

## Pattern note (now 3-for-3)

B6 (string_build 8MB→1MB protocol), B9 (dead per-element @rem),
B10-hex (i64 cells → u8): every xu "compiler gap" so far has been a
port-spec asymmetry. Compiler-side residuals remain only where
attribution proves them (avl_tree ABI tax is the one real one).
Audit rule going forward: check grid element width + per-element
semantics BEFORE asm diffing — both prior wins were visible in the
.k source.

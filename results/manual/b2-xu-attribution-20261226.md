# B2 — xu string/codec cluster attribution (2026-12-26, exploratory tier)

Receipt key: run `manual/b2-xu-recheck-20261226T031804Z`, suite
xu-crosslang, columns koru/clang/rust, comparator clang -O3, oracle
expected.txt per case, machine M2 Pro loadavg ~6, koru_commit 8fa5ce685
(rebuilt today — includes the 5 transition-audit commits).

## Fresh measurement vs Dec-6 board

| bench | board ratio | fresh clang/koru | verdict |
|---|---|---|---|
| md5_chain | 0.38× | 12.2/13.7 = **0.89** | CLOSED — board was stale (old koruc / noise); now parity band |
| huffman_coding | 0.35× | 13.9/43.0 = **0.32** | real loss, unchanged |
| scimark_montecarlo | 0.38× | 11.4/29.4 = **0.39** | real loss, unchanged |
| string_build | 0.31× | 1.7/6.2 = **0.27** | real loss, worst of cluster |
| levenshtein_dp | 0.44× | 16.4/37.5 = **0.44** | real loss, unchanged |

Note: rust column is *slower* than koru on scimark (46.7 vs 29.4) and
levenshtein (38.3 vs 37.5) — the gap is specifically vs clang -O3.

## Attribution — NOT one shared cause; one shared class + one fidelity gap

**string_build (0.27×) — port-fidelity gap, different class.** The C
reference builds a 1 MB `char` buffer via `memcpy("0123456789")` ×100k
with realloc growth, then byte-sums it. The Koru port fills a **1M-element
i64 grid** (`s[i] = '0'+i%10`, 8 MB of cell traffic) through 1M recursive
tor steps, then grid-sums mod 1e9+7. Same answer, ~8× the memory protocol.
This is not a codegen loss — the port does different-shaped work. Fix
needs a real bytes/buffer port (`koru_std/bits.*` looks like the
primitive); expressiveness question first.

**huffman / scimark_montecarlo / levenshtein_dp (0.32–0.44×) — shared
class: inner-loop shape.** All three ports drive their hot loops as
self-recursive chains of tiny tors (`idv`/`idvi`/`idf` identity tors,
`if*` conditional tors, state in grid/store cells, `@rem` arithmetic) —
every element pays event dispatch + cell access + modulo. The counted
shape exists and is proven: huffman's own port uses `for(0..N) ! each`
for its hot loops (huffman_coding.k:152,232,244,251) per its shape notes,
and prior audits measured store-write events ~free post-zig-inline —
the residual is generic loop/codegen overhead + @rem, i.e. tor-call
overhead per element.

## Consequence

- md5_chain closes; the other four stay open but re-classed.
- Fix is NOT five blind optimizations and NOT primarily a compiler
  defect: three are re-port jobs (inner loops → counted-for shape,
  bounded, Lane K); string_build is a bytes-port job (Lane K, needs a
  koru_std/bits.* expressiveness check first); huffman's audit already
  says its remaining 3× is the same generic-overhead class.

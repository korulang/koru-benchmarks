# B10 — array_ops attribution + fix (2026-12-26)

Driver-run. Worst remaining xu loss at 0.54× (11.1/6.0/7.9).
25-line port: fill a[2M]=i then checksum s+=a[i]%8.

## Verdict: two stacked port-spec defects, zero compiler residue.

1. **tor-recursion per element** — `fill`/`csum` self-recurse 2M×
   each = ~4M event-handler calls vs C's two `while` loops. Same
   shape-choice disease as avl (t1jj portquant).
2. **dead `@rem(…,1000000007)` per element** — the B8 string_build
   mechanism verbatim: port added a modulus the C reference never
   had; sum ≤ 14M < modulus, provably dead, but pays a magic-divide
   chain per element. Inner `@rem(a[i],8)` → `& 7` matches C.

## Fix applied to suite

counted-for `for(0..2000000) ! each` both loops + `& 7` + outer rem
dropped. Oracle 7000000 exact.

## Numbers (same-session hyperfine)

| binary | ms |
|---|---:|
| koru original (recursive+rem) | 10.4 |
| **koru fixed (for+&7)** | **3.7** |
| clang -O3 | 4.2 |

bench_xu official: **koru 3.7 / clang 4.1 / rust 6.3 = 1.11× vs clang,
1.70× vs rust — WIN, row closed.** Koru is now the fastest column.

## Pattern count

Port-spec fixes closed: string_build (dead rem), hex_codec (u8
grids), array_ops (loop shape + dead rem), csv (u8, partial). The
compiler-side residue is confined to genuinely-recursive shapes
(avl insert-side, huffman/lev inner loops pending port-quant) —
precisely the t1jh ABI arc's honest pricing.

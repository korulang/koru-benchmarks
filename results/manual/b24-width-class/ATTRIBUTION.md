# B24 — grid-element-width class sweep (2026-12-26, driver-run)

Pattern confirmed twice now: byte/bool data in i64 grid cells = 8x
memory footprint + worse vectorization. Same family as hex_codec/csv.

## Closed this session

- **sieve_primes 0.85 -> 1.63x WIN** (ecb3fe7): is_prime i64->u8.
  Count loop LLVM-vectorized 2-wide; strike loop 4x unrolled.
  7.8->4.1ms vs clang 6.7. asm showed NEON orr.16b/ldp q*/dup.2d.
- **matmul 0.30 -> ~1.0 parity** (ea67f9f): flatten->nested-for,
  capture-stash ci/ck/cj (separate mechanism, same session).

## Same-class candidates (unverified)

- **utf8_text_norm 0.84**: SRC[65600]+OUT[200000] i64 grids hold
  UTF-8 BYTES — u8-able; ST[16] state grid needs i64/i32. Medium
  rewrite (byte stores/loads need @as(u8) casts throughout).
- Check other byte-oriented ports for i64 grids: json_tokenizer,
  base64_codec (already winning), awfy_json_parser.

## raytrace_sphere 0.71 — NOT width class

SoA f64 grids already (CX..SB[16], RT[24]); inner sphere-test loop
asm shows dense NEON f64 (fmul.2d/faddp/fsqrt/fdiv) — vectorized.
Gap is distributed: per-pixel setup + 3-bounce structure + shadow-ray
second pass. Needs perf-level attribution = worker item.

## utf8_text_norm — width NULL confirmed at asm level (2026-12-26)

Seat worker: u8 port honest null (RSS -36%, wall unmoved, byte ops
5->29, no vectorization). My asm check on param-promo compiler
confirms the mechanism: per-character loop does ST-grid store-cell
RMW (`str x23,[x12,#0xca8]` every iter) + OUT grid store + SRC reads
+ `lsr/cmp/b.hs` guard — store-cell/dispatch protocol per byte, NOT
width. Joins http_router_parse/toml residue family: the dispatch-
bound class is now the largest unattributed mechanism group
(utf8 0.84, http_router 0.81, algorithm_search 0.82?, csv kept-tori).

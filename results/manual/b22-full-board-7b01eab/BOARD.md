# B22 — full xu board on bounds-elision compiler 7b01eabf8 (2026-12-26)

Machine: Apple M2 Pro, quiet-ish (loadavg ~3-5). koruc = clean
worktree /tmp/koru-7b01eab @ 7b01eabf8. ~120 rows measured;
regexp_search_cap + x25519_dh killed as B20 fixpoint hangs.

## Headline deltas vs pre-arc expectations

- **levenshtein_dp 19.4/16.4 = 0.84** — arc's proving bench holds
- **huffman 31.4/13.8 = 0.44** — honest null (negative pin)
- **toml 22.7/15.8 = 0.70** — store-cell residue (cell-range arc
  separately measured 20.4 on a63acfab4 = 0.75)
- **scimark_montecarlo 13.1/12.0 = 0.92** — B7 fix holds
- **string_build 1.8/1.8 = parity**, array_ops 3.6/4.1 = 1.15 WIN,
  hex_codec 9.4/10.8 = 1.15 WIN, avl 39.1/35.0 = 0.89, csv 23.1/18.5 = 0.80

## The REAL loss table (fresh board — supersedes Dec-6 behind set)

| bench | koru | clang | ratio | class |
|---|---:|---:|---:|---|
| math_bits | 95.6 | 8.1 | 0.08 | lookup-table + cells (B21) |
| method_sum | 29.1 | 2.7 | 0.09 | dispatch cluster (B21) |
| fn_val_sum | 32.1 | 3.0 | 0.09 | dispatch cluster (B21) |
| match_sum | 83.5 | 13.5 | 0.16 | dispatch cluster (B21) |
| matmul | 22.4 | 6.8 | 0.30 | grid-alias/vectorize? |
| huffman_coding | 31.4 | 13.8 | 0.44 | data-dep indices |
| iface_sum | 31.7 | 15.4 | 0.49 | dispatch cluster (B21) |
| raytrace_sphere | 10.1 | 7.2 | 0.71 | f64 grid math? |
| toml_config_parse | 22.7 | 15.8 | 0.70 | store-cell residue |
| scimark_sor | 14.6 | 11.9 | 0.82 | SOR grid stencils |
| algorithm_search | 188.0 | 154.0 | 0.82 | graph search |
| utf8_text_norm | 30.7 | 25.8 | 0.84 | byte tables |
| sieve_primes | 8.7 | 7.4 | 0.85 | sieve grid |
| mutual_recursion | 16.9 | 14.3 | 0.85 | mutual tori |
| http_router_parse | 36.5 | 29.5 | 0.81 | parser dispatch |

## Wins (>1.25x vs clang, measured)

ackermann 5.6x, aes* (encrypt ~1.5x, key_setup ~8x), base64 2.4x,
brainfuck 2.1x, coins 49x, expr_tree 2.5x, hanoi 44x, hmac_pbkdf2 1.6x,
lz4 3.0x, map_ops 4.9x, merge_sort 1.9x, osprey_* ports 17-173x
(different workload shape — algorithmic, not codegen), pascal 23x,
powmod 5.2x, protobuf_varint 4.0x, sort_lcg 3.7x, string_count 3.6x,
string_repeat 3.8x, strings_io 30x, word_frequency 2.9x.

## Defects

- regexp_search_cap.k, x25519_dh.k — B20 fixpoint hang (killed at
  12min/8min backend CPU; pre-arc compiles in ~2min)
- lzw_codec — WRONG (oracle fail) on new compiler — CHECK: possible
  arc regression, was it WRONG pre-arc?

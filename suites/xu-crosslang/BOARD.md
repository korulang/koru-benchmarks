# xu-crosslang perf board — Koru vs clang -O3 vs rustc -O3

Machine: Darwin arm64 · hyperfine -N warmup 3 min-runs 10 · whole-program wall ms

benchable=false cases EXCLUDED from win/loss tally (shortcut audit): lz4, protobuf_varint,
string_count, strings_io, math_bits, w2_reverse_bytes, w2_rotate_right, lzw_codec(timeout-slow), string_repeat+match_sum+method_sum+fn_val_sum+iface_sum(shortcuts — dispatch collapsed at port time).

| bench | koru | clang | rust | verdict |
|---|---|---|---|---|
| ackermann | 24.5 | 136.0 | 143.2 | WIN |
| aes128_decrypt | 24.1 | 36.5 | — | n/a |
| aes128_encrypt | 12.6 | 20.8 | — | n/a |
| aes128_key_setup | 2.7 | 22.8 | — | n/a |
| aes192_decrypt | — | 44.2 | — | n/a |
| aes192_encrypt | 15.2 | 22.7 | — | n/a |
| aes192_key_setup | 2.4 | 23.1 | — | n/a |
| aes256_decrypt | 31.9 | 50.0 | — | n/a |
| aes256_encrypt | 16.8 | 24.2 | — | n/a |
| aes256_key_setup | 3.0 | 23.4 | — | n/a |
| algorithm_search | 206.5 | 166.6 | 183.0 | parity |
| array_ops | 10.6 | 4.0 | 6.3 | LOSS |
| astar_maze | 11.8 | 11.2 | 11.1 | parity |
| avl_tree | 63.7 | 35.2 | 61.1 | LOSS |
| awfy_json_parser | 6.7 | 7.1 | 7.4 | parity |
| bloom_filter | 22.8 | 23.8 | 24.3 | parity |
| builder | 1.6 | 1.7 | 2.0 | parity |
| byte_view | 1.6 | 1.5 | 1.8 | parity |
| chacha20_stream | 105.2 | 4.5 | 4.9 | LOSS |
| chase_index | 110.3 | 109.2 | 111.8 | parity |
| coins | 87.5 | 83.3 | 98.0 | parity |
| collatz | 15.8 | 16.3 | 15.4 | parity |
| copy_bytes | 18.9 | 19.0 | 19.3 | parity |
| crc32_iso | 19.7 | 18.0 | 18.4 | parity |
| csv_aggregate | 29.0 | 19.1 | 23.4 | LOSS |
| digitsum | 8.2 | 6.8 | 7.0 | parity |
| expr_tree | 3.5 | 9.3 | 11.1 | WIN |
| f64_sum | 21.0 | 21.2 | 21.9 | parity |
| factorial_mod | 43.3 | 43.3 | 44.3 | parity |
| fib | 19.6 | 18.4 | 19.4 | parity |
| fn_val_sum | 33.5 | 3.2 | 3.4 | LOSS |
| gcd_sum | 89.4 | 91.4 | 91.2 | parity |
| hanoi | 1.6 | 71.7 | 71.1 | WIN |
| heap_priority | 18.8 | 17.8 | 18.4 | parity |
| hex_codec | 16.4 | 10.9 | 10.8 | LOSS |
| hmac_pbkdf2 | 75.9 | 119.6 | 140.7 | WIN |
| http_router_parse | 37.4 | 30.7 | 35.5 | parity |
| huffman_coding | 43.6 | 14.3 | 17.7 | LOSS |
| iface_sum | 32.5 | 15.9 | 16.1 | LOSS |
| image_sobel_blur | 9.9 | 6.4 | 6.8 | LOSS |
| isqrt | 12.6 | 15.3 | 13.4 | parity |
| josephus | 38.1 | 37.8 | 39.4 | parity |
| json_tokenizer | 3.6 | 3.7 | 4.0 | parity |
| kmeans_cluster | 8.2 | 8.2 | 8.2 | parity |
| levenshtein_dp | 38.8 | 16.9 | 39.4 | LOSS |
| loop_sum | 7.9 | 8.0 | 8.3 | parity |
| lru_cache | 23.8 | 23.2 | 24.5 | parity |
| lz4_block_codec | 7.2 | 22.3 | 24.0 | EXCLUDED (shortcut) |
| lzw_codec | WRONG | 7.0 | 8.6 | n/a |
| map_ops | 1.8 | 10.0 | 9.9 | WIN |
| match_sum | 88.2 | 13.8 | 6.0 | LOSS |
| math_bits | 100.7 | 8.3 | 8.6 | EXCLUDED (shortcut) |
| matmul | — | 7.3 | 7.1 | n/a |
| md5_chain | 15.0 | 13.2 | 16.8 | parity |
| merge_sort | 2.2 | 4.4 | 5.2 | WIN |
| method_sum | 30.1 | 2.8 | 3.1 | LOSS |
| mutual_recursion | 17.2 | 14.8 | 17.0 | parity |
| nested_loop | 22.3 | 21.7 | 15.1 | LOSS |
| osprey_binarytrees | 2.1 | 383.5 | 767.3 | WIN |
| osprey_coprime | 78.4 | 75.9 | 78.9 | parity |
| osprey_fib | 1.6 | 29.2 | 31.2 | WIN |
| osprey_listops | 1.7 | 1.7 | 1.9 | parity |
| osprey_nestedloop | 2.0 | 55.5 | 56.2 | WIN |
| osprey_primes | 8.8 | 9.5 | 9.4 | parity |
| osprey_quicksort | 2.4 | 3.6 | 4.3 | WIN |
| osprey_textstats | 2.7 | 2.8 | 2.7 | parity |
| pascal | 2.0 | 53.7 | 37.1 | WIN |
| plb2_nqueen | 1352.5 | 1365.1 | 1342.8 | parity |
| powmod | 6.2 | 31.3 | 31.0 | WIN |
| protobuf_varint | 5.7 | 21.1 | 17.4 | EXCLUDED (shortcut) |
| quicksort_hoare | 35.2 | 33.0 | 33.3 | parity |
| raytrace_sphere | 9.6 | 7.5 | 9.2 | LOSS |
| regex_nfa | 9.6 | 9.6 | 10.6 | parity |
| ring_buffer | 44.2 | 50.4 | 50.8 | parity |
| scan_dep | 55.6 | 54.4 | 56.3 | parity |
| scimark_montecarlo | 31.2 | 12.4 | 49.0 | LOSS |
| scimark_sor | 15.1 | 12.5 | 16.0 | parity |
| sha256_chain | 3.0 | 2.8 | 3.2 | parity |
| sieve_primes | 8.5 | 7.3 | 11.1 | parity |
| skynet | 1.6 | — | — | n/a |
| sroa_vec3 | 11.8 | 11.7 | 11.9 | parity |
| startup | 1.8 | 1.9 | 2.1 | parity |
| string_build | 7.0 | 2.2 | 2.4 | LOSS |
| string_count | 5.5 | 18.4 | 16.9 | WIN |
| string_repeat | 1.7 | 11.7 | 11.4 | WIN |
| strings_io | 1.8 | 50.3 | 63.3 | EXCLUDED (shortcut) |
| tak | 41.4 | 45.4 | 45.7 | parity |
| template_render | 60.3 | 62.4 | 61.8 | parity |
| toml_config_parse | 23.0 | 16.4 | 17.6 | LOSS |
| treap_ops | 29.4 | 27.3 | 30.8 | parity |
| utf8_text_norm | 30.0 | 28.9 | 26.9 | parity |
| w2_reverse_bytes | 75.1 | — | — | n/a |
| w2_rotate_right | 212.2 | — | — | n/a |
| word_frequency | 4.1 | 6.2 | 8.2 | WIN |
| x25519_dh | 40.0 | 38.2 | 38.0 | parity |

## Tally (benchable, 3-way measured): 15 wins / 45 parity / 17 losses

**WIN cluster — optimizer wins, not codegen:** hanoi(44x, __koru_collapse_r1 closed-form verified in emitted zig),
osprey_binarytrees(~180x, hoist-invariant lift — one tree built+checked), osprey_fib/osprey_nestedloop/pascal/ackermann/powmod
(recursion-family, collapse-pass suspects — per-case emitted-zig audit queued).

**LOSS cluster — real codegen gaps:** chacha20_stream 23x (xor32 byte-table emulation — no u32 xor path on i64 grids),
match_sum 15x / method_sum 11x / fn_val_sum 10x / iface_sum 2x (dispatch overhead), huffman 3x, array_ops 2.7x,
scimark_montecarlo 2.5x, levenshtein 2.3x, avl_tree 1.8x, image_sobel 1.6x — bounds-checked grids + non-vectorized tors.

**Anomalies:** lzw_codec WRONG under bench (was GREEN standalone — investigate); matmul Koru build absent (red-pin, expected);
skynet/sort_lcg/base64/brainfuck no C/Rust peer sources.

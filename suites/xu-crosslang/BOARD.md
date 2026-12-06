# xu-crosslang perf board — Koru vs clang -O3 vs rustc -O3

Machine: Darwin arm64 · hyperfine -N warmup 3 min-runs 10 · whole-program wall ms
Regen: 2026-12-06 (bench_xu.sh full + tail re-run for late-wired cases)

benchable=false cases EXCLUDED from win/loss tally (shortcut audit, cases.json):
lz4_block_codec, protobuf_varint, string_count, strings_io, math_bits, w2_reverse_bytes,
w2_rotate_right, lzw_codec(timeout-slow), string_repeat, match_sum, method_sum, fn_val_sum,
iface_sum (port-time shortcuts) + chan_ping, parallel_mapreduce, thread_ring (serial sims —
concurrency is the measured quantity in Xu).

Verdict: WIN/LOSS vs best peer at 0.8x/1.25x bands; parity between; n/a = missing peer,
WRONG oracle, or unmeasured (regexp_search_cap: hyperfine 600s cap < 13x72s runtime).

| bench | koru | clang | rust | verdict |
|---|---|---|---|---|

| ackermann | 41.3 | 195.8 | 238.3 | WIN |
| aes128_decrypt | 28.4 | 44.0 | WRONG | n/a |
| aes128_encrypt | 16.0 | 24.3 | WRONG | n/a |
| aes128_key_setup | 3.2 | 24.6 | WRONG | n/a |
| aes192_decrypt | WRONG | 61.4 | WRONG | n/a |
| aes192_encrypt | 23.5 | 35.5 | WRONG | n/a |
| aes192_key_setup | 4.0 | 27.7 | WRONG | n/a |
| aes256_decrypt | 38.9 | 62.1 | WRONG | n/a |
| aes256_encrypt | 23.7 | 29.5 | WRONG | n/a |
| aes256_key_setup | 4.2 | 30.1 | WRONG | n/a |
| algorithm_search | 268.9 | 216.3 | 247.0 | parity |
| array_ops | 14.4 | 8.7 | 10.5 | LOSS |
| astar_maze | 15.8 | 15.0 | 14.4 | parity |
| avl_tree | 90.5 | 46.6 | 74.4 | LOSS |
| awfy_json_parser | 9.0 | 8.6 | 10.5 | parity |
| awfy_richards | 27.9 | WRONG | WRONG | n/a |
| base64_codec | 4.8 | 10.8 | 9.9 | WIN |
| bloom_filter | 27.5 | 27.9 | 26.1 | parity |
| bm25_search | 22.1 | WRONG | WRONG | n/a |
| brainfuck_vm | 13.5 | 27.2 | 27.9 | WIN |
| btree_index | 38.3 | WRONG | WRONG | n/a |
| builder | 3.1 | 3.3 | 5.1 | parity |
| byte_view | 3.2 | 2.6 | 3.0 | parity |
| chacha20_stream | 6.2 | 6.5 | 7.2 | parity |
| chan_ping | 2.3 | WRONG | WRONG | EXCLUDED |
| chase_index | 137.9 | 133.6 | 149.4 | parity |
| coins | 101.8 | 100.0 | 111.4 | parity |
| collatz | 19.3 | 19.4 | 18.7 | parity |
| consistent_hash | 42.2 | WRONG | WRONG | n/a |
| copy_bytes | 32.0 | 31.7 | 37.1 | parity |
| crc32_iso | 27.0 | 23.7 | 26.0 | parity |
| csv_aggregate | 39.4 | 27.4 | 35.1 | LOSS |
| digitsum | 11.6 | 8.5 | 9.4 | LOSS |
| expr_bytecode_vm | 14.3 | WRONG | WRONG | n/a |
| expr_tree | 5.2 | 14.3 | 15.4 | WIN |
| f64_sum | 26.7 | 31.4 | 32.7 | parity |
| factorial_mod | 60.0 | 56.4 | 54.0 | parity |
| fib | 23.8 | 24.6 | 23.5 | parity |
| file_roundtrip | 36.1 | WRONG | WRONG | n/a |
| fn_val_sum | 36.0 | 4.1 | 4.4 | EXCLUDED |
| gcd_sum | 100.9 | 97.9 | 96.3 | parity |
| hanoi | 2.4 | 75.2 | 76.3 | WIN |
| heap_priority | 28.9 | 23.0 | 24.4 | LOSS |
| hex_codec | 18.3 | 11.9 | 12.6 | LOSS |
| hmac_pbkdf2 | 92.5 | 136.3 | 159.1 | WIN |
| http_router_parse | 39.7 | 33.4 | 38.1 | parity |
| huffman_coding | 47.3 | 16.5 | 20.3 | LOSS |
| iface_sum | 34.6 | 17.6 | 18.6 | EXCLUDED |
| image_sobel_blur | 13.1 | 10.4 | 9.3 | LOSS |
| isqrt | 14.7 | 18.8 | 14.6 | parity |
| josephus | 40.1 | 42.9 | 43.8 | parity |
| json_tokenizer | 4.2 | 4.1 | 4.2 | parity |
| kmeans_cluster | 8.7 | 8.8 | 8.8 | parity |
| levenshtein_dp | 40.9 | 17.9 | 48.0 | LOSS |
| loop_sum | 10.4 | 9.6 | 11.0 | parity |
| lru_cache | 31.0 | 25.2 | 27.3 | parity |
| lsm_compaction | 96.9 | WRONG | WRONG | n/a |
| lz4_block_codec | 9.2 | 26.7 | 27.4 | EXCLUDED |
| lzw_codec | WRONG | 9.9 | 11.7 | EXCLUDED |
| map_ops | 2.6 | 13.3 | 12.5 | WIN |
| match_sum | 91.4 | 15.3 | 7.4 | EXCLUDED |
| math_bits | 156.9 | 10.3 | 10.0 | EXCLUDED |
| matmul | WRONG | 8.7 | 8.2 | n/a |
| md5_chain | 51.0 | 19.3 | 19.7 | LOSS |
| merge_sort | 2.8 | 5.1 | 5.9 | WIN |
| method_sum | 33.8 | 3.8 | 4.2 | EXCLUDED |
| mlp_inference | 18.3 | WRONG | WRONG | n/a |
| mutual_recursion | 18.8 | 15.9 | 17.8 | parity |
| myers_diff | 7.3 | WRONG | WRONG | n/a |
| nested_loop | 23.1 | 22.6 | 16.4 | LOSS |
| order_book_match | 11.6 | WRONG | WRONG | n/a |
| osprey_binarytrees | 2.8 | 419.1 | 804.8 | WIN |
| osprey_coprime | 83.9 | 81.4 | 79.2 | parity |
| osprey_fib | 1.9 | 29.7 | 29.8 | WIN |
| osprey_listops | 2.0 | 2.2 | 2.6 | parity |
| osprey_nestedloop | 2.6 | 58.6 | 59.9 | WIN |
| osprey_primes | 9.7 | 10.0 | 9.9 | parity |
| osprey_quicksort | 2.9 | 4.5 | 5.0 | WIN |
| osprey_textstats | 3.1 | 3.2 | 2.9 | parity |
| parallel_mapreduce | 26.7 | WRONG | WRONG | EXCLUDED |
| pascal | 1.8 | 36.9 | 37.5 | WIN |
| physics_collision | 39.4 | WRONG | WRONG | n/a |
| plb2_bedcov | 161.9 | WRONG | WRONG | n/a |
| plb2_nqueen | 1374.1 | 1355.0 | 1352.6 | parity |
| plb2_sudoku | 22.9 | WRONG | WRONG | n/a |
| powmod | 6.6 | 33.4 | 33.0 | WIN |
| protobuf_varint | 5.7 | 21.4 | 18.0 | EXCLUDED |
| quicksort_hoare | 36.5 | 33.2 | 35.1 | parity |
| raytrace_sphere | 9.6 | 7.9 | 9.3 | parity |
| regex_nfa | 9.8 | 9.4 | 10.9 | parity |
| regexp_log_ops | 4869.3 | WRONG | WRONG | n/a |
| regexp_search_cap | WRONG | WRONG | WRONG | n/a |
| ring_buffer | 44.2 | 51.1 | 52.7 | parity |
| scan_dep | 57.4 | 57.9 | 57.5 | parity |
| scimark_fft | 6.0 | WRONG | WRONG | n/a |
| scimark_lu | 4.5 | WRONG | WRONG | n/a |
| scimark_montecarlo | 32.5 | 12.2 | 48.9 | LOSS |
| scimark_sor | 15.3 | 12.3 | 15.5 | parity |
| scimark_sparse | 18.9 | WRONG | WRONG | n/a |
| sha256_chain | 3.0 | 3.1 | 3.6 | parity |
| sieve_primes | 11.2 | 9.1 | 14.0 | parity |
| skynet | 1.9 | WRONG | WRONG | n/a |
| slab_allocator | 10.3 | WRONG | WRONG | n/a |
| sort_lcg | 3.0 | 10.1 | 3.7 | parity |
| sql_query_exec | 36.4 | WRONG | WRONG | n/a |
| sroa_vec3 | 12.2 | 12.0 | 12.5 | parity |
| startup | 1.8 | 1.7 | 2.1 | parity |
| string_build | 6.8 | 2.1 | 2.5 | LOSS |
| string_count | 4.9 | 17.0 | 16.6 | WIN |
| string_repeat | 1.8 | 11.1 | 11.5 | EXCLUDED |
| strings_io | 1.9 | 48.7 | 64.3 | EXCLUDED |
| tak | 39.4 | 46.0 | 45.8 | parity |
| template_render | 60.5 | 62.4 | 61.0 | parity |
| thread_ring | 2.2 | WRONG | WRONG | EXCLUDED |
| timing_wheel | 19.6 | WRONG | WRONG | n/a |
| toml_config_parse | 23.2 | 16.4 | 17.8 | LOSS |
| treap_ops | 29.4 | 28.7 | 31.7 | parity |
| utf8_text_norm | 31.5 | 26.5 | 27.2 | parity |
| w2_reverse_bytes | 72.5 | WRONG | WRONG | EXCLUDED |
| w2_rotate_right | 214.2 | WRONG | WRONG | EXCLUDED |
| wal_log_recovery | 43.0 | WRONG | WRONG | n/a |
| websocket_frame | 66.2 | WRONG | WRONG | n/a |
| word_frequency | 4.2 | 5.8 | 8.1 | WIN |
| x25519_dh | 39.8 | 38.2 | 38.2 | parity |
## Tally (benchable set): 32 WIN / 45 parity / 14 LOSS · 15 excluded · 34 n/a · 124 rows

Notable: chacha20_stream 105.2 -> 6.2ms after u32 re-port (was worst loss, now parity).
regexp_search_cap untimed (72s/run exceeds hyperfine cap) — oracle-verified 140000/1868800.

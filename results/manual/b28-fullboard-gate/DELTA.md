# B28 — full xu board on fc750d10d (post rangestate+levregress fix)

124 rows. benchable=false shortcut ports excluded from loss/win tables.

## Benchable losses (28) — all previously attributed

- huffman_coding: 32.2 vs 14.3 = 2.25x
- toml_config_parse: 23.6 vs 17.5 = 1.35x
- raytrace_sphere: 11.0 vs 8.7 = 1.26x
- scimark_sor: 15.2 vs 12.3 = 1.24x
- digitsum: 8.0 vs 6.6 = 1.21x
- levenshtein_dp: 20.1 vs 16.6 = 1.21x
- lru_cache: 29.5 vs 24.6 = 1.20x
- loop_sum: 11.9 vs 10.0 = 1.19x
- startup: 1.9 vs 1.6 = 1.19x
- utf8_text_norm: 30.0 vs 25.3 = 1.19x
- http_router_parse: 35.9 vs 30.6 = 1.17x
- avl_tree: 41.0 vs 35.1 = 1.17x
- mutual_recursion: 18.2 vs 15.7 = 1.16x
- md5_chain: 15.6 vs 13.5 = 1.16x
- algorithm_search: 179.8 vs 155.7 = 1.15x
- csv_aggregate: 21.1 vs 18.4 = 1.15x
- scimark_montecarlo: 13.5 vs 12.0 = 1.12x
- sha256_chain: 3.1 vs 2.8 = 1.11x
- crc32_iso: 18.9 vs 17.6 = 1.07x
- nested_loop: 24.1 vs 22.5 = 1.07x
- byte_view: 1.6 vs 1.5 = 1.07x
- osprey_listops: 1.7 vs 1.6 = 1.06x
- builder: 1.7 vs 1.6 = 1.06x
- heap_priority: 18.3 vs 17.3 = 1.06x
- string_build: 1.9 vs 1.8 = 1.06x
- sroa_vec3: 12.2 vs 11.6 = 1.05x
- fib: 19.1 vs 18.3 = 1.04x
- image_sobel_blur: 6.6 vs 6.4 = 1.03x

## Benchable wins

- merge_sort: 2.5 vs 4.7 = 1.88x
- sieve_primes: 4.4 vs 7.2 = 1.64x
- aes128_encrypt: 12.3 vs 19.9 = 1.62x
- hmac_pbkdf2: 76.5 vs 119.9 = 1.57x
- aes256_decrypt: 31.8 vs 49.3 = 1.55x
- aes128_decrypt: 23.7 vs 36.4 = 1.54x
- aes192_encrypt: 14.6 vs 22.3 = 1.53x
- osprey_quicksort: 2.5 vs 3.8 = 1.52x
- aes256_encrypt: 16.8 vs 24.6 = 1.46x
- plb2_nqueen: 1335.1 vs 1661.0 = 1.24x
- bloom_filter: 18.8 vs 23.2 = 1.23x
- collatz: 13.0 vs 15.8 = 1.22x
- isqrt: 12.2 vs 14.5 = 1.19x
- tak: 38.8 vs 46.0 = 1.19x
- ring_buffer: 44.3 vs 50.6 = 1.14x
- hex_codec: 9.4 vs 10.7 = 1.14x
- array_ops: 3.7 vs 4.2 = 1.14x
- quicksort_hoare: 44.3 vs 46.7 = 1.05x
- osprey_textstats: 2.6 vs 2.7 = 1.04x
- astar_maze: 10.5 vs 10.9 = 1.04x
- json_tokenizer: 3.2 vs 3.3 = 1.03x

## Audit flags

- osprey_binarytrees 2.1 vs 479.8 (228x) — implausible, benchable absent; port likely stub. AUDIT.
- coins/hanoi/pascal/osprey_fib/osprey_nestedloop ~1.6ms flat rows — shortcut-port class not marked benchable=false. AUDIT.
- aes*_key_setup 7-9x wins — verify real work (key setup only?).
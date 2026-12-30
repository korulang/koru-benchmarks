# hbench Synthetic Benchmarks (19 Languages)

> **Disclaimer:** These are **synthetic microbenchmarks**, not real-world applications. Numbers come from one Linux `x86_64` machine and one toolchain snapshot; results will differ across CPUs, OSes, compiler versions, flags, and real application workloads.

For harness rules and scoring details, see [`METHODOLOGY.md`](METHODOLOGY.md). Language-specific benchmark logs and historical baselines are maintained in:

- **H** (`hlc 0.5.4`): [`hlangdev/h-lang`](https://github.com/hlangdev/h-lang) — [`BENCHMARKS.md`](https://github.com/hlangdev/h-lang/blob/main/BENCHMARKS.md)
- **HV** (`hvc 0.1.2`): [`hlangdev/hv-lang`](https://github.com/hlangdev/hv-lang) — [`BENCHMARKS.md`](https://github.com/hlangdev/hv-lang/blob/main/BENCHMARKS.md)

---

## Full 19-Language Interleaved Suite (H `0.5.4 --no-gc`, HV `0.1.2`, Cinema Theme)

![hbench 19 Languages Geometric Mean (Cinema Theme)](assets/benchmarks/hbench_19lang_geomean.png)

![hbench 19 Languages Per-Workload Heatmap (Cinema Theme)](assets/benchmarks/hbench_19lang_heatmap.png)

### Methodology & Caveats

- **Suite:** 20 synthetic benchmarks across **C**, **C++**, **Zig**, **Rust**, **D**, **V**, **Go**, **C#**, **H**, **HV**, **Blood**, **Alien**, **Metal**, **Sweat**, **Scala**, **OCaml**, **PHP**, **Fire**, and **Ruby** (`01_sieve`–`15_regex_nfa` single-threaded; `16_mt_mandelbrot`–`20_mt_binary_trees` parallel).
- **Parity check:** Every binary or script prints a deterministic `RESULT=...` checksum checked against `benchmarks/expected.json`. All 19 languages matched across all 20 benchmarks (`20/20` exact parity, `1,140` timed samples).
- **Sampling:** `python3 scripts/run.py --mode cold --interleave --warmup 1 --runs 3` (`1` warmup + `3` round-robin interleaved timed runs per language per benchmark; full process wall-clock lifetime including startup and JIT compilation where applicable). Charts use the `Cinema` theme preset (`scripts/chart.py --theme cinema --png`).
- **Limits and implementation differences:**
  - **H build (`hlc 0.5.4 -O3 --no-gc`):** All 20 H workloads compile with `--no-gc` (no garbage collector linked, `26.3–34.5 KiB` ELF binaries) using `@[nogc]` functions, raw `Ptr[T]` indexing, and OS threads (`pthread_create`/`pthread_join`) for `16`–`20`.
  - **HV build (`hvc 0.1.2`):** Compiled with precompiled `@[nogc]` `libhv_runtime.a` (`--backend=llvm`, `153.6 ms` median compile time, `258.4–263.2 KiB` ELF binaries) running inside HV's Dual-Plane Broker/Target kernel sandbox (Linux default-deny `seccomp-bpf` allowlist + Landlock) on every timed run.
  - **Fire thread cap:** Fire `0.0.3.12` (`--fast`) caps `parFor` at 8 threads on workloads `16`–`20`, whereas the host CPU has 16 physical cores.
  - **Bounds checking & ISA differences:** H, C, C++, and D (`-boundscheck=off`) use unchecked indexing on compute arrays; Rust, Go, C#, Blood, Alien, and Sweat keep bounds or ownership checks enabled. Alien emits AVX2/FMA3 by default on x86-64 (boosting tight `f64` loops and `08`/`20`), whereas `gcc -O3`, `g++ -O3`, `hlc -O3 --no-gc`, `hvc build`, `rustc -C opt-level=3`, and `ldc2 -O3` target baseline `x86_64` without `-march=native`.
  - **Managed / scripted runtimes:** C# (`.NET 11.0.101`), Scala (`3.10.1`), PHP (`8.6.0` tracing JIT), and Ruby (`4.0.10` YJIT) include runtime startup and JIT compilation inside process lifetime; reported binary size for C#/Scala/PHP/Ruby is the managed `.dll`/`.jar` or source script size and excludes the runtime.
  - **Memory management (`08_binary_trees`, `20_mt_binary_trees`):** H (`--no-gc`) uses `Heap.alloc[Node]()`/`Heap.free` (`calloc`/`free`), C uses `malloc`/`free`, C++ uses `new`/`delete`, Zig uses its allocator, Rust, Blood, and Sweat use `Box`, Metal uses static arenas/free-lists without heap `malloc` or recursion, while HV, Alien, D, V, Go, C#, Scala, OCaml, PHP, Fire, and Ruby use their respective GC/managed allocators.
  - **Platform & Hardware:** Linux `7.3.8+deb13-amd64` `x86_64`, `AMD Ryzen 9 7950X 16-Core Processor`.

### Toolchain Versions

| Language | Compiler & Flags | Version |
| :--- | :--- | :--- |
| **C** | `gcc -O3 -std=c11 -pthread -lm` | `gcc (Debian 14.2.0-19) 14.2.0` |
| **C++** | `g++ -O3 -std=c++20 -pthread -lm` | `g++ (Debian 14.2.0-19) 14.2.0` |
| **Zig** | `zig build-exe -O ReleaseFast` | `0.17.1` |
| **Rust** | `rustc -C opt-level=3` | `rustc 1.101.0 (4fe83d837 2026-12-22)` |
| **D** | `ldc2 -O3 -release -boundscheck=off` | `LDC - the LLVM D compiler (1.43.0)` |
| **V** | `v -prod` | `V 0.5.3 c5e0272` |
| **Go** | `go build` | `go version go1.27.5 linux/amd64` |
| **C#** | `csc.dll -optimize+` / `dotnet` | `11.0.101` |
| **H** | `hlc -O3 --no-gc` | `hlc 0.5.4` |
| **HV** | `hvc build` | `hvc 0.1.2` |
| **Blood** | `blood build --release --opt 3` | `blood 0.0.22 (#22a8a91f, store vintage #97d9c993)` |
| **Alien** | `alien --file bench.aln -O2 --out-elf <out>` | `Alien -- Agent Language: Immutable, Effect-safe, Native` |
| **Metal** | `metal build <src> --io [--workers] --opt -o <out>` | `metal x86_64 (no --version flag)` |
| **Sweat** | `sweat build <src> --release -o <out>` | `sweat 1.2.4 (self-hosted, Tase Technologies)` |
| **Scala** | `scalac` / `java -cp` | `Scala compiler version 3.10.1 -- Copyright 2002-2026, LAMP/EPFL` |
| **OCaml** | `ocamlopt -O2 -nodynlink` | `5.3.0` |
| **PHP** | `php -d opcache.enable_cli=1 -d opcache.jit=tracing -d opcache.jit_buffer_size=64M` | `PHP 8.6.0 (cli) (built: Dec 17 2026 17:34:28) (ZTS zig sh: zig: command not found)` |
| **Fire** | `fire build <src> --fast -o <out>` | `fire 0.0.3.12` |
| **Ruby** | `ruby --yjit --yjit-call-threshold=1` | `ruby 4.0.10 (2026-11-19 revision a704b7cd95) +YJIT +PRISM [x86_64-linux]` |

### Overall Geometric Mean vs C (`gcc -O3` = `1.000x`, Lower Is Faster)

| Rank | Language | All 20 vs C | vs Fastest (Chart) | ST (`01`–`15`) | MT (`16`–`20`) | Fastest in Row | Median Compile | Median Size |
| ---: | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | **H (`hlc --no-gc`)** | **`0.981x`** | **`1.263x`** | `0.996x` | `0.936x` | 3 | `92.1 ms` | `26.4 KiB` |
| 2 | **HV (`hvc`)** | **`0.981x`** | **`1.263x`** | `0.962x` | `1.041x` | 0 | `153.6 ms` | `262.4 KiB` |
| 3 | C (`gcc`) | `1.000x` | `1.288x` | `1.000x` | `1.000x` | 4 | `58.7 ms` | `15.9 KiB` |
| 4 | Zig (`zig`) | `1.015x` | `1.307x` | `1.051x` | `0.915x` | 2 | `7990.8 ms` | `3972.9 KiB` |
| 5 | Blood (`blood`) | `1.034x` | `1.332x` | `1.034x` | `1.035x` | 2 | `12.1 ms` | `112.6 KiB` |
| 6 | C++ (`g++`) | `1.039x` | `1.338x` | `1.050x` | `1.006x` | 0 | `201.6 ms` | `16.9 KiB` |
| 7 | Rust (`rustc`) | `1.040x` | `1.339x` | `1.029x` | `1.075x` | 0 | `89.2 ms` | `4503.2 KiB` |
| 8 | V (`v -prod`) | `1.304x` | `1.680x` | `1.256x` | `1.459x` | 1 | `204.1 ms` | `792.8 KiB` |
| 9 | D (`ldc2`) | `1.309x` | `1.686x` | `1.040x` | `2.609x` | 3 | `105.0 ms` | `627.9 KiB` |
| 10 | Alien (`alien`) | `1.350x` | `1.739x` | `1.439x` | `1.115x` | 5 | `53.1 ms` | `91.0 KiB` |
| 11 | Go (`go`) | `1.477x` | `1.902x` | `1.444x` | `1.580x` | 0 | `79.0 ms` | `2310.6 KiB` |
| 12 | OCaml (`ocamlopt`) | `2.183x` | `2.812x` | `2.147x` | `2.295x` | 0 | `83.9 ms` | `1241.3 KiB` |
| 13 | C# (`.NET`) | `2.586x` | `3.330x` | `2.201x` | `4.197x` | 0 | `342.4 ms` | `5.5 KiB` |
| 14 | Scala (`scalac`) | `2.908x` | `3.745x` | `2.408x` | `5.120x` | 0 | `1108.9 ms` | `7.5 KiB` |
| 15 | Sweat (`sweat`) | `2.998x` | `3.861x` | `2.692x` | `4.143x` | 0 | `6.8 ms` | `16.1 KiB` |
| 16 | Metal (`metal`) | `3.654x` | `4.706x` | `3.470x` | `4.269x` | 0 | `1.3 ms` | `6.4 KiB` |
| 17 | PHP (`php`) | `7.109x` | `9.155x` | `7.044x` | `7.306x` | 0 | `44.1 ms` | `3.8 KiB` |
| 18 | Fire (`fire`) | `7.494x` | `9.651x` | `5.707x` | `16.967x` | 0 | `521.9 ms` | `42.1 KiB` |
| 19 | Ruby (`ruby`) | `34.224x` | `44.076x` | `36.107x` | `29.146x` | 0 | `4.9 ms` | `2.6 KiB` |

Across all 20 cold-start benchmarks, **HV (`hvc 0.1.2`)** sits at **`1.000x` of standalone H (`hlc 0.5.4 --no-gc`)** (`0.966x` ST, `1.112x` MT) while enforcing dual-plane isolation (`seccomp-bpf` + Landlock) on every run.

### 19-Language Interleaved Results (3-Sample Medians, Lower Is Faster)

| Benchmark | C (`gcc`) | C++ (`g++`) | Zig (`zig`) | Rust (`rustc`) | D (`ldc2`) | V (`v -prod`) | Go (`go`) | C# (`.NET`) | **H (`hlc --no-gc`)** | **HV (`hvc`)** | Blood (`blood`) | Alien (`alien`) | Metal (`metal`) | Sweat (`sweat`) | Scala (`scalac`) | OCaml (`ocamlopt`) | PHP (`php`) | Fire (`fire`) | Ruby (`ruby`) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `01_sieve` | 84.02 ms | 89.47 ms | 67.42 ms | 72.68 ms | 74.30 ms | 89.17 ms | 107.94 ms | 124.19 ms | **68.62 ms** | **67.42 ms** | 60.35 ms | 109.06 ms | 203.33 ms | 139.16 ms | 170.87 ms | 192.82 ms | 237.63 ms | 488.89 ms | 1003.87 ms |
| `02_nbody` | 759.64 ms | 742.69 ms | 852.22 ms | 876.22 ms | 744.47 ms | 3214.21 ms | 1897.87 ms | 1024.56 ms | **747.39 ms** | **748.70 ms** | 804.43 ms | 474.38 ms | 5734.03 ms | 2325.75 ms | 939.22 ms | 869.17 ms | 4357.08 ms | 10659.66 ms | 23878.34 ms |
| `03_matmul` | 18.10 ms | 20.16 ms | 27.49 ms | 19.28 ms | 19.58 ms | 18.55 ms | 54.43 ms | 55.76 ms | **18.56 ms** | **19.71 ms** | 15.67 ms | 17.14 ms | 253.80 ms | 166.39 ms | 114.29 ms | 98.21 ms | 261.81 ms | 399.14 ms | 4038.77 ms |
| `04_mandelbrot` | 766.61 ms | 762.05 ms | 771.65 ms | 817.10 ms | 820.44 ms | 766.41 ms | 768.11 ms | 838.42 ms | **820.93 ms** | **820.56 ms** | 815.42 ms | 739.07 ms | 3492.32 ms | 1119.28 ms | 850.56 ms | 834.78 ms | 902.81 ms | 890.10 ms | 22162.58 ms |
| `05_quicksort` | 89.76 ms | 89.67 ms | 88.86 ms | 90.74 ms | 87.65 ms | 90.32 ms | 91.51 ms | 145.79 ms | **87.11 ms** | **87.45 ms** | 89.39 ms | 151.27 ms | 116.21 ms | 142.21 ms | 180.44 ms | 824.42 ms | 300.06 ms | 1822.75 ms | 2901.04 ms |
| `06_sha256` | 278.30 ms | 347.20 ms | 395.84 ms | 313.07 ms | 328.19 ms | 297.27 ms | 329.65 ms | 396.27 ms | **331.68 ms** | **334.16 ms** | 306.20 ms | 786.63 ms | 4245.04 ms | 730.41 ms | 477.82 ms | 936.42 ms | 2179.96 ms | 3895.61 ms | 3369.42 ms |
| `07_hashmap` | 111.99 ms | 110.76 ms | 109.07 ms | 118.60 ms | 109.72 ms | 107.82 ms | 126.97 ms | 142.82 ms | **114.42 ms** | **112.16 ms** | 129.16 ms | 383.80 ms | 198.31 ms | 228.68 ms | 202.77 ms | 181.20 ms | 847.71 ms | 382.41 ms | 8502.50 ms |
| `08_binary_trees` | 137.60 ms | 155.34 ms | 100.02 ms | 158.03 ms | 283.46 ms | 138.13 ms | 256.83 ms | 165.60 ms | **161.05 ms** | **82.76 ms** | 226.49 ms | 44.37 ms | 93.99 ms | 360.71 ms | 122.92 ms | 58.16 ms | 995.98 ms | 108.18 ms | 632.23 ms |
| `09_json_parse` | 9.69 ms | 10.76 ms | 8.97 ms | 9.37 ms | 9.54 ms | 9.77 ms | 12.95 ms | 101.88 ms | **8.51 ms** | **9.90 ms** | 11.51 ms | 26.73 ms | 28.83 ms | 34.06 ms | 119.16 ms | 25.16 ms | 225.33 ms | 70.38 ms | 137.02 ms |
| `10_dijkstra` | 82.39 ms | 85.96 ms | 84.50 ms | 81.79 ms | 78.97 ms | 246.45 ms | 91.71 ms | 122.48 ms | **86.56 ms** | **83.46 ms** | 87.80 ms | 92.29 ms | 120.15 ms | 199.61 ms | 178.17 ms | 136.74 ms | 337.22 ms | 174.88 ms | 2833.49 ms |
| `11_fft` | 79.68 ms | 80.46 ms | 107.75 ms | 71.52 ms | 71.36 ms | 82.60 ms | 96.52 ms | 104.49 ms | **72.33 ms** | **71.05 ms** | 80.70 ms | 63.61 ms | 371.64 ms | 143.04 ms | 157.68 ms | 73.80 ms | 1581.46 ms | 412.15 ms | 3518.99 ms |
| `12_raytrace` | 17.21 ms | 17.58 ms | 14.29 ms | 15.98 ms | 20.89 ms | 23.77 ms | 20.48 ms | 195.59 ms | **16.62 ms** | **16.83 ms** | 14.56 ms | 27.73 ms | 95.80 ms | 72.52 ms | 97.77 ms | 21.23 ms | 86.90 ms | 122.99 ms | 495.08 ms |
| `13_lz77` | 33.37 ms | 34.15 ms | 44.59 ms | 34.48 ms | 33.33 ms | 47.20 ms | 45.79 ms | 76.97 ms | **35.24 ms** | **34.11 ms** | 39.76 ms | 63.05 ms | 87.22 ms | 161.05 ms | 158.90 ms | 94.14 ms | 614.14 ms | 147.78 ms | 21308.99 ms |
| `14_blake3` | 125.80 ms | 127.28 ms | 130.27 ms | 153.30 ms | 146.04 ms | 130.54 ms | 378.01 ms | 1242.05 ms | **140.18 ms** | **141.34 ms** | 151.23 ms | 545.00 ms | 1822.79 ms | 349.83 ms | 451.21 ms | 802.60 ms | 1125.58 ms | 2223.43 ms | 4747.01 ms |
| `15_regex_nfa` | 384.40 ms | 402.70 ms | 400.70 ms | 371.86 ms | 249.31 ms | 388.36 ms | 433.72 ms | 417.66 ms | **310.78 ms** | **316.73 ms** | 280.64 ms | 712.27 ms | 411.23 ms | 827.22 ms | 407.13 ms | 1255.79 ms | 3218.05 ms | 1197.96 ms | 18037.80 ms |
| `16_mt_mandelbrot` | 206.41 ms | 208.85 ms | 212.48 ms | 225.13 ms | 222.60 ms | 215.90 ms | 217.09 ms | 245.01 ms | **220.75 ms** | **220.94 ms** | 221.14 ms | 208.08 ms | 970.29 ms | 570.26 ms | 540.72 ms | 448.58 ms | 300.92 ms | 4343.81 ms | 8012.72 ms |
| `17_mt_matmul` | 20.17 ms | 18.02 ms | 23.49 ms | 18.82 ms | 20.02 ms | 16.64 ms | 24.38 ms | 80.16 ms | **13.43 ms** | **15.29 ms** | 15.11 ms | 16.24 ms | 150.99 ms | 127.58 ms | 154.08 ms | 64.68 ms | 460.98 ms | 534.85 ms | 2400.98 ms |
| `18_mt_raytrace` | 73.58 ms | 69.11 ms | 59.22 ms | 67.12 ms | 87.64 ms | 95.88 ms | 90.30 ms | 276.29 ms | **62.96 ms** | **67.30 ms** | 63.40 ms | 132.78 ms | 431.55 ms | 332.83 ms | 385.45 ms | 191.97 ms | 223.03 ms | 1849.80 ms | 2100.57 ms |
| `19_mt_blake3` | 20.03 ms | 21.43 ms | 21.23 ms | 27.11 ms | 31.59 ms | 23.12 ms | 61.98 ms | 211.21 ms | **22.02 ms** | **26.45 ms** | 23.63 ms | 81.14 ms | 276.91 ms | 52.74 ms | 281.34 ms | 128.30 ms | 266.12 ms | 983.80 ms | 934.74 ms |
| `20_mt_binary_trees` | 53.59 ms | 60.77 ms | 33.55 ms | 61.25 ms | 3222.56 ms | 273.46 ms | 109.24 ms | 373.58 ms | **57.55 ms** | **66.83 ms** | 77.95 ms | 15.57 ms | 26.64 ms | 314.45 ms | 128.09 ms | 29.32 ms | 831.33 ms | 109.39 ms | 183.14 ms |

### H (`0.5.4`) and HV (`0.1.2`) vs C Breakdown

| Benchmark | C (`gcc`) | H (`hlc --no-gc`) | H / C | HV (`hvc`) | HV / C | Parity Checksum |
| :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| `01_sieve` | 84.02 ms | **68.62 ms** | `0.82x` | **67.42 ms** | `0.80x` | `RESULT=5761455:17422162` |
| `02_nbody` | 759.64 ms | **747.39 ms** | `0.98x` | **748.70 ms** | `0.99x` | `RESULT=-169031665` |
| `03_matmul` | 18.10 ms | **18.56 ms** | `1.03x` | **19.71 ms** | `1.09x` | `RESULT=26242188:15750000` |
| `04_mandelbrot` | 766.61 ms | **820.93 ms** | `1.07x` | **820.56 ms** | `1.07x` | `RESULT=1594960:14681621457362101993` |
| `05_quicksort` | 89.76 ms | **87.11 ms** | `0.97x` | **87.45 ms** | `0.97x` | `RESULT=1:19606741146561:9231308693830019223:18446737634249660920` |
| `06_sha256` | 278.30 ms | **331.68 ms** | `1.19x` | **334.16 ms** | `1.20x` | `RESULT=52bc53846995fd9be5576e1806b9aa336ed6c8a7ca6dba6ee19ca791617d1a53` |
| `07_hashmap` | 111.99 ms | **114.42 ms** | `1.02x` | **112.16 ms** | `1.00x` | `RESULT=1500000:1500000:5625008250000` |
| `08_binary_trees` | 137.60 ms | **161.05 ms** | `1.17x` | **82.76 ms** | `0.60x` | `RESULT=262143:14592688:131071` |
| `09_json_parse` | 9.69 ms | **8.51 ms** | `0.88x` | **9.90 ms** | `1.02x` | `RESULT=200000:3250000:4999950000:4999950000:66666` |
| `10_dijkstra` | 82.39 ms | **86.56 ms** | `1.05x` | **83.46 ms** | `1.01x` | `RESULT=1301433947 4191` |
| `11_fft` | 79.68 ms | **72.33 ms** | `0.91x` | **71.05 ms** | `0.89x` | `RESULT=3998720:789757` |
| `12_raytrace` | 17.21 ms | **16.62 ms** | `0.97x` | **16.83 ms** | `0.98x` | `RESULT=9817260:12124669:15460613` |
| `13_lz77` | 33.37 ms | **35.24 ms** | `1.06x` | **34.11 ms** | `1.02x` | `RESULT=1843973:6235489784869813101` |
| `14_blake3` | 125.80 ms | **140.18 ms** | `1.11x` | **141.34 ms** | `1.12x` | `RESULT=4ec337e3aad2c0aaa15e0b62f2e7d10c41aba0c3a4fa48f439e41c686e797ca7` |
| `15_regex_nfa` | 384.40 ms | **310.78 ms** | `0.81x` | **316.73 ms** | `0.82x` | `RESULT=99806:12534607399846086761` |
| `16_mt_mandelbrot` | 206.41 ms | **220.75 ms** | `1.07x` | **220.94 ms** | `1.07x` | `RESULT=6380124:1738002543:16431120539883852268` |
| `17_mt_matmul` | 20.17 ms | **13.43 ms** | `0.67x` | **15.29 ms** | `0.76x` | `RESULT=2000000:148533203` |
| `18_mt_raytrace` | 73.58 ms | **62.96 ms** | `0.86x` | **67.30 ms** | `0.91x` | `RESULT=39265129:48494499:61838188` |
| `19_mt_blake3` | 20.03 ms | **22.02 ms** | `1.10x` | **26.45 ms** | `1.32x` | `RESULT=7e55f4b606e0aa92765d4bddc23eedee246c3007f5f09ea69c06433f806f1d2c:4276244280556121230` |
| `20_mt_binary_trees` | 53.59 ms | **57.55 ms** | `1.07x` | **66.83 ms** | `1.25x` | `RESULT=262143:29185376:131071` |

## Reproducing Locally

```bash
git clone https://github.com/hlangdev/hbench.git
cd hbench
python3 scripts/run.py --mode cold --interleave --warmup 1 --runs 3 --json results.json
python3 scripts/chart.py results.json --out-dir charts --title "hbench 19 Languages (H 0.5.4 --no-gc, HV 0.1.2)" --theme cinema --png
```

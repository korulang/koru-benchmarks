# Tuned C on Osprey textstats

28 December 2026 · Apple M2 Pro · Darwin arm64 · Koru main `87543e15e` and koru-benchmarks main `3bc8ab5`, both with local changes.

The [local board](../../../../results/manual/osprey-local-20261228-refresh/README.md) uses the [Osprey suite](../../PROVENANCE.md). This separate experiment reuses its binaries. The [existing expert C entry](../../reference/cases/textstats/textstats.expert.c) retains the reference loop. It scores a string on every draw. The [Koru source](../../koru/textstats/textstats.k) also expresses scoring per draw.

[Tuned C](textstats.c) computes eight scores from the words once, then looks one up for each of the 200,000 draws. This changes how much string work the source asks for. The timing measures a fixed vocabulary checksum and says little about scanning arbitrary text.

* Direct combines the two multiplications modulo 2,147,483,647 into one. For the reference seed range and draw count the product fits in 64 bits.
* Portable advances the position by adding 16807² and subtracting the modulus when necessary.
* NEON advances 16 positions at once and looks up their scores with an ARM byte table instruction. The default build falls back to portable C outside AArch64.

## Whole process time

Hyperfine 2.0.0 ran each executable without a shell, with three warmups and at least ten runs. All recorded exits were successful. Input was 0 followed by a newline, which selects seed 1. All ten binaries returned 1574956. Nonzero input selects a random seed in the reference C and passes through in Koru, so the comparison covers the deterministic mode.

| Entry | Mean ms | Runs |
|---|---:|---:|
| Osprey | 4.142 | 740 |
| Existing expert C | 2.660 | 1142 |
| Existing GCC -O3 | 2.270 | 1378 |
| Koru | 1.940 | 1573 |
| Direct, Clang | 1.620 | 2051 |
| Direct, GCC | 1.599 | 1538 |
| Portable, Clang | 1.669 | 1648 |
| Portable, GCC | 1.716 | 1759 |
| NEON, Clang | 1.485 | 2051 |
| NEON, GCC | 1.521 | 1709 |

## Interleaved checks

Each pair ran for 400 rounds with two copies of each executable in rotating order. The [runner](../../../../scripts/perf_closer.py) used `input="0\n"` in place of `stdin=subprocess.DEVNULL` and checked every output. Its Python process and pipe timings have different overhead from Hyperfine. Ratios are candidate median divided by reference median. The bootstrap interval includes a margin based on measured variation between identical copies.

| Candidate | Reference | Ratio | Interval |
|---|---|---:|---:|
| Existing GCC -O3 | Koru | 1.110 | 1.079–1.140 |
| Direct, Clang | Koru | 0.903 | 0.875–0.933 |
| Direct, GCC | Koru | 0.897 | 0.870–0.924 |
| Portable, Clang | Koru | 0.922 | 0.897–0.947 |
| Portable, GCC | Koru | 0.925 | 0.895–0.956 |
| NEON, Clang | Koru | 0.872 | 0.839–0.903 |
| NEON, GCC | Koru | 0.873 | 0.840–0.909 |
| Scores only, Clang | Koru | 0.974 | 0.938–1.012 |
| Scores only, GCC | Koru | 0.944 | 0.918–0.971 |
| NEON, Clang | Direct, GCC | 0.953 | 0.908–1.005 |

For the scores-only control, replace the accumulation block of [reference C](../../reference/cases/textstats/textstats.c) with the following and keep the original hash.

```c
    int64_t scores[8];
    for (int k = 0; k < 8; k++) {
        const char *w = vocab[k];
        scores[k] = (int64_t)strlen(w)
                  + (strchr(w, 'o') != NULL ? 7 : 0)
                  + (w[0] == 't' ? 3 : 0);
    }
    int64_t acc = 0;
    for (int64_t i = 0; i < 200000; i++)
        acc += scores[hash_at(seed, i) % 8];
```

This change alone put GCC ahead of Koru. The Clang control was inconclusive. Both compilers beat Koru with direct indexing. The interleaved comparison between the fastest NEON and direct builds leaves their order unresolved.

## Reproduce the tuned builds

Run from this directory with Bash. The measured compilers were Apple Clang 21.0.0 and GCC 16.2.0. [check.c](check.c) compares each version against reference hash and string scoring for 64 numeric seeds at lengths 0 through 65 and 200,000.

```bash
set -eu
out=$(mktemp -d)
printf '0\n' > "$out/zero"
for cc in clang gcc-16; do
  for mode in DIRECT PORTABLE NEON; do
    exe="$out/$cc-$mode"
    flags=(-O3 -Wall -Wextra -Werror "-D$mode")
    "$cc" "${flags[@]}" check.c -o "$exe-check"
    "$exe-check"
    "$cc" "${flags[@]}" textstats.c -o "$exe"
    test "$("$exe" < "$out/zero")" = 1574956
  done
done
hyperfine -N --input "$out/zero" --warmup 3 --min-runs 10 \
  "$out"/{clang,gcc-16}-{DIRECT,PORTABLE,NEON}
```

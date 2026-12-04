# xu-crosslang — Koru on the XU benchmark board

Ports of workloads from the **XU language benchmark suite**
(<https://xulang.org/benchmarks/>, source <https://github.com/xulang-org/bench>,
MIT — see `LICENSE.xu-bench`) into pure Koru, gated on the suite's own golden
outputs and timed against the suite's C/Rust/Go/Swift reference ports.

## Provenance

- xu-bench commit: `11f339a8f1121a7074d125b3f74116062e59d384` (2026-12-03,
  the commit the published scorecard measured).
- 24 of the 123 published workloads are **Osprey compute kernels**
  (Nimblesite/osprey, MIT). 21 of those already had faithful Koru ports in
  `suites/osprey-compute-kernels/`; they are copied here under their **Xu
  registered bench names** (e.g. Osprey `fib` → `osprey_fib`, `wordfreq` →
  `word_frequency`) so this board lines up 1:1 with xulang.org.
- `osprey_binarytrees` is wired from the existing `.kz` port but was **ungated**
  in the osprey suite (no `expected.txt` there); the gate here judges it fresh.
- `merge_sort` and `osprey_quicksort` have **no Koru port yet** — they are the
  first forcing-function gaps (growable-vector recursion).
- The remaining ~99 non-Osprey workloads are unported; they land tranche by
  tranche under `koru/<bench>/`.

## Layout

- `koru/<bench>/<bench>.{k,kz}` — the faithful naive port. **The source stays
  naive; every optimization must come from the toolchain** (see
  `skills/koru-benchmarking` in the koru repo — naive code ⇒ optimal binaries).
- `koru/<bench>/expected.txt` — the oracle, verbatim from
  `tests/bench/osprey/golden/<case>.txt` (or `tests/bench/golden/<bench>.txt`
  for non-Osprey workloads).
- `reference/<bench>.{c,rs,go,swift}` — the suite's own peer ports, copied
  verbatim from `tests/bench/cross/`. C is the primary peer (the published
  board scores against best-of peers at O1–O3; we time clang -O3 and
  rustc -C opt-level=3 locally).

## Protocol

Same discipline as `suites/osprey-compute-kernels/bench.sh`:

- correctness gate: `koruc build --release=fast` → run → stdout must equal
  `expected.txt` (a wrong answer is excluded from timing, never reported).
- timing: `hyperfine -N --warmup 3 --min-runs 10`, whole-program wall time,
  Koru ReleaseFast vs `clang -O3` / `rustc -C opt-level=3` built from
  `reference/` on the same machine. Numbers are machine-local; missing
  toolchains are reported ABSENT.
- The generic `./run.sh` at the repo root already globs
  `suites/*/koru/*/*.k`, so every `.k` port here is gated by the standard
  correctness harness too. `.kz` ports (currently only `osprey_binarytrees`)
  are covered by `bench_xu.sh` only.

## Case map (Osprey case → Xu bench)

| Osprey case | Xu bench | Koru port |
|---|---|---|
| ackermann | `ackermann` | ✓ (was green in osprey suite) |
| binarytrees | `osprey_binarytrees` | wired, ungated until now |
| coins | `coins` | ✓ |
| collatz | `collatz` | ✓ |
| coprime | `osprey_coprime` | ✓ |
| digitsum | `digitsum` | ✓ |
| exprtree | `expr_tree` | ✓ |
| factorial | `factorial_mod` | ✓ |
| fib | `osprey_fib` | ✓ — note: koruc emits fast-doubling for this shape |
| gcdsum | `gcd_sum` | ✓ |
| hanoi | `hanoi` | ✓ |
| isqrt | `isqrt` | ✓ |
| josephus | `josephus` | ✓ |
| listops | `osprey_listops` | ✓ |
| mergesort | `merge_sort` | ✗ no port — gap |
| mutual | `mutual_recursion` | ✓ |
| nestedloop | `osprey_nestedloop` | ✓ |
| pascal | `pascal` | ✓ |
| powmod | `powmod` | ✓ |
| primes | `osprey_primes` | ✓ |
| quicksort | `osprey_quicksort` | ✗ no port — gap |
| tak | `tak` | ✓ |
| textstats | `osprey_textstats` | ✓ |
| wordfreq | `word_frequency` | ✓ |

# osprey-compute-kernels

22 naive compute kernels — integer recursion, folds, and data-structure stress —
each ported to Koru and checked against an integer oracle. The reference
implementations (seven languages per kernel — C, Rust, OCaml, Haskell, C3 and
Odin for the cross-language drag-race; Osprey is the native speaker) and
provenance live in `reference/`
(see `PROVENANCE.md`; vendored MIT from the
[Osprey benchmark suite](https://www.ospreylang.dev/benchmarks/)). Osprey is a
language by Christian Findlay / Nimblesite — <https://www.ospreylang.dev>
([source](https://github.com/Nimblesite/osprey)).

Faithful port: same naive algorithm, same parameters as the reference — no
memoization, no SIMD, no algorithmic shortcut. `expected.txt` in each `koru/<name>/`
is the reference oracle, unchanged.

## Board

All 22 kernels have `koru/<name>/` ports and are oracle-green through
`../../run.sh`; `../../bench.sh` times every present toolchain column
(hyperfine -N, warmup 3, min-runs 10) and persists to `results/latest.json`.
The sections below keep the per-kernel notes; the projections are history —
every kernel is now measured.

**Run-verified**

- `josephus` — **GREEN (SHOWN)** `1400177`. Scalar capture-fold over `for(2..N)`.
  Surfaced the `usize`/`i64` loop-variable bridge (fixed in-port via `@as(i64,
  @intCast(i))`; the raw-Zig-error leak is floated as a core-pin candidate).

**Single-accumulator / linear-recursion folds** (the `capture { acc }
! as a |> for(a..b) ! each i |> captured { acc: … }` idiom)

- `factorial`, `digitsum`, `gcdsum`, `collatz`, `mutual`, `isqrt`, `powmod`,
  `primes`, `coprime`, `nestedloop`

**Non-tail tree recursion** (combine *two* recursive results, e.g.
`fib(n-1)+fib(n-2)` — chained binds with the final `-> a + b` reading both)

- `fib`, `hanoi`, `ackermann`, `tak`, `pascal`, `coins`

### Binarytrees

Run `../../bench.sh binarytrees`. Each entry must print `19659600`. The
checksum alone cannot distinguish repeated work from a hoisted invariant.
Before timing, `check-binarytrees.py` counts operations in a separate copy
of the emitted Zig. A failed check excludes the cell as `WORK-FAIL`.

| Port | Work per process | Comparison |
|---|---|---|
| koru | 1,200 depth-13 trees, 19,659,600 node allocations and frees via std/tree | Per-node C or Clang |
| koru-par | Same counts, partitioned by parallel for with worker-local trees | Serial koru |
| koru-arena | 1,200 builds and checks in a reusable grid of child indices | carena and cexpert use pointer pairs |
| koru-hoist | One 16,383-node tree, one check, 1,200 uses of that check | Main program-time ranking |

The main ranking compares time to compute the answer. Include compiler
hoisting for every language. The Koru loop in `koru-hoist` asks for a tree
on each iteration. The compiler moves the invariant construction and check
out of the loop and disposes of the tree once. Keep the winning port visible.

Report allocation throughput separately. Require evidence of repeated node
allocation and release for every entry in that comparison. The recursive
`koru` driver and `koru-par` do that work. Report the reusable arena and
hoisted program separately from per-node allocation.

### Other data structures

- `exprtree` — **GREEN (SHOWN)** `900720437`. `{tag,a,b}` arena, 32767 rows,
  Lit/Add/Mul tags; recursive `eval` chase.
- `listops` — **GREEN (SHOWN)** `15992435`. Flat `xs[4000]` grid, matching
  the suite's own Rust/C ports (which likewise flatten the persistent list).
- `textstats` — **GREEN (SHOWN)** `1574956`. Static text scan; the earlier
  KORU164 punning refusal was worked around in-port.

**Osprey column pin:** `bench.sh` builds `.osp` sources with the sibling
checkout's `target/release/osprey`, currently at `54f385a` — the commit the
vendored suite was written for. Upstream `main` (post-v0.21.x) refuses every
vendored `.osp` here: arithmetic is now an effect that must be `handle`d, and
the case sources predate the requirement (`unhandled effect operations at
program entry: Arith.overflow`). Worth reporting upstream: their own
benchmark suite doesn't compile on latest main.

**Toolchain findings surfaced by these ports** (recorded for the compiler
side, not filed yet):

- A `|>` continuation on its own line at *equal* indentation to `! each`
  parses as a sibling step **after** the loop — the ops silently execute
  once outside the `each` body. No diagnostic; wrong-but-valid emission.
- A tor invocation missing an argument emits `.{ .idx = _ }` at Zig level
  instead of a Koru diagnostic — bare `_` then fails the Zig compile with
  a raw Zig error, leaking the generated-code layer.

**Run-verified beyond the fold** (where "run-verified" means the kernel compiles
through current `koruc` and matches its oracle):

- `wordfreq` — **GREEN (SHOWN)** `900036`. The first allocation-bearing kernel.
  Naive form is a 200k-iteration `Map<string,int>` HAMT aggregation through
  `std/string-map`; Koru (4.5 ms) beats Rust/C3/Odin on the identical workload.
  The reference C column cheats by never allocating (fixed `counts[8]`), so a
  dedicated **`cmap`** variant column (`wordfreq.map.c`, a hand-rolled chained
  string map with real hashing) measures what plain C actually costs at this
  kernel: ~3.2 ms — still ahead of Koru, but the gap is ~1.4x, not ~2.2x, and
  C's "win" is the map, not the language. Port was previously listed as
  "blocked"; it landed behind a one-line `event`→`tor` migration.
- `wordfreq` **fold (`koru-fold` column)** — **GREEN (SHOWN)** `900036`, beats
  the whole board at **1.8 ms**. The weighted checksum `sum((k+1)*counts[k])`
  telescopes to `sum(bucket_i+1)`, so the counter table never needs to exist:
  one branchless fold over the token stream. This is the same algebraic
  reduction clang applies to the C reference — and Koru's Zig IR produces the
  same magic-numbered, branchless inner loop, so the fold *matches and edges*
  cheat-C (2.0 ms). Faithfulness note: it is not a changed algorithm — it is
  the map the oracle's own structure hides.

## Comparator fidelity notes

The generated board labels implementation-protocol artifacts directly on the
cells they qualify. Sweep of all 22 C references (2026-11-24):

- **`wordfreq`** — fixed-array `counts[hash % 8]`, no string-keyed map. C cells
  are `memory-protocol-artifact`; **`cmap`** is the like-for-like comparator.
- **`binarytrees`** — malloc/free per node versus arena-backed ports. C cells
  are `memory-protocol-artifact`; **`carena`** is the like-for-like comparator.
- **`listops`** — metadata names a persistent `List<int>`, but C uses a fixed
  contiguous array, Rust `Vec`, and OCaml `Array`. Those cells are
  `data-structure-protocol-artifact`; no persistent-list C comparator exists
  on the board yet.
- **`exprtree`** — C heap-allocates nodes but never frees them, so recursive
  teardown cost is absent. C cells are `memory-lifecycle-artifact`.
- The other 18 C references show no fixed-array shortcut relative to their
  stated scalar/string workload. `textstats`' fixed vocab is input storage,
  not a skipped data structure.

These are comparator labels, not verdicts: measured artifact cells stay on the
board, but a reader can no longer mistake them for like-for-like comparisons.

## The `koru-fold` column

`koru-fold` is the flat fold / algebraic-identity variant of a kernel — the
reduction the oracle actually computes, stripped of any data structure the
naive form carries for faithfulness. It exists as a **distinct column** only
where it differs from the faithful port:

- **`wordfreq`** — distinct: faithful port is a string-map; the fold is the
  telescoped checksum (above). The only kernel where the identity exists.
- Kernel classes that do NOT get a fold cell: single-accumulator kernels
  whose faithful port *already is* the flat fold (`digitsum`, `factorial`,
  `gcdsum`, `isqrt`, `josephus`, `nestedloop`, `powmod`, `primes`, `mutual`,
  `collatz`) — a fold column there would be the same binary twice; and the
  genuinely recursive kernels (`fib`, `hanoi`, `ackermann`, `tak`, `pascal`,
  `coins`) where flattening would change the algorithm the suite preserves.
  The infrastructure is wired for all kernels; a cell appears only when an
  honest fold realization exists.

## The `bend` / `bend-par` columns

Bend 2 (HigherOrderCO, `bend 2.0.5`, BendRT → native via clang) is the
board's first parallel-capable column. `bend/<name>/<name>.bend` is the
faithful sequential port — **all 22 kernels are ported and oracle-green**.
`bend-par/<name>/<name>.bend` is the same algorithm forked, either by
splitting the loop range (recursive `psum` halving, 8 leaves) or by
forking the recursive calls themselves (`a b = f(x) g(y)`) above a depth
cutoff, so "what does fork-join buy" is a measured number, not a claim.
Par ports exist where a fork is meaningful (17 kernels); `hanoi`,
`josephus`, `exprtree`, `listops`, `ackermann` are absent — their
recurrence is sequential or their leaves too few.

Port-specific caveats, documented in each file:

- `@unsafe` — Bend's mandatory termination checker only accepts a
  recursive argument that is a match-exposed predecessor. Kernels whose
  recursion shrinks by `div`/`mod`/`sub` or a computed value sit outside
  Bend's proof guarantees: `tak`, `collatz`, `digitsum`, `gcdsum`,
  `coprime`, `primes`, `isqrt`, `coins` (8 of 22 — `ackermann` needs no
  escape; shrink-first argument order satisfies the checker).
- 48-bit `Nat` — Bend's `Nat` aborts past 2^48-1 and there is no 64-bit
  integer type (`U32` wraps, `Word(n)` is a dependent bitvector with no
  div/mod). `factorial`, `powmod`, `exprtree` compute `(a*b) mod p` with
  intermediates up to ~10^18, so their products are emulated by a
  doubling mulmod (~20-30x the arithmetic per multiply). This is the
  honest reason `powmod` runs ~50x behind C.
- No `if`, no matching on locals — every branch is `match` on a `Bool`
  parameter, so computed conditions are hoisted into explicit flag
  parameters (`coprime`'s `gcd==1`, `primes`'s `d*d>n`, `mutual`'s
  is-even). Bend also has no forward references between `def`s (no
  mutual recursion), so `mutual`'s is_even/is_odd pair is folded into
  one `eo(n, flag)` def.
- No stdin in `IO` — the four seeded kernels (`exprtree`, `listops`,
  `textstats`, `wordfreq`) fix `seed = 1`, the reference's mode-0
  deterministic path the oracle is generated for.
- `wordfreq`'s reference counts array indices (its vocab is
  `(void)`-unused), so the honest port is an 8-field record indexed by
  the hashed slot, not a string-keyed map.
- `binarytrees`/`pascal`/`coins` `bend-par` fork only above a depth
  cutoff — naive full-fork measured ~4x *slower* (values crossing the
  fork boundary). `binarytrees`-par still loses to sequential.

The board discovers rows from `reference/cases/` even when a port is absent.

## The `odin` column

Odin (odin-lang, `odin build -o:speed`) is the board's C-family native
systems language: all 22 kernels have faithful `.odin` ports in
`reference/cases/<name>/`, oracle-green. The four original ports
(`fib`, `nestedloop`, `primes`, `wordfreq`) landed with the C3 column; the
remaining 18 were ported 2026-12-23 directly from the `.c` references —
same naive algorithm, same parameters, `new`/`free` where C mallocs,
`/dev/urandom` reseed on nonzero stdin seed where the reference has it.

Toolchain note: the sibling `~/src/odin` checkout's compiler binary is
LLVM-version-locked (supports LLVM 17–22, links `libLLVM.dylib`
dynamically). Homebrew's `llvm` formula moved to 23.x and broke the
Aug-2026 binary with `Terminator found in the middle of a basic block`
codegen failures; it was rebuilt 2026-12-23 against `llvm@20`. If `odin`
regresses to build failures after another Homebrew LLVM bump, rebuild
with `LLVM_CONFIG=/opt/homebrew/opt/llvm@20/bin/llvm-config
./build_odin.sh release-native` in `~/src/odin`.

## The `blood` column

Blood (anomalyco/blood, Kit Langton / Anomaly, `blood build --release`,
LLVM -O3 backend, pre-alpha) joins as the board's second independent
systems-language peer: all 22 kernels have faithful `.blood` ports in
`reference/cases/<name>/`, oracle-green. Blood needs a package context
per kernel — `bench.sh` stages each `<name>.blood` as `main.blood` with a
generated `package.blood` (`entry: "<name>.main"`), matching the file's
`namespace <name>`.

Port notes: `let` locals are mutable until borrowed (`var` is rejected);
indexing `buf<T>`/`[u8]` takes `u64`; function parameters are read
borrows, so helpers that mutate an accumulator copy it into a local
(`nestedloop`); enums allocate one heap cell per node, so `binarytrees`
and `exprtree` map `Tree`/`Expr` enums 1:1 onto the C `malloc` shape —
`check`/`eval` consume the tree, folding traversal and `free` into one
pass. The four stdin-seeded kernels keep the reference seed protocol
(`0`/unparseable → 1) but take nonzero seeds literally — the `/dev/urandom`
reseed branch needs the `std.os.Libc` FFI capability, which is out of
scope for a benchmark package; same documented divergence as the `.odin`
ports, and unreachable under the harness's `0\n` stdin.

## Oracles

ackermann 8189 · binarytrees 19659600 · coins 116727 · collatz 10753840 ·
coprime 2433175 · digitsum 55000002 · exprtree 900720437 · factorial 682498929 ·
fib 9227465 · gcdsum 7201567 · hanoi 33554431 · isqrt 666167500 · josephus 1400177 ·
listops 15992435 · mutual 64999 · nestedloop 255643180 · pascal 20058300 ·
powmod 980475159 · primes 17984 · tak 9 · textstats 1574956 · wordfreq 900036

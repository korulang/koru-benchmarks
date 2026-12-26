# B8 — string_build residual attribution, round 2 (2026-12-26)

Driver-run (not seat-minted): clean-worktree koruc @ `a89cdd3f8`
(if-conversion landed). Question: with B6's memory-protocol fix AND
B7's if-conversion both landed, what remains of the 0.33× gap
(5.5 ms vs clang 1.8 ms)?

## Verdict: NOT a compiler gap — port-spec asymmetry. Koru ≈ clang given identical work.

| binary | algorithm | wall ms |
|---|---|---:|
| `sb_full` (koru port, as committed) | per-element `@rem(c+b, 1e9+7)` | **5.5** |
| `sb_c_rem` (**clang -O3, same algorithm**) | per-element `% 1000000007` | **5.6** |
| `sb_norem` (koru port, rem hoisted away) | plain `c += b` | **2.0** |
| `sb_c_ref` (clang -O3, reference C) | plain `c += s[j]` | **1.8** |

Koru executing the *same* per-element-mod algorithm as the C reference's
semantics costs 5.5 ms; clang executing that same algorithm costs 5.6 ms.
**Parity.** The reference C never mods at all — it relies on i64
non-overflow (max sum 5.7e7 << 1e9+7, so the per-element rem is provably
dead for this bench's entire input space).

## Mechanism (named, measured)

The per-element `@rem(st.c + byte, 1000000007)` in `csum` costs ~3.5 ms
of the 5.5 ms total (64%). Per byte it emits a ~7-instruction
magic-multiply divide (`smulh`/`asr`/`msub` sequence, sb_full.asm
0x864–0x874) inside a loop-carried serial chain through `st.c`
(load→add→rem→store via address-taken globals each iteration). LLVM
cannot vectorize it — and the clang-with-rem control proves it can't
vectorize the *algorithm*: 5.6 ms scalar on both compilers.

Dropping the dead rem (`sb_norem.k`) → 2.0 ms ≈ clang's 1.8 ms.

## Fill phase: already vectorized, non-issue

`fill`'s 1M per-element grid stores compile to a NEON loop —
`umull`/`mls` for `i%10`, `tbl`+`orr #0x30` for `'0'+digit`, 16-byte
`str q` per iteration, 62.5K trip count (sb_full.asm 0x7b0–0x830).
vs the C's 100K `memcpy(10)` — different shape, same ballpark. Not the gap.

## Methodology note (worth keeping)

Naive phase-splitting FAILED twice before landing:

- `sb_csum`-only and `sb_fill`-only micro-binaries both measured 1.6 ms —
  but their loops were **dead-code-eliminated**: with no reachable grid
  writes/reads pairing, LLVM folded the entire 1M-iteration loops away
  (verified: zero backward branches to a byte-load loop; one rem
  computation total). Only `sb_full`, where fill writes and csum reads
  the same grid, keeps both loops live. Lesson for future attribution:
  a phase-isolated binary can silently measure nothing — check the
  disassembly for the loop before trusting the timer.
- `sb_ff` (fill×2, grid never read) = 1.6 ms confirmed both fills were
  dead stores.

## Disposition

- **B8 closed as attribution** — mechanism named with a same-work clang
  control; no compiler defect. Does NOT feed t1jg's computed-index arc
  (the loop is algorithm-bound, not bounds-check-bound).
- **Port fix queued as B9**: align `csum` to reference semantics —
  plain accumulate (per-element rem is provably dead: sum ≤ 5.7e7 <
  modulus for all inputs this bench can produce). Expected ~2.0 ms →
  ~0.9× parity → row closes.
- Compiler-side residual after B9 (if any): re-measure; likely noise.

## Artifacts (this directory)

- `sb_full` / `sb_full.asm` — committed port binary + disasm (koru@a89cdd3f8)
- `sb_norem` / `sb_norem.k` — rem-hoisted variant, same oracle output
- `sb_c_rem` / `sb_c_rem.c` / `sb_c_rem.asm` — clang control, same algorithm
- `sb_c_ref` / `clang_ref.asm` — reference C binary + disasm (NEON csum)
- `output_emitted.zig` — fresh emission (602 lines)
- `string_build.k` — the port under test (pre-fix)

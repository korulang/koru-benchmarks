# B27 — levenshtein_dp 2x regression bisected to 0144ed6b4 (2026-12-26)

Found by filtered board on rangestate compiler 4a6903b28:
levenshtein_dp 38.3ms vs clang 16.5 = 0.43 (was 0.86 at bounds-elision).

## Bisect (all oracle-exact, same-session hyperfine)

| commit | arc | ms | verdict |
|---|---|---:|---|
| 7b01eabf8 | bounds-elision | 19.7 | clean (0.86x) |
| a63acfab4 | cell-range | 19.5 | clean |
| **0144ed6b4** | **B20 incremental re-analysis** | **38.1** | **REGRESSED** |
| 52a1352d8 | param-promo+fusion | 38.6 | regressed |
| 4a6903b28 | rangestate | 38.3 | regressed |

## Smoking gun (emitted Zig diff)

__koru_at sites 5 -> 15; new __grid_write_*_event.handler call sites
in DP inner loop (lines ~619/902/1101-1255) — writes that emitted as
direct stores now route through event-handler calls. Binary 768 vs
625 instrs, +23% branches.

## Meaning

The B20 compile-time-hang fix traded runtime for compile time on this
shape: incremental re-analysis changed which writes qualify for
direct-store emission. t1k1 owns restore: keep hang fix, restore
inlining, don't unfuse correct fusion, don't reintroduce discharged
checks. Worktrees: /tmp/koru-{7b01eab,a63acfa,0144ed6,parampromo,rangestate}.

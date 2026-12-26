# B20 — range-fixpoint compile-time defect (2026-12-26)

## Repro

```
cd results/manual/b20-range-fixpoint-hang/
/tmp/koru-7b01eab/zig-out/bin/koruc build --release=fast regexp_search_cap.k
```

- koruc: commit `7b01eabf8` (bounds-elision arc, whole-program range
  fixpoint in stdlib `grid.range.kz`)
- Source: `suites/xu-crosslang/koru/regexp_search_cap/regexp_search_cap.k`
  (341KB, 1704 lines, generated-heavy regex-with-capture bench)
- Emitted `backend_output_emitted.zig`: 1.13MB (+7% vs pre-arc 1.05MB)

## Observation

- Pre-arc koruc `a89cdd3f8`: full `koruc build` = **1m54s**, clean.
- Post-arc `7b01eabf8`: `./zig-out/bin/backend` (self-hosted backend)
  at **100% CPU for 12+ min** when killed — never terminated.
  `sample` shows main thread in `Thread.join`, worker in `posix.read`
  waiting on the spinning backend child.
- Defect is in the RANGE FIXPOINT iteration cost on a large generated
  CFG, not emitted-code size (+7% only). Consistent with missing
  widening-with-fuel: self-referential/large fixpoints iterate
  indefinitely instead of saturating.

## Disposition

Seat ruling 2026-12-26: **DEFECT** — routed to t1jt as arc-prerequisite
(widening-with-fuel before param-promotion ships on this machinery).
Bench parked UNVER-hang in board rows.

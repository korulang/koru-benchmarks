# B21 — CORRECTED: "dispatch cluster" was already-audited shortcut ports

**Status: attribution RETRACTED 2026-12-26 (same-day self-correction).**

The fresh full-board surfaced math_bits 0.08 / method_sum 0.09 /
fn_val_sum 0.09 / match_sum 0.16 / iface_sum 0.49 as the suite's worst
ratios. Initial read: shared store-cell+dispatch skeleton = param-
promotion acceptance suite. **cases.json audit says otherwise:**

- match_sum/method_sum/fn_val_sum/iface_sum: CONFIRMED port-time
  shortcuts — Xu runs real dispatch (8-way match, indirect calls,
  method calls, vtable dispatch); Koru ports COLLAPSED it to arithmetic
  or a single grid read. benchable=false — the two sides measure
  DIFFERENT work, ratios are meaningless.
- math_bits: workload-UNDERSTATED (5M→smaller bound). benchable=false.
- lzw_codec: timeout-slow excluded; WRONG verdict = 120s oracle cap,
  both compilers' binaries run 7min+ (verified old koruc too).

Residual truth in the numbers: even the COLLAPSED ports pay ~10x
per-iter protocol overhead vs C — consistent with the ABI-residue
family — but these rows cannot serve as arc acceptance tests.

## What IS real from the board

- **matmul 0.30** — benchable:true, flat i-k-j port, REAL unswept loss
- **raytrace_sphere 0.71** — wired, f64 grid math, REAL
- **scimark_sor 0.82, algorithm_search 0.82, sieve_primes 0.85,
  mutual_recursion 0.85, utf8_text_norm 0.84, http_router_parse 0.81,
  toml 0.70** — benchable losses needing attribution
- **B20 fixpoint hangs** (regexp_search_cap, x25519_dh) — real defect

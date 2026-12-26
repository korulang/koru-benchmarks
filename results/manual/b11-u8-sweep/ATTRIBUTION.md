# B11 — u8-grid sweep verdict (2026-12-26)

Driver-run audit of every remaining xu LOSS row for the hex_codec
width mechanism (byte data stored in i64 cells → narrow SIMD lanes).

## Per-row findings

| bench | byte-data in i64? | ref uses i64 too? | verdict |
|---|---|---|---|
| hex_codec | YES | **NO — char\*** | FIXED: u8 grids → 1.12× win |
| csv_aggregate | YES (buf 1.5M) | **YES — int64_t\* buf** | u8 applied anyway: 29.2→26.5ms (0.69×) — oracle-exact strict improvement, but ref-spec departure; residual = recursive-scan ABI tax |
| image_sobel_blur | pixel data | **YES — int64_t\* img/blur/edges** | NOT a candidate — i64 is faithful to ref; gap is loop-shape/ABI |
| toml_config_parse | doc text | **YES — Vec64/int64_t\* doc** | NOT a candidate — Xu spec itself is i64-lane; gap is recursive-descent ABI tax |
| array_ops | numeric | YES (genuinely i64 data) | NOT a candidate — needs own attribution |
| avl_tree | indices i64-ish | YES (keys i64; idx int32 in C) | ABI-tax attribution already filed (B10-r1) |

## Sweep conclusion

The width lever is **exhausted** — hex_codec was the only row where
the reference itself used narrow storage. Every other xu loss now
points at the same remaining axis: **event-handler ABI on
non-counted-for shapes** (tor-recursion per byte/pixel/node = real
calls + global round-trips, no TCO) — exactly t1jh's commissioned
arc. csv's hashn/pint/keyeq byte scans and toml's recursive-descent
parser are the same disease as avl's tree descent.

## csv u8 port note

Applied despite ref using i64 lanes: oracle-exact (1000000 /
380078855), 7.5% same-session gain, official row 26.5 vs clang 18.3
= 0.69× (was 0.67×). Kept as strict improvement; labeled a spec
departure, not a ref-faithful fix. If the ABI arc lands, revisit —
the parse scans may benefit more from call-elimination than width.

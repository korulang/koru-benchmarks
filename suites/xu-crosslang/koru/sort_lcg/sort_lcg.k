// sort_lcg — xu-crosslang port of tests/bench/sort_lcg.xu.
// Faithful shape: LCG fill x = (x*1103515245+12345) & 0x7FFFFFFF seeded
// 12345, 100000 pushes; sort ascending; print a[0] + a[50000]*2 +
// a[99999]*3. Xu comment says "heap sort of 50k" — code pushes 100000
// and indexes a[99999]; code is truth (oracle 8588477465 confirms).
//
// Sort kernel lifted from suites/langarena/koru/sort_merge/sort_merge.k:
// 2-pass LSD radix (stable counting scatter, sign-biased high digit),
// i32 lanes — every LCG output is < 2^31 so i32 is exact, no domain
// exploit. Radix chosen over mergesort/quicksort siblings on measured
// economics (~0.9ms/sort vs ~19ms comparison floor, per sort_merge
// header). std/array:sort is NOT used — it is a red aspirational pin
// (400_188: template ${expr} interpolation emits verbatim, never
// lowered). Sorted output is identical for every correct sort — the
// oracle sees only three sampled positions.
//
// Porting notes (all previously ledgered, live-fire again):
// - for-bound/grid-index idents inside stored-subscript TARGETS are
//   invisible to KORU100 — the fill carries `iv` in a captured field
//   expr (scanned position) and indexes via c.iv (crc32_iso lesson).
// - continuation-indent arm-join: every `|>` sits DEEPER than its
//   `! each` line; first continuation shares the `! each` line.
// - scatter passes are tor self-loops: a `for`'s `| done` continuation
//   cannot host another `for|done` (SHAPE002, sort_merge header).

import std/io
import std/grid

std/grid:new(data, size: 100000) { b: 0[i32] }
std/grid:new(arr, size: 100000) { v: 0[i32] }
std/grid:new(tmp, size: 100000) { v: 0[i32] }
std/grid:new(hist, size: 65536) { lo: 0[i32], hi: 0[i32], olo: 0[i32], ohi: 0[i32] }

std/grid:slice(data_s) { data.b }
std/grid:slice(arr_s) { arr.v }
std/grid:slice(tmp_s) { tmp.v }
std/grid:slice(h_lo) { hist.lo }
std/grid:slice(h_hi) { hist.hi }
std/grid:slice(h_olo) { hist.olo }
std/grid:slice(h_ohi) { hist.ohi }

// idv32 — value binder for i32 (chain bindings need a tor call; the
// call is free — LLVM inlines it and keeps the register).
pub tor idv32 { v: i32 } -> i32
idv32 = if(0 == 0)
| then -> v
| else -> v

// idv — i64 binder for the final checksum expression.
pub tor idv { v: i64 } -> i64
idv -> v

// presum — exclusive prefix over both histogram columns into olo/ohi,
// re-zeroing lo/hi for the next pass (sort_merge verbatim; hist still
// 65536 wide — low digit v&65535, high digit (v>>16)+32768 both fit).
pub tor presum { k: i64, rlo: i32, rhi: i32 } -> i64
presum = if(k < 65536)
| then |> idv32(v: h_lo[@as(usize, @intCast(k))]): c1
    |> idv32(v: h_hi[@as(usize, @intCast(k))]): c2
    |> std/grid:stored { h_olo[@as(usize, @intCast(k))]: rlo }
    |> std/grid:stored { h_ohi[@as(usize, @intCast(k))]: rhi }
    |> std/grid:stored { h_lo[@as(usize, @intCast(k))]: 0 }
    |> std/grid:stored { h_hi[@as(usize, @intCast(k))]: 0 }
    |> presum(k: k + 1, rlo: rlo + c1, rhi: rhi + c2): r -> r
| else -> k

// scat-lo — stable counting scatter on low digit, arr -> tmp.
pub tor scat-lo { i: i64 } -> i64
scat-lo = if(i < 100000)
| then |> idv32(v: arr_s[@as(usize, @intCast(i))]): v
    |> idv32(v: h_olo[@as(usize, @intCast(v & 65535))]): p
    |> std/grid:stored { tmp_s[@as(usize, @intCast(p))]: v }
    |> std/grid:stored { h_olo[@as(usize, @intCast(v & 65535))]: p + 1 }
    |> scat-lo(i: i + 1): r -> r
| else -> i

// scat-hi — stable counting scatter on sign-biased high digit, tmp -> arr.
pub tor scat-hi { i: i64 } -> i64
scat-hi = if(i < 100000)
| then |> idv32(v: tmp_s[@as(usize, @intCast(i))]): v
    |> idv32(v: h_ohi[@as(usize, @intCast((v >> @as(u5, 16)) + 32768))]): p
    |> std/grid:stored { arr_s[@as(usize, @intCast(p))]: v }
    |> std/grid:stored { h_ohi[@as(usize, @intCast((v >> @as(u5, 16)) + 32768))]: p + 1 }
    |> scat-hi(i: i + 1): r -> r
| else -> i

// LCG fill: push the NEW x each iteration (Xu: x = next; a.push(x)).
// x*1103515245 < 2^31 * 1.1e9 ~ 2.4e18 — fits i64; @rem(.., 2147483648)
// is & 0x7FFFFFFF (keep low 31 bits).
capture { x: 12345[i64], iv: 0[i64] }
! as c |> for(0..100000)
    ! each i |> captured { x: @rem(c.x * 1103515245 + 12345, 2147483648), iv: @as(i64, @intCast(i)) }
        |> std/grid:stored { data_s[@as(usize, @intCast(c.iv))]: @as(i32, @intCast(c.x)) }: _

// copy+count fused (the copy is mandatory — arr must hold the permutation
// the scatters reorder), then presum + two scatter passes. i is used in
// the idv32 arg (scanned position); v feeds all four hist accesses.
for(0..100000)
! each i |> idv32(v: data_s[@as(usize, @intCast(i))]): v
    |> std/grid:stored { arr_s[@as(usize, @intCast(i))]: v }
    |> idv32(v: h_lo[@as(usize, @intCast(v & 65535))]): c1
    |> std/grid:stored { h_lo[@as(usize, @intCast(v & 65535))]: c1 + 1 }
    |> idv32(v: h_hi[@as(usize, @intCast((v >> @as(u5, 16)) + 32768))]): c2
    |> std/grid:stored { h_hi[@as(usize, @intCast((v >> @as(u5, 16)) + 32768))]: c2 + 1 }
| done |> presum(k: 0, rlo: 0, rhi: 0): _
    |> scat-lo(i: 0): _
    |> scat-hi(i: 0): _

// a[0] + a[50000]*2 + a[99999]*3 — i64 accumulation (oracle 8588477465).
idv(v: @as(i64, @intCast(arr_s[0])) + @as(i64, @intCast(arr_s[50000])) * 2 + @as(i64, @intCast(arr_s[99999])) * 3): sv
    |> std/io:print.ln("{{ sv:d }}")

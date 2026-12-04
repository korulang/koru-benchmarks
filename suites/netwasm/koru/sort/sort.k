// sort — NetWasm runtime-performance 'compute' scenario, rounds=10
// (run.py SCENARIOS: ('compute', ['sort', '10'])). Oracle
// -1864252139799954748 — measured by compiling the vendored
// reference/compute/Program.cs under dotnet 9.0.100 on this machine.
//
// Faithful port of reference/compute/Program.cs class Sorting: in-place
// quicksort of 100,000 i32, refilled each round from the same xorshift
// stream XORed with the round index, checksum = checksum*31 + values[i]
// accumulated over the sorted array, i64 throughout.
//   seed:   state = 0x9E3779B9; per i: state^=state<<13; state^=state>>17;
//           state^=state<<5 (uint wrap); values[i] = (int)state — low 32
//           bits reinterpreted SIGNED.
//   round:  values[i] = source[i] ^ round; Sort(0, 99999);
//           checksum = checksum*31 + values[i] (long, sign-extended)
//   Sort:   while hi-lo >= 16 partition (median-of-3 pivot, Hoare-ish
//           two-scan, recurse smaller side / iterate larger); else
//           insertion sort the range — C#'s exact hybrid.
//
// Faithfulness differences, stated:
// - i64 lanes hold i32 values through @as/@intCast at the grid boundary;
//   the seed's (int)uint cast is spelled i32of (subtract 2^32 when the
//   u32 lane is >= 2^31 — the same bits, signed).
// - Median-of-3 is a sorting NETWORK (three compare-exchanges via
//   min/max if-exprs, unconditional stores) not three conditional
//   swaps — same resulting order at lo/mid/hi, same pivot value, less
//   branching. Disclosed per the faithful-port rule: the algorithm is
//   unchanged, the realization is branchless.
// - The partition's swap-conditional and larger/smaller-side pick are
//   mid-chain `|> if` arms (probe-verified shape, 2026-11-12); the
//   larger-side continuation is a DIRECT self-tail-call so the C#
//   while-loop's O(1)-stack property survives — the smaller-side
//   recursion goes through qsort-small (mutual, real calls) but is
//   depth-bounded at <= log2(n) because it always takes the smaller
//   partition.
// - i/j pack into one i64 key (i*2^32 + (j+1)) for the partition's
//   two-value return; j=-1 survives via the +1 offset.
// - No warmup/timing: the harness owns that (bench.sh/hyperfine).

import std/io
import std/grid

std/grid:new(src, size: 100000) { v: 0[i32] }
std/grid:new(val, size: 100000) { v: 0[i32] }
std/grid:slice(src_s) { src.v }
std/grid:slice(val_s) { val.v }

pub tor idv { v: i64 } -> i64
idv = if(0 == 0)
| then -> v
| else -> v

pub tor idv32 { v: i32 } -> i32
idv32 = if(0 == 0)
| then -> v
| else -> v

// i32of — C#'s (int)uint cast: low 32 bits, signed interpretation.
pub tor i32of { u: i64 } -> i32
i32of = if(u >= 2147483648)
| then -> @as(i32, @intCast(u - 4294967296))
| else -> @as(i32, @intCast(u))

// packab/key-i/key-j — two i64s through one return value.
pub tor packab { a: i64, b: i64 } -> i64
packab -> a * 4294967296 + (b + 1)

pub tor key-i { key: i64 } -> i64
key-i -> key >> 32

pub tor key-j { key: i64 } -> i64
key-j -> (key & 4294967295) - 1

// seed-gen — xorshift32 stream -> src[i] as signed i32. State rides a
// self-call param (register-resident; std/store reads in call-arg
// position are stale — probed 2026-11-12).
pub tor seed-gen { i: i64, s: i64 } -> i64
seed-gen = if(i < 100000)
| then
    |> idv(v: s ^ ((s << 13) & 4294967295)): s1
    |> idv(v: s1 ^ (s1 >> 17)): s2
    |> idv(v: s2 ^ ((s2 << 5) & 4294967295)): s3
    |> i32of(u: s3 & 4294967295): sv
    |> std/grid:stored { src_s[@as(usize, @intCast(i))]: sv }
    |> seed-gen(i: i + 1, s: s3): r -> r
| else -> i

// refill — values[i] = source[i] ^ round (i32 xor).
pub tor refill { i: i64, rd: i32 } -> i64
refill = if(i < 100000)
| then
    |> idv32(v: src_s[@as(usize, @intCast(i))] ^ rd): nv
    |> std/grid:stored { val_s[@as(usize, @intCast(i))]: nv }
    |> refill(i: i + 1, rd): r -> r
| else -> i

// cksum — checksum = checksum*31 + values[i], i64 lanes, sign-extended.
pub tor cksum { i: i64, acc: i64 } -> i64
cksum = if(i < 100000)
| then
    |> idv(v: acc *% 31 +% @as(i64, val_s[@as(usize, @intCast(i))])): na
    |> cksum(i: i + 1, acc: na): r -> r
| else -> acc

// vswap — exchange val[a], val[b] (a==b early-out; callers pass i<=j).
pub tor vswap { a: i64, b: i64 } -> i64
vswap = if(a == b)
| then -> a
| else
    |> idv32(v: val_s[@as(usize, @intCast(a))]): va
    |> idv32(v: val_s[@as(usize, @intCast(b))]): vb
    |> std/grid:stored { val_s[@as(usize, @intCast(a))]: vb }
    |> std/grid:stored { val_s[@as(usize, @intCast(b))]: va }
    |> idv(v: a): r -> r

// scan-i / scan-j — the partition's two scans. No explicit bound: the
// median-of-3 sentinels (val[lo] <= pivot <= val[hi]) are preserved by
// every swap, so the scans always stop inside [lo, hi] — same argument
// the C# relies on.
pub tor scan-i { i: i64, pivot: i32 } -> i64
scan-i = if(val_s[@as(usize, @intCast(i))] < pivot)
| then |> scan-i(i: i + 1, pivot): r -> r
| else -> i

pub tor scan-j { j: i64, pivot: i32 } -> i64
scan-j = if(val_s[@as(usize, @intCast(j))] > pivot)
| then |> scan-j(j: j - 1, pivot): r -> r
| else -> j

// part — one Hoare-ish partition over [i, j]. Returns packed (i, j) at
// exit: case A (pi>pj, no swap) -> (pi, pj); case B (swap then i++/j--)
// recurses and the entry guard returns (pi+1, pj-1) — the C#'s exact
// post-loop values, which qsort's recursion bounds depend on.
pub tor qpart { i: i64, j: i64, pivot: i32 } -> i64
qpart = if(i > j)
| then -> i * 4294967296 + (j + 1)
| else
    |> scan-i(i, pivot): pi
    |> scan-j(j, pivot): pj
    |> if(pi <= pj)
        | then
            |> vswap(a: pi, b: pj): _
            |> qpart(i: pi + 1, j: pj - 1, pivot): r -> r
        | else -> pi * 4294967296 + (pj + 1)

// med3 — median-of-3 as a sorting network: CE(lo,mid), CE(lo,hi),
// CE(mid,hi) on values, unconditional stores, returns the median
// (pivot) as i32. hi > lo is the call-site invariant (hi-lo >= 16).
pub tor med3 { lo: i64, mid: i64, hi: i64 } -> i32
med3 = if(hi > lo)
| then
    |> idv32(v: val_s[@as(usize, @intCast(lo))]): va
    |> idv32(v: val_s[@as(usize, @intCast(mid))]): vb
    |> idv32(v: val_s[@as(usize, @intCast(hi))]): vc
    |> idv32(v: if (va < vb) va else vb): l1
    |> idv32(v: if (va < vb) vb else va): m1
    |> idv32(v: if (l1 < vc) l1 else vc): l2
    |> idv32(v: if (l1 < vc) vc else l1): h1
    |> idv32(v: if (m1 < h1) m1 else h1): m2
    |> idv32(v: if (m1 < h1) h1 else m1): h2
    |> std/grid:stored { val_s[@as(usize, @intCast(lo))]: l2 }
    |> std/grid:stored { val_s[@as(usize, @intCast(mid))]: m2 }
    |> std/grid:stored { val_s[@as(usize, @intCast(hi))]: h2 }
    |> idv32(v: m2): r -> r
| else -> 0

// qsort-small — real recursion on the SMALLER partition (depth <=
// log2 n), returns the LARGER side packed for qsort's tail call.
pub tor qsort-small { lo: i64, hi: i64, pi: i64, pj: i64 } -> i64
qsort-small = if(pj - lo < hi - pi)
| then
    |> qsort(lo, hi: pj): _
    |> packab(a: pi, b: hi): r -> r
| else
    |> qsort(lo: pi, hi): _
    |> packab(a: lo, b: pj): r -> r

// isort — insertion sort over [lo, hi], i from lo+1 (C# `i <= high`).
pub tor isort { i: i64, lo: i64, hi: i64 } -> i64
isort = if(i > hi)
| then -> i
| else
    |> idv32(v: val_s[@as(usize, @intCast(i))]): vv
    |> ishift(j: i - 1, v: vv, lo): _
    |> isort(i: i + 1, lo, hi): r -> r

// ishift — the fused scan+shift: while j >= lo and val[j] > v,
// val[j+1] = val[j], j--; then val[j+1] = v. `and` short-circuits
// (Zig semantics) so val[j] is never read below lo.
pub tor ishift { j: i64, v: i32, lo: i64 } -> i64
ishift = if(j >= lo and val_s[@as(usize, @intCast(j))] > v)
| then
    |> std/grid:stored { val_s[@as(usize, @intCast(j + 1))]: val_s[@as(usize, @intCast(j))] }
    |> ishift(j: j - 1, v, lo): r -> r
| else
    |> std/grid:stored { val_s[@as(usize, @intCast(j + 1))]: v }
    |> idv(v: j): r -> r

// qsort — Sort(values, lo, hi): partition while hi-lo >= 16, else
// insertion-sort the range. Larger side continues via direct
// self-tail-call (the C# while loop); smaller side recurses through
// qsort-small.
pub tor qsort { lo: i64, hi: i64 } -> i64
qsort = if(hi - lo < 16)
| then |> isort(i: lo + 1, lo, hi): r -> r
| else
    |> med3(lo, mid: lo + @divTrunc(hi - lo, 2), hi): pivot
    |> qpart(i: lo, j: hi, pivot): pk
    |> key-i(key: pk): pi
    |> key-j(key: pk): pj
    |> qsort-small(lo, hi, pi, pj): nk
    |> key-i(key: nk): nlo
    |> key-j(key: nk): nhi
    |> qsort(lo: nlo, hi: nhi): r -> r

// rounds — 10 rounds: refill, sort, accumulate checksum.
pub tor rounds { r: i64, acc: i64 } -> i64
rounds = if(r < 10)
| then
    |> refill(i: 0, rd: @as(i32, @intCast(r))): _
    |> qsort(lo: 0, hi: 99999): _
    |> cksum(i: 0, acc): na
    |> rounds(r: r + 1, acc: na): r -> r
| else -> acc

// prepare: seed once.
seed-gen(i: 0, s: 2654435769): _

// run + checksum.
rounds(r: 0, acc: 0): fin
    |> std/io:print.ln("{{ fin:d }}")

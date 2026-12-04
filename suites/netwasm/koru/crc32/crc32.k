// crc32 — NetWasm runtime-performance 'compute' scenario, passes=16
// (run.py SCENARIOS: ('compute', ['crc32', '16'])). Oracle 4183317524 —
// measured by compiling the vendored reference/compute/Program.cs under
// dotnet 9.0.100 on this machine (checksums are toolchain-independent;
// only the tick column is not).
//
// Faithful port of reference/compute/Program.cs class Crc32: table-driven
// CRC-32 (IEEE 802.3, poly 0xEDB88320) over a 1 MiB xorshift32-seeded
// buffer, 16 passes chained — each pass seeds its running value from the
// complement of the previous pass's result:
//   seed:   state ^= state<<13; state ^= state>>17; state ^= state<<5
//           (uint wrap); data[i] = low byte of state; state0 = 0x2545F491
//   table:  c = i; 8x c = (c&1) ? (c>>1)^0xEDB88320 : c>>1
//   pass:   value = ~crc; per byte value = table[(value^data[i])&0xFF]
//           ^ (value>>8); crc = ~value
//   checksum: final crc zero-extended to i64 (the C# `long` return)
//
// Faithfulness differences, stated:
// - i64 lanes hold the u32 values (< 2^32 by construction, same argument
//   as hash_crc32): complements spell `x ^ 0xFFFFFFFF`, the seed's uint
//   shifts mask with `& 4294967295` after << (>> needs none — the lane
//   is never negative).
// - The bit-at-a-time inner loop is spelled verbatim. hash_crc32's header
//   records that Zig's LLVM does NOT idiom-recognize this shape into a
//   table loop (Rust's does) — so this port measures the same ~34-instr/
//   byte emission NetWasm's C# gets through its own backend, not a
//   slicing-by-N shortcut. A slicing variant would be a different
//   algorithm; if one is wanted it lands as a disclosed second arm.
// - Passes/checksum ride std/store + self-call params (register-resident
//   per PERF recipe 6); grids allocate once at declaration, so the timed
//   region allocates nothing — the same property the reference asserts
//   with its GC|0|0 line.
// - No warmup/timing split: the reference's 3 warmups + 15 interleaved
//   runs are the *harness's* job (bench.sh/hyperfine), not the kernel's.
//   The kernel computes the workload once and prints the checksum.

import std/io
import std/grid
import std/store

std/grid:new(data, size: 1048576) { b: 0[u8] }
std/grid:new(tbl, size: 256) { v: 0[i64] }
std/grid:slice(data_s) { data.b }
std/grid:slice(tbl_s) { tbl.v }
std/store:new(st) { s: 0x2545F491[i64] }

// crctap — one bit-at-a-time table step (poly 0xEDB88320).
pub tor crctap { c: i64 } -> i64
crctap = if(c & 1 == 1)
| then -> (c >> 1) ^ 0xEDB88320
| else -> c >> 1

// crc-byte — the workload's inner loop, verbatim:
//   value = table[(value ^ data[i]) & 0xFF] ^ (value >> 8)
// Self-call keeps i/v register-resident; 1 MiB per pass.
pub tor crc-byte { i: i64, v: i64 } -> i64
crc-byte = if(i < 1048576)
| then |> crc-byte(i: i + 1, v: tbl_s[@as(usize, @intCast((v ^ @as(i64, data_s[@as(usize, @intCast(i))])) & 255))] ^ (v >> 8)): r -> r
| else -> v

// prepare: CRC table — 256 entries x 8 bit-steps each.
for(0..256)
! each i |> crctap(c: @as(i64, @intCast(i))): t1
    |> crctap(c: t1): t2 |> crctap(c: t2): t3
    |> crctap(c: t3): t4 |> crctap(c: t4): t5
    |> crctap(c: t5): t6 |> crctap(c: t6): t7
    |> crctap(c: t7): t8
    |> std/grid:stored { tbl_s[@as(usize, @intCast(i))]: t8 }

// prepare: 1 MiB xorshift32 stream, low byte per cell. The three
// shift-xor steps commit in order so each reads the previous write
// (uint semantics: << truncates to 32 bits — the & mask; >> is exact).
for(0..1048576)
! each i
    |> std/store:stored { st.s: st.s ^ ((st.s << 13) & 4294967295) }
    |> std/store:stored { st.s: st.s ^ (st.s >> 17) }
    |> std/store:stored { st.s: st.s ^ ((st.s << 5) & 4294967295) }
    |> std/grid:stored { data_s[@as(usize, @intCast(i))]: @as(u8, @intCast(st.s & 255)) }

// run: 16 chained passes. Each pass complements the carried crc into the
// loop's value and complements the result back — the reference's
// `value = ~crc` / `crc = ~value` pair. The carry is a capture binding,
// NOT a std/store read in call-arg position: probed 2026-11-12, a store
// field read as a tor-call argument inside `! each` sees the
// declaration-time value on every iteration (arg-read probe printed 1,
// not 4) — capture bindings read correctly there (printed 4).
capture { crc: 0[i64] }
! as cp |> for(0..16)
    ! each _ |> crc-byte(i: 0, v: cp.crc ^ 0xFFFFFFFF): fin
        |> captured { crc: fin ^ 0xFFFFFFFF }
| captured res |> std/io:print.ln("{{ res.crc:d }}")

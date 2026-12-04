// crc32_iso — bitwise CRC-32 (poly 0xEDB88320) over 100k LCG bytes,
// 20 identical rounds, total += crc ^ 0xFFFFFFFF per round.
// Faithful port of xu-bench tests/bench/crc32_iso.xu.
//
// Porting-rule notes (both cost real debugging time — emitted Zig showed
// the escaped continuations as SIBLING loops, not arm members):
// - A `|>` continuation joins an arm only when indented DEEPER than the
//   `! each` line AND the first continuation shares the `! each` line.
//   `! each k |> step` then next-line `|> for(...)` at the SAME indent
//   escapes the arm — it becomes a sibling loop running once, silently
//   wrong (no diagnostic). This file's two escaped steps (inner bit-for,
//   grid:stored) produced a deterministic wrong checksum, not an error.
//
// Faithfulness notes:
// - Xu `[]int` -> std/grid of 100000 i64 (flat shape of the C/Rust ports).
// - `x & 0x7FFFFFFF` -> @rem(x, 2147483648): identical for x >= 0 (low
//   31 bits); all operands here are non-negative.
// - `seed & 255` -> @rem(seed, 256); `crc ^ mask32` -> 4294967295 - crc
//   (crc stays < 2^32, so xor-with-all-ones is subtraction).
// - crc-pass carries a dummy `n` param: empty-param value tors invoked
//   as `name()` fail backend emission (pinned: 230_038_empty_param_value_tor_call).
// - The 8-bit inner loop nests inside the byte loop inside the round
//   loop; k and the round counter stash into capture fields (nested
//   for-steps can't see outer `each` bindings — 320_194).
// - crc is loop-carried across bytes via capture field `crc`.
import std/io
import std/grid

std/grid:new(data, size: 100000) { v: 0[i64] }

capture { seed: 123456789[i64], iv: 0[i64] }
! as s |> for(0..100000)
    ! each i |> captured { seed: @rem(s.seed * 1103515245 + 12345, 2147483648), iv: @as(i64, @intCast(i)) }
        |> std/grid:stored { data[@as(usize, @intCast(s.iv))].v: @rem(s.seed, 256) }: _

pub tor bit-step { crc: i64, bit: i64 } -> i64

bit-step = if((crc & 1) != 0)
| then -> ((crc >> 1) & 2147483647) ^ 3988292384
| else -> (crc >> 1) & 2147483647

pub tor crc-pass { rn: i64 } -> i64

crc-pass = capture { crc: 4294967295[i64] }
    ! as b |> for(0..100000)
        ! each k |> captured {
            crc: b.crc + data[@as(usize, @intCast(k))].v - 2 * (b.crc & data[@as(usize, @intCast(k))].v)
        }
            |> for(0..8)
                ! each bit |> bit-step(b.crc, bit: @as(i64, @intCast(bit))): nc
                    |> captured { crc: nc }
    | captured r -> r.crc

capture { tot: 0[i64] }
! as c |> for(0..20)
    ! each r |> crc-pass(rn: @as(i64, @intCast(r))): cr |> captured { tot: c.tot + (4294967295 - cr) }
| captured r2 |> std/io:print.ln("{{ r2.tot:d }}")

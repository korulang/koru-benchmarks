// sieve_primes — sieve of Eratosthenes over [0, 2_000_000], count + sum.
// Faithful port of xu-bench tests/bench/sieve_primes.xu
// (oracle "148933\n142913828922\n").
//
// Faithfulness notes:
// - Xu `[]int` growable vector -> one static std/grid of 2000001 i64,
//   grid:new fills with 1; cells 0 and 1 struck to 0 — same flat shape
//   the C/Rust/Go ports use after growth.
// - Outer loop var p is stashed into capture field `pc` before the inner
//   for (nested for-steps cannot see an outer `each` binding — measured
//   KORU100 this session; capture fields ARE visible, per listops).
// - Prime guard `if is_prime[p]==1` -> zero-trip for-bound via if-expr:
//   composite p computes cnt 0, no stores — same branch, same skipped work.
// - Strike j = p*p, p*p+p, ... while j <= n -> for(0..cnt), j = p*p+t*p,
//   cnt = (n-p*p)/p + 1 — identical mark set and order.
// - p range: `while p*p <= n` -> p <= 1414 -> for(2..1415).
import std/io
import std/grid

std/grid:new(is_prime, size: 2000001) { v: 1[u8] }

std/grid:stored { is_prime[0].v: @as(u8,0), is_prime[1].v: @as(u8,0) }: _

pub tor cnt-of { p: i64 } -> i64

cnt-of = if(is_prime[@as(usize, @intCast(p))].v == @as(u8,1))
| then -> @divTrunc(2000000 - p * p, p) + 1
| else -> 0

capture { pc: 0[i64] }
! as c |> for(2..1415)
    ! each p |> captured { pc: @as(i64, @intCast(p)) }
        |> cnt-of(p: c.pc): cn
        |> for(0..@as(usize, @intCast(cn)))
            ! each t |> std/grid:stored { is_prime[@as(usize, @intCast(c.pc * c.pc + @as(i64, @intCast(t)) * c.pc))].v: @as(u8,0) }: _

capture { cnt: 0[i64], tot: 0[i64] }
! as c2 |> for(2..2000001)
    ! each k |> captured {
        cnt: c2.cnt + @as(i64, @intFromBool(is_prime[@as(usize, @intCast(k))].v == @as(u8,1))),
        tot: c2.tot + if(is_prime[@as(usize, @intCast(k))].v == @as(u8,1)) @as(i64, @intCast(k)) else 0
    }
| captured r |> std/io:print.blk {
    {{ r.cnt:d }}
    {{ r.tot:d }}
}

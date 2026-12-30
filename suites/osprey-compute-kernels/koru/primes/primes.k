// Count primes below 200000 by serial trial division. Test consecutive
// divisors in order, stopping at the first factor or floor(sqrt(n)).
// A double represents every candidate exactly, and even the nearest
// nonsquare in this range has a root more than 0.001 from an integer.
import std/io

pub tor has-factor { n: i64, d: i64, limit: i64 } -> i64

has-factor = if(d > limit)
| then -> 0
| else |> if(@rem(n, d) == 0)
    | then -> 1
    | else |> has-factor(n, d: d + 1, limit): v -> v

// Below 25, the trial range may end before 5. Otherwise the first
// divisors are known constants. Short-circuit on the first factor.
pub tor is-prime { n: i64 } -> i64

is-prime = if(n < 2)
| then -> 0
| else |> if(n < 25)
    | then |> trial(n, d: 2): p -> p
    | else |> if(@rem(n, 2) == 0 or @rem(n, 3) == 0 or @rem(n, 4) == 0 or @rem(n, 5) == 0)
        | then -> 0
        | else |> trial(n, d: 6): p -> p

pub tor trial { n: i64, d: i64 } -> i64
trial = has-factor(n, d, limit: @as(i64, @intFromFloat(@sqrt(@as(f64, @floatFromInt(n)))))): h -> 1 - h

capture { acc: 0[i64] }
! as a |> for(2..200000)
    ! each i |> is-prime(n: @as(i64, @intCast(i))): p |> captured { acc: a.acc + p }
| captured r |> std/io:print.ln("{{ r.acc:d }}")

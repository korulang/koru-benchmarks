import std/io
import std/grid
import std/store

std/grid:new(hp, size: 250000) { v: 0[i64] }

std/store:new(st) { hn: 0[i64], seed: 0[i64], ck: 0[i64], hv: 0[i64], tmp: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// hsiftup — restore heap upward from index c
pub tor hsiftup { c: i64 } -> i64
hsiftup = if(c <= 0)
| then -> 0
| else
    |> idv(v: @divTrunc(c - 1, 2)): p
    |> if(hp[@as(usize, @intCast(p))].v <= hp[@as(usize, @intCast(c))].v)
        | then -> 0
        | else
            |> std/store:stored { st.tmp: hp[@as(usize, @intCast(p))].v }
            |> std/grid:stored { hp[@as(usize, @intCast(p))].v: hp[@as(usize, @intCast(c))].v, hp[@as(usize, @intCast(c))].v: st.tmp }
            |> hsiftup(c: p): q -> q

// hpush — append v at end, sift up
pub tor hpush { v: i64 } -> i64
hpush = idv(v: st.hn): n
    |> std/grid:stored { hp[@as(usize, @intCast(n))].v: v }
    |> std/store:stored { st.hn: n + 1 }
    |> hsiftup(c: n): _
    |> ret0(): _ -> 0

// hsiftdown — restore heap downward from index p
pub tor hsiftdown { p: i64 } -> i64
hsiftdown = idv(v: p * 2 + 1): l
    |> idv(v: p * 2 + 2): r
    |> if(l < st.hn)
        | then
            |> hsd1(p, l, r): _
            |> ret0(): _ -> 0
        | else -> 0

// hsd1 — l < hn: pick smallest of p,l,r; swap if needed
pub tor hsd1 { p: i64, l: i64, r: i64 } -> i64
hsd1 = if(r < st.hn and hp[@as(usize, @intCast(r))].v < hp[@as(usize, @intCast(l))].v)
| then
    |> hsd2(p, l, m: r): _
    |> ret0(): _ -> 0
| else
    |> hsd2(p, l, m: l): _
    |> ret0(): _ -> 0

// hsd2 — compare hp[m] vs hp[p]; swap+siftdown if smaller
pub tor hsd2 { p: i64, l: i64, m: i64 } -> i64
hsd2 = if(hp[@as(usize, @intCast(m))].v < hp[@as(usize, @intCast(p))].v)
| then
    |> std/store:stored { st.tmp: hp[@as(usize, @intCast(p))].v }
    |> std/grid:stored { hp[@as(usize, @intCast(p))].v: hp[@as(usize, @intCast(m))].v, hp[@as(usize, @intCast(m))].v: st.tmp }
    |> hsiftdown(p: m): _
    |> ret0(): _ -> 0
| else -> 0

// hpop — remove min: ret=hp[0], move last to root, sift down; st.hv=ret
pub tor hpop {} -> i64
hpop = idv(v: hp[0].v): rv
    |> idv(v: st.hn - 1): n1
    |> std/grid:stored { hp[0].v: hp[@as(usize, @intCast(n1))].v }
    |> std/store:stored { st.hn: n1, st.hv: rv }
    |> hsiftdown(p: 0): _
    |> ret0(): _ -> 0

// nextseed — LCG step: seed=(seed*1664525+1013904223)%2147483647
pub tor nextseed {} -> i64
nextseed = idv(v: @rem(st.seed * 1664525 + 1013904223, 2147483647)): ns
    |> std/store:stored { st.seed: ns }
    |> ret0(): _ -> 0

// pushn — n LCG pushes
pub tor pushn { n: i64 } -> i64
pushn = if(n <= 0)
| then -> 0
| else
    |> nextseed(): _
    |> hpush(v: st.seed): _
    |> pushn(n: n - 1): q -> q

// popn — n pops, checksum fold
pub tor popn { n: i64 } -> i64
popn = if(n <= 0)
| then -> 0
| else
    |> hpop(): _
    |> idv(v: @rem(st.ck * 31 + st.hv, 1000000007)): nc
    |> std/store:stored { st.ck: nc }
    |> popn(n: n - 1): q -> q

// popall — pop while hn>0
pub tor popall {} -> i64
popall = if(st.hn <= 0)
| then -> 0
| else
    |> hpop(): _
    |> idv(v: @rem(st.ck * 31 + st.hv, 1000000007)): nc
    |> std/store:stored { st.ck: nc }
    |> popall(): q -> q

// main — phase1: 200k push; phase2: 100k pop; phase3: 100k push; phase4: pop all
std/store:stored { st.seed: 123456789 }
|> pushn(n: 200000): _
|> popn(n: 100000): _
|> pushn(n: 100000): _
|> popall(): _
|> std/io:print.ln("{{ st.ck:d }}")

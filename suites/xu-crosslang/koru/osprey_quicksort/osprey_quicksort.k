import std/io
import std/grid
import std/store

std/grid:new(arr, size: 2000) { v: 0[i64] }

std/store:new(st) { tot: 0[i64], w: 0[i64], fi: 0[i64], fj: 0[i64], tmp: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// qsi — advance i while arr[i] < piv (pivot is an array element: terminates)
pub tor qsi { i: i64, piv: i64 } -> i64
qsi = if(arr[@as(usize, @intCast(i))].v < piv)
| then
    |> qsi(i: i + 1, piv): q -> q
| else -> i

// qsj — retreat j while arr[j] > piv
pub tor qsj { j: i64, piv: i64 } -> i64
qsj = if(arr[@as(usize, @intCast(j))].v > piv)
| then
    |> qsj(j: j - 1, piv): q -> q
| else -> j

// qploop — partition body; stores final i,j in st.fi/st.fj
pub tor qploop { lo: i64, hi: i64, i: i64, j: i64, piv: i64 } -> i64
qploop = if(i <= j)
| then
    |> qsi(i, piv): ni
    |> qsj(j, piv): nj
    |> if(ni <= nj)
        | then
            |> std/store:stored { st.tmp: arr[@as(usize, @intCast(ni))].v }
            |> std/grid:stored { arr[@as(usize, @intCast(ni))].v: arr[@as(usize, @intCast(nj))].v, arr[@as(usize, @intCast(nj))].v: st.tmp }
            |> qploop(lo, hi, i: ni + 1, j: nj - 1, piv): q -> q
        | else
            |> qploop(lo, hi, i: ni, j: nj, piv): q -> q
| else
    |> std/store:stored { st.fi: i, st.fj: j }
    |> ret0(): _ -> 0

// qsort — Hoare partition then two recursions
pub tor qsort { lo: i64, hi: i64 } -> i64
qsort = if(lo >= hi)
| then -> 0
| else
    |> idv2(v: arr[@as(usize, @intCast(@divTrunc(lo + hi, 2)))].v): piv
    |> qploop(lo, hi, i: lo, j: hi, piv): _
    |> qrec1(lo, hi): _
    |> ret0(): _ -> 0

pub tor idv2 { v: i64 } -> i64
idv2 -> v

// qrec1 — if lo < fj: qsort(lo, fj); then qrec2
pub tor qrec1 { lo: i64, hi: i64 } -> i64
qrec1 = if(lo < st.fj)
| then
    |> qsort(lo, hi: st.fj): _
    |> qrec2(lo, hi): _
    |> ret0(): _ -> 0
| else
    |> qrec2(lo, hi): _
    |> ret0(): _ -> 0

// qrec2 — if fi < hi: qsort(fi, hi)
pub tor qrec2 { lo: i64, hi: i64 } -> i64
qrec2 = if(st.fi < hi)
| then
    |> qsort(lo: st.fi, hi): _
    |> ret0(): _ -> 0
| else -> 0


// fill — arr[i] = hash_at(seed, i) % 100000
pub tor fill { i: i64, seed: i64 } -> i64
fill = if(i >= 2000)
| then -> 0
| else
    |> idv(v: @rem(@rem((seed + i) * 16807, 2147483647) * 16807, 2147483647)): h
    |> std/grid:stored { arr[@as(usize, @intCast(i))].v: @rem(h, 100000) }
    |> fill(i: i + 1, seed): q -> q

// wsum — weight = (w + arr[i]*(i+1)) % M over sorted arr
pub tor wsum { i: i64 } -> i64
wsum = if(i >= 2000)
| then -> 0
| else
    |> idv(v: @rem(st.w + arr[@as(usize, @intCast(i))].v * (i + 1), 1000000007)): nw
    |> std/store:stored { st.w: nw }
    |> wsum(i: i + 1): q -> q

// round — fill + sort + weight for one round
pub tor round { t: i64 } -> i64
round = fill(i: 0, seed: 1 + t * 131): _
    |> qsort(lo: 0, hi: 1999): _
    |> wsum(i: 0): _
    |> idv(v: @rem(st.tot + st.w, 1000000007)): nt
    |> std/store:stored { st.tot: nt, st.w: 0 }
    |> ret0(): _ -> 0

for(0..8)
! each t |> idv(v: @as(i64, @intCast(t))): ti
        |> round(t: ti): _
| done
std/io:print.ln("{{ st.tot:d }}")

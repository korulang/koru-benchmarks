import std/io
import std/grid
import std/store

std/grid:new(arr, size: 2000) { v: 0[i64] }
std/grid:new(tmp, size: 2000) { v: 0[i64] }

std/store:new(st) { tot: 0[i64], w: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// mcopy — tmp[lo..hi) = arr[lo..hi)
pub tor mcopy { i: i64, hi: i64 } -> i64
mcopy = if(i >= hi)
| then -> 0
| else
    |> std/grid:stored { tmp[@as(usize, @intCast(i))].v: arr[@as(usize, @intCast(i))].v }
    |> mcopy(i: i + 1, hi): q -> q

// mmerge — merge tmp[lo..mid)+tmp[mid..hi) into arr[lo..hi)
pub tor mmerge { lo: i64, mid: i64, hi: i64, i: i64, j: i64, k: i64 } -> i64
mmerge = if(i >= mid and j >= hi)
| then -> 0
| else
    |> if(i < mid and (j >= hi or tmp[@as(usize, @intCast(i))].v <= tmp[@as(usize, @intCast(j))].v))
        | then
            |> std/grid:stored { arr[@as(usize, @intCast(k))].v: tmp[@as(usize, @intCast(i))].v }
            |> mmerge(lo, mid, hi, i: i + 1, j, k: k + 1): q -> q
        | else
            |> std/grid:stored { arr[@as(usize, @intCast(k))].v: tmp[@as(usize, @intCast(j))].v }
            |> mmerge(lo, mid, hi, i, j: j + 1, k: k + 1): q -> q

// msort — top-down merge sort on arr[lo..hi)
pub tor msort { lo: i64, hi: i64 } -> i64
msort = if(hi - lo < 2)
| then -> 0
| else
    |> idv(v: @divTrunc(lo + hi, 2)): mid
    |> msort(lo, hi: mid): _
    |> msort(lo: mid, hi): _
    |> mcopy(i: lo, hi): _
    |> mmerge(lo, mid, hi, i: lo, j: mid, k: lo): _
    |> ret0(): _ -> 0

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
    |> msort(lo: 0, hi: 2000): _
    |> wsum(i: 0): _
    |> idv(v: @rem(st.tot + st.w, 1000000007)): nt
    |> std/store:stored { st.tot: nt, st.w: 0 }
    |> ret0(): _ -> 0

for(0..8)
! each t |> idv(v: @as(i64, @intCast(t))): ti
        |> round(t: ti): _
| done
std/io:print.ln("{{ st.tot:d }}")

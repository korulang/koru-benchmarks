// hbench 05_quicksort, benchmarks/05_quicksort/bench.c (see ../../LICENSE).
import std/io
import std/grid

std/grid:new(data, size: 2000000) { v: 0[u64] }
std/grid:new(stack, size: 128) { lo: 0[i64], hi: 0[i64] }

pub tor word { v: u64 } -> u64
word -> v

pub tor mix { x: u64 } -> u64
mix = word(v: x +% 11400714819323198485): z
    |> word(v: (z ^ (z >> 30)) *% 13787848793156543929): a
    |> word(v: (a ^ (a >> 27)) *% 10723151780598845931): b -> b ^ (b >> 31)

pub tor fill { i: i64, seed: u64 } -> i64
fill = if(i < 2000000)
| then |> mix(x: seed): value
    |> std/grid:stored { data[i].v: value }
    |> fill(i: i + 1, seed: seed +% 11400714819323198485): r -> r
| else -> i

pub tor shift { j: i64, lo: i64, key: u64 } -> i64
shift = if(j > lo and data[j - 1].v > key)
| then |> std/grid:stored { data[j].v: data[j - 1].v }
    |> shift(j: j - 1, lo, key): r -> r
| else |> std/grid:stored { data[j].v: key } -> j

pub tor insertion { lo: i64, hi: i64, i: i64 } -> i64
insertion = if(i <= hi)
| then |> shift(j: i, lo, key: data[i].v): _
    |> insertion(lo, hi, i: i + 1): r -> r
| else -> i

pub tor swap { i: i64, j: i64 } -> i64
swap = word(v: data[i].v): tmp
    |> std/grid:stored { data[i].v: data[j].v, data[j].v: tmp } -> i

pub tor order { i: i64, j: i64 } -> i64
order = if(data[j].v < data[i].v)
| then |> swap(i, j): r -> r
| else -> i

pub tor left { i: i64, pivot: u64 } -> i64
left = if(data[i].v < pivot)
| then |> left(i: i + 1, pivot): r -> r
| else -> i

pub tor right { j: i64, pivot: u64 } -> i64
right = if(data[j].v > pivot)
| then |> right(j: j - 1, pivot): r -> r
| else -> j

pub tor scalar { lo: i64, hi: i64, pivot: u64 } -> i64
scalar = left(i: lo, pivot): i
    |> right(j: hi, pivot): j
    |> if(i < j)
        | then |> swap(i, j): _
            |> scalar(lo: i + 1, hi: j - 1, pivot): r -> r
        | else -> j

// A set bit marks a position where the original Hoare scan would stop.
// Number bits in scan order, including equal keys on both sides.
pub tor lowmask { i: i64, pivot: u64, k: i64, bits: u64 } -> u64
lowmask = if(k < 32)
| then |> lowmask(i, pivot, k: k + 1, bits: bits | (@as(u64, @intFromBool(data[i + k].v >= pivot)) << @as(u6, @intCast(k)))): r -> r
| else -> bits

pub tor highmask { i: i64, pivot: u64, k: i64, bits: u64 } -> u64
highmask = if(k < 32)
| then |> highmask(i, pivot, k: k + 1, bits: bits | (@as(u64, @intFromBool(data[i - k].v <= pivot)) << @as(u6, @intCast(k)))): r -> r
| else -> bits

// Two disjoint blocks of 32 need at least 64 elements, inclusive.
// Take the lowest set bit on each side to preserve the scalar swap order.
// A swap touches only those two positions, so the remaining bits stay valid.
// Advance a block only when exhausted. When the blocks would overlap,
// resume the scalar scans at the first pending stop or the next fresh index.
pub tor blocks { lo: i64, hi: i64, pivot: u64, l: u64, h: u64 } -> i64
blocks = if(hi - lo < 63)
| then |> scalar(lo: if (l == 0) lo else lo + @as(i64, @ctz(l)), hi: if (h == 0) hi else hi - @as(i64, @ctz(h)), pivot): r -> r
| else |> if(l == 0)
    | then |> lowmask(i: lo, pivot, k: 0, bits: 0): lefts
        |> blocks(lo: if (lefts == 0) lo + 32 else lo, hi, pivot, l: lefts, h): r -> r
    | else |> if(h == 0)
        | then |> highmask(i: hi, pivot, k: 0, bits: 0): rights
            |> blocks(lo, hi: if (rights == 0) hi - 32 else hi, pivot, l, h: rights): r -> r
        | else |> swap(i: lo + @as(i64, @ctz(l)), j: hi - @as(i64, @ctz(h))): _
            |> word(v: l & (l - 1)): ls
            |> word(v: h & (h - 1)): hs
            |> blocks(lo: if (ls == 0) lo + 32 else lo, hi: if (hs == 0) hi - 32 else hi, pivot, l: ls, h: hs): r -> r

pub tor partition { lo: i64, hi: i64, pivot: u64 } -> i64
partition = blocks(lo, hi, pivot, l: 0, h: 0): j -> j

// Keep the smaller partition on top, including the right side on ties.
pub tor split { lo: i64, hi: i64, mid: i64, sp: i64 } -> i64
split = order(i: lo, j: mid): _
    |> order(i: lo, j: hi): _
    |> order(i: mid, j: hi): _
    |> partition(lo, hi, pivot: data[mid].v): j
    |> if(j - lo < hi - (j + 1))
        | then |> std/grid:stored { stack[sp].lo: j + 1, stack[sp].hi: hi, stack[sp + 1].lo: lo, stack[sp + 1].hi: j } -> sp + 1
        | else |> std/grid:stored { stack[sp].lo: lo, stack[sp].hi: j, stack[sp + 1].lo: j + 1, stack[sp + 1].hi: hi } -> sp + 1

pub tor process { sp: i64, lo: i64, hi: i64 } -> i64
process = if(hi - lo <= 16)
| then |> insertion(lo, hi, i: lo + 1): _ -> sp - 1
| else |> split(lo, hi, mid: lo + ((hi - lo) >> 1), sp): r -> r

pub tor quicksort { sp: i64 } -> i64
quicksort = if(sp >= 0)
| then |> process(sp, lo: stack[sp].lo, hi: stack[sp].hi): next
    |> quicksort(sp: next): r -> r
| else -> sp

pub tor indexval { v: i64 } -> i64
indexval -> v

pub tor sorted { i: i64 } -> i64
sorted = if(i < 2000000 and data[i - 1].v <= data[i].v)
| then |> sorted(i: i + 1): r -> r
| else |> indexval(v: if (i == 2000000) 1 else 0): r -> r

fill(i: 0, seed: 1311768467463790320): _
std/grid:stored { stack[0].lo: 0, stack[0].hi: 1999999 }
quicksort(sp: 0): _
sorted(i: 1): ok
    |> word(v: data[0].v): first
    |> word(v: data[1000000].v): middle
    |> word(v: data[1999999].v): last
    |> std/io:print.ln("RESULT={{ ok:d }}:{{ first:d }}:{{ middle:d }}:{{ last:d }}")

import std/io
import std/grid

// parallel_mapreduce — serial sim: 64 tasks, each 131072-iter histogram
// into 256 buckets + rolling hash; results slot_hash[tid], ck combine.
// Concurrency not expressed (benchable=false). Shifts lowered to div/rem.
// ACC: 0 tid 1 rng 2 i 3 b 4 bkt 5 val 6 lh 7 packed 8 rtid 9 rlh 10 ck 11 tmp
// HIST[256] hist, SH[64] slot_hash
std/grid:new(HIST, size: 256) { v: 0[i64] }
std/grid:new(SH, size: 64) { v: 0[i64] }
std/grid:new(ACC, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// one task for tid in ACC0 -> SH[tid]=lh

pub tor iters {} -> i64
iters = if(ACC[2].v >= 131072)
| then -> 0
| else
    |> ifseed(): _ -> 0

pub tor ifseed {} -> i64
ifseed = if(ACC[11].v == 0)
| then
    // first iter: rng = (tid+1)*1000003+98765 = tid*1000003+1099078 (no mod needed, <2^31)
    |> std/grid:stored { ACC[1].v: ACC[0].v * 1000003 + 1098768, ACC[11].v: 1 }
    |> iters2(): _ -> 0
| else
    |> iters2(): _ -> 0

pub tor iters2 {} -> i64
iters2 = std/grid:stored { ACC[1].v: @rem(ACC[1].v * 1103515245 + 12345, 2147483648) }
    |> std/grid:stored { ACC[4].v: @rem(@divTrunc(ACC[1].v, 256), 256) }
    |> std/grid:stored { ACC[5].v: 1 + @rem(@divTrunc(ACC[1].v, 65536), 1024) }
    |> std/grid:stored { HIST[@as(usize, @intCast(ACC[4].v))].v: HIST[@as(usize, @intCast(ACC[4].v))].v + ACC[5].v, ACC[2].v: ACC[2].v + 1 }
    |> iters(): _ -> 0

// lh = (lh*131 + hist[b]) % 1000000007 over b<256

pub tor hz1 {} -> i64
hz1 = if(ACC[3].v >= 256)
| then
    |> std/grid:stored { ACC[2].v: 0 }
    |> iters(): _ -> 0
| else
    |> std/grid:stored { HIST[@as(usize, @intCast(ACC[3].v))].v: 0, ACC[3].v: ACC[3].v + 1 }
    |> hz1(): _ -> 0

pub tor histz {} -> i64
histz = std/grid:stored { ACC[3].v: 0, ACC[11].v: 0 }
    |> hz1(): _ -> 0

pub tor h1 {} -> i64
h1 = if(ACC[3].v >= 256)
| then -> 0
| else
    |> std/grid:stored { ACC[6].v: @rem(ACC[6].v * 131 + HIST[@as(usize, @intCast(ACC[3].v))].v, 1000000007) }
    |> std/grid:stored { ACC[3].v: ACC[3].v + 1 }
    |> h1(): _ -> 0

pub tor hash1 {} -> i64
hash1 = std/grid:stored { ACC[3].v: 0 }
    |> h1(): _ -> 0

pub tor next {} -> i64
next = if(ACC[0].v >= 63)
| then -> 0
| else
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> dtask(): _
    |> next(): _ -> 0

// ck combine over tid 0..63 — reuse ACC0 as index, ACC10=ck

pub tor dtask {} -> i64
dtask = std/grid:stored { ACC[1].v: ACC[0].v, ACC[2].v: 0 }
    |> histz(): _
    |> std/grid:stored { ACC[6].v: ACC[0].v + 1 }
    |> hash1(): _
    |> std/grid:stored { SH[@as(usize, @intCast(ACC[0].v))].v: ACC[6].v }
    |> ret0(): _ -> 0

// zero hist then 131072 iters

pub tor ckloop {} -> i64
ckloop = if(ACC[0].v >= 64)
| then -> 0
| else
    |> std/grid:stored { ACC[10].v: @rem(ACC[10].v * 31 + SH[@as(usize, @intCast(ACC[0].v))].v, 1000000007), ACC[0].v: ACC[0].v + 1 }
    |> ckloop(): _ -> 0

pub tor fin {} -> i64
fin = std/io:print.ln("{{ 8388608:d }}")
    |> std/io:print.ln("{{ ACC[10].v:d }}")
    |> ret0(): _ -> 0

// entry: ACC0=0 tid start, ACC10=0 ck
std/grid:stored { ACC[0].v: 0, ACC[10].v: 0 }
|> dtask(): _
|> next(): _
|> std/grid:stored { ACC[0].v: 0 }
|> ckloop(): _
|> fin(): _

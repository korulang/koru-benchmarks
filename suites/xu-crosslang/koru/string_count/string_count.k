import std/io
import std/grid
import std/store

std/grid:new(pool, size: 1024) { v: 0[i64] }   // 32 strings x stride 32
std/grid:new(cnt, size: 64) { v: 0[i64] }      // cnt[si*2]=#a, cnt[si*2+1]=#b
std/store:new(st) { state: 1[i64], tot: 0[i64], tmp: 0[i64], tmp2: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// poolstr — fill pool[si*32..+n), count 'a'/'b' into cnt[si*2/+1]
pub tor poolstr { si: i64 } -> i64
poolstr = idv(v: 8 + @rem(si, 24)): n
    |> pfill(si, n, j: 0, ca: 0, cb: 0): _
    |> std/grid:stored { cnt[@as(usize, @intCast(si * 2))].v: st.tmp, cnt[@as(usize, @intCast(si * 2 + 1))].v: st.tmp2 }
    |> ret0(): _ -> 0

// pfill — per-byte: store byte, accumulate counts in st.tmp/tmp2
pub tor pfill { si: i64, n: i64, j: i64, ca: i64, cb: i64 } -> i64
pfill = if(j >= n)
| then
    |> std/store:stored { st.tmp: ca, st.tmp2: cb }
    |> ret0(): _ -> 0
| else
    |> idv(v: 97 + @rem(j + si, 3)): b
    |> std/grid:stored { pool[@as(usize, @intCast(si * 32 + j))].v: b }
    |> pfill(si, n, j: j + 1, ca: ca + @as(i64, @intFromBool(b == 97)), cb: cb + @as(i64, @intFromBool(b == 98))): q -> q

// main — build pool, then 1M LCG draws
pub tor poolbuild {} -> i64
poolbuild = for(0..32)
! each si0 |> poolstr(si: @as(i64, @intCast(si0))): _
| done
    |> ret0(): _ -> 0

pub tor drawloop {} -> i64
drawloop = for(0..1000000)
! each _ |> drawstep(): _
| done
    |> ret0(): _ -> 0

pub tor mainflow {} -> i64
mainflow = poolbuild(): _
    |> drawloop(): _
    |> std/io:print.ln("{{ st.tot:d }}")
    |> ret0(): _ -> 0

// drawstep — one LCG draw + count lookup
pub tor drawstep {} -> i64
drawstep = idv(v: @rem(st.state * 1103515245 + 12345, 2147483648)): ns
    |> std/store:stored { st.state: ns }
    |> idv(v: @rem(@divTrunc(ns, 65536), 32)): idx
    |> idv(v: @rem(@divTrunc(ns, 256), 2)): flag
    |> idv(v: st.tot + cnt[@as(usize, @intCast(idx * 2 + flag))].v): nt
    |> std/store:stored { st.tot: nt }
    |> ret0(): _ -> 0

mainflow(): _

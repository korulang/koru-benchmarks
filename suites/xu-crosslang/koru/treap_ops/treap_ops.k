import std/io
import std/grid

std/grid:new(KEY, size: 131072) { v: 0[i64] }
std/grid:new(PRI, size: 131072) { v: 0[i64] }
std/grid:new(LEFT, size: 131072) { v: 0[i64] }
std/grid:new(RIGHT, size: 131072) { v: 0[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=rng 1=step 2=op 3=k 4=hits 5=ck 6=size 7=free_head 8=root 9=next_idx 10=u 11=tmp 12=sp_l 13=sp_r 14=sp2_l 15=sp2_r

// alloc_node{k,p} -> idx (uses free_head or next_idx)
pub tor allocn { k: i64, p: i64 } -> i64
allocn = if(ST[7].v != -1)
| then
    |> idv(v: ST[7].v): idx
    |> idv(v: LEFT[@as(usize, @intCast(idx))].v): nf
    |> std/grid:stored { ST[7].v: nf, KEY[@as(usize, @intCast(idx))].v: k, PRI[@as(usize, @intCast(idx))].v: p, LEFT[@as(usize, @intCast(idx))].v: -1, RIGHT[@as(usize, @intCast(idx))].v: -1 }
    |> ret0(): _ -> idx
| else
    |> idv(v: ST[9].v): idx
    |> std/grid:stored { ST[9].v: idx + 1, KEY[@as(usize, @intCast(idx))].v: k, PRI[@as(usize, @intCast(idx))].v: p, LEFT[@as(usize, @intCast(idx))].v: -1, RIGHT[@as(usize, @intCast(idx))].v: -1 }
    |> ret0(): _ -> idx

pub tor freen { idx: i64 } -> i64
freen = idv(v: ST[7].v): fh
    |> std/grid:stored { LEFT[@as(usize, @intCast(idx))].v: fh, RIGHT[@as(usize, @intCast(idx))].v: -1, ST[7].v: idx }
    |> ret0(): _ -> 0

// split{u,k} -> returns l in produce, stores r in ST[15]
pub tor split { u: i64, k: i64 } -> i64
split = if(u == -1)
| then
    |> std/grid:stored { ST[15].v: -1 }
    |> ret0(): _ -> -1
| else
    |> idv(v: KEY[@as(usize, @intCast(u))].v): ku
    |> ifsp1(u, k, ku): r -> r

pub tor ifsp1 { u: i64, k: i64, ku: i64 } -> i64
ifsp1 = if(ku < k)
| then
    // p = split(right[u], k); right[u]=p.l; return {u, p.r}
    |> idv(v: RIGHT[@as(usize, @intCast(u))].v): ru
    |> split(u: ru, k): pl
    |> std/grid:stored { RIGHT[@as(usize, @intCast(u))].v: pl }
    // p.r is in ST[15] — need to preserve: newr = ST[15], then return u, store ST[15]=newr
    |> idv(v: ST[15].v): nr
    |> std/grid:stored { ST[15].v: nr }
    |> ret0(): _ -> u
| else
    // p = split(left[u], k); left[u]=p.r; return {p.l, u}
    |> idv(v: LEFT[@as(usize, @intCast(u))].v): lu
    |> split(u: lu, k): pl
    // pl is p.l; p.r was stored ST[15] — but we just overwrote? split stores its r in ST[15]; now set left[u]=ST[15], return pl, store ST[15]=u
    |> idv(v: ST[15].v): pr
    |> std/grid:stored { LEFT[@as(usize, @intCast(u))].v: pr, ST[15].v: u }
    |> ret0(): _ -> pl

// merge{a,b} -> root
pub tor merge { a: i64, b: i64 } -> i64
merge = if(a == -1)
| then -> b
| else
    |> ifmg1(a, b): r -> r

pub tor ifmg1 { a: i64, b: i64 } -> i64
ifmg1 = if(b == -1)
| then -> a
| else
    |> idv(v: PRI[@as(usize, @intCast(a))].v): pa
    |> idv(v: PRI[@as(usize, @intCast(b))].v): pb
    |> ifmg2(a, b, pa, pb): r -> r

pub tor ifmg2 { a: i64, b: i64, pa: i64, pb: i64 } -> i64
ifmg2 = if(pa > pb)
| then
    // right[a] = merge(right[a], b); return a
    |> idv(v: RIGHT[@as(usize, @intCast(a))].v): ra
    |> merge(a: ra, b): nr
    |> std/grid:stored { RIGHT[@as(usize, @intCast(a))].v: nr }
    |> ret0(): _ -> a
| else
    // left[b] = merge(a, left[b]); return b
    |> idv(v: LEFT[@as(usize, @intCast(b))].v): lb
    |> merge(a, b: lb): nl
    |> std/grid:stored { LEFT[@as(usize, @intCast(b))].v: nl }
    |> ret0(): _ -> b

// contains{u,k} -> 1/0 via ST[11]
pub tor cont { u: i64, k: i64 } -> i64
cont = if(u == -1)
| then
    |> std/grid:stored { ST[11].v: 0 }
    |> ret0(): _ -> 0
| else
    |> idv(v: KEY[@as(usize, @intCast(u))].v): ku
    |> ifct1(u, k, ku): _
    |> ret0(): _ -> 0

pub tor ifct1 { u: i64, k: i64, ku: i64 } -> i64
ifct1 = if(k == ku)
| then
    |> std/grid:stored { ST[11].v: 1 }
    |> ret0(): _ -> 0
| else
    |> ifct2(u, k, ku): _
    |> ret0(): _ -> 0

pub tor ifct2 { u: i64, k: i64, ku: i64 } -> i64
ifct2 = if(k < ku)
| then
    |> idv(v: LEFT[@as(usize, @intCast(u))].v): nu
    |> cont(u: nu, k): r -> r
| else
    |> idv(v: RIGHT[@as(usize, @intCast(u))].v): nu
    |> cont(u: nu, k): r -> r

// insert{k,p}: if !contains -> split, alloc, merge x2
pub tor insert { k: i64, p: i64 } -> i64
insert = std/grid:stored { ST[11].v: 0 }
    |> cont(u: ST[8].v, k): _
    |> ifins1(k, p): _
    |> ret0(): _ -> 0

pub tor ifins1 { k: i64, p: i64 } -> i64
ifins1 = if(ST[11].v == 1)
| then
    |> ret0(): _ -> 0
| else
    // sp = split(root, k): spl=ret, spr=ST[15]
    |> split(u: ST[8].v, k): spl
    |> idv(v: ST[15].v): spr
    |> std/grid:stored { ST[12].v: spl, ST[13].v: spr }
    // n = alloc_node(k,p)
    |> allocn(k, p): n
    // m1 = merge(spl, n); root = merge(m1, spr)
    |> merge(a: ST[12].v, b: n): m1
    |> merge(a: m1, b: ST[13].v): nr
    |> std/grid:stored { ST[8].v: nr, ST[6].v: ST[6].v + 1 }
    |> ret0(): _ -> 0

// erase{k}: sp1=split(root,k); sp2=split(sp1.r,k+1); free sp2.l if!=-1; root=merge(sp1.l,sp2.r)
pub tor erase { k: i64 } -> i64
erase = split(u: ST[8].v, k): l1
    |> idv(v: ST[15].v): r1
    |> std/grid:stored { ST[12].v: l1, ST[13].v: r1 }
    // sp2 = split(r1, k+1)
    |> split(u: r1, k: k + 1): l2
    |> idv(v: ST[15].v): r2
    |> std/grid:stored { ST[14].v: l2, ST[15].v: r2 }
    |> ifer1(k): _
    |> ret0(): _ -> 0

pub tor ifer1 { k: i64 } -> i64
ifer1 = if(ST[14].v != -1)
| then
    |> freen(idx: ST[14].v): _
    |> std/grid:stored { ST[6].v: ST[6].v - 1 }
    |> ifer2(): _
    |> ret0(): _ -> 0
| else
    |> ifer2(): _
    |> ret0(): _ -> 0

pub tor ifer2 {} -> i64
ifer2 = merge(a: ST[12].v, b: ST[15].v): nr
    |> std/grid:stored { ST[8].v: nr }
    |> ret0(): _ -> 0

// driver{step}: rng LCG, op=rng%10, k=rng%40000
pub tor drv { step: i64 } -> i64
drv = if(step >= 120000)
| then -> 0
| else
    |> idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r1
    |> std/grid:stored { ST[0].v: r1, ST[2].v: @rem(r1, 10) }
    |> idv(v: (r1 * 1103515245 + 12345) & 2147483647): r2
    |> std/grid:stored { ST[0].v: r2, ST[3].v: @rem(r2, 40000) }
    |> ifd1(step): _
    |> drv(step: step + 1): r -> r

pub tor ifd1 { step: i64 } -> i64
ifd1 = if(ST[2].v < 4)
| then
    // insert: rng third draw = priority
    |> idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r3
    |> std/grid:stored { ST[0].v: r3 }
    |> insert(k: ST[3].v, p: r3): _
    |> ret0(): _ -> 0
| else
    |> ifd2(step): _
    |> ret0(): _ -> 0

pub tor ifd2 { step: i64 } -> i64
ifd2 = if(ST[2].v < 6)
| then
    |> erase(k: ST[3].v): _
    |> ret0(): _ -> 0
| else
    // contains -> hits/ck
    |> std/grid:stored { ST[11].v: 0 }
    |> cont(u: ST[8].v, k: ST[3].v): _
    |> ifd3(step): _
    |> ret0(): _ -> 0

pub tor ifd3 { step: i64 } -> i64
ifd3 = if(ST[11].v == 1)
| then
    |> std/grid:stored { ST[4].v: ST[4].v + 1 }
    |> idv(v: @rem(ST[5].v * 131 + ST[3].v + 1, 1000000007)): nc
    |> std/grid:stored { ST[5].v: nc }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

std/grid:stored { ST[0].v: 123456789, ST[7].v: -1, ST[8].v: -1, ST[6].v: 0 }
|> drv(step: 0): _
|> std/io:print.ln("{{ ST[4].v:d }}")
|> std/io:print.ln("{{ ST[5].v:d }}")
|> std/io:print.ln("{{ ST[6].v:d }}")

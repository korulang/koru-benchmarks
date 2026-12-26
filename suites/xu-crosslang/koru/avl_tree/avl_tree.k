import std/io
import std/grid

std/grid:new(KEYS, size: 100000) { v: 0[i64] }
std/grid:new(VALS, size: 100000) { v: 0[i64] }
std/grid:new(HEI, size: 100000) { v: 0[i64] }
std/grid:new(LEFT, size: 100000) { v: -1[i64] }
std/grid:new(RIGHT, size: 100000) { v: -1[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=seed 1=i 2=ck 3=count 4=root 5=tmp 6=tmp2 7=tmp3 8=tmp4 9=cur(search) 10=val 11=sactive

// get_h{idx} -> height or 0
pub tor geth { idx: i64 } -> i64
geth = if(idx == -1)
| then -> 0
| else
    |> idv(v: HEI[@as(usize, @intCast(idx))].v): h -> h

// upd{idx}: heights[idx]=1+max(hl,hr)
pub tor upd { idx: i64 } -> i64
upd = idv(v: LEFT[@as(usize, @intCast(idx))].v): l
    |> geth(idx: l): hl
    |> idv(v: RIGHT[@as(usize, @intCast(idx))].v): r
    |> geth(idx: r): hr
    |> ifup1(idx, hl, hr): _
    |> ret0(): _ -> 0

pub tor ifup1 { idx: i64, hl: i64, hr: i64 } -> i64
ifup1 = if(hl > hr)
| then
    |> std/grid:stored { HEI[@as(usize, @intCast(idx))].v: hl + 1 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { HEI[@as(usize, @intCast(idx))].v: hr + 1 }
    |> ret0(): _ -> 0

// bf{idx} -> hl-hr
pub tor bf { idx: i64 } -> i64
bf = idv(v: LEFT[@as(usize, @intCast(idx))].v): l
    |> geth(idx: l): hl
    |> idv(v: RIGHT[@as(usize, @intCast(idx))].v): r
    |> geth(idx: r): hr
    |> idv(v: hl - hr): b -> b

// rot_r{y} -> new root x
pub tor rotr { y: i64 } -> i64
rotr = idv(v: LEFT[@as(usize, @intCast(y))].v): x
    |> idv(v: RIGHT[@as(usize, @intCast(x))].v): t2
    |> std/grid:stored { RIGHT[@as(usize, @intCast(x))].v: y, LEFT[@as(usize, @intCast(y))].v: t2 }
    |> upd(idx: y): _
    |> upd(idx: x): _
    |> ret0(): _ -> x

// rot_l{x} -> new root y
pub tor rotl { x: i64 } -> i64
rotl = idv(v: RIGHT[@as(usize, @intCast(x))].v): y
    |> idv(v: LEFT[@as(usize, @intCast(y))].v): t2
    |> std/grid:stored { LEFT[@as(usize, @intCast(y))].v: x, RIGHT[@as(usize, @intCast(x))].v: t2 }
    |> upd(idx: x): _
    |> upd(idx: y): _
    |> ret0(): _ -> y

// ins{idx,k,v} -> new subtree root
pub tor ins { idx: i64, k: i64, v: i64 } -> i64
ins = if(idx == -1)
| then
    // nid = count; count++; set fields; return nid
    |> idv(v: ST[3].v): nid
    |> std/grid:stored { ST[3].v: nid + 1, KEYS[@as(usize, @intCast(nid))].v: k, VALS[@as(usize, @intCast(nid))].v: v, HEI[@as(usize, @intCast(nid))].v: 1, LEFT[@as(usize, @intCast(nid))].v: -1, RIGHT[@as(usize, @intCast(nid))].v: -1 }
    |> ret0(): _ -> nid
| else
    |> idv(v: KEYS[@as(usize, @intCast(idx))].v): ki
    |> ifi1(idx, k, v, ki): r -> r

pub tor ifi1 { idx: i64, k: i64, v: i64, ki: i64 } -> i64
ifi1 = if(k < ki)
| then
    // lefts[idx] = ins(lefts[idx],k,v)
    |> idv(v: LEFT[@as(usize, @intCast(idx))].v): li
    |> ins(idx: li, k, v): nl
    |> std/grid:stored { LEFT[@as(usize, @intCast(idx))].v: nl }
    |> ifi2(idx, k, v): r -> r
| else
    |> ifi1b(idx, k, v, ki): r -> r

pub tor ifi1b { idx: i64, k: i64, v: i64, ki: i64 } -> i64
ifi1b = if(k > ki)
| then
    |> idv(v: RIGHT[@as(usize, @intCast(idx))].v): ri
    |> ins(idx: ri, k, v): nr
    |> std/grid:stored { RIGHT[@as(usize, @intCast(idx))].v: nr }
    |> ifi2(idx, k, v): r -> r
| else
    // equal: vals[idx]=v; return idx (no upd/rot — Xu returns early)
    |> std/grid:stored { VALS[@as(usize, @intCast(idx))].v: v }
    |> ret0(): _ -> idx

// after child insert: upd, bf, rotation cases -> returns subtree root
pub tor ifi2 { idx: i64, k: i64, v: i64 } -> i64
ifi2 = upd(idx): _
    |> bf(idx): b
    |> ifi3(idx, k, b): r -> r

pub tor ifi3 { idx: i64, k: i64, b: i64 } -> i64
ifi3 = if(b > 1)
| then
    // LL or LR: compare k vs keys[lefts[idx]]
    |> idv(v: LEFT[@as(usize, @intCast(idx))].v): li
    |> idv(v: KEYS[@as(usize, @intCast(li))].v): lk
    |> ifi4(idx, k, lk): r -> r
| else
    |> ifi3b(idx, k, b): r -> r

// b>1: k<lk -> LL rotr; k>lk -> LR: rotl(left) then rotr
pub tor ifi4 { idx: i64, k: i64, lk: i64 } -> i64
ifi4 = if(k < lk)
| then
    |> rotr(y: idx): r -> r
| else
    |> idv(v: LEFT[@as(usize, @intCast(idx))].v): li
    |> rotl(x: li): nl
    |> std/grid:stored { LEFT[@as(usize, @intCast(idx))].v: nl }
    |> rotr(y: idx): r -> r

pub tor ifi3b { idx: i64, k: i64, b: i64 } -> i64
ifi3b = if(b < -1)
| then
    // RR or RL: compare k vs keys[rights[idx]]
    |> idv(v: RIGHT[@as(usize, @intCast(idx))].v): ri
    |> idv(v: KEYS[@as(usize, @intCast(ri))].v): rk
    |> ifi5(idx, k, rk): r -> r
| else
    |> ret0(): _ -> idx

// b<-1: k>rk -> RR rotl; k<rk -> RL: rotr(right) then rotl
pub tor ifi5 { idx: i64, k: i64, rk: i64 } -> i64
ifi5 = if(k > rk)
| then
    |> rotl(x: idx): r -> r
| else
    |> idv(v: RIGHT[@as(usize, @intCast(idx))].v): ri
    |> rotr(y: ri): nr
    |> std/grid:stored { RIGHT[@as(usize, @intCast(idx))].v: nr }
    |> rotl(x: idx): r -> r

// search{key} -> val or 0, counted descent via ST[9]/ST[11]
pub tor srch { key: i64 } -> i64
srch = for(0..32, keep: ST[11].v == 1)
! each _ |> sstep(key): _
| done
    |> idv(v: ST[10].v): rr -> rr

pub tor sstep { key: i64 } -> i64
sstep = idv(v: ST[9].v): cur
    |> snode(key, cur): _
    |> ret0(): _ -> 0

pub tor snode { key: i64, cur: i64 } -> i64
snode = if(cur == -1)
| then
    |> std/grid:stored { ST[10].v: 0, ST[11].v: 0 }
    |> ret0(): _ -> 0
| else
    |> idv(v: KEYS[@as(usize, @intCast(cur))].v): ki
    |> skey(key, cur, ki): _
    |> ret0(): _ -> 0

pub tor skey { key: i64, cur: i64, ki: i64 } -> i64
skey = if(key == ki)
| then
    |> idv(v: VALS[@as(usize, @intCast(cur))].v): r
    |> std/grid:stored { ST[10].v: r, ST[11].v: 0 }
    |> ret0(): _ -> 0
| else
    |> scmp(key, cur, ki): _
    |> ret0(): _ -> 0

pub tor scmp { key: i64, cur: i64, ki: i64 } -> i64
scmp = if(key < ki)
| then
    |> idv(v: LEFT[@as(usize, @intCast(cur))].v): nc
    |> std/grid:stored { ST[9].v: nc }
    |> ret0(): _ -> 0
| else
    |> idv(v: RIGHT[@as(usize, @intCast(cur))].v): nc
    |> std/grid:stored { ST[9].v: nc }
    |> ret0(): _ -> 0

// drivers: 80k inserts then 300k searches
pub tor insloop { i: i64 } -> i64
insloop = if(i >= 80000)
| then -> 0
| else
    |> idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): ns
    |> std/grid:stored { ST[0].v: ns, ST[1].v: i }
    |> idv(v: @rem(ns, 200000)): k
    |> idv(v: (i * 3 + 7) & 2147483647): v
    // root = ins(root,k,v)
    |> ins(idx: ST[4].v, k, v): nr
    |> std/grid:stored { ST[4].v: nr }
    |> insloop(i: i + 1): r -> r

pub tor srloop { i: i64 } -> i64
srloop = if(i >= 300000)
| then -> 0
| else
    |> idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): ns
    |> std/grid:stored { ST[0].v: ns }
    |> idv(v: @rem(ns, 200000)): k
    |> std/grid:stored { ST[9].v: ST[4].v, ST[10].v: 0, ST[11].v: 1 }
    |> srch(key: k): val
    |> idv(v: @rem(ST[2].v * 31 + val, 1000000007)): nc
    |> std/grid:stored { ST[2].v: nc }
    |> srloop(i: i + 1): r -> r

std/grid:stored { ST[0].v: 123456789, ST[3].v: 0, ST[4].v: -1 }
|> insloop(i: 0): _
|> srloop(i: 0): _
|> std/io:print.ln("{{ ST[2].v:d }}")

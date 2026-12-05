import std/io
import std/grid

std/grid:new(NK, size: 1000) { v: 0[i64] }
std/grid:new(NV, size: 1000) { v: 0[i64] }
std/grid:new(NP, size: 1000) { v: 0[i64] }
std/grid:new(NN, size: 1000) { v: 0[i64] }
std/grid:new(TB, size: 3000) { v: 0[i64] }
std/grid:new(ST, size: 12) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=head 1=tail 2=count 3=seed 4=i 5=checksum 6=key 7=val 8=idx 9=old_idx 10=tmp 11=tmp2
// init: head=-1 tail=-1 count=0 table=-1, nodes key=-1
pub tor lruinit { i: i64 } -> i64
lruinit = if(i >= 3000)
| then -> 0
| else
    |> std/grid:stored { TB[@as(usize, @intCast(i))].v: -1 }
    |> lruinit(i: i + 1): r -> r

pub tor ninit { i: i64 } -> i64
ninit = if(i >= 1000)
| then -> 0
| else
    |> std/grid:stored { NK[@as(usize, @intCast(i))].v: -1, NV[@as(usize, @intCast(i))].v: 0, NP[@as(usize, @intCast(i))].v: -1, NN[@as(usize, @intCast(i))].v: -1 }
    |> ninit(i: i + 1): r -> r

// remove_node{idx}: unlink
pub tor remv { idx: i64 } -> i64
remv = idv(v: NP[@as(usize, @intCast(idx))].v): p
    |> idv(v: NN[@as(usize, @intCast(idx))].v): n
    |> std/grid:stored { ST[10].v: p, ST[11].v: n }
    |> ifrp(p): _
    |> ifrn(n): _
    |> ret0(): _ -> 0

pub tor ifrp { p: i64 } -> i64
ifrp = if(p >= 0)
| then
    |> idv(v: ST[11].v): n
    |> std/grid:stored { NN[@as(usize, @intCast(p))].v: n }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[0].v: ST[11].v }
    |> ret0(): _ -> 0

pub tor ifrn { n: i64 } -> i64
ifrn = if(n >= 0)
| then
    |> idv(v: ST[10].v): p
    |> std/grid:stored { NP[@as(usize, @intCast(n))].v: p }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[1].v: ST[10].v }
    |> ret0(): _ -> 0

// push_front{idx}: node to head
pub tor pfront { idx: i64 } -> i64
pfront = idv(v: ST[0].v): h
    |> std/grid:stored { NP[@as(usize, @intCast(idx))].v: -1, NN[@as(usize, @intCast(idx))].v: h }
    |> ifph(h, idx): _
    |> ifpt(idx): _
    |> ret0(): _ -> 0

pub tor ifph { h: i64, idx: i64 } -> i64
ifph = if(h >= 0)
| then
    |> std/grid:stored { NP[@as(usize, @intCast(h))].v: idx }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifpt { idx: i64 } -> i64
ifpt = std/grid:stored { ST[0].v: idx }
    |> ifpt2(idx): _
    |> ret0(): _ -> 0

pub tor ifpt2 { idx: i64 } -> i64
ifpt2 = if(ST[1].v < 0)
| then
    |> std/grid:stored { ST[1].v: idx }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// put{key,val}: returns val
pub tor put { key: i64, val: i64 } -> i64
put = idv(v: TB[@as(usize, @intCast(key))].v): oi
    |> std/grid:stored { ST[9].v: oi }
    |> ifpu1(key, val): _
    |> ret0(): _ -> val

pub tor ifpu1 { key: i64, val: i64 } -> i64
ifpu1 = if(ST[9].v >= 0)
| then
    // existing: update val, move to front
    |> std/grid:stored { NV[@as(usize, @intCast(ST[9].v))].v: val }
    |> remv(idx: ST[9].v): _
    |> pfront(idx: ST[9].v): _
    |> ret0(): _ -> 0
| else
    |> ifpu2(key, val): _
    |> ret0(): _ -> 0

pub tor ifpu2 { key: i64, val: i64 } -> i64
ifpu2 = if(ST[2].v < 1000)
| then
    // idx = count; count++
    |> idv(v: ST[2].v): idx
    |> std/grid:stored { ST[2].v: ST[2].v + 1, ST[8].v: idx }
    |> ifpu3(key, val): _
    |> ret0(): _ -> 0
| else
    // evict tail
    |> idv(v: ST[1].v): idx
    |> std/grid:stored { ST[8].v: idx }
    |> idv(v: NK[@as(usize, @intCast(idx))].v): ok
    |> std/grid:stored { TB[@as(usize, @intCast(ok))].v: -1 }
    |> remv(idx): _
    |> ifpu3(key, val): _
    |> ret0(): _ -> 0

pub tor ifpu3 { key: i64, val: i64 } -> i64
ifpu3 = idv(v: ST[8].v): idx
    |> std/grid:stored { NK[@as(usize, @intCast(idx))].v: key, NV[@as(usize, @intCast(idx))].v: val, TB[@as(usize, @intCast(key))].v: idx }
    |> pfront(idx): _
    |> ret0(): _ -> 0

// get{key}: returns val or -1
pub tor get { key: i64 } -> i64
get = idv(v: TB[@as(usize, @intCast(key))].v): idx
    |> ifge1(key, idx): _
    |> ret0(): _ -> -1

pub tor ifge1 { key: i64, idx: i64 } -> i64
ifge1 = if(idx < 0)
| then -> -1
| else
    |> remv(idx): _
    |> pfront(idx): _
    |> idv(v: NV[@as(usize, @intCast(idx))].v): r -> r

// driver{i}: seed LCG, key=seed%3000 val=seed%1000000, even->put else get
pub tor drv { i: i64 } -> i64
drv = if(i >= 2500000)
| then -> 0
| else
    |> idv(v: @rem(ST[3].v * 1664525 + 1013904223, 2147483647)): ns
    |> std/grid:stored { ST[3].v: ns, ST[6].v: @rem(ns, 3000), ST[7].v: @rem(ns, 1000000) }
    |> ifdv(ns): _
    |> drv(i: i + 1): r -> r

pub tor ifdv { ns: i64 } -> i64
ifdv = if((ns & 1) == 0)
| then
    |> put(key: ST[6].v, val: ST[7].v): res
    |> idv(v: @rem(ST[5].v * 33 + res, 1000000007)): nc
    |> std/grid:stored { ST[5].v: nc }
    |> ret0(): _ -> 0
| else
    |> get(key: ST[6].v): res
    |> idv(v: @rem(ST[5].v * 33 + res, 1000000007)): nc
    |> std/grid:stored { ST[5].v: nc }
    |> ret0(): _ -> 0

std/grid:stored { ST[0].v: -1, ST[1].v: -1, ST[2].v: 0, ST[3].v: 123456789 }
|> lruinit(i: 0): _
|> ninit(i: 0): _
|> drv(i: 0): _
|> std/io:print.ln("{{ ST[5].v:d }}")

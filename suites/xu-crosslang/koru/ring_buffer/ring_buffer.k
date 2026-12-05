import std/io
import std/grid

std/grid:new(BUF, size: 2048) { v: 0[i64] }
std/grid:new(ST, size: 5) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// ST: 0=seed 1=head 2=tail 3=count 4=checksum
std/grid:stored { ST[0].v: 123456789, ST[4].v: 0 }

pub tor drv { i: i64 } -> i64
drv = if(i >= 5000000)
| then -> 0
| else
    |> step(i): _
    |> drv(i: i + 1): r -> r

pub tor step { i: i64 } -> i64
step = idvi(v: ST[0].v * 1664525 + 1013904223): raw
    |> idvi(v: @rem(raw, 2147483647)): seed
    |> std/grid:stored { ST[0].v: seed }
    |> idvi(v: @rem(seed, 4)): op
    |> dispatch(op, seed): _
    |> ret0(): _ -> 0

pub tor dispatch { op: i64, seed: i64 } -> i64
dispatch = if(op == 0)
| then
    |> pback(v: seed): _
    |> ret0(): _ -> 0
| else
    |> if2(op, seed): _
    |> ret0(): _ -> 0

pub tor if2 { op: i64, seed: i64 } -> i64
if2 = if(op == 1)
| then
    |> pfront(v: seed): _
    |> ret0(): _ -> 0
| else
    |> if3(op, seed): _
    |> ret0(): _ -> 0

pub tor if3 { op: i64, seed: i64 } -> i64
if3 = if(op == 2)
| then
    |> popf(d: 0): _
    |> ret0(): _ -> 0
| else
    |> popb(d: 0): _
    |> ret0(): _ -> 0

pub tor pback { v: i64 } -> i64
pback = std/grid:stored { BUF[@as(usize, @intCast(ST[2].v))].v: v, ST[2].v: (ST[2].v + 1) & 2047, ST[3].v: ST[3].v + 1 }
    |> ret0(): _ -> 0

pub tor pfront { v: i64 } -> i64
pfront = std/grid:stored { ST[1].v: (ST[1].v + 2047) & 2047 }
    |> std/grid:stored { BUF[@as(usize, @intCast(ST[1].v))].v: v, ST[3].v: ST[3].v + 1 }
    |> ret0(): _ -> 0

pub tor popf { d: i64 } -> i64
popf = if(ST[3].v == 0)
| then
    |> chk(v: 0): _
    |> ret0(): _ -> 0
| else
    |> idvi(v: BUF[@as(usize, @intCast(ST[1].v))].v): val
    |> std/grid:stored { ST[1].v: (ST[1].v + 1) & 2047, ST[3].v: ST[3].v - 1 }
    |> chk(v: val): _
    |> ret0(): _ -> 0

pub tor popb { d: i64 } -> i64
popb = if(ST[3].v == 0)
| then
    |> chkb(v: 0): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[2].v: (ST[2].v + 2047) & 2047 }
    |> idvi(v: BUF[@as(usize, @intCast(ST[2].v))].v): val
    |> std/grid:stored { ST[3].v: ST[3].v - 1 }
    |> chkb(v: val): _
    |> ret0(): _ -> 0

pub tor chk { v: i64 } -> i64
chk = idvi2(v: @rem(ST[4].v * 33 + v, 1000000007)): c
    |> std/grid:stored { ST[4].v: c }
    |> ret0(): _ -> 0

pub tor chkb { v: i64 } -> i64
chkb = chk(v): _
    |> ret0(): _ -> 0

pub tor idvi { v: i64 } -> i64
idvi -> v

pub tor idvi2 { v: i64 } -> i64
idvi2 -> v

pub tor drain { d: i64 } -> i64
drain = if(ST[3].v <= 0)
| then -> 0
| else
    |> popf(d: 0): _
    |> drain(d: 0): r -> r

pub tor pr { d: i64 } -> i64
pr = std/io:print.ln("{{ ST[4].v:d }}")
    |> ret0(): _ -> 0

drv(i: 0): _
|> drain(d: 0): _
|> pr(d: 0): _

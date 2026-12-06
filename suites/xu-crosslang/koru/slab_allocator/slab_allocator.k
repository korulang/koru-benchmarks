import std/io
import std/grid

std/grid:new(MEM, size: 65536) { v: 0[i64] }
std/grid:new(PCLS, size: 256) { v: -1[i64] }
std/grid:new(PUSED, size: 256) { v: 0[i64] }
std/grid:new(PHEAD, size: 256) { v: -1[i64] }
std/grid:new(PPREV, size: 256) { v: -1[i64] }
std/grid:new(PNEXT, size: 256) { v: -1[i64] }
std/grid:new(PINLIST, size: 256) { v: 0[i64] }
std/grid:new(CLHEAD, size: 6) { v: -1[i64] }
std/grid:new(CSZ, size: 6) { v: 0[i64] }
std/grid:new(FREE, size: 256) { v: 0[i64] }
std/grid:new(LIVEP, size: 1024) { v: -1[i64] }
std/grid:new(LIVEC, size: 1024) { v: 0[i64] }
std/grid:new(ACC, size: 24) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=op_i 2=slot 3=alloc_ok 4=ck 5=ftop 6=pg 7=cls 8=ptr 9=sz 10=wasfull 11=k 12=p 13=tag 14=cnt 15=j 16=base 17=tmp
// G:   0=h 1=pr 2=nx 3=cls2 4=pg2 5=nxt_ptr 6=pgf 7=clsf

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- class-size init + free stack ----
pub tor initf { i: i64 } -> i64
initf = if(i >= 256)
| then -> 0
| else
    |> std/grid:stored { FREE[@as(usize, @intCast(i))].v: 255 - i }
    |> initf(i: i + 1): q -> q

// ---- list_push(cls,pg) ----
pub tor lpush { cls: i64, pg: i64 } -> i64
lpush = idv(v: CLHEAD[@as(usize, @intCast(cls))].v): h
    |> std/grid:stored { PPREV[@as(usize, @intCast(pg))].v: -1, PNEXT[@as(usize, @intCast(pg))].v: h, PINLIST[@as(usize, @intCast(pg))].v: 1, G[0].v: h, G[3].v: cls, G[4].v: pg }
    |> iflph(): _ -> 0

pub tor iflph {} -> i64
iflph = if(G[0].v != -1)
| then
    |> std/grid:stored { PPREV[@as(usize, @intCast(G[0].v))].v: G[4].v }
    |> lptail(): _ -> 0
| else
    |> lptail(): _ -> 0

pub tor lptail {} -> i64
lptail = std/grid:stored { CLHEAD[@as(usize, @intCast(G[3].v))].v: G[4].v }
    |> ret0(): _ -> 0

// ---- list_remove(cls,pg) ----
pub tor lremove { cls: i64, pg: i64 } -> i64
lremove = idv(v: PPREV[@as(usize, @intCast(pg))].v): pr
    |> idv(v: PNEXT[@as(usize, @intCast(pg))].v): nx
    |> std/grid:stored { G[1].v: pr, G[2].v: nx, G[3].v: cls, G[4].v: pg }
    |> lrm1(): _ -> 0

pub tor lrm1 {} -> i64
lrm1 = if(G[1].v != -1)
| then
    |> std/grid:stored { PNEXT[@as(usize, @intCast(G[1].v))].v: G[2].v }
    |> lrm2(): _ -> 0
| else
    |> std/grid:stored { CLHEAD[@as(usize, @intCast(G[3].v))].v: G[2].v }
    |> lrm2(): _ -> 0

pub tor lrm2 {} -> i64
lrm2 = if(G[2].v != -1)
| then
    |> std/grid:stored { PPREV[@as(usize, @intCast(G[2].v))].v: G[1].v }
    |> lrmdone(): _ -> 0
| else
    |> lrmdone(): _ -> 0

pub tor lrmdone {} -> i64
lrmdone = std/grid:stored { PPREV[@as(usize, @intCast(G[4].v))].v: -1, PNEXT[@as(usize, @intCast(G[4].v))].v: -1, PINLIST[@as(usize, @intCast(G[4].v))].v: 0 }
    |> ret0(): _ -> 0

// ---- slab_alloc(cls) -> ptr in ACC[8] ----
pub tor salloc { cls: i64 } -> i64
salloc = idv(v: CLHEAD[@as(usize, @intCast(cls))].v): pg
    |> ifpgempty(pg, cls): _ -> 0

pub tor ifpgempty { pg: i64, cls: i64 } -> i64
ifpgempty = if(pg == -1)
| then
    |> newpage(cls): _ -> 0
| else
    |> takeptr(pg, cls): _ -> 0

pub tor newpage { cls: i64 } -> i64
newpage = if(ACC[5].v == 0)
| then
    |> std/grid:stored { ACC[8].v: -1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: ACC[5].v - 1): nt
    |> std/grid:stored { ACC[5].v: nt }
    |> idv(v: FREE[@as(usize, @intCast(nt))].v): pg
    |> std/grid:stored { ACC[6].v: pg, ACC[7].v: cls, ACC[18].v: ACC[18].v + 1, PCLS[@as(usize, @intCast(pg))].v: cls, PUSED[@as(usize, @intCast(pg))].v: 0 }
    |> idv(v: CSZ[@as(usize, @intCast(cls))].v): szv
    |> std/grid:stored { ACC[9].v: szv, ACC[16].v: pg * 256, ACC[14].v: @divTrunc(256, szv), ACC[15].v: 0 }
    |> freelink(): _ -> 0

pub tor freelink {} -> i64
freelink = if(ACC[15].v >= ACC[14].v - 1)
| then
    |> finlink(): _ -> 0
| else
    |> idv(v: ACC[16].v + ACC[15].v * ACC[9].v): cur
    |> idv(v: ACC[16].v + (ACC[15].v + 1) * ACC[9].v): nxt
    |> std/grid:stored { MEM[@as(usize, @intCast(cur))].v: nxt, ACC[15].v: ACC[15].v + 1 }
    |> freelink(): q -> q

pub tor finlink {} -> i64
finlink = std/grid:stored { MEM[@as(usize, @intCast(ACC[16].v + (ACC[14].v - 1) * ACC[9].v))].v: -1, PHEAD[@as(usize, @intCast(ACC[6].v))].v: ACC[16].v }
    |> lpush(cls: ACC[7].v, pg: ACC[6].v): _
    |> takeptr(pg: ACC[6].v, cls: ACC[7].v): q -> q

pub tor takeptr { pg: i64, cls: i64 } -> i64
takeptr = idv(v: PHEAD[@as(usize, @intCast(pg))].v): ptr
    |> std/grid:stored { ACC[8].v: ptr }
    |> finishalloc(pg, cls): _ -> 0

pub tor finishalloc { pg: i64, cls: i64 } -> i64
finishalloc = idv(v: MEM[@as(usize, @intCast(ACC[8].v))].v): nxt
    |> std/grid:stored { PHEAD[@as(usize, @intCast(pg))].v: nxt, PUSED[@as(usize, @intCast(pg))].v: PUSED[@as(usize, @intCast(pg))].v + 1, ACC[5].v: ACC[5].v }
    |> iflast(pg, cls, nxt): _ -> 0

pub tor iflast { pg: i64, cls: i64, nxt: i64 } -> i64
iflast = if(nxt == -1)
| then
    |> lremove(cls, pg): _
    |> idv(v: ACC[8].v): p -> p
| else
    |> idv(v: ACC[8].v): p -> p

// note: salloc produce = ptr via ACC[8]; newpage path needs to also takeptr — restructure below

// ---- slab_free(ptr): pg=ptr>>8 ----
pub tor sfree { ptr: i64 } -> i64
sfree = idv(v: @divTrunc(ptr, 256)): pg
    |> idv(v: PCLS[@as(usize, @intCast(pg))].v): cls
    |> idv(v: if(PHEAD[@as(usize, @intCast(pg))].v == -1) 1 else 0): wf
    |> std/grid:stored { G[5].v: pg, G[6].v: cls, ACC[10].v: wf, MEM[@as(usize, @intCast(ptr))].v: PHEAD[@as(usize, @intCast(pg))].v, PHEAD[@as(usize, @intCast(pg))].v: ptr, PUSED[@as(usize, @intCast(pg))].v: PUSED[@as(usize, @intCast(pg))].v - 1 }
    |> sfu(): _ -> 0

pub tor sfu {} -> i64
sfu = if(PUSED[@as(usize, @intCast(G[5].v))].v == 0)
| then
    |> sfreed(): _ -> 0
| else
    |> sfw(): _ -> 0

pub tor sfreed {} -> i64
sfreed = if(PINLIST[@as(usize, @intCast(G[5].v))].v == 1)
| then
    |> lremove(cls: G[6].v, pg: G[5].v): _
    |> sfzero(): _ -> 0
| else
    |> sfzero(): _ -> 0

pub tor sfzero {} -> i64
sfzero = idv(v: ACC[5].v): ft
    |> std/grid:stored { PCLS[@as(usize, @intCast(G[5].v))].v: -1, PHEAD[@as(usize, @intCast(G[5].v))].v: -1, FREE[@as(usize, @intCast(ft))].v: G[5].v, ACC[5].v: ft + 1, ACC[19].v: ACC[19].v + 1 }
    |> ret0(): _ -> 0

pub tor sfw {} -> i64
sfw = if(ACC[10].v == 1)
| then
    |> lpush(cls: G[6].v, pg: G[5].v): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- shared free-one-live: idx in ACC[12] ----
pub tor freeone {} -> i64
freeone = if(LIVEP[@as(usize, @intCast(ACC[12].v))].v != -1)
| then
    |> idv(v: LIVEP[@as(usize, @intCast(ACC[12].v))].v): p
    |> idv(v: CSZ[@as(usize, @intCast(LIVEC[@as(usize, @intCast(ACC[12].v))].v))].v): szv
    |> idv(v: @rem(ACC[4].v * 31 + MEM[@as(usize, @intCast(p))].v + MEM[@as(usize, @intCast(p + szv - 1))].v, 1000000007)): nck
    |> std/grid:stored { ACC[4].v: nck }
    |> sfree(ptr: p): _
    |> std/grid:stored { LIVEP[@as(usize, @intCast(ACC[12].v))].v: -1 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- sweep: k=0, step 3 ----
pub tor sweep { k: i64 } -> i64
sweep = if(k >= 1024)
| then -> 0
| else
    |> std/grid:stored { ACC[11].v: k }
    |> freeone2(): _ -> 0

pub tor freeone2 {} -> i64
freeone2 = std/grid:stored { ACC[12].v: ACC[11].v }
    |> freeone(): _
    |> sweep(k: ACC[11].v + 3): q -> q

// ---- main op loop ----
pub tor oloop { opi: i64 } -> i64
oloop = if(opi >= 600000)
| then -> 0
| else
    |> std/grid:stored { ACC[1].v: opi }
    |> lcg(): r1
    |> idv(v: @rem(r1, 1024)): sl
    |> std/grid:stored { ACC[2].v: sl }
    |> ifsweep(opi): _ -> 0

pub tor ifsweep { opi: i64 } -> i64
ifsweep = if(@rem(opi, 4096) == 4095)
| then
    |> sweep(k: 0): _
    |> ifslot(): _ -> 0
| else
    |> ifslot(): _ -> 0

pub tor ifslot {} -> i64
ifslot = if(LIVEP[@as(usize, @intCast(ACC[2].v))].v != -1)
| then
    |> std/grid:stored { ACC[12].v: ACC[2].v }
    |> freeone(): _
    |> opnext(): _ -> 0
| else
    |> allocbranch(): _ -> 0

pub tor allocbranch {} -> i64
allocbranch = lcg(): r2
    |> idv(v: @rem(r2, 100)): rv
    |> ifcls(rv): _ -> 0

pub tor ifcls { rv: i64 } -> i64
ifcls = if(rv < 35)
| then
    |> doalloc(cls: 0): _ -> 0
| else
    |> ifcls1(rv): _ -> 0

pub tor ifcls1 { rv: i64 } -> i64
ifcls1 = if(rv < 60)
| then
    |> doalloc(cls: 1): _ -> 0
| else
    |> ifcls2(rv): _ -> 0

pub tor ifcls2 { rv: i64 } -> i64
ifcls2 = if(rv < 78)
| then
    |> doalloc(cls: 2): _ -> 0
| else
    |> ifcls3(rv): _ -> 0

pub tor ifcls3 { rv: i64 } -> i64
ifcls3 = if(rv < 90)
| then
    |> doalloc(cls: 3): _ -> 0
| else
    |> ifcls4(rv): _ -> 0

pub tor ifcls4 { rv: i64 } -> i64
ifcls4 = if(rv < 97)
| then
    |> doalloc(cls: 4): _ -> 0
| else
    |> doalloc(cls: 5): _ -> 0

pub tor doalloc { cls: i64 } -> i64
doalloc = salloc(cls): _
    |> ifpok(cls): _ -> 0

pub tor ifpok { cls: i64 } -> i64
ifpok = if(ACC[8].v >= 0)
| then
    |> idv(v: CSZ[@as(usize, @intCast(cls))].v): szv
    |> idv(v: @rem(ACC[1].v * 13 + cls * 7 + 1, 1000000007)): tag
    |> idv(v: @rem(tag ^ (ACC[8].v * 3), 1000000007)): tag2
    |> std/grid:stored { MEM[@as(usize, @intCast(ACC[8].v))].v: tag, MEM[@as(usize, @intCast(ACC[8].v + szv - 1))].v: tag2, LIVEP[@as(usize, @intCast(ACC[2].v))].v: ACC[8].v, LIVEC[@as(usize, @intCast(ACC[2].v))].v: cls, ACC[3].v: ACC[3].v + 1 }
    |> opnext(): _ -> 0
| else
    |> opnext(): _ -> 0

pub tor opnext {} -> i64
opnext = oloop(opi: ACC[1].v + 1): q -> q

// ---- final drain + ck ----
pub tor fdrain { k: i64 } -> i64
fdrain = if(k >= 1024)
| then -> 0
| else
    |> std/grid:stored { ACC[12].v: k }
    |> freeone(): _
    |> fdrain(k: k + 1): q -> q

std/grid:stored { ACC[0].v: 31415926, ACC[5].v: 256, CSZ[0].v: 2, CSZ[1].v: 4, CSZ[2].v: 8, CSZ[3].v: 16, CSZ[4].v: 32, CSZ[5].v: 64 }
|> initf(i: 0): _
|> oloop(opi: 0): _
|> fdrain(k: 0): _
|> idv(v: @rem(ACC[4].v * 37 + ACC[18].v * 17 + ACC[19].v, 1000000007)): fck
|> std/grid:stored { ACC[4].v: fck }
|> std/io:print.ln("{{ ACC[3].v:d }}")
|> std/io:print.ln("{{ ACC[4].v:d }}")

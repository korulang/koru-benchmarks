import std/io
import std/grid

std/grid:new(BHEAD, size: 2048) { v: -1[i64] }
std/grid:new(BTAIL, size: 2048) { v: -1[i64] }
std/grid:new(AHEAD, size: 2048) { v: -1[i64] }
std/grid:new(ATAIL, size: 2048) { v: -1[i64] }
std/grid:new(OSIDE, size: 262144) { v: 0[i64] }
std/grid:new(OPX, size: 262144) { v: 0[i64] }
std/grid:new(OQTY, size: 262144) { v: 0[i64] }
std/grid:new(OACT, size: 262144) { v: 0[i64] }
std/grid:new(OPREV, size: 262144) { v: -1[i64] }
std/grid:new(ONEXT, size: 262144) { v: -1[i64] }
std/grid:new(ACC, size: 32) { v: 0[i64] }
std/grid:new(G, size: 12) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=ev 2=r 3=win 4=cid 5=side 6=mid 7=px 8=qty 9=oid 10=fill 11=next_id 12=trades 13=cancels 14=ck 15=best_bid 16=best_ask 17=tmp
// G:   0=t 1=pr 2=nx 3=px2 4=oid2 5=side2

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- push_bid(px,oid) / push_ask ----
pub tor pbid { px: i64, oid: i64 } -> i64
pbid = idv(v: BTAIL[@as(usize, @intCast(px))].v): t
    |> std/grid:stored { OPREV[@as(usize, @intCast(oid))].v: t, ONEXT[@as(usize, @intCast(oid))].v: -1, G[0].v: t, G[3].v: px, G[4].v: oid }
    |> pbid2(): _ -> 0

pub tor pbid2 {} -> i64
pbid2 = if(G[0].v != -1)
| then
    |> std/grid:stored { ONEXT[@as(usize, @intCast(G[0].v))].v: G[4].v }
    |> pbid3(): _ -> 0
| else
    |> std/grid:stored { BHEAD[@as(usize, @intCast(G[3].v))].v: G[4].v }
    |> pbid3(): _ -> 0

pub tor pbid3 {} -> i64
pbid3 = std/grid:stored { BTAIL[@as(usize, @intCast(G[3].v))].v: G[4].v }
    |> ret0(): _ -> 0

pub tor pask { px: i64, oid: i64 } -> i64
pask = idv(v: ATAIL[@as(usize, @intCast(px))].v): t
    |> std/grid:stored { OPREV[@as(usize, @intCast(oid))].v: t, ONEXT[@as(usize, @intCast(oid))].v: -1, G[0].v: t, G[3].v: px, G[4].v: oid }
    |> pask2(): _ -> 0

pub tor pask2 {} -> i64
pask2 = if(G[0].v != -1)
| then
    |> std/grid:stored { ONEXT[@as(usize, @intCast(G[0].v))].v: G[4].v }
    |> pask3(): _ -> 0
| else
    |> std/grid:stored { AHEAD[@as(usize, @intCast(G[3].v))].v: G[4].v }
    |> pask3(): _ -> 0

pub tor pask3 {} -> i64
pask3 = std/grid:stored { ATAIL[@as(usize, @intCast(G[3].v))].v: G[4].v }
    |> ret0(): _ -> 0

// ---- unlink_bid(px,oid) / unlink_ask ----
pub tor ubid { px: i64, oid: i64 } -> i64
ubid = idv(v: OPREV[@as(usize, @intCast(oid))].v): pr
    |> idv(v: ONEXT[@as(usize, @intCast(oid))].v): nx
    |> std/grid:stored { G[1].v: pr, G[2].v: nx, G[3].v: px, G[4].v: oid }
    |> ub1(): _ -> 0

pub tor ub1 {} -> i64
ub1 = if(G[1].v != -1)
| then
    |> std/grid:stored { ONEXT[@as(usize, @intCast(G[1].v))].v: G[2].v }
    |> ub2(): _ -> 0
| else
    |> std/grid:stored { BHEAD[@as(usize, @intCast(G[3].v))].v: G[2].v }
    |> ub2(): _ -> 0

pub tor ub2 {} -> i64
ub2 = if(G[2].v != -1)
| then
    |> std/grid:stored { OPREV[@as(usize, @intCast(G[2].v))].v: G[1].v }
    |> ubd(): _ -> 0
| else
    |> std/grid:stored { BTAIL[@as(usize, @intCast(G[3].v))].v: G[1].v }
    |> ubd(): _ -> 0

pub tor ubd {} -> i64
ubd = std/grid:stored { OPREV[@as(usize, @intCast(G[4].v))].v: -1, ONEXT[@as(usize, @intCast(G[4].v))].v: -1 }
    |> ret0(): _ -> 0

pub tor uask { px: i64, oid: i64 } -> i64
uask = idv(v: OPREV[@as(usize, @intCast(oid))].v): pr
    |> idv(v: ONEXT[@as(usize, @intCast(oid))].v): nx
    |> std/grid:stored { G[1].v: pr, G[2].v: nx, G[3].v: px, G[4].v: oid }
    |> ua1(): _ -> 0

pub tor ua1 {} -> i64
ua1 = if(G[1].v != -1)
| then
    |> std/grid:stored { ONEXT[@as(usize, @intCast(G[1].v))].v: G[2].v }
    |> ua2(): _ -> 0
| else
    |> std/grid:stored { AHEAD[@as(usize, @intCast(G[3].v))].v: G[2].v }
    |> ua2(): _ -> 0

pub tor ua2 {} -> i64
ua2 = if(G[2].v != -1)
| then
    |> std/grid:stored { OPREV[@as(usize, @intCast(G[2].v))].v: G[1].v }
    |> uad(): _ -> 0
| else
    |> std/grid:stored { ATAIL[@as(usize, @intCast(G[3].v))].v: G[1].v }
    |> uad(): _ -> 0

pub tor uad {} -> i64
uad = std/grid:stored { OPREV[@as(usize, @intCast(G[4].v))].v: -1, ONEXT[@as(usize, @intCast(G[4].v))].v: -1 }
    |> ret0(): _ -> 0

// ---- main event loop ----
pub tor evloop { ev: i64 } -> i64
evloop = if(ev >= 250000)
| then -> 0
| else
    |> std/grid:stored { ACC[1].v: ev }
    |> lcg(): r1
    |> idv(v: @rem(r1, 10)): rr
    |> std/grid:stored { ACC[2].v: rr }
    |> ifcancel(ev): _ -> 0

pub tor ifcancel { ev: i64 } -> i64
ifcancel = if(ACC[2].v < 2)
| then
    |> ifhasid(ev): _ -> 0
| else
    |> placebranch(ev): _ -> 0

pub tor ifhasid { ev: i64 } -> i64
ifhasid = if(ACC[11].v > 0)
| then
    |> cancelbranch(ev): _ -> 0
| else
    |> placebranch(ev): _ -> 0

// ---- cancel branch ----
pub tor cancelbranch { ev: i64 } -> i64
cancelbranch = idv(v: ACC[11].v): nid0
    |> idv(v: if(nid0 > 4096) 4096 else nid0): win0
    |> std/grid:stored { ACC[3].v: win0 }
    |> lcg(): rc
    |> idv(v: ACC[11].v - 1 - @rem(rc, ACC[3].v)): cid
    |> std/grid:stored { ACC[4].v: cid }
    |> ifcact(ev): _ -> 0

pub tor ifcact { ev: i64 } -> i64
ifcact = if(OACT[@as(usize, @intCast(ACC[4].v))].v == 1)
| then
    |> idv(v: OPX[@as(usize, @intCast(ACC[4].v))].v): cpx
    |> std/grid:stored { G[3].v: cpx }
    |> ifcside(ev): _ -> 0
| else
    |> evnext(ev): _ -> 0

pub tor ifcside { ev: i64 } -> i64
ifcside = if(OSIDE[@as(usize, @intCast(ACC[4].v))].v == 0)
| then
    |> ubid(px: G[3].v, oid: ACC[4].v): _
    |> ifcbid(ev): _ -> 0
| else
    |> uask(px: G[3].v, oid: ACC[4].v): _
    |> ifcask(ev): _ -> 0

pub tor ifcbid { ev: i64 } -> i64
ifcbid = if(G[3].v == ACC[15].v)
| then
    |> ifcbh(): _
    |> cdone(ev): _ -> 0
| else
    |> cdone(ev): _ -> 0

pub tor ifcbh {} -> i64
ifcbh = if(BHEAD[@as(usize, @intCast(ACC[15].v))].v == -1)
| then
    |> bidrescan(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor bidrescan {} -> i64
bidrescan = if(ACC[15].v < 0)
| then
    |> std/grid:stored { ACC[15].v: -1 }
    |> ret0(): _ -> 0
| else
    |> ifbsempty(): _ -> 0

pub tor ifbsempty {} -> i64
ifbsempty = if(BHEAD[@as(usize, @intCast(ACC[15].v))].v == -1)
| then
    |> std/grid:stored { ACC[15].v: ACC[15].v - 1 }
    |> bidrescan(): q -> q
| else
    |> ret0(): _ -> 0

pub tor ifcask { ev: i64 } -> i64
ifcask = if(G[3].v == ACC[16].v)
| then
    |> ifcah(): _
    |> cdone(ev): _ -> 0
| else
    |> cdone(ev): _ -> 0

pub tor ifcah {} -> i64
ifcah = if(AHEAD[@as(usize, @intCast(ACC[16].v))].v == -1)
| then
    |> askrescan(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor askrescan {} -> i64
askrescan = if(ACC[16].v >= 2048)
| then
    |> std/grid:stored { ACC[16].v: 2048 }
    |> ret0(): _ -> 0
| else
    |> ifasem(): _ -> 0

pub tor ifasem {} -> i64
ifasem = if(AHEAD[@as(usize, @intCast(ACC[16].v))].v == -1)
| then
    |> std/grid:stored { ACC[16].v: ACC[16].v + 1 }
    |> askrescan(): q -> q
| else
    |> ret0(): _ -> 0

pub tor cdone { ev: i64 } -> i64
cdone = std/grid:stored { OACT[@as(usize, @intCast(ACC[4].v))].v: 0, ACC[13].v: ACC[13].v + 1 }
    |> evnext(ev): _ -> 0

pub tor evnext { ev: i64 } -> i64
evnext = evloop(ev: ev + 1): q -> q

// ---- place branch ----
pub tor placebranch { ev: i64 } -> i64
placebranch = lcg(): rs
    |> idv(v: @rem(@divTrunc(rs, 65536), 2)): sd
    |> std/grid:stored { ACC[5].v: sd }
    |> ifmid(): _ -> 0

pub tor ifmid {} -> i64
ifmid = if(ACC[15].v >= 0)
| then
    |> ifmid2(): _ -> 0
| else
    |> ifmid3(): _ -> 0

pub tor ifmid2 {} -> i64
ifmid2 = if(ACC[16].v < 2048)
| then
    |> idv(v: @divTrunc(ACC[15].v + ACC[16].v, 2)): m
    |> std/grid:stored { ACC[6].v: m }
    |> placepx(): _ -> 0
| else
    |> std/grid:stored { ACC[6].v: ACC[15].v }
    |> placepx(): _ -> 0

pub tor ifmid3 {} -> i64
ifmid3 = if(ACC[16].v < 2048)
| then
    |> std/grid:stored { ACC[6].v: ACC[16].v }
    |> placepx(): _ -> 0
| else
    |> std/grid:stored { ACC[6].v: 1024 }
    |> placepx(): _ -> 0

pub tor placepx {} -> i64
placepx = lcg(): rp
    |> idv(v: ACC[6].v + @rem(rp, 41) - 20): px0
    |> idv(v: if(px0 < 1) 1 else px0): px1
    |> idv(v: if(px1 > 2046) 2046 else px1): px2
    |> std/grid:stored { ACC[7].v: px2 }
    |> lcg(): rq
    |> std/grid:stored { ACC[8].v: 1 + @rem(rq, 50) }
    |> ifpside(ev: ACC[1].v): _ -> 0

pub tor ifpside { ev: i64 } -> i64
ifpside = if(ACC[5].v == 0)
| then
    |> bidmatch(ev): _ -> 0
| else
    |> askmatch(ev): _ -> 0

// ---- bid match loop: while qty>0 && best_ask<=px ----
pub tor bidmatch { ev: i64 } -> i64
bidmatch = if(ACC[8].v > 0)
| then
    |> ifbmx(ev): _ -> 0
| else
    |> bplace(ev): _ -> 0

pub tor ifbmx { ev: i64 } -> i64
ifbmx = if(ACC[16].v <= ACC[7].v)
| then
    |> bmstep(): _ -> 0
| else
    |> bplace(ev): _ -> 0

pub tor bmstep {} -> i64
bmstep = idv(v: AHEAD[@as(usize, @intCast(ACC[16].v))].v): oid
    |> idv(v: OQTY[@as(usize, @intCast(oid))].v): fq
    |> idv(v: if(ACC[8].v < fq) ACC[8].v else fq): fl
    |> idv(v: ACC[8].v - fl): nq
    |> idv(v: @rem(ACC[14].v * 31 + fl * 1009 + ACC[16].v, 1000000007)): nck
    |> std/grid:stored { ACC[8].v: nq, ACC[10].v: fl, ACC[14].v: nck, OQTY[@as(usize, @intCast(oid))].v: OQTY[@as(usize, @intCast(oid))].v - fl, ACC[12].v: ACC[12].v + 1, ACC[9].v: oid }
    |> ifbfill(ev: ACC[1].v): _ -> 0

pub tor ifbfill { ev: i64 } -> i64
ifbfill = if(OQTY[@as(usize, @intCast(ACC[9].v))].v == 0)
| then
    |> uask(px: ACC[16].v, oid: ACC[9].v): _
    |> std/grid:stored { OACT[@as(usize, @intCast(ACC[9].v))].v: 0 }
    |> ifbahead(): _ -> 0
| else
    |> bidmatch(ev): _ -> 0

pub tor ifbahead {} -> i64
ifbahead = if(AHEAD[@as(usize, @intCast(ACC[16].v))].v == -1)
| then
    |> askrescan2(): _ -> 0
| else
    |> bidmatch(ev: ACC[1].v): _ -> 0

pub tor askrescan2 {} -> i64
askrescan2 = if(ACC[16].v >= 2048)
| then
    |> std/grid:stored { ACC[16].v: 2048 }
    |> bidmatch(ev: ACC[1].v): _ -> 0
| else
    |> ifas2(): _ -> 0

pub tor ifas2 {} -> i64
ifas2 = if(AHEAD[@as(usize, @intCast(ACC[16].v))].v == -1)
| then
    |> std/grid:stored { ACC[16].v: ACC[16].v + 1 }
    |> askrescan2(): q -> q
| else
    |> bidmatch(ev: ACC[1].v): _ -> 0

// place remaining bid
pub tor bplace { ev: i64 } -> i64
bplace = if(ACC[8].v > 0)
| then
    |> idv(v: ACC[11].v): no
    |> std/grid:stored { ACC[9].v: no, ACC[11].v: no + 1, OSIDE[@as(usize, @intCast(no))].v: 0, OPX[@as(usize, @intCast(no))].v: ACC[7].v, OQTY[@as(usize, @intCast(no))].v: ACC[8].v, OACT[@as(usize, @intCast(no))].v: 1 }
    |> pbid(px: ACC[7].v, oid: no): _
    |> ifbbest(): _
    |> evnext(ev): q -> q
| else
    |> evnext(ev): q -> q

pub tor ifbbest {} -> i64
ifbbest = if(ACC[7].v > ACC[15].v)
| then
    |> std/grid:stored { ACC[15].v: ACC[7].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- ask match loop: while qty>0 && best_bid>=px ----
pub tor askmatch { ev: i64 } -> i64
askmatch = if(ACC[8].v > 0)
| then
    |> ifamx(ev): _ -> 0
| else
    |> aplace(ev): _ -> 0

pub tor ifamx { ev: i64 } -> i64
ifamx = if(ACC[15].v >= ACC[7].v)
| then
    |> amstep(): _ -> 0
| else
    |> aplace(ev): _ -> 0

pub tor amstep {} -> i64
amstep = idv(v: BHEAD[@as(usize, @intCast(ACC[15].v))].v): oid
    |> idv(v: OQTY[@as(usize, @intCast(oid))].v): fq
    |> idv(v: if(ACC[8].v < fq) ACC[8].v else fq): fl
    |> idv(v: ACC[8].v - fl): nq
    |> idv(v: @rem(ACC[14].v * 31 + fl * 1009 + ACC[15].v, 1000000007)): nck
    |> std/grid:stored { ACC[8].v: nq, ACC[10].v: fl, ACC[14].v: nck, OQTY[@as(usize, @intCast(oid))].v: OQTY[@as(usize, @intCast(oid))].v - fl, ACC[12].v: ACC[12].v + 1, ACC[9].v: oid }
    |> ifafill(ev: ACC[1].v): _ -> 0

pub tor ifafill { ev: i64 } -> i64
ifafill = if(OQTY[@as(usize, @intCast(ACC[9].v))].v == 0)
| then
    |> ubid(px: ACC[15].v, oid: ACC[9].v): _
    |> std/grid:stored { OACT[@as(usize, @intCast(ACC[9].v))].v: 0 }
    |> ifbhead2(): _ -> 0
| else
    |> askmatch(ev): _ -> 0

pub tor ifbhead2 {} -> i64
ifbhead2 = if(BHEAD[@as(usize, @intCast(ACC[15].v))].v == -1)
| then
    |> bidrescan2(): _ -> 0
| else
    |> askmatch(ev: ACC[1].v): _ -> 0

pub tor bidrescan2 {} -> i64
bidrescan2 = if(ACC[15].v < 0)
| then
    |> std/grid:stored { ACC[15].v: -1 }
    |> askmatch(ev: ACC[1].v): _ -> 0
| else
    |> ifbs2(): _ -> 0

pub tor ifbs2 {} -> i64
ifbs2 = if(BHEAD[@as(usize, @intCast(ACC[15].v))].v == -1)
| then
    |> std/grid:stored { ACC[15].v: ACC[15].v - 1 }
    |> bidrescan2(): q -> q
| else
    |> askmatch(ev: ACC[1].v): _ -> 0

pub tor aplace { ev: i64 } -> i64
aplace = if(ACC[8].v > 0)
| then
    |> idv(v: ACC[11].v): no
    |> std/grid:stored { ACC[9].v: no, ACC[11].v: no + 1, OSIDE[@as(usize, @intCast(no))].v: 1, OPX[@as(usize, @intCast(no))].v: ACC[7].v, OQTY[@as(usize, @intCast(no))].v: ACC[8].v, OACT[@as(usize, @intCast(no))].v: 1 }
    |> pask(px: ACC[7].v, oid: no): _
    |> ifabest(): _
    |> evnext(ev): q -> q
| else
    |> evnext(ev): q -> q

pub tor ifabest {} -> i64
ifabest = if(ACC[7].v < ACC[16].v)
| then
    |> std/grid:stored { ACC[16].v: ACC[7].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- final ck + main ----
std/grid:stored { ACC[0].v: 70707070, ACC[15].v: -1, ACC[16].v: 2048 }
|> evloop(ev: 0): _
|> idv(v: @rem(ACC[14].v * 37 + ACC[13].v * 17 + (ACC[15].v + 1) * 7 + ACC[16].v, 1000000007)): fck
|> std/grid:stored { ACC[14].v: fck }
|> std/io:print.ln("{{ ACC[12].v:d }}")
|> std/io:print.ln("{{ ACC[14].v:d }}")

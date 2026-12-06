import std/io
import std/grid

// regexp_log_ops — Pike-VM over embedded NFA tables. Oracle 346800/5826000.

std/grid:new(TEXT, size: 2304) { v: 0[i64] }
std/grid:new(TL, size: 4) { v: 0[i64] }
std/grid:new(TX2, size: 2432) { v: 0[i64] }
std/grid:new(TX3, size: 2432) { v: 0[i64] }
std/grid:new(TX4, size: 4) { v: 0[i64] }
std/grid:new(SK, size: 16) { v: 0[i64] }
std/grid:new(SO1, size: 16) { v: 0[i64] }
std/grid:new(SO2, size: 16) { v: 0[i64] }
std/grid:new(CLS, size: 1024) { v: 0[i64] }
std/grid:new(CU, size: 16) { v: 0[i64] }
std/grid:new(CSV, size: 16) { v: 0[i64] }
std/grid:new(NU, size: 16) { v: 0[i64] }
std/grid:new(NSV, size: 16) { v: 0[i64] }
std/grid:new(LASTEND, size: 2432) { v: 0[i64] }
std/grid:new(LASTEP, size: 2432) { v: 0[i64] }
std/grid:new(VIS, size: 16) { v: 0[i64] }
std/grid:new(ST, size: 48) { v: 0[i64] }
std/grid:new(ACC, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// src access: ST[8] 0=TEXT 1=TX2 2=TX3 -> ST[30] byte ; ST[31] len
pub tor tch { pos: i64 } -> i64
tch = if(ST[8].v == 0)
| then
    |> std/grid:stored { ST[30].v: TEXT[@as(usize, @intCast(pos))].v }
    |> ret0(): _ -> 0
| else
    |> tch1(pos): _ -> 0
pub tor tch1 { pos: i64 } -> i64
tch1 = if(ST[8].v == 1)
| then
    |> std/grid:stored { ST[30].v: TX2[@as(usize, @intCast(pos))].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[30].v: TX3[@as(usize, @intCast(pos))].v }
    |> ret0(): _ -> 0
pub tor tsl {} -> i64
tsl = if(ST[8].v == 0)
| then
    |> std/grid:stored { ST[31].v: TL[0].v }
    |> ret0(): _ -> 0
| else
    |> tsl1(): _ -> 0
pub tor tsl1 {} -> i64
tsl1 = if(ST[8].v == 1)
| then
    |> std/grid:stored { ST[31].v: TX4[0].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[31].v: TX4[1].v }
    |> ret0(): _ -> 0
// dstw{pos,val}: ST[11] 1=TX2 2=TX3
pub tor dstw { pos: i64, val: i64 } -> i64
dstw = if(ST[11].v == 1)
| then
    |> std/grid:stored { TX2[@as(usize, @intCast(pos))].v: val }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { TX3[@as(usize, @intCast(pos))].v: val }
    |> ret0(): _ -> 0
// cmatch{u}: ST[30]=byte -> ST[32]=1/0
pub tor cmatch { u: i64 } -> i64
cmatch = if(SK[@as(usize, @intCast(u))].v >= 0)
| then
    |> ifeq0(u): _ -> 0
| else
    |> cmatch1(u): _ -> 0
pub tor cmatch1 { u: i64 } -> i64
cmatch1 = if(SK[@as(usize, @intCast(u))].v <= -10)
| then
    |> cmatchc(u): _ -> 0
| else
    |> std/grid:stored { ST[32].v: 0 }
    |> ret0(): _ -> 0
pub tor ifeq0 { u: i64 } -> i64
ifeq0 = if(SK[@as(usize, @intCast(u))].v == ST[30].v)
| then
    |> std/grid:stored { ST[32].v: 1 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[32].v: 0 }
    |> ret0(): _ -> 0
pub tor cmatchc { u: i64 } -> i64
cmatchc = std/grid:stored { ST[35].v: (-10 - SK[@as(usize, @intCast(u))].v) * 256 + ST[30].v }
    |> std/grid:stored { ST[32].v: CLS[@as(usize, @intCast(ST[35].v))].v }
    |> ret0(): _ -> 0
// addnxt{f}: append follow f to NL dedup VIS[f]==ST[0]gen ; spos from ST[28]
pub tor addnxt { f: i64 } -> i64
addnxt = if(f < 0)
| then -> 0
| else
    |> idv(v: VIS[@as(usize, @intCast(f))].v): seen
    |> ifseen(f, seen): _
    |> ret0(): _ -> 0
pub tor ifseen { f: i64, seen: i64 } -> i64
ifseen = if(seen == ST[0].v)
| then -> 0
| else
    |> std/grid:stored { VIS[@as(usize, @intCast(f))].v: ST[0].v }
    |> std/grid:stored { NU[@as(usize, @intCast(ST[2].v))].v: f, NSV[@as(usize, @intCast(ST[2].v))].v: ST[28].v, ST[2].v: ST[2].v + 1 }
    |> ret0(): _ -> 0
// seedadd{i}: append pstart(ST[33]) to L if absent
pub tor seedadd { i: i64 } -> i64
seedadd = std/grid:stored { ST[36].v: 0, ST[37].v: 0 }
    |> seedl(i): _
    |> ret0(): _ -> 0
pub tor seedl { i: i64 } -> i64
seedl = if(ST[37].v == 1)
| then -> 0
| else
    |> seedl1(i): _ -> 0
pub tor seedl1 { i: i64 } -> i64
seedl1 = if(ST[36].v >= ST[1].v)
| then
    |> std/grid:stored { CU[@as(usize, @intCast(ST[1].v))].v: ST[33].v, CSV[@as(usize, @intCast(ST[1].v))].v: i, ST[1].v: ST[1].v + 1, ST[37].v: 1 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[35].v: ST[36].v }
    |> idv(v: CU[@as(usize, @intCast(ST[35].v))].v): u
    |> ifsd(i, u): _
    |> std/grid:stored { ST[36].v: ST[36].v + 1 }
    |> seedl(i): _ -> 0
pub tor ifsd { i: i64, u: i64 } -> i64
ifsd = if(u == ST[33].v)
| then
    |> std/grid:stored { ST[37].v: 1 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0
// charstep{i}: NL=0 gen++ ; stepi ; accscan
pub tor charstep { i: i64 } -> i64
charstep = std/grid:stored { ST[2].v: 0, ST[0].v: ST[0].v + 1, ST[13].v: 0 }
    |> stepi(i): _
    |> accscan(i): _
    |> ret0(): _ -> 0
pub tor stepi { i: i64 } -> i64
stepi = if(ST[13].v >= ST[1].v)
| then -> 0
| else
    |> std/grid:stored { ST[13].v: ST[13].v + 1 }
    |> std/grid:stored { ST[14].v: ST[13].v - 1 }
    |> idv(v: CU[@as(usize, @intCast(ST[14].v))].v): u
    |> idv(v: CSV[@as(usize, @intCast(ST[14].v))].v): sp
    |> std/grid:stored { ST[28].v: sp }
    |> tch(pos: i): _
    |> cmatch(u): _
    |> ifcm1(u): _
    |> stepi(i): _ -> 0
pub tor ifcm1 { u: i64 } -> i64
ifcm1 = if(ST[32].v == 1)
| then
    |> idv(v: SO1[@as(usize, @intCast(u))].v): o1
    |> addnxt(f: o1): _
    |> idv(v: SO2[@as(usize, @intCast(u))].v): o2
    |> addnxt(f: o2): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0
// accscan{i}: record every accept (SK==-3) in NL -> LASTEND/LASTEP[spos]=i+1/epoch
pub tor accscan { i: i64 } -> i64
accscan = std/grid:stored { ST[15].v: 0 }
    |> accs1(i): _
    |> ret0(): _ -> 0
pub tor accs1 { i: i64 } -> i64
accs1 = if(ST[15].v >= ST[2].v)
| then -> 0
| else
    |> std/grid:stored { ST[35].v: ST[15].v }
    |> idv(v: NU[@as(usize, @intCast(ST[35].v))].v): u
    |> ifac1(i, u): _
    |> std/grid:stored { ST[15].v: ST[15].v + 1 }
    |> accs1(i): _ -> 0
pub tor ifac1 { i: i64, u: i64 } -> i64
ifac1 = if(SK[@as(usize, @intCast(u))].v == -3)
| then
    |> std/grid:stored { ST[38].v: NSV[@as(usize, @intCast(ST[35].v))].v }
    |> std/grid:stored { LASTEND[@as(usize, @intCast(ST[38].v))].v: i + 1, LASTEP[@as(usize, @intCast(ST[38].v))].v: ST[41].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0
// lswap: L:=NL
pub tor lswap {} -> i64
lswap = std/grid:stored { ST[1].v: ST[2].v, ST[13].v: 0 }
    |> cpnu1(): _
    |> ret0(): _ -> 0
pub tor cpnu1 {} -> i64
cpnu1 = if(ST[13].v >= ST[1].v)
| then -> 0
| else
    |> std/grid:stored { CU[@as(usize, @intCast(ST[13].v))].v: NU[@as(usize, @intCast(ST[13].v))].v, CSV[@as(usize, @intCast(ST[13].v))].v: NSV[@as(usize, @intCast(ST[13].v))].v, ST[13].v: ST[13].v + 1 }
    |> cpnu1(): _ -> 0
// pstart{p}: ST[33]
pub tor pstart { p: i64 } -> i64
pstart = if(p == 0)
| then
    |> std/grid:stored { ST[33].v: 0 }
    |> ret0(): _ -> 0
| else
    |> pstart1(p): _ -> 0
pub tor pstart1 { p: i64 } -> i64
pstart1 = if(p == 1)
| then
    |> std/grid:stored { ST[33].v: 5 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[33].v: 7 }
    |> ret0(): _ -> 0
// searchone{p,frm}: -> ST[4]=1,5=ms,6=me
pub tor searchone { p: i64, frm: i64 } -> i64
searchone = std/grid:stored { ST[4].v: 0, ST[1].v: 0, ST[0].v: ST[0].v + 1, ST[10].v: frm, ST[41].v: ST[41].v + 1 }
    |> pstart(p): _
    |> tsl(): _
    |> ifsl1(): _
    |> ret0(): _ -> 0
pub tor ifsl1 {} -> i64
ifsl1 = if(ST[10].v >= ST[31].v)
| then
    |> resolve(): _ -> 0
| else
    |> ifsl2(): _ -> 0
pub tor ifsl2 {} -> i64
ifsl2 = if(ST[1].v == 0)
| then
    // L empty BUT seed may revive — check i+1 < len before giving up? seed runs each i;
    // empty L at step i means no live threads; new seeds still possible -> keep scanning
    // cheap: continue only if remaining text could start a match (always possible) ->
    // so DON'T break on empty L; break only at end or when found handled below
    |> ifsl3(): _ -> 0
| else
    |> ifsl3(): _ -> 0
pub tor ifsl3 {} -> i64
ifsl3 = seedadd(i: ST[10].v): _
    |> charstep(i: ST[10].v): _
    |> lswap(): _
    |> std/grid:stored { ST[10].v: ST[10].v + 1 }
    |> ifsl1(): _ -> 0
// resolve: scan spos from..len for LASTEP==epoch -> ST[4]=1,5=spos,6=LASTEND
pub tor resolve {} -> i64
resolve = std/grid:stored { ST[36].v: ST[34].v }
    |> res1(): _
    |> ret0(): _ -> 0
pub tor res1 {} -> i64
res1 = if(ST[4].v == 1)
| then -> 0
| else
    |> res1b(): _ -> 0
pub tor res1b {} -> i64
res1b = if(ST[36].v >= ST[31].v)
| then -> 0
| else
    |> std/grid:stored { ST[35].v: ST[36].v }
    |> ifres2(): _
    |> std/grid:stored { ST[36].v: ST[36].v + 1 }
    |> res1(): _ -> 0
pub tor ifres2 {} -> i64
ifres2 = if(LASTEP[@as(usize, @intCast(ST[35].v))].v == ST[41].v)
| then
    |> std/grid:stored { ST[4].v: 1, ST[5].v: ST[35].v, ST[6].v: LASTEND[@as(usize, @intCast(ST[35].v))].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- drivers ----
// findall{p}: count non-overlapping matches -> ST[20]=nm,16=fs,17=fe,18=ls,19=le
// uses searchone; srcsel must be set by caller
pub tor findall { p: i64 } -> i64
findall = std/grid:stored { ST[20].v: 0, ST[23].v: 0 }
    |> tsl(): _
    |> fa1(p): _
    |> ret0(): _ -> 0

pub tor fa1 { p: i64 } -> i64
fa1 = if(ST[23].v >= ST[31].v)
| then -> 0
| else
    |> searchone(p, frm: ST[23].v): _
    |> ifa2(p): _
    |> fa1(p): _ -> 0

pub tor ifa2 { p: i64 } -> i64
ifa2 = if(ST[4].v == 0)
| then
    // no more matches: end loop
    |> std/grid:stored { ST[23].v: ST[31].v }
    |> ret0(): _ -> 0
| else
    // record match
    |> std/grid:stored { ST[20].v: ST[20].v + 1 }
    |> ifa3(p): _
    |> std/grid:stored { ST[23].v: ST[6].v }
    |> ret0(): _ -> 0

pub tor ifa3 { p: i64 } -> i64
ifa3 = if(ST[20].v == 1)
| then
    // first match: fs,fe
    |> std/grid:stored { ST[16].v: ST[5].v, ST[17].v: ST[6].v }
    |> ret0(): _ -> 0
| else
    // update last
    |> std/grid:stored { ST[18].v: ST[5].v, ST[19].v: ST[6].v }
    |> ret0(): _ -> 0

// splitsep{p}: count sep matches + first match start -> ST[20]=nm, ST[21]=p0len
pub tor splitsep { p: i64 } -> i64
splitsep = std/grid:stored { ST[20].v: 0, ST[21].v: -1, ST[23].v: 0 }
    |> tsl(): _
    |> ss1(p): _
    |> ssdone(): _
    |> ret0(): _ -> 0

pub tor ss1 { p: i64 } -> i64
ss1 = if(ST[23].v >= ST[31].v)
| then -> 0
| else
    |> searchone(p, frm: ST[23].v): _
    |> ifs2(p): _
    |> ss1(p): _ -> 0

pub tor ifs2 { p: i64 } -> i64
ifs2 = if(ST[4].v == 0)
| then
    |> std/grid:stored { ST[23].v: ST[31].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[20].v: ST[20].v + 1 }
    |> ifs3(p): _
    |> std/grid:stored { ST[23].v: ST[6].v }
    |> ret0(): _ -> 0

pub tor ifs3 { p: i64 } -> i64
ifs3 = if(ST[21].v < 0)
| then
    // first sep match start = parts[0] len
    |> std/grid:stored { ST[21].v: ST[5].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ssdone {} -> i64
ssdone = if(ST[21].v < 0)
| then
    // no sep matches: parts[0] = whole text
    |> std/grid:stored { ST[21].v: ST[31].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// replace{p,repl}: srcsel->dstsel; repl 0=ver(v$$1:$$2) 1=kv(KEY=0)
// writes dst, sets ST[12]=dstlen ; ST[25]=emitpos ST[26]=srci ST[24]=dot
pub tor replace { p: i64, repl: i64 } -> i64
replace = std/grid:stored { ST[23].v: 0, ST[25].v: 0 }
    |> tsl(): _
    |> rp1(p, repl): _
    |> rpfin(): _
    |> ret0(): _ -> 0

// copy gap src[ST[23]..ST[5]) -> dst at ST[25]
pub tor rpgap {} -> i64
rpgap = std/grid:stored { ST[26].v: ST[23].v }
    |> rpg1(): _
    |> ret0(): _ -> 0

pub tor rpg1 {} -> i64
rpg1 = if(ST[26].v >= ST[5].v)
| then -> 0
| else
    |> tch(pos: ST[26].v): _
    |> dstw(pos: ST[25].v, val: ST[30].v): _
    |> std/grid:stored { ST[25].v: ST[25].v + 1, ST[26].v: ST[26].v + 1 }
    |> rpg1(): _ -> 0

// emit ver replacement: 'v' + src[ms..dot) + ':' + src[dot+1..me)
// dot = first byte==46 in [ms,me)
pub tor emitver {} -> i64
emitver = std/grid:stored { ST[24].v: -1, ST[26].v: ST[5].v }
    |> ev1(): _
    |> ev2(): _
    |> ret0(): _ -> 0

pub tor ev1 {} -> i64
ev1 = if(ST[24].v >= 0)
| then -> 0
| else
    |> ev1b(): _ -> 0

pub tor ev1b {} -> i64
ev1b = if(ST[26].v >= ST[6].v)
| then -> 0
| else
    |> tch(pos: ST[26].v): _
    |> ifev1(): _
    |> std/grid:stored { ST[26].v: ST[26].v + 1 }
    |> ev1(): _ -> 0

pub tor ifev1 {} -> i64
ifev1 = if(ST[30].v == 46)
| then
    |> std/grid:stored { ST[24].v: ST[26].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// after dot found: emit 'v', src[ms..dot), ':', src[dot+1..me)
pub tor ev2 {} -> i64
ev2 = if(ST[24].v < 0)
| then -> 0
| else
    // emit 'v'
    |> dstw(pos: ST[25].v, val: 118): _
    |> std/grid:stored { ST[25].v: ST[25].v + 1 }
    // copy src[ms..dot) 
    |> std/grid:stored { ST[26].v: ST[5].v }
    |> ev3(): _
    |> ret0(): _ -> 0

pub tor ev3 {} -> i64
ev3 = if(ST[26].v >= ST[24].v)
| then
    // emit ':'
    |> dstw(pos: ST[25].v, val: 58): _
    |> std/grid:stored { ST[25].v: ST[25].v + 1, ST[26].v: ST[24].v + 1 }
    |> ev4(): _ -> 0
| else
    |> tch(pos: ST[26].v): _
    |> dstw(pos: ST[25].v, val: ST[30].v): _
    |> std/grid:stored { ST[25].v: ST[25].v + 1, ST[26].v: ST[26].v + 1 }
    |> ev3(): _ -> 0

pub tor ev4 {} -> i64
ev4 = if(ST[26].v >= ST[6].v)
| then -> 0
| else
    |> tch(pos: ST[26].v): _
    |> dstw(pos: ST[25].v, val: ST[30].v): _
    |> std/grid:stored { ST[25].v: ST[25].v + 1, ST[26].v: ST[26].v + 1 }
    |> ev4(): _ -> 0

// emit kv replacement: "KEY=0" = 75,69,89,61,48
pub tor emitc { val: i64 } -> i64
emitc = dstw(pos: ST[25].v, val): _
    |> std/grid:stored { ST[25].v: ST[25].v + 1 }
    |> ret0(): _ -> 0

pub tor emitkv {} -> i64
emitkv = emitc(val: 75): _
    |> emitc(val: 69): _
    |> emitc(val: 89): _
    |> emitc(val: 61): _
    |> emitc(val: 48): _
    |> ret0(): _ -> 0

pub tor rp1 { p: i64, repl: i64 } -> i64
rp1 = if(ST[23].v >= ST[31].v)
| then -> 0
| else
    |> searchone(p, frm: ST[23].v): _
    |> ifrp2(p, repl): _
    |> rp1(p, repl): _ -> 0

pub tor ifrp2 { p: i64, repl: i64 } -> i64
ifrp2 = if(ST[4].v == 0)
| then
    // no match: copy rest src[ST[23]..len) -> dst
    |> std/grid:stored { ST[5].v: ST[31].v }
    |> rpgap(): _
    |> std/grid:stored { ST[23].v: ST[31].v }
    |> ret0(): _ -> 0
| else
    // gap copy + emit replacement + advance
    |> rpgap(): _
    |> ifrp3(repl): _
    |> std/grid:stored { ST[23].v: ST[6].v }
    |> ret0(): _ -> 0

pub tor ifrp3 { repl: i64 } -> i64
ifrp3 = if(repl == 0)
| then
    |> emitver(): _ -> 0
| else
    |> emitkv(): _ -> 0

pub tor rpfin {} -> i64
rpfin = if(ST[11].v == 1)
| then
    |> std/grid:stored { TX4[0].v: ST[25].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { TX4[1].v: ST[25].v }
    |> ret0(): _ -> 0

// ---- per-iteration driver ----
pub tor iter {} -> i64
iter = std/grid:stored { ST[8].v: 0 }
    // findall kv (p=0)
    |> findall(p: 0): _
    |> accfindall(): _
    // split sep (p=1)
    |> std/grid:stored { ST[8].v: 0 }
    |> splitsep(p: 1): _
    |> accsplit(): _
    // replace ver TEXT->TX2 (p=2 repl=0)
    |> std/grid:stored { ST[8].v: 0, ST[11].v: 1, ST[12].v: 0 }
    |> replace(p: 2, repl: 0): _
    // replace kv TX2->TX3 (p=0 repl=1)
    |> std/grid:stored { ST[8].v: 1, ST[11].v: 2 }
    |> replace(p: 0, repl: 1): _
    |> accreplace(): _
    |> ret0(): _ -> 0

pub tor accfindall {} -> i64
accfindall = std/grid:stored { ACC[0].v: ACC[0].v + ST[20].v, ACC[1].v: ACC[1].v + ST[20].v }
    |> accfa1(): _
    |> ret0(): _ -> 0

pub tor accfa1 {} -> i64
accfa1 = if(ST[20].v > 0)
| then
    // cks += (fe-fs)+(le-ls)
    |> std/grid:stored { ACC[1].v: ACC[1].v + (ST[17].v - ST[16].v) + (ST[19].v - ST[18].v) }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor accsplit {} -> i64
accsplit = std/grid:stored { ST[22].v: ST[20].v + 1 }
    |> std/grid:stored { ACC[0].v: ACC[0].v + ST[22].v, ACC[1].v: ACC[1].v + ST[22].v + ST[21].v }
    |> ret0(): _ -> 0

pub tor accreplace {} -> i64
accreplace = std/grid:stored { ACC[1].v: ACC[1].v + TX4[0].v + TX4[1].v }
    |> accre1(): _
    |> ret0(): _ -> 0

pub tor accre1 {} -> i64
accre1 = if(TX4[1].v > 0)
| then
    |> std/grid:stored { ACC[1].v: ACC[1].v + TX3[0].v + TX3[@as(usize, @intCast(TX4[1].v - 1))].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor iters {} -> i64
iters = if(ACC[2].v >= 1200)
| then -> 0
| else
    |> std/grid:stored { ACC[2].v: ACC[2].v + 1 }
    |> iter(): _
    |> iters(): _ -> 0

pub tor fin {} -> i64
fin = std/io:print.ln("{{ ACC[0].v:d }}")
    |> std/io:print.ln("{{ ACC[1].v:d }}")
    |> ret0(): _ -> 0


std/grid:stored { SK[0].v: -10, SK[1].v: -11, SK[2].v: 61, SK[3].v: -12, SK[4].v: -3, SK[5].v: -13, SK[6].v: -3, SK[7].v: -12 }
std/grid:stored { SK[8].v: 46, SK[9].v: -12, SK[10].v: -3 }
std/grid:stored { SO1[0].v: 1, SO1[1].v: 1, SO1[2].v: 3, SO1[3].v: 3, SO1[4].v: -1, SO1[5].v: 5, SO1[6].v: -1, SO1[7].v: 7 }
std/grid:stored { SO1[8].v: 9, SO1[9].v: 9, SO1[10].v: -1 }
std/grid:stored { SO2[0].v: 2, SO2[1].v: 2, SO2[2].v: -1, SO2[3].v: 4, SO2[4].v: -1, SO2[5].v: 6, SO2[6].v: -1, SO2[7].v: 8 }
std/grid:stored { SO2[8].v: -1, SO2[9].v: 10, SO2[10].v: -1 }
std/grid:stored { CLS[0].v: 0, CLS[1].v: 0, CLS[2].v: 0, CLS[3].v: 0, CLS[4].v: 0, CLS[5].v: 0, CLS[6].v: 0, CLS[7].v: 0, CLS[8].v: 0, CLS[9].v: 0, CLS[10].v: 0, CLS[11].v: 0, CLS[12].v: 0, CLS[13].v: 0, CLS[14].v: 0, CLS[15].v: 0 }
std/grid:stored { CLS[16].v: 0, CLS[17].v: 0, CLS[18].v: 0, CLS[19].v: 0, CLS[20].v: 0, CLS[21].v: 0, CLS[22].v: 0, CLS[23].v: 0, CLS[24].v: 0, CLS[25].v: 0, CLS[26].v: 0, CLS[27].v: 0, CLS[28].v: 0, CLS[29].v: 0, CLS[30].v: 0, CLS[31].v: 0 }
std/grid:stored { CLS[32].v: 0, CLS[33].v: 0, CLS[34].v: 0, CLS[35].v: 0, CLS[36].v: 0, CLS[37].v: 0, CLS[38].v: 0, CLS[39].v: 0, CLS[40].v: 0, CLS[41].v: 0, CLS[42].v: 0, CLS[43].v: 0, CLS[44].v: 0, CLS[45].v: 0, CLS[46].v: 0, CLS[47].v: 0 }
std/grid:stored { CLS[48].v: 0, CLS[49].v: 0, CLS[50].v: 0, CLS[51].v: 0, CLS[52].v: 0, CLS[53].v: 0, CLS[54].v: 0, CLS[55].v: 0, CLS[56].v: 0, CLS[57].v: 0, CLS[58].v: 0, CLS[59].v: 0, CLS[60].v: 0, CLS[61].v: 0, CLS[62].v: 0, CLS[63].v: 0 }
std/grid:stored { CLS[64].v: 0, CLS[65].v: 1, CLS[66].v: 1, CLS[67].v: 1, CLS[68].v: 1, CLS[69].v: 1, CLS[70].v: 1, CLS[71].v: 1, CLS[72].v: 1, CLS[73].v: 1, CLS[74].v: 1, CLS[75].v: 1, CLS[76].v: 1, CLS[77].v: 1, CLS[78].v: 1, CLS[79].v: 1 }
std/grid:stored { CLS[80].v: 1, CLS[81].v: 1, CLS[82].v: 1, CLS[83].v: 1, CLS[84].v: 1, CLS[85].v: 1, CLS[86].v: 1, CLS[87].v: 1, CLS[88].v: 1, CLS[89].v: 1, CLS[90].v: 1, CLS[91].v: 0, CLS[92].v: 0, CLS[93].v: 0, CLS[94].v: 0, CLS[95].v: 1 }
std/grid:stored { CLS[96].v: 0, CLS[97].v: 1, CLS[98].v: 1, CLS[99].v: 1, CLS[100].v: 1, CLS[101].v: 1, CLS[102].v: 1, CLS[103].v: 1, CLS[104].v: 1, CLS[105].v: 1, CLS[106].v: 1, CLS[107].v: 1, CLS[108].v: 1, CLS[109].v: 1, CLS[110].v: 1, CLS[111].v: 1 }
std/grid:stored { CLS[112].v: 1, CLS[113].v: 1, CLS[114].v: 1, CLS[115].v: 1, CLS[116].v: 1, CLS[117].v: 1, CLS[118].v: 1, CLS[119].v: 1, CLS[120].v: 1, CLS[121].v: 1, CLS[122].v: 1, CLS[123].v: 0, CLS[124].v: 0, CLS[125].v: 0, CLS[126].v: 0, CLS[127].v: 0 }
std/grid:stored { CLS[128].v: 0, CLS[129].v: 0, CLS[130].v: 0, CLS[131].v: 0, CLS[132].v: 0, CLS[133].v: 0, CLS[134].v: 0, CLS[135].v: 0, CLS[136].v: 0, CLS[137].v: 0, CLS[138].v: 0, CLS[139].v: 0, CLS[140].v: 0, CLS[141].v: 0, CLS[142].v: 0, CLS[143].v: 0 }
std/grid:stored { CLS[144].v: 0, CLS[145].v: 0, CLS[146].v: 0, CLS[147].v: 0, CLS[148].v: 0, CLS[149].v: 0, CLS[150].v: 0, CLS[151].v: 0, CLS[152].v: 0, CLS[153].v: 0, CLS[154].v: 0, CLS[155].v: 0, CLS[156].v: 0, CLS[157].v: 0, CLS[158].v: 0, CLS[159].v: 0 }
std/grid:stored { CLS[160].v: 0, CLS[161].v: 0, CLS[162].v: 0, CLS[163].v: 0, CLS[164].v: 0, CLS[165].v: 0, CLS[166].v: 0, CLS[167].v: 0, CLS[168].v: 0, CLS[169].v: 0, CLS[170].v: 0, CLS[171].v: 0, CLS[172].v: 0, CLS[173].v: 0, CLS[174].v: 0, CLS[175].v: 0 }
std/grid:stored { CLS[176].v: 0, CLS[177].v: 0, CLS[178].v: 0, CLS[179].v: 0, CLS[180].v: 0, CLS[181].v: 0, CLS[182].v: 0, CLS[183].v: 0, CLS[184].v: 0, CLS[185].v: 0, CLS[186].v: 0, CLS[187].v: 0, CLS[188].v: 0, CLS[189].v: 0, CLS[190].v: 0, CLS[191].v: 0 }
std/grid:stored { CLS[192].v: 0, CLS[193].v: 0, CLS[194].v: 0, CLS[195].v: 0, CLS[196].v: 0, CLS[197].v: 0, CLS[198].v: 0, CLS[199].v: 0, CLS[200].v: 0, CLS[201].v: 0, CLS[202].v: 0, CLS[203].v: 0, CLS[204].v: 0, CLS[205].v: 0, CLS[206].v: 0, CLS[207].v: 0 }
std/grid:stored { CLS[208].v: 0, CLS[209].v: 0, CLS[210].v: 0, CLS[211].v: 0, CLS[212].v: 0, CLS[213].v: 0, CLS[214].v: 0, CLS[215].v: 0, CLS[216].v: 0, CLS[217].v: 0, CLS[218].v: 0, CLS[219].v: 0, CLS[220].v: 0, CLS[221].v: 0, CLS[222].v: 0, CLS[223].v: 0 }
std/grid:stored { CLS[224].v: 0, CLS[225].v: 0, CLS[226].v: 0, CLS[227].v: 0, CLS[228].v: 0, CLS[229].v: 0, CLS[230].v: 0, CLS[231].v: 0, CLS[232].v: 0, CLS[233].v: 0, CLS[234].v: 0, CLS[235].v: 0, CLS[236].v: 0, CLS[237].v: 0, CLS[238].v: 0, CLS[239].v: 0 }
std/grid:stored { CLS[240].v: 0, CLS[241].v: 0, CLS[242].v: 0, CLS[243].v: 0, CLS[244].v: 0, CLS[245].v: 0, CLS[246].v: 0, CLS[247].v: 0, CLS[248].v: 0, CLS[249].v: 0, CLS[250].v: 0, CLS[251].v: 0, CLS[252].v: 0, CLS[253].v: 0, CLS[254].v: 0, CLS[255].v: 0 }
std/grid:stored { CLS[256].v: 0, CLS[257].v: 0, CLS[258].v: 0, CLS[259].v: 0, CLS[260].v: 0, CLS[261].v: 0, CLS[262].v: 0, CLS[263].v: 0, CLS[264].v: 0, CLS[265].v: 0, CLS[266].v: 0, CLS[267].v: 0, CLS[268].v: 0, CLS[269].v: 0, CLS[270].v: 0, CLS[271].v: 0 }
std/grid:stored { CLS[272].v: 0, CLS[273].v: 0, CLS[274].v: 0, CLS[275].v: 0, CLS[276].v: 0, CLS[277].v: 0, CLS[278].v: 0, CLS[279].v: 0, CLS[280].v: 0, CLS[281].v: 0, CLS[282].v: 0, CLS[283].v: 0, CLS[284].v: 0, CLS[285].v: 0, CLS[286].v: 0, CLS[287].v: 0 }
std/grid:stored { CLS[288].v: 0, CLS[289].v: 0, CLS[290].v: 0, CLS[291].v: 0, CLS[292].v: 0, CLS[293].v: 0, CLS[294].v: 0, CLS[295].v: 0, CLS[296].v: 0, CLS[297].v: 0, CLS[298].v: 0, CLS[299].v: 0, CLS[300].v: 0, CLS[301].v: 0, CLS[302].v: 0, CLS[303].v: 0 }
std/grid:stored { CLS[304].v: 1, CLS[305].v: 1, CLS[306].v: 1, CLS[307].v: 1, CLS[308].v: 1, CLS[309].v: 1, CLS[310].v: 1, CLS[311].v: 1, CLS[312].v: 1, CLS[313].v: 1, CLS[314].v: 0, CLS[315].v: 0, CLS[316].v: 0, CLS[317].v: 0, CLS[318].v: 0, CLS[319].v: 0 }
std/grid:stored { CLS[320].v: 0, CLS[321].v: 1, CLS[322].v: 1, CLS[323].v: 1, CLS[324].v: 1, CLS[325].v: 1, CLS[326].v: 1, CLS[327].v: 1, CLS[328].v: 1, CLS[329].v: 1, CLS[330].v: 1, CLS[331].v: 1, CLS[332].v: 1, CLS[333].v: 1, CLS[334].v: 1, CLS[335].v: 1 }
std/grid:stored { CLS[336].v: 1, CLS[337].v: 1, CLS[338].v: 1, CLS[339].v: 1, CLS[340].v: 1, CLS[341].v: 1, CLS[342].v: 1, CLS[343].v: 1, CLS[344].v: 1, CLS[345].v: 1, CLS[346].v: 1, CLS[347].v: 0, CLS[348].v: 0, CLS[349].v: 0, CLS[350].v: 0, CLS[351].v: 1 }
std/grid:stored { CLS[352].v: 0, CLS[353].v: 1, CLS[354].v: 1, CLS[355].v: 1, CLS[356].v: 1, CLS[357].v: 1, CLS[358].v: 1, CLS[359].v: 1, CLS[360].v: 1, CLS[361].v: 1, CLS[362].v: 1, CLS[363].v: 1, CLS[364].v: 1, CLS[365].v: 1, CLS[366].v: 1, CLS[367].v: 1 }
std/grid:stored { CLS[368].v: 1, CLS[369].v: 1, CLS[370].v: 1, CLS[371].v: 1, CLS[372].v: 1, CLS[373].v: 1, CLS[374].v: 1, CLS[375].v: 1, CLS[376].v: 1, CLS[377].v: 1, CLS[378].v: 1, CLS[379].v: 0, CLS[380].v: 0, CLS[381].v: 0, CLS[382].v: 0, CLS[383].v: 0 }
std/grid:stored { CLS[384].v: 0, CLS[385].v: 0, CLS[386].v: 0, CLS[387].v: 0, CLS[388].v: 0, CLS[389].v: 0, CLS[390].v: 0, CLS[391].v: 0, CLS[392].v: 0, CLS[393].v: 0, CLS[394].v: 0, CLS[395].v: 0, CLS[396].v: 0, CLS[397].v: 0, CLS[398].v: 0, CLS[399].v: 0 }
std/grid:stored { CLS[400].v: 0, CLS[401].v: 0, CLS[402].v: 0, CLS[403].v: 0, CLS[404].v: 0, CLS[405].v: 0, CLS[406].v: 0, CLS[407].v: 0, CLS[408].v: 0, CLS[409].v: 0, CLS[410].v: 0, CLS[411].v: 0, CLS[412].v: 0, CLS[413].v: 0, CLS[414].v: 0, CLS[415].v: 0 }
std/grid:stored { CLS[416].v: 0, CLS[417].v: 0, CLS[418].v: 0, CLS[419].v: 0, CLS[420].v: 0, CLS[421].v: 0, CLS[422].v: 0, CLS[423].v: 0, CLS[424].v: 0, CLS[425].v: 0, CLS[426].v: 0, CLS[427].v: 0, CLS[428].v: 0, CLS[429].v: 0, CLS[430].v: 0, CLS[431].v: 0 }
std/grid:stored { CLS[432].v: 0, CLS[433].v: 0, CLS[434].v: 0, CLS[435].v: 0, CLS[436].v: 0, CLS[437].v: 0, CLS[438].v: 0, CLS[439].v: 0, CLS[440].v: 0, CLS[441].v: 0, CLS[442].v: 0, CLS[443].v: 0, CLS[444].v: 0, CLS[445].v: 0, CLS[446].v: 0, CLS[447].v: 0 }
std/grid:stored { CLS[448].v: 0, CLS[449].v: 0, CLS[450].v: 0, CLS[451].v: 0, CLS[452].v: 0, CLS[453].v: 0, CLS[454].v: 0, CLS[455].v: 0, CLS[456].v: 0, CLS[457].v: 0, CLS[458].v: 0, CLS[459].v: 0, CLS[460].v: 0, CLS[461].v: 0, CLS[462].v: 0, CLS[463].v: 0 }
std/grid:stored { CLS[464].v: 0, CLS[465].v: 0, CLS[466].v: 0, CLS[467].v: 0, CLS[468].v: 0, CLS[469].v: 0, CLS[470].v: 0, CLS[471].v: 0, CLS[472].v: 0, CLS[473].v: 0, CLS[474].v: 0, CLS[475].v: 0, CLS[476].v: 0, CLS[477].v: 0, CLS[478].v: 0, CLS[479].v: 0 }
std/grid:stored { CLS[480].v: 0, CLS[481].v: 0, CLS[482].v: 0, CLS[483].v: 0, CLS[484].v: 0, CLS[485].v: 0, CLS[486].v: 0, CLS[487].v: 0, CLS[488].v: 0, CLS[489].v: 0, CLS[490].v: 0, CLS[491].v: 0, CLS[492].v: 0, CLS[493].v: 0, CLS[494].v: 0, CLS[495].v: 0 }
std/grid:stored { CLS[496].v: 0, CLS[497].v: 0, CLS[498].v: 0, CLS[499].v: 0, CLS[500].v: 0, CLS[501].v: 0, CLS[502].v: 0, CLS[503].v: 0, CLS[504].v: 0, CLS[505].v: 0, CLS[506].v: 0, CLS[507].v: 0, CLS[508].v: 0, CLS[509].v: 0, CLS[510].v: 0, CLS[511].v: 0 }
std/grid:stored { CLS[512].v: 0, CLS[513].v: 0, CLS[514].v: 0, CLS[515].v: 0, CLS[516].v: 0, CLS[517].v: 0, CLS[518].v: 0, CLS[519].v: 0, CLS[520].v: 0, CLS[521].v: 0, CLS[522].v: 0, CLS[523].v: 0, CLS[524].v: 0, CLS[525].v: 0, CLS[526].v: 0, CLS[527].v: 0 }
std/grid:stored { CLS[528].v: 0, CLS[529].v: 0, CLS[530].v: 0, CLS[531].v: 0, CLS[532].v: 0, CLS[533].v: 0, CLS[534].v: 0, CLS[535].v: 0, CLS[536].v: 0, CLS[537].v: 0, CLS[538].v: 0, CLS[539].v: 0, CLS[540].v: 0, CLS[541].v: 0, CLS[542].v: 0, CLS[543].v: 0 }
std/grid:stored { CLS[544].v: 0, CLS[545].v: 0, CLS[546].v: 0, CLS[547].v: 0, CLS[548].v: 0, CLS[549].v: 0, CLS[550].v: 0, CLS[551].v: 0, CLS[552].v: 0, CLS[553].v: 0, CLS[554].v: 0, CLS[555].v: 0, CLS[556].v: 0, CLS[557].v: 0, CLS[558].v: 0, CLS[559].v: 0 }
std/grid:stored { CLS[560].v: 1, CLS[561].v: 1, CLS[562].v: 1, CLS[563].v: 1, CLS[564].v: 1, CLS[565].v: 1, CLS[566].v: 1, CLS[567].v: 1, CLS[568].v: 1, CLS[569].v: 1, CLS[570].v: 0, CLS[571].v: 0, CLS[572].v: 0, CLS[573].v: 0, CLS[574].v: 0, CLS[575].v: 0 }
std/grid:stored { CLS[576].v: 0, CLS[577].v: 0, CLS[578].v: 0, CLS[579].v: 0, CLS[580].v: 0, CLS[581].v: 0, CLS[582].v: 0, CLS[583].v: 0, CLS[584].v: 0, CLS[585].v: 0, CLS[586].v: 0, CLS[587].v: 0, CLS[588].v: 0, CLS[589].v: 0, CLS[590].v: 0, CLS[591].v: 0 }
std/grid:stored { CLS[592].v: 0, CLS[593].v: 0, CLS[594].v: 0, CLS[595].v: 0, CLS[596].v: 0, CLS[597].v: 0, CLS[598].v: 0, CLS[599].v: 0, CLS[600].v: 0, CLS[601].v: 0, CLS[602].v: 0, CLS[603].v: 0, CLS[604].v: 0, CLS[605].v: 0, CLS[606].v: 0, CLS[607].v: 0 }
std/grid:stored { CLS[608].v: 0, CLS[609].v: 0, CLS[610].v: 0, CLS[611].v: 0, CLS[612].v: 0, CLS[613].v: 0, CLS[614].v: 0, CLS[615].v: 0, CLS[616].v: 0, CLS[617].v: 0, CLS[618].v: 0, CLS[619].v: 0, CLS[620].v: 0, CLS[621].v: 0, CLS[622].v: 0, CLS[623].v: 0 }
std/grid:stored { CLS[624].v: 0, CLS[625].v: 0, CLS[626].v: 0, CLS[627].v: 0, CLS[628].v: 0, CLS[629].v: 0, CLS[630].v: 0, CLS[631].v: 0, CLS[632].v: 0, CLS[633].v: 0, CLS[634].v: 0, CLS[635].v: 0, CLS[636].v: 0, CLS[637].v: 0, CLS[638].v: 0, CLS[639].v: 0 }
std/grid:stored { CLS[640].v: 0, CLS[641].v: 0, CLS[642].v: 0, CLS[643].v: 0, CLS[644].v: 0, CLS[645].v: 0, CLS[646].v: 0, CLS[647].v: 0, CLS[648].v: 0, CLS[649].v: 0, CLS[650].v: 0, CLS[651].v: 0, CLS[652].v: 0, CLS[653].v: 0, CLS[654].v: 0, CLS[655].v: 0 }
std/grid:stored { CLS[656].v: 0, CLS[657].v: 0, CLS[658].v: 0, CLS[659].v: 0, CLS[660].v: 0, CLS[661].v: 0, CLS[662].v: 0, CLS[663].v: 0, CLS[664].v: 0, CLS[665].v: 0, CLS[666].v: 0, CLS[667].v: 0, CLS[668].v: 0, CLS[669].v: 0, CLS[670].v: 0, CLS[671].v: 0 }
std/grid:stored { CLS[672].v: 0, CLS[673].v: 0, CLS[674].v: 0, CLS[675].v: 0, CLS[676].v: 0, CLS[677].v: 0, CLS[678].v: 0, CLS[679].v: 0, CLS[680].v: 0, CLS[681].v: 0, CLS[682].v: 0, CLS[683].v: 0, CLS[684].v: 0, CLS[685].v: 0, CLS[686].v: 0, CLS[687].v: 0 }
std/grid:stored { CLS[688].v: 0, CLS[689].v: 0, CLS[690].v: 0, CLS[691].v: 0, CLS[692].v: 0, CLS[693].v: 0, CLS[694].v: 0, CLS[695].v: 0, CLS[696].v: 0, CLS[697].v: 0, CLS[698].v: 0, CLS[699].v: 0, CLS[700].v: 0, CLS[701].v: 0, CLS[702].v: 0, CLS[703].v: 0 }
std/grid:stored { CLS[704].v: 0, CLS[705].v: 0, CLS[706].v: 0, CLS[707].v: 0, CLS[708].v: 0, CLS[709].v: 0, CLS[710].v: 0, CLS[711].v: 0, CLS[712].v: 0, CLS[713].v: 0, CLS[714].v: 0, CLS[715].v: 0, CLS[716].v: 0, CLS[717].v: 0, CLS[718].v: 0, CLS[719].v: 0 }
std/grid:stored { CLS[720].v: 0, CLS[721].v: 0, CLS[722].v: 0, CLS[723].v: 0, CLS[724].v: 0, CLS[725].v: 0, CLS[726].v: 0, CLS[727].v: 0, CLS[728].v: 0, CLS[729].v: 0, CLS[730].v: 0, CLS[731].v: 0, CLS[732].v: 0, CLS[733].v: 0, CLS[734].v: 0, CLS[735].v: 0 }
std/grid:stored { CLS[736].v: 0, CLS[737].v: 0, CLS[738].v: 0, CLS[739].v: 0, CLS[740].v: 0, CLS[741].v: 0, CLS[742].v: 0, CLS[743].v: 0, CLS[744].v: 0, CLS[745].v: 0, CLS[746].v: 0, CLS[747].v: 0, CLS[748].v: 0, CLS[749].v: 0, CLS[750].v: 0, CLS[751].v: 0 }
std/grid:stored { CLS[752].v: 0, CLS[753].v: 0, CLS[754].v: 0, CLS[755].v: 0, CLS[756].v: 0, CLS[757].v: 0, CLS[758].v: 0, CLS[759].v: 0, CLS[760].v: 0, CLS[761].v: 0, CLS[762].v: 0, CLS[763].v: 0, CLS[764].v: 0, CLS[765].v: 0, CLS[766].v: 0, CLS[767].v: 0 }
std/grid:stored { CLS[768].v: 0, CLS[769].v: 0, CLS[770].v: 0, CLS[771].v: 0, CLS[772].v: 0, CLS[773].v: 0, CLS[774].v: 0, CLS[775].v: 0, CLS[776].v: 0, CLS[777].v: 0, CLS[778].v: 1, CLS[779].v: 0, CLS[780].v: 0, CLS[781].v: 0, CLS[782].v: 0, CLS[783].v: 0 }
std/grid:stored { CLS[784].v: 0, CLS[785].v: 0, CLS[786].v: 0, CLS[787].v: 0, CLS[788].v: 0, CLS[789].v: 0, CLS[790].v: 0, CLS[791].v: 0, CLS[792].v: 0, CLS[793].v: 0, CLS[794].v: 0, CLS[795].v: 0, CLS[796].v: 0, CLS[797].v: 0, CLS[798].v: 0, CLS[799].v: 0 }
std/grid:stored { CLS[800].v: 1, CLS[801].v: 0, CLS[802].v: 0, CLS[803].v: 0, CLS[804].v: 0, CLS[805].v: 0, CLS[806].v: 0, CLS[807].v: 0, CLS[808].v: 0, CLS[809].v: 0, CLS[810].v: 0, CLS[811].v: 0, CLS[812].v: 1, CLS[813].v: 0, CLS[814].v: 0, CLS[815].v: 0 }
std/grid:stored { CLS[816].v: 0, CLS[817].v: 0, CLS[818].v: 0, CLS[819].v: 0, CLS[820].v: 0, CLS[821].v: 0, CLS[822].v: 0, CLS[823].v: 0, CLS[824].v: 0, CLS[825].v: 0, CLS[826].v: 0, CLS[827].v: 1, CLS[828].v: 0, CLS[829].v: 0, CLS[830].v: 0, CLS[831].v: 0 }
std/grid:stored { CLS[832].v: 0, CLS[833].v: 0, CLS[834].v: 0, CLS[835].v: 0, CLS[836].v: 0, CLS[837].v: 0, CLS[838].v: 0, CLS[839].v: 0, CLS[840].v: 0, CLS[841].v: 0, CLS[842].v: 0, CLS[843].v: 0, CLS[844].v: 0, CLS[845].v: 0, CLS[846].v: 0, CLS[847].v: 0 }
std/grid:stored { CLS[848].v: 0, CLS[849].v: 0, CLS[850].v: 0, CLS[851].v: 0, CLS[852].v: 0, CLS[853].v: 0, CLS[854].v: 0, CLS[855].v: 0, CLS[856].v: 0, CLS[857].v: 0, CLS[858].v: 0, CLS[859].v: 0, CLS[860].v: 0, CLS[861].v: 0, CLS[862].v: 0, CLS[863].v: 0 }
std/grid:stored { CLS[864].v: 0, CLS[865].v: 0, CLS[866].v: 0, CLS[867].v: 0, CLS[868].v: 0, CLS[869].v: 0, CLS[870].v: 0, CLS[871].v: 0, CLS[872].v: 0, CLS[873].v: 0, CLS[874].v: 0, CLS[875].v: 0, CLS[876].v: 0, CLS[877].v: 0, CLS[878].v: 0, CLS[879].v: 0 }
std/grid:stored { CLS[880].v: 0, CLS[881].v: 0, CLS[882].v: 0, CLS[883].v: 0, CLS[884].v: 0, CLS[885].v: 0, CLS[886].v: 0, CLS[887].v: 0, CLS[888].v: 0, CLS[889].v: 0, CLS[890].v: 0, CLS[891].v: 0, CLS[892].v: 1, CLS[893].v: 0, CLS[894].v: 0, CLS[895].v: 0 }
std/grid:stored { CLS[896].v: 0, CLS[897].v: 0, CLS[898].v: 0, CLS[899].v: 0, CLS[900].v: 0, CLS[901].v: 0, CLS[902].v: 0, CLS[903].v: 0, CLS[904].v: 0, CLS[905].v: 0, CLS[906].v: 0, CLS[907].v: 0, CLS[908].v: 0, CLS[909].v: 0, CLS[910].v: 0, CLS[911].v: 0 }
std/grid:stored { CLS[912].v: 0, CLS[913].v: 0, CLS[914].v: 0, CLS[915].v: 0, CLS[916].v: 0, CLS[917].v: 0, CLS[918].v: 0, CLS[919].v: 0, CLS[920].v: 0, CLS[921].v: 0, CLS[922].v: 0, CLS[923].v: 0, CLS[924].v: 0, CLS[925].v: 0, CLS[926].v: 0, CLS[927].v: 0 }
std/grid:stored { CLS[928].v: 0, CLS[929].v: 0, CLS[930].v: 0, CLS[931].v: 0, CLS[932].v: 0, CLS[933].v: 0, CLS[934].v: 0, CLS[935].v: 0, CLS[936].v: 0, CLS[937].v: 0, CLS[938].v: 0, CLS[939].v: 0, CLS[940].v: 0, CLS[941].v: 0, CLS[942].v: 0, CLS[943].v: 0 }
std/grid:stored { CLS[944].v: 0, CLS[945].v: 0, CLS[946].v: 0, CLS[947].v: 0, CLS[948].v: 0, CLS[949].v: 0, CLS[950].v: 0, CLS[951].v: 0, CLS[952].v: 0, CLS[953].v: 0, CLS[954].v: 0, CLS[955].v: 0, CLS[956].v: 0, CLS[957].v: 0, CLS[958].v: 0, CLS[959].v: 0 }
std/grid:stored { CLS[960].v: 0, CLS[961].v: 0, CLS[962].v: 0, CLS[963].v: 0, CLS[964].v: 0, CLS[965].v: 0, CLS[966].v: 0, CLS[967].v: 0, CLS[968].v: 0, CLS[969].v: 0, CLS[970].v: 0, CLS[971].v: 0, CLS[972].v: 0, CLS[973].v: 0, CLS[974].v: 0, CLS[975].v: 0 }
std/grid:stored { CLS[976].v: 0, CLS[977].v: 0, CLS[978].v: 0, CLS[979].v: 0, CLS[980].v: 0, CLS[981].v: 0, CLS[982].v: 0, CLS[983].v: 0, CLS[984].v: 0, CLS[985].v: 0, CLS[986].v: 0, CLS[987].v: 0, CLS[988].v: 0, CLS[989].v: 0, CLS[990].v: 0, CLS[991].v: 0 }
std/grid:stored { CLS[992].v: 0, CLS[993].v: 0, CLS[994].v: 0, CLS[995].v: 0, CLS[996].v: 0, CLS[997].v: 0, CLS[998].v: 0, CLS[999].v: 0, CLS[1000].v: 0, CLS[1001].v: 0, CLS[1002].v: 0, CLS[1003].v: 0, CLS[1004].v: 0, CLS[1005].v: 0, CLS[1006].v: 0, CLS[1007].v: 0 }
std/grid:stored { CLS[1008].v: 0, CLS[1009].v: 0, CLS[1010].v: 0, CLS[1011].v: 0, CLS[1012].v: 0, CLS[1013].v: 0, CLS[1014].v: 0, CLS[1015].v: 0, CLS[1016].v: 0, CLS[1017].v: 0, CLS[1018].v: 0, CLS[1019].v: 0, CLS[1020].v: 0, CLS[1021].v: 0, CLS[1022].v: 0, CLS[1023].v: 0 }
std/grid:stored { TEXT[0].v: 110, TEXT[1].v: 111, TEXT[2].v: 100, TEXT[3].v: 101, TEXT[4].v: 95, TEXT[5].v: 105, TEXT[6].v: 100, TEXT[7].v: 61 }
std/grid:stored { TEXT[8].v: 49, TEXT[9].v: 48, TEXT[10].v: 48, TEXT[11].v: 44, TEXT[12].v: 32, TEXT[13].v: 114, TEXT[14].v: 101, TEXT[15].v: 103 }
std/grid:stored { TEXT[16].v: 105, TEXT[17].v: 111, TEXT[18].v: 110, TEXT[19].v: 61, TEXT[20].v: 117, TEXT[21].v: 115, TEXT[22].v: 95, TEXT[23].v: 101 }
std/grid:stored { TEXT[24].v: 97, TEXT[25].v: 115, TEXT[26].v: 116, TEXT[27].v: 95, TEXT[28].v: 49, TEXT[29].v: 59, TEXT[30].v: 32, TEXT[31].v: 118 }
std/grid:stored { TEXT[32].v: 101, TEXT[33].v: 114, TEXT[34].v: 61, TEXT[35].v: 49, TEXT[36].v: 46, TEXT[37].v: 51, TEXT[38].v: 32, TEXT[39].v: 124 }
std/grid:stored { TEXT[40].v: 32, TEXT[41].v: 116, TEXT[42].v: 97, TEXT[43].v: 103, TEXT[44].v: 115, TEXT[45].v: 61, TEXT[46].v: 97, TEXT[47].v: 108 }
std/grid:stored { TEXT[48].v: 112, TEXT[49].v: 104, TEXT[50].v: 97, TEXT[51].v: 44, TEXT[52].v: 98, TEXT[53].v: 101, TEXT[54].v: 116, TEXT[55].v: 97 }
std/grid:stored { TEXT[56].v: 44, TEXT[57].v: 103, TEXT[58].v: 97, TEXT[59].v: 109, TEXT[60].v: 109, TEXT[61].v: 97, TEXT[62].v: 10, TEXT[63].v: 110 }
std/grid:stored { TEXT[64].v: 111, TEXT[65].v: 100, TEXT[66].v: 101, TEXT[67].v: 95, TEXT[68].v: 105, TEXT[69].v: 100, TEXT[70].v: 61, TEXT[71].v: 49 }
std/grid:stored { TEXT[72].v: 48, TEXT[73].v: 49, TEXT[74].v: 44, TEXT[75].v: 32, TEXT[76].v: 114, TEXT[77].v: 101, TEXT[78].v: 103, TEXT[79].v: 105 }
std/grid:stored { TEXT[80].v: 111, TEXT[81].v: 110, TEXT[82].v: 61, TEXT[83].v: 117, TEXT[84].v: 115, TEXT[85].v: 95, TEXT[86].v: 101, TEXT[87].v: 97 }
std/grid:stored { TEXT[88].v: 115, TEXT[89].v: 116, TEXT[90].v: 95, TEXT[91].v: 50, TEXT[92].v: 59, TEXT[93].v: 32, TEXT[94].v: 118, TEXT[95].v: 101 }
std/grid:stored { TEXT[96].v: 114, TEXT[97].v: 61, TEXT[98].v: 50, TEXT[99].v: 46, TEXT[100].v: 49, TEXT[101].v: 48, TEXT[102].v: 32, TEXT[103].v: 124 }
std/grid:stored { TEXT[104].v: 32, TEXT[105].v: 116, TEXT[106].v: 97, TEXT[107].v: 103, TEXT[108].v: 115, TEXT[109].v: 61, TEXT[110].v: 97, TEXT[111].v: 108 }
std/grid:stored { TEXT[112].v: 112, TEXT[113].v: 104, TEXT[114].v: 97, TEXT[115].v: 44, TEXT[116].v: 98, TEXT[117].v: 101, TEXT[118].v: 116, TEXT[119].v: 97 }
std/grid:stored { TEXT[120].v: 44, TEXT[121].v: 103, TEXT[122].v: 97, TEXT[123].v: 109, TEXT[124].v: 109, TEXT[125].v: 97, TEXT[126].v: 10, TEXT[127].v: 110 }
std/grid:stored { TEXT[128].v: 111, TEXT[129].v: 100, TEXT[130].v: 101, TEXT[131].v: 95, TEXT[132].v: 105, TEXT[133].v: 100, TEXT[134].v: 61, TEXT[135].v: 49 }
std/grid:stored { TEXT[136].v: 48, TEXT[137].v: 50, TEXT[138].v: 44, TEXT[139].v: 32, TEXT[140].v: 114, TEXT[141].v: 101, TEXT[142].v: 103, TEXT[143].v: 105 }
std/grid:stored { TEXT[144].v: 111, TEXT[145].v: 110, TEXT[146].v: 61, TEXT[147].v: 117, TEXT[148].v: 115, TEXT[149].v: 95, TEXT[150].v: 101, TEXT[151].v: 97 }
std/grid:stored { TEXT[152].v: 115, TEXT[153].v: 116, TEXT[154].v: 95, TEXT[155].v: 51, TEXT[156].v: 59, TEXT[157].v: 32, TEXT[158].v: 118, TEXT[159].v: 101 }
std/grid:stored { TEXT[160].v: 114, TEXT[161].v: 61, TEXT[162].v: 51, TEXT[163].v: 46, TEXT[164].v: 49, TEXT[165].v: 55, TEXT[166].v: 32, TEXT[167].v: 124 }
std/grid:stored { TEXT[168].v: 32, TEXT[169].v: 116, TEXT[170].v: 97, TEXT[171].v: 103, TEXT[172].v: 115, TEXT[173].v: 61, TEXT[174].v: 97, TEXT[175].v: 108 }
std/grid:stored { TEXT[176].v: 112, TEXT[177].v: 104, TEXT[178].v: 97, TEXT[179].v: 44, TEXT[180].v: 98, TEXT[181].v: 101, TEXT[182].v: 116, TEXT[183].v: 97 }
std/grid:stored { TEXT[184].v: 44, TEXT[185].v: 103, TEXT[186].v: 97, TEXT[187].v: 109, TEXT[188].v: 109, TEXT[189].v: 97, TEXT[190].v: 10, TEXT[191].v: 110 }
std/grid:stored { TEXT[192].v: 111, TEXT[193].v: 100, TEXT[194].v: 101, TEXT[195].v: 95, TEXT[196].v: 105, TEXT[197].v: 100, TEXT[198].v: 61, TEXT[199].v: 49 }
std/grid:stored { TEXT[200].v: 48, TEXT[201].v: 51, TEXT[202].v: 44, TEXT[203].v: 32, TEXT[204].v: 114, TEXT[205].v: 101, TEXT[206].v: 103, TEXT[207].v: 105 }
std/grid:stored { TEXT[208].v: 111, TEXT[209].v: 110, TEXT[210].v: 61, TEXT[211].v: 117, TEXT[212].v: 115, TEXT[213].v: 95, TEXT[214].v: 101, TEXT[215].v: 97 }
std/grid:stored { TEXT[216].v: 115, TEXT[217].v: 116, TEXT[218].v: 95, TEXT[219].v: 52, TEXT[220].v: 59, TEXT[221].v: 32, TEXT[222].v: 118, TEXT[223].v: 101 }
std/grid:stored { TEXT[224].v: 114, TEXT[225].v: 61, TEXT[226].v: 52, TEXT[227].v: 46, TEXT[228].v: 50, TEXT[229].v: 52, TEXT[230].v: 32, TEXT[231].v: 124 }
std/grid:stored { TEXT[232].v: 32, TEXT[233].v: 116, TEXT[234].v: 97, TEXT[235].v: 103, TEXT[236].v: 115, TEXT[237].v: 61, TEXT[238].v: 97, TEXT[239].v: 108 }
std/grid:stored { TEXT[240].v: 112, TEXT[241].v: 104, TEXT[242].v: 97, TEXT[243].v: 44, TEXT[244].v: 98, TEXT[245].v: 101, TEXT[246].v: 116, TEXT[247].v: 97 }
std/grid:stored { TEXT[248].v: 44, TEXT[249].v: 103, TEXT[250].v: 97, TEXT[251].v: 109, TEXT[252].v: 109, TEXT[253].v: 97, TEXT[254].v: 10, TEXT[255].v: 110 }
std/grid:stored { TEXT[256].v: 111, TEXT[257].v: 100, TEXT[258].v: 101, TEXT[259].v: 95, TEXT[260].v: 105, TEXT[261].v: 100, TEXT[262].v: 61, TEXT[263].v: 49 }
std/grid:stored { TEXT[264].v: 48, TEXT[265].v: 52, TEXT[266].v: 44, TEXT[267].v: 32, TEXT[268].v: 114, TEXT[269].v: 101, TEXT[270].v: 103, TEXT[271].v: 105 }
std/grid:stored { TEXT[272].v: 111, TEXT[273].v: 110, TEXT[274].v: 61, TEXT[275].v: 117, TEXT[276].v: 115, TEXT[277].v: 95, TEXT[278].v: 101, TEXT[279].v: 97 }
std/grid:stored { TEXT[280].v: 115, TEXT[281].v: 116, TEXT[282].v: 95, TEXT[283].v: 53, TEXT[284].v: 59, TEXT[285].v: 32, TEXT[286].v: 118, TEXT[287].v: 101 }
std/grid:stored { TEXT[288].v: 114, TEXT[289].v: 61, TEXT[290].v: 53, TEXT[291].v: 46, TEXT[292].v: 51, TEXT[293].v: 49, TEXT[294].v: 32, TEXT[295].v: 124 }
std/grid:stored { TEXT[296].v: 32, TEXT[297].v: 116, TEXT[298].v: 97, TEXT[299].v: 103, TEXT[300].v: 115, TEXT[301].v: 61, TEXT[302].v: 97, TEXT[303].v: 108 }
std/grid:stored { TEXT[304].v: 112, TEXT[305].v: 104, TEXT[306].v: 97, TEXT[307].v: 44, TEXT[308].v: 98, TEXT[309].v: 101, TEXT[310].v: 116, TEXT[311].v: 97 }
std/grid:stored { TEXT[312].v: 44, TEXT[313].v: 103, TEXT[314].v: 97, TEXT[315].v: 109, TEXT[316].v: 109, TEXT[317].v: 97, TEXT[318].v: 10, TEXT[319].v: 110 }
std/grid:stored { TEXT[320].v: 111, TEXT[321].v: 100, TEXT[322].v: 101, TEXT[323].v: 95, TEXT[324].v: 105, TEXT[325].v: 100, TEXT[326].v: 61, TEXT[327].v: 49 }
std/grid:stored { TEXT[328].v: 48, TEXT[329].v: 53, TEXT[330].v: 44, TEXT[331].v: 32, TEXT[332].v: 114, TEXT[333].v: 101, TEXT[334].v: 103, TEXT[335].v: 105 }
std/grid:stored { TEXT[336].v: 111, TEXT[337].v: 110, TEXT[338].v: 61, TEXT[339].v: 117, TEXT[340].v: 115, TEXT[341].v: 95, TEXT[342].v: 101, TEXT[343].v: 97 }
std/grid:stored { TEXT[344].v: 115, TEXT[345].v: 116, TEXT[346].v: 95, TEXT[347].v: 54, TEXT[348].v: 59, TEXT[349].v: 32, TEXT[350].v: 118, TEXT[351].v: 101 }
std/grid:stored { TEXT[352].v: 114, TEXT[353].v: 61, TEXT[354].v: 54, TEXT[355].v: 46, TEXT[356].v: 51, TEXT[357].v: 56, TEXT[358].v: 32, TEXT[359].v: 124 }
std/grid:stored { TEXT[360].v: 32, TEXT[361].v: 116, TEXT[362].v: 97, TEXT[363].v: 103, TEXT[364].v: 115, TEXT[365].v: 61, TEXT[366].v: 97, TEXT[367].v: 108 }
std/grid:stored { TEXT[368].v: 112, TEXT[369].v: 104, TEXT[370].v: 97, TEXT[371].v: 44, TEXT[372].v: 98, TEXT[373].v: 101, TEXT[374].v: 116, TEXT[375].v: 97 }
std/grid:stored { TEXT[376].v: 44, TEXT[377].v: 103, TEXT[378].v: 97, TEXT[379].v: 109, TEXT[380].v: 109, TEXT[381].v: 97, TEXT[382].v: 10, TEXT[383].v: 110 }
std/grid:stored { TEXT[384].v: 111, TEXT[385].v: 100, TEXT[386].v: 101, TEXT[387].v: 95, TEXT[388].v: 105, TEXT[389].v: 100, TEXT[390].v: 61, TEXT[391].v: 49 }
std/grid:stored { TEXT[392].v: 48, TEXT[393].v: 54, TEXT[394].v: 44, TEXT[395].v: 32, TEXT[396].v: 114, TEXT[397].v: 101, TEXT[398].v: 103, TEXT[399].v: 105 }
std/grid:stored { TEXT[400].v: 111, TEXT[401].v: 110, TEXT[402].v: 61, TEXT[403].v: 117, TEXT[404].v: 115, TEXT[405].v: 95, TEXT[406].v: 101, TEXT[407].v: 97 }
std/grid:stored { TEXT[408].v: 115, TEXT[409].v: 116, TEXT[410].v: 95, TEXT[411].v: 55, TEXT[412].v: 59, TEXT[413].v: 32, TEXT[414].v: 118, TEXT[415].v: 101 }
std/grid:stored { TEXT[416].v: 114, TEXT[417].v: 61, TEXT[418].v: 55, TEXT[419].v: 46, TEXT[420].v: 52, TEXT[421].v: 53, TEXT[422].v: 32, TEXT[423].v: 124 }
std/grid:stored { TEXT[424].v: 32, TEXT[425].v: 116, TEXT[426].v: 97, TEXT[427].v: 103, TEXT[428].v: 115, TEXT[429].v: 61, TEXT[430].v: 97, TEXT[431].v: 108 }
std/grid:stored { TEXT[432].v: 112, TEXT[433].v: 104, TEXT[434].v: 97, TEXT[435].v: 44, TEXT[436].v: 98, TEXT[437].v: 101, TEXT[438].v: 116, TEXT[439].v: 97 }
std/grid:stored { TEXT[440].v: 44, TEXT[441].v: 103, TEXT[442].v: 97, TEXT[443].v: 109, TEXT[444].v: 109, TEXT[445].v: 97, TEXT[446].v: 10, TEXT[447].v: 110 }
std/grid:stored { TEXT[448].v: 111, TEXT[449].v: 100, TEXT[450].v: 101, TEXT[451].v: 95, TEXT[452].v: 105, TEXT[453].v: 100, TEXT[454].v: 61, TEXT[455].v: 49 }
std/grid:stored { TEXT[456].v: 48, TEXT[457].v: 55, TEXT[458].v: 44, TEXT[459].v: 32, TEXT[460].v: 114, TEXT[461].v: 101, TEXT[462].v: 103, TEXT[463].v: 105 }
std/grid:stored { TEXT[464].v: 111, TEXT[465].v: 110, TEXT[466].v: 61, TEXT[467].v: 117, TEXT[468].v: 115, TEXT[469].v: 95, TEXT[470].v: 101, TEXT[471].v: 97 }
std/grid:stored { TEXT[472].v: 115, TEXT[473].v: 116, TEXT[474].v: 95, TEXT[475].v: 56, TEXT[476].v: 59, TEXT[477].v: 32, TEXT[478].v: 118, TEXT[479].v: 101 }
std/grid:stored { TEXT[480].v: 114, TEXT[481].v: 61, TEXT[482].v: 56, TEXT[483].v: 46, TEXT[484].v: 53, TEXT[485].v: 50, TEXT[486].v: 32, TEXT[487].v: 124 }
std/grid:stored { TEXT[488].v: 32, TEXT[489].v: 116, TEXT[490].v: 97, TEXT[491].v: 103, TEXT[492].v: 115, TEXT[493].v: 61, TEXT[494].v: 97, TEXT[495].v: 108 }
std/grid:stored { TEXT[496].v: 112, TEXT[497].v: 104, TEXT[498].v: 97, TEXT[499].v: 44, TEXT[500].v: 98, TEXT[501].v: 101, TEXT[502].v: 116, TEXT[503].v: 97 }
std/grid:stored { TEXT[504].v: 44, TEXT[505].v: 103, TEXT[506].v: 97, TEXT[507].v: 109, TEXT[508].v: 109, TEXT[509].v: 97, TEXT[510].v: 10, TEXT[511].v: 110 }
std/grid:stored { TEXT[512].v: 111, TEXT[513].v: 100, TEXT[514].v: 101, TEXT[515].v: 95, TEXT[516].v: 105, TEXT[517].v: 100, TEXT[518].v: 61, TEXT[519].v: 49 }
std/grid:stored { TEXT[520].v: 48, TEXT[521].v: 56, TEXT[522].v: 44, TEXT[523].v: 32, TEXT[524].v: 114, TEXT[525].v: 101, TEXT[526].v: 103, TEXT[527].v: 105 }
std/grid:stored { TEXT[528].v: 111, TEXT[529].v: 110, TEXT[530].v: 61, TEXT[531].v: 117, TEXT[532].v: 115, TEXT[533].v: 95, TEXT[534].v: 101, TEXT[535].v: 97 }
std/grid:stored { TEXT[536].v: 115, TEXT[537].v: 116, TEXT[538].v: 95, TEXT[539].v: 57, TEXT[540].v: 59, TEXT[541].v: 32, TEXT[542].v: 118, TEXT[543].v: 101 }
std/grid:stored { TEXT[544].v: 114, TEXT[545].v: 61, TEXT[546].v: 57, TEXT[547].v: 46, TEXT[548].v: 53, TEXT[549].v: 57, TEXT[550].v: 32, TEXT[551].v: 124 }
std/grid:stored { TEXT[552].v: 32, TEXT[553].v: 116, TEXT[554].v: 97, TEXT[555].v: 103, TEXT[556].v: 115, TEXT[557].v: 61, TEXT[558].v: 97, TEXT[559].v: 108 }
std/grid:stored { TEXT[560].v: 112, TEXT[561].v: 104, TEXT[562].v: 97, TEXT[563].v: 44, TEXT[564].v: 98, TEXT[565].v: 101, TEXT[566].v: 116, TEXT[567].v: 97 }
std/grid:stored { TEXT[568].v: 44, TEXT[569].v: 103, TEXT[570].v: 97, TEXT[571].v: 109, TEXT[572].v: 109, TEXT[573].v: 97, TEXT[574].v: 10, TEXT[575].v: 110 }
std/grid:stored { TEXT[576].v: 111, TEXT[577].v: 100, TEXT[578].v: 101, TEXT[579].v: 95, TEXT[580].v: 105, TEXT[581].v: 100, TEXT[582].v: 61, TEXT[583].v: 49 }
std/grid:stored { TEXT[584].v: 48, TEXT[585].v: 57, TEXT[586].v: 44, TEXT[587].v: 32, TEXT[588].v: 114, TEXT[589].v: 101, TEXT[590].v: 103, TEXT[591].v: 105 }
std/grid:stored { TEXT[592].v: 111, TEXT[593].v: 110, TEXT[594].v: 61, TEXT[595].v: 117, TEXT[596].v: 115, TEXT[597].v: 95, TEXT[598].v: 101, TEXT[599].v: 97 }
std/grid:stored { TEXT[600].v: 115, TEXT[601].v: 116, TEXT[602].v: 95, TEXT[603].v: 49, TEXT[604].v: 59, TEXT[605].v: 32, TEXT[606].v: 118, TEXT[607].v: 101 }
std/grid:stored { TEXT[608].v: 114, TEXT[609].v: 61, TEXT[610].v: 49, TEXT[611].v: 46, TEXT[612].v: 54, TEXT[613].v: 54, TEXT[614].v: 32, TEXT[615].v: 124 }
std/grid:stored { TEXT[616].v: 32, TEXT[617].v: 116, TEXT[618].v: 97, TEXT[619].v: 103, TEXT[620].v: 115, TEXT[621].v: 61, TEXT[622].v: 97, TEXT[623].v: 108 }
std/grid:stored { TEXT[624].v: 112, TEXT[625].v: 104, TEXT[626].v: 97, TEXT[627].v: 44, TEXT[628].v: 98, TEXT[629].v: 101, TEXT[630].v: 116, TEXT[631].v: 97 }
std/grid:stored { TEXT[632].v: 44, TEXT[633].v: 103, TEXT[634].v: 97, TEXT[635].v: 109, TEXT[636].v: 109, TEXT[637].v: 97, TEXT[638].v: 10, TEXT[639].v: 110 }
std/grid:stored { TEXT[640].v: 111, TEXT[641].v: 100, TEXT[642].v: 101, TEXT[643].v: 95, TEXT[644].v: 105, TEXT[645].v: 100, TEXT[646].v: 61, TEXT[647].v: 49 }
std/grid:stored { TEXT[648].v: 49, TEXT[649].v: 48, TEXT[650].v: 44, TEXT[651].v: 32, TEXT[652].v: 114, TEXT[653].v: 101, TEXT[654].v: 103, TEXT[655].v: 105 }
std/grid:stored { TEXT[656].v: 111, TEXT[657].v: 110, TEXT[658].v: 61, TEXT[659].v: 117, TEXT[660].v: 115, TEXT[661].v: 95, TEXT[662].v: 101, TEXT[663].v: 97 }
std/grid:stored { TEXT[664].v: 115, TEXT[665].v: 116, TEXT[666].v: 95, TEXT[667].v: 50, TEXT[668].v: 59, TEXT[669].v: 32, TEXT[670].v: 118, TEXT[671].v: 101 }
std/grid:stored { TEXT[672].v: 114, TEXT[673].v: 61, TEXT[674].v: 50, TEXT[675].v: 46, TEXT[676].v: 55, TEXT[677].v: 51, TEXT[678].v: 32, TEXT[679].v: 124 }
std/grid:stored { TEXT[680].v: 32, TEXT[681].v: 116, TEXT[682].v: 97, TEXT[683].v: 103, TEXT[684].v: 115, TEXT[685].v: 61, TEXT[686].v: 97, TEXT[687].v: 108 }
std/grid:stored { TEXT[688].v: 112, TEXT[689].v: 104, TEXT[690].v: 97, TEXT[691].v: 44, TEXT[692].v: 98, TEXT[693].v: 101, TEXT[694].v: 116, TEXT[695].v: 97 }
std/grid:stored { TEXT[696].v: 44, TEXT[697].v: 103, TEXT[698].v: 97, TEXT[699].v: 109, TEXT[700].v: 109, TEXT[701].v: 97, TEXT[702].v: 10, TEXT[703].v: 110 }
std/grid:stored { TEXT[704].v: 111, TEXT[705].v: 100, TEXT[706].v: 101, TEXT[707].v: 95, TEXT[708].v: 105, TEXT[709].v: 100, TEXT[710].v: 61, TEXT[711].v: 49 }
std/grid:stored { TEXT[712].v: 49, TEXT[713].v: 49, TEXT[714].v: 44, TEXT[715].v: 32, TEXT[716].v: 114, TEXT[717].v: 101, TEXT[718].v: 103, TEXT[719].v: 105 }
std/grid:stored { TEXT[720].v: 111, TEXT[721].v: 110, TEXT[722].v: 61, TEXT[723].v: 117, TEXT[724].v: 115, TEXT[725].v: 95, TEXT[726].v: 101, TEXT[727].v: 97 }
std/grid:stored { TEXT[728].v: 115, TEXT[729].v: 116, TEXT[730].v: 95, TEXT[731].v: 51, TEXT[732].v: 59, TEXT[733].v: 32, TEXT[734].v: 118, TEXT[735].v: 101 }
std/grid:stored { TEXT[736].v: 114, TEXT[737].v: 61, TEXT[738].v: 51, TEXT[739].v: 46, TEXT[740].v: 56, TEXT[741].v: 48, TEXT[742].v: 32, TEXT[743].v: 124 }
std/grid:stored { TEXT[744].v: 32, TEXT[745].v: 116, TEXT[746].v: 97, TEXT[747].v: 103, TEXT[748].v: 115, TEXT[749].v: 61, TEXT[750].v: 97, TEXT[751].v: 108 }
std/grid:stored { TEXT[752].v: 112, TEXT[753].v: 104, TEXT[754].v: 97, TEXT[755].v: 44, TEXT[756].v: 98, TEXT[757].v: 101, TEXT[758].v: 116, TEXT[759].v: 97 }
std/grid:stored { TEXT[760].v: 44, TEXT[761].v: 103, TEXT[762].v: 97, TEXT[763].v: 109, TEXT[764].v: 109, TEXT[765].v: 97, TEXT[766].v: 10, TEXT[767].v: 110 }
std/grid:stored { TEXT[768].v: 111, TEXT[769].v: 100, TEXT[770].v: 101, TEXT[771].v: 95, TEXT[772].v: 105, TEXT[773].v: 100, TEXT[774].v: 61, TEXT[775].v: 49 }
std/grid:stored { TEXT[776].v: 49, TEXT[777].v: 50, TEXT[778].v: 44, TEXT[779].v: 32, TEXT[780].v: 114, TEXT[781].v: 101, TEXT[782].v: 103, TEXT[783].v: 105 }
std/grid:stored { TEXT[784].v: 111, TEXT[785].v: 110, TEXT[786].v: 61, TEXT[787].v: 117, TEXT[788].v: 115, TEXT[789].v: 95, TEXT[790].v: 101, TEXT[791].v: 97 }
std/grid:stored { TEXT[792].v: 115, TEXT[793].v: 116, TEXT[794].v: 95, TEXT[795].v: 52, TEXT[796].v: 59, TEXT[797].v: 32, TEXT[798].v: 118, TEXT[799].v: 101 }
std/grid:stored { TEXT[800].v: 114, TEXT[801].v: 61, TEXT[802].v: 52, TEXT[803].v: 46, TEXT[804].v: 56, TEXT[805].v: 55, TEXT[806].v: 32, TEXT[807].v: 124 }
std/grid:stored { TEXT[808].v: 32, TEXT[809].v: 116, TEXT[810].v: 97, TEXT[811].v: 103, TEXT[812].v: 115, TEXT[813].v: 61, TEXT[814].v: 97, TEXT[815].v: 108 }
std/grid:stored { TEXT[816].v: 112, TEXT[817].v: 104, TEXT[818].v: 97, TEXT[819].v: 44, TEXT[820].v: 98, TEXT[821].v: 101, TEXT[822].v: 116, TEXT[823].v: 97 }
std/grid:stored { TEXT[824].v: 44, TEXT[825].v: 103, TEXT[826].v: 97, TEXT[827].v: 109, TEXT[828].v: 109, TEXT[829].v: 97, TEXT[830].v: 10, TEXT[831].v: 110 }
std/grid:stored { TEXT[832].v: 111, TEXT[833].v: 100, TEXT[834].v: 101, TEXT[835].v: 95, TEXT[836].v: 105, TEXT[837].v: 100, TEXT[838].v: 61, TEXT[839].v: 49 }
std/grid:stored { TEXT[840].v: 49, TEXT[841].v: 51, TEXT[842].v: 44, TEXT[843].v: 32, TEXT[844].v: 114, TEXT[845].v: 101, TEXT[846].v: 103, TEXT[847].v: 105 }
std/grid:stored { TEXT[848].v: 111, TEXT[849].v: 110, TEXT[850].v: 61, TEXT[851].v: 117, TEXT[852].v: 115, TEXT[853].v: 95, TEXT[854].v: 101, TEXT[855].v: 97 }
std/grid:stored { TEXT[856].v: 115, TEXT[857].v: 116, TEXT[858].v: 95, TEXT[859].v: 53, TEXT[860].v: 59, TEXT[861].v: 32, TEXT[862].v: 118, TEXT[863].v: 101 }
std/grid:stored { TEXT[864].v: 114, TEXT[865].v: 61, TEXT[866].v: 53, TEXT[867].v: 46, TEXT[868].v: 57, TEXT[869].v: 52, TEXT[870].v: 32, TEXT[871].v: 124 }
std/grid:stored { TEXT[872].v: 32, TEXT[873].v: 116, TEXT[874].v: 97, TEXT[875].v: 103, TEXT[876].v: 115, TEXT[877].v: 61, TEXT[878].v: 97, TEXT[879].v: 108 }
std/grid:stored { TEXT[880].v: 112, TEXT[881].v: 104, TEXT[882].v: 97, TEXT[883].v: 44, TEXT[884].v: 98, TEXT[885].v: 101, TEXT[886].v: 116, TEXT[887].v: 97 }
std/grid:stored { TEXT[888].v: 44, TEXT[889].v: 103, TEXT[890].v: 97, TEXT[891].v: 109, TEXT[892].v: 109, TEXT[893].v: 97, TEXT[894].v: 10, TEXT[895].v: 110 }
std/grid:stored { TEXT[896].v: 111, TEXT[897].v: 100, TEXT[898].v: 101, TEXT[899].v: 95, TEXT[900].v: 105, TEXT[901].v: 100, TEXT[902].v: 61, TEXT[903].v: 49 }
std/grid:stored { TEXT[904].v: 49, TEXT[905].v: 52, TEXT[906].v: 44, TEXT[907].v: 32, TEXT[908].v: 114, TEXT[909].v: 101, TEXT[910].v: 103, TEXT[911].v: 105 }
std/grid:stored { TEXT[912].v: 111, TEXT[913].v: 110, TEXT[914].v: 61, TEXT[915].v: 117, TEXT[916].v: 115, TEXT[917].v: 95, TEXT[918].v: 101, TEXT[919].v: 97 }
std/grid:stored { TEXT[920].v: 115, TEXT[921].v: 116, TEXT[922].v: 95, TEXT[923].v: 54, TEXT[924].v: 59, TEXT[925].v: 32, TEXT[926].v: 118, TEXT[927].v: 101 }
std/grid:stored { TEXT[928].v: 114, TEXT[929].v: 61, TEXT[930].v: 54, TEXT[931].v: 46, TEXT[932].v: 50, TEXT[933].v: 32, TEXT[934].v: 124, TEXT[935].v: 32 }
std/grid:stored { TEXT[936].v: 116, TEXT[937].v: 97, TEXT[938].v: 103, TEXT[939].v: 115, TEXT[940].v: 61, TEXT[941].v: 97, TEXT[942].v: 108, TEXT[943].v: 112 }
std/grid:stored { TEXT[944].v: 104, TEXT[945].v: 97, TEXT[946].v: 44, TEXT[947].v: 98, TEXT[948].v: 101, TEXT[949].v: 116, TEXT[950].v: 97, TEXT[951].v: 44 }
std/grid:stored { TEXT[952].v: 103, TEXT[953].v: 97, TEXT[954].v: 109, TEXT[955].v: 109, TEXT[956].v: 97, TEXT[957].v: 10, TEXT[958].v: 110, TEXT[959].v: 111 }
std/grid:stored { TEXT[960].v: 100, TEXT[961].v: 101, TEXT[962].v: 95, TEXT[963].v: 105, TEXT[964].v: 100, TEXT[965].v: 61, TEXT[966].v: 49, TEXT[967].v: 49 }
std/grid:stored { TEXT[968].v: 53, TEXT[969].v: 44, TEXT[970].v: 32, TEXT[971].v: 114, TEXT[972].v: 101, TEXT[973].v: 103, TEXT[974].v: 105, TEXT[975].v: 111 }
std/grid:stored { TEXT[976].v: 110, TEXT[977].v: 61, TEXT[978].v: 117, TEXT[979].v: 115, TEXT[980].v: 95, TEXT[981].v: 101, TEXT[982].v: 97, TEXT[983].v: 115 }
std/grid:stored { TEXT[984].v: 116, TEXT[985].v: 95, TEXT[986].v: 55, TEXT[987].v: 59, TEXT[988].v: 32, TEXT[989].v: 118, TEXT[990].v: 101, TEXT[991].v: 114 }
std/grid:stored { TEXT[992].v: 61, TEXT[993].v: 55, TEXT[994].v: 46, TEXT[995].v: 57, TEXT[996].v: 32, TEXT[997].v: 124, TEXT[998].v: 32, TEXT[999].v: 116 }
std/grid:stored { TEXT[1000].v: 97, TEXT[1001].v: 103, TEXT[1002].v: 115, TEXT[1003].v: 61, TEXT[1004].v: 97, TEXT[1005].v: 108, TEXT[1006].v: 112, TEXT[1007].v: 104 }
std/grid:stored { TEXT[1008].v: 97, TEXT[1009].v: 44, TEXT[1010].v: 98, TEXT[1011].v: 101, TEXT[1012].v: 116, TEXT[1013].v: 97, TEXT[1014].v: 44, TEXT[1015].v: 103 }
std/grid:stored { TEXT[1016].v: 97, TEXT[1017].v: 109, TEXT[1018].v: 109, TEXT[1019].v: 97, TEXT[1020].v: 10, TEXT[1021].v: 110, TEXT[1022].v: 111, TEXT[1023].v: 100 }
std/grid:stored { TEXT[1024].v: 101, TEXT[1025].v: 95, TEXT[1026].v: 105, TEXT[1027].v: 100, TEXT[1028].v: 61, TEXT[1029].v: 49, TEXT[1030].v: 49, TEXT[1031].v: 54 }
std/grid:stored { TEXT[1032].v: 44, TEXT[1033].v: 32, TEXT[1034].v: 114, TEXT[1035].v: 101, TEXT[1036].v: 103, TEXT[1037].v: 105, TEXT[1038].v: 111, TEXT[1039].v: 110 }
std/grid:stored { TEXT[1040].v: 61, TEXT[1041].v: 117, TEXT[1042].v: 115, TEXT[1043].v: 95, TEXT[1044].v: 101, TEXT[1045].v: 97, TEXT[1046].v: 115, TEXT[1047].v: 116 }
std/grid:stored { TEXT[1048].v: 95, TEXT[1049].v: 56, TEXT[1050].v: 59, TEXT[1051].v: 32, TEXT[1052].v: 118, TEXT[1053].v: 101, TEXT[1054].v: 114, TEXT[1055].v: 61 }
std/grid:stored { TEXT[1056].v: 56, TEXT[1057].v: 46, TEXT[1058].v: 49, TEXT[1059].v: 54, TEXT[1060].v: 32, TEXT[1061].v: 124, TEXT[1062].v: 32, TEXT[1063].v: 116 }
std/grid:stored { TEXT[1064].v: 97, TEXT[1065].v: 103, TEXT[1066].v: 115, TEXT[1067].v: 61, TEXT[1068].v: 97, TEXT[1069].v: 108, TEXT[1070].v: 112, TEXT[1071].v: 104 }
std/grid:stored { TEXT[1072].v: 97, TEXT[1073].v: 44, TEXT[1074].v: 98, TEXT[1075].v: 101, TEXT[1076].v: 116, TEXT[1077].v: 97, TEXT[1078].v: 44, TEXT[1079].v: 103 }
std/grid:stored { TEXT[1080].v: 97, TEXT[1081].v: 109, TEXT[1082].v: 109, TEXT[1083].v: 97, TEXT[1084].v: 10, TEXT[1085].v: 110, TEXT[1086].v: 111, TEXT[1087].v: 100 }
std/grid:stored { TEXT[1088].v: 101, TEXT[1089].v: 95, TEXT[1090].v: 105, TEXT[1091].v: 100, TEXT[1092].v: 61, TEXT[1093].v: 49, TEXT[1094].v: 49, TEXT[1095].v: 55 }
std/grid:stored { TEXT[1096].v: 44, TEXT[1097].v: 32, TEXT[1098].v: 114, TEXT[1099].v: 101, TEXT[1100].v: 103, TEXT[1101].v: 105, TEXT[1102].v: 111, TEXT[1103].v: 110 }
std/grid:stored { TEXT[1104].v: 61, TEXT[1105].v: 117, TEXT[1106].v: 115, TEXT[1107].v: 95, TEXT[1108].v: 101, TEXT[1109].v: 97, TEXT[1110].v: 115, TEXT[1111].v: 116 }
std/grid:stored { TEXT[1112].v: 95, TEXT[1113].v: 57, TEXT[1114].v: 59, TEXT[1115].v: 32, TEXT[1116].v: 118, TEXT[1117].v: 101, TEXT[1118].v: 114, TEXT[1119].v: 61 }
std/grid:stored { TEXT[1120].v: 57, TEXT[1121].v: 46, TEXT[1122].v: 50, TEXT[1123].v: 51, TEXT[1124].v: 32, TEXT[1125].v: 124, TEXT[1126].v: 32, TEXT[1127].v: 116 }
std/grid:stored { TEXT[1128].v: 97, TEXT[1129].v: 103, TEXT[1130].v: 115, TEXT[1131].v: 61, TEXT[1132].v: 97, TEXT[1133].v: 108, TEXT[1134].v: 112, TEXT[1135].v: 104 }
std/grid:stored { TEXT[1136].v: 97, TEXT[1137].v: 44, TEXT[1138].v: 98, TEXT[1139].v: 101, TEXT[1140].v: 116, TEXT[1141].v: 97, TEXT[1142].v: 44, TEXT[1143].v: 103 }
std/grid:stored { TEXT[1144].v: 97, TEXT[1145].v: 109, TEXT[1146].v: 109, TEXT[1147].v: 97, TEXT[1148].v: 10, TEXT[1149].v: 110, TEXT[1150].v: 111, TEXT[1151].v: 100 }
std/grid:stored { TEXT[1152].v: 101, TEXT[1153].v: 95, TEXT[1154].v: 105, TEXT[1155].v: 100, TEXT[1156].v: 61, TEXT[1157].v: 49, TEXT[1158].v: 49, TEXT[1159].v: 56 }
std/grid:stored { TEXT[1160].v: 44, TEXT[1161].v: 32, TEXT[1162].v: 114, TEXT[1163].v: 101, TEXT[1164].v: 103, TEXT[1165].v: 105, TEXT[1166].v: 111, TEXT[1167].v: 110 }
std/grid:stored { TEXT[1168].v: 61, TEXT[1169].v: 117, TEXT[1170].v: 115, TEXT[1171].v: 95, TEXT[1172].v: 101, TEXT[1173].v: 97, TEXT[1174].v: 115, TEXT[1175].v: 116 }
std/grid:stored { TEXT[1176].v: 95, TEXT[1177].v: 49, TEXT[1178].v: 59, TEXT[1179].v: 32, TEXT[1180].v: 118, TEXT[1181].v: 101, TEXT[1182].v: 114, TEXT[1183].v: 61 }
std/grid:stored { TEXT[1184].v: 49, TEXT[1185].v: 46, TEXT[1186].v: 51, TEXT[1187].v: 48, TEXT[1188].v: 32, TEXT[1189].v: 124, TEXT[1190].v: 32, TEXT[1191].v: 116 }
std/grid:stored { TEXT[1192].v: 97, TEXT[1193].v: 103, TEXT[1194].v: 115, TEXT[1195].v: 61, TEXT[1196].v: 97, TEXT[1197].v: 108, TEXT[1198].v: 112, TEXT[1199].v: 104 }
std/grid:stored { TEXT[1200].v: 97, TEXT[1201].v: 44, TEXT[1202].v: 98, TEXT[1203].v: 101, TEXT[1204].v: 116, TEXT[1205].v: 97, TEXT[1206].v: 44, TEXT[1207].v: 103 }
std/grid:stored { TEXT[1208].v: 97, TEXT[1209].v: 109, TEXT[1210].v: 109, TEXT[1211].v: 97, TEXT[1212].v: 10, TEXT[1213].v: 110, TEXT[1214].v: 111, TEXT[1215].v: 100 }
std/grid:stored { TEXT[1216].v: 101, TEXT[1217].v: 95, TEXT[1218].v: 105, TEXT[1219].v: 100, TEXT[1220].v: 61, TEXT[1221].v: 49, TEXT[1222].v: 49, TEXT[1223].v: 57 }
std/grid:stored { TEXT[1224].v: 44, TEXT[1225].v: 32, TEXT[1226].v: 114, TEXT[1227].v: 101, TEXT[1228].v: 103, TEXT[1229].v: 105, TEXT[1230].v: 111, TEXT[1231].v: 110 }
std/grid:stored { TEXT[1232].v: 61, TEXT[1233].v: 117, TEXT[1234].v: 115, TEXT[1235].v: 95, TEXT[1236].v: 101, TEXT[1237].v: 97, TEXT[1238].v: 115, TEXT[1239].v: 116 }
std/grid:stored { TEXT[1240].v: 95, TEXT[1241].v: 50, TEXT[1242].v: 59, TEXT[1243].v: 32, TEXT[1244].v: 118, TEXT[1245].v: 101, TEXT[1246].v: 114, TEXT[1247].v: 61 }
std/grid:stored { TEXT[1248].v: 50, TEXT[1249].v: 46, TEXT[1250].v: 51, TEXT[1251].v: 55, TEXT[1252].v: 32, TEXT[1253].v: 124, TEXT[1254].v: 32, TEXT[1255].v: 116 }
std/grid:stored { TEXT[1256].v: 97, TEXT[1257].v: 103, TEXT[1258].v: 115, TEXT[1259].v: 61, TEXT[1260].v: 97, TEXT[1261].v: 108, TEXT[1262].v: 112, TEXT[1263].v: 104 }
std/grid:stored { TEXT[1264].v: 97, TEXT[1265].v: 44, TEXT[1266].v: 98, TEXT[1267].v: 101, TEXT[1268].v: 116, TEXT[1269].v: 97, TEXT[1270].v: 44, TEXT[1271].v: 103 }
std/grid:stored { TEXT[1272].v: 97, TEXT[1273].v: 109, TEXT[1274].v: 109, TEXT[1275].v: 97, TEXT[1276].v: 10, TEXT[1277].v: 110, TEXT[1278].v: 111, TEXT[1279].v: 100 }
std/grid:stored { TEXT[1280].v: 101, TEXT[1281].v: 95, TEXT[1282].v: 105, TEXT[1283].v: 100, TEXT[1284].v: 61, TEXT[1285].v: 49, TEXT[1286].v: 50, TEXT[1287].v: 48 }
std/grid:stored { TEXT[1288].v: 44, TEXT[1289].v: 32, TEXT[1290].v: 114, TEXT[1291].v: 101, TEXT[1292].v: 103, TEXT[1293].v: 105, TEXT[1294].v: 111, TEXT[1295].v: 110 }
std/grid:stored { TEXT[1296].v: 61, TEXT[1297].v: 117, TEXT[1298].v: 115, TEXT[1299].v: 95, TEXT[1300].v: 101, TEXT[1301].v: 97, TEXT[1302].v: 115, TEXT[1303].v: 116 }
std/grid:stored { TEXT[1304].v: 95, TEXT[1305].v: 51, TEXT[1306].v: 59, TEXT[1307].v: 32, TEXT[1308].v: 118, TEXT[1309].v: 101, TEXT[1310].v: 114, TEXT[1311].v: 61 }
std/grid:stored { TEXT[1312].v: 51, TEXT[1313].v: 46, TEXT[1314].v: 52, TEXT[1315].v: 52, TEXT[1316].v: 32, TEXT[1317].v: 124, TEXT[1318].v: 32, TEXT[1319].v: 116 }
std/grid:stored { TEXT[1320].v: 97, TEXT[1321].v: 103, TEXT[1322].v: 115, TEXT[1323].v: 61, TEXT[1324].v: 97, TEXT[1325].v: 108, TEXT[1326].v: 112, TEXT[1327].v: 104 }
std/grid:stored { TEXT[1328].v: 97, TEXT[1329].v: 44, TEXT[1330].v: 98, TEXT[1331].v: 101, TEXT[1332].v: 116, TEXT[1333].v: 97, TEXT[1334].v: 44, TEXT[1335].v: 103 }
std/grid:stored { TEXT[1336].v: 97, TEXT[1337].v: 109, TEXT[1338].v: 109, TEXT[1339].v: 97, TEXT[1340].v: 10, TEXT[1341].v: 110, TEXT[1342].v: 111, TEXT[1343].v: 100 }
std/grid:stored { TEXT[1344].v: 101, TEXT[1345].v: 95, TEXT[1346].v: 105, TEXT[1347].v: 100, TEXT[1348].v: 61, TEXT[1349].v: 49, TEXT[1350].v: 50, TEXT[1351].v: 49 }
std/grid:stored { TEXT[1352].v: 44, TEXT[1353].v: 32, TEXT[1354].v: 114, TEXT[1355].v: 101, TEXT[1356].v: 103, TEXT[1357].v: 105, TEXT[1358].v: 111, TEXT[1359].v: 110 }
std/grid:stored { TEXT[1360].v: 61, TEXT[1361].v: 117, TEXT[1362].v: 115, TEXT[1363].v: 95, TEXT[1364].v: 101, TEXT[1365].v: 97, TEXT[1366].v: 115, TEXT[1367].v: 116 }
std/grid:stored { TEXT[1368].v: 95, TEXT[1369].v: 52, TEXT[1370].v: 59, TEXT[1371].v: 32, TEXT[1372].v: 118, TEXT[1373].v: 101, TEXT[1374].v: 114, TEXT[1375].v: 61 }
std/grid:stored { TEXT[1376].v: 52, TEXT[1377].v: 46, TEXT[1378].v: 53, TEXT[1379].v: 49, TEXT[1380].v: 32, TEXT[1381].v: 124, TEXT[1382].v: 32, TEXT[1383].v: 116 }
std/grid:stored { TEXT[1384].v: 97, TEXT[1385].v: 103, TEXT[1386].v: 115, TEXT[1387].v: 61, TEXT[1388].v: 97, TEXT[1389].v: 108, TEXT[1390].v: 112, TEXT[1391].v: 104 }
std/grid:stored { TEXT[1392].v: 97, TEXT[1393].v: 44, TEXT[1394].v: 98, TEXT[1395].v: 101, TEXT[1396].v: 116, TEXT[1397].v: 97, TEXT[1398].v: 44, TEXT[1399].v: 103 }
std/grid:stored { TEXT[1400].v: 97, TEXT[1401].v: 109, TEXT[1402].v: 109, TEXT[1403].v: 97, TEXT[1404].v: 10, TEXT[1405].v: 110, TEXT[1406].v: 111, TEXT[1407].v: 100 }
std/grid:stored { TEXT[1408].v: 101, TEXT[1409].v: 95, TEXT[1410].v: 105, TEXT[1411].v: 100, TEXT[1412].v: 61, TEXT[1413].v: 49, TEXT[1414].v: 50, TEXT[1415].v: 50 }
std/grid:stored { TEXT[1416].v: 44, TEXT[1417].v: 32, TEXT[1418].v: 114, TEXT[1419].v: 101, TEXT[1420].v: 103, TEXT[1421].v: 105, TEXT[1422].v: 111, TEXT[1423].v: 110 }
std/grid:stored { TEXT[1424].v: 61, TEXT[1425].v: 117, TEXT[1426].v: 115, TEXT[1427].v: 95, TEXT[1428].v: 101, TEXT[1429].v: 97, TEXT[1430].v: 115, TEXT[1431].v: 116 }
std/grid:stored { TEXT[1432].v: 95, TEXT[1433].v: 53, TEXT[1434].v: 59, TEXT[1435].v: 32, TEXT[1436].v: 118, TEXT[1437].v: 101, TEXT[1438].v: 114, TEXT[1439].v: 61 }
std/grid:stored { TEXT[1440].v: 53, TEXT[1441].v: 46, TEXT[1442].v: 53, TEXT[1443].v: 56, TEXT[1444].v: 32, TEXT[1445].v: 124, TEXT[1446].v: 32, TEXT[1447].v: 116 }
std/grid:stored { TEXT[1448].v: 97, TEXT[1449].v: 103, TEXT[1450].v: 115, TEXT[1451].v: 61, TEXT[1452].v: 97, TEXT[1453].v: 108, TEXT[1454].v: 112, TEXT[1455].v: 104 }
std/grid:stored { TEXT[1456].v: 97, TEXT[1457].v: 44, TEXT[1458].v: 98, TEXT[1459].v: 101, TEXT[1460].v: 116, TEXT[1461].v: 97, TEXT[1462].v: 44, TEXT[1463].v: 103 }
std/grid:stored { TEXT[1464].v: 97, TEXT[1465].v: 109, TEXT[1466].v: 109, TEXT[1467].v: 97, TEXT[1468].v: 10, TEXT[1469].v: 110, TEXT[1470].v: 111, TEXT[1471].v: 100 }
std/grid:stored { TEXT[1472].v: 101, TEXT[1473].v: 95, TEXT[1474].v: 105, TEXT[1475].v: 100, TEXT[1476].v: 61, TEXT[1477].v: 49, TEXT[1478].v: 50, TEXT[1479].v: 51 }
std/grid:stored { TEXT[1480].v: 44, TEXT[1481].v: 32, TEXT[1482].v: 114, TEXT[1483].v: 101, TEXT[1484].v: 103, TEXT[1485].v: 105, TEXT[1486].v: 111, TEXT[1487].v: 110 }
std/grid:stored { TEXT[1488].v: 61, TEXT[1489].v: 117, TEXT[1490].v: 115, TEXT[1491].v: 95, TEXT[1492].v: 101, TEXT[1493].v: 97, TEXT[1494].v: 115, TEXT[1495].v: 116 }
std/grid:stored { TEXT[1496].v: 95, TEXT[1497].v: 54, TEXT[1498].v: 59, TEXT[1499].v: 32, TEXT[1500].v: 118, TEXT[1501].v: 101, TEXT[1502].v: 114, TEXT[1503].v: 61 }
std/grid:stored { TEXT[1504].v: 54, TEXT[1505].v: 46, TEXT[1506].v: 54, TEXT[1507].v: 53, TEXT[1508].v: 32, TEXT[1509].v: 124, TEXT[1510].v: 32, TEXT[1511].v: 116 }
std/grid:stored { TEXT[1512].v: 97, TEXT[1513].v: 103, TEXT[1514].v: 115, TEXT[1515].v: 61, TEXT[1516].v: 97, TEXT[1517].v: 108, TEXT[1518].v: 112, TEXT[1519].v: 104 }
std/grid:stored { TEXT[1520].v: 97, TEXT[1521].v: 44, TEXT[1522].v: 98, TEXT[1523].v: 101, TEXT[1524].v: 116, TEXT[1525].v: 97, TEXT[1526].v: 44, TEXT[1527].v: 103 }
std/grid:stored { TEXT[1528].v: 97, TEXT[1529].v: 109, TEXT[1530].v: 109, TEXT[1531].v: 97, TEXT[1532].v: 10, TEXT[1533].v: 110, TEXT[1534].v: 111, TEXT[1535].v: 100 }
std/grid:stored { TEXT[1536].v: 101, TEXT[1537].v: 95, TEXT[1538].v: 105, TEXT[1539].v: 100, TEXT[1540].v: 61, TEXT[1541].v: 49, TEXT[1542].v: 50, TEXT[1543].v: 52 }
std/grid:stored { TEXT[1544].v: 44, TEXT[1545].v: 32, TEXT[1546].v: 114, TEXT[1547].v: 101, TEXT[1548].v: 103, TEXT[1549].v: 105, TEXT[1550].v: 111, TEXT[1551].v: 110 }
std/grid:stored { TEXT[1552].v: 61, TEXT[1553].v: 117, TEXT[1554].v: 115, TEXT[1555].v: 95, TEXT[1556].v: 101, TEXT[1557].v: 97, TEXT[1558].v: 115, TEXT[1559].v: 116 }
std/grid:stored { TEXT[1560].v: 95, TEXT[1561].v: 55, TEXT[1562].v: 59, TEXT[1563].v: 32, TEXT[1564].v: 118, TEXT[1565].v: 101, TEXT[1566].v: 114, TEXT[1567].v: 61 }
std/grid:stored { TEXT[1568].v: 55, TEXT[1569].v: 46, TEXT[1570].v: 55, TEXT[1571].v: 50, TEXT[1572].v: 32, TEXT[1573].v: 124, TEXT[1574].v: 32, TEXT[1575].v: 116 }
std/grid:stored { TEXT[1576].v: 97, TEXT[1577].v: 103, TEXT[1578].v: 115, TEXT[1579].v: 61, TEXT[1580].v: 97, TEXT[1581].v: 108, TEXT[1582].v: 112, TEXT[1583].v: 104 }
std/grid:stored { TEXT[1584].v: 97, TEXT[1585].v: 44, TEXT[1586].v: 98, TEXT[1587].v: 101, TEXT[1588].v: 116, TEXT[1589].v: 97, TEXT[1590].v: 44, TEXT[1591].v: 103 }
std/grid:stored { TEXT[1592].v: 97, TEXT[1593].v: 109, TEXT[1594].v: 109, TEXT[1595].v: 97, TEXT[1596].v: 10, TEXT[1597].v: 110, TEXT[1598].v: 111, TEXT[1599].v: 100 }
std/grid:stored { TEXT[1600].v: 101, TEXT[1601].v: 95, TEXT[1602].v: 105, TEXT[1603].v: 100, TEXT[1604].v: 61, TEXT[1605].v: 49, TEXT[1606].v: 50, TEXT[1607].v: 53 }
std/grid:stored { TEXT[1608].v: 44, TEXT[1609].v: 32, TEXT[1610].v: 114, TEXT[1611].v: 101, TEXT[1612].v: 103, TEXT[1613].v: 105, TEXT[1614].v: 111, TEXT[1615].v: 110 }
std/grid:stored { TEXT[1616].v: 61, TEXT[1617].v: 117, TEXT[1618].v: 115, TEXT[1619].v: 95, TEXT[1620].v: 101, TEXT[1621].v: 97, TEXT[1622].v: 115, TEXT[1623].v: 116 }
std/grid:stored { TEXT[1624].v: 95, TEXT[1625].v: 56, TEXT[1626].v: 59, TEXT[1627].v: 32, TEXT[1628].v: 118, TEXT[1629].v: 101, TEXT[1630].v: 114, TEXT[1631].v: 61 }
std/grid:stored { TEXT[1632].v: 56, TEXT[1633].v: 46, TEXT[1634].v: 55, TEXT[1635].v: 57, TEXT[1636].v: 32, TEXT[1637].v: 124, TEXT[1638].v: 32, TEXT[1639].v: 116 }
std/grid:stored { TEXT[1640].v: 97, TEXT[1641].v: 103, TEXT[1642].v: 115, TEXT[1643].v: 61, TEXT[1644].v: 97, TEXT[1645].v: 108, TEXT[1646].v: 112, TEXT[1647].v: 104 }
std/grid:stored { TEXT[1648].v: 97, TEXT[1649].v: 44, TEXT[1650].v: 98, TEXT[1651].v: 101, TEXT[1652].v: 116, TEXT[1653].v: 97, TEXT[1654].v: 44, TEXT[1655].v: 103 }
std/grid:stored { TEXT[1656].v: 97, TEXT[1657].v: 109, TEXT[1658].v: 109, TEXT[1659].v: 97, TEXT[1660].v: 10, TEXT[1661].v: 110, TEXT[1662].v: 111, TEXT[1663].v: 100 }
std/grid:stored { TEXT[1664].v: 101, TEXT[1665].v: 95, TEXT[1666].v: 105, TEXT[1667].v: 100, TEXT[1668].v: 61, TEXT[1669].v: 49, TEXT[1670].v: 50, TEXT[1671].v: 54 }
std/grid:stored { TEXT[1672].v: 44, TEXT[1673].v: 32, TEXT[1674].v: 114, TEXT[1675].v: 101, TEXT[1676].v: 103, TEXT[1677].v: 105, TEXT[1678].v: 111, TEXT[1679].v: 110 }
std/grid:stored { TEXT[1680].v: 61, TEXT[1681].v: 117, TEXT[1682].v: 115, TEXT[1683].v: 95, TEXT[1684].v: 101, TEXT[1685].v: 97, TEXT[1686].v: 115, TEXT[1687].v: 116 }
std/grid:stored { TEXT[1688].v: 95, TEXT[1689].v: 57, TEXT[1690].v: 59, TEXT[1691].v: 32, TEXT[1692].v: 118, TEXT[1693].v: 101, TEXT[1694].v: 114, TEXT[1695].v: 61 }
std/grid:stored { TEXT[1696].v: 57, TEXT[1697].v: 46, TEXT[1698].v: 56, TEXT[1699].v: 54, TEXT[1700].v: 32, TEXT[1701].v: 124, TEXT[1702].v: 32, TEXT[1703].v: 116 }
std/grid:stored { TEXT[1704].v: 97, TEXT[1705].v: 103, TEXT[1706].v: 115, TEXT[1707].v: 61, TEXT[1708].v: 97, TEXT[1709].v: 108, TEXT[1710].v: 112, TEXT[1711].v: 104 }
std/grid:stored { TEXT[1712].v: 97, TEXT[1713].v: 44, TEXT[1714].v: 98, TEXT[1715].v: 101, TEXT[1716].v: 116, TEXT[1717].v: 97, TEXT[1718].v: 44, TEXT[1719].v: 103 }
std/grid:stored { TEXT[1720].v: 97, TEXT[1721].v: 109, TEXT[1722].v: 109, TEXT[1723].v: 97, TEXT[1724].v: 10, TEXT[1725].v: 110, TEXT[1726].v: 111, TEXT[1727].v: 100 }
std/grid:stored { TEXT[1728].v: 101, TEXT[1729].v: 95, TEXT[1730].v: 105, TEXT[1731].v: 100, TEXT[1732].v: 61, TEXT[1733].v: 49, TEXT[1734].v: 50, TEXT[1735].v: 55 }
std/grid:stored { TEXT[1736].v: 44, TEXT[1737].v: 32, TEXT[1738].v: 114, TEXT[1739].v: 101, TEXT[1740].v: 103, TEXT[1741].v: 105, TEXT[1742].v: 111, TEXT[1743].v: 110 }
std/grid:stored { TEXT[1744].v: 61, TEXT[1745].v: 117, TEXT[1746].v: 115, TEXT[1747].v: 95, TEXT[1748].v: 101, TEXT[1749].v: 97, TEXT[1750].v: 115, TEXT[1751].v: 116 }
std/grid:stored { TEXT[1752].v: 95, TEXT[1753].v: 49, TEXT[1754].v: 59, TEXT[1755].v: 32, TEXT[1756].v: 118, TEXT[1757].v: 101, TEXT[1758].v: 114, TEXT[1759].v: 61 }
std/grid:stored { TEXT[1760].v: 49, TEXT[1761].v: 46, TEXT[1762].v: 57, TEXT[1763].v: 51, TEXT[1764].v: 32, TEXT[1765].v: 124, TEXT[1766].v: 32, TEXT[1767].v: 116 }
std/grid:stored { TEXT[1768].v: 97, TEXT[1769].v: 103, TEXT[1770].v: 115, TEXT[1771].v: 61, TEXT[1772].v: 97, TEXT[1773].v: 108, TEXT[1774].v: 112, TEXT[1775].v: 104 }
std/grid:stored { TEXT[1776].v: 97, TEXT[1777].v: 44, TEXT[1778].v: 98, TEXT[1779].v: 101, TEXT[1780].v: 116, TEXT[1781].v: 97, TEXT[1782].v: 44, TEXT[1783].v: 103 }
std/grid:stored { TEXT[1784].v: 97, TEXT[1785].v: 109, TEXT[1786].v: 109, TEXT[1787].v: 97, TEXT[1788].v: 10, TEXT[1789].v: 110, TEXT[1790].v: 111, TEXT[1791].v: 100 }
std/grid:stored { TEXT[1792].v: 101, TEXT[1793].v: 95, TEXT[1794].v: 105, TEXT[1795].v: 100, TEXT[1796].v: 61, TEXT[1797].v: 49, TEXT[1798].v: 50, TEXT[1799].v: 56 }
std/grid:stored { TEXT[1800].v: 44, TEXT[1801].v: 32, TEXT[1802].v: 114, TEXT[1803].v: 101, TEXT[1804].v: 103, TEXT[1805].v: 105, TEXT[1806].v: 111, TEXT[1807].v: 110 }
std/grid:stored { TEXT[1808].v: 61, TEXT[1809].v: 117, TEXT[1810].v: 115, TEXT[1811].v: 95, TEXT[1812].v: 101, TEXT[1813].v: 97, TEXT[1814].v: 115, TEXT[1815].v: 116 }
std/grid:stored { TEXT[1816].v: 95, TEXT[1817].v: 50, TEXT[1818].v: 59, TEXT[1819].v: 32, TEXT[1820].v: 118, TEXT[1821].v: 101, TEXT[1822].v: 114, TEXT[1823].v: 61 }
std/grid:stored { TEXT[1824].v: 50, TEXT[1825].v: 46, TEXT[1826].v: 49, TEXT[1827].v: 32, TEXT[1828].v: 124, TEXT[1829].v: 32, TEXT[1830].v: 116, TEXT[1831].v: 97 }
std/grid:stored { TEXT[1832].v: 103, TEXT[1833].v: 115, TEXT[1834].v: 61, TEXT[1835].v: 97, TEXT[1836].v: 108, TEXT[1837].v: 112, TEXT[1838].v: 104, TEXT[1839].v: 97 }
std/grid:stored { TEXT[1840].v: 44, TEXT[1841].v: 98, TEXT[1842].v: 101, TEXT[1843].v: 116, TEXT[1844].v: 97, TEXT[1845].v: 44, TEXT[1846].v: 103, TEXT[1847].v: 97 }
std/grid:stored { TEXT[1848].v: 109, TEXT[1849].v: 109, TEXT[1850].v: 97, TEXT[1851].v: 10, TEXT[1852].v: 110, TEXT[1853].v: 111, TEXT[1854].v: 100, TEXT[1855].v: 101 }
std/grid:stored { TEXT[1856].v: 95, TEXT[1857].v: 105, TEXT[1858].v: 100, TEXT[1859].v: 61, TEXT[1860].v: 49, TEXT[1861].v: 50, TEXT[1862].v: 57, TEXT[1863].v: 44 }
std/grid:stored { TEXT[1864].v: 32, TEXT[1865].v: 114, TEXT[1866].v: 101, TEXT[1867].v: 103, TEXT[1868].v: 105, TEXT[1869].v: 111, TEXT[1870].v: 110, TEXT[1871].v: 61 }
std/grid:stored { TEXT[1872].v: 117, TEXT[1873].v: 115, TEXT[1874].v: 95, TEXT[1875].v: 101, TEXT[1876].v: 97, TEXT[1877].v: 115, TEXT[1878].v: 116, TEXT[1879].v: 95 }
std/grid:stored { TEXT[1880].v: 51, TEXT[1881].v: 59, TEXT[1882].v: 32, TEXT[1883].v: 118, TEXT[1884].v: 101, TEXT[1885].v: 114, TEXT[1886].v: 61, TEXT[1887].v: 51 }
std/grid:stored { TEXT[1888].v: 46, TEXT[1889].v: 56, TEXT[1890].v: 32, TEXT[1891].v: 124, TEXT[1892].v: 32, TEXT[1893].v: 116, TEXT[1894].v: 97, TEXT[1895].v: 103 }
std/grid:stored { TEXT[1896].v: 115, TEXT[1897].v: 61, TEXT[1898].v: 97, TEXT[1899].v: 108, TEXT[1900].v: 112, TEXT[1901].v: 104, TEXT[1902].v: 97, TEXT[1903].v: 44 }
std/grid:stored { TEXT[1904].v: 98, TEXT[1905].v: 101, TEXT[1906].v: 116, TEXT[1907].v: 97, TEXT[1908].v: 44, TEXT[1909].v: 103, TEXT[1910].v: 97, TEXT[1911].v: 109 }
std/grid:stored { TEXT[1912].v: 109, TEXT[1913].v: 97, TEXT[1914].v: 10, TEXT[1915].v: 110, TEXT[1916].v: 111, TEXT[1917].v: 100, TEXT[1918].v: 101, TEXT[1919].v: 95 }
std/grid:stored { TEXT[1920].v: 105, TEXT[1921].v: 100, TEXT[1922].v: 61, TEXT[1923].v: 49, TEXT[1924].v: 51, TEXT[1925].v: 48, TEXT[1926].v: 44, TEXT[1927].v: 32 }
std/grid:stored { TEXT[1928].v: 114, TEXT[1929].v: 101, TEXT[1930].v: 103, TEXT[1931].v: 105, TEXT[1932].v: 111, TEXT[1933].v: 110, TEXT[1934].v: 61, TEXT[1935].v: 117 }
std/grid:stored { TEXT[1936].v: 115, TEXT[1937].v: 95, TEXT[1938].v: 101, TEXT[1939].v: 97, TEXT[1940].v: 115, TEXT[1941].v: 116, TEXT[1942].v: 95, TEXT[1943].v: 52 }
std/grid:stored { TEXT[1944].v: 59, TEXT[1945].v: 32, TEXT[1946].v: 118, TEXT[1947].v: 101, TEXT[1948].v: 114, TEXT[1949].v: 61, TEXT[1950].v: 52, TEXT[1951].v: 46 }
std/grid:stored { TEXT[1952].v: 49, TEXT[1953].v: 53, TEXT[1954].v: 32, TEXT[1955].v: 124, TEXT[1956].v: 32, TEXT[1957].v: 116, TEXT[1958].v: 97, TEXT[1959].v: 103 }
std/grid:stored { TEXT[1960].v: 115, TEXT[1961].v: 61, TEXT[1962].v: 97, TEXT[1963].v: 108, TEXT[1964].v: 112, TEXT[1965].v: 104, TEXT[1966].v: 97, TEXT[1967].v: 44 }
std/grid:stored { TEXT[1968].v: 98, TEXT[1969].v: 101, TEXT[1970].v: 116, TEXT[1971].v: 97, TEXT[1972].v: 44, TEXT[1973].v: 103, TEXT[1974].v: 97, TEXT[1975].v: 109 }
std/grid:stored { TEXT[1976].v: 109, TEXT[1977].v: 97, TEXT[1978].v: 10, TEXT[1979].v: 110, TEXT[1980].v: 111, TEXT[1981].v: 100, TEXT[1982].v: 101, TEXT[1983].v: 95 }
std/grid:stored { TEXT[1984].v: 105, TEXT[1985].v: 100, TEXT[1986].v: 61, TEXT[1987].v: 49, TEXT[1988].v: 51, TEXT[1989].v: 49, TEXT[1990].v: 44, TEXT[1991].v: 32 }
std/grid:stored { TEXT[1992].v: 114, TEXT[1993].v: 101, TEXT[1994].v: 103, TEXT[1995].v: 105, TEXT[1996].v: 111, TEXT[1997].v: 110, TEXT[1998].v: 61, TEXT[1999].v: 117 }
std/grid:stored { TEXT[2000].v: 115, TEXT[2001].v: 95, TEXT[2002].v: 101, TEXT[2003].v: 97, TEXT[2004].v: 115, TEXT[2005].v: 116, TEXT[2006].v: 95, TEXT[2007].v: 53 }
std/grid:stored { TEXT[2008].v: 59, TEXT[2009].v: 32, TEXT[2010].v: 118, TEXT[2011].v: 101, TEXT[2012].v: 114, TEXT[2013].v: 61, TEXT[2014].v: 53, TEXT[2015].v: 46 }
std/grid:stored { TEXT[2016].v: 50, TEXT[2017].v: 50, TEXT[2018].v: 32, TEXT[2019].v: 124, TEXT[2020].v: 32, TEXT[2021].v: 116, TEXT[2022].v: 97, TEXT[2023].v: 103 }
std/grid:stored { TEXT[2024].v: 115, TEXT[2025].v: 61, TEXT[2026].v: 97, TEXT[2027].v: 108, TEXT[2028].v: 112, TEXT[2029].v: 104, TEXT[2030].v: 97, TEXT[2031].v: 44 }
std/grid:stored { TEXT[2032].v: 98, TEXT[2033].v: 101, TEXT[2034].v: 116, TEXT[2035].v: 97, TEXT[2036].v: 44, TEXT[2037].v: 103, TEXT[2038].v: 97, TEXT[2039].v: 109 }
std/grid:stored { TEXT[2040].v: 109, TEXT[2041].v: 97, TEXT[2042].v: 10, TEXT[2043].v: 110, TEXT[2044].v: 111, TEXT[2045].v: 100, TEXT[2046].v: 101, TEXT[2047].v: 95 }
std/grid:stored { TEXT[2048].v: 105, TEXT[2049].v: 100, TEXT[2050].v: 61, TEXT[2051].v: 49, TEXT[2052].v: 51, TEXT[2053].v: 50, TEXT[2054].v: 44, TEXT[2055].v: 32 }
std/grid:stored { TEXT[2056].v: 114, TEXT[2057].v: 101, TEXT[2058].v: 103, TEXT[2059].v: 105, TEXT[2060].v: 111, TEXT[2061].v: 110, TEXT[2062].v: 61, TEXT[2063].v: 117 }
std/grid:stored { TEXT[2064].v: 115, TEXT[2065].v: 95, TEXT[2066].v: 101, TEXT[2067].v: 97, TEXT[2068].v: 115, TEXT[2069].v: 116, TEXT[2070].v: 95, TEXT[2071].v: 54 }
std/grid:stored { TEXT[2072].v: 59, TEXT[2073].v: 32, TEXT[2074].v: 118, TEXT[2075].v: 101, TEXT[2076].v: 114, TEXT[2077].v: 61, TEXT[2078].v: 54, TEXT[2079].v: 46 }
std/grid:stored { TEXT[2080].v: 50, TEXT[2081].v: 57, TEXT[2082].v: 32, TEXT[2083].v: 124, TEXT[2084].v: 32, TEXT[2085].v: 116, TEXT[2086].v: 97, TEXT[2087].v: 103 }
std/grid:stored { TEXT[2088].v: 115, TEXT[2089].v: 61, TEXT[2090].v: 97, TEXT[2091].v: 108, TEXT[2092].v: 112, TEXT[2093].v: 104, TEXT[2094].v: 97, TEXT[2095].v: 44 }
std/grid:stored { TEXT[2096].v: 98, TEXT[2097].v: 101, TEXT[2098].v: 116, TEXT[2099].v: 97, TEXT[2100].v: 44, TEXT[2101].v: 103, TEXT[2102].v: 97, TEXT[2103].v: 109 }
std/grid:stored { TEXT[2104].v: 109, TEXT[2105].v: 97, TEXT[2106].v: 10, TEXT[2107].v: 110, TEXT[2108].v: 111, TEXT[2109].v: 100, TEXT[2110].v: 101, TEXT[2111].v: 95 }
std/grid:stored { TEXT[2112].v: 105, TEXT[2113].v: 100, TEXT[2114].v: 61, TEXT[2115].v: 49, TEXT[2116].v: 51, TEXT[2117].v: 51, TEXT[2118].v: 44, TEXT[2119].v: 32 }
std/grid:stored { TEXT[2120].v: 114, TEXT[2121].v: 101, TEXT[2122].v: 103, TEXT[2123].v: 105, TEXT[2124].v: 111, TEXT[2125].v: 110, TEXT[2126].v: 61, TEXT[2127].v: 117 }
std/grid:stored { TEXT[2128].v: 115, TEXT[2129].v: 95, TEXT[2130].v: 101, TEXT[2131].v: 97, TEXT[2132].v: 115, TEXT[2133].v: 116, TEXT[2134].v: 95, TEXT[2135].v: 55 }
std/grid:stored { TEXT[2136].v: 59, TEXT[2137].v: 32, TEXT[2138].v: 118, TEXT[2139].v: 101, TEXT[2140].v: 114, TEXT[2141].v: 61, TEXT[2142].v: 55, TEXT[2143].v: 46 }
std/grid:stored { TEXT[2144].v: 51, TEXT[2145].v: 54, TEXT[2146].v: 32, TEXT[2147].v: 124, TEXT[2148].v: 32, TEXT[2149].v: 116, TEXT[2150].v: 97, TEXT[2151].v: 103 }
std/grid:stored { TEXT[2152].v: 115, TEXT[2153].v: 61, TEXT[2154].v: 97, TEXT[2155].v: 108, TEXT[2156].v: 112, TEXT[2157].v: 104, TEXT[2158].v: 97, TEXT[2159].v: 44 }
std/grid:stored { TEXT[2160].v: 98, TEXT[2161].v: 101, TEXT[2162].v: 116, TEXT[2163].v: 97, TEXT[2164].v: 44, TEXT[2165].v: 103, TEXT[2166].v: 97, TEXT[2167].v: 109 }
std/grid:stored { TEXT[2168].v: 109, TEXT[2169].v: 97, TEXT[2170].v: 10, TEXT[2171].v: 110, TEXT[2172].v: 111, TEXT[2173].v: 100, TEXT[2174].v: 101, TEXT[2175].v: 95 }
std/grid:stored { TEXT[2176].v: 105, TEXT[2177].v: 100, TEXT[2178].v: 61, TEXT[2179].v: 49, TEXT[2180].v: 51, TEXT[2181].v: 52, TEXT[2182].v: 44, TEXT[2183].v: 32 }
std/grid:stored { TEXT[2184].v: 114, TEXT[2185].v: 101, TEXT[2186].v: 103, TEXT[2187].v: 105, TEXT[2188].v: 111, TEXT[2189].v: 110, TEXT[2190].v: 61, TEXT[2191].v: 117 }
std/grid:stored { TEXT[2192].v: 115, TEXT[2193].v: 95, TEXT[2194].v: 101, TEXT[2195].v: 97, TEXT[2196].v: 115, TEXT[2197].v: 116, TEXT[2198].v: 95, TEXT[2199].v: 56 }
std/grid:stored { TEXT[2200].v: 59, TEXT[2201].v: 32, TEXT[2202].v: 118, TEXT[2203].v: 101, TEXT[2204].v: 114, TEXT[2205].v: 61, TEXT[2206].v: 56, TEXT[2207].v: 46 }
std/grid:stored { TEXT[2208].v: 52, TEXT[2209].v: 51, TEXT[2210].v: 32, TEXT[2211].v: 124, TEXT[2212].v: 32, TEXT[2213].v: 116, TEXT[2214].v: 97, TEXT[2215].v: 103 }
std/grid:stored { TEXT[2216].v: 115, TEXT[2217].v: 61, TEXT[2218].v: 97, TEXT[2219].v: 108, TEXT[2220].v: 112, TEXT[2221].v: 104, TEXT[2222].v: 97, TEXT[2223].v: 44 }
std/grid:stored { TEXT[2224].v: 98, TEXT[2225].v: 101, TEXT[2226].v: 116, TEXT[2227].v: 97, TEXT[2228].v: 44, TEXT[2229].v: 103, TEXT[2230].v: 97, TEXT[2231].v: 109 }
std/grid:stored { TEXT[2232].v: 109, TEXT[2233].v: 97, TEXT[2234].v: 10, TEXT[2235].v: 110, TEXT[2236].v: 111, TEXT[2237].v: 100, TEXT[2238].v: 101, TEXT[2239].v: 95 }
std/grid:stored { TEXT[2240].v: 105, TEXT[2241].v: 100, TEXT[2242].v: 61, TEXT[2243].v: 49, TEXT[2244].v: 51, TEXT[2245].v: 53, TEXT[2246].v: 44, TEXT[2247].v: 32 }
std/grid:stored { TEXT[2248].v: 114, TEXT[2249].v: 101, TEXT[2250].v: 103, TEXT[2251].v: 105, TEXT[2252].v: 111, TEXT[2253].v: 110, TEXT[2254].v: 61, TEXT[2255].v: 117 }
std/grid:stored { TEXT[2256].v: 115, TEXT[2257].v: 95, TEXT[2258].v: 101, TEXT[2259].v: 97, TEXT[2260].v: 115, TEXT[2261].v: 116, TEXT[2262].v: 95, TEXT[2263].v: 57 }
std/grid:stored { TEXT[2264].v: 59, TEXT[2265].v: 32, TEXT[2266].v: 118, TEXT[2267].v: 101, TEXT[2268].v: 114, TEXT[2269].v: 61, TEXT[2270].v: 57, TEXT[2271].v: 46 }
std/grid:stored { TEXT[2272].v: 53, TEXT[2273].v: 48, TEXT[2274].v: 32, TEXT[2275].v: 124, TEXT[2276].v: 32, TEXT[2277].v: 116, TEXT[2278].v: 97, TEXT[2279].v: 103 }
std/grid:stored { TEXT[2280].v: 115, TEXT[2281].v: 61, TEXT[2282].v: 97, TEXT[2283].v: 108, TEXT[2284].v: 112, TEXT[2285].v: 104, TEXT[2286].v: 97, TEXT[2287].v: 44 }
std/grid:stored { TEXT[2288].v: 98, TEXT[2289].v: 101, TEXT[2290].v: 116, TEXT[2291].v: 97, TEXT[2292].v: 44, TEXT[2293].v: 103, TEXT[2294].v: 97, TEXT[2295].v: 109 }
std/grid:stored { TEXT[2296].v: 109, TEXT[2297].v: 97, TEXT[2298].v: 10 }
std/grid:stored { TL[0].v: 2299, TL[1].v: 0, TL[2].v: 0, TL[3].v: 0 }
// entry: tables+text stores above; init ACC, run 1200 iters
std/grid:stored { ACC[0].v: 0, ACC[1].v: 0, ACC[2].v: 0, ST[0].v: 0 }
|> iters(): _
|> fin(): _

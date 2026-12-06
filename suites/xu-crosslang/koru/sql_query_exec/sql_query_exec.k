import std/io
import std/grid

std/grid:new(CID, size: 8192) { v: 0[i64] }
std/grid:new(REG, size: 8192) { v: 0[i64] }
std/grid:new(TIER, size: 8192) { v: 0[i64] }
std/grid:new(HTK, size: 16384) { v: -1[i64] }
std/grid:new(HTV, size: 16384) { v: -1[i64] }
std/grid:new(OCID, size: 200000) { v: 0[i64] }
std/grid:new(OCAT, size: 200000) { v: 0[i64] }
std/grid:new(OAMT, size: 200000) { v: 0[i64] }
std/grid:new(OST, size: 200000) { v: 0[i64] }
std/grid:new(GCNT, size: 512) { v: 0[i64] }
std/grid:new(GREV, size: 512) { v: 0[i64] }
std/grid:new(ACT, size: 512) { v: 0[i64] }
std/grid:new(ACC, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=i 2=slot 3=found 4=cidw 5=gb 6=total_rows 7=ck 8=rnd 9=min_amt 10=b 11=acnt 12=amt 13=tier 14=found2 15=tmp

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> ret0(): _ -> 0

// hash: slot = ((cid*2654435761)>>16) & 16383 = rem(divTrunc(cid*2654435761,65536),16384)
pub tor hslot { cid: i64 } -> i64
hslot = idv(v: @rem(@divTrunc(cid * 2654435761, 65536), 16384)): s -> s

// ---- customer gen ----
pub tor genc { i: i64 } -> i64
genc = if(i >= 8192)
| then -> 0
| else
    // cid = 100000 + i*7 + rng%5
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 5)): c5
    |> idv(v: 100000 + i * 7 + c5): cid
    |> std/grid:stored { CID[@as(usize, @intCast(i))].v: cid }
    // reg = rng%16
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 16)): rg
    |> std/grid:stored { REG[@as(usize, @intCast(i))].v: rg }
    // tier = rng%4
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 4)): tr
    |> std/grid:stored { TIER[@as(usize, @intCast(i))].v: tr }
    // ht insert: probe from hslot(cid)
    |> hslot(cid): sl
    |> htins(sl, cid, i): _
    |> genc(i: i + 1): q -> q

pub tor htins { sl: i64, cid: i64, i: i64 } -> i64
htins = idv(v: HTK[@as(usize, @intCast(sl))].v): hk
    |> ifht1(hk, sl, cid, i): _
    |> ret0(): _ -> 0

pub tor ifht1 { hk: i64, sl: i64, cid: i64, i: i64 } -> i64
ifht1 = if(hk == -1)
| then
    |> std/grid:stored { HTK[@as(usize, @intCast(sl))].v: cid, HTV[@as(usize, @intCast(sl))].v: i }
    |> ret0(): _ -> 0
| else
    // slot = (slot+1) & 16383 = rem(slot+1,16384)
    |> idv(v: @rem(sl + 1, 16384)): ns
    |> htins(sl: ns, cid, i): _
    |> ret0(): _ -> 0

// ---- order gen ----
pub tor geno { i: i64 } -> i64
geno = if(i >= 200000)
| then -> 0
| else
    // cid: rng%20<17 -> cust_id[rng%n_cust] else 9000000+rng%50000 (extra lcg each branch)
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 20)): r20
    |> ifoc1(r20, i): _
    // cat = rng%32
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 32)): ct
    |> std/grid:stored { OCAT[@as(usize, @intCast(i))].v: ct }
    // amt = 100 + rng%2000
    |> lcg(): _
    |> idv(v: 100 + @rem(ACC[0].v, 2000)): am
    |> std/grid:stored { OAMT[@as(usize, @intCast(i))].v: am }
    // status: rng%5!=0 ->1 else 0
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 5)): r5
    |> std/grid:stored { OST[@as(usize, @intCast(i))].v: if(r5 != 0) 1 else 0 }
    |> geno(i: i + 1): q -> q

pub tor ifoc1 { r20: i64, i: i64 } -> i64
ifoc1 = if(r20 < 17)
| then
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 8192)): ci
    |> idv(v: CID[@as(usize, @intCast(ci))].v): cv
    |> std/grid:stored { OCID[@as(usize, @intCast(i))].v: cv }
    |> ret0(): _ -> 0
| else
    |> lcg(): _
    |> idv(v: 9000000 + @rem(ACC[0].v, 50000)): cv
    |> std/grid:stored { OCID[@as(usize, @intCast(i))].v: cv }
    |> ret0(): _ -> 0

// ---- reset grp arrays for round ----
pub tor greset { b: i64 } -> i64
greset = if(b >= 512)
| then -> 0
| else
    |> std/grid:stored { GCNT[@as(usize, @intCast(b))].v: 0, GREV[@as(usize, @intCast(b))].v: 0 }
    |> greset(b: b + 1): q -> q

// ---- order scan for round: i=0..199999 ----
// skip: status!=1, amt<min_amt, found==-1, tier==0; else gb=reg*32+cat accumulate
pub tor oscan { i: i64 } -> i64
oscan = if(i >= 200000)
| then -> 0
| else
    |> idv(v: OST[@as(usize, @intCast(i))].v): stt
    |> ifos1(stt, i): _
    |> oscan(i: i + 1): q -> q

pub tor ifos1 { stt: i64, i: i64 } -> i64
ifos1 = if(stt != 1)
| then -> 0
| else
    |> idv(v: OAMT[@as(usize, @intCast(i))].v): am
    |> ifos2(am, i): _
    |> ret0(): _ -> 0

pub tor ifos2 { am: i64, i: i64 } -> i64
ifos2 = if(am < ACC[9].v)
| then -> 0
| else
    // hash probe for OCID[i]
    |> idv(v: OCID[@as(usize, @intCast(i))].v): cid
    |> std/grid:stored { ACC[4].v: cid, ACC[15].v: i }
    |> hslot(cid): sl
    |> htfind(sl, cid): _
    |> ret0(): _ -> 0

pub tor htfind { sl: i64, cid: i64 } -> i64
htfind = idv(v: HTK[@as(usize, @intCast(sl))].v): hk
    |> ifhf1(hk, sl, cid): _
    |> ret0(): _ -> 0

pub tor ifhf1 { hk: i64, sl: i64, cid: i64 } -> i64
ifhf1 = if(hk == -1)
| then
    // found=-1 -> skip order
    |> ret0(): _ -> 0
| else
    |> if(hk == cid)
        | then
            |> idv(v: HTV[@as(usize, @intCast(sl))].v): fv
            |> std/grid:stored { ACC[3].v: fv }
            |> ifos3(fv): _
            |> ret0(): _ -> 0
        | else
            |> idv(v: @rem(sl + 1, 16384)): ns
            |> htfind(sl: ns, cid): _
            |> ret0(): _ -> 0

// ifos3 — found!=-1: tier=cust_tier[found]; tier==0 skip; gb=reg*32+cat; accumulate
pub tor ifos3 { fv: i64 } -> i64
ifos3 = idv(v: TIER[@as(usize, @intCast(fv))].v): tr
    |> ifos4(tr, fv): _
    |> ret0(): _ -> 0

pub tor ifos4 { tr: i64, fv: i64 } -> i64
ifos4 = if(tr == 0)
| then -> 0
| else
    // gb = reg[fv]*32 + cat[ACC[15]]
    |> idv(v: REG[@as(usize, @intCast(fv))].v * 32 + OCAT[@as(usize, @intCast(ACC[15].v))].v): gb
    |> idv(v: OAMT[@as(usize, @intCast(ACC[15].v))].v): am2
    // grp_cnt[gb]+=1; grp_rev[gb]+=am2*tr; total_rows+=1
    |> std/grid:stored { GCNT[@as(usize, @intCast(gb))].v: GCNT[@as(usize, @intCast(gb))].v + 1, GREV[@as(usize, @intCast(gb))].v: GREV[@as(usize, @intCast(gb))].v + am2 * tr, ACC[6].v: ACC[6].v + 1 }
    |> ret0(): _ -> 0

// ---- collect active groups: b=0..511, cnt>0 -> ACT[acnt++] ----
pub tor actcol { b: i64 } -> i64
actcol = if(b >= 512)
| then -> 0
| else
    |> idv(v: GCNT[@as(usize, @intCast(b))].v): gc
    |> ifac1(gc, b): _
    |> actcol(b: b + 1): q -> q

pub tor ifac1 { gc: i64, b: i64 } -> i64
ifac1 = if(gc > 0)
| then
    |> std/grid:stored { ACT[@as(usize, @intCast(ACC[11].v))].v: b, ACC[11].v: ACC[11].v + 1 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- insertion sort ACT[0..acnt) by (rev asc, gb asc-on-tie... port Xu faithfully) ----
// Xu: for i=1..acnt-1: kb=active[i]; kr=rev[kb]; j=i-1; while j>=0 { jb=active[j]; jr=rev[jb];
//      if jr<kr || (jr==kr && jb>kb) { active[j+1]=jb; j-- } else break } active[j+1]=kb
pub tor isort { i: i64 } -> i64
isort = if(i >= ACC[11].v)
| then -> 0
| else
    // kb=ACT[i], kr=GREV[kb]; j=i-1
    |> idv(v: ACT[@as(usize, @intCast(i))].v): kb
    |> std/grid:stored { ACC[12].v: kb, ACC[13].v: i - 1 }
    |> idv(v: GREV[@as(usize, @intCast(kb))].v): kr
    |> std/grid:stored { ACC[14].v: kr }
    |> iscan(): _
    |> isort(i: i + 1): q -> q

// iscan — while j>=0: jb=ACT[j]; jr=GREV[jb]; if jr<kr||(jr==kr&&jb>kb) shift else stop
pub tor iscan {} -> i64
iscan = if(ACC[13].v < 0)
| then
    // active[j+1]=kb with j=-1 -> ACT[0]=kb
    |> std/grid:stored { ACT[0].v: ACC[12].v }
    |> ret0(): _ -> 0
| else
    |> idv(v: ACT[@as(usize, @intCast(ACC[13].v))].v): jb
    |> std/grid:stored { ACC[15].v: jb }
    |> idv(v: GREV[@as(usize, @intCast(jb))].v): jr
    |> ifis(jr, jb): _
    |> ret0(): _ -> 0

pub tor ifis { jr: i64, jb: i64 } -> i64
ifis = idv(v: if(jr < ACC[14].v) 1 else 0): c1
    |> ifis2(c1, jr, jb): _
    |> ret0(): _ -> 0

pub tor ifis2 { c1: i64, jr: i64, jb: i64 } -> i64
ifis2 = if(c1 == 1)
| then
    // shift ACT[j+1]=jb; j--
    |> std/grid:stored { ACT[@as(usize, @intCast(ACC[13].v + 1))].v: jb, ACC[13].v: ACC[13].v - 1 }
    |> iscan(): _
    |> ret0(): _ -> 0
| else
    // c1==0: check jr==kr && jb>kb
    |> idv(v: if(jr == ACC[14].v) 1 else 0): c2
    |> ifis3(c2, jb): _
    |> ret0(): _ -> 0

pub tor ifis3 { c2: i64, jb: i64 } -> i64
ifis3 = if(c2 == 1)
| then
    |> idv(v: if(jb > ACC[12].v) 1 else 0): c3
    |> ifis4(c3, jb): _
    |> ret0(): _ -> 0
| else
    // stop: active[j+1]=kb
    |> std/grid:stored { ACT[@as(usize, @intCast(ACC[13].v + 1))].v: ACC[12].v }
    |> ret0(): _ -> 0

pub tor ifis4 { c3: i64, jb: i64 } -> i64
ifis4 = if(c3 == 1)
| then
    |> std/grid:stored { ACT[@as(usize, @intCast(ACC[13].v + 1))].v: jb, ACC[13].v: ACC[13].v - 1 }
    |> iscan(): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACT[@as(usize, @intCast(ACC[13].v + 1))].v: ACC[12].v }
    |> ret0(): _ -> 0

// ---- checksum over sorted active ----
pub tor ckrow { i: i64 } -> i64
ckrow = if(i >= ACC[11].v)
| then -> 0
| else
    |> idv(v: ACT[@as(usize, @intCast(i))].v): gb
    |> idv(v: @rem(gb * 1000003 + GCNT[@as(usize, @intCast(gb))].v * 97 + @rem(GREV[@as(usize, @intCast(gb))].v, 1000000007), 1000000007)): row
    |> idv(v: @rem(ACC[7].v * 31 + row, 1000000007)): nck
    |> std/grid:stored { ACC[7].v: nck }
    |> ckrow(i: i + 1): q -> q

// ---- round driver: 16 rounds ----
pub tor round { r: i64 } -> i64
round = if(r >= 16)
| then -> 0
| else
    |> std/grid:stored { ACC[9].v: 350 + r * 50, ACC[11].v: 0 }
    |> greset(b: 0): _
    |> oscan(i: 0): _
    |> actcol(b: 0): _
    |> isort(i: 1): _
    |> ckrow(i: 0): _
    |> round(r: r + 1): q -> q

std/grid:stored { ACC[0].v: 42424242 }
|> genc(i: 0): _
|> geno(i: 0): _
|> round(r: 0): _
|> std/io:print.ln("{{ ACC[6].v:d }}")
|> std/io:print.ln("{{ ACC[7].v:d }}")

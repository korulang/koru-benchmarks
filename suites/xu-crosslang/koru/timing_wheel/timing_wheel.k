import std/io
import std/grid

std/grid:new(TEXP, size: 131072) { v: 0[i64] }
std/grid:new(TPER, size: 131072) { v: 0[i64] }
std/grid:new(TREP, size: 131072) { v: 0[i64] }
std/grid:new(TPAY, size: 131072) { v: 0[i64] }
std/grid:new(TST, size: 131072) { v: 0[i64] }
std/grid:new(TPREV, size: 131072) { v: -1[i64] }
std/grid:new(TNEXT, size: 131072) { v: -1[i64] }
std/grid:new(TBKT, size: 131072) { v: -1[i64] }
std/grid:new(BHEAD, size: 512) { v: -1[i64] }
std/grid:new(BTAIL, size: 512) { v: -1[i64] }
std/grid:new(FREE, size: 131072) { v: 0[i64] }
std/grid:new(HANDLES, size: 16384) { v: -1[i64] }
std/grid:new(ACC, size: 32) { v: 0[i64] }
std/grid:new(G, size: 12) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=now 2=k 3=h_wr 4=fired 5=canceled 6=ck 7=ftop 8=u 9=ci 10=cu 11=nx 12=b 13=exp 14=delay 15=per 16=rep 17=pay 18=tick 19=b0 20=cb 21=tmp
// G:   0=tail 1=pr 2=nx2 3=b2 4=u2 5=expb

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- bucket push: tail-append u into bucket b ----
pub tor bpush { b: i64, u: i64 } -> i64
bpush = idv(v: BTAIL[@as(usize, @intCast(b))].v): tail
    |> std/grid:stored { TPREV[@as(usize, @intCast(u))].v: tail, TNEXT[@as(usize, @intCast(u))].v: -1, TBKT[@as(usize, @intCast(u))].v: b }
    |> ifbptail(tail, b, u): _ -> 0

pub tor ifbptail { tail: i64, b: i64, u: i64 } -> i64
ifbptail = if(tail != -1)
| then
    |> std/grid:stored { TNEXT[@as(usize, @intCast(tail))].v: u }
    |> btailset(b, u): _ -> 0
| else
    |> std/grid:stored { BHEAD[@as(usize, @intCast(b))].v: u }
    |> btailset(b, u): _ -> 0

pub tor btailset { b: i64, u: i64 } -> i64
btailset = std/grid:stored { BTAIL[@as(usize, @intCast(b))].v: u }
    |> ret0(): _ -> 0

// ---- bucket remove u ----
pub tor bremove { u: i64 } -> i64
bremove = idv(v: TBKT[@as(usize, @intCast(u))].v): b
    |> idv(v: TPREV[@as(usize, @intCast(u))].v): pr
    |> idv(v: TNEXT[@as(usize, @intCast(u))].v): nx
    |> std/grid:stored { G[1].v: pr, G[2].v: nx, G[3].v: b, G[4].v: u }
    |> brp(): _ -> 0

pub tor brp {} -> i64
brp = if(G[1].v != -1)
| then
    |> std/grid:stored { TNEXT[@as(usize, @intCast(G[1].v))].v: G[2].v }
    |> brn(): _ -> 0
| else
    |> std/grid:stored { BHEAD[@as(usize, @intCast(G[3].v))].v: G[2].v }
    |> brn(): _ -> 0

pub tor brn {} -> i64
brn = if(G[2].v != -1)
| then
    |> std/grid:stored { TPREV[@as(usize, @intCast(G[2].v))].v: G[1].v }
    |> brdone(): _ -> 0
| else
    |> std/grid:stored { BTAIL[@as(usize, @intCast(G[3].v))].v: G[1].v }
    |> brdone(): _ -> 0

pub tor brdone {} -> i64
brdone = std/grid:stored { TPREV[@as(usize, @intCast(G[4].v))].v: -1, TNEXT[@as(usize, @intCast(G[4].v))].v: -1, TBKT[@as(usize, @intCast(G[4].v))].v: -1 }
    |> ret0(): _ -> 0

// ---- schedule: t_exp=exp, t_st=1, bucket by delay ----
pub tor sched { u: i64, exp: i64, now: i64 } -> i64
sched = std/grid:stored { TEXP[@as(usize, @intCast(u))].v: exp, TST[@as(usize, @intCast(u))].v: 1, ACC[13].v: exp }
    |> idv(v: exp - now): d
    |> ifschd(d, exp, u): _ -> 0

pub tor ifschd { d: i64, exp: i64, u: i64 } -> i64
ifschd = if(d < 256)
| then
    |> bpush(b: @rem(exp, 256), u): _ -> 0
| else
    |> bpush(b: 256 + @rem(@divTrunc(exp, 256), 256), u): _ -> 0

// ---- main now-loop ----
pub tor nloop { now: i64 } -> i64
nloop = if(now >= 160000)
| then -> 0
| else
    |> std/grid:stored { ACC[1].v: now, ACC[2].v: 0 }
    |> kloop(): _ -> 0

pub tor kloop {} -> i64
kloop = if(ACC[2].v >= 3)
| then
    |> cancelstep(): _ -> 0
| else
    |> std/grid:stored { ACC[21].v: ACC[2].v }
    |> ifftop(): _ -> 0

// schedule attempt: if free_top>0 -> alloc + delay/per/rep/pay + sched + handle
pub tor ifftop {} -> i64
ifftop = if(ACC[7].v > 0)
| then
    |> allocnode(): _ -> 0
| else
    |> knext(): _ -> 0

pub tor allocnode {} -> i64
allocnode = idv(v: ACC[7].v - 1): nt
    |> std/grid:stored { ACC[7].v: nt }
    |> idv(v: FREE[@as(usize, @intCast(nt))].v): u
    |> std/grid:stored { ACC[8].v: u }
    |> lcg(): r1
    |> ifdelay(r1): _ -> 0

// delay: (r1%10)<6 -> r2 -> 1+r2%250 else r2 -> 256+r2%4096
pub tor ifdelay { r1: i64 } -> i64
ifdelay = if(@rem(r1, 10) < 6)
| then
    |> lcg(): r2
    |> idv(v: 1 + @rem(r2, 250)): dl
    |> afterdelay(dl): _ -> 0
| else
    |> lcg(): r2
    |> idv(v: 256 + @rem(r2, 4096)): dl
    |> afterdelay(dl): _ -> 0

pub tor afterdelay { dl: i64 } -> i64
afterdelay = std/grid:stored { ACC[14].v: dl }
    |> lcg(): r3
    |> ifrep(r3): _ -> 0

// per/rep: (r3%5)==0 -> r4 -> per=17+r4%200,rep=2 else per=0,rep=0
pub tor ifrep { r3: i64 } -> i64
ifrep = if(@rem(r3, 5) == 0)
| then
    |> lcg(): r4
    |> std/grid:stored { ACC[15].v: 17 + @rem(r4, 200), ACC[16].v: 2 }
    |> afterrep(): _ -> 0
| else
    |> std/grid:stored { ACC[15].v: 0, ACC[16].v: 0 }
    |> afterrep(): _ -> 0

pub tor afterrep {} -> i64
afterrep = lcg(): r5
    |> std/grid:stored { ACC[17].v: @rem(r5, 100000), ACC[13].v: ACC[1].v + ACC[14].v }
    |> sched(u: ACC[8].v, exp: ACC[13].v, now: ACC[1].v): _
    |> std/grid:stored { TPER[@as(usize, @intCast(ACC[8].v))].v: ACC[15].v, TREP[@as(usize, @intCast(ACC[8].v))].v: ACC[16].v, TPAY[@as(usize, @intCast(ACC[8].v))].v: ACC[17].v }
    |> idv(v: @rem(ACC[3].v, 16384)): hi0
    |> std/grid:stored { HANDLES[@as(usize, @intCast(hi0))].v: ACC[8].v, ACC[3].v: @rem(ACC[3].v + 1, 16384) }
    |> knext(): _ -> 0

pub tor knext {} -> i64
knext = std/grid:stored { ACC[2].v: ACC[2].v + 1 }
    |> kloop(): q -> q

// ---- cancel step ----
pub tor cancelstep {} -> i64
cancelstep = lcg(): rc
    |> idv(v: @rem(rc, 16384)): ci
    |> idv(v: HANDLES[@as(usize, @intCast(ci))].v): cu
    |> std/grid:stored { ACC[9].v: ci, ACC[10].v: cu }
    |> ifcancel(): _ -> 0

pub tor ifcancel {} -> i64
ifcancel = if(ACC[10].v != -1)
| then
    |> ifcst(): _ -> 0
| else
    |> tickstep(): _ -> 0

pub tor ifcst {} -> i64
ifcst = if(TST[@as(usize, @intCast(ACC[10].v))].v == 1)
| then
    |> bremove(u: ACC[10].v): _
    |> std/grid:stored { TST[@as(usize, @intCast(ACC[10].v))].v: 0, FREE[@as(usize, @intCast(ACC[7].v))].v: ACC[10].v, ACC[7].v: ACC[7].v + 1, HANDLES[@as(usize, @intCast(ACC[9].v))].v: -1, ACC[5].v: ACC[5].v + 1 }
    |> tickstep(): _ -> 0
| else
    |> tickstep(): _ -> 0

// ---- tick: tick=now+1; cascade if (tick&255)==0; fire bucket b0=tick&255 ----
pub tor tickstep {} -> i64
tickstep = idv(v: ACC[1].v + 1): tk
    |> std/grid:stored { ACC[18].v: tk }
    |> ifcasc(): _ -> 0

pub tor ifcasc {} -> i64
ifcasc = if(@rem(ACC[18].v, 256) == 0)
| then
    |> cascade(): _ -> 0
| else
    |> firestep(): _ -> 0

pub tor cascade {} -> i64
cascade = idv(v: 256 + @rem(@divTrunc(ACC[18].v, 256), 256)): cb
    |> std/grid:stored { ACC[20].v: cb }
    |> idv(v: BHEAD[@as(usize, @intCast(cb))].v): u0
    |> std/grid:stored { ACC[8].v: u0, BHEAD[@as(usize, @intCast(cb))].v: -1, BTAIL[@as(usize, @intCast(cb))].v: -1 }
    |> cascwalk(): _ -> 0

pub tor cascwalk {} -> i64
cascwalk = if(ACC[8].v == -1)
| then
    |> firestep(): _ -> 0
| else
    |> idv(v: TNEXT[@as(usize, @intCast(ACC[8].v))].v): nx
    |> std/grid:stored { TPREV[@as(usize, @intCast(ACC[8].v))].v: -1, TNEXT[@as(usize, @intCast(ACC[8].v))].v: -1, TBKT[@as(usize, @intCast(ACC[8].v))].v: -1, G[5].v: @rem(TEXP[@as(usize, @intCast(ACC[8].v))].v, 256), ACC[11].v: nx }
    |> bpush(b: G[5].v, u: ACC[8].v): _
    |> std/grid:stored { ACC[8].v: ACC[11].v }
    |> cascwalk(): q -> q

pub tor firestep {} -> i64
firestep = idv(v: @rem(ACC[18].v, 256)): b0
    |> std/grid:stored { ACC[19].v: b0 }
    |> idv(v: BHEAD[@as(usize, @intCast(b0))].v): u0
    |> std/grid:stored { ACC[8].v: u0, BHEAD[@as(usize, @intCast(b0))].v: -1, BTAIL[@as(usize, @intCast(b0))].v: -1 }
    |> firewalk(): _ -> 0

pub tor firewalk {} -> i64
firewalk = if(ACC[8].v == -1)
| then
    |> nloop(now: ACC[1].v + 1): q -> q
| else
    |> idv(v: TNEXT[@as(usize, @intCast(ACC[8].v))].v): nx
    |> std/grid:stored { ACC[11].v: nx, ACC[4].v: ACC[4].v + 1 }
    |> idv(v: @rem(ACC[6].v * 31 + TPAY[@as(usize, @intCast(ACC[8].v))].v * 7 + ACC[18].v, 1000000007)): nck
    |> std/grid:stored { ACC[6].v: nck, TPREV[@as(usize, @intCast(ACC[8].v))].v: -1, TNEXT[@as(usize, @intCast(ACC[8].v))].v: -1, TBKT[@as(usize, @intCast(ACC[8].v))].v: -1 }
    |> ifrep2(u: ACC[8].v): _ -> 0

// if t_rep[u]>0 -> rep--, reschedule at tick+t_per else free
pub tor ifrep2 { u: i64 } -> i64
ifrep2 = if(TREP[@as(usize, @intCast(u))].v > 0)
| then
    |> std/grid:stored { TREP[@as(usize, @intCast(u))].v: TREP[@as(usize, @intCast(u))].v - 1 }
    |> idv(v: ACC[18].v + TPER[@as(usize, @intCast(u))].v): ne
    |> sched(u, exp: ne, now: ACC[18].v): _
    |> fwnext(): _ -> 0
| else
    |> std/grid:stored { TST[@as(usize, @intCast(u))].v: 0, FREE[@as(usize, @intCast(ACC[7].v))].v: u, ACC[7].v: ACC[7].v + 1 }
    |> fwnext(): _ -> 0

pub tor fwnext {} -> i64
fwnext = std/grid:stored { ACC[8].v: ACC[11].v }
    |> firewalk(): q -> q

// ---- init + main ----
pub tor initf { i: i64 } -> i64
initf = if(i >= 131072)
| then -> 0
| else
    |> std/grid:stored { FREE[@as(usize, @intCast(i))].v: 131071 - i }
    |> initf(i: i + 1): q -> q

pub tor inith { i: i64 } -> i64
inith = if(i >= 512)
| then -> 0
| else
    |> std/grid:stored { BHEAD[@as(usize, @intCast(i))].v: -1, BTAIL[@as(usize, @intCast(i))].v: -1 }
    |> inith(i: i + 1): q -> q

std/grid:stored { ACC[0].v: 888777666, ACC[7].v: 131072 }
|> initf(i: 0): _
|> inith(i: 0): _
|> nloop(now: 0): _
|> idv(v: @rem(ACC[6].v * 37 + ACC[5].v, 1000000007)): fck
|> std/grid:stored { ACC[6].v: fck }
|> std/io:print.ln("{{ ACC[4].v:d }}")
|> std/io:print.ln("{{ ACC[6].v:d }}")

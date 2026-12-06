import std/io
import std/grid

std/grid:new(STT, size: 200000) { v: 0[i64] }
std/grid:new(EN, size: 200000) { v: 0[i64] }
std/grid:new(MAXEN, size: 200000) { v: 0[i64] }
std/grid:new(QST, size: 200000) { v: 0[i64] }
std/grid:new(QEN, size: 200000) { v: 0[i64] }
std/grid:new(SK, size: 64) { v: 0[i64] }
std/grid:new(SX, size: 64) { v: 0[i64] }
std/grid:new(SW, size: 64) { v: 0[i64] }
std/grid:new(P2, size: 20) { v: 0[i64] }
std/grid:new(ACC, size: 20) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=seed 1=cur_st 2=i 3=sp-work 4=hits 5=cov_sum 6=k 7=max_k 8=root_x 9=qi 10=max_coord
// use ST-like grid G for misc: reuse ACC[10..]? need more — add G grid
std/grid:new(G, size: 16) { v: 0[i64] }
// G: 0=x 1=i0 2=i1 3=ii 4=el 5=er 6=e 7=os 8=oe 9=j 10=lim 11=kk 12=w 13=y 14=ln 15=qs/qe swap

// lcg
pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> ret0(): _ -> 0

// gen intervals: n=200000
pub tor gen { i: i64 } -> i64
gen = if(i >= 200000)
| then -> 0
| else
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 100)): d1
    |> std/grid:stored { ACC[1].v: ACC[1].v + d1 }
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 5000)): lnr
    |> idv(v: 1 + lnr): ln
    |> std/grid:stored { STT[@as(usize, @intCast(i))].v: ACC[1].v, EN[@as(usize, @intCast(i))].v: ACC[1].v + ln, G[14].v: ln }
    |> gen(i: i + 1): q -> q

// gen queries: q=200000, qs=seed%max_coord, ln=1+seed%5000
pub tor genq { i: i64 } -> i64
genq = if(i >= 200000)
| then -> 0
| else
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, ACC[10].v)): qs
    |> std/grid:stored { G[15].v: qs }
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 5000)): lnr
    |> idv(v: qs + 1 + lnr): qe
    |> std/grid:stored { QST[@as(usize, @intCast(i))].v: qs, QEN[@as(usize, @intCast(i))].v: qe }
    |> genq(i: i + 1): q -> q

// ---- sparse build: evens prefill, then k=1.. while P2[k]<=n ----
pub tor prefill { i: i64 } -> i64
prefill = if(i >= 200000)
| then -> 0
| else
    |> idv(v: EN[@as(usize, @intCast(i))].v): e
    |> std/grid:stored { MAXEN[@as(usize, @intCast(i))].v: e }
    |> prefill(i: i + 2): q -> q

// sparse level k: x=P2[k-1]; i0=2x-1; step=4x; for i=i0 step n: max_en[i]=max(max_en[i-x],en[i],er)
pub tor slevel { k: i64 } -> i64
slevel = if(k > 17)
| then -> 0
| else
    // check (1<<k)<=n=200000: P2[k]<=200000 → k<=17 (131072); k=18→262144>n stop. Xu: while(1<<k)<=n → k max 17
    |> idv(v: P2[@as(usize, @intCast(k))].v): pk
    |> ifsl(pk, k): _
    |> slevel(k: k + 1): q -> q

pub tor ifsl { pk: i64, k: i64 } -> i64
ifsl = if(pk > 200000)
| then -> 0
| else
    // x = 1<<(k-1) = P2[k-1]; i0 = 2x-1; step = x*4
    |> idv(v: P2[@as(usize, @intCast(k - 1))].v): x
    |> std/grid:stored { G[0].v: x, G[1].v: x * 2 - 1 }
    // step = x<<2 = x*4; i starts i0
    |> std/grid:stored { G[2].v: G[1].v }
    |> slrow(k, x): _
    |> ret0(): _ -> 0

// slrow — iterate i = i0, i0+4x, ... < n
pub tor slrow { k: i64, x: i64 } -> i64
slrow = if(G[2].v >= 200000)
| then -> 0
| else
    // el = max_en[i-x]
    |> idv(v: MAXEN[@as(usize, @intCast(G[2].v - x))].v): el
    |> std/grid:stored { G[4].v: el }
    // er: if i+x<n → max_en[i+x] else en[i] + scan j=i+1..min(i+2x,n)
    |> idv(v: G[2].v + x): ix
    |> ifsl2(ix, x): _
    // e = max(el, en[i], er)
    |> idv(v: EN[@as(usize, @intCast(G[2].v))].v): ei
    |> ife3(ei): _
    // advance i += 4x
    |> std/grid:stored { G[2].v: G[2].v + x * 4 }
    |> slrow(k, x): q -> q

// ifsl2 — er computation: ix=i+x; if ix<n -> er=max_en[ix] else en[i]+scan
pub tor ifsl2 { ix: i64, x: i64 } -> i64
ifsl2 = if(ix < 200000)
| then
    |> idv(v: MAXEN[@as(usize, @intCast(ix))].v): er
    |> std/grid:stored { G[5].v: er }
    |> ret0(): _ -> 0
| else
    // er = en[i]; lim = min(i+2x, n); j=i+1..lim-1 max en[j]
    |> idv(v: EN[@as(usize, @intCast(G[2].v))].v): er
    |> std/grid:stored { G[5].v: er, G[3].v: G[2].v + 1 }
    // lim = min(i+2x, 200000)
    |> idv(v: G[2].v + x * 2): rl
    |> iflim(rl): _
    |> ret0(): _ -> 0

pub tor iflim { rl: i64 } -> i64
iflim = if(rl > 200000)
| then
    |> std/grid:stored { G[9].v: 200000 }
    |> erscan(): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { G[9].v: rl }
    |> erscan(): _
    |> ret0(): _ -> 0

// erscan — j=G[3]..G[9)-1: if en[j]>G[5] er=en[j]
pub tor erscan {} -> i64
erscan = if(G[3].v >= G[9].v)
| then -> 0
| else
    |> idv(v: EN[@as(usize, @intCast(G[3].v))].v): ej
    |> idv(v: G[5].v): cur
    |> ifers(ej, cur): _
    |> std/grid:stored { G[3].v: G[3].v + 1 }
    |> erscan(): q -> q

pub tor ifers { ej: i64, cur: i64 } -> i64
ifers = if(ej > cur)
| then
    |> std/grid:stored { G[5].v: ej }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ife3 — e = max(el=G[4], en[i]=ei, er=G[5]); max_en[i]=e
pub tor ife3 { ei: i64 } -> i64
ife3 = idv(v: ei): e1
    |> ife4(e1): _
    |> ret0(): _ -> 0
pub tor ife4 { e1: i64 } -> i64
ife4 = idv(v: G[4].v): el
    |> ife5(e1, el): _
    |> ret0(): _ -> 0
pub tor ife5 { e1: i64, el: i64 } -> i64
ife5 = idv(v: G[5].v): er
    |> idv(v: if(e1 > el) e1 else el): e2
    |> idv(v: if(er > e2) er else e2): e3
    |> std/grid:stored { MAXEN[@as(usize, @intCast(G[2].v))].v: e3 }
    |> ret0(): _ -> 0

// ---- query traversal: stack sim via recursion, sp in G[10] ----
pub tor qloop {} -> i64
qloop = if(G[10].v <= 0)
| then -> 0
| else
    // pop: sp-=1; kk=SK[sp]; x=SX[sp]; w=SW[sp]
    |> std/grid:stored { G[10].v: G[10].v - 1 }
    |> idv(v: SK[@as(usize, @intCast(G[10].v))].v): kk
    |> std/grid:stored { G[11].v: kk }
    |> idv(v: SX[@as(usize, @intCast(G[10].v))].v): x
    |> std/grid:stored { G[12].v: x }
    |> idv(v: SW[@as(usize, @intCast(G[10].v))].v): w
    |> std/grid:stored { G[13].v: w }
    |> ifq1(): _
    |> qloop(): q -> q

// ifq1 — dispatch on kk<=3 / w==0 / else-with-guard
pub tor ifq1 {} -> i64
ifq1 = if(G[11].v <= 3)
| then
    |> leafscan(): _
    |> ret0(): _ -> 0
| else
    |> if(G[13].v == 0)
        | then
            |> qleft(): _
            |> ret0(): _ -> 0
        | else
            |> qright(): _
            |> ret0(): _ -> 0

// leaf: i0=(x>>kk)<<kk = (x/P2[kk])*P2[kk]; i1=min(i0+P2[kk+1]-1, n); scan ii
pub tor leafscan {} -> i64
leafscan = idv(v: P2[@as(usize, @intCast(G[11].v))].v): pkk
    |> idv(v: @divTrunc(G[12].v, pkk) * pkk): i0
    |> std/grid:stored { G[2].v: i0, G[3].v: i0 }
    // i1 = i0 + P2[kk+1]-1 capped n
    |> idv(v: P2[@as(usize, @intCast(G[11].v + 1))].v): pn
    |> idv(v: G[2].v + pn - 1): i1r
    |> idv(v: if(i1r > 200000) 200000 else i1r): i1
    |> std/grid:stored { G[9].v: i1 }
    // need qs/qe — stored where? use ACC[16],[17]
    |> leafii(): _
    |> ret0(): _ -> 0

// leafii — while ii<G[9] && st[ii]<qe(ACC[17]): if qs(ACC[16])<en[ii]: hit
pub tor leafii {} -> i64
leafii = if(G[3].v >= G[9].v)
| then -> 0
| else
    |> idv(v: STT[@as(usize, @intCast(G[3].v))].v): sti
    |> iflA(sti): _
    |> ret0(): _ -> 0

// iflA — st[ii]<qe gate; else-arm does hit-check + advance + recurse
pub tor iflA { sti: i64 } -> i64
iflA = if(sti >= ACC[17].v)
| then -> 0
| else
    |> idv(v: EN[@as(usize, @intCast(G[3].v))].v): eni
    |> iflB(eni): _
    |> ret0(): _ -> 0

pub tor iflB { eni: i64 } -> i64
iflB = if(ACC[16].v < eni)
| then
    // hit: os=max(qs,st[ii]); oe=min(qe,en[ii]); cov+=oe-os; hits++
    |> idv(v: if(ACC[16].v > STT[@as(usize, @intCast(G[3].v))].v) ACC[16].v else STT[@as(usize, @intCast(G[3].v))].v): os
    |> idv(v: if(ACC[17].v < eni) ACC[17].v else eni): oe
    |> std/grid:stored { ACC[4].v: ACC[4].v + 1, ACC[5].v: ACC[5].v + oe - os }
    |> advleaf(): _
    |> ret0(): _ -> 0
| else
    |> advleaf(): _
    |> ret0(): _ -> 0

pub tor advleaf {} -> i64
advleaf = std/grid:stored { G[3].v: G[3].v + 1 }
    |> leafii(): _
    |> ret0(): _ -> 0

// qleft — w==0 branch: y=x-P2[kk-1]; push(kk,x,1); if y>=n||max_en[y]>qs push(kk-1,y,0)
pub tor qleft {} -> i64
qleft = idv(v: P2[@as(usize, @intCast(G[11].v - 1))].v): pkm
    |> idv(v: G[12].v - pkm): y
    // push (kk,x,1) at SK[sp]
    |> std/grid:stored { SK[@as(usize, @intCast(G[10].v))].v: G[11].v, SX[@as(usize, @intCast(G[10].v))].v: G[12].v, SW[@as(usize, @intCast(G[10].v))].v: 1, G[10].v: G[10].v + 1 }
    // cond: y>=n || max_en[y]>qs(ACC[16])
    |> idv(v: if(y >= 200000) 1 else 0): c1
    |> ifql2(y, c1): _
    |> ret0(): _ -> 0

pub tor ifql2 { y: i64, c1: i64 } -> i64
ifql2 = if(c1 == 1)
| then
    // push (kk-1,y,0)
    |> std/grid:stored { SK[@as(usize, @intCast(G[10].v))].v: G[11].v - 1, SX[@as(usize, @intCast(G[10].v))].v: y, SW[@as(usize, @intCast(G[10].v))].v: 0, G[10].v: G[10].v + 1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: MAXEN[@as(usize, @intCast(y))].v): me
    |> ifql3(y, me): _
    |> ret0(): _ -> 0

pub tor ifql3 { y: i64, me: i64 } -> i64
ifql3 = if(me > ACC[16].v)
| then
    |> std/grid:stored { SK[@as(usize, @intCast(G[10].v))].v: G[11].v - 1, SX[@as(usize, @intCast(G[10].v))].v: y, SW[@as(usize, @intCast(G[10].v))].v: 0, G[10].v: G[10].v + 1 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// qright — w==1: if x<n && st[x]<qe: hit-check x; push(kk-1, x+P2[kk-1], 0)
pub tor qright {} -> i64
qright = if(G[12].v >= 200000)
| then -> 0
| else
    |> idv(v: STT[@as(usize, @intCast(G[12].v))].v): stx
    |> ifqr1(stx): _
    |> ret0(): _ -> 0

pub tor ifqr1 { stx: i64 } -> i64
ifqr1 = if(stx >= ACC[17].v)
| then -> 0
| else
    |> idv(v: EN[@as(usize, @intCast(G[12].v))].v): enx
    |> ifqr2(enx): _
    |> ret0(): _ -> 0

pub tor ifqr2 { enx: i64 } -> i64
ifqr2 = if(ACC[16].v < enx)
| then
    // hit on x: os=max(qs,stx); oe=min(qe,enx); cov+=oe-os; hits++
    |> idv(v: if(ACC[16].v > STT[@as(usize, @intCast(G[12].v))].v) ACC[16].v else STT[@as(usize, @intCast(G[12].v))].v): os
    |> idv(v: if(ACC[17].v < enx) ACC[17].v else enx): oe
    |> std/grid:stored { ACC[4].v: ACC[4].v + 1, ACC[5].v: ACC[5].v + oe - os }
    // push right child (kk-1, x+P2[kk-1], 0)
    |> idv(v: P2[@as(usize, @intCast(G[11].v - 1))].v): pkm
    |> std/grid:stored { SK[@as(usize, @intCast(G[10].v))].v: G[11].v - 1, SX[@as(usize, @intCast(G[10].v))].v: G[12].v + pkm, SW[@as(usize, @intCast(G[10].v))].v: 0, G[10].v: G[10].v + 1 }
    |> ret0(): _ -> 0
| else
    // st[x]>=qe fails qs<en[x]? no — Xu elif: x<n && st[x]<qe { if qs<en[x] {hit} push right } — push happens INSIDE the outer if regardless of qs<en[x]
    // wait re-read: elif x<n && st[x]<qe { if qs<en[x]{...} sk[sp]=kk-1; sx[sp]=x+half; sw=0; sp++ } — push is inside outer if, after inner if
    |> idv(v: P2[@as(usize, @intCast(G[11].v - 1))].v): pkm
    |> std/grid:stored { SK[@as(usize, @intCast(G[10].v))].v: G[11].v - 1, SX[@as(usize, @intCast(G[10].v))].v: G[12].v + pkm, SW[@as(usize, @intCast(G[10].v))].v: 0, G[10].v: G[10].v + 1 }
    |> ret0(): _ -> 0

// ---- sparse build driver + query driver + main ----
// max_k: largest k with P2[k]<=200000 -> k=17 (131072); Xu computes k-1 after loop
// prefill evens, then slevel k=1.., then queries
pub tor qdriver { qi: i64 } -> i64
qdriver = if(qi >= 200000)
| then -> 0
| else
    // qs=QST[qi] qe=QEN[qi] -> ACC[16],[17]; init stack: sp=1 sk[0]=max_k sx[0]=root_x sw[0]=0
    |> idv(v: QST[@as(usize, @intCast(qi))].v): qs
    |> idv(v: QEN[@as(usize, @intCast(qi))].v): qe
    |> std/grid:stored { ACC[16].v: qs, ACC[17].v: qe, SK[0].v: ACC[14].v, SX[0].v: ACC[15].v, SW[0].v: 0, G[10].v: 1 }
    |> qloop(): _
    |> qdriver(qi: qi + 1): q -> q

// init p2 + run: seed=123456789; gen; max_coord=cur_st+1 -> ACC[10]; genq; prefill; slevel; max_k/root_x; qdriver
std/grid:stored { P2[0].v: 1, ACC[0].v: 123456789 }
|> p2f(k: 1): _
|> gen(i: 0): _
|> idv(v: ACC[1].v + 1): mc
|> std/grid:stored { ACC[10].v: mc }
|> genq(i: 0): _
|> prefill(i: 0): _
|> slevel(k: 1): _
// max_k: Xu k-1 where loop ran while (1<<k)<=n starting k=1 -> exits at k=18 -> max_k=17; root_x=(1<<17)-1=131071
|> std/grid:stored { ACC[14].v: 17, ACC[15].v: 131071 }
|> qdriver(qi: 0): _
|> std/io:print.ln("{{ ACC[4].v:d }}")
|> std/io:print.ln("{{ ACC[5].v:d }}")

pub tor p2f { k: i64 } -> i64
p2f = if(k > 19)
| then -> 0
| else
    |> idv(v: P2[@as(usize, @intCast(k - 1))].v * 2): p
    |> std/grid:stored { P2[@as(usize, @intCast(k))].v: p }
    |> p2f(k: k + 1): q -> q

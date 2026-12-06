import std/io
import std/grid

std/grid:new(RK, size: 12000) { v: 0[i64] }
std/grid:new(RS, size: 12000) { v: 0[i64] }
std/grid:new(RV, size: 12000) { v: 0[i64] }
std/grid:new(RT, size: 12000) { v: 0[i64] }
std/grid:new(ALLK, size: 140000) { v: 0[i64] }
std/grid:new(ALLS, size: 140000) { v: 0[i64] }
std/grid:new(ALLV, size: 140000) { v: 0[i64] }
std/grid:new(ALLT, size: 140000) { v: 0[i64] }
std/grid:new(RUNPOS, size: 16) { v: 0[i64] }
std/grid:new(RUNEND, size: 16) { v: 0[i64] }
std/grid:new(HEAP, size: 16) { v: 0[i64] }
std/grid:new(L1K, size: 45000) { v: 0[i64] }
std/grid:new(L1V, size: 45000) { v: 0[i64] }
std/grid:new(NEWK, size: 45000) { v: 0[i64] }
std/grid:new(NEWV, size: 45000) { v: 0[i64] }
std/grid:new(ACC, size: 48) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=gseq 2=hits 3=ck 4=cyc 5=rn 6=j 7=k 8=tomb 9=val 10=st 11=prev_k 12=r 13=all_n 14=hsz 15=heap_n 16=i 17=best 18=rr 19=top_r 20=pos 21=v 22=t 23=last_k 24=new_n 25=q 26=qk 27=lo 28=hi 29=mid 30=l1n 31=n_l1 32=l 33=r2 34=start 35=end 36=a 37=b
// G:   0=pa 1=pb 2=ka 3=sa 4=kb 5=sb 6=ra 7=rb 8=hi2 9=p2 10=tk 11=ts 12=tv 13=tt 14=less1 15=less2

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- less_rec(k1,s1,k2,s2) -> produce 1|0 ----
pub tor lessrec { k1: i64, s1: i64, k2: i64, s2: i64 } -> i64
lessrec = std/grid:stored { ACC[38].v: k1, G[2].v: k2 }
    |> iflr0(s1, s2): q -> q

pub tor iflr0 { s1: i64, s2: i64 } -> i64
iflr0 = if(ACC[38].v != G[2].v)
| then
    |> iflr1(): q -> q
| else
    |> iflr2(s1, s2): q -> q

pub tor iflr1 {} -> i64
iflr1 = if(ACC[38].v < G[2].v)
| then
    |> idv(v: 1): r -> r
| else
    |> idv(v: 0): r -> r

pub tor iflr2 { s1: i64, s2: i64 } -> i64
iflr2 = if(s1 > s2)
| then
    |> idv(v: 1): r -> r
| else
    |> idv(v: 0): r -> r

// ---- swap_run(a,b) ----
pub tor swapr { a: i64, b: i64 } -> i64
swapr = idv(v: RK[@as(usize, @intCast(a))].v): tk
    |> idv(v: RS[@as(usize, @intCast(a))].v): ts
    |> idv(v: RV[@as(usize, @intCast(a))].v): tv
    |> idv(v: RT[@as(usize, @intCast(a))].v): tt
    |> std/grid:stored { G[10].v: tk, G[11].v: ts, G[12].v: tv, G[13].v: tt }
    |> swapr2(a, b): _ -> 0

pub tor swapr2 { a: i64, b: i64 } -> i64
swapr2 = std/grid:stored {
    RK[@as(usize, @intCast(a))].v: RK[@as(usize, @intCast(b))].v,
    RS[@as(usize, @intCast(a))].v: RS[@as(usize, @intCast(b))].v,
    RV[@as(usize, @intCast(a))].v: RV[@as(usize, @intCast(b))].v,
    RT[@as(usize, @intCast(a))].v: RT[@as(usize, @intCast(b))].v,
    RK[@as(usize, @intCast(b))].v: G[10].v,
    RS[@as(usize, @intCast(b))].v: G[11].v,
    RV[@as(usize, @intCast(b))].v: G[12].v,
    RT[@as(usize, @intCast(b))].v: G[13].v }
    |> ret0(): _ -> 0

// ---- sift_max_run(i,n): max-heap by less_rec; n kept in ACC[40] ----
pub tor smax { i: i64, n: i64 } -> i64
smax = std/grid:stored { ACC[16].v: i, ACC[40].v: n }
    |> smaxl(): _ -> 0

pub tor smaxl {} -> i64
smaxl = idv(v: ACC[16].v * 2 + 1): l
    |> std/grid:stored { ACC[32].v: l, ACC[17].v: l }
    |> iflbound(): _ -> 0

pub tor iflbound {} -> i64
iflbound = if(ACC[32].v >= ACC[40].v)
| then
    |> ret0(): _ -> 0
| else
    |> smaxr(): _ -> 0

pub tor smaxr {} -> i64
smaxr = idv(v: ACC[32].v + 1): r
    |> std/grid:stored { ACC[33].v: r }
    |> ifrbound(): _ -> 0

pub tor ifrbound {} -> i64
ifrbound = if(ACC[33].v < ACC[40].v)
| then
    |> lrbest(): _ -> 0
| else
    |> smaxc(): _ -> 0

// lessrec(RK[best],RS[best],RK[r],RS[r]) -> ACC39; ==1 -> best=r
pub tor lrbest {} -> i64
lrbest = lessrec(k1: RK[@as(usize, @intCast(ACC[17].v))].v, s1: RS[@as(usize, @intCast(ACC[17].v))].v, k2: RK[@as(usize, @intCast(ACC[33].v))].v, s2: RS[@as(usize, @intCast(ACC[33].v))].v): lv
    |> std/grid:stored { ACC[39].v: lv }
    |> ifbest(): _ -> 0

pub tor ifbest {} -> i64
ifbest = if(ACC[39].v == 1)
| then
    |> std/grid:stored { ACC[17].v: ACC[33].v }
    |> smaxc(): _ -> 0
| else
    |> smaxc(): _ -> 0

// lessrec(RK[i],RS[i],RK[best],RS[best]) -> ACC39; ==1 -> swap,i=best,recurse
pub tor smaxc {} -> i64
smaxc = lessrec(k1: RK[@as(usize, @intCast(ACC[16].v))].v, s1: RS[@as(usize, @intCast(ACC[16].v))].v, k2: RK[@as(usize, @intCast(ACC[17].v))].v, s2: RS[@as(usize, @intCast(ACC[17].v))].v): lv2
    |> std/grid:stored { ACC[39].v: lv2 }
    |> smaxc2(): _ -> 0

pub tor smaxc2 {} -> i64
smaxc2 = if(ACC[39].v == 1)
| then
    |> swapr(a: ACC[16].v, b: ACC[17].v): _
    |> std/grid:stored { ACC[16].v: ACC[17].v }
    |> smaxl(): q -> q
| else
    |> ret0(): _ -> 0

// ---- heapsort_run(n): heapify + pop-to-end ----
pub tor hsort { n: i64 } -> i64
hsort = idv(v: @divTrunc(n, 2) - 1): st
    |> std/grid:stored { ACC[34].v: st }
    |> hsort1(n): _ -> 0

pub tor hsort1 { n: i64 } -> i64
hsort1 = if(ACC[34].v < 0)
| then
    |> idv(v: n - 1): e
    |> std/grid:stored { ACC[35].v: e }
    |> hsort2(): _ -> 0
| else
    |> smax(i: ACC[34].v, n): _
    |> std/grid:stored { ACC[34].v: ACC[34].v - 1 }
    |> hsort1(n): q -> q

pub tor hsort2 {} -> i64
hsort2 = if(ACC[35].v <= 0)
| then
    |> ret0(): _ -> 0
| else
    |> swapr(a: 0, b: ACC[35].v): _
    |> smax(i: 0, n: ACC[35].v): _
    |> std/grid:stored { ACC[35].v: ACC[35].v - 1 }
    |> hsort2(): q -> q

// ---- heap_less(ra,rb) -> produce via run_pos into ALL* ----
pub tor hless { ra: i64, rb: i64 } -> i64
hless = idv(v: RUNPOS[@as(usize, @intCast(ra))].v): pa
    |> idv(v: RUNPOS[@as(usize, @intCast(rb))].v): pb
    |> lessrec(k1: ALLK[@as(usize, @intCast(pa))].v, s1: ALLS[@as(usize, @intCast(pa))].v, k2: ALLK[@as(usize, @intCast(pb))].v, s2: ALLS[@as(usize, @intCast(pb))].v): q -> q

// ---- sift_min_merge(i,hsz): min-heap over run indices ----
pub tor smin { i: i64, hsz: i64 } -> i64
smin = std/grid:stored { ACC[16].v: i, ACC[14].v: hsz }
    |> sminl(): _ -> 0

pub tor sminl {} -> i64
sminl = idv(v: ACC[16].v * 2 + 1): l
    |> std/grid:stored { ACC[32].v: l, ACC[17].v: l }
    |> sminlb(): _ -> 0

pub tor sminlb {} -> i64
sminlb = if(ACC[32].v >= ACC[14].v)
| then
    |> ret0(): _ -> 0
| else
    |> sminr(): _ -> 0

pub tor sminr {} -> i64
sminr = idv(v: ACC[32].v + 1): r
    |> std/grid:stored { ACC[33].v: r }
    |> sminrb(): _ -> 0

pub tor sminrb {} -> i64
sminrb = if(ACC[33].v < ACC[14].v)
| then
    |> hless(ra: HEAP[@as(usize, @intCast(ACC[33].v))].v, rb: HEAP[@as(usize, @intCast(ACC[17].v))].v): lv
    |> std/grid:stored { ACC[39].v: lv }
    |> sminrb2(): _ -> 0
| else
    |> sminc(): _ -> 0

pub tor sminrb2 {} -> i64
sminrb2 = if(ACC[39].v == 1)
| then
    |> std/grid:stored { ACC[17].v: ACC[33].v }
    |> sminc(): _ -> 0
| else
    |> sminc(): _ -> 0

// heap_less(heap[best], heap[i]) == 1 -> swap heap[i],heap[best], i=best
pub tor sminc {} -> i64
sminc = hless(ra: HEAP[@as(usize, @intCast(ACC[17].v))].v, rb: HEAP[@as(usize, @intCast(ACC[16].v))].v): lv2
    |> std/grid:stored { ACC[39].v: lv2 }
    |> sminc2(): _ -> 0

pub tor sminc2 {} -> i64
sminc2 = if(ACC[39].v == 1)
| then
    |> idv(v: HEAP[@as(usize, @intCast(ACC[16].v))].v): tv
    |> std/grid:stored { HEAP[@as(usize, @intCast(ACC[16].v))].v: HEAP[@as(usize, @intCast(ACC[17].v))].v, HEAP[@as(usize, @intCast(ACC[17].v))].v: tv, ACC[16].v: ACC[17].v }
    |> sminl(): q -> q
| else
    |> ret0(): _ -> 0

// sift-up for heap build: hi>0, parent=(hi-1)>>1
pub tor sifup { hi: i64 } -> i64
sifup = std/grid:stored { ACC[16].v: hi }
    |> sifup2(): _ -> 0

pub tor sifup2 {} -> i64
sifup2 = if(ACC[16].v <= 0)
| then
    |> ret0(): _ -> 0
| else
    |> idv(v: @divTrunc(ACC[16].v - 1, 2)): p
    |> std/grid:stored { ACC[17].v: p }
    |> sifup3(): _ -> 0

pub tor sifup3 {} -> i64
sifup3 = hless(ra: HEAP[@as(usize, @intCast(ACC[16].v))].v, rb: HEAP[@as(usize, @intCast(ACC[17].v))].v): lv
    |> std/grid:stored { ACC[39].v: lv }
    |> sifup4(): _ -> 0

pub tor sifup4 {} -> i64
sifup4 = if(ACC[39].v == 1)
| then
    |> idv(v: HEAP[@as(usize, @intCast(ACC[16].v))].v): tv
    |> std/grid:stored { HEAP[@as(usize, @intCast(ACC[16].v))].v: HEAP[@as(usize, @intCast(ACC[17].v))].v, HEAP[@as(usize, @intCast(ACC[17].v))].v: tv, ACC[16].v: ACC[17].v }
    |> sifup2(): q -> q
| else
    |> ret0(): _ -> 0

// ---- run record generation: j-loop fills RK/RS/RV/RT ----
pub tor rungen { j: i64 } -> i64
rungen = if(j >= 12000)
| then
    |> hsort(n: 12000): _
    |> dedup(j: 0): _ -> 0
| else
    |> lcg(): rk1
    |> std/grid:stored { ACC[7].v: @rem(rk1, 40000), RK[@as(usize, @intCast(j))].v: @rem(rk1, 40000), RS[@as(usize, @intCast(j))].v: ACC[1].v, ACC[1].v: ACC[1].v + 1 }
    |> lcg(): rt1
    |> iftomb(j, rt1): _ -> 0

pub tor iftomb { j: i64, rt1: i64 } -> i64
iftomb = if(@rem(rt1, 10) == 0)
| then
    |> std/grid:stored { RT[@as(usize, @intCast(j))].v: 1, RV[@as(usize, @intCast(j))].v: 0 }
    |> rungen(j: j + 1): q -> q
| else
    |> lcg(): rv1
    |> std/grid:stored { RT[@as(usize, @intCast(j))].v: 0, RV[@as(usize, @intCast(j))].v: 1 + @rem(rv1, 100000) }
    |> rungen(j: j + 1): q -> q

// dedup-first-per-k append to ALL*; run_pos/run_end mark boundaries
pub tor dedup { j: i64 } -> i64
dedup = std/grid:stored { RUNPOS[@as(usize, @intCast(ACC[5].v))].v: ACC[13].v, ACC[11].v: -1 }
    |> dedup2(j): _ -> 0

pub tor dedup2 { j: i64 } -> i64
dedup2 = if(j >= 12000)
| then
    |> std/grid:stored { RUNEND[@as(usize, @intCast(ACC[5].v))].v: ACC[13].v }
    |> rnnext(): _ -> 0
| else
    |> ifnewk(j): _ -> 0

pub tor ifnewk { j: i64 } -> i64
ifnewk = if(RK[@as(usize, @intCast(j))].v != ACC[11].v)
| then
    |> std/grid:stored { ALLK[@as(usize, @intCast(ACC[13].v))].v: RK[@as(usize, @intCast(j))].v, ALLS[@as(usize, @intCast(ACC[13].v))].v: RS[@as(usize, @intCast(j))].v, ALLV[@as(usize, @intCast(ACC[13].v))].v: RV[@as(usize, @intCast(j))].v, ALLT[@as(usize, @intCast(ACC[13].v))].v: RT[@as(usize, @intCast(j))].v, ACC[11].v: RK[@as(usize, @intCast(j))].v, ACC[13].v: ACC[13].v + 1 }
    |> dedup2(j: j + 1): q -> q
| else
    |> dedup2(j: j + 1): q -> q

pub tor rnnext {} -> i64
rnnext = std/grid:stored { ACC[5].v: ACC[5].v + 1 }
    |> ifmorerun2(): _ -> 0

pub tor ifmorerun2 {} -> i64
ifmorerun2 = if(ACC[5].v < 8)
| then
    |> rungen(j: 0): _ -> 0
| else
    |> l1merge(): _ -> 0

// ---- l1 merge: append l1 as final run if nonempty ----
pub tor l1merge {} -> i64
l1merge = if(ACC[30].v > 0)
| then
    |> std/grid:stored { RUNPOS[8].v: ACC[13].v, ACC[15].v: 9 }
    |> l1copy(j: 0): _ -> 0
| else
    |> std/grid:stored { ACC[15].v: 8 }
    |> heapbuild(): _ -> 0

pub tor l1copy { j: i64 } -> i64
l1copy = if(j >= ACC[30].v)
| then
    |> std/grid:stored { RUNEND[8].v: ACC[13].v }
    |> heapbuild(): _ -> 0
| else
    |> std/grid:stored { ALLK[@as(usize, @intCast(ACC[13].v))].v: L1K[@as(usize, @intCast(j))].v, ALLS[@as(usize, @intCast(ACC[13].v))].v: 0, ALLV[@as(usize, @intCast(ACC[13].v))].v: L1V[@as(usize, @intCast(j))].v, ALLT[@as(usize, @intCast(ACC[13].v))].v: 0, ACC[13].v: ACC[13].v + 1 }
    |> l1copy(j: j + 1): q -> q

// ---- heap build over runs ----
pub tor heapbuild {} -> i64
heapbuild = std/grid:stored { ACC[14].v: 0 }
    |> hb1(r: 0): _ -> 0

pub tor hb1 { r: i64 } -> i64
hb1 = std/grid:stored { ACC[31].v: r }
    |> hb2(): _ -> 0

pub tor hb2 {} -> i64
hb2 = if(ACC[31].v >= ACC[15].v)
| then
    |> kmerge(): _ -> 0
| else
    |> ifhbnonempty(r: ACC[31].v): _ -> 0

pub tor ifhbnonempty { r: i64 } -> i64
ifhbnonempty = if(RUNPOS[@as(usize, @intCast(r))].v < RUNEND[@as(usize, @intCast(r))].v)
| then
    |> std/grid:stored { HEAP[@as(usize, @intCast(ACC[14].v))].v: r, ACC[16].v: ACC[14].v }
    |> sifup2x(): _ -> 0
| else
    |> hb1(r: ACC[31].v + 1): q -> q

pub tor sifup2x {} -> i64
sifup2x = sifup(hi: ACC[16].v): _
    |> std/grid:stored { ACC[14].v: ACC[14].v + 1 }
    |> hb1(r: ACC[31].v + 1): _ -> 0

// ---- k-way merge emit ----
pub tor kmerge {} -> i64
kmerge = if(ACC[14].v <= 0)
| then
    |> aftermerge(): _ -> 0
| else
    |> mergepop(): _ -> 0

pub tor mergepop {} -> i64
mergepop = idv(v: HEAP[0].v): tr
    |> std/grid:stored { ACC[19].v: tr, ACC[20].v: RUNPOS[@as(usize, @intCast(tr))].v }
    |> mergeemit(): _ -> 0

pub tor mergeemit {} -> i64
mergeemit = idv(v: ALLV[@as(usize, @intCast(ACC[20].v))].v): v
    |> idv(v: ALLT[@as(usize, @intCast(ACC[20].v))].v): t
    |> std/grid:stored { ACC[21].v: v, ACC[22].v: t, RUNPOS[@as(usize, @intCast(ACC[19].v))].v: ACC[20].v + 1 }
    |> ifnewkey(): _ -> 0

pub tor ifnewkey {} -> i64
ifnewkey = if(ALLK[@as(usize, @intCast(ACC[20].v))].v != ACC[23].v)
| then
    |> std/grid:stored { ACC[23].v: ALLK[@as(usize, @intCast(ACC[20].v))].v }
    |> ifnotomb(): _ -> 0
| else
    |> heapfix(): _ -> 0

pub tor ifnotomb {} -> i64
ifnotomb = if(ACC[22].v == 0)
| then
    |> std/grid:stored { NEWK[@as(usize, @intCast(ACC[24].v))].v: ALLK[@as(usize, @intCast(ACC[20].v))].v, NEWV[@as(usize, @intCast(ACC[24].v))].v: ACC[21].v, ACC[24].v: ACC[24].v + 1 }
    |> heapfix(): _ -> 0
| else
    |> heapfix(): _ -> 0

pub tor heapfix {} -> i64
heapfix = if(RUNPOS[@as(usize, @intCast(ACC[19].v))].v < RUNEND[@as(usize, @intCast(ACC[19].v))].v)
| then
    |> smin(i: 0, hsz: ACC[14].v): _
    |> kmerge(): _ -> 0
| else
    |> heappop(): _ -> 0

pub tor heappop {} -> i64
heappop = std/grid:stored { ACC[14].v: ACC[14].v - 1 }
    |> heappop2(): _ -> 0

pub tor heappop2 {} -> i64
heappop2 = if(ACC[14].v > 0)
| then
    |> std/grid:stored { HEAP[0].v: HEAP[@as(usize, @intCast(ACC[14].v))].v }
    |> smin(i: 0, hsz: ACC[14].v): _
    |> kmerge(): _ -> 0
| else
    |> kmerge(): _ -> 0

// copy NEW* -> L1*, record n_l1, ck += n_l1
pub tor aftermerge {} -> i64
aftermerge = std/grid:stored { ACC[31].v: ACC[24].v }
    |> l1set(j: 0): _ -> 0

pub tor l1set { j: i64 } -> i64
l1set = if(j >= ACC[31].v)
| then
    |> std/grid:stored { ACC[30].v: ACC[31].v, ACC[3].v: @rem(ACC[3].v * 37 + ACC[31].v, 1000000007) }
    |> queries(): _ -> 0
| else
    |> std/grid:stored { L1K[@as(usize, @intCast(j))].v: NEWK[@as(usize, @intCast(j))].v, L1V[@as(usize, @intCast(j))].v: NEWV[@as(usize, @intCast(j))].v }
    |> l1set(j: j + 1): q -> q

// ---- 60000 binary-search queries per cycle ----
pub tor queries {} -> i64
queries = std/grid:stored { ACC[25].v: 0 }
    |> ql1(): _ -> 0

pub tor ql1 {} -> i64
ql1 = if(ACC[25].v >= 60000)
| then
    |> cycnext(): _ -> 0
| else
    |> lcg(): rq
    |> std/grid:stored { ACC[26].v: @rem(rq, 40000), ACC[27].v: 0, ACC[28].v: ACC[31].v }
    |> qsearch(): _ -> 0

pub tor qsearch {} -> i64
qsearch = if(ACC[27].v < ACC[28].v)
| then
    |> idv(v: @divTrunc(ACC[27].v + ACC[28].v, 2)): m
    |> std/grid:stored { ACC[29].v: m }
    |> qcmp(): _ -> 0
| else
    |> qfound(): _ -> 0

pub tor qcmp {} -> i64
qcmp = if(L1K[@as(usize, @intCast(ACC[29].v))].v < ACC[26].v)
| then
    |> std/grid:stored { ACC[27].v: ACC[29].v + 1 }
    |> qsearch(): q -> q
| else
    |> std/grid:stored { ACC[28].v: ACC[29].v }
    |> qsearch(): q -> q

pub tor qfound {} -> i64
qfound = if(ACC[27].v < ACC[31].v)
| then
    |> ifqeq(): _ -> 0
| else
    |> qnext(): _ -> 0

pub tor ifqeq {} -> i64
ifqeq = if(L1K[@as(usize, @intCast(ACC[27].v))].v == ACC[26].v)
| then
    |> std/grid:stored { ACC[2].v: ACC[2].v + 1, ACC[3].v: @rem(ACC[3].v * 31 + L1V[@as(usize, @intCast(ACC[27].v))].v, 1000000007) }
    |> qnext(): _ -> 0
| else
    |> qnext(): _ -> 0

pub tor qnext {} -> i64
qnext = std/grid:stored { ACC[25].v: ACC[25].v + 1 }
    |> ql1(): _ -> 0

pub tor cycnext {} -> i64
cycnext = std/grid:stored { ACC[4].v: ACC[4].v + 1 }
    |> ifcyc(): _ -> 0

pub tor ifcyc {} -> i64
ifcyc = if(ACC[4].v < 4)
| then
    |> cycbody(): _ -> 0
| else
    |> done(): _ -> 0

pub tor cycbody {} -> i64
cycbody = std/grid:stored { ACC[5].v: 0, ACC[13].v: 0, ACC[24].v: 0, ACC[11].v: -1, ACC[23].v: -1 }
    |> rungen(j: 0): _ -> 0

pub tor done {} -> i64
done = std/io:print.ln("{{ ACC[2].v:d }}")
    |> std/io:print.ln("{{ ACC[3].v:d }}")
    |> ret0(): _ -> 0

// note: ACC[2] hits must persist across cycles — do NOT reset in cycbody (it doesn't)
// main entry
std/grid:stored { ACC[0].v: 555123456, ACC[1].v: 1, ACC[4].v: 0 }
|> cycbody(): _

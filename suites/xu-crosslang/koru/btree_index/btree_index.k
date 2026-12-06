import std/io
import std/grid

// B+ tree: order-32 nodes. node u: ISL[u], NKEY[u], NLEAF[u],
// KEYS[u*32+j], VALS[u*32+j], CHLD[u*33+j]
std/grid:new(ISL, size: 8192) { v: 0[i64] }
std/grid:new(NKEY, size: 8192) { v: 0[i64] }
std/grid:new(NLEAF, size: 8192) { v: 0[i64] }
std/grid:new(KEYS, size: 262144) { v: 0[i64] }
std/grid:new(VALS, size: 262144) { v: 0[i64] }
std/grid:new(CHLD, size: 270336) { v: 0[i64] }
std/grid:new(PN, size: 32) { v: 0[i64] }
std/grid:new(PI, size: 32) { v: 0[i64] }
std/grid:new(ACC, size: 64) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=i 2=k 3=v 4=hits 5=ck 6=q 7=rr 8=lo_k 9=hi_k 10=cnt 11=s
// 12=u 13=depth 14=lo 15=hi 16=mid 17=base 18=n 19=j 20=leaf 21=up_key
// 22=up_right 23=d 24=p 25=ins 26=pn 27=kidx 28=pbase 29=pcbase 30=nr
// 31=nrbase 32=nrcbase 33=m 34=c 35=newroot 36=idx 37=done 38=root 39=nn
// G: 0..15 scratch

// ---- lcg ----
pub tor lcg {} -> i64
lcg = std/grid:stored { ACC[0].v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648) }
    |> idv(v: ACC[0].v): r -> r

// ---- alloc_node(leaf) -> u in ACC39 ----
pub tor anode { leaf: i64 } -> i64
anode = std/grid:stored { ACC[39].v: NKEY[0].v * 0 + G[15].v }
    |> anode2(leaf): _ -> 0

// NN counter lives in G[15]
pub tor anode2 { leaf: i64 } -> i64
anode2 = std/grid:stored { ISL[@as(usize, @intCast(G[15].v))].v: leaf, NKEY[@as(usize, @intCast(G[15].v))].v: 0, NLEAF[@as(usize, @intCast(G[15].v))].v: -1, G[15].v: G[15].v + 1 }
    |> anode3(): _ -> 0

pub tor anode3 {} -> i64
anode3 = std/grid:stored { ACC[39].v: G[15].v - 1, ACC[33].v: 0 }
    |> anode4(): _ -> 0

// zero keys/vals (32) and set children -1 (33)
pub tor anode4 {} -> i64
anode4 = if(ACC[33].v >= 32)
| then
    |> anode5(): _ -> 0
| else
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[39].v * 32 + ACC[33].v))].v: 0, VALS[@as(usize, @intCast(ACC[39].v * 32 + ACC[33].v))].v: 0, ACC[33].v: ACC[33].v + 1 }
    |> anode4(): q -> q

pub tor anode5 {} -> i64
anode5 = std/grid:stored { ACC[33].v: 0 }
    |> anode6(): _ -> 0

pub tor anode6 {} -> i64
anode6 = if(ACC[33].v >= 33)
| then -> 0
| else
    |> std/grid:stored { CHLD[@as(usize, @intCast(ACC[39].v * 33 + ACC[33].v))].v: -1, ACC[33].v: ACC[33].v + 1 }
    |> anode6(): q -> q

// ---- binary search helpers ----
// upper-bound: first idx with keys[base+idx] > k  (child descent)
pub tor bsu { u: i64, k: i64 } -> i64
bsu = std/grid:stored { ACC[14].v: 0, ACC[15].v: NKEY[@as(usize, @intCast(u))].v, ACC[17].v: u * 32 }
    |> bsu1(k): _ -> 0

pub tor bsu1 { k: i64 } -> i64
bsu1 = if(ACC[14].v >= ACC[15].v)
| then
    |> idv(v: ACC[14].v): r -> r
| else
    |> std/grid:stored { ACC[16].v: @divTrunc(ACC[14].v + ACC[15].v, 2) }
    |> bsu2(k): _ -> 0

pub tor bsu2 { k: i64 } -> i64
bsu2 = if(KEYS[@as(usize, @intCast(ACC[17].v + ACC[16].v))].v <= k)
| then
    |> std/grid:stored { ACC[14].v: ACC[16].v + 1 }
    |> bsu1(k): q -> q
| else
    |> std/grid:stored { ACC[15].v: ACC[16].v }
    |> bsu1(k): q -> q

// lower-bound: first idx with keys[base+idx] >= k  (leaf search)
pub tor bsl { u: i64, k: i64 } -> i64
bsl = std/grid:stored { ACC[14].v: 0, ACC[15].v: NKEY[@as(usize, @intCast(u))].v, ACC[17].v: u * 32 }
    |> bsl1(k): _ -> 0

pub tor bsl1 { k: i64 } -> i64
bsl1 = if(ACC[14].v >= ACC[15].v)
| then
    |> idv(v: ACC[14].v): r -> r
| else
    |> std/grid:stored { ACC[16].v: @divTrunc(ACC[14].v + ACC[15].v, 2) }
    |> bsl2(k): _ -> 0

pub tor bsl2 { k: i64 } -> i64
bsl2 = if(KEYS[@as(usize, @intCast(ACC[17].v + ACC[16].v))].v < k)
| then
    |> std/grid:stored { ACC[14].v: ACC[16].v + 1 }
    |> bsl1(k): q -> q
| else
    |> std/grid:stored { ACC[15].v: ACC[16].v }
    |> bsl1(k): q -> q

// ---- descend_leaf(k) -> leaf u in ACC12 (no path) ----
pub tor dleaf { k: i64 } -> i64
dleaf = std/grid:stored { ACC[12].v: ACC[38].v }
    |> dleaf1(k): _ -> 0

pub tor dleaf1 { k: i64 } -> i64
dleaf1 = if(ISL[@as(usize, @intCast(ACC[12].v))].v == 1)
| then -> 0
| else
    |> bsu(u: ACC[12].v, k): _
    |> std/grid:stored { ACC[12].v: CHLD[@as(usize, @intCast(ACC[12].v * 33 + ACC[14].v))].v }
    |> dleaf1(k): _ -> 0

// ---- insert descend with path recording ----
// idesc: walk from root to leaf recording PN/PI; ends with ACC12=leaf, ACC13=depth
pub tor idesc { k: i64 } -> i64
idesc = std/grid:stored { ACC[12].v: ACC[38].v, ACC[13].v: 0 }
    |> idesc1(k): _ -> 0

pub tor idesc1 { k: i64 } -> i64
idesc1 = if(ISL[@as(usize, @intCast(ACC[12].v))].v == 1)
| then -> 0
| else
    |> bsu(u: ACC[12].v, k): _
    |> std/grid:stored { PN[@as(usize, @intCast(ACC[13].v))].v: ACC[12].v, PI[@as(usize, @intCast(ACC[13].v))].v: ACC[14].v, ACC[13].v: ACC[13].v + 1 }
    |> std/grid:stored { ACC[12].v: CHLD[@as(usize, @intCast(ACC[12].v * 33 + ACC[14].v))].v }
    |> idesc1(k): _ -> 0

// ---- leaf insert: binary search, update-or-shift-insert, maybe split ----
pub tor bins { k: i64 } -> i64
bins = bsl(u: ACC[12].v, k): _
    |> std/grid:stored { ACC[17].v: ACC[12].v * 32, ACC[18].v: NKEY[@as(usize, @intCast(ACC[12].v))].v }
    |> ifupd(k): _ -> 0

// if found existing key -> update val, done flag ACC37=1
pub tor ifupd { k: i64 } -> i64
ifupd = if(ACC[14].v < ACC[18].v)
| then
    |> ifeq(k): _ -> 0
| else
    |> lshift(k): _ -> 0

pub tor ifeq { k: i64 } -> i64
ifeq = if(KEYS[@as(usize, @intCast(ACC[17].v + ACC[14].v))].v == k)
| then
    |> std/grid:stored { VALS[@as(usize, @intCast(ACC[17].v + ACC[14].v))].v: ACC[3].v, ACC[37].v: 1 }
    |> idone(): _ -> 0
| else
    |> lshift(k): q -> q

pub tor idone {} -> i64
idone -> 0

// shift keys/vals right from n down to lo, insert k/v at lo
pub tor lshift { k: i64 } -> i64
lshift = std/grid:stored { ACC[19].v: ACC[18].v, ACC[2].v: k }
    |> lsh1(): _ -> 0

pub tor lsh1 {} -> i64
lsh1 = if(ACC[19].v <= ACC[14].v)
| then
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[17].v + ACC[14].v))].v: ACC[2].v, VALS[@as(usize, @intCast(ACC[17].v + ACC[14].v))].v: ACC[3].v, NKEY[@as(usize, @intCast(ACC[12].v))].v: ACC[18].v + 1 }
    |> lchk(): _ -> 0
| else
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[17].v + ACC[19].v))].v: KEYS[@as(usize, @intCast(ACC[17].v + ACC[19].v - 1))].v, VALS[@as(usize, @intCast(ACC[17].v + ACC[19].v))].v: VALS[@as(usize, @intCast(ACC[17].v + ACC[19].v - 1))].v, ACC[19].v: ACC[19].v - 1 }
    |> lsh1(): q -> q

// k stashed in ACC2 for lsh1

// after insert: if n<32 done; else split leaf and propagate
pub tor lchk {} -> i64
lchk = if(NKEY[@as(usize, @intCast(ACC[12].v))].v < 32)
| then -> 0
| else
    |> lsplit(): _ -> 0

// split leaf u=ACC12: alloc right leaf r, copy upper half, link, set up_key/up_right
pub tor lsplit {} -> i64
lsplit = anode(leaf: 1): _
    |> std/grid:stored { ACC[30].v: G[15].v - 1, ACC[33].v: 0, NKEY[@as(usize, @intCast(G[15].v - 1))].v: 16 }
    |> lsp1(): _ -> 0

pub tor lsp1 {} -> i64
lsp1 = if(ACC[33].v >= 16)
| then
    |> std/grid:stored { NKEY[@as(usize, @intCast(ACC[12].v))].v: 16, NLEAF[@as(usize, @intCast(ACC[30].v))].v: NLEAF[@as(usize, @intCast(ACC[12].v))].v, NLEAF[@as(usize, @intCast(ACC[12].v))].v: ACC[30].v, ACC[21].v: KEYS[@as(usize, @intCast(ACC[30].v * 32))].v, ACC[22].v: ACC[30].v, ACC[23].v: ACC[13].v - 1 }
    |> prop(): _ -> 0
| else
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[30].v * 32 + ACC[33].v))].v: KEYS[@as(usize, @intCast(ACC[12].v * 32 + 16 + ACC[33].v))].v, VALS[@as(usize, @intCast(ACC[30].v * 32 + ACC[33].v))].v: VALS[@as(usize, @intCast(ACC[12].v * 32 + 16 + ACC[33].v))].v, ACC[33].v: ACC[33].v + 1 }
    |> lsp1(): q -> q

// propagate up_key/up_right through path[depth-1 .. 0]; internal split if pn==32
pub tor prop {} -> i64
prop = if(ACC[23].v < 0)
| then
    |> newroot(): _ -> 0
| else
    |> std/grid:stored { ACC[24].v: PN[@as(usize, @intCast(ACC[23].v))].v, ACC[25].v: PI[@as(usize, @intCast(ACC[23].v))].v }
    |> std/grid:stored { ACC[26].v: NKEY[@as(usize, @intCast(ACC[24].v))].v }
    |> std/grid:stored { ACC[27].v: ACC[26].v }
    |> psh1(): _ -> 0

// shift keys/children right at ins: kidx from pn down to >ins
pub tor psh1 {} -> i64
psh1 = if(ACC[27].v <= ACC[25].v)
| then
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[24].v * 32 + ACC[25].v))].v: ACC[21].v, CHLD[@as(usize, @intCast(ACC[24].v * 33 + ACC[25].v + 1))].v: ACC[22].v, NKEY[@as(usize, @intCast(ACC[24].v))].v: ACC[26].v + 1 }
    |> pchk(): _ -> 0
| else
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[24].v * 32 + ACC[27].v))].v: KEYS[@as(usize, @intCast(ACC[24].v * 32 + ACC[27].v - 1))].v, CHLD[@as(usize, @intCast(ACC[24].v * 33 + ACC[27].v + 1))].v: CHLD[@as(usize, @intCast(ACC[24].v * 33 + ACC[27].v))].v, ACC[27].v: ACC[27].v - 1 }
    |> psh1(): q -> q

pub tor pchk {} -> i64
pchk = if(NKEY[@as(usize, @intCast(ACC[24].v))].v < 32)
| then -> 0
| else
    |> isplit(): _ -> 0

// split internal node p=ACC24: mid=keys[pbase+16]; nr gets keys[17..31],children[17..32]
pub tor isplit {} -> i64
isplit = anode(leaf: 0): _
    |> std/grid:stored { ACC[30].v: G[15].v - 1, ACC[28].v: ACC[24].v * 32, ACC[29].v: ACC[24].v * 33, ACC[33].v: 0 }
    |> std/grid:stored { ACC[31].v: ACC[30].v * 32, ACC[32].v: ACC[30].v * 33 }
    |> isp1(): _ -> 0

// copy keys[17+m] for m<15
pub tor isp1 {} -> i64
isp1 = if(ACC[33].v >= 15)
| then
    |> std/grid:stored { ACC[34].v: 0 }
    |> isp2(): _ -> 0
| else
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[31].v + ACC[33].v))].v: KEYS[@as(usize, @intCast(ACC[28].v + 17 + ACC[33].v))].v, ACC[33].v: ACC[33].v + 1 }
    |> isp1(): q -> q

// copy children[17+c] for c<16
pub tor isp2 {} -> i64
isp2 = if(ACC[34].v >= 16)
| then
    |> std/grid:stored { NKEY[@as(usize, @intCast(ACC[24].v))].v: 16, NKEY[@as(usize, @intCast(ACC[30].v))].v: 15, ACC[21].v: KEYS[@as(usize, @intCast(ACC[28].v + 16))].v, ACC[22].v: ACC[30].v, ACC[23].v: ACC[23].v - 1 }
    |> prop(): _ -> 0
| else
    |> std/grid:stored { CHLD[@as(usize, @intCast(ACC[32].v + ACC[34].v))].v: CHLD[@as(usize, @intCast(ACC[29].v + 17 + ACC[34].v))].v, ACC[34].v: ACC[34].v + 1 }
    |> isp2(): q -> q

// new root when path exhausted; old root id saved in G[14] by caller
pub tor newroot {} -> i64
newroot = anode(leaf: 0): _
    |> std/grid:stored { ACC[35].v: G[15].v - 1 }
    |> std/grid:stored { KEYS[@as(usize, @intCast(ACC[35].v * 32))].v: ACC[21].v, CHLD[@as(usize, @intCast(ACC[35].v * 33))].v: G[14].v, CHLD[@as(usize, @intCast(ACC[35].v * 33 + 1))].v: ACC[22].v, NKEY[@as(usize, @intCast(ACC[35].v))].v: 1, ACC[38].v: ACC[35].v }
    |> ret0(): _ -> 0

// ---- lookup(k) -> ACC13 = val or -1 ----
pub tor lk { k: i64 } -> i64
lk = dleaf(k): _
    |> std/grid:stored { ACC[20].v: ACC[12].v }
    |> bsl(u: ACC[20].v, k): _
    |> std/grid:stored { ACC[17].v: ACC[20].v * 32, ACC[18].v: NKEY[@as(usize, @intCast(ACC[20].v))].v }
    |> lk2(k): _ -> 0

pub tor lk2 { k: i64 } -> i64
lk2 = if(ACC[14].v < ACC[18].v)
| then
    |> lk3(k): _ -> 0
| else
    |> std/grid:stored { ACC[13].v: -1 }
    |> ret0(): _ -> 0

pub tor lk3 { k: i64 } -> i64
lk3 = if(KEYS[@as(usize, @intCast(ACC[17].v + ACC[14].v))].v == k)
| then
    |> std/grid:stored { ACC[13].v: VALS[@as(usize, @intCast(ACC[17].v + ACC[14].v))].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACC[13].v: -1 }
    |> ret0(): _ -> 0

// ---- range scan: descend lo_k, leaf-chain walk ----
// ACC8=lo_k ACC9=hi_k ACC10=cnt ACC11=s ACC36=idx ACC37=done ACC12=u ACC20=leaf ACC19=j ACC17=base ACC18=n
pub tor rscan { lo_k: i64, hi_k: i64 } -> i64
rscan = std/grid:stored { ACC[8].v: lo_k, ACC[9].v: hi_k, ACC[10].v: 0, ACC[11].v: 0, ACC[37].v: 0 }
    |> dleaf(k: lo_k): _
    |> std/grid:stored { ACC[12].v: ACC[12].v, ACC[20].v: ACC[12].v }
    |> bsl(u: ACC[12].v, k: lo_k): _
    |> std/grid:stored { ACC[36].v: ACC[14].v }
    |> rj(): _ -> 0

// scan current leaf from idx=ACC36; j in ACC19
pub tor rj {} -> i64
rj = if(ACC[37].v == 1)
| then
    |> rnext(): _ -> 0
| else
    |> std/grid:stored { ACC[19].v: ACC[36].v, ACC[17].v: ACC[12].v * 32, ACC[18].v: NKEY[@as(usize, @intCast(ACC[12].v))].v }
    |> rj1(): _ -> 0

pub tor rj1 {} -> i64
rj1 = if(ACC[19].v >= ACC[18].v)
| then
    |> rnext(): _ -> 0
| else
    |> rj2(): _ -> 0

pub tor rj2 {} -> i64
rj2 = if(KEYS[@as(usize, @intCast(ACC[17].v + ACC[19].v))].v > ACC[9].v)
| then
    |> std/grid:stored { ACC[37].v: 1 }
    |> rnext(): _ -> 0
| else
    |> std/grid:stored { ACC[10].v: ACC[10].v + 1, ACC[11].v: @rem(ACC[11].v + VALS[@as(usize, @intCast(ACC[17].v + ACC[19].v))].v, 1000000007), ACC[19].v: ACC[19].v + 1 }
    |> rj1(): q -> q

// advance to next leaf; idx=0; u==-1 -> done
pub tor rnext {} -> i64
rnext = if(NLEAF[@as(usize, @intCast(ACC[12].v))].v == -1)
| then -> 0
| else
    |> std/grid:stored { ACC[12].v: NLEAF[@as(usize, @intCast(ACC[12].v))].v, ACC[36].v: 0, ACC[37].v: 0 }
    |> rj(): q -> q

// ---- driver ----
pub tor drv { i: i64 } -> i64
drv = if(i >= 80000)
| then
    |> qloop(q: 0): _ -> 0
| else
    |> lcg(): rng1
    |> std/grid:stored { ACC[2].v: @rem(rng1, 1000000) }
    |> lcg(): rng2
    |> std/grid:stored { ACC[3].v: @rem(@rem(i, 1000000) * 17 + @rem(rng2, 1024), 1000000) }
    |> binsave(i): _ -> 0

pub tor binsave { i: i64 } -> i64
binsave = idesc(k: ACC[2].v): _
    |> std/grid:stored { G[14].v: ACC[38].v, ACC[37].v: 0 }
    |> bins(k: ACC[2].v): _
    |> lchk(): _
    |> drv(i: i + 1): q -> q

// wait — idesc stores path; G14 must hold OLD root before any newroot. idesc starts
// ACC12=ACC38(root); if root splits all the way, newroot uses G14=old root.
// bins may early-exit on update (idone) — lchk still checks nkeys (unchanged) fine.

pub tor qloop { q: i64 } -> i64
qloop = if(q >= 120000)
| then
    |> rloop(r: 0): _ -> 0
| else
    |> lcg(): rng
    |> std/grid:stored { ACC[2].v: @rem(rng, 1000000) }
    |> lk(k: ACC[2].v): _
    |> std/grid:stored { ACC[13].v: ACC[13].v }
    |> qnext(q2: q): _ -> 0

pub tor qnext { q2: i64 } -> i64
qnext = if(ACC[13].v >= 0)
| then
    |> std/grid:stored { ACC[4].v: ACC[4].v + 1, ACC[5].v: @rem(ACC[5].v * 31 + ACC[13].v, 1000000007) }
    |> qloop(q: q2 + 1): _ -> 0
| else
    |> qloop(q: q2 + 1): _ -> 0

pub tor rloop { r: i64 } -> i64
rloop = if(r >= 2000)
| then
    |> fin(): _ -> 0
| else
    |> lcg(): rng
    |> std/grid:stored { ACC[8].v: @rem(rng, 999000), ACC[9].v: 0 }
    |> std/grid:stored { ACC[9].v: ACC[8].v + 1000 }
    |> rscan(lo_k: ACC[8].v, hi_k: ACC[9].v): _
    |> std/grid:stored { ACC[7].v: ACC[7].v + ACC[10].v, ACC[5].v: @rem(@rem(ACC[5].v * 37 + ACC[11].v, 1000000007) + ACC[10].v, 1000000007) }
    |> rloop(r: r + 1): q -> q

pub tor fin {} -> i64
fin = std/io:print.ln("{{ ACC[4].v + ACC[7].v:d }}")
    |> std/io:print.ln("{{ ACC[5].v:d }}")
    |> ret0(): _ -> 0

// entry: init root leaf node, rng seed, run driver
std/grid:stored { G[15].v: 0, ACC[0].v: 123456789, ACC[4].v: 0, ACC[5].v: 0, ACC[7].v: 0, ACC[38].v: 0 }
|> anode(leaf: 1): _
|> std/grid:stored { ACC[38].v: G[15].v - 1 }
|> drv(i: 0): _

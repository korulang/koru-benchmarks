import std/io
import std/grid

std/grid:new(V, size: 241) { v: 0[i64] }
std/grid:new(TR, size: 29200) { v: 0[i64] }
std/grid:new(A, size: 200) { v: 0[i64] }
std/grid:new(B, size: 300) { v: 0[i64] }
std/grid:new(OPT, size: 600) { v: 0[i64] }
std/grid:new(OVL, size: 600) { v: 0[i64] }
std/grid:new(ACC, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=pair 2=i 3=n 4=m 5=nmut 6=mi 7=kind 8=pos 9=p 10=d 11=k 12=x 13=y 14=found_d 15=oc/tmp
// G cells via ACC[10..]? need more — use TR? no. add G grid
std/grid:new(G, size: 16) { v: 0[i64] }
// G: 0=x 1=y 2=k 3=tbase 4=pbase 5=prev_k 6=prev_x 7=prev_y 8=x2 9=y2 10=sh 11=j 12=bd 13=oc 14=val 15=tmp

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> ret0(): _ -> 0

// ---- per-pair driver ----
pub tor pair { p: i64 } -> i64
pair = if(p >= 1200)
| then -> 0
| else
    // fill a[i]=b[i]=rng&63 for i<200 ; m=200
    |> std/grid:stored { ACC[3].v: 200, ACC[4].v: 200, ACC[2].v: 0 }
    |> fillab(): _
    // nmut = 18 + rng%11
    |> lcg(): _
    |> idv(v: 18 + @rem(ACC[0].v, 11)): nm
    |> std/grid:stored { ACC[5].v: nm, ACC[6].v: 0 }
    |> mut(): _
    // myers forward
    |> myers(): _
    // backtrack
    |> std/grid:stored { G[12].v: ACC[14].v, G[0].v: ACC[3].v, G[1].v: ACC[4].v, G[13].v: 0 }
    |> backt(): _
    // total_edits += found_d ; checksum
    |> std/grid:stored { ACC[6].v: ACC[14].v }
    |> idv(v: ACC[6].v): fd
    |> std/grid:stored { G[10].v: fd }
    |> cksum(): _
    |> pair(p: p + 1): q -> q

// fillab — a[i]=b[i]=rng&63 for i<200
pub tor fillab {} -> i64
fillab = if(ACC[2].v >= 200)
| then -> 0
| else
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 64)): vv
    |> std/grid:stored { A[@as(usize, @intCast(ACC[2].v))].v: vv, B[@as(usize, @intCast(ACC[2].v))].v: vv, ACC[2].v: ACC[2].v + 1 }
    |> fillab(): q -> q

// mut — nmut mutations on b (m=ACC[4])
pub tor mut {} -> i64
mut = if(ACC[6].v >= ACC[5].v)
| then -> 0
| else
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 3)): kd
    |> std/grid:stored { ACC[7].v: kd }
    |> mutgo(): _
    |> std/grid:stored { ACC[6].v: ACC[6].v + 1 }
    |> mut(): q -> q

// mutgo — dispatch kind 0/1/2
pub tor mutgo {} -> i64
mutgo = if(ACC[7].v == 0)
| then
    |> mgA(): _
    |> ret0(): _ -> 0
| else
    |> mgB(): _
    |> ret0(): _ -> 0

// mgA — kind0: m>120 -> delete else substitute
pub tor mgA {} -> i64
mgA = if(ACC[4].v > 120)
| then
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, ACC[4].v)): ps
    |> std/grid:stored { G[8].v: ps }
    |> delshift(): _
    |> ret0(): _ -> 0
| else
    |> submut(): _
    |> ret0(): _ -> 0

// mgB — kind!=0: kind==1 -> mgC else substitute
pub tor mgB {} -> i64
mgB = if(ACC[7].v == 1)
| then
    |> mgC(): _
    |> ret0(): _ -> 0
| else
    |> submut(): _
    |> ret0(): _ -> 0

// mgC — kind1: m<260 -> insert else substitute
pub tor mgC {} -> i64
mgC = if(ACC[4].v < 260)
| then
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, ACC[4].v + 1)): ps
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 64)): nv
    |> std/grid:stored { G[8].v: ps, G[14].v: nv }
    |> insshift(): _
    |> ret0(): _ -> 0
| else
    |> submut(): _
    |> ret0(): _ -> 0

// submut — kind==2 OR failed guards: pos=rng%m; b[pos]=rng&63
pub tor submut {} -> i64
submut = lcg(): _
    |> idv(v: @rem(ACC[0].v, ACC[4].v)): ps
    |> lcg(): _
    |> idv(v: @rem(ACC[0].v, 64)): nv
    |> std/grid:stored { B[@as(usize, @intCast(ps))].v: nv }
    |> ret0(): _ -> 0

// delshift — delete at pos G[8]: shift b[p]=b[p+1] for p=pos..m-2; m--
pub tor delshift {} -> i64
delshift = std/grid:stored { G[9].v: G[8].v }
    |> delgo(): _
    |> ret0(): _ -> 0

pub tor delgo {} -> i64
delgo = if(G[9].v + 1 >= ACC[4].v)
| then
    |> std/grid:stored { ACC[4].v: ACC[4].v - 1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: B[@as(usize, @intCast(G[9].v + 1))].v): nx
    |> std/grid:stored { B[@as(usize, @intCast(G[9].v))].v: nx, G[9].v: G[9].v + 1 }
    |> delgo(): _
    |> ret0(): _ -> 0

// insshift — insert nv=G[14] at pos G[8]: shift b[p]=b[p-1] p=m..pos+1; b[pos]=nv; m++
pub tor insshift {} -> i64
insshift = std/grid:stored { G[9].v: ACC[4].v }
    |> insgo(): _
    |> ret0(): _ -> 0

pub tor insgo {} -> i64
insgo = if(G[9].v <= G[8].v)
| then
    |> std/grid:stored { B[@as(usize, @intCast(G[8].v))].v: G[14].v, ACC[4].v: ACC[4].v + 1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: B[@as(usize, @intCast(G[9].v - 1))].v): pv
    |> std/grid:stored { B[@as(usize, @intCast(G[9].v))].v: pv, G[9].v: G[9].v - 1 }
    |> insgo(): _
    |> ret0(): _ -> 0

// ---- myers forward: v[off+1]=0; d=0..120; k=-d..d step2 ----
pub tor myers {} -> i64
myers = std/grid:stored { V[121].v: 0, ACC[10].v: 0, ACC[14].v: -1 }
    |> mdy(): _
    |> ret0(): _ -> 0

pub tor mdy {} -> i64
mdy = if(ACC[10].v > 120)
| then -> 0
| else
    |> std/grid:stored { ACC[11].v: 0 - ACC[10].v }
    |> mk(): _
    |> if(ACC[14].v >= 0)
        | then -> 0
        | else
            |> std/grid:stored { ACC[10].v: ACC[10].v + 1 }
            |> mdy(): _
    |> ret0(): _ -> 0

// mk — one k step: x selection + snake + store + goal check
pub tor mk {} -> i64
mk = if(ACC[11].v > ACC[10].v)
| then -> 0
| else
    |> idv(v: ACC[11].v): k
    |> idv(v: ACC[10].v): d
    |> idv(v: V[@as(usize, @intCast(120 + k - 1))].v): vm1
    |> idv(v: V[@as(usize, @intCast(120 + k + 1))].v): vp1
    |> idv(v: if(k == 0 - d) 1 else 0): c1
    |> idv(v: if(k != d) 1 else 0): c2
    |> idv(v: if(vm1 < vp1) 1 else 0): c3
    |> ifmx(c1, c2, c3, vp1, vm1, k): _
    |> std/grid:stored { ACC[11].v: ACC[11].v + 2 }
    |> mk(): _
    |> ret0(): _ -> 0

// ifmx — x = (k==-d || (k!=d && vm1<vp1)) ? vp1 : vm1+1 ; then snake
pub tor ifmx { c1: i64, c2: i64, c3: i64, vp1: i64, vm1: i64, k: i64 } -> i64
ifmx = idv(v: if(c1 == 1) 1 else c2 * c3): take
    |> ifmx2(take, vp1, vm1, k): _
    |> ret0(): _ -> 0

// ifmx2 — x = take?vp1:vm1+1 ; y=x-k ; snake ; store V/TR ; goal check
pub tor ifmx2 { take: i64, vp1: i64, vm1: i64, k: i64 } -> i64
ifmx2 = idv(v: if(take == 1) vp1 else vm1 + 1): x0
    |> idv(v: x0 - k): y0
    |> std/grid:stored { G[0].v: x0, G[1].v: y0 }
    |> snake(): _
    |> ret0(): _ -> 0

// snake — while x<200 && y<m && a[x]==b[y]: x++,y++
pub tor snake {} -> i64
snake = if(G[0].v >= 200)
| then
    |> goal(): _
    |> ret0(): _ -> 0
| else
    |> sn2(): _
    |> ret0(): _ -> 0

pub tor sn2 {} -> i64
sn2 = if(G[1].v >= ACC[4].v)
| then
    |> goal(): _
    |> ret0(): _ -> 0
| else
    |> idv(v: A[@as(usize, @intCast(G[0].v))].v): av
    |> idv(v: B[@as(usize, @intCast(G[1].v))].v): bv
    |> ifsn(av, bv): _
    |> ret0(): _ -> 0

pub tor ifsn { av: i64, bv: i64 } -> i64
ifsn = if(av == bv)
| then
    |> std/grid:stored { G[0].v: G[0].v + 1, G[1].v: G[1].v + 1 }
    |> snake(): _
    |> ret0(): _ -> 0
| else
    |> goal(): _
    |> ret0(): _ -> 0

// goal — store V[120+k]=x TR[d*241+120+k]=x ; if x>=200&&y>=m found_d=d
pub tor goal {} -> i64
goal = idv(v: ACC[11].v): k
    |> idv(v: ACC[10].v): d
    |> std/grid:stored { V[@as(usize, @intCast(120 + k))].v: G[0].v, TR[@as(usize, @intCast(d * 241 + 120 + k))].v: G[0].v }
    |> ifgl(): _
    |> ret0(): _ -> 0

pub tor ifgl {} -> i64
ifgl = if(G[0].v >= 200)
| then
    |> ifgl2(): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifgl2 {} -> i64
ifgl2 = if(G[1].v >= ACC[4].v)
| then
    |> std/grid:stored { ACC[14].v: ACC[10].v }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- backtrack: G[12]=bd, G[0]=x, G[1]=y, G[13]=oc ----
pub tor backt {} -> i64
backt = if(G[12].v <= 0)
| then
    // drain: while x>0&&y>0 op0
    |> drain(): _
    |> ret0(): _ -> 0
| else
    // k=x-y; prev_k via trace compare at pbase=(bd-1)*241
    |> idv(v: G[0].v - G[1].v): k
    |> std/grid:stored { G[2].v: k, G[3].v: (G[12].v - 1) * 241 }
    // trace[pbase+120+k-1] vs trace[pbase+120+k+1]
    |> idv(v: TR[@as(usize, @intCast(G[3].v + 120 + k - 1))].v): t1
    |> idv(v: TR[@as(usize, @intCast(G[3].v + 120 + k + 1))].v): t2
    |> idv(v: if(k == 0 - G[12].v) 1 else 0): c1
    |> idv(v: if(k != G[12].v) 1 else 0): c2
    |> idv(v: if(t1 < t2) 1 else 0): c3
    // prev_k = (c1==1 || (c2==1&&c3==1)) ? k+1 : k-1
    |> idv(v: if(c1 == 1) 1 else c2 * c3): tk
    |> idv(v: if(tk == 1) k + 1 else k - 1): pk
    |> std/grid:stored { G[5].v: pk }
    // prev_x = TR[pbase+120+pk]; prev_y = prev_x - pk
    |> idv(v: TR[@as(usize, @intCast(G[3].v + 120 + pk))].v): px
    |> std/grid:stored { G[6].v: px, G[7].v: px - pk }
    // snake-back: while x>prev_x && y>prev_y: op0=a[x-1]; x--,y--
    |> bsnake(): _
    // then x==prev_x? op1=b[y-1],y-- : op2=a[x-1],x--
    |> bop(): _
    |> std/grid:stored { G[12].v: G[12].v - 1 }
    |> backt(): _
    |> ret0(): _ -> 0

// bsnake — while G[0]>G[6] && G[1]>G[7]: op_type[oc]=0 op_val[oc]=a[x-1]; oc++,x--,y--
pub tor bsnake {} -> i64
bsnake = if(G[0].v <= G[6].v)
| then -> 0
| else
    |> if(G[1].v <= G[7].v)
        | then -> 0
        | else
            |> idv(v: A[@as(usize, @intCast(G[0].v - 1))].v): av
            |> std/grid:stored { OPT[@as(usize, @intCast(G[13].v))].v: 0, OVL[@as(usize, @intCast(G[13].v))].v: av, G[13].v: G[13].v + 1, G[0].v: G[0].v - 1, G[1].v: G[1].v - 1 }
            |> bsnake(): _
    |> ret0(): _ -> 0

// bop — x==prev_x ? op1=b[y-1] : op2=a[x-1]
pub tor bop {} -> i64
bop = if(G[0].v == G[6].v)
| then
    |> idv(v: B[@as(usize, @intCast(G[1].v - 1))].v): bv
    |> std/grid:stored { OPT[@as(usize, @intCast(G[13].v))].v: 1, OVL[@as(usize, @intCast(G[13].v))].v: bv, G[13].v: G[13].v + 1, G[1].v: G[1].v - 1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: A[@as(usize, @intCast(G[0].v - 1))].v): av
    |> std/grid:stored { OPT[@as(usize, @intCast(G[13].v))].v: 2, OVL[@as(usize, @intCast(G[13].v))].v: av, G[13].v: G[13].v + 1, G[0].v: G[0].v - 1 }
    |> ret0(): _ -> 0

// drain — while x>0&&y>0: op0=a[x-1]
pub tor drain {} -> i64
drain = if(G[0].v <= 0)
| then -> 0
| else
    |> if(G[1].v <= 0)
        | then -> 0
        | else
            |> idv(v: A[@as(usize, @intCast(G[0].v - 1))].v): av
            |> std/grid:stored { OPT[@as(usize, @intCast(G[13].v))].v: 0, OVL[@as(usize, @intCast(G[13].v))].v: av, G[13].v: G[13].v + 1, G[0].v: G[0].v - 1, G[1].v: G[1].v - 1 }
            |> drain(): _
    |> ret0(): _ -> 0

// cksum — sh=fd; j<oc: sh=(sh*131+OPT[j]*67+OVL[j])%mod; ck=(ck*31+sh)%mod; total+=fd
pub tor cksum {} -> i64
cksum = std/grid:stored { G[10].v: G[10].v, G[11].v: 0 }
    |> ckgo(): _
    |> ret0(): _ -> 0

pub tor ckgo {} -> i64
ckgo = if(G[11].v >= G[13].v)
| then
    // ck = (ck*31 + sh) % mod ; ACC[6] += fd? total_edits: use ACC[5]? — ACC[5]=nmut busy; use ACC[7]
    |> idv(v: @rem(ACC[9].v * 31 + G[10].v, 1000000007)): nck
    |> std/grid:stored { ACC[9].v: nck, ACC[8].v: ACC[8].v + ACC[6].v }
    |> ret0(): _ -> 0
| else
    |> idv(v: OPT[@as(usize, @intCast(G[11].v))].v): ot
    |> idv(v: OVL[@as(usize, @intCast(G[11].v))].v): ov
    |> idv(v: @rem(G[10].v * 131 + ot * 67 + ov, 1000000007)): nsh
    |> std/grid:stored { G[10].v: nsh, G[11].v: G[11].v + 1 }
    |> ckgo(): _
    |> ret0(): _ -> 0

// main: ACC[0]=20260501; pair(0); print ACC[8](total_edits) ACC[7](ck)
std/grid:stored { ACC[0].v: 20260501 }
|> pair(p: 0): _
|> std/io:print.ln("{{ ACC[8].v:d }}")
|> std/io:print.ln("{{ ACC[9].v:d }}")

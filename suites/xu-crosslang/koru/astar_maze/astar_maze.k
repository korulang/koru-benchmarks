// astar_maze — xu-crosslang port of tests/bench/astar_maze.xu.
// 60 rounds of: LCG-seeded maze carve (stack DFS, 2-cell jumps) +
// dead-end braid pass (~12% via rng%100) + A* (binary min-heap on
// (f,node), Manhattan heuristic) -> sum_d, poly_d. Prints both.
// Oracle: 11142 / 988916597.
//
// Spec lifted from cross/astar_maze.c (identical to .xu): W=H=81,
// start=82 (1,1), goal=79*81+79, carve bounds 1..79, heap f/n arrays
// 32768, heap tie-break on node id, rng=(rng*1103515245+12345)&2^31-1.
//
// OOB note: braid reads grid[idx+81] at y=79 -> idx 6561. C reads
// adjacent heap (UB), Rust would panic, Xu growable-list semantics
// unknown. Port pads ALL grids to 6562 and plants grid[6561]=1
// (non-open sentinel) — first try; flip to 0 if oracle disagrees.
//
// Koru shape: every Xu while -> tor-param self-recursion; heap sift
// up/down as recursive tors; the 4 A* relax blocks unrolled as
// if-led tors (bound baked in, v always in-bounds inside).
// grid/gsc/closed padded to 6562 so sentinel index never faults.

import std/io
import std/grid
import std/store

std/grid:new(grid, size: 6562) { v: 0[i64] }
std/grid:new(gsc, size: 6562) { v: 0[i64] }
std/grid:new(closed, size: 6562) { v: 0[i64] }
std/grid:new(stkx, size: 6562) { v: 0[i64] }
std/grid:new(stky, size: 6562) { v: 0[i64] }
std/grid:new(hf, size: 32768) { v: 0[i64] }
std/grid:new(hnn, size: 32768) { v: 0[i64] }
std/grid:new(dxs, size: 4) { v: 0[i64] }
std/grid:new(dys, size: 4) { v: 0[i64] }
std/grid:new(dirs, size: 4) { v: 0[i64] }
std/store:new(st) {
    rng: 0[i64], sp: 0[i64], ans: 0[i64], sum_d: 0[i64], poly_d: 0[i64],
    hp_len: 0[i64], dc: 0[i64], best: 0[i64], gu: 0[i64], ux: 0[i64],
    uy: 0[i64], u: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// abs — |a| as a value tor.
pub tor iabs { a: i64 } -> i64
iabs = if(a < 0)
| then -> 0 - a
| else -> a

// bet — heap better(a,b): f[a]<f[b] or (eq and n[a]<n[b]).
pub tor bet { a: i64, b: i64 } -> i64
bet = if(hf[@as(usize, @intCast(a))].v < hf[@as(usize, @intCast(b))].v or (hf[@as(usize, @intCast(a))].v == hf[@as(usize, @intCast(b))].v and hnn[@as(usize, @intCast(a))].v < hnn[@as(usize, @intCast(b))].v))
| then -> 1
| else -> 0

// hpushup — sift-up from index i while better(child,parent).
pub tor hpushup { i: i64 } -> i64
hpushup = if(i > 0)
| then
    |> idv(v: @divTrunc(i - 1, 2)): p
    |> bet(a: i, b: p): bv
    |> if(bv == 1)
        | then
            |> idv(v: hf[@as(usize, @intCast(p))].v): tf
            |> std/grid:stored { hf[@as(usize, @intCast(p))].v: hf[@as(usize, @intCast(i))].v, hf[@as(usize, @intCast(i))].v: tf }
            |> idv(v: hnn[@as(usize, @intCast(p))].v): tn
            |> std/grid:stored { hnn[@as(usize, @intCast(p))].v: hnn[@as(usize, @intCast(i))].v, hnn[@as(usize, @intCast(i))].v: tn }
            |> hpushup(i: p): q -> q
        | else -> 0
| else -> 0

// hpush — append (fv,nv) at hp_len then sift up.
pub tor hpush { fv: i64, nv: i64 } -> i64
hpush = std/grid:stored { hf[@as(usize, @intCast(st.hp_len))].v: fv, hnn[@as(usize, @intCast(st.hp_len))].v: nv }
    |> std/store:stored { st.hp_len: st.hp_len + 1 }
    |> hpushup(i: st.hp_len - 1): q -> q

// siftdown — restore heap from index i (sz = current hp_len).
pub tor siftdown { i: i64 } -> i64
siftdown = idv(v: 2 * i + 1): l
    |> std/store:stored { st.hp_len: st.hp_len }
    |> if(l >= st.hp_len)
        | then -> 0
        | else
            |> idv(v: l + 1): r
            |> std/store:stored { st.best: l }
            |> if(r < st.hp_len)
                | then
                    |> bet(a: r, b: l): bv
                    |> if(bv == 1)
                        | then
                            |> std/store:stored { st.best: r }
                            |> siftd2(i): q -> q
                        | else
                            |> siftd2(i): q -> q
                | else
                    |> siftd2(i): q -> q

// siftd2 — compare best-child vs i, swap+sift or stop.
pub tor siftd2 { i: i64 } -> i64
siftd2 = bet(a: st.best, b: i): bv
    |> if(bv == 1)
        | then
            |> idv(v: hf[@as(usize, @intCast(i))].v): tf
            |> std/grid:stored { hf[@as(usize, @intCast(i))].v: hf[@as(usize, @intCast(st.best))].v, hf[@as(usize, @intCast(st.best))].v: tf }
            |> idv(v: hnn[@as(usize, @intCast(i))].v): tn
            |> std/grid:stored { hnn[@as(usize, @intCast(i))].v: hnn[@as(usize, @intCast(st.best))].v, hnn[@as(usize, @intCast(st.best))].v: tn }
            |> siftdown(i: st.best): q -> q
        | else -> 0

// hpop — remove-min; produces node id (dummy param dodges 230_038).
pub tor hpop { d: i64 } -> i64
hpop = idv(v: hnn[0].v): top
    |> std/store:stored { st.hp_len: st.hp_len - 1 }
    |> idv(v: st.hp_len): sz
    |> if(sz > 0)
        | then
            |> std/grid:stored { hf[0].v: hf[@as(usize, @intCast(sz))].v, hnn[0].v: hnn[@as(usize, @intCast(sz))].v }
            |> siftdown(i: 0): _
            |> ret0(): _ -> top
        | else
            |> ret0(): _ -> top

// dirscan — collect valid carve dirs for cell (cx,cy); st.dc = count.
pub tor dirscan { cx: i64, cy: i64, d: i64, dc: i64 } -> i64
dirscan = if(d < 4)
| then
    |> idv(v: cx + dxs[@as(usize, @intCast(d))].v): nx
    |> idv(v: cy + dys[@as(usize, @intCast(d))].v): ny
    |> if(nx >= 1 and nx <= 79 and ny >= 1 and ny <= 79 and grid[@as(usize, @intCast(ny * 81 + nx))].v == 1)
        | then
            |> std/grid:stored { dirs[@as(usize, @intCast(dc))].v: d }
            |> dirscan(cx, cy, d: d + 1, dc: dc + 1): q -> q
        | else
            |> dirscan(cx, cy, d: d + 1, dc): q -> q
| else
    |> std/store:stored { st.dc: dc }
    |> ret0(): _ -> 0

// carvstep — one carve iteration while sp > 0.
pub tor carvstep {} -> i64
carvstep = if(st.sp > 0)
| then
    |> idv(v: stkx[@as(usize, @intCast(st.sp - 1))].v): cx
    |> idv(v: stky[@as(usize, @intCast(st.sp - 1))].v): cy
    |> std/store:stored { st.hp_len: st.hp_len }
    |> dirscan(cx, cy, d: 0, dc: 0): _
    |> if(st.dc == 0)
        | then
            |> std/store:stored { st.sp: st.sp - 1 }
            |> carvstep(): q -> q
        | else
            // rng = (rng*1103515245+12345) & 0x7fffffff ; pick = dirs[rng%dc]
            |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): nr
            |> std/store:stored { st.rng: nr }
            |> idv(v: dirs[@as(usize, @intCast(@rem(nr, st.dc)))].v): pick
            |> std/store:stored { st.hp_len: st.hp_len }
            |> idv(v: cx + dxs[@as(usize, @intCast(pick))].v): nx
            |> idv(v: cy + dys[@as(usize, @intCast(pick))].v): ny
            |> idv(v: @divTrunc(cx + nx, 2)): mx
            |> idv(v: @divTrunc(cy + ny, 2)): my
            |> std/grid:stored { grid[@as(usize, @intCast(my * 81 + mx))].v: 0, grid[@as(usize, @intCast(ny * 81 + nx))].v: 0 }
            |> std/grid:stored { stkx[@as(usize, @intCast(st.sp))].v: nx, stky[@as(usize, @intCast(st.sp))].v: ny }
            |> std/store:stored { st.sp: st.sp + 1 }
            |> carvstep(): q -> q
| else -> 0

// braidy — braid pass outer y loop (y = 1..79).
pub tor braidy { y: i64 } -> i64
braidy = if(y < 80)
| then
    |> braidx(x: 1, y): _
    |> braidy(y: y + 1): q -> q
| else -> 0

// braidx — braid inner x loop for fixed y.
pub tor braidx { x: i64, y: i64 } -> i64
braidx = if(x < 80)
| then
    |> idv(v: y * 81 + x): idx
    |> std/store:stored { st.hp_len: st.hp_len }
    |> if(grid[@as(usize, @intCast(idx))].v == 1 and ((grid[@as(usize, @intCast(idx - 1))].v == 0 and grid[@as(usize, @intCast(idx + 1))].v == 0) or (grid[@as(usize, @intCast(idx - 81))].v == 0 and grid[@as(usize, @intCast(idx + 81))].v == 0)))
        | then
            |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): nr
            |> std/store:stored { st.rng: nr }
            |> if(@rem(nr, 100) < 12)
                | then
                    |> std/grid:stored { grid[@as(usize, @intCast(idx))].v: 0 }
                    |> braidx(x: x + 1, y): q -> q
                | else
                    |> braidx(x: x + 1, y): q -> q
        | else
            |> braidx(x: x + 1, y): q -> q
| else -> 0

// ---- A* relax tors (bound baked in; v always in-bounds inside) ----
// Each: if neighbor open+unclosed+better-g then gsc[v]=gu, push f.

pub tor relu {} -> i64
relu = if(st.uy > 0)
| then
    |> if(grid[@as(usize, @intCast(st.u - 81))].v == 0 and closed[@as(usize, @intCast(st.u - 81))].v == 0 and st.gu < gsc[@as(usize, @intCast(st.u - 81))].v)
        | then
            |> relaxdo(v: st.u - 81, vx: st.ux, vy: st.uy - 1): q -> q
        | else -> 0
| else -> 0

pub tor reld {} -> i64
reld = if(st.uy + 1 < 81)
| then
    |> if(grid[@as(usize, @intCast(st.u + 81))].v == 0 and closed[@as(usize, @intCast(st.u + 81))].v == 0 and st.gu < gsc[@as(usize, @intCast(st.u + 81))].v)
        | then
            |> relaxdo(v: st.u + 81, vx: st.ux, vy: st.uy + 1): q -> q
        | else -> 0
| else -> 0

pub tor rell {} -> i64
rell = if(st.ux > 0)
| then
    |> if(grid[@as(usize, @intCast(st.u - 1))].v == 0 and closed[@as(usize, @intCast(st.u - 1))].v == 0 and st.gu < gsc[@as(usize, @intCast(st.u - 1))].v)
        | then
            |> relaxdo(v: st.u - 1, vx: st.ux - 1, vy: st.uy): q -> q
        | else -> 0
| else -> 0

pub tor relr {} -> i64
relr = if(st.ux + 1 < 81)
| then
    |> if(grid[@as(usize, @intCast(st.u + 1))].v == 0 and closed[@as(usize, @intCast(st.u + 1))].v == 0 and st.gu < gsc[@as(usize, @intCast(st.u + 1))].v)
        | then
            |> relaxdo(v: st.u + 1, vx: st.ux + 1, vy: st.uy): q -> q
        | else -> 0
| else -> 0

// relaxdo — gsc[v]=gu; f = gu + |gx-vx| + |gy-vy|; hpush(f,v).
pub tor relaxdo { v: i64, vx: i64, vy: i64 } -> i64
relaxdo = std/grid:stored { gsc[@as(usize, @intCast(v))].v: st.gu }
    |> idv(v: 79 - vx): dhx
    |> iabs(a: dhx): ax
    |> idv(v: 79 - vy): dhy
    |> iabs(a: dhy): ay
    |> idv(v: st.gu + ax + ay): f
    |> std/store:stored { st.hp_len: st.hp_len }
    |> hpush(fv: f, nv: v): q -> q

// astep — one A* iteration while heap nonempty and goal not hit.
pub tor astep {} -> i64
astep = if(st.hp_len > 0 and st.ans < 0)
| then
    |> hpop(d: 0): u
    |> std/store:stored { st.u: u }
    |> if(closed[@as(usize, @intCast(u))].v != 0)
        | then
            |> astep(): q -> q
        | else
            |> std/grid:stored { closed[@as(usize, @intCast(u))].v: 1 }
            |> if(u == 6478)
                | then
                    |> std/store:stored { st.ans: gsc[@as(usize, @intCast(u))].v }
                    |> ret0(): _ -> 0
                | else
                    |> idv(v: gsc[@as(usize, @intCast(u))].v + 1): gu
                    |> std/store:stored { st.gu: gu }
                    |> idv(v: @rem(u, 81)): ux
                    |> idv(v: @divTrunc(u, 81)): uy
                    |> std/store:stored { st.ux: ux, st.uy: uy }
                    |> relu(): _
                    |> reld(): _
                    |> rell(): _
                    |> relr(): _
                    |> astep(): q -> q
| else -> 0

// rst — reset grid/gsc/closed for i in [0,n).
pub tor rst { i: i64 } -> i64
rst = if(i < 6561)
| then
    |> std/grid:stored { grid[@as(usize, @intCast(i))].v: 1, gsc[@as(usize, @intCast(i))].v: 1000000000, closed[@as(usize, @intCast(i))].v: 0 }
    |> rst(i: i + 1): q -> q
| else -> 0

// rounds — one maze+A* round; m = 0..59.
pub tor rounds { m: i64 } -> i64
rounds = if(m < 60)
| then
    // rng seed; reset arrays; carve from (1,1)
    |> std/store:stored { st.rng: 100003 + m * 9973 }
    |> rst(i: 0): _
    |> std/grid:stored { grid[82].v: 0 }
    |> std/store:stored { st.sp: 1, st.ans: -1 }
    |> std/grid:stored { stkx[0].v: 1, stky[0].v: 1 }
    |> carvstep(): _
    // braid pass
    |> braidy(y: 1): _
    // A*: gsc[start]=0, hp_len=0, push (156,start)
    |> std/grid:stored { gsc[82].v: 0 }
    |> std/store:stored { st.hp_len: 0 }
    |> hpush(fv: 156, nv: 82): _
    |> astep(): _
    // accumulate
    |> idv(v: st.sum_d + st.ans): sd
    |> std/store:stored { st.sum_d: sd }
    |> idv(v: @rem(st.poly_d * 1000003 + st.ans, 1000000007)): pd
    |> std/store:stored { st.poly_d: pd }
    |> rounds(m: m + 1): q -> q
| else -> 0

pub tor bfs { head: i64, tail: i64 } -> i64
bfs = if(head < tail)
| then
    |> idv(v: stky[@as(usize, @intCast(head))].v * 81 + stkx[@as(usize, @intCast(head))].v): u
    |> std/store:stored { st.u: u }
    |> bfsnb(x: stkx[@as(usize, @intCast(head))].v, y: stky[@as(usize, @intCast(head))].v, head: head + 1, tail): q -> q
| else -> tail

pub tor bfsnb { x: i64, y: i64, head: i64, tail: i64 } -> i64
bfsnb = if(x + 1 <= 80)
| then
    |> if(grid[@as(usize, @intCast(y * 81 + x + 1))].v == 0 and closed[@as(usize, @intCast(y * 81 + x + 1))].v == 0)
        | then
            |> std/grid:stored { closed[@as(usize, @intCast(y * 81 + x + 1))].v: 1 }
            |> std/grid:stored { stkx[@as(usize, @intCast(tail))].v: x + 1, stky[@as(usize, @intCast(tail))].v: y }
            |> bfsnb2(x, y, head, tail: tail + 1): q -> q
        | else
            |> bfsnb2(x, y, head, tail): q -> q
| else
    |> bfsnb2(x, y, head, tail): q -> q

pub tor bfsnb2 { x: i64, y: i64, head: i64, tail: i64 } -> i64
bfsnb2 = if(x - 1 >= 0)
| then
    |> if(grid[@as(usize, @intCast(y * 81 + x - 1))].v == 0 and closed[@as(usize, @intCast(y * 81 + x - 1))].v == 0)
        | then
            |> std/grid:stored { closed[@as(usize, @intCast(y * 81 + x - 1))].v: 1 }
            |> std/grid:stored { stkx[@as(usize, @intCast(tail))].v: x - 1, stky[@as(usize, @intCast(tail))].v: y }
            |> bfsnb3(x, y, head, tail: tail + 1): q -> q
        | else
            |> bfsnb3(x, y, head, tail): q -> q
| else
    |> bfsnb3(x, y, head, tail): q -> q

pub tor bfsnb3 { x: i64, y: i64, head: i64, tail: i64 } -> i64
bfsnb3 = if(y + 1 <= 80)
| then
    |> if(grid[@as(usize, @intCast((y + 1) * 81 + x))].v == 0 and closed[@as(usize, @intCast((y + 1) * 81 + x))].v == 0)
        | then
            |> std/grid:stored { closed[@as(usize, @intCast((y + 1) * 81 + x))].v: 1 }
            |> std/grid:stored { stkx[@as(usize, @intCast(tail))].v: x, stky[@as(usize, @intCast(tail))].v: y + 1 }
            |> bfsnb4(x, y, head, tail: tail + 1): q -> q
        | else
            |> bfsnb4(x, y, head, tail): q -> q
| else
    |> bfsnb4(x, y, head, tail): q -> q

pub tor bfsnb4 { x: i64, y: i64, head: i64, tail: i64 } -> i64
bfsnb4 = if(y - 1 >= 0)
| then
    |> if(grid[@as(usize, @intCast((y - 1) * 81 + x))].v == 0 and closed[@as(usize, @intCast((y - 1) * 81 + x))].v == 0)
        | then
            |> std/grid:stored { closed[@as(usize, @intCast((y - 1) * 81 + x))].v: 1 }
            |> std/grid:stored { stkx[@as(usize, @intCast(tail))].v: x, stky[@as(usize, @intCast(tail))].v: y - 1 }
            |> bfs(head, tail: tail + 1): q -> q
        | else
            |> bfs(head, tail): q -> q
| else
    |> bfs(head, tail): q -> q

pub tor clrst { i: i64 } -> i64
clrst = if(i < 6561)
| then
    |> std/grid:stored { closed[@as(usize, @intCast(i))].v: 0 }
    |> clrst(i: i + 1): q -> q
| else -> 0

// ---- main ----
std/grid:stored { dxs[0].v: 0, dxs[1].v: 0, dxs[2].v: -2, dxs[3].v: 2 }
|> std/grid:stored { dys[0].v: -2, dys[1].v: 2, dys[2].v: 0, dys[3].v: 0 }
|> std/grid:stored { dirs[0].v: 0, dirs[1].v: 0, dirs[2].v: 0, dirs[3].v: 0 }
|> std/grid:stored { grid[6561].v: 1 }
|> std/store:stored { st.sum_d: 0, st.poly_d: 0, st.hp_len: 0 }
|> rounds(m: 0): _
|> std/io:print.ln("{{ st.sum_d:d }}")
|> std/io:print.ln("{{ st.poly_d:d }}")

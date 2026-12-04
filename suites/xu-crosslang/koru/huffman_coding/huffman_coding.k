// huffman_coding — xu-crosslang port of tests/bench/huffman_coding.xu.
// 20000 LCG symbols -> isqrt(seed%4096) in [0,64); freqs[64]; Huffman
// tree via min-heap (freq,nid); get_codes assigns canonical codes;
// encode to 32-bit words MSB-first; decode x50 rounds accumulating
// decoded_sum=(sum*33+ch)&0x7fffffff -> total_checksum. Prints it.
// Oracle: 42194116.
//
// Shape notes: counted loops are `for(0..N)` + `! each` (encode/gen/
// decode-inner are for-loops, not recursion — decode inner is ~120k
// bits/round so recursion was not an option). Heap tors lifted from
// astar_maze. Store stays slim per gap #35 — only cross-iteration
// fields; everything else is idv locals or each-bindings.

import std/io
import std/grid
import std/store

std/grid:new(raw, size: 20000) { v: 0[i64] }
std/grid:new(freqs, size: 64) { v: 0[i64] }
std/grid:new(nf, size: 256) { v: 0[i64] }
std/grid:new(nc, size: 256) { v: 0[i64] }
std/grid:new(nl, size: 256) { v: 0[i64] }
std/grid:new(nr, size: 256) { v: 0[i64] }
std/grid:new(cd, size: 64) { v: 0[i64] }
std/grid:new(cl, size: 64) { v: 0[i64] }
std/grid:new(hf, size: 512) { v: 0[i64] }
std/grid:new(hnn, size: 512) { v: 0[i64] }
std/grid:new(bitbuf, size: 8192) { v: 0[i64] }
std/grid:new(p2t, size: 34) { v: 0[i64] }
std/store:new(st) {
    seed: 0[i64], ncnt: 0[i64], hp_len: 0[i64], root: 0[i64],
    cw: 0[i64], cb: 0[i64], bc: 0[i64], widx: 0[i64],
    cn: 0[i64], ds: 0[i64], total: 0[i64],
    sl: 0[i64], sr: 0[i64], sb: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// ---- isqrt (Newton) ----
pub tor isqrt { n: i64 } -> i64
isqrt = if(n <= 0)
| then -> 0
| else
    |> idv(v: n): xv
    |> idv(v: @divTrunc(xv + 1, 2)): yv
    |> isqit(x: xv, y: yv, n): q -> q

pub tor isqit { x: i64, y: i64, n: i64 } -> i64
isqit = if(y < x)
| then
    |> isqit(x: y, y: @divTrunc(y + @divTrunc(n, y), 2), n): q -> q
| else -> x

// ---- heap: (freq,nid) min-heap, tie on nid ----
pub tor bet { a: i64, b: i64 } -> i64
bet = if(hf[@as(usize, @intCast(a))].v < hf[@as(usize, @intCast(b))].v or (hf[@as(usize, @intCast(a))].v == hf[@as(usize, @intCast(b))].v and hnn[@as(usize, @intCast(a))].v < hnn[@as(usize, @intCast(b))].v))
| then -> 1
| else -> 0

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

pub tor hpush { fv: i64, nv: i64 } -> i64
hpush = std/grid:stored { hf[@as(usize, @intCast(st.hp_len))].v: fv, hnn[@as(usize, @intCast(st.hp_len))].v: nv }
    |> std/store:stored { st.hp_len: st.hp_len + 1 }
    |> hpushup(i: st.hp_len - 1): q -> q

pub tor siftdown { i: i64 } -> i64
siftdown = idv(v: 2 * i + 1): l
    |> std/store:stored { st.sl: l }
    |> if(l >= st.hp_len)
        | then -> 0
        | else
            |> idv(v: l + 1): r
            |> std/store:stored { st.sr: r, st.sb: l }
            |> if(r < st.hp_len)
                | then
                    |> bet(a: r, b: l): bv
                    |> if(bv == 1)
                        | then
                            |> std/store:stored { st.sb: r }
                            |> siftd2(i): q -> q
                        | else
                            |> siftd2(i): q -> q
                | else
                    |> siftd2(i): q -> q

pub tor siftd2 { i: i64 } -> i64
siftd2 = bet(a: st.sb, b: i): bv
    |> if(bv == 1)
        | then
            |> idv(v: hf[@as(usize, @intCast(i))].v): tf
            |> std/grid:stored { hf[@as(usize, @intCast(i))].v: hf[@as(usize, @intCast(st.sb))].v, hf[@as(usize, @intCast(st.sb))].v: tf }
            |> idv(v: hnn[@as(usize, @intCast(i))].v): tn
            |> std/grid:stored { hnn[@as(usize, @intCast(i))].v: hnn[@as(usize, @intCast(st.sb))].v, hnn[@as(usize, @intCast(st.sb))].v: tn }
            |> siftdown(i: st.sb): q -> q
        | else -> 0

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

// ---- get_codes: recursive tree walk ----
pub tor gcc { nid: i64, cc: i64, cl: i64 } -> i64
gcc = if(nl[@as(usize, @intCast(nid))].v == -1 and nr[@as(usize, @intCast(nid))].v == -1)
| then
    |> std/grid:stored { cd[@as(usize, @intCast(nc[@as(usize, @intCast(nid))].v))].v: cc, cl[@as(usize, @intCast(nc[@as(usize, @intCast(nid))].v))].v: cl }
    |> ret0(): _ -> 0
| else
    |> idv(v: nl[@as(usize, @intCast(nid))].v): nlv
    |> gcc(nid: nlv, cc: cc * 2, cl: cl + 1): _
    |> idv(v: nr[@as(usize, @intCast(nid))].v): nrv
    |> gcc(nid: nrv, cc: cc * 2 + 1, cl: cl + 1): _
    |> ret0(): _ -> 0

// ---- encode helpers ----
// mflush — if 32 bits pending, push word and reset.
pub tor mflush {} -> i64
mflush = if(st.cb == 32)
| then
    |> std/grid:stored { bitbuf[@as(usize, @intCast(st.widx))].v: st.cw }
    |> std/store:stored { st.widx: st.widx + 1, st.cw: 0, st.cb: 0 }
    |> ret0(): _ -> 0
| else -> 0

// encsym — emit l bits of code c, MSB first (j=0 -> bit l-1).
pub tor encsym { c: i64, l: i64 } -> i64
encsym = for(0..l)
    ! each j
        |> idv(v: l - 1 - @as(i64, @intCast(j))): bi
        |> idv(v: @rem(@divTrunc(c, p2t[@as(usize, @intCast(bi))].v), 2)): bit
        |> idv(v: st.cw * 2 + bit): nw
        |> std/store:stored { st.cw: nw, st.cb: st.cb + 1 }
        |> mflush(): _
    | done
    |> std/store:stored { st.bc: st.bc + l }
    |> ret0(): _ -> 0

// ---- decode helpers ----
// walkbit — move cur_node by bit (0=left,1=right).
pub tor walkbit { bit: i64 } -> i64
walkbit = if(bit == 0)
| then
    |> std/store:stored { st.cn: nl[@as(usize, @intCast(st.cn))].v }
    |> ret0(): _ -> 0
| else
    |> std/store:stored { st.cn: nr[@as(usize, @intCast(st.cn))].v }
    |> ret0(): _ -> 0

// leafchk — if leaf: ds=(ds*33+ch)&mask; cn=root.
pub tor leafchk {} -> i64
leafchk = if(nl[@as(usize, @intCast(st.cn))].v == -1 and nr[@as(usize, @intCast(st.cn))].v == -1)
| then
    |> idv(v: @rem(st.ds * 33 + nc[@as(usize, @intCast(st.cn))].v, 2147483648)): nds
    |> std/store:stored { st.ds: nds, st.cn: st.root }
    |> ret0(): _ -> 0
| else -> 0

// dstep — one bit of the decode stream.
pub tor dstep { bi: i64 } -> i64
dstep = idv(v: @divTrunc(bi, 32)): wi
    |> idv(v: 31 - @rem(bi, 32)): bp
    |> idv(v: @rem(@divTrunc(bitbuf[@as(usize, @intCast(wi))].v, p2t[@as(usize, @intCast(bp))].v), 2)): bit
    |> walkbit(bit): _
    |> leafchk(): _
    |> ret0(): _ -> 0

// ---- tree build ----
// trypush — push leaf for ch if freqs[ch] > 0.
pub tor trypush { ch: i64 } -> i64
trypush = if(freqs[@as(usize, @intCast(ch))].v > 0)
| then
    |> idv(v: st.ncnt): nid
    |> std/grid:stored { nf[@as(usize, @intCast(nid))].v: freqs[@as(usize, @intCast(ch))].v, nc[@as(usize, @intCast(nid))].v: ch, nl[@as(usize, @intCast(nid))].v: -1, nr[@as(usize, @intCast(nid))].v: -1 }
    |> std/store:stored { st.ncnt: nid + 1 }
    |> hpush(fv: freqs[@as(usize, @intCast(ch))].v, nv: nid): _
    |> ret0(): _ -> 0
| else -> 0

// merge — while hp_len > 1: pop two, create parent, push.
pub tor merge {} -> i64
merge = if(st.hp_len > 1)
| then
    |> hpop(d: 0): n1
    |> hpop(d: 0): n2
    |> idv(v: st.ncnt): pid
    |> std/grid:stored { nf[@as(usize, @intCast(pid))].v: nf[@as(usize, @intCast(n1))].v + nf[@as(usize, @intCast(n2))].v, nc[@as(usize, @intCast(pid))].v: -1, nl[@as(usize, @intCast(pid))].v: n1, nr[@as(usize, @intCast(pid))].v: n2 }
    |> std/store:stored { st.ncnt: pid + 1 }
    |> hpush(fv: nf[@as(usize, @intCast(pid))].v, nv: pid): _
    |> merge(): q -> q
| else -> 0

// p2fill — powers of two 0..33
pub tor p2fill { k: i64 } -> i64
p2fill = if(k < 34)
| then
    |> if(k == 0)
        | then
            |> std/grid:stored { p2t[0].v: 1 }
            |> p2fill(k: k + 1): q -> q
        | else
            |> idv(v: p2t[@as(usize, @intCast(k - 1))].v * 2): pv
            |> std/grid:stored { p2t[@as(usize, @intCast(k))].v: pv }
            |> p2fill(k: k + 1): q -> q
| else -> 0

pub tor genall {} -> i64
genall = for(0..20000)
    ! each i
        |> idv(v: @rem(st.seed * 1103515245 + 12345, 2147483648)): ns
        |> std/store:stored { st.seed: ns }
        |> idv(v: @rem(ns, 4096)): m
        |> isqrt(n: m): c
        |> std/grid:stored { raw[@as(usize, @intCast(i))].v: c }
        |> std/grid:stored { freqs[@as(usize, @intCast(c))].v: freqs[@as(usize, @intCast(c))].v + 1 }
    | done
    |> ret0(): _ -> 0

pub tor leafall {} -> i64
leafall = for(0..64)
    ! each ch
        |> trypush(ch: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor encall {} -> i64
encall = for(0..20000)
    ! each i
        |> idv(v: raw[@as(usize, @intCast(i))].v): b
        |> encsym(c: cd[@as(usize, @intCast(b))].v, l: cl[@as(usize, @intCast(b))].v): _
    | done
    |> ret0(): _ -> 0

pub tor encflush2 {} -> i64
encflush2 = if(st.cb > 0)
| then
    |> idv(v: st.cw * p2t[@as(usize, @intCast(32 - st.cb))].v): fw
    |> std/grid:stored { bitbuf[@as(usize, @intCast(st.widx))].v: fw }
    |> ret0(): _ -> 0
| else -> 0

// decstep guards — round-boundary reset and end-of-round accumulate
pub tor rstcheck { bi: i64 } -> i64
rstcheck = if(bi == 0)
| then
    |> std/store:stored { st.cn: st.root, st.ds: 0 }
    |> ret0(): _ -> 0
| else -> 0

pub tor accm { bi: i64 } -> i64
accm = if(bi == st.bc - 1)
| then
    |> idv(v: @rem(st.total + st.ds, 2147483648)): nt
    |> std/store:stored { st.total: nt }
    |> ret0(): _ -> 0
| else -> 0

pub tor decall { tot: i64 } -> i64
decall = for(0..tot)
    ! each t
        |> idv(v: @rem(@as(i64, @intCast(t)), st.bc)): bi
        |> rstcheck(bi): _
        |> dstep(bi): _
        |> accm(bi): _
    | done
    |> ret0(): _ -> 0

pub tor phase2 {} -> i64
phase2 = merge(): _
    |> hpop(d: 0): rootnid
    |> std/store:stored { st.root: rootnid }
    |> gcc(nid: rootnid, cc: 0, cl: 0): _
    |> encall(): _
    |> encflush2(): _
    |> idv(v: 50 * st.bc): tot
    |> decall(tot): _
    |> std/io:print.ln("{{ st.total:d }}")
    |> ret0(): _ -> 0

// ---- main ----
p2fill(k: 0): _
|> std/store:stored { st.seed: 123456789, st.ncnt: 0, st.hp_len: 0, st.cw: 0, st.cb: 0, st.bc: 0, st.widx: 0, st.total: 0 }
|> genall(): _
|> leafall(): _
|> phase2(): _

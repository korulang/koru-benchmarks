// huffman_coding — xu-crosslang port of tests/bench/huffman_coding.xu.
// 20000 LCG symbols -> isqrt(seed%4096) in [0,64); freqs[64]; Huffman
// tree via min-heap (freq,nid); get_codes assigns canonical codes;
// encode to 32-bit words MSB-first; decode x50 rounds accumulating
// decoded_sum=(sum*33+ch)&0x7fffffff -> total_checksum. Prints it.
// Oracle: 42194116.
//
// Shape notes: counted loops are `for(0..N)` + `! each`. B12 portquant-2:
// every recursion is now a counted-for over grid-cell state — isqrt
// Newton (iq), heap sift up/down (hg), merge (hg flag), p2fill, gcc
// tree walk (gst explicit stack). Decode matches the C nest exactly:
// outer for rounds, inner for bits — no per-bit %bc. Hot loop-carried
// scalars live in constant-index grids (dg decode cn/ds, eg encode
// cw/cb) so stores emit inline direct writes, not the store-field
// switch; st keeps only cold fields. Encode flush folded into ebit.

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
std/grid:new(dg, size: 4) { v: 0[i64] }
std/grid:new(eg, size: 4) { v: 0[i64] }
std/grid:new(iq, size: 4) { v: 0[i64] }
std/grid:new(hg, size: 8) { v: 0[i64] }
std/grid:new(gst, size: 1024) { v: 0[i64] }
std/store:new(st) {
    seed: 0[i64], ncnt: 0[i64], hp_len: 0[i64], root: 0[i64],
    bc: 0[i64], widx: 0[i64], total: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// ---- isqrt (Newton), counted-for over iq[0]=x iq[1]=y ----
pub tor isqrt { n: i64 } -> i64
isqrt = if(n <= 0)
| then -> 0
| else
    |> idv(v: n): xv
    |> idv(v: @divTrunc(xv + 1, 2)): yv
    |> std/grid:stored { iq[0].v: xv, iq[1].v: yv }
    |> for(0..32, keep: iq[1].v < iq[0].v)
        ! each _
            |> isqstep(n): _
        | done
        |> idv(v: iq[0].v): q -> q

pub tor isqstep { n: i64 } -> i64
isqstep = idv(v: iq[1].v): y
    |> idv(v: @divTrunc(y + @divTrunc(n, y), 2)): ny
    |> std/grid:stored { iq[0].v: y, iq[1].v: ny }
    |> ret0(): _ -> 0

// ---- heap: (freq,nid) min-heap, tie on nid ----
// hg: 0=cur idx 1=active 2=best child 3=merge-continue flag
pub tor bet { a: i64, b: i64 } -> i64
bet = if(hf[@as(usize, @intCast(a))].v < hf[@as(usize, @intCast(b))].v or (hf[@as(usize, @intCast(a))].v == hf[@as(usize, @intCast(b))].v and hnn[@as(usize, @intCast(a))].v < hnn[@as(usize, @intCast(b))].v))
| then -> 1
| else -> 0

pub tor hpushup { i: i64 } -> i64
hpushup = std/grid:stored { hg[0].v: i, hg[1].v: 1 }
    |> for(0..16, keep: hg[1].v == 1)
        ! each _
            |> hupstep(): _
        | done
        |> ret0(): _ -> 0

pub tor hupstep {} -> i64
hupstep = idv(v: hg[0].v): i
    |> if(i > 0)
        | then
            |> idv(v: @divTrunc(i - 1, 2)): p
            |> bet(a: i, b: p): bv
            |> if(bv == 1)
                | then
                    |> idv(v: hf[@as(usize, @intCast(p))].v): tf
                    |> std/grid:stored { hf[@as(usize, @intCast(p))].v: hf[@as(usize, @intCast(i))].v, hf[@as(usize, @intCast(i))].v: tf }
                    |> idv(v: hnn[@as(usize, @intCast(p))].v): tn
                    |> std/grid:stored { hnn[@as(usize, @intCast(p))].v: hnn[@as(usize, @intCast(i))].v, hnn[@as(usize, @intCast(i))].v: tn }
                    |> std/grid:stored { hg[0].v: p }
                    |> ret0(): _ -> 0
                | else
                    |> std/grid:stored { hg[1].v: 0 }
                    |> ret0(): _ -> 0
        | else
            |> std/grid:stored { hg[1].v: 0 }
            |> ret0(): _ -> 0

pub tor hpush { fv: i64, nv: i64 } -> i64
hpush = std/grid:stored { hf[@as(usize, @intCast(st.hp_len))].v: fv, hnn[@as(usize, @intCast(st.hp_len))].v: nv }
    |> std/store:stored { st.hp_len: st.hp_len + 1 }
    |> hpushup(i: st.hp_len - 1): q -> q

pub tor siftdown { i: i64 } -> i64
siftdown = std/grid:stored { hg[0].v: i, hg[1].v: 1 }
    |> for(0..16, keep: hg[1].v == 1)
        ! each _
            |> sdnstep(): _
        | done
        |> ret0(): _ -> 0

// one sift-down step: find best child into hg[2], then compare+swap via sdgo
pub tor sdnstep {} -> i64
sdnstep = idv(v: hg[0].v): i
    |> idv(v: 2 * i + 1): l
    |> if(l >= st.hp_len)
        | then
            |> std/grid:stored { hg[1].v: 0 }
            |> ret0(): _ -> 0
        | else
            |> sdpick(i, l): _
            |> ret0(): _ -> 0

pub tor sdpick { i: i64, l: i64 } -> i64
sdpick = idv(v: l + 1): r
    |> if(r < st.hp_len)
        | then
            |> bet(a: r, b: l): bv
            |> if(bv == 1)
                | then
                    |> std/grid:stored { hg[2].v: r }
                    |> sdgo(i): q -> q
                | else
                    |> std/grid:stored { hg[2].v: l }
                    |> sdgo(i): q -> q
        | else
            |> std/grid:stored { hg[2].v: l }
            |> sdgo(i): q -> q

pub tor sdgo { i: i64 } -> i64
sdgo = bet(a: hg[2].v, b: i): bv
    |> if(bv == 1)
        | then
            |> idv(v: hf[@as(usize, @intCast(i))].v): tf
            |> std/grid:stored { hf[@as(usize, @intCast(i))].v: hf[@as(usize, @intCast(hg[2].v))].v, hf[@as(usize, @intCast(hg[2].v))].v: tf }
            |> idv(v: hnn[@as(usize, @intCast(i))].v): tn
            |> std/grid:stored { hnn[@as(usize, @intCast(i))].v: hnn[@as(usize, @intCast(hg[2].v))].v, hnn[@as(usize, @intCast(hg[2].v))].v: tn }
            |> std/grid:stored { hg[0].v: hg[2].v }
            |> ret0(): _ -> 0
        | else
            |> std/grid:stored { hg[1].v: 0 }
            |> ret0(): _ -> 0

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

// ---- get_codes: iterative DFS over gst stack ----
// gst: [0]=sp; entry j at 1+4j (nid), 2+4j (cc), 3+4j (cl); push right
// then left so left pops first — same order as the recursive walk.
pub tor gcc { nid: i64, cc: i64, cl: i64 } -> i64
gcc = std/grid:stored { gst[0].v: 1, gst[1].v: nid, gst[2].v: cc, gst[3].v: cl }
    |> for(0..256, keep: gst[0].v > 0)
        ! each _
            |> gccpop(): _
        | done
        |> ret0(): _ -> 0

pub tor gpush { nid: i64, cc: i64, cl: i64 } -> i64
gpush = idv(v: gst[0].v): sp
    |> idv(v: 1 + 4 * sp): b
    |> std/grid:stored { gst[0].v: sp + 1, gst[@as(usize, @intCast(b))].v: nid, gst[@as(usize, @intCast(b + 1))].v: cc, gst[@as(usize, @intCast(b + 2))].v: cl }
    |> ret0(): _ -> 0

pub tor gccpop {} -> i64
gccpop = idv(v: gst[0].v - 1): sp
    |> std/grid:stored { gst[0].v: sp }
    |> idv(v: 1 + 4 * sp): b
    |> idv(v: gst[@as(usize, @intCast(b))].v): nid
    |> idv(v: gst[@as(usize, @intCast(b + 1))].v): cc
    |> idv(v: gst[@as(usize, @intCast(b + 2))].v): clv
    |> if(nl[@as(usize, @intCast(nid))].v == -1 and nr[@as(usize, @intCast(nid))].v == -1)
        | then
            |> std/grid:stored { cd[@as(usize, @intCast(nc[@as(usize, @intCast(nid))].v))].v: cc, cl[@as(usize, @intCast(nc[@as(usize, @intCast(nid))].v))].v: clv }
            |> ret0(): _ -> 0
        | else
            |> idv(v: nr[@as(usize, @intCast(nid))].v): nrv
            |> idv(v: nl[@as(usize, @intCast(nid))].v): nlv
            |> gpush(nid: nrv, cc: cc * 2 + 1, cl: clv + 1): _
            |> gpush(nid: nlv, cc: cc * 2, cl: clv + 1): _
            |> ret0(): _ -> 0

// ---- encode helpers ----
// ebit — one encoded bit: extract, append to cw, flush word at 32 bits.
// eg: 0=cw 1=cb. Flush logic folded in (was mflush call per bit).
pub tor ebit { j: i64, l: i64, c: i64 } -> i64
ebit = idv(v: l - 1 - j): bi
    |> idv(v: @rem(@divTrunc(c, p2t[@as(usize, @intCast(bi))].v), 2)): bit
    |> idv(v: eg[0].v * 2 + bit): nw
    |> std/grid:stored { eg[0].v: nw, eg[1].v: eg[1].v + 1 }
    |> if(eg[1].v == 32)
        | then
            |> std/grid:stored { bitbuf[@as(usize, @intCast(st.widx))].v: nw }
            |> std/store:stored { st.widx: st.widx + 1 }
            |> std/grid:stored { eg[0].v: 0, eg[1].v: 0 }
            |> ret0(): _ -> 0
        | else -> 0

// encsym — emit l bits of code c, MSB first (j=0 -> bit l-1).
pub tor encsym { c: i64, l: i64 } -> i64
encsym = for(0..l)
    ! each j
        |> ebit(j: @as(i64, @intCast(j)), l, c): _
    | done
    |> std/store:stored { st.bc: st.bc + l }
    |> ret0(): _ -> 0

// ---- decode helpers ----
// dg: 0=cn 1=ds. Bit loop is fully inlined into dbit — zero tor calls
// per bit beyond the for-body itself.
pub tor dbit { bi: i64 } -> i64
dbit = idv(v: @divTrunc(bi, 32)): wi
    |> idv(v: 31 - @rem(bi, 32)): bp
    |> idv(v: @rem(@divTrunc(bitbuf[@as(usize, @intCast(wi))].v, p2t[@as(usize, @intCast(bp))].v), 2)): bit
    |> if(bit == 0)
        | then
            |> std/grid:stored { dg[0].v: nl[@as(usize, @intCast(dg[0].v))].v }
            |> dbitleaf(): _
            |> ret0(): _ -> 0
        | else
            |> std/grid:stored { dg[0].v: nr[@as(usize, @intCast(dg[0].v))].v }
            |> dbitleaf(): _
            |> ret0(): _ -> 0

// dbitleaf — if leaf: ds=(ds*33+ch)&mask; cn=root.
pub tor dbitleaf {} -> i64
dbitleaf = if(nl[@as(usize, @intCast(dg[0].v))].v == -1 and nr[@as(usize, @intCast(dg[0].v))].v == -1)
| then
    |> idv(v: @rem(dg[1].v * 33 + nc[@as(usize, @intCast(dg[0].v))].v, 2147483648)): nds
    |> std/grid:stored { dg[1].v: nds, dg[0].v: st.root }
    |> ret0(): _ -> 0
| else -> 0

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

// merge — counted-for while hp_len > 1 (hg[3] carry flag).
pub tor merge {} -> i64
merge = idv(v: @intFromBool(st.hp_len > 1)): f0
    |> std/grid:stored { hg[3].v: f0 }
    |> for(0..256, keep: hg[3].v == 1)
        ! each _
            |> mstep(): _
        | done
        |> ret0(): _ -> 0

pub tor mstep {} -> i64
mstep = hpop(d: 0): n1
    |> hpop(d: 0): n2
    |> idv(v: st.ncnt): pid
    |> std/grid:stored { nf[@as(usize, @intCast(pid))].v: nf[@as(usize, @intCast(n1))].v + nf[@as(usize, @intCast(n2))].v, nc[@as(usize, @intCast(pid))].v: -1, nl[@as(usize, @intCast(pid))].v: n1, nr[@as(usize, @intCast(pid))].v: n2 }
    |> std/store:stored { st.ncnt: pid + 1 }
    |> hpush(fv: nf[@as(usize, @intCast(pid))].v, nv: pid): _
    |> idv(v: @intFromBool(st.hp_len > 1)): f
    |> std/grid:stored { hg[3].v: f }
    |> ret0(): _ -> 0

// p2fill — powers of two 0..33, counted-for.
pub tor p2fill {} -> i64
p2fill = for(0..34)
    ! each t
        |> p2step(k: @as(i64, @intCast(t))): _
    | done
    |> ret0(): _ -> 0

pub tor p2step { k: i64 } -> i64
p2step = if(k == 0)
| then
    |> std/grid:stored { p2t[0].v: 1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: p2t[@as(usize, @intCast(k - 1))].v * 2): pv
    |> std/grid:stored { p2t[@as(usize, @intCast(k))].v: pv }
    |> ret0(): _ -> 0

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
encflush2 = if(eg[1].v > 0)
| then
    |> idv(v: eg[0].v * p2t[@as(usize, @intCast(32 - eg[1].v))].v): fw
    |> std/grid:stored { bitbuf[@as(usize, @intCast(st.widx))].v: fw }
    |> ret0(): _ -> 0
| else -> 0

// ---- decode: C nest — rounds outer, bits inner ----
pub tor rstround {} -> i64
rstround = std/grid:stored { dg[0].v: st.root, dg[1].v: 0 }
    |> ret0(): _ -> 0

pub tor dround { bc: i64 } -> i64
dround = for(0..bc)
    ! each i
        |> dbit(bi: @as(i64, @intCast(i))): _
    | done
    |> ret0(): _ -> 0

pub tor accround {} -> i64
accround = idv(v: @rem(st.total + dg[1].v, 2147483648)): nt
    |> std/store:stored { st.total: nt }
    |> ret0(): _ -> 0

pub tor decall { rounds: i64, bc: i64 } -> i64
decall = for(0..rounds)
    ! each _
        |> rstround(): _
        |> dround(bc): _
        |> accround(): _
    | done
    |> ret0(): _ -> 0

pub tor phase2 {} -> i64
phase2 = merge(): _
    |> hpop(d: 0): rootnid
    |> std/store:stored { st.root: rootnid }
    |> gcc(nid: rootnid, cc: 0, cl: 0): _
    |> encall(): _
    |> encflush2(): _
    |> idv(v: st.bc): bcv
    |> decall(rounds: 50, bc: bcv): _
    |> std/io:print.ln("{{ st.total:d }}")
    |> ret0(): _ -> 0

// ---- main ----
p2fill(): _
|> std/store:stored { st.seed: 123456789, st.ncnt: 0, st.hp_len: 0, st.bc: 0, st.widx: 0, st.total: 0 }
|> std/grid:stored { eg[0].v: 0, eg[1].v: 0 }
|> genall(): _
|> leafall(): _
|> phase2(): _

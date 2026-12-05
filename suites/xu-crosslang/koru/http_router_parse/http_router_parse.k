// http_router_parse — xu-crosslang port of tests/bench/http_router_parse.xu.
// Trie HTTP router: 12 routes registered, 240 LCG-generated requests,
// 500-round match+hash driver. Prints matched count + checksum.
// Oracle: see cases.json.
//
// Shape: counted loops are for+each inside per-phase tors; data-dependent
// scans are tor self-recursion; strings enter as for("lit") char loops.
// Store stays slim (gap #35/#stored-sequential discipline): no dependent
// RHS inside one stored{} block — bind via idv first.

import std/io
import std/grid
import std/store

// ---- buffers ----
std/grid:new(reqbuf, size: 400000) { v: 0[i64] }
std/grid:new(reqoff, size: 240) { v: 0[i64] }
std/grid:new(reqlen, size: 240) { v: 0[i64] }
std/grid:new(digs, size: 24) { v: 0[i64] }
// ---- trie ----
std/grid:new(neh, size: 300) { v: 0[i64] }   // node_edge_head
std/grid:new(npar, size: 300) { v: 0[i64] }  // node_param
std/grid:new(nwild, size: 300) { v: 0[i64] } // node_wild
std/grid:new(nroutes, size: 1500) { v: 0[i64] } // node_routes[cur*5+method]
std/grid:new(eoff, size: 600) { v: 0[i64] }
std/grid:new(elen, size: 600) { v: 0[i64] }
std/grid:new(echild, size: 600) { v: 0[i64] }
std/grid:new(enext, size: 600) { v: 0[i64] }
std/grid:new(segpool, size: 4000) { v: 0[i64] }
std/grid:new(clit, size: 14) { v: 0[i64] }
std/grid:new(ridlit, size: 12) { v: 0[i64] }
// ---- request segment table (match phase) ----
std/grid:new(segst, size: 16) { v: 0[i64] }
std/grid:new(segen, size: 16) { v: 0[i64] }
// ---- pattern/descriptor tables (route registration) ----
std/grid:new(litpool, size: 2000) { v: 0[i64] }
std/grid:new(poff, size: 128) { v: 0[i64] }   // literal offset in litpool
std/grid:new(plen, size: 128) { v: 0[i64] }   // literal len
std/grid:new(psrc, size: 128) { v: 0[i64] }   // 0=lit 1=param 2=wild
// route descriptor: flattened triples (kind, litidx) per route + counts
std/grid:new(rdesc, size: 128) { v: 0[i64] }  // per-route base into rsegs
std/grid:new(rsegs, size: 128) { v: 0[i64] }  // flattened (kind<<8)|litidx
std/grid:new(rcnt, size: 16) { v: 0[i64] }    // segments per route
std/grid:new(rmeth, size: 16) { v: 0[i64] }
std/grid:new(rrid, size: 16) { v: 0[i64] }
std/grid:new(nroutesN, size: 1) { v: 0[i64] } // route count
std/store:new(st) {
    blen: 0[i64], ncnt: 0[i64], ecnt: 0[i64], litlen: 0[i64],
    dpos: 0[i64], rng: 0[i64], matched: 0[i64], ck: 0[i64],
    mc: 0[i64], ph: 0[i64], qh: 0[i64], cl: 0[i64], rh: 0[i64],
    hdr: 0[i64], tmp: 0[i64], tmp2: 0[i64], tmp3: 0[i64], cur: 0[i64],
    nseg: 0[i64], dead: 0[i64], rid: 0[i64], pe: 0[i64], found: 0[i64],
    noff: 0[i64], eidx: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// ---- buffer append ----
pub tor pushb { b: i64 } -> i64
pushb = std/grid:stored { reqbuf[@as(usize, @intCast(st.blen))].v: b }
    |> std/store:stored { st.blen: st.blen + 1 }
    |> ret0(): _ -> 0

// pushlit — append litpool[off..off+len) bytes
pub tor pushlit { off: i64, ln: i64 } -> i64
pushlit = if(ln > 0)
| then
    |> pushb(b: litpool[@as(usize, @intCast(off))].v): _
    |> pushlit(off: off + 1, ln: ln - 1): q -> q
| else -> 0

// pushint — decimal append (Xu push_int semantics)
pub tor pushdyn { pi: i64 } -> i64
pushdyn = idv(v: poff[@as(usize, @intCast(pi))].v): so
    |> idv(v: plen[@as(usize, @intCast(pi))].v): sl
    |> pushlit(off: so, ln: sl): _
    |> ret0(): _ -> 0

pub tor pushint { v0: i64 } -> i64
pushint = if(v0 < 0)
| then
    |> pushb(b: 45): _
    |> pushintpos(v: 0 - v0): q -> q
| else
    |> pushintpos(v: v0): q -> q

pub tor pushintpos { v: i64 } -> i64
pushintpos = if(v == 0)
| then
    |> pushb(b: 48): _
    |> ret0(): _ -> 0
| else
    // fill digs then emit reversed — via two helper tors
    |> digfill(x: v, dc: 0): _
    |> digemit(i: st.tmp - 1): q -> q

pub tor digfill { x: i64, dc: i64 } -> i64
digfill = if(x > 0)
| then
    |> std/grid:stored { digs[@as(usize, @intCast(dc))].v: 48 + @rem(x, 10) }
    |> std/store:stored { st.tmp: dc + 1 }
    |> digfill(x: @divTrunc(x, 10), dc: dc + 1): q -> q
| else -> 0

pub tor digemit { i: i64 } -> i64
digemit = if(i >= 0)
| then
    |> pushb(b: digs[@as(usize, @intCast(i))].v): _
    |> digemit(i: i - 1): q -> q
| else -> 0

// ---- byte helpers ----
pub tor hexval { b: i64 } -> i64
hexval = if(b >= 48 and b <= 57)
| then -> b - 48
| else
    |> if(b >= 65 and b <= 70)
        | then -> b - 55
        | else
            |> if(b >= 97 and b <= 102)
                | then -> b - 87
                | else -> 0 - 1

// pctdec — decode_pct_hash over buf[s..e): h=(h*131+ch)%1e9+7, +=3 for %XX, +32 for +
pub tor pctdec { s: i64, e: i64 } -> i64
pctdec = if(s >= e)
| then -> st.tmp2
| else
    |> idv(v: reqbuf[@as(usize, @intCast(s))].v): b
    |> pctstep(b, i: s, e): q -> q

pub tor pctstep { b: i64, i: i64, e: i64 } -> i64
pctstep = if(b == 43)
| then
    |> idv(v: @rem(st.tmp2 * 131 + 32, 1000000007)): nh
    |> std/store:stored { st.tmp2: nh }
    |> pctdec(s: i + 1, e): q -> q
| else
    |> if(b == 37 and i + 2 < e)
        | then
            |> hexval(b: reqbuf[@as(usize, @intCast(i + 1))].v): hi
            |> hexval(b: reqbuf[@as(usize, @intCast(i + 2))].v): lo
            |> if(hi >= 0 and lo >= 0)
                | then
                    |> idv(v: @rem(st.tmp2 * 131 + hi * 16 + lo, 1000000007)): nh
                    |> std/store:stored { st.tmp2: nh }
                    |> pctdec(s: i + 3, e): q -> q
                | else
                    |> idv(v: @rem(st.tmp2 * 131 + b, 1000000007)): nh
                    |> std/store:stored { st.tmp2: nh }
                    |> pctdec(s: i + 1, e): q -> q
        | else
            |> idv(v: @rem(st.tmp2 * 131 + b, 1000000007)): nh
            |> std/store:stored { st.tmp2: nh }
            |> pctdec(s: i + 1, e): q -> q

// ---- trie construction ----
// newnode — append node, return index (via st.tmp)
pub tor newnode {} -> i64
newnode = idv(v: st.ncnt): ni
    |> std/grid:stored { neh[@as(usize, @intCast(ni))].v: -1, npar[@as(usize, @intCast(ni))].v: -1, nwild[@as(usize, @intCast(ni))].v: -1 }
    |> nroutesfill(n: ni): _
    |> std/store:stored { st.ncnt: ni + 1 }
    |> ret0(): _ -> ni

pub tor nroutesfill { n: i64 } -> i64
nroutesfill = if(n * 5 + 4 < 1500)
| then
    |> std/grid:stored { nroutes[@as(usize, @intCast(n * 5))].v: 0, nroutes[@as(usize, @intCast(n * 5 + 1))].v: 0, nroutes[@as(usize, @intCast(n * 5 + 2))].v: 0, nroutes[@as(usize, @intCast(n * 5 + 3))].v: 0, nroutes[@as(usize, @intCast(n * 5 + 4))].v: 0 }
    |> ret0(): _ -> 0
| else -> 0

// eqlit — seg_pool[off..off+ln) == litpool[loff..loff+ln)? produce 1/0
pub tor eqlit { off: i64, ln: i64, loff: i64 } -> i64
eqlit = if(ln <= 0)
| then -> 1
| else
    |> if(segpool[@as(usize, @intCast(off))].v == litpool[@as(usize, @intCast(loff))].v)
        | then
            |> eqlit(off: off + 1, ln: ln - 1, loff: loff + 1): q -> q
        | else -> 0

// findedge — walk edge list of node cur for literal match; st.found = edge idx or -1
pub tor findedge { cur: i64, e: i64, loff: i64, llen: i64 } -> i64
findedge = if(e < 0)
| then
    |> std/store:stored { st.found: -1 }
    |> ret0(): _ -> 0
| else
    |> eqlit(off: eoff[@as(usize, @intCast(e))].v, ln: elen[@as(usize, @intCast(e))].v, loff): ev
    |> if(ev == 1 and elen[@as(usize, @intCast(e))].v == llen)
        | then
            |> std/store:stored { st.found: e }
            |> ret0(): _ -> 0
        | else
            |> findedge(cur, e: enext[@as(usize, @intCast(e))].v, loff, llen): q -> q

// newedge — append edge (lit segment), st.eidx = new edge index
pub tor newedge { off: i64, ln: i64, child: i64, head: i64 } -> i64
newedge = idv(v: st.ecnt): ei
    |> std/grid:stored { eoff[@as(usize, @intCast(ei))].v: off, elen[@as(usize, @intCast(ei))].v: ln, echild[@as(usize, @intCast(ei))].v: child, enext[@as(usize, @intCast(ei))].v: head }
    |> std/store:stored { st.ecnt: ei + 1, st.eidx: ei }
    |> ret0(): _ -> ei

// inslit — insert/find literal segment for node cur; produces child node idx via st.tmp2? use st.found/child
// returns via st.tmp: child node id
pub tor inslit { cur: i64, loff: i64, llen: i64 } -> i64
inslit = findedge(cur, e: neh[@as(usize, @intCast(cur))].v, loff, llen): _
    |> if(st.found >= 0)
        | then
            |> std/store:stored { st.tmp: echild[@as(usize, @intCast(st.found))].v }
            |> ret0(): _ -> 0
        | else
            // copy literal bytes seg_pool, create node+edge, link at head
            |> idv(v: st.tmp3): litoff
            |> litcopy(dst: litoff, src: loff, ln: llen): _
            |> std/store:stored { st.tmp3: litoff + llen }
            |> newnode(): nn
            |> newedge(off: litoff, ln: llen, child: nn, head: neh[@as(usize, @intCast(cur))].v): _
            |> std/grid:stored { neh[@as(usize, @intCast(cur))].v: st.eidx }
            |> std/store:stored { st.tmp: nn }
            |> ret0(): _ -> 0

// litcopy — segpool[dpos..] = litpool[src..src+ln); st.tmp3=dpos before, advances dpos
pub tor litcopy { dst: i64, src: i64, ln: i64 } -> i64
litcopy = if(ln <= 0)
| then -> 0
| else
    |> std/grid:stored { segpool[@as(usize, @intCast(dst))].v: litpool[@as(usize, @intCast(src))].v }
    |> litcopy(dst: dst + 1, src: src + 1, ln: ln - 1): q -> q

// ensureparam / ensurewild — child via npar/nwild slot
pub tor insparam { cur: i64 } -> i64
insparam = if(npar[@as(usize, @intCast(cur))].v < 0)
| then
    |> newnode(): nn
    |> std/grid:stored { npar[@as(usize, @intCast(cur))].v: nn }
    |> std/store:stored { st.tmp: nn }
    |> ret0(): _ -> 0
| else
    |> std/store:stored { st.tmp: npar[@as(usize, @intCast(cur))].v }
    |> ret0(): _ -> 0

pub tor inswild { cur: i64 } -> i64
inswild = if(nwild[@as(usize, @intCast(cur))].v < 0)
| then
    |> newnode(): nn
    |> std/grid:stored { nwild[@as(usize, @intCast(cur))].v: nn }
    |> std/store:stored { st.tmp: nn }
    |> ret0(): _ -> 0
| else
    |> std/store:stored { st.tmp: nwild[@as(usize, @intCast(cur))].v }
    |> ret0(): _ -> 0

// addr — register route: walk rsegs[rbase..rbase+rcnt) inserting segments,
// set nroutes[cur*5+method]=rid. rbase = descriptor base, rcnt segs.
pub tor addr { r: i64 } -> i64
addr = idv(v: rsegs[@as(usize, @intCast(rdesc[@as(usize, @intCast(r))].v))].v): _
    |> addrwalk(cur: 0, pos: rdesc[@as(usize, @intCast(r))].v, left: rcnt[@as(usize, @intCast(r))].v, r): q -> q

pub tor addrwalk { cur: i64, pos: i64, left: i64, r: i64 } -> i64
addrwalk = if(left <= 0)
| then
    // set route id
    |> std/grid:stored { nroutes[@as(usize, @intCast(cur * 5 + rmeth[@as(usize, @intCast(r))].v))].v: rrid[@as(usize, @intCast(r))].v }
    |> ret0(): _ -> 0
| else
    |> idv(v: rsegs[@as(usize, @intCast(pos))].v): sd
    |> idv(v: @divTrunc(sd, 256)): kind
    |> idv(v: @rem(sd, 256)): litidx
    |> if(kind == 0)
        | then
            |> inslit(cur, loff: poff[@as(usize, @intCast(litidx))].v, llen: plen[@as(usize, @intCast(litidx))].v): _
            |> addrwalk(cur: st.tmp, pos: pos + 1, left: left - 1, r): q -> q
        | else
            |> if(kind == 1)
                | then
                    |> insparam(cur): _
                    |> addrwalk(cur: st.tmp, pos: pos + 1, left: left - 1, r): q -> q
                | else
                    |> inswild(cur): _
                    |> addrwalk(cur: st.tmp, pos: pos + 1, left: left - 1, r): q -> q

// ================= match phase =================
// eqbuf — reqbuf[s..s+ln) == segpool[off..off+plen)? produce 1/0
pub tor eqbuf { s: i64, ln: i64, off: i64, plen: i64 } -> i64
eqbuf = if(ln != plen)
| then -> 0
| else
    |> if(ln <= 0)
        | then -> 1
        | else
            |> if(reqbuf[@as(usize, @intCast(s))].v == segpool[@as(usize, @intCast(off))].v)
                | then
                    |> eqbuf(s: s + 1, ln: ln - 1, off: off + 1, plen: plen - 1): q -> q
                | else -> 0

// edgewalk — scan node cur's edge list for seg match; st.pe = child or -1, st.ph accumulates param hash
// seg bytes at reqbuf[ss..ss+sln); on param node: hash seg bytes into st.ph
pub tor edgewalk { cur: i64, e: i64, ss: i64, sln: i64 } -> i64
edgewalk = if(e < 0)
| then
    |> std/store:stored { st.pe: -1 }
    |> ret0(): _ -> 0
| else
    |> eqbuf(s: ss, ln: sln, off: eoff[@as(usize, @intCast(e))].v, plen: elen[@as(usize, @intCast(e))].v): ev
    |> if(ev == 1)
        | then
            |> std/store:stored { st.pe: echild[@as(usize, @intCast(e))].v }
            |> ret0(): _ -> 0
        | else
            |> edgewalk(cur, e: enext[@as(usize, @intCast(e))].v, ss, sln): q -> q

// segstep — process one path segment (index sj) during trie walk
pub tor segstep { sj: i64, nseg: i64 } -> i64
segstep = if(sj >= nseg)
| then -> 0
| else
    |> idv(v: segst[@as(usize, @intCast(sj))].v): ss
    |> idv(v: segst[@as(usize, @intCast(sj))].v + (segen[@as(usize, @intCast(sj))].v - segst[@as(usize, @intCast(sj))].v)): se
    |> edgewalk(st.cur, e: neh[@as(usize, @intCast(st.cur))].v, ss, sln: segen[@as(usize, @intCast(sj))].v - ss): _
    |> if(st.pe >= 0)
        | then
            |> std/store:stored { st.cur: st.pe }
            |> segstep(sj: sj + 1, nseg): q -> q
        | else
            // try param node: hash seg bytes, descend
            |> if(npar[@as(usize, @intCast(st.cur))].v >= 0)
                | then
                    |> seghash(ss, ce: se): _
                    |> std/store:stored { st.cur: npar[@as(usize, @intCast(st.cur))].v }
                    |> segstep(sj: sj + 1, nseg): q -> q
                | else
                    // try wild node: hash ALL remaining segs, descend, done
                    |> if(nwild[@as(usize, @intCast(st.cur))].v >= 0)
                        | then
                            |> wildrest(sj, nseg): _
                            |> std/store:stored { st.cur: nwild[@as(usize, @intCast(st.cur))].v, st.nseg: nseg }
                            |> ret0(): _ -> 0
                        | else
                            |> std/store:stored { st.dead: 1 }
                            |> ret0(): _ -> 0

// seghash — ph = (ph*131 + byte) % mod over reqbuf[ss..ce)
pub tor seghash { ss: i64, ce: i64 } -> i64
seghash = if(ss >= ce)
| then -> 0
| else
    |> idv(v: @rem(st.ph * 131 + reqbuf[@as(usize, @intCast(ss))].v, 1000000007)): nh
    |> std/store:stored { st.ph: nh }
    |> seghash(ss: ss + 1, ce): q -> q

// wildrest — hash all remaining segments' bytes into ph
pub tor wildrest { sj: i64, nseg: i64 } -> i64
wildrest = if(sj >= nseg)
| then -> 0
| else
    |> seghash(ss: segst[@as(usize, @intCast(sj))].v, ce: segst[@as(usize, @intCast(sj))].v + (segen[@as(usize, @intCast(sj))].v - segst[@as(usize, @intCast(sj))].v)): _
    |> wildrest(sj: sj + 1, nseg): q -> q

// segscan — split path [ps..pe) into segments; st.nseg = count, st.tmp = running idx
pub tor segscan { sp: i64, pe: i64 } -> i64
segscan = idv(v: 0): _
    |> segscan2(sp, pe, ns: 0): q -> q

pub tor segscan2 { sp: i64, pe: i64, ns: i64 } -> i64
segscan2 = if(sp >= pe)
| then
    |> std/store:stored { st.nseg: ns }
    |> ret0(): _ -> 0
| else
    // skip '/' separators — produce new sp
    |> skipsep(sp, pe): sp2
    // if sp2 >= pe done else record segment
    |> if(sp2 >= pe)
        | then
            |> std/store:stored { st.nseg: ns }
            |> ret0(): _ -> 0
        | else
            |> segbody(sp: sp2, pe, ns): q -> q

pub tor skipsep { sp: i64, pe: i64 } -> i64
skipsep = if(sp < pe and reqbuf[@as(usize, @intCast(sp))].v == 47)
| then
    |> skipsep(sp: sp + 1, pe): q -> q
| else -> sp

pub tor segbody { sp: i64, pe: i64, ns: i64 } -> i64
segbody = idv(v: sp): se0
    |> findse(sp: se0, pe): se1
    |> std/grid:stored { segst[@as(usize, @intCast(ns))].v: sp, segen[@as(usize, @intCast(ns))].v: se1 }
    |> segscan2(sp: se1, pe, ns: ns + 1): q -> q

pub tor findse { sp: i64, pe: i64 } -> i64
findse = if(sp < pe and reqbuf[@as(usize, @intCast(sp))].v != 47)
| then
    |> findse(sp: sp + 1, pe): q -> q
| else -> sp

// match_content_length — buf[s..e) == "content-length" ci, len 14 -> 1/0
pub tor matchcl { s: i64, e: i64 } -> i64
matchcl = if(e - s != 14)
| then -> 0
| else
    |> matchcli(s, e, i: 0): q -> q

pub tor matchcli { s: i64, e: i64, i: i64 } -> i64
matchcli = if(i >= 14)
| then -> 1
| else
    |> idv(v: reqbuf[@as(usize, @intCast(s + i))].v): c
    |> if(c >= 65 and c <= 90)
        | then
            |> matchclj(s, e, i, lc: c + 32): q -> q
        | else
            |> matchclj(s, e, i, lc: c): q -> q

pub tor matchclj { s: i64, e: i64, i: i64, lc: i64 } -> i64
matchclj = if(lc == clit[@as(usize, @intCast(i))].v)
| then
    |> matchcli(s, e, i: i + 1): q -> q
| else -> 0

// match_request_id — "x-request-id" ci, len 12 -> 1/0
pub tor matchrid { s: i64, e: i64 } -> i64
matchrid = if(e - s != 12)
| then -> 0
| else
    |> matchridi(s, e, i: 0): q -> q

pub tor matchridi { s: i64, e: i64, i: i64 } -> i64
matchridi = if(i >= 12)
| then -> 1
| else
    |> idv(v: reqbuf[@as(usize, @intCast(s + i))].v): c
    |> if(c >= 65 and c <= 90)
        | then
            |> matchridj(s, e, i, lc: c + 32): q -> q
        | else
            |> matchridj(s, e, i, lc: c): q -> q

pub tor matchridj { s: i64, e: i64, i: i64, lc: i64 } -> i64
matchridj = if(lc == ridlit[@as(usize, @intCast(i))].v)
| then
    |> matchridi(s, e, i: i + 1): q -> q
| else -> 0

// intval — parse decimal buf[s..e) -> v
pub tor intval { s: i64, e: i64 } -> i64
intval = idv(v: 0): _
    |> intval2(s, e, acc: 0): q -> q

pub tor intval2 { s: i64, e: i64, acc: i64 } -> i64
intval2 = if(s >= e)
| then -> acc
| else
    |> idv(v: acc * 10 + reqbuf[@as(usize, @intCast(s))].v - 48): na
    |> intval2(s: s + 1, e, acc: na): q -> q

// hdrscan — loop header lines [pos..rend); blank line (lend==pos) stops.
// st.hdr counts lines, st.cl/st.rh accumulate classified values.
// findlend — first CRLF idx at/after l, or rend
pub tor findlend { l: i64, rend: i64 } -> i64
findlend = if(l + 1 < rend and !(reqbuf[@as(usize, @intCast(l))].v == 13 and reqbuf[@as(usize, @intCast(l + 1))].v == 10))
| then
    |> findlend(l: l + 1, rend): q -> q
| else -> l

// findcol — first ':' (58) in [c..lend)
pub tor findcol { c: i64, lend: i64 } -> i64
findcol = if(c < lend and reqbuf[@as(usize, @intCast(c))].v != 58)
| then
    |> findcol(c: c + 1, lend): q -> q
| else -> c

// skipvsp — skip SP/TAB forward from vs
pub tor skipvsp { vs: i64, lend: i64 } -> i64
skipvsp = if(vs < lend and (reqbuf[@as(usize, @intCast(vs))].v == 32 or reqbuf[@as(usize, @intCast(vs))].v == 9))
| then
    |> skipvsp(vs: vs + 1, lend): q -> q
| else -> vs

// trimve — trim trailing SP/TAB from lend
pub tor trimve { vs: i64, lend: i64 } -> i64
trimve = if(lend > vs and (reqbuf[@as(usize, @intCast(lend - 1))].v == 32 or reqbuf[@as(usize, @intCast(lend - 1))].v == 9))
| then
    |> trimve(vs, lend: lend - 1): q -> q
| else -> lend

// hdrbody — classify one header line [pos..lend): find colon, trim value,
// match content-length / x-request-id, fold hashes
pub tor hdrbody { pos: i64, lend: i64, rend: i64 } -> i64
hdrbody = idv(v: pos): col0
    |> findcol(c: col0, lend): col
    |> idv(v: col + 1): vs0
    |> skipvsp(vs: vs0, lend): vs
    |> trimve(vs, lend): ve
    |> matchcl(s: pos, e: col): mc1
    |> if(mc1 == 1)
        | then
            |> intval(s: vs, e: ve): v
            |> std/store:stored { st.cl: v }
            |> ret0(): _ -> 0
        | else
            |> matchrid(s: pos, e: col): mr1
            |> if(mr1 == 1)
                | then
                    |> ridhash(s: vs, e: ve): _
                    |> ret0(): _ -> 0
                | else
                    |> ret0(): _ -> 0

pub tor hdrscan { pos: i64, rend: i64 } -> i64
hdrscan = if(pos >= rend)
| then -> 0
| else
    |> findlend(l: pos, rend): lend
    |> if(lend == pos)
        | then -> 0
        | else
            // hdr_cnt++ for every line
            |> std/store:stored { st.hdr: st.hdr + 1 }
            |> hdrbody(pos, lend, rend): _
            |> hdrscan(pos: lend + 2, rend): q -> q

// ridhash — rh = (rh*31 + byte) % mod over buf[vs..ve)
pub tor ridhash { s: i64, e: i64 } -> i64
ridhash = if(s >= e)
| then -> 0
| else
    |> idv(v: @rem(st.rh * 31 + reqbuf[@as(usize, @intCast(s))].v, 1000000007)): nh
    |> std/store:stored { st.rh: nh }
    |> ridhash(s: s + 1, e): q -> q
// ================= query + method + orchestrator =================
// qhash — query string buf[qpos+1..sp2): pairs key[=val] split on '&'(38),'='(61)
// q_hash = (qh*257 + kh*17 + vh) % mod per pair; pctdec for key/val
pub tor qhash { qp: i64, sp2: i64 } -> i64
qhash = if(qp >= sp2)
| then -> 0
| else
    // find qe = next '&' or sp2
    |> findamp(p: qp, sp2): qe
    // find '=' in [qp..qe)
    |> findeql(p: qp, qe): eq
    |> if(eq >= 0)
        | then
            // kh=pctdec(qp, eq), vh=pctdec(s: eq+1, qe)
            |> pctdecinit(): _
            |> pctdec(s: qp, e: eq): kh
            |> std/store:stored { st.tmp2: 0 }
            |> pctdec(s: eq + 1, e: qe): vh
            |> idv(v: @rem(st.qh * 257 + kh * 17 + vh, 1000000007)): nq
            |> std/store:stored { st.qh: nq }
            |> qhash(qp: qe + 1, sp2): q -> q
        | else
            |> pctdecinit(): _
            |> pctdec(s: qp, e: qe): kv
            |> idv(v: @rem(st.qh * 257 + kv, 1000000007)): nq
            |> std/store:stored { st.qh: nq }
            |> qhash(qp: qe + 1, sp2): q -> q

pub tor pctdecinit {} -> i64
pctdecinit = std/store:stored { st.tmp2: 0 }
    |> ret0(): _ -> 0

pub tor findamp { p: i64, sp2: i64 } -> i64
findamp = if(p < sp2 and reqbuf[@as(usize, @intCast(p))].v != 38)
| then
    |> findamp(p: p + 1, sp2): q -> q
| else -> p

pub tor findeql { p: i64, qe: i64 } -> i64
findeql = if(p < qe and reqbuf[@as(usize, @intCast(p))].v != 61)
| then
    |> findeql(p: p + 1, qe): q -> q
| else
    |> if(p < qe)
        | then -> p
        | else -> 0 - 1

// methodparse — method = buf[rstart..sp1): mlen + first char -> mc (1=GET,2=POST,3=PUT,4=DELETE)
pub tor methodparse { rs: i64, sp1: i64 } -> i64
methodparse = idv(v: sp1 - rs): ml
    |> idv(v: reqbuf[@as(usize, @intCast(rs))].v): fc
    |> if(ml == 3 and fc == 71)
        | then -> 1
        | else
            |> if(ml == 4 and fc == 80)
                | then -> 2
                | else
                    |> if(ml == 3 and fc == 80)
                        | then -> 3
                        | else
                            |> if(ml == 6 and fc == 68)
                                | then -> 4
                                | else -> 0

// findsp — first space (32) at/after p -> produce idx
pub tor findsp { p: i64, rend: i64 } -> i64
findsp = if(p < rend and reqbuf[@as(usize, @intCast(p))].v != 32)
| then
    |> findsp(p: p + 1, rend): q -> q
| else -> p

// findcrlf — first CRLF at/after p -> produce idx of CR
pub tor findcrlf { p: i64, rend: i64 } -> i64
findcrlf = if(p + 1 < rend and !(reqbuf[@as(usize, @intCast(p))].v == 13 and reqbuf[@as(usize, @intCast(p + 1))].v == 10))
| then
    |> findcrlf(p: p + 1, rend): q -> q
| else -> p

// findq — first '?' (63) in [p..lim) -> idx or -1
pub tor findq { p: i64, lim: i64 } -> i64
findq = if(p >= lim)
| then -> 0 - 1
| else
    |> if(reqbuf[@as(usize, @intCast(p))].v == 63)
        | then -> p
        | else
            |> findq(p: p + 1, lim): q -> q

// mreq — process request ri fully: parse + match + hash + accumulate.
// Reads reqoff[ri], reqlen[ri]; writes st.matched/st.ck.
pub tor mreq { ri: i64 } -> i64
mreq = idv(v: reqoff[@as(usize, @intCast(ri))].v): rs
    |> idv(v: reqoff[@as(usize, @intCast(ri))].v + reqlen[@as(usize, @intCast(ri))].v): rend
    // method
    |> findsp(p: rs, rend): sp1
    |> methodparse(rs, sp1): mc
    |> std/store:stored { st.mc: mc }
    // path [t_start..sp2)
    |> idv(v: sp1 + 1): ts
    |> findsp(p: ts, rend): sp2
    // headers start after first CRLF following sp2
    |> findcrlf(p: sp2 + 1, rend): crlf0
    |> idv(v: crlf0 + 2): hstart
    // query pos
    |> findq(p: ts, lim: sp2): qpos
    // path_end = qpos>=0 ? qpos : sp2
    |> if(qpos >= 0)
        | then
            |> std/store:stored { st.tmp3: qpos }
            |> segscan(sp: ts, pe: qpos): _
            |> mreq2(ri, rs, rend, sp2, hstart, qpos): q -> q
        | else
            |> std/store:stored { st.tmp3: sp2 }
            |> segscan(sp: ts, pe: sp2): _
            |> mreq2(ri, rs, rend, sp2, hstart, qpos): q -> q

// ridset — dead==0 -> store rid; rid>0 -> matched++ (if-led, produces 0)
pub tor ridset {} -> i64
ridset = if(st.dead == 0)
| then
    |> idv(v: nroutes[@as(usize, @intCast(st.cur * 5 + st.mc - 1))].v): rr
    |> std/store:stored { st.rid: rr }
    |> if(rr > 0)
        | then
            |> std/store:stored { st.matched: st.matched + 1 }
            |> ret0(): _ -> 0
        | else
            |> std/store:stored { st.ph: 0 }
            |> ret0(): _ -> 0
| else -> 0

// qdo — run qhash when query present (if-led)
pub tor qdo { qpos: i64, sp2: i64 } -> i64
qdo = if(qpos >= 0 and qpos + 1 < sp2)
| then
    |> qhash(qp: qpos + 1, sp2): _
    |> ret0(): _ -> 0
| else -> 0

pub tor mreq2 { ri: i64, rs: i64, rend: i64, sp2: i64, hstart: i64, qpos: i64 } -> i64
mreq2 = std/store:stored { st.cur: 0, st.ph: 0, st.dead: 0, st.rid: 0 }
    // trie walk segments
    |> segstep(sj: 0, st.nseg): _
    // route id
    |> ridset(): _
    // headers
    |> std/store:stored { st.cl: 0, st.rh: 0, st.hdr: 0 }
    |> hdrscan(pos: hstart, rend): _
    // query hash
    |> std/store:stored { st.qh: 0 }
    |> qdo(qpos, sp2): _
    // row + ck
    |> idv(v: @rem(st.rid * 1000003 + st.mc * 97 + st.ph * @min(1, st.rid) * 7 + st.qh * 13 + st.cl * 3 + st.hdr * 19 + st.rh, 1000000007)): row
    |> idv(v: @rem(st.ck * 31 + row, 1000000007)): nck
    |> std/store:stored { st.ck: nck }
    |> ret0(): _ -> 0

// matchall — 500 rounds x 240 requests flattened: for(0..120000), ri=t%240
pub tor matchall {} -> i64
matchall = for(0..120000)
    ! each t
        |> idv(v: @rem(@as(i64, @intCast(t)), 240)): ri
        |> mreq(ri): _
    | done
    |> ret0(): _ -> 0

// ================= generated: literals, routes, requests =================
pub tor reqf0 {} -> i64
reqf0 = for("GET /health")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf1 {} -> i64
reqf1 = for("GET /metrics")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf2 {} -> i64
reqf2 = for("GET /api/v1/users/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf3 {} -> i64
reqf3 = for("POST /api/v1/users")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf4 {} -> i64
reqf4 = for("/posts/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf5 {} -> i64
reqf5 = for("DELETE /api/v1/users/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf6 {} -> i64
reqf6 = for("GET /api/v1/orders/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf7 {} -> i64
reqf7 = for("/items")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf8 {} -> i64
reqf8 = for("PUT /api/v1/orders/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf9 {} -> i64
reqf9 = for("/status")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf10 {} -> i64
reqf10 = for("GET /api/v1/orgs/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf11 {} -> i64
reqf11 = for("/repos/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf12 {} -> i64
reqf12 = for("/issues/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf13 {} -> i64
reqf13 = for("POST /api/v1/orgs/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf14 {} -> i64
reqf14 = for("/issues")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf15 {} -> i64
reqf15 = for("GET /api/v2/search")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf16 {} -> i64
reqf16 = for("GET /static/js/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf17 {} -> i64
reqf17 = for("/bundle_")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf18 {} -> i64
reqf18 = for(".js")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf19 {} -> i64
reqf19 = for("GET /api/v1/unknown/")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf20 {} -> i64
reqf20 = for("/nope")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf21 {} -> i64
reqf21 = for("POST /health")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf22 {} -> i64
reqf22 = for(" HTTP/1.1\r\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf23 {} -> i64
reqf23 = for("Host: api.xulang.org\r\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf24 {} -> i64
reqf24 = for("HOST: api.xulang.org\r\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf25 {} -> i64
reqf25 = for("User-Agent: xu-bench/1.0\r\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf26 {} -> i64
reqf26 = for("Content-Length: ")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf27 {} -> i64
reqf27 = for("content-length: ")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf28 {} -> i64
reqf28 = for("\r\nX-Request-Id: req-")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor reqf29 {} -> i64
reqf29 = for("\r\n\r\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf0 {} -> i64
litf0 = for("health")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf1 {} -> i64
litf1 = for("metrics")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf2 {} -> i64
litf2 = for("api")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf3 {} -> i64
litf3 = for("v1")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf4 {} -> i64
litf4 = for("users")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf5 {} -> i64
litf5 = for("posts")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf6 {} -> i64
litf6 = for("orders")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf7 {} -> i64
litf7 = for("items")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf8 {} -> i64
litf8 = for("status")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf9 {} -> i64
litf9 = for("orgs")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf10 {} -> i64
litf10 = for("repos")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf11 {} -> i64
litf11 = for("issues")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf12 {} -> i64
litf12 = for("v2")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf13 {} -> i64
litf13 = for("search")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf14 {} -> i64
litf14 = for("static")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf15 {} -> i64
litf15 = for("alice")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf16 {} -> i64
litf16 = for("bob42")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf17 {} -> i64
litf17 = for("charlie")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf18 {} -> i64
litf18 = for("dana_9")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf19 {} -> i64
litf19 = for("eve")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf20 {} -> i64
litf20 = for("frank01")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf21 {} -> i64
litf21 = for("grace")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf22 {} -> i64
litf22 = for("heidi")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf23 {} -> i64
litf23 = for("xulang")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf24 {} -> i64
litf24 = for("acme")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf25 {} -> i64
litf25 = for("nebula")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf26 {} -> i64
litf26 = for("kernel")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf27 {} -> i64
litf27 = for("xu")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf28 {} -> i64
litf28 = for("bench")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf29 {} -> i64
litf29 = for("runtime")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf30 {} -> i64
litf30 = for("stdlib")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf31 {} -> i64
litf31 = for("docs")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf32 {} -> i64
litf32 = for("page=2&limit=50&q=hello+world%21")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf33 {} -> i64
litf33 = for("sort=desc&filter=open%2Factive&tag=v1%2E0")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf34 {} -> i64
litf34 = for("q=%41%42%43+test%20case&offset=100")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf36 {} -> i64
litf36 = for("lang=zh%2DCN&mode=fast&debug=1")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor litf37 {} -> i64
litf37 = for("path=%2Fusr%2Fbin&retry=3")
    ! each ch
        |> pushb2(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit0 {} -> i64
lit0 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[0].v: lo, plen[0].v: 6 }
    |> litf0(): _
    |> ret0(): _ -> 0

pub tor lit1 {} -> i64
lit1 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[1].v: lo, plen[1].v: 7 }
    |> litf1(): _
    |> ret0(): _ -> 0

pub tor lit2 {} -> i64
lit2 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[2].v: lo, plen[2].v: 3 }
    |> litf2(): _
    |> ret0(): _ -> 0

pub tor lit3 {} -> i64
lit3 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[3].v: lo, plen[3].v: 2 }
    |> litf3(): _
    |> ret0(): _ -> 0

pub tor lit4 {} -> i64
lit4 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[4].v: lo, plen[4].v: 5 }
    |> litf4(): _
    |> ret0(): _ -> 0

pub tor lit5 {} -> i64
lit5 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[5].v: lo, plen[5].v: 5 }
    |> litf5(): _
    |> ret0(): _ -> 0

pub tor lit6 {} -> i64
lit6 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[6].v: lo, plen[6].v: 6 }
    |> litf6(): _
    |> ret0(): _ -> 0

pub tor lit7 {} -> i64
lit7 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[7].v: lo, plen[7].v: 5 }
    |> litf7(): _
    |> ret0(): _ -> 0

pub tor lit8 {} -> i64
lit8 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[8].v: lo, plen[8].v: 6 }
    |> litf8(): _
    |> ret0(): _ -> 0

pub tor lit9 {} -> i64
lit9 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[9].v: lo, plen[9].v: 4 }
    |> litf9(): _
    |> ret0(): _ -> 0

pub tor lit10 {} -> i64
lit10 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[10].v: lo, plen[10].v: 5 }
    |> litf10(): _
    |> ret0(): _ -> 0

pub tor lit11 {} -> i64
lit11 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[11].v: lo, plen[11].v: 6 }
    |> litf11(): _
    |> ret0(): _ -> 0

pub tor lit12 {} -> i64
lit12 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[12].v: lo, plen[12].v: 2 }
    |> litf12(): _
    |> ret0(): _ -> 0

pub tor lit13 {} -> i64
lit13 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[13].v: lo, plen[13].v: 6 }
    |> litf13(): _
    |> ret0(): _ -> 0

pub tor lit14 {} -> i64
lit14 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[14].v: lo, plen[14].v: 6 }
    |> litf14(): _
    |> ret0(): _ -> 0

pub tor dstr15 {} -> i64
dstr15 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[15].v: lo, plen[15].v: 5 }
    |> litf15(): _
    |> ret0(): _ -> 0

pub tor dstr16 {} -> i64
dstr16 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[16].v: lo, plen[16].v: 5 }
    |> litf16(): _
    |> ret0(): _ -> 0

pub tor dstr17 {} -> i64
dstr17 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[17].v: lo, plen[17].v: 7 }
    |> litf17(): _
    |> ret0(): _ -> 0

pub tor dstr18 {} -> i64
dstr18 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[18].v: lo, plen[18].v: 6 }
    |> litf18(): _
    |> ret0(): _ -> 0

pub tor dstr19 {} -> i64
dstr19 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[19].v: lo, plen[19].v: 3 }
    |> litf19(): _
    |> ret0(): _ -> 0

pub tor dstr20 {} -> i64
dstr20 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[20].v: lo, plen[20].v: 7 }
    |> litf20(): _
    |> ret0(): _ -> 0

pub tor dstr21 {} -> i64
dstr21 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[21].v: lo, plen[21].v: 5 }
    |> litf21(): _
    |> ret0(): _ -> 0

pub tor dstr22 {} -> i64
dstr22 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[22].v: lo, plen[22].v: 5 }
    |> litf22(): _
    |> ret0(): _ -> 0

pub tor dstr23 {} -> i64
dstr23 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[23].v: lo, plen[23].v: 6 }
    |> litf23(): _
    |> ret0(): _ -> 0

pub tor dstr24 {} -> i64
dstr24 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[24].v: lo, plen[24].v: 4 }
    |> litf24(): _
    |> ret0(): _ -> 0

pub tor dstr25 {} -> i64
dstr25 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[25].v: lo, plen[25].v: 6 }
    |> litf25(): _
    |> ret0(): _ -> 0

pub tor dstr26 {} -> i64
dstr26 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[26].v: lo, plen[26].v: 6 }
    |> litf26(): _
    |> ret0(): _ -> 0

pub tor dstr27 {} -> i64
dstr27 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[27].v: lo, plen[27].v: 2 }
    |> litf27(): _
    |> ret0(): _ -> 0

pub tor dstr28 {} -> i64
dstr28 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[28].v: lo, plen[28].v: 5 }
    |> litf28(): _
    |> ret0(): _ -> 0

pub tor dstr29 {} -> i64
dstr29 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[29].v: lo, plen[29].v: 7 }
    |> litf29(): _
    |> ret0(): _ -> 0

pub tor dstr30 {} -> i64
dstr30 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[30].v: lo, plen[30].v: 6 }
    |> litf30(): _
    |> ret0(): _ -> 0

pub tor dstr31 {} -> i64
dstr31 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[31].v: lo, plen[31].v: 4 }
    |> litf31(): _
    |> ret0(): _ -> 0

pub tor dstr32 {} -> i64
dstr32 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[32].v: lo, plen[32].v: 32 }
    |> litf32(): _
    |> ret0(): _ -> 0

pub tor dstr33 {} -> i64
dstr33 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[33].v: lo, plen[33].v: 41 }
    |> litf33(): _
    |> ret0(): _ -> 0

pub tor dstr34 {} -> i64
dstr34 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[34].v: lo, plen[34].v: 34 }
    |> litf34(): _
    |> ret0(): _ -> 0

pub tor dstr35 {} -> i64
dstr35 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[35].v: lo, plen[35].v: 0 }
    |> ret0(): _ -> 0

pub tor dstr36 {} -> i64
dstr36 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[36].v: lo, plen[36].v: 30 }
    |> litf36(): _
    |> ret0(): _ -> 0

pub tor dstr37 {} -> i64
dstr37 = idv(v: st.litlen): lo
    |> std/grid:stored { poff[37].v: lo, plen[37].v: 25 }
    |> litf37(): _
    |> ret0(): _ -> 0

pub tor pushb2 { b: i64 } -> i64
pushb2 = std/grid:stored { litpool[@as(usize, @intCast(st.litlen))].v: b }
    |> std/store:stored { st.litlen: st.litlen + 1 }
    |> ret0(): _ -> 0

pub tor reqk0 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk0 = reqf0(): _
    |> ret0(): _ -> 0

pub tor reqk1 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk1 = reqf1(): _
    |> ret0(): _ -> 0

pub tor reqk2 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk2 = reqf2(): _
    |> pushdyn(pi: 15 + u): _
    |> ret0(): _ -> 0

pub tor reqk3 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk3 = reqf3(): _
    |> ret0(): _ -> 0

pub tor reqk4 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk4 = reqf2(): _
    |> pushdyn(pi: 15 + u): _
    |> reqf4(): _
    |> pushint(v0: pid): _
    |> ret0(): _ -> 0

pub tor reqk5 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk5 = reqf5(): _
    |> pushdyn(pi: 15 + u): _
    |> reqf4(): _
    |> pushint(v0: pid): _
    |> ret0(): _ -> 0

pub tor reqk6 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk6 = reqf6(): _
    |> pushint(v0: oid): _
    |> reqf7(): _
    |> ret0(): _ -> 0

pub tor reqk7 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk7 = reqf8(): _
    |> pushint(v0: oid): _
    |> reqf9(): _
    |> ret0(): _ -> 0

pub tor reqk8 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk8 = reqf10(): _
    |> pushdyn(pi: 23 + org): _
    |> reqf11(): _
    |> pushdyn(pi: 27 + repo): _
    |> reqf12(): _
    |> pushint(v0: num): _
    |> ret0(): _ -> 0

pub tor reqk9 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk9 = reqf13(): _
    |> pushdyn(pi: 23 + org): _
    |> reqf11(): _
    |> pushdyn(pi: 27 + repo): _
    |> reqf14(): _
    |> ret0(): _ -> 0

pub tor reqk10 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk10 = reqf15(): _
    |> ret0(): _ -> 0

pub tor reqk11 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk11 = reqf16(): _
    |> pushdyn(pi: 27 + repo): _
    |> reqf17(): _
    |> pushint(v0: pid): _
    |> reqf18(): _
    |> ret0(): _ -> 0

pub tor reqk12 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk12 = reqf19(): _
    |> pushdyn(pi: 15 + u): _
    |> reqf20(): _
    |> ret0(): _ -> 0

pub tor reqk13 { u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
reqk13 = reqf21(): _
    |> ret0(): _ -> 0

pub tor emitpath { k: i64, u: i64, pid: i64, oid: i64, org: i64, repo: i64, num: i64, q: i64, cl: i64, i: i64 } -> i64
emitpath = if(k == 0)
| then
    |> reqk0(u, pid, oid, org, repo, num, q, cl, i): _
    |> ret0(): _ -> 0
| else
    |> if(k == 1)
        | then
            |> reqk1(u, pid, oid, org, repo, num, q, cl, i): _
            |> ret0(): _ -> 0
        | else
            |> if(k == 2)
                | then
                    |> reqk2(u, pid, oid, org, repo, num, q, cl, i): _
                    |> ret0(): _ -> 0
                | else
                    |> if(k == 3)
                        | then
                            |> reqk3(u, pid, oid, org, repo, num, q, cl, i): _
                            |> ret0(): _ -> 0
                        | else
                            |> if(k == 4)
                                | then
                                    |> reqk4(u, pid, oid, org, repo, num, q, cl, i): _
                                    |> ret0(): _ -> 0
                                | else
                                    |> if(k == 5)
                                        | then
                                            |> reqk5(u, pid, oid, org, repo, num, q, cl, i): _
                                            |> ret0(): _ -> 0
                                        | else
                                            |> if(k == 6)
                                                | then
                                                    |> reqk6(u, pid, oid, org, repo, num, q, cl, i): _
                                                    |> ret0(): _ -> 0
                                                | else
                                                    |> if(k == 7)
                                                        | then
                                                            |> reqk7(u, pid, oid, org, repo, num, q, cl, i): _
                                                            |> ret0(): _ -> 0
                                                        | else
                                                            |> if(k == 8)
                                                                | then
                                                                    |> reqk8(u, pid, oid, org, repo, num, q, cl, i): _
                                                                    |> ret0(): _ -> 0
                                                                | else
                                                                    |> if(k == 9)
                                                                        | then
                                                                            |> reqk9(u, pid, oid, org, repo, num, q, cl, i): _
                                                                            |> ret0(): _ -> 0
                                                                        | else
                                                                            |> if(k == 10)
                                                                                | then
                                                                                    |> reqk10(u, pid, oid, org, repo, num, q, cl, i): _
                                                                                    |> ret0(): _ -> 0
                                                                                | else
                                                                                    |> if(k == 11)
                                                                                        | then
                                                                                            |> reqk11(u, pid, oid, org, repo, num, q, cl, i): _
                                                                                            |> ret0(): _ -> 0
                                                                                        | else
                                                                                            |> if(k == 12)
                                                                                                | then
                                                                                                    |> reqk12(u, pid, oid, org, repo, num, q, cl, i): _
                                                                                                    |> ret0(): _ -> 0
                                                                                                | else
                                                                                                    |> if(k == 13)
                                                                                                        | then
                                                                                                            |> reqk13(u, pid, oid, org, repo, num, q, cl, i): _
                                                                                                            |> ret0(): _ -> 0
                                                                                                        | else -> 0

pub tor emitquery { q: i64 } -> i64
emitquery = if(q == 3)
| then -> 0
| else
    |> pushb(b: 63): _
    |> pushdyn(pi: 32 + q): _
    |> ret0(): _ -> 0

pub tor emithost { i: i64 } -> i64
emithost = if(@rem(i, 3) != 0)
| then
    |> reqf23(): _
    |> ret0(): _ -> 0
| else
    |> reqf24(): _
    |> ret0(): _ -> 0

pub tor emitclhdr { i: i64 } -> i64
emitclhdr = if(@rem(i, 2) == 0)
| then
    |> reqf26(): _
    |> ret0(): _ -> 0
| else
    |> reqf27(): _
    |> ret0(): _ -> 0

pub tor reqall {} -> i64
reqall = for(0..240)
    ! each i
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r1
        |> std/store:stored { st.rng: r1 }
        |> idv(v: @rem(r1, 14)): k
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r2
        |> std/store:stored { st.rng: r2 }
        |> idv(v: @rem(r2, 8)): u
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r3
        |> std/store:stored { st.rng: r3 }
        |> idv(v: 100 + @rem(r3, 900)): pid
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r4
        |> std/store:stored { st.rng: r4 }
        |> idv(v: 10000 + @rem(r4, 90000)): oid
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r5
        |> std/store:stored { st.rng: r5 }
        |> idv(v: @rem(r5, 4)): org
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r6
        |> std/store:stored { st.rng: r6 }
        |> idv(v: @rem(r6, 5)): repo
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r7
        |> std/store:stored { st.rng: r7 }
        |> idv(v: 1 + @rem(r7, 500)): num
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r8
        |> std/store:stored { st.rng: r8 }
        |> idv(v: @rem(r8, 6)): q
        |> idv(v: @rem(st.rng * 1103515245 + 12345, 2147483648)): r9
        |> std/store:stored { st.rng: r9 }
        |> idv(v: @rem(r9, 4096)): cl
        |> std/grid:stored { reqoff[@as(usize, @intCast(i))].v: st.blen }
        |> emitpath(k, u, pid, oid, org, repo, num, q, cl, i: @as(i64, @intCast(i))): _
        |> emitquery(q): _
        |> reqf22(): _
        |> emithost(i: @as(i64, @intCast(i))): _
        |> reqf25(): _
        |> emitclhdr(i: @as(i64, @intCast(i))): _
        |> pushint(v0: cl): _
        |> reqf28(): _
        |> pushint(v0: @as(i64, @intCast(i))): _
        |> pushb(b: 45): _
        |> pushint(v0: num): _
        |> reqf29(): _
        |> idv(v: st.blen - reqoff[@as(usize, @intCast(i))].v): rl
        |> std/grid:stored { reqlen[@as(usize, @intCast(i))].v: rl }
    | done
    |> ret0(): _ -> 0

pub tor alladdr {} -> i64
alladdr = for(0..12)
    ! each r
        |> addr(r: @as(i64, @intCast(r))): _
    | done
    |> ret0(): _ -> 0

pub tor buildroutes {} -> i64
buildroutes = ret0(): _
    |> std/grid:stored { rsegs[@as(usize, @intCast(0))].v: 0 }
    |> std/grid:stored { rdesc[0].v: 0, rcnt[0].v: 1, rmeth[0].v: 0, rrid[0].v: 1 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(1))].v: 1 }
    |> std/grid:stored { rdesc[1].v: 1, rcnt[1].v: 1, rmeth[1].v: 0, rrid[1].v: 2 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(2))].v: 2, rsegs[@as(usize, @intCast(3))].v: 3, rsegs[@as(usize, @intCast(4))].v: 4, rsegs[@as(usize, @intCast(5))].v: 256 }
    |> std/grid:stored { rdesc[2].v: 2, rcnt[2].v: 4, rmeth[2].v: 0, rrid[2].v: 3 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(6))].v: 2, rsegs[@as(usize, @intCast(7))].v: 3, rsegs[@as(usize, @intCast(8))].v: 4 }
    |> std/grid:stored { rdesc[3].v: 6, rcnt[3].v: 3, rmeth[3].v: 1, rrid[3].v: 4 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(9))].v: 2, rsegs[@as(usize, @intCast(10))].v: 3, rsegs[@as(usize, @intCast(11))].v: 4, rsegs[@as(usize, @intCast(12))].v: 256, rsegs[@as(usize, @intCast(13))].v: 5, rsegs[@as(usize, @intCast(14))].v: 256 }
    |> std/grid:stored { rdesc[4].v: 9, rcnt[4].v: 6, rmeth[4].v: 0, rrid[4].v: 5 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(15))].v: 2, rsegs[@as(usize, @intCast(16))].v: 3, rsegs[@as(usize, @intCast(17))].v: 4, rsegs[@as(usize, @intCast(18))].v: 256, rsegs[@as(usize, @intCast(19))].v: 5, rsegs[@as(usize, @intCast(20))].v: 256 }
    |> std/grid:stored { rdesc[5].v: 15, rcnt[5].v: 6, rmeth[5].v: 3, rrid[5].v: 6 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(21))].v: 2, rsegs[@as(usize, @intCast(22))].v: 3, rsegs[@as(usize, @intCast(23))].v: 6, rsegs[@as(usize, @intCast(24))].v: 256, rsegs[@as(usize, @intCast(25))].v: 7 }
    |> std/grid:stored { rdesc[6].v: 21, rcnt[6].v: 5, rmeth[6].v: 0, rrid[6].v: 7 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(26))].v: 2, rsegs[@as(usize, @intCast(27))].v: 3, rsegs[@as(usize, @intCast(28))].v: 6, rsegs[@as(usize, @intCast(29))].v: 256, rsegs[@as(usize, @intCast(30))].v: 8 }
    |> std/grid:stored { rdesc[7].v: 26, rcnt[7].v: 5, rmeth[7].v: 2, rrid[7].v: 8 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(31))].v: 2, rsegs[@as(usize, @intCast(32))].v: 3, rsegs[@as(usize, @intCast(33))].v: 9, rsegs[@as(usize, @intCast(34))].v: 256, rsegs[@as(usize, @intCast(35))].v: 10, rsegs[@as(usize, @intCast(36))].v: 256, rsegs[@as(usize, @intCast(37))].v: 11, rsegs[@as(usize, @intCast(38))].v: 256 }
    |> std/grid:stored { rdesc[8].v: 31, rcnt[8].v: 8, rmeth[8].v: 0, rrid[8].v: 9 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(39))].v: 2, rsegs[@as(usize, @intCast(40))].v: 3, rsegs[@as(usize, @intCast(41))].v: 9, rsegs[@as(usize, @intCast(42))].v: 256, rsegs[@as(usize, @intCast(43))].v: 10, rsegs[@as(usize, @intCast(44))].v: 256, rsegs[@as(usize, @intCast(45))].v: 11 }
    |> std/grid:stored { rdesc[9].v: 39, rcnt[9].v: 7, rmeth[9].v: 1, rrid[9].v: 10 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(46))].v: 2, rsegs[@as(usize, @intCast(47))].v: 12, rsegs[@as(usize, @intCast(48))].v: 13 }
    |> std/grid:stored { rdesc[10].v: 46, rcnt[10].v: 3, rmeth[10].v: 0, rrid[10].v: 11 }
    |> std/grid:stored { rsegs[@as(usize, @intCast(49))].v: 14, rsegs[@as(usize, @intCast(50))].v: 512 }
    |> std/grid:stored { rdesc[11].v: 49, rcnt[11].v: 2, rmeth[11].v: 0, rrid[11].v: 12 }
    |> alladdr(): _
    |> ret0(): _ -> 0

// ---- main ----
ret0(): _
|> std/grid:stored { clit[0].v: 99 }
|> std/grid:stored { clit[1].v: 111 }
|> std/grid:stored { clit[2].v: 110 }
|> std/grid:stored { clit[3].v: 116 }
|> std/grid:stored { clit[4].v: 101 }
|> std/grid:stored { clit[5].v: 110 }
|> std/grid:stored { clit[6].v: 116 }
|> std/grid:stored { clit[7].v: 45 }
|> std/grid:stored { clit[8].v: 108 }
|> std/grid:stored { clit[9].v: 101 }
|> std/grid:stored { clit[10].v: 110 }
|> std/grid:stored { clit[11].v: 103 }
|> std/grid:stored { clit[12].v: 116 }
|> std/grid:stored { clit[13].v: 104 }
|> std/grid:stored { ridlit[0].v: 120 }
|> std/grid:stored { ridlit[1].v: 45 }
|> std/grid:stored { ridlit[2].v: 114 }
|> std/grid:stored { ridlit[3].v: 101 }
|> std/grid:stored { ridlit[4].v: 113 }
|> std/grid:stored { ridlit[5].v: 117 }
|> std/grid:stored { ridlit[6].v: 101 }
|> std/grid:stored { ridlit[7].v: 115 }
|> std/grid:stored { ridlit[8].v: 116 }
|> std/grid:stored { ridlit[9].v: 45 }
|> std/grid:stored { ridlit[10].v: 105 }
|> std/grid:stored { ridlit[11].v: 100 }
|> std/store:stored { st.blen: 0, st.ncnt: 1, st.ecnt: 0, st.litlen: 0, st.rng: 246813579, st.matched: 0, st.ck: 0 }
|> std/grid:stored { neh[0].v: -1, npar[0].v: -1, nwild[0].v: -1 }
|> nroutesfill(n: 0): _
|> lit0(): _
|> lit1(): _
|> lit2(): _
|> lit3(): _
|> lit4(): _
|> lit5(): _
|> lit6(): _
|> lit7(): _
|> lit8(): _
|> lit9(): _
|> lit10(): _
|> lit11(): _
|> lit12(): _
|> lit13(): _
|> lit14(): _
|> dstr15(): _
|> dstr16(): _
|> dstr17(): _
|> dstr18(): _
|> dstr19(): _
|> dstr20(): _
|> dstr21(): _
|> dstr22(): _
|> dstr23(): _
|> dstr24(): _
|> dstr25(): _
|> dstr26(): _
|> dstr27(): _
|> dstr28(): _
|> dstr29(): _
|> dstr30(): _
|> dstr31(): _
|> dstr32(): _
|> dstr33(): _
|> dstr34(): _
|> dstr35(): _
|> dstr36(): _
|> dstr37(): _
|> buildroutes(): _
|> reqall(): _
|> matchall(): _
|> std/io:print.ln("{{ st.matched:d }}")
|> std/io:print.ln("{{ st.ck:d }}")

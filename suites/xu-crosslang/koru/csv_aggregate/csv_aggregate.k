// csv_aggregate — xu-crosslang port of tests/bench/csv_aggregate.xu.
// Faithful shape: 16 city prefixes -> 64 names (prefix + '_' + i/10 +
// i%10) via pt/poff/plen grids; LCG (rng*1103515245+12345)&0x7FFFFFFF
// x2 per row -> si=(r1>>10)&63 name pick + t_val=(r2%1999)-999; 100000
// rows "name;-?W.F\n" into buf (~1.46MB, i64 lanes like the C ref).
// 10 rounds: tweak buf[first_dot+1] frac digit, reset k_start[256],
// re-parse every row (djb2-ish h=h*131+b &0x7fffffff over name bytes,
// value = intpart*10+fracdigit negated on '-'), open-address probe
// (linear slot=(slot+1)&255, insert-or-merge min/max/sum/cnt), collect
// occ[] then insertion-sort by key bytes (min-len prefix, shorter
// first), checksum fold ck*1000003+term %1e9+7, tot_rows+=rows,
// tot_ck=tot_ck*31+ck. Prints tot_rows then tot_ck.
// Oracle: 1000000 / 380078855 (golden/csv_aggregate.txt; python sim
// re-verified this session incl. per-round ck ladder).
//
// Machinery: every Xu while-loop is a tor-param self-recursion
// (hashn/pval/pint/probe/keyeq-free cmpb/sink/isort/ckf/genrow/genname/
// copyn/bufcp/digw/revp/parseall/rounds). Cross-tor scalars live in
// std/store st (sstart/slen/h/hpos/v/ppos/wp/av/tv/dcnt/ml/cmpres/
// occ_len/ckv/totrows/totck/firstdot/origfrac/li/pti/spos). '@rem(x,M)'
// stands in for '& 0x7fffffff'/'& 255' on non-negative values;
// '@divTrunc' for '/' and '>>10'->'/1024'. The unconditional +1 after
// pval is faithful: every generated row ends '\n'.
// if-as-step arms end '|> ret0(): _ -> 0' (produce discarded) per the
// brainfuck_vm emit pattern; terminal produces are bare '-> expr'.

import std/io
import std/grid
import std/store

std/grid:new(pt, size: 96) { b: 0[u8] }
std/grid:new(poff, size: 16) { v: 0[i64] }
std/grid:new(plen, size: 16) { v: 0[i64] }
std/grid:new(sb, size: 600) { b: 0[u8] }
std/grid:new(so, size: 64) { v: 0[i64] }
std/grid:new(sl, size: 64) { v: 0[i64] }
std/grid:new(buf, size: 1500000) { b: 0[u8] }
std/grid:new(dg, size: 16) { v: 0[u8] }
std/grid:new(ks, size: 256) { v: 0[i64] }
std/grid:new(kl, size: 256) { v: 0[i64] }
std/grid:new(smn, size: 256) { v: 0[i64] }
std/grid:new(smx, size: 256) { v: 0[i64] }
std/grid:new(ssu, size: 256) { v: 0[i64] }
std/grid:new(scn, size: 256) { v: 0[i64] }
std/grid:new(occ, size: 256) { v: 0[i64] }
std/store:new(st) {
    li: 0[i64], pti: 0[i64], spos: 0[i64], wp: 0[i64],
    tv: 0[i64], av: 0[i64], dcnt: 0[i64],
    sstart: 0[i64], slen: 0[i64], h: 0[i64], hpos: 0[i64],
    v: 0[i64], ppos: 0[i64], ml: 0[i64], cmpres: 0[i64],
    occ_len: 0[i64], jf: 0[i64], n: 0[i64], ckv: 0[i64], totrows: 0[i64], totck: 0[i64],
    firstdot: 0[i64], origfrac: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// ---- byte copiers ----
pub tor copyn { d: i64, s: i64, k: i64 } -> i64
copyn = if(k > 0)
| then |> std/grid:stored { sb[@as(usize, @intCast(d))].b: pt[@as(usize, @intCast(s))].b }
    |> copyn(d: d + 1, s: s + 1, k: k - 1): r -> r
| else -> 0

pub tor bufcp { d: i64, s: i64, k: i64 } -> i64
bufcp = if(k > 0)
| then |> std/grid:stored { buf[@as(usize, @intCast(d))].b: sb[@as(usize, @intCast(s))].b }
    |> bufcp(d: d + 1, s: s + 1, k: k - 1): r -> r
| else -> 0

// ---- name table: 64 names prefix(i&15)+'_'+i/10+i%10 ----
pub tor genname { i: i64 } -> i64
genname = if(i < 64)
| then
    |> idv(v: @rem(i, 16)): pi
    |> idv(v: poff[@as(usize, @intCast(pi))].v): ps
    |> idv(v: plen[@as(usize, @intCast(pi))].v): pl
    |> copyn(d: st.spos, s: ps, k: pl): _
    |> std/grid:stored { sb[@as(usize, @intCast(st.spos + pl))].b: 95, sb[@as(usize, @intCast(st.spos + pl + 1))].b: @as(u8, @intCast(48 + @divTrunc(i, 10))), sb[@as(usize, @intCast(st.spos + pl + 2))].b: @as(u8, @intCast(48 + @rem(i, 10))) }
    |> std/grid:stored { so[@as(usize, @intCast(i))].v: st.spos, sl[@as(usize, @intCast(i))].v: pl + 3 }
    |> std/store:stored { st.spos: st.spos + pl + 3 }
    |> genname(i: i + 1): r -> r
| else -> 0

// ---- buf generation: 100000 LCG rows ----
// digw — dg[dc]=48+w%10 LSB-first while w>0; returns dc.
pub tor digw { w: i64, dc: i64 } -> i64
digw = if(w > 0)
| then |> std/grid:stored { dg[@as(usize, @intCast(dc))].v: @as(u8, @intCast(48 + @rem(w, 10))) }
    |> digw(w: @divTrunc(w, 10), dc: dc + 1): r -> r
| else -> dc

// revp — emit dg[dc-1..0] MSD-first into buf at st.wp.
pub tor revp { dc: i64 } -> i64
revp = if(dc > 0)
| then
    |> idv(v: dc - 1): d2
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: dg[@as(usize, @intCast(d2))].v }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> revp(dc: d2): r -> r
| else -> 0

pub tor genrow { ri: i64, rng: i64 } -> i64
genrow = if(ri < 100000)
| then
    |> idv(v: @rem(rng * 1103515245 + 12345, 2147483648)): r1
    |> idv(v: @rem(@divTrunc(r1, 1024), 64)): si
    |> idv(v: @rem(r1 * 1103515245 + 12345, 2147483648)): r2
    |> idv(v: @rem(r2, 1999) - 999): tv
    |> std/store:stored { st.tv: tv }
    |> idv(v: so[@as(usize, @intCast(si))].v): off
    |> idv(v: sl[@as(usize, @intCast(si))].v): ln
    |> bufcp(d: st.wp, s: off, k: ln): _
    |> std/store:stored { st.wp: st.wp + ln }
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: 59 }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> gensign(tv, ri, r2): r -> r
| else -> 0

// gensign — '-' push + |tv| into st.av, then genval.
pub tor gensign { tv: i64, ri: i64, r2: i64 } -> i64
gensign = if(tv < 0)
| then
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: 45 }
    |> std/store:stored { st.wp: st.wp + 1, st.av: 0 - tv }
    |> genval(ri, r2): r -> r
| else
    |> std/store:stored { st.av: tv }
    |> genval(ri, r2): r -> r

// genval — whole digits via digw/revp; '0' when whole==0; then genfrac.
pub tor genval { ri: i64, r2: i64 } -> i64
genval = idv(v: @divTrunc(st.av, 10)): whole
    |> digw(w: whole, dc: 0): dc0
    |> std/store:stored { st.dcnt: dc0 }
    |> if(dc0 == 0)
        | then
            |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: 48 }
            |> std/store:stored { st.wp: st.wp + 1 }
            |> genfrac(ri, r2): r -> r
        | else
            |> revp(dc: st.dcnt): _
            |> genfrac(ri, r2): r -> r

// genfrac — '.', frac digit, '\n'; recurse genrow.
pub tor genfrac { ri: i64, r2: i64 } -> i64
genfrac = ret0(): _
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: 46 }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: @as(u8, @intCast(48 + @rem(st.av, 10))) }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: 10 }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> genrow(rng: r2, ri: ri + 1): r -> r

// ---- parse phase ----
// hashn — scan name bytes until ';' (59); stores slen/hpos/h.
pub tor hashn { p: i64, h: i64, sstart: i64 } -> i64
hashn = if(buf[@as(usize, @intCast(p))].b != 59)
| then |> hashn(p: p + 1, h: @rem(h * 131 + buf[@as(usize, @intCast(p))].b, 2147483648), sstart): r -> r
| else
    |> std/store:stored { st.slen: p - sstart, st.hpos: p, st.h: h }
    |> ret0(): _ -> 0

// pint — int digits until '.', then frac digit, negate, store v/ppos.
pub tor pint { p: i64, v: i64, neg: i64 } -> i64
pint = if(buf[@as(usize, @intCast(p))].b != 46)
| then |> pint(p: p + 1, v: v * 10 + (@as(i64, @intCast(buf[@as(usize, @intCast(p))].b)) - 48), neg): r -> r
| else
    |> std/store:stored { st.v: (v * 10 + (@as(i64, @intCast(buf[@as(usize, @intCast(p + 1))].b)) - 48)) * (1 - neg * 2), st.ppos: p + 2 }
    |> ret0(): _ -> 0

// pval — entry: optional '-' then pint.
pub tor pval { p: i64 } -> i64
pval = if(buf[@as(usize, @intCast(p))].b == 45)
| then |> pint(p: p + 1, v: 0, neg: 1): _ -> 0
| else |> pint(p, v: 0, neg: 0): _ -> 0

// keyeq-free cmpb — byte-compare keys at buf offsets ka/kb for ml
// bytes, then length tiebreak; result in st.cmpres (-1/0/1).
pub tor cmpb { ka: i64, kb: i64, t: i64, la: i64, lb: i64 } -> i64
cmpb = if(t < la and t < lb)
| then
    |> idv(v: buf[@as(usize, @intCast(ka + t))].b): ba
    |> idv(v: buf[@as(usize, @intCast(kb + t))].b): bb
    |> if(ba == bb)
        | then |> cmpb(ka, kb, t: t + 1, la, lb): r -> r
        | else |> if(ba < bb)
            | then |> std/store:stored { st.cmpres: -1 }
                |> ret0(): _ -> 0
            | else |> std/store:stored { st.cmpres: 1 }
                |> ret0(): _ -> 0
| else
    |> if(la < lb)
        | then |> std/store:stored { st.cmpres: -1 }
            |> ret0(): _ -> 0
        | else |> if(la > lb)
            | then |> std/store:stored { st.cmpres: 1 }
                |> ret0(): _ -> 0
            | else |> std/store:stored { st.cmpres: 0 }
                |> ret0(): _ -> 0

// cmpkeys — slot pair (a,b) -> st.cmpres via cmpb.
pub tor cmpkeys { a: i64, b: i64 } -> i64
cmpkeys = idv(v: kl[@as(usize, @intCast(a))].v): la
    |> idv(v: kl[@as(usize, @intCast(b))].v): lb
    |> cmpb(ka: ks[@as(usize, @intCast(a))].v, kb: ks[@as(usize, @intCast(b))].v, t: 0, la, lb): r -> r

// probe — open-address insert-or-merge at slot (linear probe &255).
pub tor probe { slot: i64 } -> i64
probe = if(ks[@as(usize, @intCast(slot))].v == -1)
| then
    |> std/grid:stored { ks[@as(usize, @intCast(slot))].v: st.sstart, kl[@as(usize, @intCast(slot))].v: st.slen, smn[@as(usize, @intCast(slot))].v: st.v, smx[@as(usize, @intCast(slot))].v: st.v, ssu[@as(usize, @intCast(slot))].v: st.v, scn[@as(usize, @intCast(slot))].v: 1 }
    |> ret0(): _ -> 0
| else
    |> if(kl[@as(usize, @intCast(slot))].v == st.slen)
        | then
            // keyeq inline: compare slen bytes buf[ks[slot]+ci] vs buf[sstart+ci]
            |> keyeq(slot, ci: 0): eq
            |> if(eq == 1)
                | then
                    |> std/grid:stored { smn[@as(usize, @intCast(slot))].v: @min(smn[@as(usize, @intCast(slot))].v, st.v), smx[@as(usize, @intCast(slot))].v: @max(smx[@as(usize, @intCast(slot))].v, st.v), ssu[@as(usize, @intCast(slot))].v: ssu[@as(usize, @intCast(slot))].v + st.v, scn[@as(usize, @intCast(slot))].v: scn[@as(usize, @intCast(slot))].v + 1 }
                    |> ret0(): _ -> 0
                | else |> probe(slot: @rem(slot + 1, 256)): r -> r
        | else |> probe(slot: @rem(slot + 1, 256)): r -> r

// keyeq — buf[ks[slot]+ci] vs buf[st.sstart+ci] for st.slen bytes;
// returns 1/0 via produce.
pub tor keyeq { slot: i64, ci: i64 } -> i64
keyeq = if(ci < st.slen)
| then
    |> idv(v: buf[@as(usize, @intCast(ks[@as(usize, @intCast(slot))].v + ci))].b): ba
    |> idv(v: buf[@as(usize, @intCast(st.sstart + ci))].b): bb
    |> if(ba == bb)
        | then |> keyeq(slot, ci: ci + 1): r -> r
        | else -> 0
| else -> 1

// parseall — one full buf scan; returns rows.
pub tor parseall { pos: i64, rows: i64 } -> i64
parseall = if(pos < st.n)
| then
    |> std/store:stored { st.sstart: pos }
    |> hashn(p: pos, h: 0, sstart: pos): _
    |> idv(v: @rem(st.h, 256)): slot0
    |> pval(p: st.hpos + 1): _
    |> probe(slot: slot0): _
    |> parseall(pos: st.ppos + 1, rows: rows + 1): r -> r
| else -> rows

// sink — insertion-sort inner: shift occ[j] right while cmp>0; stores
// final insert index in st.jf via... use st.occ_len-safe jf field.
pub tor sink { j: i64, key: i64 } -> i64
sink = if(j >= 0)
| then
    |> idv(v: occ[@as(usize, @intCast(j))].v): a
    |> cmpkeys(a, b: key): _
    |> idv(v: st.cmpres): cp
    |> if(cp > 0)
        | then
            |> std/grid:stored { occ[@as(usize, @intCast(j + 1))].v: occ[@as(usize, @intCast(j))].v }
            |> sink(j: j - 1, key): r -> r
        | else
            |> std/store:stored { st.jf: j + 1 }
            |> ret0(): _ -> 0
| else
    |> std/store:stored { st.jf: 0 }
    |> ret0(): _ -> 0

// isort — insertion sort occ[0..st.occ_len) by key bytes.
pub tor isort { i: i64 } -> i64
isort = if(i < st.occ_len)
| then
    |> idv(v: occ[@as(usize, @intCast(i))].v): key
    |> sink(j: i - 1, key): _
    |> std/grid:stored { occ[@as(usize, @intCast(st.jf))].v: key }
    |> isort(i: i + 1): r -> r
| else -> 0

// ckf — checksum fold over sorted occ; returns ck.
pub tor ckf { i: i64, ck: i64 } -> i64
ckf = if(i < st.occ_len)
| then
    |> idv(v: occ[@as(usize, @intCast(i))].v): sl
    |> idv(v: @mod(ssu[@as(usize, @intCast(sl))].v, 1000000007)): sm
    |> idv(v: ((i + 1) * 7 + (smn[@as(usize, @intCast(sl))].v + 1000) * 13 + (smx[@as(usize, @intCast(sl))].v + 1000) * 17 + scn[@as(usize, @intCast(sl))].v * 19 + sm)): term0
    |> idv(v: @rem(term0, 1000000007)): term
    |> idv(v: @rem(ck * 1000003 + term, 1000000007)): nc
    |> ckf(i: i + 1, ck: nc): r -> r
| else -> ck

// rounds — rd in [0,10): tweak frac, reset ks, parse, occ, sort, ck.
pub tor rounds { rd: i64, totrows: i64, totck: i64 } -> i64
rounds = if(rd < 10)
| then
    |> std/grid:stored { buf[@as(usize, @intCast(st.firstdot + 1))].b: @as(u8, @intCast(48 + @rem(st.origfrac + rd, 10))) }
    |> for(0..256)
        ! each i2 |> std/grid:stored { ks[i2].v: -1 }
    | done
    |> parseall(pos: 0, rows: 0): rows
    // occ collect
    |> std/store:stored { st.occ_len: 0 }
    |> for(0..256)
        ! each i2 |> if(ks[i2].v != -1)
            | then
                |> std/grid:stored { occ[@as(usize, @intCast(st.occ_len))].v: @as(i64, @intCast(i2)) }
                |> std/store:stored { st.occ_len: st.occ_len + 1 }
                |> ret0(): _
            | else |> ret0(): _
    | done
    // insertion sort occ[1..occ_len)
    |> isort(i: 1): _
    // ck fold
    |> ckf(i: 0, ck: 0): ck
    // accumulate + recurse
    |> rounds(rd: rd + 1, totrows: totrows + rows, totck: @rem(totck * 31 + ck, 1000000007)): r -> r
| else
    |> std/store:stored { st.totrows: totrows, st.totck: totck }
    |> ret0(): _ -> 0

// firstdot — scan buf for first 46; stores st.firstdot/origfrac.
pub tor firstdot { p: i64 } -> i64
firstdot = if(buf[@as(usize, @intCast(p))].b != 46)
| then |> firstdot(p: p + 1): r -> r
| else
    |> std/store:stored { st.firstdot: p, st.origfrac: @as(i64, @intCast(buf[@as(usize, @intCast(p + 1))].b)) - 48 }
    |> ret0(): _ -> 0

// ---- driver ----
// pt = concat of 16 prefixes; poff/plen index it.
for("tokyooslolimacairoparisromezurichseoulbergenkyotomilanviennapraguedublinlisbonathens")
! each ch
    |> std/grid:stored { pt[@as(usize, @intCast(st.pti))].b: @as(u8, @intCast(ch)) }
    |> std/store:stored { st.pti: st.pti + 1 }
| done
// poff/plen tables (prefix concat offsets/lengths).
    |> std/grid:stored { poff[0].v: 0, poff[1].v: 5, poff[2].v: 9, poff[3].v: 13, poff[4].v: 18, poff[5].v: 23, poff[6].v: 27, poff[7].v: 33 }
    |> std/grid:stored { poff[8].v: 38, poff[9].v: 44, poff[10].v: 49, poff[11].v: 54, poff[12].v: 60, poff[13].v: 66, poff[14].v: 72, poff[15].v: 78 }
    |> std/grid:stored { plen[0].v: 5, plen[1].v: 4, plen[2].v: 4, plen[3].v: 5, plen[4].v: 5, plen[5].v: 4, plen[6].v: 6, plen[7].v: 5 }
    |> std/grid:stored { plen[8].v: 6, plen[9].v: 5, plen[10].v: 5, plen[11].v: 6, plen[12].v: 6, plen[13].v: 6, plen[14].v: 6, plen[15].v: 6 }
// genname fills sb/so/sl; genrow fills buf.
|> genname(i: 0): _
|> genrow(rng: 135792468, ri: 0): _
// first_dot: first '.' (46) in buf; orig_frac = buf[first_dot+1]-48.
|> firstdot(p: 0): _
|> std/store:stored { st.n: st.wp }
|> rounds(rd: 0, totrows: 0, totck: 0): _
|> std/io:print.ln("{{ st.totrows:d }}")
|> std/io:print.ln("{{ st.totck:d }}")


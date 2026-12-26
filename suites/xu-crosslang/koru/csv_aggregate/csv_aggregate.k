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
// Machinery (counted-for pass): derivable trip counts run as
// for(lo..hi, keep:) — name table 64, row gen/parse 100000, rounds 10,
// isort/ckf occ_len, occ-collect/ks-reset 256, digw <=16 digits,
// revp dc, copyn/rowcp name-len. Loop-carried scalars live in
// constant-index gw cells so the per-byte wp++ is a direct grid write,
// not a std/store field switch. Byte/table hot access rides std/grid:
// slice borrows (bufv/sbv/ptv/dgv/sov/slv/kv/klv/mnv/mxv/suv/cnv/occv)
// — raw i64 slice indexing, the floor the port declines like the C
// ref's raw array. Genuinely data-dependent scans KEEP tor
// self-recursion (lowered to while-loops): hashn scan-until-';', pint
// digits-until-'.', keyeq/cmpb early-exit compares, probe open-address
// walk, sink shifts, firstdot. '@rem(x,M)' stands in for
// '& 0x7fffffff'/'& 255' on non-negative values; '@divTrunc' for '/'
// and '>>10'->'/1024'. The unconditional +1 after pval is faithful:
// every generated row ends '\n'. if-as-step arms end
// '|> ret0(): _ -> 0' (produce discarded); terminal produces are
// bare '-> expr' or a tail call.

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
std/grid:new(gw, size: 24) { v: 0[i64] }

// slice borrows — raw i64 views over the same columns; the index
// obligation is the program's, matching the C ref's raw array.
std/grid:slice(bufv) { buf.b }
std/grid:slice(sbv) { sb.b }
std/grid:slice(ptv) { pt.b }
std/grid:slice(dgv) { dg.v }
std/grid:slice(sov) { so.v }
std/grid:slice(slv) { sl.v }
std/grid:slice(kv) { ks.v }
std/grid:slice(klv) { kl.v }
std/grid:slice(mnv) { smn.v }
std/grid:slice(mxv) { smx.v }
std/grid:slice(suv) { ssu.v }
std/grid:slice(cnv) { scn.v }
std/grid:slice(occv) { occ.v }

// gw cells — hot loop-carried scalars as constant-index grid writes:
// 0=wp 1=rng 2=av 3=dc 4=w(digw work) 5=pos 6=h 7=v 8=ppos 9=slot0
// 10=rows 11=cmpres 12=slen 13=hpos 14=jf 15=occ_len 16=ck
// st keeps only cold/cross-phase scalars.
std/store:new(st) {
    pti: 0[i64], spos: 0[i64],
    totrows: 0[i64], totck: 0[i64],
    firstdot: 0[i64], origfrac: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// ---- byte copier: pt[s..s+k) -> sb[d..] (name-table build, cold) ----
pub tor copyn { d: i64, s: i64, k: i64 } -> i64
copyn = if(k > 0)
| then
    |> for(0..k)
        ! each j |> std/grid:stored { sbv[@as(usize, @intCast(d + @as(i64, @intCast(j))))]: ptv[@as(usize, @intCast(s + @as(i64, @intCast(j))))] }
    | done
    |> ret0(): _ -> 0
| else -> 0

// ---- name table: 64 names prefix(i&15)+'_'+i/10+i%10 ----
pub tor genname {} -> i64
genname = for(0..64)
    ! each i |> gname(i: @as(i64, @intCast(i))): _
    | done
    |> ret0(): _ -> 0

pub tor gname { i: i64 } -> i64
gname = idv(v: @rem(i, 16)): pi
    |> idv(v: poff[@as(usize, @intCast(pi))].v): ps
    |> idv(v: plen[@as(usize, @intCast(pi))].v): pl
    |> copyn(d: st.spos, s: ps, k: pl): _
    |> std/grid:stored { sbv[@as(usize, @intCast(st.spos + pl))]: 95, sbv[@as(usize, @intCast(st.spos + pl + 1))]: @as(u8, @intCast(48 + @divTrunc(i, 10))), sbv[@as(usize, @intCast(st.spos + pl + 2))]: @as(u8, @intCast(48 + @rem(i, 10))) }
    |> std/grid:stored { sov[@as(usize, @intCast(i))]: st.spos, slv[@as(usize, @intCast(i))]: pl + 3 }
    |> std/store:stored { st.spos: st.spos + pl + 3 }
    |> ret0(): _ -> 0

// ---- buf generation: 100000 LCG rows, rng carried in gw[1] ----
// rowcp — copy sb[s..s+k) name bytes into buf at gw[0], wp++ per byte.
pub tor rowcp { s: i64, k: i64 } -> i64
rowcp = if(k > 0)
| then
    |> for(0..k)
        ! each j |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: sbv[@as(usize, @intCast(s + @as(i64, @intCast(j))))], gw[0].v: gw[0].v + 1 }
    | done
    |> ret0(): _ -> 0
| else -> 0

// digw — dg[dc]=48+w%10 LSB-first while w>0 (<=16 digits, dg bound);
// gw[3] ends as dc.
pub tor digw {} -> i64
digw = for(0..16, keep: gw[4].v > 0)
    ! each _ |> dgstep(): _
    | done
    |> ret0(): _ -> 0

pub tor dgstep {} -> i64
dgstep = idv(v: gw[4].v): w
    |> std/grid:stored { dgv[@as(usize, @intCast(gw[3].v))]: @as(u8, @intCast(48 + @rem(w, 10))), gw[3].v: gw[3].v + 1, gw[4].v: @divTrunc(w, 10) }
    |> ret0(): _ -> 0

// revp — emit dg[dc-1..0] MSD-first into buf at gw[0].
pub tor revp {} -> i64
revp = for(0..gw[3].v)
    ! each i |> revstep(i: @as(i64, @intCast(i))): _
    | done
    |> ret0(): _ -> 0

pub tor revstep { i: i64 } -> i64
revstep = idv(v: gw[3].v - 1 - i): d
    |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: dgv[@as(usize, @intCast(d))], gw[0].v: gw[0].v + 1 }
    |> ret0(): _ -> 0

// rowtail — '.', frac digit (av%10), '\n'.
pub tor rowtail {} -> i64
rowtail = ret0(): _
    |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: 46, gw[0].v: gw[0].v + 1 }
    |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: @as(u8, @intCast(48 + @rem(gw[2].v, 10))), gw[0].v: gw[0].v + 1 }
    |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: 10, gw[0].v: gw[0].v + 1 }
    |> ret0(): _ -> 0

// rowval — whole=av/10; '0' when whole==0 else digw+revp; then rowtail.
pub tor rowval {} -> i64
rowval = idv(v: @divTrunc(gw[2].v, 10)): whole
    |> if(whole == 0)
        | then
            |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: 48, gw[0].v: gw[0].v + 1 }
            |> rowtail(): r -> r
        | else
            |> std/grid:stored { gw[3].v: 0, gw[4].v: whole }
            |> digw(): _
            |> revp(): _
            |> rowtail(): r -> r

// rowsign — '-' push + |tv| into gw[2], then rowval.
pub tor rowsign { tv: i64 } -> i64
rowsign = if(tv < 0)
| then
    |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: 45, gw[0].v: gw[0].v + 1, gw[2].v: 0 - tv }
    |> rowval(): r -> r
| else
    |> std/grid:stored { gw[2].v: tv }
    |> rowval(): r -> r

// genall — the 100000-row generation driver; gw[0]=wp gw[1]=rng are
// seeded by the caller before this whole-body for. The row chain is
// the each-body itself (decall shape) — no per-row wrapper call.
pub tor genall {} -> i64
genall = for(0..100000)
    ! each _
        |> idv(v: @rem(gw[1].v * 1103515245 + 12345, 2147483648)): r1
        |> idv(v: @rem(@divTrunc(r1, 1024), 64)): si
        |> idv(v: @rem(r1 * 1103515245 + 12345, 2147483648)): r2
        |> idv(v: @rem(r2, 1999) - 999): tv
        |> std/grid:stored { gw[1].v: r2 }
        |> idv(v: sov[@as(usize, @intCast(si))]): off
        |> idv(v: slv[@as(usize, @intCast(si))]): ln
        |> rowcp(s: off, k: ln): _
        |> std/grid:stored { bufv[@as(usize, @intCast(gw[0].v))]: 59, gw[0].v: gw[0].v + 1 }
        |> rowsign(tv): _
    | done
    |> ret0(): _ -> 0

// ---- parse phase ----
// hashn — scan name bytes until ';' (59); gw[12]=slen gw[13]=hpos gw[6]=h.
pub tor hashn { p: i64, h: i64, sstart: i64 } -> i64
hashn = if(bufv[@as(usize, @intCast(p))] != 59)
| then |> hashn(p: p + 1, h: @rem(h * 131 + @as(i64, @intCast(bufv[@as(usize, @intCast(p))])), 2147483648), sstart): r -> r
| else
    |> std/grid:stored { gw[12].v: p - sstart, gw[13].v: p, gw[6].v: h }
    |> ret0(): _ -> 0

// pint — int digits until '.', then frac digit, negate; gw[7]=v gw[8]=ppos.
pub tor pint { p: i64, v: i64, neg: i64 } -> i64
pint = if(bufv[@as(usize, @intCast(p))] != 46)
| then |> pint(p: p + 1, v: v * 10 + (@as(i64, @intCast(bufv[@as(usize, @intCast(p))])) - 48), neg): r -> r
| else
    |> std/grid:stored { gw[7].v: (v * 10 + (@as(i64, @intCast(bufv[@as(usize, @intCast(p + 1))])) - 48)) * (1 - neg * 2), gw[8].v: p + 2 }
    |> ret0(): _ -> 0

// pval — entry: optional '-' then pint.
pub tor pval { p: i64 } -> i64
pval = if(bufv[@as(usize, @intCast(p))] == 45)
| then |> pint(p: p + 1, v: 0, neg: 1): _ -> 0
| else |> pint(p, v: 0, neg: 0): _ -> 0

// keyeq — buf[kv[slot]+ci] vs buf[gw[5]+ci] for gw[12] bytes;
// returns 1/0 via produce.
pub tor keyeq { slot: i64, ci: i64 } -> i64
keyeq = if(ci < gw[12].v)
| then
    |> idv(v: @as(i64, @intCast(bufv[@as(usize, @intCast(kv[@as(usize, @intCast(slot))] + ci))]))): ba
    |> idv(v: @as(i64, @intCast(bufv[@as(usize, @intCast(gw[5].v + ci))]))): bb
    |> if(ba == bb)
        | then |> keyeq(slot, ci: ci + 1): r -> r
        | else -> 0
| else -> 1

// probe — open-address insert-or-merge at slot (linear probe &255).
pub tor probe { slot: i64 } -> i64
probe = if(kv[@as(usize, @intCast(slot))] == -1)
| then
    |> std/grid:stored { kv[@as(usize, @intCast(slot))]: gw[5].v, klv[@as(usize, @intCast(slot))]: gw[12].v, mnv[@as(usize, @intCast(slot))]: gw[7].v, mxv[@as(usize, @intCast(slot))]: gw[7].v, suv[@as(usize, @intCast(slot))]: gw[7].v, cnv[@as(usize, @intCast(slot))]: 1 }
    |> ret0(): _ -> 0
| else
    |> if(klv[@as(usize, @intCast(slot))] == gw[12].v)
        | then
            // keyeq inline: compare slen bytes buf[kv[slot]+ci] vs buf[pos+ci]
            |> keyeq(slot, ci: 0): eq
            |> if(eq == 1)
                | then
                    |> std/grid:stored { mnv[@as(usize, @intCast(slot))]: @min(mnv[@as(usize, @intCast(slot))], gw[7].v), mxv[@as(usize, @intCast(slot))]: @max(mxv[@as(usize, @intCast(slot))], gw[7].v), suv[@as(usize, @intCast(slot))]: suv[@as(usize, @intCast(slot))] + gw[7].v, cnv[@as(usize, @intCast(slot))]: cnv[@as(usize, @intCast(slot))] + 1 }
                    |> ret0(): _ -> 0
                | else |> probe(slot: @rem(slot + 1, 256)): r -> r
        | else |> probe(slot: @rem(slot + 1, 256)): r -> r

// parseall — the 100000-row re-parse driver (rows counted in gw[10]);
// gw[5]=pos gw[10]=rows are seeded by the caller before this for. The
// per-row chain is the each-body itself — hashn/pval/probe stay tor
// calls (data-dependent scans), but no parserow wrapper per row.
pub tor parseall {} -> i64
parseall = for(0..100000)
    ! each _
        |> idv(v: gw[5].v): pos0
        |> hashn(p: pos0, h: 0, sstart: pos0): _
        |> idv(v: @rem(gw[6].v, 256)): slot0
        |> std/grid:stored { gw[9].v: slot0 }
        |> pval(p: gw[13].v + 1): _
        |> probe(slot: gw[9].v): _
        |> std/grid:stored { gw[10].v: gw[10].v + 1, gw[5].v: gw[8].v + 1 }
    | done
    |> ret0(): _ -> 0

// cmpb — byte-compare keys at buf offsets ka/kb for ml bytes, then
// length tiebreak; result in gw[11] (-1/0/1).
pub tor cmpb { ka: i64, kb: i64, t: i64, la: i64, lb: i64 } -> i64
cmpb = if(t < la and t < lb)
| then
    |> idv(v: @as(i64, @intCast(bufv[@as(usize, @intCast(ka + t))]))): ba
    |> idv(v: @as(i64, @intCast(bufv[@as(usize, @intCast(kb + t))]))): bb
    |> if(ba == bb)
        | then |> cmpb(ka, kb, t: t + 1, la, lb): r -> r
        | else |> if(ba < bb)
            | then |> std/grid:stored { gw[11].v: -1 }
                |> ret0(): _ -> 0
            | else |> std/grid:stored { gw[11].v: 1 }
                |> ret0(): _ -> 0
| else
    |> if(la < lb)
        | then |> std/grid:stored { gw[11].v: -1 }
            |> ret0(): _ -> 0
        | else |> if(la > lb)
            | then |> std/grid:stored { gw[11].v: 1 }
                |> ret0(): _ -> 0
            | else |> std/grid:stored { gw[11].v: 0 }
                |> ret0(): _ -> 0

// cmpkeys — slot pair (a,b) -> gw[11] via cmpb.
pub tor cmpkeys { a: i64, b: i64 } -> i64
cmpkeys = idv(v: klv[@as(usize, @intCast(a))]): la
    |> idv(v: klv[@as(usize, @intCast(b))]): lb
    |> cmpb(ka: kv[@as(usize, @intCast(a))], kb: kv[@as(usize, @intCast(b))], t: 0, la, lb): r -> r

// sink — insertion-sort inner: shift occv[j] right while cmp>0;
// final insert index in gw[14].
pub tor sink { j: i64, key: i64 } -> i64
sink = if(j >= 0)
| then
    |> idv(v: occv[@as(usize, @intCast(j))]): a
    |> cmpkeys(a, b: key): _
    |> idv(v: gw[11].v): cp
    |> if(cp > 0)
        | then
            |> std/grid:stored { occv[@as(usize, @intCast(j + 1))]: occv[@as(usize, @intCast(j))] }
            |> sink(j: j - 1, key): r -> r
        | else
            |> std/grid:stored { gw[14].v: j + 1 }
            |> ret0(): _ -> 0
| else
    |> std/grid:stored { gw[14].v: 0 }
    |> ret0(): _ -> 0

// isort — insertion sort occv[1..gw[15]) by key bytes.
pub tor isort {} -> i64
isort = for(1..gw[15].v)
    ! each i |> isstep(i: @as(i64, @intCast(i))): _
    | done
    |> ret0(): _ -> 0

pub tor isstep { i: i64 } -> i64
isstep = idv(v: occv[@as(usize, @intCast(i))]): key
    |> sink(j: i - 1, key): _
    |> std/grid:stored { occv[@as(usize, @intCast(gw[14].v))]: key }
    |> ret0(): _ -> 0

// ckf — checksum fold over sorted occv[0..gw[15]); gw[16] carries ck.
pub tor ckf {} -> i64
ckf = for(0..gw[15].v)
    ! each i |> ckstep(i: @as(i64, @intCast(i))): _
    | done
    |> ret0(): _ -> 0

pub tor ckstep { i: i64 } -> i64
ckstep = idv(v: occv[@as(usize, @intCast(i))]): sl
    |> idv(v: @mod(suv[@as(usize, @intCast(sl))], 1000000007)): sm
    |> idv(v: ((i + 1) * 7 + (mnv[@as(usize, @intCast(sl))] + 1000) * 13 + (mxv[@as(usize, @intCast(sl))] + 1000) * 17 + cnv[@as(usize, @intCast(sl))] * 19 + sm)): term0
    |> idv(v: @rem(term0, 1000000007)): term
    |> idv(v: @rem(gw[16].v * 1000003 + term, 1000000007)): nc
    |> std/grid:stored { gw[16].v: nc }
    |> ret0(): _ -> 0

// ksreset — clear the 256 probe slots each round.
pub tor ksreset {} -> i64
ksreset = for(0..256)
    ! each i2 |> std/grid:stored { kv[i2]: -1 }
    | done
    |> ret0(): _ -> 0

// occcollect — gather occupied slots into occv[0..gw[15]).
pub tor occcollect {} -> i64
occcollect = for(0..256)
    ! each i2 |> if(kv[i2] != -1)
        | then
            |> std/grid:stored { occv[@as(usize, @intCast(gw[15].v))]: @as(i64, @intCast(i2)), gw[15].v: gw[15].v + 1 }
            |> ret0(): _
        | else |> ret0(): _
    | done
    |> ret0(): _ -> 0

// roundstep — one round: tweak frac, reset ks, seed parse cells,
// parseall, occ collect, isort, ckf, accumulate totrows/totck.
pub tor roundstep { rd: i64 } -> i64
roundstep = std/grid:stored { bufv[@as(usize, @intCast(st.firstdot + 1))]: @as(u8, @intCast(48 + @rem(st.origfrac + rd, 10))) }
    |> ksreset(): _
    |> std/grid:stored { gw[5].v: 0, gw[10].v: 0, gw[15].v: 0, gw[16].v: 0 }
    |> parseall(): _
    |> occcollect(): _
    |> isort(): _
    |> ckf(): _
    |> std/store:stored { st.totrows: st.totrows + gw[10].v, st.totck: @rem(st.totck * 31 + gw[16].v, 1000000007) }
    |> ret0(): _ -> 0

// rounds — the 10-round driver.
pub tor rounds {} -> i64
rounds = for(0..10)
    ! each rd |> roundstep(rd: @as(i64, @intCast(rd))): _
    | done
    |> ret0(): _ -> 0

// firstdot — scan buf for first 46; stores st.firstdot/origfrac.
pub tor firstdot { p: i64 } -> i64
firstdot = if(bufv[@as(usize, @intCast(p))] != 46)
| then |> firstdot(p: p + 1): r -> r
| else
    |> std/store:stored { st.firstdot: p, st.origfrac: @as(i64, @intCast(bufv[@as(usize, @intCast(p + 1))])) - 48 }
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
// genname fills sb/so/sl; genall fills buf (wp/rng seeded first).
|> genname(): _
|> std/grid:stored { gw[0].v: 0, gw[1].v: 135792468 }
|> genall(): _
// first_dot: first '.' (46) in buf; orig_frac = buf[first_dot+1]-48.
|> firstdot(p: 0): _
|> rounds(): _
|> std/io:print.ln("{{ st.totrows:d }}")
|> std/io:print.ln("{{ st.totck:d }}")

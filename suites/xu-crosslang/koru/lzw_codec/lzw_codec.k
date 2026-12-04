// lzw_codec — xu-crosslang port of tests/bench/lzw_codec.xu.
// Faithful shape: payload = "TOBEORNOTTOBEORTOBEORNOT#" x16 (~400B);
// 2500 rounds of lzw.encode(LSB,8) -> lzw_decode(LSB,8), total +=
// enc_len + dec_len (+ dec[0]+dec[last] on i==0). Prints total.
// Oracle: 1265119.
//
// Codec spec lifted from tests/bench/cross/lzw_codec.c (the reference
// the oracle was built against — Xu #compress/lzw LSB/8 matches it):
//   CLEAR=256 EOF=257 width 9->12 LSB-first bit pack; encode dict is
//   (prefix<<8)|lit -> code via head/keys/vals/next hash chains
//   (h=key*31 & 4095, linear via next[]); decode uses prefix/suffix
//   tables + suffix stack unwind. width grows when hi==overflow,
//   encode resets (CLEAR+memset) at hi==4095 — dead on this input
//   (400B -> ~660 max code) but implemented via clrhead anyway.
// Bit ops: <<n = *pow2(n), &0xFF=@rem(,256), >>8=@divTrunc(,256).
// tail/cnt-style shared loop state lives in std/store st; every Xu
// while-loop is a tor-param self-recursion.

import std/io
import std/grid
import std/store

std/grid:new(pay, size: 512) { b: 0[i64] }
std/grid:new(enc, size: 2048) { b: 0[i64] }
std/grid:new(dec, size: 512) { b: 0[i64] }
std/grid:new(head, size: 4096) { v: 0[i64] }
std/grid:new(ekey, size: 4096) { v: 0[i64] }
std/grid:new(eval_, size: 4096) { v: 0[i64] }
std/grid:new(enext, size: 4096) { v: 0[i64] }
std/grid:new(dpre, size: 4096) { v: 0[i64] }
std/grid:new(dsuf, size: 4096) { v: 0[i64] }
std/grid:new(dstk, size: 4096) { v: 0[i64] }
std/grid:new(p2t, size: 32) { v: 0[i64] }
std/store:new(st) {
    wp: 0[i64], i: 0[i64], olen: 0[i64], dlen: 0[i64], r: 0[i64],
    total: 0[i64], bits: 0[i64], nbits: 0[i64], width: 0[i64],
    hi: 0[i64], overflow: 0[i64], last: 0[i64], saved: 0[i64],
    lit: 0[i64], key: 0[i64], h: 0[i64], cur: 0[i64], found: 0[i64],
    idx: 0[i64], pos: 0[i64], sp: 0[i64], c: 0[i64], ec: 0[i64],
    firstb: 0[i64], pw: 0[i64], d0: 0[i64], d1: 0[i64], ci: 0[i64], dc: 0[i64], ep: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// p2fill — p2t[i] = 2^i once at startup.
pub tor p2fill { k: i64 } -> i64
p2fill = if(k < 32)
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

// flushb — drain whole bytes out of st.bits/st.nbits into enc[olen].
pub tor flushb {} -> i64
flushb = if(st.nbits >= 8)
| then
    |> std/grid:stored { enc[@as(usize, @intCast(st.olen))].b: @rem(st.bits, 256) }
    |> std/store:stored { st.olen: st.olen + 1 }
    |> std/store:stored { st.bits: @divTrunc(st.bits, 256), st.nbits: st.nbits - 8 }
    |> flushb(): q -> q
| else -> 0

// emitl — emit_lsb: bits |= code << nbits; nbits += width; flush bytes.
pub tor emitl { code: i64 } -> i64
emitl = idv(v: p2t[@as(usize, @intCast(st.nbits))].v): pw
    |> std/store:stored { st.bits: st.bits + code * pw, st.nbits: st.nbits + st.width }
    |> flushb(): _
    |> ret0(): _ -> 0

// clrhead — memset head[] (encode dict reset; also per-encode clear).
pub tor clrhead { k: i64 } -> i64
clrhead = if(k < 4096)
| then
    |> std/grid:stored { head[@as(usize, @intCast(k))].v: 0 }
    |> clrhead(k: k + 1): q -> q
| else -> 0

// probe — hash-chain lookup for key; produces entry idx or -1.
pub tor probe { key: i64, h: i64, raw: i64 } -> i64
probe = if(@divTrunc(raw, 8192) == st.ep)
| then
    |> idv(v: @rem(raw, 8192) - 1): idx
    |> if(ekey[@as(usize, @intCast(idx))].v == key)
        | then -> idx
        | else
            |> idv(v: enext[@as(usize, @intCast(idx))].v): nc
            |> probe(key, h, raw: nc): q -> q
| else -> -1

// encstep — one encode-loop iteration at src[i]; self-recurses.
pub tor encstep {} -> i64
encstep = if(st.i < 400)
| then
    |> idv(v: pay[@as(usize, @intCast(st.i))].b): lit
    |> std/store:stored { st.lit: lit }
    |> idv(v: st.saved * 256 + lit): key
    |> std/store:stored { st.key: key }
    |> idv(v: @rem(key * 31, 4096)): h
    |> std/store:stored { st.h: h }
    |> idv(v: head[@as(usize, @intCast(h))].v): cur
    |> probe(key, h, raw: cur): found
    |> std/store:stored { st.found: found }
    |> if(st.found >= 0)
        | then
            |> idv(v: eval_[@as(usize, @intCast(found))].v): sv
            |> std/store:stored { st.saved: sv, st.i: st.i + 1 }
            |> encstep(): q -> q
        | else
            |> emitl(code: st.saved): _
            |> std/store:stored { st.saved: lit, st.i: st.i + 1 }
            |> std/store:stored { st.hi: st.hi + 1 }
            |> if(st.hi == st.overflow)
                | then
                    |> std/store:stored { st.width: st.width + 1, st.overflow: st.overflow * 2 }
                    |> encins(): q -> q
                | else
                    |> encins(): q -> q
| else -> 0

// encins — insert (key -> ++hi) unless hi hit MAX_CODE (reset path).
pub tor encins {} -> i64
encins = if(st.hi == 4095)
| then
    |> emitl(code: 256): _
    |> std/store:stored { st.width: 9, st.hi: 257, st.overflow: 512 }
    |> clrhead(k: 0): _
    |> std/store:stored { st.ci: 0 }
    |> encstep(): q -> q
| else
    |> std/grid:stored { ekey[@as(usize, @intCast(st.ci))].v: st.key }
    |> std/grid:stored { eval_[@as(usize, @intCast(st.ci))].v: st.hi }
    |> std/grid:stored { enext[@as(usize, @intCast(st.ci))].v: head[@as(usize, @intCast(st.h))].v }
    |> std/grid:stored { head[@as(usize, @intCast(st.h))].v: st.ep * 8192 + st.ci + 1 }
    |> std/store:stored { st.ci: st.ci + 1 }
    |> encstep(): q -> q

// encfinish — after loop: emit saved, hi++ width-check, emit EOF, flush.
pub tor encfinish {} -> i64
encfinish = emitl(code: st.saved): _
    |> std/store:stored { st.hi: st.hi + 1 }
    |> if(st.hi == st.overflow)
        | then
            |> std/store:stored { st.width: st.width + 1, st.overflow: st.overflow * 2 }
            |> encfin2(): q -> q
        | else
            |> encfin2(): q -> q

pub tor encfin2 {} -> i64
encfin2 = if(st.saved != 65535)
| then -> 0
| else -> 0

// ---- decode ----
// dgetbits — ensure nbits >= width by pulling src bytes (pos<src_len).
pub tor dgetbits {} -> i64
dgetbits = if(st.nbits < st.width and st.pos < st.olen)
| then
    |> idv(v: p2t[@as(usize, @intCast(st.nbits))].v): pw
    |> idv(v: enc[@as(usize, @intCast(st.pos))].b): by
    |> std/store:stored { st.bits: st.bits + by * pw, st.nbits: st.nbits + 8, st.pos: st.pos + 1 }
    |> dgetbits(): q -> q
| else -> 0

// dunwind — pop suffix stack into dec[dlen..] reversed; returns firstb.
pub tor dunwind { c: i64 } -> i64
dunwind = if(c >= 256)
| then
    |> std/grid:stored { dstk[@as(usize, @intCast(st.sp))].v: dsuf[@as(usize, @intCast(c))].v }
    |> std/store:stored { st.sp: st.sp + 1, st.c: dpre[@as(usize, @intCast(c))].v }
    |> dunwind(st.c): q -> q
| else
    |> std/grid:stored { dstk[@as(usize, @intCast(st.sp))].v: c }
    |> std/store:stored { st.sp: st.sp + 1, st.c: c }
    |> std/store:stored { st.firstb: c }
    |> dunemit(): _
    |> ret0(): _ -> st.firstb

// dunemit — pop stack into dec[] until empty.
pub tor dunemit {} -> i64
dunemit = if(st.sp > 0)
| then
    |> std/store:stored { st.sp: st.sp - 1 }
    |> std/grid:stored { dec[@as(usize, @intCast(st.dlen))].b: dstk[@as(usize, @intCast(st.sp))].v }
    |> std/store:stored { st.dlen: st.dlen + 1 }
    |> dunemit(): q -> q
| else -> 0

// decstep — one decode iteration; loops until EOF code.
pub tor decstep {} -> i64
decstep = dgetbits(): _
    |> idv(v: p2t[@as(usize, @intCast(st.width))].v): pw
    |> idv(v: @rem(st.bits, pw)): code
    |> std/store:stored { st.dc: code }
    |> std/store:stored { st.bits: @divTrunc(st.bits, pw), st.nbits: st.nbits - st.width }
    |> if(code == 257)
        | then -> 0
        | else
            |> if(code == 256)
                | then
                    |> std/store:stored { st.width: 9, st.hi: 257, st.overflow: 512, st.last: 65535 }
                    |> decstep(): q -> q
                | else
                    |> if(code < 256)
                        | then
                            |> std/grid:stored { dec[@as(usize, @intCast(st.dlen))].b: code }
                            |> std/store:stored { st.dlen: st.dlen + 1 }
                            |> if(st.last != 65535)
                                | then
                                    |> std/grid:stored { dsuf[@as(usize, @intCast(st.hi))].v: code, dpre[@as(usize, @intCast(st.hi))].v: st.last }
                                    |> declast(): q -> q
                                | else
                                    |> declast(): q -> q
                        | else
                            |> if(code == st.hi and st.last != 65535)
                                | then
                                    |> std/store:stored { st.c: st.last }
                                    |> dkwk(): q -> q
                                | else
                                    |> dunwind(c: code): fb
                                    |> std/store:stored { st.firstb: fb }
                                    |> if(st.last != 65535)
                                        | then
                                            |> std/grid:stored { dsuf[@as(usize, @intCast(st.hi))].v: fb, dpre[@as(usize, @intCast(st.hi))].v: st.last }
                                            |> declast(): q -> q
                                        | else
                                            |> declast(): q -> q

// dkwk — code==hi&&last valid: push root-of-last then unwind last.
pub tor dkwk {} -> i64
dkwk = idv(v: st.last): cl
    |> dkwkroot(c: cl): root
    |> std/grid:stored { dstk[@as(usize, @intCast(st.sp))].v: root }
    |> std/store:stored { st.sp: st.sp + 1 }
    |> dunwind2(c: st.last): fb
    |> std/store:stored { st.firstb: fb }
    |> if(st.last != 65535)
        | then
            |> std/grid:stored { dsuf[@as(usize, @intCast(st.hi))].v: fb, dpre[@as(usize, @intCast(st.hi))].v: st.last }
            |> declast(): q -> q
        | else
            |> declast(): q -> q

// dkwkroot — walk prefix chain to root byte (<256).
pub tor dkwkroot { c: i64 } -> i64
dkwkroot = if(c >= 256)
| then
    |> dkwkroot(c: dpre[@as(usize, @intCast(c))].v): q -> q
| else -> c

// dunwind2 — same as dunwind but does NOT touch firstb store twice;
// returns root byte for dict first_byte.
pub tor dunwind2 { c: i64 } -> i64
dunwind2 = if(c >= 256)
| then
    |> std/grid:stored { dstk[@as(usize, @intCast(st.sp))].v: dsuf[@as(usize, @intCast(c))].v }
    |> std/store:stored { st.sp: st.sp + 1, st.c: dpre[@as(usize, @intCast(c))].v }
    |> dunwind2(st.c): q -> q
| else
    |> std/grid:stored { dstk[@as(usize, @intCast(st.sp))].v: c }
    |> std/store:stored { st.sp: st.sp + 1, st.c: c }
    |> dunemit(): _
    |> ret0(): _ -> c

// declast — last=code; hi++; width/overflow bookkeeping; loop.
pub tor declast {} -> i64
declast = std/store:stored { st.last: st.dc }
    |> std/store:stored { st.hi: st.hi + 1 }
    |> if(st.hi >= st.overflow)
        | then
            |> if(st.width == 12)
                | then
                    |> std/store:stored { st.last: 65535, st.hi: st.hi - 1 }
                    |> decstep(): q -> q
                | else
                    |> std/store:stored { st.width: st.width + 1, st.overflow: st.overflow * 2 }
                    |> decstep(): q -> q
        | else
            |> decstep(): q -> q

// ---- payload fill: base x16 ----
pub tor payfill { k: i64 } -> i64
payfill = if(k < 16)
| then
    |> paylit(d: 0): _
    |> payfill(k: k + 1): q -> q
| else -> 0

pub tor paylit { d: i64 } -> i64
paylit = for("TOBEORNOTTOBEORTOBEORNOT#")
    ! each ch
        |> std/grid:stored { pay[@as(usize, @intCast(st.wp))].b: @as(i64, @intCast(ch)) }
        |> std/store:stored { st.wp: st.wp + 1 }
    | done
    |> ret0(): _ -> 0

// ---- driver ----
pub tor rounds { k: i64 } -> i64
rounds = if(k < 2500)
| then
    |> std/store:stored { st.ep: st.ep + 1, st.i: 1, st.saved: pay[0].b, st.width: 9, st.hi: 257, st.overflow: 512, st.bits: 0, st.nbits: 0, st.olen: 0, st.ci: 0 }
    |> emitl(code: 256): _
    |> encstep(): _
    |> emitl(code: st.saved): _
    |> std/store:stored { st.hi: st.hi + 1 }
    |> if(st.hi == st.overflow)
        | then
            |> std/store:stored { st.width: st.width + 1, st.overflow: st.overflow * 2 }
            |> encfin3(): q -> q
        | else
            |> encfin3(): q -> q
| else -> 0

// encfin3 — emit EOF + final partial byte; then decode.
pub tor encfin3 {} -> i64
encfin3 = emitl(code: 257): _
    |> if(st.nbits > 0)
        | then
            |> std/grid:stored { enc[@as(usize, @intCast(st.olen))].b: @rem(st.bits, 256) }
            |> std/store:stored { st.olen: st.olen + 1, st.bits: 0, st.nbits: 0 }
            |> decgo(): q -> q
        | else
            |> decgo(): q -> q

// decgo — decode enc[0..olen) into dec[], accumulate total.
pub tor decgo {} -> i64
decgo = std/store:stored { st.width: 9, st.hi: 257, st.overflow: 512, st.last: 65535, st.bits: 0, st.nbits: 0, st.pos: 0, st.sp: 0, st.dlen: 0, st.c: 0 }
    |> decstep(): _
    |> if(st.r == 0)
        | then
            |> idv(v: st.total + st.olen + st.dlen + dec[0].b + dec[@as(usize, @intCast(st.dlen - 1))].b): t2
            |> std/store:stored { st.total: t2 }
            |> rounds(k: st.r + 1): q -> q
        | else
            |> idv(v: st.total + st.olen + st.dlen): t2
            |> std/store:stored { st.total: t2 }
            |> rounds(k: st.r + 1): q -> q

// ---- main ----
p2fill(k: 0): _
|> payfill(k: 0): _
|> std/store:stored { st.r: 0, st.total: 0 }
|> rounds(k: 0): _
|> std/io:print.ln("{{ st.total:d }}")

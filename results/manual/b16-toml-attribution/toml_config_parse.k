import std/io
import std/grid
import std/store

std/grid:new(doc, size: 40000) { v: 0[i64] }
std/grid:new(dig, size: 16) { v: 0[i64] }

std/store:new(st) {
    dn: 0[i64], pv: 0[i64], pn: 0[i64], pos: 0[i64],
    sec: 0[i64], kh: 0[i64], ent: 0[i64], rck: 0[i64],
    tot: 0[i64], ck: 0[i64], rnd: 0[i64], tmp: 0[i64], tmp2: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// pushb — doc[dn]=b; dn++
pub tor pushb { b: i64 } -> i64
pushb = std/grid:stored { doc[@as(usize, @intCast(st.dn))].v: b }
    |> std/store:stored { st.dn: st.dn + 1 }
    |> ret0(): _ -> 0

// pushint — decimal: fill dig[] backwards then emit reversed
pub tor pushint { v0: i64 } -> i64
pushint = if(v0 == 0)
| then
    |> pushb(b: 48): _
    |> ret0(): _ -> 0
| else
    |> idv(v: v0): x
    |> pintdig(x, k: 0): _
    |> pintrev(k: st.tmp2): _
    |> ret0(): _ -> 0

// pintdig — dig[k]=48+digit, recurse; st.tmp2 = count at end
pub tor pintdig { x: i64, k: i64 } -> i64
pintdig = if(x <= 0)
| then
    |> std/store:stored { st.tmp2: k }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { dig[@as(usize, @intCast(k))].v: 48 + @rem(x, 10) }
    |> pintdig(x: @divTrunc(x, 10), k: k + 1): q -> q

// pintrev — emit dig[k-1..0]
pub tor pintrev { k: i64 } -> i64
pintrev = if(k <= 0)
| then -> 0
| else
    |> pushb(b: dig[@as(usize, @intCast(k - 1))].v): _
    |> pintrev(k: k - 1): q -> q

// push2d — exactly two digits (v<100): tens then ones
pub tor push2d { v: i64 } -> i64
push2d = pushb(b: 48 + @divTrunc(v, 10)): _
    |> pushb(b: 48 + @rem(v, 10))

pub tor lit0 {} -> i64
lit0 = for("# Auto-generated microservice configuration\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit1 {} -> i64
lit1 = for("\n[svc_")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit2 {} -> i64
lit2 = for("]\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit3 {} -> i64
lit3 = for("name = \"worker-")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit4 {} -> i64
lit4 = for("\\tprod\\n\\\"v")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit5 {} -> i64
lit5 = for("\\\"\" # inline comment\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit6 {} -> i64
lit6 = for("port = ")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit7 {} -> i64
lit7 = for("max_conn = ")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit8 {} -> i64
lit8 = for("timeout_ms = -")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit9 {} -> i64
lit9 = for("timeout_ms = ")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit10 {} -> i64
lit10 = for("retries = [")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit11 {} -> i64
lit11 = for(", ")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit12 {} -> i64
lit12 = for("enabled = true\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit13 {} -> i64
lit13 = for("enabled = false\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit14 {} -> i64
lit14 = for("endpoints = [\"/v1/s")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit15 {} -> i64
lit15 = for("\", \"/health\\t")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

pub tor lit16 {} -> i64
lit16 = for("\", \"/metrics\"]\n")
    ! each ch
        |> pushb(b: @as(i64, @intCast(ch))): _
    | done
    |> ret0(): _ -> 0

// ================= doc generation =================
// gensvc — emit one [svc_NN] block; s in 0..47
pub tor gensvc { s: i64 } -> i64
gensvc = lit1(): _
    |> push2d(v: s): _
    |> lit2(): _
    |> lit3(): _
    |> push2d(v: s): _
    |> lit4(): _
    |> pushint(v0: @rem(s, 5)): _
    |> lit5(): _
    |> lit6(): _
    |> pushint(v0: 8000 + s * 10): _
    |> pushb(b: 10): _
    |> lit7(): _
    |> pushint(v0: 1000 + @rem(s, 7) * 500): _
    |> pushb(b: 95): _
    |> pushint(v0: 100 + s): _
    |> pushb(b: 10): _
    |> ensel(s): _
    |> tensel(s): _
    |> lit10(): _
    |> pushint(v0: 1 + @rem(s, 3)): _
    |> lit11(): _
    |> pushint(v0: 2 + @rem(s, 5)): _
    |> lit11(): _
    |> pushint(v0: 4 + @rem(s, 7)): _
    |> lit11(): _
    |> pushint(v0: 8 + @rem(s, 11)): _
    |> lit2(): _
    |> lit14(): _
    |> pushint(v0: s): _
    |> lit15(): _
    |> pushint(v0: s): _
    |> lit16(): _
    |> ret0(): _ -> 0

// ensel — enabled = true/false by s&1
pub tor ensel { s: i64 } -> i64
ensel = if(@rem(s, 2) == 0)
| then
    |> lit12(): _
    |> ret0(): _ -> 0
| else
    |> lit13(): _
    |> ret0(): _ -> 0

// tensel — timeout_ms negative/positive by s%9
pub tor tensel { s: i64 } -> i64
tensel = if(@rem(s, 9) == 0)
| then
    |> lit8(): _
    |> pushint(v0: 50 + s * 3): _
    |> pushb(b: 10): _
    |> ret0(): _ -> 0
| else
    |> lit9(): _
    |> pushint(v0: 250 + s * 15): _
    |> pushb(b: 10): _
    |> ret0(): _ -> 0

// gendoc — header + 48 service blocks
pub tor gendoc {} -> i64
gendoc = lit0(): _
    |> forgen(): _
    |> ret0(): _ -> 0

pub tor forgen {} -> i64
forgen = for(0..48)
    ! each s
        |> idv(v: @as(i64, @intCast(s))): sv
        |> gensvc(s: sv): _
    | done
    |> ret0(): _ -> 0

// ================= parse phase =================
// parseval — TOML value at doc[pos]; st.pv=val, st.pn=next pos
pub tor parseval { p: i64 } -> i64
parseval = if(p >= st.dn)
| then
    |> std/store:stored { st.pv: 0, st.pn: p }
    |> ret0(): _ -> 0
| else
    |> if(doc[@as(usize, @intCast(p))].v == 34)
        | then
            |> pstr(p: p + 1): _
            |> ret0(): _ -> 0
        | else
            |> if(doc[@as(usize, @intCast(p))].v == 91)
                | then
                    |> parr(p: p + 1): _
                    |> ret0(): _ -> 0
                | else
                    |> if(doc[@as(usize, @intCast(p))].v == 116)
                        | then
                            |> std/store:stored { st.pv: 1, st.pn: p + 4 }
                            |> ret0(): _ -> 0
                        | else
                            |> if(doc[@as(usize, @intCast(p))].v == 102)
                                | then
                                    |> std/store:stored { st.pv: 0, st.pn: p + 5 }
                                    |> ret0(): _ -> 0
                                | else
                                    |> pnum(p): _
                                    |> ret0(): _ -> 0

// pstr — string hash from p (after opening quote); st.pv/pn
pub tor pstr { p: i64 } -> i64
pstr = pstrw(p, vh: 17): _
    |> ret0(): _ -> 0

// pstrw — walk until closing quote; escape-aware
pub tor pstrw { p: i64, vh: i64 } -> i64
pstrw = if(p >= st.dn or doc[@as(usize, @intCast(p))].v == 34)
| then
    |> idv(v: p + @intFromBool(p < st.dn)): np
    |> std/store:stored { st.pv: vh, st.pn: np }
    |> ret0(): _ -> 0
| else
    |> pch(p, vh): q -> q

// pch — decode one char (escape-aware), hash, continue
pub tor pch { p: i64, vh: i64 } -> i64
pch = idv(v: doc[@as(usize, @intCast(p))].v): b
    |> if(b == 92 and p + 1 < st.dn)
        | then
            |> escmap(e: doc[@as(usize, @intCast(p + 1))].v, p: p + 2, vh): _
            |> ret0(): _ -> 0
        | else
            |> pcont(ch: b, p: p + 1, vh): _
            |> ret0(): _ -> 0

// escmap — map escape letter to decoded char
pub tor escmap { e: i64, p: i64, vh: i64 } -> i64
escmap = if(e == 110)
| then
    |> pcont(ch: 10, p, vh): _
    |> ret0(): _ -> 0
| else
    |> if(e == 116)
        | then
            |> pcont(ch: 9, p, vh): _
            |> ret0(): _ -> 0
        | else
            |> if(e == 34)
                | then
                    |> pcont(ch: 34, p, vh): _
                    |> ret0(): _ -> 0
                | else
                    |> if(e == 92)
                        | then
                            |> pcont(ch: 92, p, vh): _
                            |> ret0(): _ -> 0
                        | else
                            |> pcont(ch: e, p, vh): _
                            |> ret0(): _ -> 0

// pcont — hash decoded char, continue pstrw
pub tor pcont { ch: i64, p: i64, vh: i64 } -> i64
pcont = idv(v: @rem(vh * 131 + ch, 1000000007)): nvh
    |> pstrw(p, vh: nvh): q -> q

// parr — array value: skip ws/comma, recurse parseval per elem, ']' ends
pub tor parr { p: i64 } -> i64
parr = parrgo(p, ah: 29): _
    |> ret0(): _ -> 0

// parrgo — skip ws/comma, ']'-check, else parseval elem, recurse
pub tor parrgo { p: i64, ah: i64 } -> i64
parrgo = if(p >= st.dn)
| then
    |> std/store:stored { st.pv: ah, st.pn: p }
    |> ret0(): _ -> 0
| else
    |> parrstep(p, ah): q -> q

pub tor parrstep { p: i64, ah: i64 } -> i64
parrstep = idv(v: doc[@as(usize, @intCast(p))].v): b
    |> if(b == 32 or b == 9 or b == 44)
        | then
            |> parrgo(p: p + 1, ah): q -> q
        | else
            |> if(b == 93)
                | then
                    |> std/store:stored { st.pv: ah, st.pn: p + 1 }
                    |> ret0(): _ -> 0
                | else
                    |> parseval(p): _
                    |> parrgo(p: st.pn, ah: @rem(ah * 257 + st.pv, 1000000007)): q -> q

// pnum — integer: optional '-', digits+'_', mod normalize
pub tor pnum { p: i64 } -> i64
pnum = idv(v: doc[@as(usize, @intCast(p))].v): b
    |> if(b == 45)
        | then
            |> pnumdig(p: p + 1, neg: 1, v: 0): _
            |> ret0(): _ -> 0
        | else
            |> pnumdig(p, neg: 0, v: 0): _
            |> ret0(): _ -> 0

// pnumdig — accumulate digits (skip '_'), recurse
pub tor pnumdig { p: i64, neg: i64, v: i64 } -> i64
pnumdig = if(p >= st.dn)
| then
    |> pnumfin(p, neg, v): _
    |> ret0(): _ -> 0
| else
    |> idv(v: doc[@as(usize, @intCast(p))].v): b
    |> if((b >= 48 and b <= 57) or b == 95)
        | then
            |> if(b != 95)
                | then
                    |> pnumdig(p: p + 1, neg, v: v * 10 + b - 48): q -> q
                | else
                    |> pnumdig(p: p + 1, neg, v): q -> q
        | else
            |> pnumfin(p, neg, v): _
            |> ret0(): _ -> 0

// pnumfin — apply sign, mod, store pv/pn
pub tor pnumfin { p: i64, neg: i64, v: i64 } -> i64
pnumfin = idv(v: v * (1 - neg * 2)): sv
    |> idv(v: @rem(sv, 1000000007)): mv
    |> idv(v: @rem(mv + 1000000007, 1000000007)): fv
    |> std/store:stored { st.pv: fv, st.pn: p }
    |> ret0(): _ -> 0

// ================= doc scan (per round) =================
// parseone — one full doc scan for round st.rnd; updates st.ent/st.rck
pub tor parseone {} -> i64
parseone = std/store:stored { st.pos: 0, st.sec: 0, st.ent: 0, st.rck: 0 }
    |> ps(pos: 0): _
    |> ret0(): _ -> 0

// ps — scan loop at pos; self-recursion until pos>=dn
pub tor ps { pos: i64 } -> i64
ps = psws(pos): _
    |> ret0(): _ -> 0

// psws — skip SP/TAB/LF/CR
pub tor psws { pos: i64 } -> i64
psws = if(pos >= st.dn)
| then
    |> ret0(): _ -> 0
| else
    |> idv(v: doc[@as(usize, @intCast(pos))].v): b
    |> if(b == 32 or b == 9 or b == 10 or b == 13)
        | then
            |> psws(pos: pos + 1): q -> q
        | else
            |> psstep(pos): _
            |> ret0(): _ -> 0

// psstep — dispatch on current byte: '#', '[', or key
pub tor psstep { pos: i64 } -> i64
psstep = idv(v: doc[@as(usize, @intCast(pos))].v): b
    |> if(b == 35)
        | then
            |> skipline(pos): _
            |> ps(st.pos): q -> q
        | else
            |> if(b == 91)
                | then
                    |> secparse(pos: pos + 1): _
                    |> ps(st.pos): q -> q
                | else
                    |> keyparse(pos): _
                    |> ps(st.pos): q -> q

// skipline — advance st.pos past next LF
pub tor skipline { pos: i64 } -> i64
skipline = if(pos >= st.dn or doc[@as(usize, @intCast(pos))].v == 10)
| then
    |> std/store:stored { st.pos: pos + @intFromBool(pos < st.dn) }
    |> ret0(): _ -> 0
| else
    |> skipline(pos: pos + 1): q -> q

// secparse — hash until ']', then skip to EOL; st.sec = section hash
pub tor secparse { pos: i64 } -> i64
secparse = secw(pos, sh: 0): _
    |> ret0(): _ -> 0

pub tor secw { pos: i64, sh: i64 } -> i64
secw = if(pos >= st.dn or doc[@as(usize, @intCast(pos))].v == 93)
| then
    |> idv(v: sh): fsh
    |> skipline2(pos: pos + @intFromBool(pos < st.dn)): _
    |> std/store:stored { st.sec: fsh }
    |> ret0(): _ -> 0
| else
    |> idv(v: @rem(sh * 131 + doc[@as(usize, @intCast(pos))].v, 1000000007)): nsh
    |> secw(pos: pos + 1, sh: nsh): q -> q

// skipline2 — like skipline but returns via st.pos (pos param is st.pos base)
pub tor skipline2 { pos: i64 } -> i64
skipline2 = if(pos >= st.dn or doc[@as(usize, @intCast(pos))].v == 10)
| then
    |> std/store:stored { st.pos: pos + @intFromBool(pos < st.dn) }
    |> ret0(): _ -> 0
| else
    |> skipline2(pos: pos + 1): q -> q

// keyparse — kh=sec, scan key bytes until =/sp/tab/nl, then parseval
pub tor keyparse { pos: i64 } -> i64
keyparse = keyw(pos, kh: st.sec): _
    |> ret0(): _ -> 0

pub tor keyw { pos: i64, kh: i64 } -> i64
keyw = if(pos >= st.dn)
| then
    |> pnumfin(p: pos, neg: 0, v: 0): _
    |> ret0(): _ -> 0
| else
    |> idv(v: doc[@as(usize, @intCast(pos))].v): b
    |> if(b == 61 or b == 32 or b == 9 or b == 10)
        | then
            |> keyeq(pos, kh): _
            |> ret0(): _ -> 0
        | else
            |> keyw(pos: pos + 1, kh: @rem(kh * 131 + b, 1000000007)): q -> q

// keyeq — st.tmp=kh; skip sp/tab; optional '='; skip sp/tab; parseval; account; continue
pub tor keyeq { pos: i64, kh: i64 } -> i64
keyeq = std/store:stored { st.tmp: kh, st.pos: pos }
    |> ksp(): _
    |> keq(): _
    |> ksp(): _
    |> parseval(p: st.pos): _
    |> idv(v: st.pn): np
    |> std/store:stored { st.pos: np }
    |> kl(): _
    |> keyfin(): _
    |> ps(st.pos): q -> q

// ksp — skip SP/TAB from st.pos
pub tor ksp {} -> i64
ksp = if(st.pos < st.dn and (doc[@as(usize, @intCast(st.pos))].v == 32 or doc[@as(usize, @intCast(st.pos))].v == 9))
| then
    |> std/store:stored { st.pos: st.pos + 1 }
    |> ksp(): q -> q
| else -> 0

// keq — consume '=' if present
pub tor keq {} -> i64
keq = if(st.pos < st.dn and doc[@as(usize, @intCast(st.pos))].v == 61)
| then
    |> std/store:stored { st.pos: st.pos + 1 }
    |> ret0(): _ -> 0
| else -> 0

// kl — skip to LF (past it)
pub tor kl {} -> i64
kl = if(st.pos >= st.dn or doc[@as(usize, @intCast(st.pos))].v == 10)
| then
    |> std/store:stored { st.pos: st.pos + @intFromBool(st.pos < st.dn) }
    |> ret0(): _ -> 0
| else
    |> std/store:stored { st.pos: st.pos + 1 }
    |> kl(): q -> q

// keyfin — entries++, rck fold
pub tor keyfin {} -> i64
keyfin = std/store:stored { st.ent: st.ent + 1 }
    |> idv(v: @rem(st.rck * 31 + @rem(st.tmp * 7 + st.pv + st.rnd, 1000000007), 1000000007)): nr
    |> std/store:stored { st.rck: nr }
    |> ret0(): _ -> 0

// parseall — 1000 rounds
pub tor parseall {} -> i64
parseall = for(0..1000)
    ! each t
        |> std/store:stored { st.rnd: @as(i64, @intCast(t)) }
        |> parseone(): _
        |> std/store:stored { st.tot: st.tot + st.ent, st.ck: @rem(st.ck * 37 + st.rck, 1000000007) }
    | done
    |> ret0(): _ -> 0

// ================= main =================
ret0(): _
|> std/store:stored { st.dn: 0 }
|> gendoc(): _
|> parseall(): _
|> std/io:print.ln("{{ st.tot:d }}")
|> std/io:print.ln("{{ st.ck:d }}")

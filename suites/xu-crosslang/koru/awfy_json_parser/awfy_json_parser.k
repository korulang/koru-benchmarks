// awfy_json_parser — xu-crosslang port of tests/bench/awfy_json_parser.xu.
// Faithful shape: build_json_payload emits a fixed JSON doc (~6KB) into
// buf[] via push_str literals + push_int; 400 rounds tweak the "id"
// digits at buf[14..17] (v=1000+r), fresh-parse into an arena DOM
// (kind/val/first_child/next_sib parallel i64 grids, nnodes counter),
// tot_nodes += nnodes, tot_hash = (tot_hash + walk(root)) % 1e9+7.
// Oracle: 329600 / 588731237.
//
// Parser mapping (Xu -> Koru):
//   skip_ws        -> skipws tor (self-recursion on ws byte)
//   parse_string_hash -> pstrhashl{h} tor (pos assumed past '"'; folds
//                       h*131+c, escape +256; produces h at closing '"')
//   parse_number_hash -> pnumint/pnumdot/pnumfrac/pnumexp/pnumexpsign/
//                       pnumexpnum phase tors (h threaded as param)
//   new_node       -> newnode{k,v} (arena append, returns idx)
//   parse_val      -> parseval (skipws + c dispatch; '{'->objloop,
//                     '['->arrloop, '"'->string node, t/f/n literals,
//                     else number node kind3)
//   member/elem loops -> objloop{node}/arrloop{node} self-recursion;
//                     sibling link via link{node,child} (fc vs ns by
//                     st.tail==-1); objdone/arrdone fold val+cnt
//   walk           -> walk{u} + walkch{h,ch} sibling-chain recursion
// Mid-chain if-steps are arm-terminal only, so every conditional
// (sign, '.', 'e', escape, link, ','-vs-'}'/']') lives in if-led tors
// tail-called from arms — same discipline as csv_aggregate.

import std/io
import std/grid
import std/store

std/grid:new(buf, size: 16384) { b: 0[i64] }
std/grid:new(dg, size: 16) { v: 0[i64] }
std/grid:new(kind, size: 2048) { v: 0[i64] }
std/grid:new(val, size: 2048) { v: 0[i64] }
std/grid:new(fc, size: 2048) { v: 0[i64] }
std/grid:new(ns, size: 2048) { v: 0[i64] }
std/store:new(st) {
    pos: 0[i64], n: 0[i64], nnodes: 0[i64], wp: 0[i64],
    tail: 0[i64], cnt: 0[i64],
    v0: 0[i64], v1: 0[i64], v2: 0[i64], v3: 0[i64],
    dcnt: 0[i64], tn: 0[i64], th: 0[i64]
}

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

// ---- payload emit helpers ----
// pushch — one byte into buf[wp], wp++.
pub tor pushch { c: i64 } -> i64
pushch = std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: c }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> ret0(): _ -> 0

// digw2 — collect decimal digits of w into dg[dc..] (least-first);
// w==0&&dc==0 seeds dg[0]='0' and returns 1 so revp2 always emits.
pub tor digw2 { w: i64, dc: i64 } -> i64
digw2 = if(w > 0)
| then
    |> std/grid:stored { dg[@as(usize, @intCast(dc))].v: 48 + @rem(w, 10) }
    |> digw2(w: @divTrunc(w, 10), dc: dc + 1): q -> q
| else
    |> if(dc == 0)
        | then
            |> std/grid:stored { dg[0].v: 48 }
            |> ret0(): _ -> 1
        | else -> dc

// revp2 — emit dg[dc-1..0] (most-first) as ASCII into buf.
pub tor revp2 { dc: i64 } -> i64
revp2 = if(dc > 0)
| then
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: dg[@as(usize, @intCast(dc - 1))].v }
    |> std/store:stored { st.wp: st.wp + 1 }
    |> revp2(dc: dc - 1): q -> q
| else -> 0

// pushdig — integer digits of st.av-source av (>=0) into buf.
pub tor pushdig { av: i64 } -> i64
pushdig = digw2(w: av, dc: 0): dc0
    |> std/store:stored { st.dcnt: dc0 }
    |> revp2(dc: st.dcnt): _
    |> ret0(): _ -> 0

// pushint — Xu push_int: '-' for negatives, digits, '0' for zero.
pub tor pushint { v: i64 } -> i64
pushint = if(v < 0)
| then
    |> pushch(c: 45): _
    |> pushdig(av: 0 - v): q -> q
| else
    |> pushdig(av: v): q -> q

// pushlitN — fixed-string emitters (for-string can't sit mid-chain as
// a |> step; each lives as a for-bodied tor called with dummy param).
pub tor pushlit1 { d: i64 } -> i64
pushlit1 = for("{\"id\":")
    ! each ch
        |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: @as(i64, @intCast(ch)) }
        |> std/store:stored { st.wp: st.wp + 1 }
    | done
    |> ret0(): _ -> 0

pub tor pushlit2 { d: i64 } -> i64
pushlit2 = for(",\"name\":\"item_")
    ! each ch
        |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: @as(i64, @intCast(ch)) }
        |> std/store:stored { st.wp: st.wp + 1 }
    | done
    |> ret0(): _ -> 0

pub tor pushlit3 { d: i64 } -> i64
pushlit3 = for(",\"ok\":true,\"err\":null,\"vals\":[")
    ! each ch
        |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: @as(i64, @intCast(ch)) }
        |> std/store:stored { st.wp: st.wp + 1 }
    | done
    |> ret0(): _ -> 0

pub tor pushlit4 { d: i64 } -> i64
pushlit4 = for(",\"ok\":false,\"err\":null,\"vals\":[")
    ! each ch
        |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: @as(i64, @intCast(ch)) }
        |> std/store:stored { st.wp: st.wp + 1 }
    | done
    |> ret0(): _ -> 0

// ---- parser primitives ----
// skipws — advance st.pos past ' ' '\t' '\n' '\r'.
pub tor skipws {} -> i64
skipws = if(st.pos < st.n and (buf[@as(usize, @intCast(st.pos))].b == 32 or buf[@as(usize, @intCast(st.pos))].b == 9 or buf[@as(usize, @intCast(st.pos))].b == 10 or buf[@as(usize, @intCast(st.pos))].b == 13))
| then
    |> std/store:stored { st.pos: st.pos + 1 }
    |> skipws(): q -> q
| else -> 0

// pstrhashl — string content hash; pos assumed just past opening '"'.
// Produces h when c=='"' consumed (pos now past it).
pub tor pstrhashl { h: i64 } -> i64
pstrhashl = if(st.pos < st.n)
| then
    |> idv(v: buf[@as(usize, @intCast(st.pos))].b): c
    |> std/store:stored { st.pos: st.pos + 1 }
    |> if(c == 34)
        | then -> h
        | else
            |> if(c == 92 and st.pos < st.n)
                | then
                    |> idv(v: buf[@as(usize, @intCast(st.pos))].b): ec
                    |> std/store:stored { st.pos: st.pos + 1 }
                    |> idv(v: @rem(h * 131 + ec + 256, 1000000007)): h2
                    |> pstrhashl(h: h2): q -> q
                | else
                    |> idv(v: @rem(h * 131 + c, 1000000007)): h2
                    |> pstrhashl(h: h2): q -> q
| else -> h

// ---- number hash phases (h threaded; each phase tail-calls next) ----
// pnumint — integer digits; exits to pnumdot on non-digit.
pub tor pnumint { h: i64 } -> i64
pnumint = if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b >= 48 and buf[@as(usize, @intCast(st.pos))].b <= 57)
| then
    |> idv(v: @rem(h * 131 + buf[@as(usize, @intCast(st.pos))].b, 1000000007)): h2
    |> std/store:stored { st.pos: st.pos + 1 }
    |> pnumint(h: h2): q -> q
| else
    |> pnumdot(h): q -> q

// pnumdot — '.' -> fold 46, frac digits; else exp check.
pub tor pnumdot { h: i64 } -> i64
pnumdot = if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b == 46)
| then
    |> idv(v: @rem(h * 131 + 46, 1000000007)): h2
    |> std/store:stored { st.pos: st.pos + 1 }
    |> pnumfrac(h: h2): q -> q
| else
    |> pnumexp(h): q -> q

// pnumfrac — fraction digits; exits to pnumexp.
pub tor pnumfrac { h: i64 } -> i64
pnumfrac = if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b >= 48 and buf[@as(usize, @intCast(st.pos))].b <= 57)
| then
    |> idv(v: @rem(h * 131 + buf[@as(usize, @intCast(st.pos))].b, 1000000007)): h2
    |> std/store:stored { st.pos: st.pos + 1 }
    |> pnumfrac(h: h2): q -> q
| else
    |> pnumexp(h): q -> q

// pnumexp — 'e'/'E' -> fold 101; else done.
pub tor pnumexp { h: i64 } -> i64
pnumexp = if(st.pos < st.n and (buf[@as(usize, @intCast(st.pos))].b == 101 or buf[@as(usize, @intCast(st.pos))].b == 69))
| then
    |> idv(v: @rem(h * 131 + 101, 1000000007)): h2
    |> std/store:stored { st.pos: st.pos + 1 }
    |> pnumexpsign(h: h2): q -> q
| else -> h

// pnumexpsign — '+'/'-' -> fold that byte; else exp digits.
pub tor pnumexpsign { h: i64 } -> i64
pnumexpsign = if(st.pos < st.n and (buf[@as(usize, @intCast(st.pos))].b == 43 or buf[@as(usize, @intCast(st.pos))].b == 45))
| then
    |> idv(v: buf[@as(usize, @intCast(st.pos))].b): es
    |> std/store:stored { st.pos: st.pos + 1 }
    |> idv(v: @rem(h * 131 + es, 1000000007)): h2
    |> pnumexpnum(h: h2): q -> q
| else
    |> pnumexpnum(h): q -> q

// pnumexpnum — exponent digits; done.
pub tor pnumexpnum { h: i64 } -> i64
pnumexpnum = if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b >= 48 and buf[@as(usize, @intCast(st.pos))].b <= 57)
| then
    |> idv(v: @rem(h * 131 + buf[@as(usize, @intCast(st.pos))].b, 1000000007)): h2
    |> std/store:stored { st.pos: st.pos + 1 }
    |> pnumexpnum(h: h2): q -> q
| else -> h

// ---- arena ----
// newnode — append kind/val node, fc/ns=-1, nnodes++; returns idx.
pub tor newnode { k: i64, v: i64 } -> i64
newnode = idv(v: st.nnodes): idx
    |> std/grid:stored { kind[@as(usize, @intCast(idx))].v: k, val[@as(usize, @intCast(idx))].v: v, fc[@as(usize, @intCast(idx))].v: -1, ns[@as(usize, @intCast(idx))].v: -1 }
    |> std/store:stored { st.nnodes: st.nnodes + 1 }
    |> ret0(): _ -> idx

// link2 — first child (tail==-1) -> fc[node], later -> ns[tail].
// tail/cnt are tor params now (per-frame), so nested containers can't
// clobber the parent's link state.
pub tor link2 { node: i64, child: i64, tail: i64 } -> i64
link2 = if(tail == -1)
| then
    |> std/grid:stored { fc[@as(usize, @intCast(node))].v: child }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ns[@as(usize, @intCast(tail))].v: child }
    |> ret0(): _ -> 0

// objdone — object val fold (val*31+cnt)%M; returns node.
pub tor objdone { node: i64, cnt: i64 } -> i64
objdone = idv(v: @rem(val[@as(usize, @intCast(node))].v * 31 + cnt, 1000000007)): nv
    |> std/grid:stored { val[@as(usize, @intCast(node))].v: nv }
    |> ret0(): _ -> node

// arrdone — array val = cnt; returns node.
pub tor arrdone { node: i64, cnt: i64 } -> i64
arrdone = std/grid:stored { val[@as(usize, @intCast(node))].v: cnt }
    |> ret0(): _ -> node

// objloop — object member loop: key-hash ':' child link ','/'}'.
pub tor objloop { node: i64, tail: i64, cnt: i64 } -> i64
objloop = if(st.pos < st.n)
| then
    |> skipws(): _
    // key: pos at '"' -> skip it, hash content
    |> std/store:stored { st.pos: st.pos + 1 }
    |> pstrhashl(h: 0): kh
    |> skipws(): _
    // ':'
    |> std/store:stored { st.pos: st.pos + 1 }
    |> parseval(): child
    // val[node] = (val[node]*31 + kh) % M
    |> idv(v: @rem(val[@as(usize, @intCast(node))].v * 31 + kh, 1000000007)): nv
    |> std/grid:stored { val[@as(usize, @intCast(node))].v: nv }
    |> link2(node, child, tail): _
    |> skipws(): _
    |> if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b == 44)
        | then
            |> std/store:stored { st.pos: st.pos + 1 }
            |> objloop(node, tail: child, cnt: cnt + 1): q -> q
        | else
            |> std/store:stored { st.pos: st.pos + 1 }
            |> objdone(node, cnt: cnt + 1): q -> q
| else
    |> objdone(node, cnt): q -> q

// arrloop — array element loop.
pub tor arrloop { node: i64, tail: i64, cnt: i64 } -> i64
arrloop = if(st.pos < st.n)
| then
    |> parseval(): child
    |> link2(node, child, tail): _
    |> skipws(): _
    |> if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b == 44)
        | then
            |> std/store:stored { st.pos: st.pos + 1 }
            |> arrloop(node, tail: child, cnt: cnt + 1): q -> q
        | else
            |> std/store:stored { st.pos: st.pos + 1 }
            |> arrdone(node, cnt: cnt + 1): q -> q
| else
    |> arrdone(node, cnt): q -> q

// parseval — value dispatch; returns node idx.
pub tor parseval {} -> i64
parseval = skipws(): _
    |> idv(v: buf[@as(usize, @intCast(st.pos))].b): c
    |> if(c == 123)
        | then
            |> std/store:stored { st.pos: st.pos + 1 }
            |> newnode(k: 6, v: 0): node
            |> skipws(): _
            |> if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b == 125)
                | then
                    |> std/store:stored { st.pos: st.pos + 1 }
                    |> ret0(): _ -> node
                | else
                    |> objloop(node, tail: -1, cnt: 0): q -> q
        | else
            |> if(c == 91)
                | then
                    |> std/store:stored { st.pos: st.pos + 1 }
                    |> newnode(k: 5, v: 0): node
                    |> skipws(): _
                    |> if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b == 93)
                        | then
                            |> std/store:stored { st.pos: st.pos + 1 }
                            |> ret0(): _ -> node
                        | else
                            |> arrloop(node, tail: -1, cnt: 0): q -> q
                | else
                    |> if(c == 34)
                        | then
                            |> std/store:stored { st.pos: st.pos + 1 }
                            |> pstrhashl(h: 0): nh
                            |> newnode(k: 4, v: nh): node -> node
                        | else
                            |> if(c == 116)
                                | then
                                    |> std/store:stored { st.pos: st.pos + 4 }
                                    |> newnode(k: 2, v: 1): node -> node
                                | else
                                    |> if(c == 102)
                                        | then
                                            |> std/store:stored { st.pos: st.pos + 5 }
                                            |> newnode(k: 2, v: 0): node -> node
                                        | else
                                            |> if(c == 110)
                                                | then
                                                    |> std/store:stored { st.pos: st.pos + 4 }
                                                    |> newnode(k: 1, v: 0): node -> node
                                                | else
                                                    |> if(st.pos < st.n and buf[@as(usize, @intCast(st.pos))].b == 45)
                                                        | then
                                                            |> std/store:stored { st.pos: st.pos + 1 }
                                                            |> pnumint(h: 45): nh
                                                            |> newnode(k: 3, v: nh): node -> node
                                                        | else
                                                            |> pnumint(h: 0): nh
                                                            |> newnode(k: 3, v: nh): node -> node

// ---- walk ----
// walkch — sibling chain: h=(h*31+walk(ch))%M while ch!=-1.
pub tor walkch { h: i64, ch: i64 } -> i64
walkch = if(ch != -1)
| then
    |> walk(u: ch): wc
    |> idv(v: @rem(h * 31 + wc, 1000000007)): h2
    |> idv(v: ns[@as(usize, @intCast(ch))].v): ch2
    |> walkch(h: h2, ch: ch2): q -> q
| else -> h

// walk — node hash + child chain.
pub tor walk { u: i64 } -> i64
walk = idv(v: @rem(kind[@as(usize, @intCast(u))].v * 1000003 + val[@as(usize, @intCast(u))].v, 1000000007)): h
    |> idv(v: fc[@as(usize, @intCast(u))].v): ch
    |> walkch(h, ch): q -> q

// ---- payload builder ----
// recmid — post-ok-branch record tail: v0 ',' v1 '.' dig ',' v2 'e1,'
// v3 '],"cfg":{"a":' a ' ,"b":"tag_' dig '","c":[true,false,null]}}'
// then rec(r+1).
pub tor recmid { r: i64 } -> i64
recmid = pushint(v: st.v0): _
    |> pushch(c: 44): _
    |> pushint(v: st.v1): _
    |> pushch(c: 46): _
    |> pushch(c: 48 + @rem(r, 10)): _
    |> pushch(c: 44): _
    |> pushint(v: st.v2): _
    |> pushch(c: 101): _
    |> pushch(c: 49): _
    |> pushch(c: 44): _
    |> pushint(v: st.v3): _
    |> pushch(c: 93): _
    |> pushch(c: 44): _
    |> pushch(c: 34): _
    |> pushch(c: 99): _
    |> pushch(c: 102): _
    |> pushch(c: 103): _
    |> pushch(c: 34): _
    |> pushch(c: 58): _
    |> pushch(c: 123): _
    |> pushch(c: 34): _
    |> pushch(c: 97): _
    |> pushch(c: 34): _
    |> pushch(c: 58): _
    |> pushint(v: r * 3 + 1): _
    |> pushch(c: 44): _
    |> pushch(c: 34): _
    |> pushch(c: 98): _
    |> pushch(c: 34): _
    |> pushch(c: 58): _
    |> pushch(c: 34): _
    |> pushch(c: 116): _
    |> pushch(c: 97): _
    |> pushch(c: 103): _
    |> pushch(c: 95): _
    |> pushch(c: 48 + @rem(r, 7)): _
    |> pushch(c: 34): _
    |> pushch(c: 44): _
    |> pushch(c: 34): _
    |> pushch(c: 99): _
    |> pushch(c: 34): _
    |> pushch(c: 58): _
    |> pushch(c: 91): _
    |> pushch(c: 116): _
    |> pushch(c: 114): _
    |> pushch(c: 117): _
    |> pushch(c: 101): _
    |> pushch(c: 44): _
    |> pushch(c: 102): _
    |> pushch(c: 97): _
    |> pushch(c: 108): _
    |> pushch(c: 115): _
    |> pushch(c: 101): _
    |> pushch(c: 44): _
    |> pushch(c: 110): _
    |> pushch(c: 117): _
    |> pushch(c: 108): _
    |> pushch(c: 108): _
    |> pushch(c: 93): _
    |> pushch(c: 125): _
    |> pushch(c: 125): _
    |> rec(r: r + 1): q -> q

// rec — one record: '{"id":' r ',"name":"item_' r esc7 then ok-branch
// (if-step arm-terminal -> recmid) ; ',' separators between records.
pub tor rec { r: i64 } -> i64
rec = if(r < 48)
| then
    // v0..v3 into store
    |> idv(v: @rem(r * 37 + 11, 997) - 400): xa
    |> std/store:stored { st.v0: xa }
    |> idv(v: @rem(r * 53 + 7, 503)): xb
    |> std/store:stored { st.v1: xb }
    |> idv(v: 0 - (r * 19 + 3)): xc
    |> std/store:stored { st.v2: xc }
    |> idv(v: r * 7 + 1): xd
    |> std/store:stored { st.v3: xd }
    // record separator ',' for r>0
    |> if(r > 0)
        | then
            |> pushch(c: 44): _
            |> reca(r): q -> q
        | else
            |> reca(r): q -> q
| else -> 0

// reca — record body after separator decision.
pub tor reca { r: i64 } -> i64
reca = pushlit1(d: 0): _
    |> pushint(v: r): _
    |> pushlit2(d: 0): _
    |> pushint(v: r): _
    // name escape tail: \ " v \ \ n "  (7 bytes)
    |> pushch(c: 92): _
    |> pushch(c: 34): _
    |> pushch(c: 118): _
    |> pushch(c: 92): _
    |> pushch(c: 92): _
    |> pushch(c: 110): _
    |> pushch(c: 34): _
    // ok:true/false branch — arm-terminal if-step
    |> if(@rem(r, 2) == 0)
        | then
            |> pushlit3(d: 0): _
            |> recmid(r): q -> q
        | else
            |> pushlit4(d: 0): _
            |> recmid(r): q -> q

// ---- driver ----
// drv — 400 rounds: patch id digits, reset arena+pos, parse, walk, fold.
pub tor drv { r: i64, totnodes: i64, tothash: i64 } -> i64
drv = if(r < 400)
| then
    // buf[14..17] = digits of v=1000+r
    |> idv(v: 1000 + r): vv
    |> std/grid:stored { buf[14].b: 48 + @rem(@divTrunc(vv, 1000), 10), buf[15].b: 48 + @rem(@divTrunc(vv, 100), 10), buf[16].b: 48 + @rem(@divTrunc(vv, 10), 10), buf[17].b: 48 + @rem(vv, 10) }
    // fresh arena + pos
    |> std/store:stored { st.nnodes: 0, st.pos: 0 }
    |> parseval(): root
    |> idv(v: st.nnodes): nn
    |> walk(u: root): wh
    |> idv(v: @rem(tothash + wh, 1000000007)): th2
    |> drv(r: r + 1, totnodes: totnodes + nn, tothash: th2): q -> q
| else
    |> std/store:stored { st.tn: totnodes, st.th: tothash }
    |> ret0(): _ -> 0

// ---- main ----
// meta literal + 'records':[' opener.
for("{\"meta\":{\"id\":1000,\"active\":true,\"deleted\":false,\"note\":null,\"ratio\":-12.375e2},\"records\":[")
! each ch
    |> std/grid:stored { buf[@as(usize, @intCast(st.wp))].b: @as(i64, @intCast(ch)) }
    |> std/store:stored { st.wp: st.wp + 1 }
| done
    |> rec(r: 0): _
    |> pushch(c: 93): _
    |> pushch(c: 125): _
    // st.n = payload length; 400 parse rounds.
    |> std/store:stored { st.n: st.wp }
    |> drv(r: 0, totnodes: 0, tothash: 0): _
    |> std/io:print.ln("{{ st.tn:d }}")
    |> std/io:print.ln("{{ st.th:d }}")

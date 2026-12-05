import std/io
import std/grid

std/grid:new(SK, size: 49) { v: 0[i64] }
std/grid:new(SO1, size: 49) { v: 0[i64] }
std/grid:new(SO2, size: 49) { v: 0[i64] }
std/grid:new(STR, size: 64) { v: 0[i64] }
std/grid:new(TO, size: 30) { v: 0[i64] }
std/grid:new(TL, size: 30) { v: 0[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }
std/grid:new(VIS, size: 49) { v: 0[i64] }
std/grid:new(CUR, size: 49) { v: 0[i64] }
std/grid:new(NXT, size: 49) { v: 0[i64] }
std/grid:new(STK, size: 98) { v: 0[i64] }
std/grid:new(LINE, size: 256) { v: 0[i64] }
std/grid:new(STARTS, size: 6) { v: 0[i64] }
std/grid:new(MATS, size: 6) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

std/grid:stored { SK[0].v: 97, SK[1].v: 98, SK[2].v: -2, SK[3].v: 99, SK[4].v: -3, SK[5].v: 97, SK[6].v: 97, SK[7].v: 98, SK[8].v: -2, SK[9].v: -2, SK[10].v: 99, SK[11].v: 100, SK[12].v: -3, SK[13].v: 120, SK[14].v: -1, SK[15].v: -1, SK[16].v: 121, SK[17].v: -2, SK[18].v: 122, SK[19].v: -3, SK[20].v: 102, SK[21].v: 111, SK[22].v: 111, SK[23].v: 98, SK[24].v: 97, SK[25].v: 114, SK[26].v: -2, SK[27].v: -2, SK[28].v: 98, SK[29].v: 97, SK[30].v: 122, SK[31].v: -3, SK[32].v: 97, SK[33].v: 98, SK[34].v: 99, SK[35].v: -2, SK[36].v: -2, SK[37].v: 100, SK[38].v: -2, SK[39].v: -3, SK[40].v: 107, SK[41].v: 109, SK[42].v: 110, SK[43].v: -2, SK[44].v: -2, SK[45].v: 112, SK[46].v: -2, SK[47].v: 113, SK[48].v: -3 }
std/grid:stored { SO1[0].v: 1, SO1[1].v: 2, SO1[2].v: 1, SO1[3].v: 4, SO1[4].v: -1, SO1[5].v: 9, SO1[6].v: 7, SO1[7].v: 9, SO1[8].v: 5, SO1[9].v: 8, SO1[10].v: 11, SO1[11].v: 12, SO1[12].v: -1, SO1[13].v: 14, SO1[14].v: 15, SO1[15].v: 17, SO1[16].v: 17, SO1[17].v: 16, SO1[18].v: 19, SO1[19].v: -1, SO1[20].v: 21, SO1[21].v: 22, SO1[22].v: 27, SO1[23].v: 24, SO1[24].v: 25, SO1[25].v: 27, SO1[26].v: 20, SO1[27].v: 26, SO1[28].v: 29, SO1[29].v: 30, SO1[30].v: 31, SO1[31].v: -1, SO1[32].v: 35, SO1[33].v: 36, SO1[34].v: 36, SO1[35].v: 33, SO1[36].v: 35, SO1[37].v: 39, SO1[38].v: 37, SO1[39].v: -1, SO1[40].v: 44, SO1[41].v: 44, SO1[42].v: 44, SO1[43].v: 41, SO1[44].v: 43, SO1[45].v: 46, SO1[46].v: 45, SO1[47].v: 48, SO1[48].v: -1 }
std/grid:stored { SO2[0].v: -1, SO2[1].v: -1, SO2[2].v: 3, SO2[3].v: -1, SO2[4].v: -1, SO2[5].v: -1, SO2[6].v: -1, SO2[7].v: -1, SO2[8].v: 6, SO2[9].v: 10, SO2[10].v: -1, SO2[11].v: -1, SO2[12].v: -1, SO2[13].v: -1, SO2[14].v: -1, SO2[15].v: -1, SO2[16].v: -1, SO2[17].v: 18, SO2[18].v: -1, SO2[19].v: -1, SO2[20].v: -1, SO2[21].v: -1, SO2[22].v: -1, SO2[23].v: -1, SO2[24].v: -1, SO2[25].v: -1, SO2[26].v: 23, SO2[27].v: 28, SO2[28].v: -1, SO2[29].v: -1, SO2[30].v: -1, SO2[31].v: -1, SO2[32].v: -1, SO2[33].v: -1, SO2[34].v: -1, SO2[35].v: 34, SO2[36].v: 38, SO2[37].v: -1, SO2[38].v: 39, SO2[39].v: -1, SO2[40].v: -1, SO2[41].v: -1, SO2[42].v: -1, SO2[43].v: 42, SO2[44].v: 45, SO2[45].v: -1, SO2[46].v: 47, SO2[47].v: -1, SO2[48].v: -1 }
std/grid:stored { TO[0].v: 0, TO[1].v: 2, TO[2].v: 4, TO[3].v: 6, TO[4].v: 9, TO[5].v: 12, TO[6].v: 15, TO[7].v: 18, TO[8].v: 22, TO[9].v: 24, TO[10].v: 28, TO[11].v: 33, TO[12].v: 36, TO[13].v: 40, TO[14].v: 43, TO[15].v: 46, TO[16].v: 47, TO[17].v: 48, TO[18].v: 49, TO[19].v: 50, TO[20].v: 51, TO[21].v: 52, TO[22].v: 53, TO[23].v: 54, TO[24].v: 55, TO[25].v: 56, TO[26].v: 57, TO[27].v: 58, TO[28].v: 59, TO[29].v: 60, TL[0].v: 2, TL[1].v: 2, TL[2].v: 2, TL[3].v: 3, TL[4].v: 3, TL[5].v: 3, TL[6].v: 3, TL[7].v: 4, TL[8].v: 2, TL[9].v: 4, TL[10].v: 5, TL[11].v: 3, TL[12].v: 4, TL[13].v: 3, TL[14].v: 3, TL[15].v: 1, TL[16].v: 1, TL[17].v: 1, TL[18].v: 1, TL[19].v: 1, TL[20].v: 1, TL[21].v: 1, TL[22].v: 1, TL[23].v: 1, TL[24].v: 1, TL[25].v: 1, TL[26].v: 1, TL[27].v: 1, TL[28].v: 1, TL[29].v: 1 }
std/grid:stored { STARTS[0].v: 0, STARTS[1].v: 9, STARTS[2].v: 13, STARTS[3].v: 26, STARTS[4].v: 32, STARTS[5].v: 40 }
std/grid:stored { MATS[0].v: 4, MATS[1].v: 12, MATS[2].v: 19, MATS[3].v: 31, MATS[4].v: 39, MATS[5].v: 48 }
std/grid:stored { ST[0].v: 2463534242, ST[14].v: 0, ST[15].v: 0 }
std/grid:stored { STR[@as(usize, @intCast(0))].v: 97, STR[@as(usize, @intCast(1))].v: 98, STR[@as(usize, @intCast(2))].v: 98, STR[@as(usize, @intCast(3))].v: 99, STR[@as(usize, @intCast(4))].v: 99, STR[@as(usize, @intCast(5))].v: 100, STR[@as(usize, @intCast(6))].v: 102, STR[@as(usize, @intCast(7))].v: 111, STR[@as(usize, @intCast(8))].v: 111, STR[@as(usize, @intCast(9))].v: 98 }
std/grid:stored { STR[@as(usize, @intCast(10))].v: 97, STR[@as(usize, @intCast(11))].v: 114, STR[@as(usize, @intCast(12))].v: 98, STR[@as(usize, @intCast(13))].v: 97, STR[@as(usize, @intCast(14))].v: 122, STR[@as(usize, @intCast(15))].v: 120, STR[@as(usize, @intCast(16))].v: 121, STR[@as(usize, @intCast(17))].v: 122, STR[@as(usize, @intCast(18))].v: 120, STR[@as(usize, @intCast(19))].v: 49 }
std/grid:stored { STR[@as(usize, @intCast(20))].v: 50, STR[@as(usize, @intCast(21))].v: 121, STR[@as(usize, @intCast(22))].v: 121, STR[@as(usize, @intCast(23))].v: 122, STR[@as(usize, @intCast(24))].v: 107, STR[@as(usize, @intCast(25))].v: 109, STR[@as(usize, @intCast(26))].v: 112, STR[@as(usize, @intCast(27))].v: 113, STR[@as(usize, @intCast(28))].v: 107, STR[@as(usize, @intCast(29))].v: 110 }
std/grid:stored { STR[@as(usize, @intCast(30))].v: 112, STR[@as(usize, @intCast(31))].v: 112, STR[@as(usize, @intCast(32))].v: 113, STR[@as(usize, @intCast(33))].v: 97, STR[@as(usize, @intCast(34))].v: 98, STR[@as(usize, @intCast(35))].v: 99, STR[@as(usize, @intCast(36))].v: 97, STR[@as(usize, @intCast(37))].v: 98, STR[@as(usize, @intCast(38))].v: 98, STR[@as(usize, @intCast(39))].v: 99 }
std/grid:stored { STR[@as(usize, @intCast(40))].v: 97, STR[@as(usize, @intCast(41))].v: 98, STR[@as(usize, @intCast(42))].v: 100, STR[@as(usize, @intCast(43))].v: 97, STR[@as(usize, @intCast(44))].v: 99, STR[@as(usize, @intCast(45))].v: 100, STR[@as(usize, @intCast(46))].v: 97, STR[@as(usize, @intCast(47))].v: 98, STR[@as(usize, @intCast(48))].v: 99, STR[@as(usize, @intCast(49))].v: 100 }
std/grid:stored { STR[@as(usize, @intCast(50))].v: 120, STR[@as(usize, @intCast(51))].v: 121, STR[@as(usize, @intCast(52))].v: 122, STR[@as(usize, @intCast(53))].v: 107, STR[@as(usize, @intCast(54))].v: 109, STR[@as(usize, @intCast(55))].v: 110, STR[@as(usize, @intCast(56))].v: 112, STR[@as(usize, @intCast(57))].v: 113, STR[@as(usize, @intCast(58))].v: 48, STR[@as(usize, @intCast(59))].v: 95 }
std/grid:stored { STR[@as(usize, @intCast(60))].v: 45 }

// ST: 0=rng 1=li 2=tlen 3=ti 4=ci 5=tok_idx 6=pi 7=matches 8=weighted 9=gen
//     10=cur_len 11=nxt_len 12=sp 13=tmp 14=aux 15=aux2
// VIS[u]==gen marks visited; CUR/NXT hold state lists; STK epsilon stack

pub tor lcg { d: i64 } -> i64
lcg = idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r
    |> std/grid:stored { ST[0].v: r }
    |> ret0(): _ -> 0

// filltext{li}: build LINE[0..tlen) from 8+rng%10 tokens
pub tor filltext { li: i64 } -> i64
filltext = lcg(d: 0): _
    |> idv(v: 8 + @rem(ST[0].v, 10)): nt
    |> std/grid:stored { ST[2].v: 0, ST[3].v: 0, ST[13].v: 0 }
    |> std/grid:stored { ST[4].v: nt }
    |> tokloop(li): _
    |> ret0(): _ -> 0

pub tor tokloop { li: i64 } -> i64
tokloop = if(ST[3].v >= ST[4].v)
| then -> 0
| else
    |> lcg(d: 0): _
    |> idv(v: @rem(ST[0].v, 30)): ti
    |> std/grid:stored { ST[5].v: ti, ST[13].v: 0 }
    |> charloop(li): _
    |> std/grid:stored { ST[3].v: ST[3].v + 1 }
    |> tokloop(li): r -> r

pub tor charloop { li: i64 } -> i64
charloop = if(ST[13].v >= TL[@as(usize, @intCast(ST[5].v))].v)
| then -> 0
| else
    |> idv(v: STR[@as(usize, @intCast(TO[@as(usize, @intCast(ST[5].v))].v + ST[13].v))].v): ch
    |> std/grid:stored { LINE[@as(usize, @intCast(ST[2].v))].v: ch, ST[2].v: ST[2].v + 1, ST[13].v: ST[13].v + 1 }
    |> charloop(li): r -> r

// ---- epsilon closure: addstate{s,gen,which} which 0=CUR 1=NXT ----
// ST[12]=sp ST[14]=u work
pub tor addcur { s: i64, gen: i64 } -> i64
addcur = std/grid:stored { STK[0].v: s, ST[12].v: 1 }
    |> astepc(gen): _
    |> ret0(): _ -> 0

pub tor astepc { gen: i64 } -> i64
astepc = if(ST[12].v <= 0)
| then -> 0
| else
    |> idv(v: ST[12].v - 1): nsp
    |> std/grid:stored { ST[12].v: nsp }
    |> idv(v: STK[@as(usize, @intCast(nsp))].v): u
    |> ac1(u, gen): _
    |> astepc(gen): r -> r

pub tor ac1 { u: i64, gen: i64 } -> i64
ac1 = if(u < 0)
| then
    |> ret0(): _ -> 0
| else
    |> idv(v: VIS[@as(usize, @intCast(u))].v): seen
    |> ac2(u, gen, seen): _
    |> ret0(): _ -> 0

pub tor ac2 { u: i64, gen: i64, seen: i64 } -> i64
ac2 = if(seen == gen)
| then
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { VIS[@as(usize, @intCast(u))].v: gen }
    |> idv(v: SK[@as(usize, @intCast(u))].v): k
    |> ac3(u, gen, k): _
    |> ret0(): _ -> 0

pub tor ac3 { u: i64, gen: i64, k: i64 } -> i64
ac3 = if(k == -2)
| then
    |> idv(v: SO2[@as(usize, @intCast(u))].v): o2
    |> idv(v: SO1[@as(usize, @intCast(u))].v): o1
    |> idv(v: ST[12].v): sp
    |> std/grid:stored { STK[@as(usize, @intCast(sp))].v: o2, ST[12].v: sp + 1 }
    |> idv(v: ST[12].v): sp2
    |> std/grid:stored { STK[@as(usize, @intCast(sp2))].v: o1, ST[12].v: sp2 + 1 }
    |> ret0(): _ -> 0
| else
    // append u to CUR at ST[10]
    |> idv(v: ST[10].v): lp
    |> std/grid:stored { CUR[@as(usize, @intCast(lp))].v: u, ST[10].v: lp + 1 }
    |> ret0(): _ -> 0

pub tor addnxt { s: i64, gen: i64 } -> i64
addnxt = std/grid:stored { STK[0].v: s, ST[12].v: 1 }
    |> astepn(gen): _
    |> ret0(): _ -> 0

pub tor astepn { gen: i64 } -> i64
astepn = if(ST[12].v <= 0)
| then -> 0
| else
    |> idv(v: ST[12].v - 1): nsp
    |> std/grid:stored { ST[12].v: nsp }
    |> idv(v: STK[@as(usize, @intCast(nsp))].v): u
    |> an1(u, gen): _
    |> astepn(gen): r -> r

pub tor an1 { u: i64, gen: i64 } -> i64
an1 = if(u < 0)
| then
    |> ret0(): _ -> 0
| else
    |> idv(v: VIS[@as(usize, @intCast(u))].v): seen
    |> an2(u, gen, seen): _
    |> ret0(): _ -> 0

pub tor an2 { u: i64, gen: i64, seen: i64 } -> i64
an2 = if(seen == gen)
| then
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { VIS[@as(usize, @intCast(u))].v: gen }
    |> idv(v: SK[@as(usize, @intCast(u))].v): k
    |> an3(u, gen, k): _
    |> ret0(): _ -> 0

pub tor an3 { u: i64, gen: i64, k: i64 } -> i64
an3 = if(k == -2)
| then
    |> idv(v: SO2[@as(usize, @intCast(u))].v): o2
    |> idv(v: SO1[@as(usize, @intCast(u))].v): o1
    |> idv(v: ST[12].v): sp
    |> std/grid:stored { STK[@as(usize, @intCast(sp))].v: o2, ST[12].v: sp + 1 }
    |> idv(v: ST[12].v): sp2
    |> std/grid:stored { STK[@as(usize, @intCast(sp2))].v: o1, ST[12].v: sp2 + 1 }
    |> ret0(): _ -> 0
| else
    |> idv(v: ST[11].v): lp
    |> std/grid:stored { NXT[@as(usize, @intCast(lp))].v: u, ST[11].v: lp + 1 }
    |> ret0(): _ -> 0

// ---- nfa_search: ST[9]=gen_box ST[10]=cur_len ST[11]=nxt_len ST[14]=found ----
pub tor searchone { li: i64, pi: i64 } -> i64
searchone = idv(v: ST[9].v + 1): gen
    |> std/grid:stored { ST[9].v: gen, ST[10].v: 0, ST[14].v: 0 }
    |> addcur(s: STARTS[@as(usize, @intCast(pi))].v, gen): _
    |> idv(v: VIS[@as(usize, @intCast(MATS[@as(usize, @intCast(pi))].v))].v): mv
    |> ifsm1(mv, gen, pi): _
    |> ret0(): _ -> 0

pub tor ifsm1 { mv: i64, gen: i64, pi: i64 } -> i64
ifsm1 = if(mv == gen)
| then
    |> std/grid:stored { ST[14].v: 1 }
    |> ret0(): _ -> 0
| else
    |> iloop(i: 0, gen, pi): _
    |> ret0(): _ -> 0

pub tor iloop { i: i64, gen: i64, pi: i64 } -> i64
iloop = if(ST[14].v == 1)
| then
    |> ret0(): _ -> 0
| else
    |> idv(v: i): _
    |> ifil1(i, gen, pi): _
    |> ret0(): _ -> 0

pub tor ifil1 { i: i64, gen: i64, pi: i64 } -> i64
ifil1 = if(i >= ST[2].v)
| then
    // end of text: store gen_box, found stays 0
    |> ret0(): _ -> 0
| else
    // gen += 1 for this char
    |> idv(v: gen + 1): g2
    |> std/grid:stored { ST[9].v: g2, ST[11].v: 0, ST[15].v: i }
    |> jloop(j: 0, gen: g2, pi, i): _
    |> ret0(): _ -> 0

pub tor jloop { j: i64, gen: i64, pi: i64, i: i64 } -> i64
jloop = if(ST[14].v == 1)
| then
    |> ret0(): _ -> 0
| else
    |> ifj1(j, gen, pi, i): _
    |> ret0(): _ -> 0

pub tor ifj1 { j: i64, gen: i64, pi: i64, i: i64 } -> i64
ifj1 = if(j >= ST[10].v)
| then
    // j-loop done: add start state to nxt, then match-check
    |> addnxt(s: STARTS[@as(usize, @intCast(pi))].v, gen): _
    |> idv(v: VIS[@as(usize, @intCast(MATS[@as(usize, @intCast(pi))].v))].v): mv
    |> ifmc(mv, gen, pi): _
    |> ret0(): _ -> 0
| else
    |> idv(v: CUR[@as(usize, @intCast(j))].v): u
    |> idv(v: SK[@as(usize, @intCast(u))].v): k
    |> idv(v: LINE[@as(usize, @intCast(i))].v): c
    |> ifj2(j, gen, pi, i, u, k, c): _
    |> ret0(): _ -> 0

pub tor ifj2 { j: i64, gen: i64, pi: i64, i: i64, u: i64, k: i64, c: i64 } -> i64
ifj2 = if(k == c)
| then
    |> idv(v: SO1[@as(usize, @intCast(u))].v): o
    |> addnxt(s: o, gen): _
    |> jloop(j: j + 1, gen, pi, i): _
    |> ret0(): _ -> 0
| else
    |> ifj3(j, gen, pi, i, u, k): _
    |> ret0(): _ -> 0

pub tor ifj3 { j: i64, gen: i64, pi: i64, i: i64, u: i64, k: i64 } -> i64
ifj3 = if(k == -1)
| then
    |> idv(v: SO1[@as(usize, @intCast(u))].v): o
    |> addnxt(s: o, gen): _
    |> jloop(j: j + 1, gen, pi, i): _
    |> ret0(): _ -> 0
| else
    |> jloop(j: j + 1, gen, pi, i): _
    |> ret0(): _ -> 0

pub tor ifmc { mv: i64, gen: i64, pi: i64 } -> i64
ifmc = if(mv == gen)
| then
    |> std/grid:stored { ST[14].v: 1 }
    |> ret0(): _ -> 0
| else
    |> copyloop(k: 0, gen, pi): _
    |> ret0(): _ -> 0

pub tor copyloop { k: i64, gen: i64, pi: i64 } -> i64
copyloop = if(ST[14].v == 1)
| then
    |> ret0(): _ -> 0
| else
    |> ifcp1(k, gen, pi): _
    |> ret0(): _ -> 0

pub tor ifcp1 { k: i64, gen: i64, pi: i64 } -> i64
ifcp1 = if(k >= ST[11].v)
| then
    // cur_len = nxt_len; next char
    |> std/grid:stored { ST[10].v: ST[11].v }
    |> iloop(i: ST[15].v + 1, gen, pi): _
    |> ret0(): _ -> 0
| else
    |> idv(v: NXT[@as(usize, @intCast(k))].v): u
    |> std/grid:stored { CUR[@as(usize, @intCast(k))].v: u }
    |> copyloop(k: k + 1, gen, pi): _
    |> ret0(): _ -> 0

// ---- drivers: li loop 6000, pi loop 6 ----
pub tor pilist { li: i64 } -> i64
pilist = if(ST[6].v >= 6)
| then -> 0
| else
    |> std/grid:stored { ST[14].v: 0 }
    |> searchone(li, pi: ST[6].v): _
    |> idv(v: ST[14].v): f
    |> ifpf(f, li): _
    |> pilist(li): r -> r

pub tor ifpf { f: i64, li: i64 } -> i64
ifpf = if(f == 1)
| then
    |> idv(v: ST[7].v + 1): nm
    |> std/grid:stored { ST[7].v: nm }
    |> idv(v: @rem(ST[8].v + (li + 1) * (ST[6].v + 1), 1000000007)): nw
    |> std/grid:stored { ST[8].v: nw }
    |> std/grid:stored { ST[6].v: ST[6].v + 1 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[6].v: ST[6].v + 1 }
    |> ret0(): _ -> 0

pub tor lilist { li: i64 } -> i64
lilist = if(li >= 6000)
| then -> 0
| else
    |> filltext(li): _
    |> std/grid:stored { ST[6].v: 0 }
    |> pilist(li): _
    |> lilist(li: li + 1): r -> r

lilist(li: 0): _
|> std/io:print.ln("{{ ST[7].v:d }}")
|> std/io:print.ln("{{ ST[8].v:d }}")

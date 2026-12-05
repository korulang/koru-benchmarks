import std/io
import std/grid

std/grid:new(QS, size: 8) { v: 0[i64] }
std/grid:new(SYM, size: 8) { v: 0[i64] }
std/grid:new(TAG, size: 8) { v: 0[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// ST: 0=rng 1=total_wire 2=ck 3=batch 4=i 5=qcnt 6=qi 7=order_id 8=price_delta
// 9=sym_idx 10=sym_len 11=sym_sum 12=reg_id 13=lat_us 14=tag_idx 15=tag_len
std/grid:stored { ST[0].v: 314159265, ST[1].v: 0, ST[2].v: 0, ST[3].v: 0 }
// sym lens: BTC-USD=7 ETH-EUR=7 SOL-JPY=7 XU-USD=6 NVDA=4 AAPL=4 GOOG=4 MSFT=4
// tag lens: fast=4 batch=5 edge=4 core=4 prod=4 canary=6 blue=4 green=5
std/grid:stored { SYM[0].v: 7, SYM[1].v: 7, SYM[2].v: 7, SYM[3].v: 6, SYM[4].v: 4, SYM[5].v: 4, SYM[6].v: 4, SYM[7].v: 4 }
std/grid:stored { TAG[0].v: 4, TAG[1].v: 5, TAG[2].v: 4, TAG[3].v: 4, TAG[4].v: 4, TAG[5].v: 6, TAG[6].v: 4, TAG[7].v: 5 }

pub tor idvi { v: i64 } -> i64
idvi -> v

pub tor lcg { d: i64 } -> i64
lcg = idvi(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r
    |> std/grid:stored { ST[0].v: r }
    |> ret0(): _ -> 0

// zigzag encode/decode
pub tor zzenc { v: i64 } -> i64
zzenc = if(v >= 0)
| then -> v * 2
| else -> ((0 - v) * 2) - 1

pub tor zzdec { u: i64 } -> i64
zzdec = if((u & 1) == 0)
| then -> u >> 1
| else -> (0 - ((u >> 1) + 1))

// sym_sum for sym index s: precomputed per-string byte sums
// BTC-USD: 66+84+67+45+85+83+68=498 ; ETH-EUR:69+84+72+45+69+85+82=506
// SOL-JPY:83+79+76+45+74+80+89=526 ; XU-USD:88+85+45+85+83+68=454
// NVDA:78+86+68+65=297 ; AAPL:65+65+80+76=286 ; GOOG:71+79+79+71=300 ; MSFT:77+83+70+84=314
pub tor symsum { s: i64 } -> i64
symsum = if(s == 0)
| then -> 498
| else
    |> sy2(s): r -> r

pub tor sy2 { s: i64 } -> i64
sy2 = if(s == 1)
| then -> 506
| else
    |> sy3(s): r -> r

pub tor sy3 { s: i64 } -> i64
sy3 = if(s == 2)
| then -> 526
| else
    |> sy4(s): r -> r

pub tor sy4 { s: i64 } -> i64
sy4 = if(s == 3)
| then -> 454
| else
    |> sy5(s): r -> r

pub tor sy5 { s: i64 } -> i64
sy5 = if(s == 4)
| then -> 297
| else
    |> sy6(s): r -> r

pub tor sy6 { s: i64 } -> i64
sy6 = if(s == 5)
| then -> 286
| else
    |> sy7(s): r -> r

pub tor sy7 { s: i64 } -> i64
sy7 = if(s == 6)
| then -> 300
| else -> 314

// qfill{qi,qcnt}: fill QS[0..qcnt)
pub tor qfill { qi: i64, qcnt: i64 } -> i64
qfill = if(qi >= qcnt)
| then -> 0
| else
    |> lcg(d: 0): _
    |> idvi(v: 1 + @rem(ST[0].v, 5000)): q
    |> std/grid:stored { QS[@as(usize, @intCast(qi))].v: q }
    |> qfill(qi: qi + 1, qcnt): r -> r

// qsum over QS[0..qcnt)
pub tor qsum { qi: i64, qcnt: i64 } -> i64
qsum = if(qi >= qcnt)
| then -> 0
| else
    |> idvi(v: QS[@as(usize, @intCast(qi))].v): q
    |> qsum(qi: qi + 1, qcnt): r
    |> idvi(v: q + r): rr -> rr

// ---- per-message length accounting ----
// meta_len = vlen(8)+vlen(reg) + vlen(16)+vlen(zz(lat)) + vlen(26)+vlen(taglen)+taglen
// packed_len = sum vlen(qs[qi])
// msg_len = vlen(8)+vlen(oid) + vlen(16)+vlen(zz(pd)) + vlen(26)+vlen(symlen)+symlen
//         + vlen(34)+vlen(packedlen)+packedlen + vlen(42)+vlen(metalen)+metalen
// wire contribution = vlen(msg_len) + msg_len
pub tor pvlen { v: i64 } -> i64
pvlen = if(v < 128)
| then -> 1
| else
    |> idvi(v: v >> 7): w
    |> pvlen(v: w): r
    |> idvi(v: r + 1): rr -> rr

pub tor qvsum { qi: i64, qcnt: i64 } -> i64
qvsum = if(qi >= qcnt)
| then -> 0
| else
    |> idvi(v: QS[@as(usize, @intCast(qi))].v): q
    |> pvlen(v: q): ql
    |> qvsum(qi: qi + 1, qcnt): r
    |> idvi(v: ql + r): rr -> rr

// one message: i in ST[4]; does all rng draws + accounting
pub tor msg { i: i64 } -> i64
msg = lcg(d: 0): _
    |> idvi(v: (ST[3].v * 500 + i + 1) * 131 + (ST[0].v & 1023)): oid
    |> std/grid:stored { ST[7].v: oid }
    |> lcg(d: 0): _
    |> idvi(v: @rem(ST[0].v, 200001) - 100000): pd
    |> std/grid:stored { ST[8].v: pd }
    |> lcg(d: 0): _
    |> idvi(v: ST[0].v & 7): si
    |> std/grid:stored { ST[9].v: si }
    |> idvi(v: SYM[@as(usize, @intCast(si))].v): sl
    |> std/grid:stored { ST[10].v: sl }
    |> lcg(d: 0): _
    |> idvi(v: 4 + (ST[0].v & 3)): qc
    |> std/grid:stored { ST[5].v: qc }
    |> qfill(qi: 0, qcnt: qc): _
    |> lcg(d: 0): _
    |> idvi(v: 1 + (ST[0].v & 31)): rid
    |> std/grid:stored { ST[12].v: rid }
    |> lcg(d: 0): _
    |> idvi(v: @rem(ST[0].v, 10001) - 5000): lat
    |> std/grid:stored { ST[13].v: lat }
    |> lcg(d: 0): _
    |> idvi(v: ST[0].v & 7): ti
    |> std/grid:stored { ST[14].v: ti }
    |> idvi(v: TAG[@as(usize, @intCast(ti))].v): tl
    |> std/grid:stored { ST[15].v: tl }
    |> acct(i): _
    |> ret0(): _ -> 0

pub tor acct { i: i64 } -> i64
acct = symsum(s: ST[9].v): ss
    |> qsum(qi: 0, qcnt: ST[5].v): qs
    |> qvsum(qi: 0, qcnt: ST[5].v): qvl
    |> zzenc(v: ST[8].v): zpd
    |> zzenc(v: ST[13].v): zlat
    // meta_len = vlen(8)+vlen(reg) + vlen(16)+vlen(zlat) + vlen(26)+vlen(taglen)+taglen
    |> pvlen(v: ST[12].v): lreg
    |> pvlen(v: zlat): lzlat
    |> pvlen(v: ST[15].v): ltl
    |> idvi(v: 3 + lreg + lzlat + ltl + ST[15].v): metalen
    // msg_len
    |> pvlen(v: ST[7].v): loid
    |> pvlen(v: zpd): lzpd
    |> pvlen(v: ST[10].v): lsl
    |> pvlen(v: qvl): lql
    |> pvlen(v: metalen): lml
    |> idvi(v: 5 + loid + lzpd + lsl + ST[10].v + lql + qvl + lml + metalen): mlen
    // wire bytes this message = pvlen(mlen) + mlen
    |> pvlen(v: mlen): wv
    |> idvi(v: ST[1].v + wv + mlen): tw
    |> std/grid:stored { ST[1].v: tw }
    // row = (oid + pdelta + sym_sum + q_sum + reg*13 + lat + tlen*7) % mod
    |> idvi(v: ST[7].v + ST[8].v + ss + qs + ST[12].v * 13 + ST[13].v + ST[15].v * 7): raw
    |> idvi(v: @rem(raw, 1000000007)): row0
    |> ifneg(x: row0): row
    |> idvi(v: @rem(ST[2].v * 31 + row, 1000000007)): nc
    |> std/grid:stored { ST[2].v: nc }
    |> ret0(): _ -> 0

pub tor ifneg { x: i64 } -> i64
ifneg = if(x < 0)
| then -> x + 1000000007
| else -> x

pub tor batchi { b: i64 } -> i64
batchi = if(b >= 400)
| then -> 0
| else
    |> std/grid:stored { ST[3].v: b, ST[4].v: 0 }
    |> bi2(b): _
    |> batchi(b: b + 1): r -> r

pub tor bi2 { b: i64 } -> i64
bi2 = if(ST[4].v >= 500)
| then -> 0
| else
    |> msg(i: ST[4].v): _
    |> std/grid:stored { ST[4].v: ST[4].v + 1 }
    |> bi2(b): r -> r

batchi(b: 0): _
|> std/io:print.ln("{{ ST[1].v:d }}")
|> std/io:print.ln("{{ ST[2].v:d }}")

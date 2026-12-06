import std/io
import std/grid

std/grid:new(FIN, size: 80) { v: 0[i64] }
std/grid:new(OP, size: 80) { v: 0[i64] }
std/grid:new(M0, size: 80) { v: 0[i64] }
std/grid:new(M1, size: 80) { v: 0[i64] }
std/grid:new(M2, size: 80) { v: 0[i64] }
std/grid:new(M3, size: 80) { v: 0[i64] }
std/grid:new(SLEN, size: 80) { v: 0[i64] }
std/grid:new(SEED, size: 80) { v: 0[i64] }
std/grid:new(WIRE, size: 400000) { v: 0[u32] }
std/grid:new(ST, size: 24) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idw { v: u32 } -> u32
idw -> v

// ST: 0=rng 1=i 2=pos 3=rnd 4=idx 5=j 6=mk 7=pos2 8=wlen 9=fh 10=plen
//     11=m0p 12=m1p 13=m2p 14=m3p 15=total 16=ck 17=tmp 18=ln2 19=seed2 20=pb 21=b0 22=b1 23=ch

pub tor lcg {} -> i64
lcg = idv(v: @rem(ST[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ST[0].v: nr }
    |> ret0(): _ -> 0

pub tor byte8 {} -> i64
byte8 = idv(v: @rem(@divTrunc(ST[0].v, 256), 256)): b -> b
pub tor byte4 {} -> i64
byte4 = idv(v: @rem(@divTrunc(ST[0].v, 16), 256)): b -> b

// ---- gen: 80 frames; per frame 1 lcg for ln + 5 lcg for m0-3/seed ----
pub tor genf { i: i64 } -> i64
genf = if(i >= 80)
| then -> 0
| else
    // step rng once for ln
    |> lcg(): _
    |> idv(v: @rem(i, 4)): tier
    |> lngen(tier, i): _
    // fin/op
    |> idv(v: if(@rem(i, 5) != 0) 1 else 0): fin
    |> idv(v: if(@rem(i, 2) == 0) 2 else 1): op
    |> std/grid:stored { FIN[@as(usize, @intCast(i))].v: fin, OP[@as(usize, @intCast(i))].v: op }
    // 5 draws: m0..m3 byte8, seed byte4
    |> lcg(): _
    |> byte8(): m0v
    |> std/grid:stored { M0[@as(usize, @intCast(i))].v: m0v }
    |> lcg(): _
    |> byte8(): m1v
    |> std/grid:stored { M1[@as(usize, @intCast(i))].v: m1v }
    |> lcg(): _
    |> byte8(): m2v
    |> std/grid:stored { M2[@as(usize, @intCast(i))].v: m2v }
    |> lcg(): _
    |> byte8(): m3v
    |> std/grid:stored { M3[@as(usize, @intCast(i))].v: m3v }
    |> lcg(): _
    |> byte4(): sv
    |> std/grid:stored { SEED[@as(usize, @intCast(i))].v: sv }
    |> genf(i: i + 1): q -> q

pub tor lngen { tier: i64, i: i64 } -> i64
lngen = if(tier == 0)
| then
    |> idv(v: 13 + @rem(ST[0].v, 90)): ln
    |> std/grid:stored { SLEN[@as(usize, @intCast(i))].v: ln }
    |> ret0(): _ -> 0
| else
    |> if(tier == 1)
        | then
            |> idv(v: 126 + @rem(ST[0].v, 300)): ln
            |> std/grid:stored { SLEN[@as(usize, @intCast(i))].v: ln }
            |> ret0(): _ -> 0
        | else
            |> if(tier == 2)
                | then
                    |> idv(v: 500 + @rem(ST[0].v, 1500)): ln
                    |> std/grid:stored { SLEN[@as(usize, @intCast(i))].v: ln }
                    |> ret0(): _ -> 0
                | else
                    |> idv(v: 2000 + @rem(ST[0].v, 2048)): ln
                    |> std/grid:stored { SLEN[@as(usize, @intCast(i))].v: ln }
                    |> ret0(): _ -> 0

// ---- encode one frame into WIRE at ST[2] ----
pub tor encf { idx: i64 } -> i64
encf = if(idx >= 80)
| then -> 0
| else
    // b0 = fin*128 + op
    |> idv(v: FIN[@as(usize, @intCast(idx))].v * 128 + OP[@as(usize, @intCast(idx))].v): b0
    |> wpush32(v: b0): _
    // len field
    |> idv(v: SLEN[@as(usize, @intCast(idx))].v): ln
    |> ifeln(ln, idx): _
    // mask key m0..m3 (m0 += rnd, m1 += idx)
    |> idv(v: @rem(M0[@as(usize, @intCast(idx))].v + ST[3].v, 256)): m0w
    |> std/grid:stored { ST[11].v: m0w }
    |> idv(v: @rem(M1[@as(usize, @intCast(idx))].v + idx, 256)): m1w
    |> std/grid:stored { ST[12].v: m1w }
    |> std/grid:stored { ST[13].v: M2[@as(usize, @intCast(idx))].v, ST[14].v: M3[@as(usize, @intCast(idx))].v }
    |> wpush32(v: ST[11].v): _
    |> wpush32(v: ST[12].v): _
    |> wpush32(v: ST[13].v): _
    |> wpush32(v: ST[14].v): _
    // payload j=0..ln-1: pb=(seed+j*17+rnd*3)%256 ; mk by j&3 ; push pb^mk (u32 xor)
    |> std/grid:stored { ST[5].v: 0 }
    |> encpay(idx): _
    |> encf(idx: idx + 1): q -> q

pub tor wpush32 { v: i64 } -> i64
wpush32 = idw(v: @as(u32, @intCast(v))): w
    |> std/grid:stored { WTMP[0].v: w }
    |> wp2(): _
    |> ret0(): _ -> 0

std/grid:new(WTMP, size: 1) { v: 0[u32] }
pub tor wp2 {} -> i64
wp2 = std/grid:stored { WIRE[@as(usize, @intCast(ST[2].v))].v: WTMP[0].v, ST[2].v: ST[2].v + 1 }
    |> ret0(): _ -> 0

pub tor ifeln { ln: i64, idx: i64 } -> i64
ifeln = if(ln <= 125)
| then
    |> wpush32(v: 128 + ln): _
    |> ret0(): _ -> 0
| else
    |> wpush32(v: 254): _
    |> wpush32(v: @divTrunc(ln, 256)): _
    |> wpush32(v: @rem(ln, 256)): _
    |> ret0(): _ -> 0

pub tor encpay { idx: i64 } -> i64
encpay = if(ST[5].v >= SLEN[@as(usize, @intCast(idx))].v)
| then -> 0
| else
    // pb = (seed + j*17 + rnd*3) % 256 ; mk by rem=j&3
    |> idv(v: @rem(SEED[@as(usize, @intCast(idx))].v + ST[5].v * 17 + ST[3].v * 3, 256)): pb
    |> idv(v: @rem(ST[5].v, 4)): rem
    |> ifmk(rem): _
    // xor pb ^ mk -> u32 push
    |> std/grid:stored { WTMP[0].v: @as(u32, @intCast(pb)) ^ @as(u32, @intCast(ST[6].v)) }
    |> wp2(): _
    |> std/grid:stored { ST[5].v: ST[5].v + 1 }
    |> encpay(idx): q -> q

pub tor ifmk { rem: i64 } -> i64
ifmk = if(rem == 1)
| then
    |> std/grid:stored { ST[6].v: ST[12].v }
    |> ret0(): _ -> 0
| else
    |> if(rem == 2)
        | then
            |> std/grid:stored { ST[6].v: ST[13].v }
            |> ret0(): _ -> 0
        | else
            |> if(rem == 3)
                | then
                    |> std/grid:stored { ST[6].v: ST[14].v }
                    |> ret0(): _ -> 0
                | else
                    |> std/grid:stored { ST[6].v: ST[11].v }
                    |> ret0(): _ -> 0

// ---- parse phase ----
pub tor parses { p: i64 } -> i64
parses = if(ST[7].v >= ST[8].v)
| then -> 0
| else
    // b0=wire[pos2], b1=wire[pos2+1], pos2+=2
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v))].v): b0w
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v + 1))].v): b1w
    |> std/grid:stored { ST[7].v: ST[7].v + 2, ST[21].v: @as(i64, @intCast(b0w)), ST[22].v: @as(i64, @intCast(b1w)) }
    // plen = b1 & 127 ; if ==126 read ext
    |> idv(v: @rem(ST[22].v, 128)): pl0
    |> ifplen(pl0): _
    // masked always 1 in our wire: read m0..m3 at pos2, pos2+=4
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v))].v): mw0
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v + 1))].v): mw1
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v + 2))].v): mw2
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v + 3))].v): mw3
    |> std/grid:stored { ST[11].v: @as(i64, @intCast(mw0)), ST[12].v: @as(i64, @intCast(mw1)), ST[13].v: @as(i64, @intCast(mw2)), ST[14].v: @as(i64, @intCast(mw3)), ST[7].v: ST[7].v + 4 }
    // fh = (fin*17+op)%mod ; fin=(b0>>7)&1 op=b0&15
    |> idv(v: @divTrunc(ST[21].v, 128) * 17 + @rem(ST[21].v, 16)): fh0
    |> std/grid:stored { ST[9].v: @rem(fh0, 1000000007), ST[5].v: 0 }
    // payload checksum j<plen
    |> paychk(): _
    // pos2 += plen ; total += plen ; ck = (ck*31+fh)%mod
    |> idv(v: @rem(ST[16].v * 31 + ST[9].v, 1000000007)): nck
    |> std/grid:stored { ST[7].v: ST[7].v + ST[10].v, ST[15].v: ST[15].v + ST[10].v, ST[16].v: nck }
    |> parses(p: p + 1): q -> q

pub tor ifplen { pl0: i64 } -> i64
ifplen = if(pl0 == 126)
| then
    // plen = (wire[pos2]<<8)|wire[pos2+1] ; pos2+=2
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v))].v): hi
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v + 1))].v): lo
    |> std/grid:stored { ST[10].v: @as(i64, @intCast(hi)) * 256 + @as(i64, @intCast(lo)), ST[7].v: ST[7].v + 2 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[10].v: pl0 }
    |> ret0(): _ -> 0

pub tor w2u { v: i64 } -> u32
w2u -> @as(u32, @intCast(v))
pub tor u2i { v: u32 } -> i64
u2i -> @as(i64, @intCast(v))
// xormk — u32 xor of wire byte with mask key (ST[6])
pub tor xormk { cw: u32 } -> u32
xormk = idv(v: ST[6].v): mkv
    |> w2u(v: mkv): mkw
    |> idw(v: cw ^ mkw): r -> r

pub tor paychk {} -> i64
paychk = if(ST[5].v >= ST[10].v)
| then -> 0
| else
    |> idv(v: @rem(ST[5].v, 4)): rem
    |> ifmk2(rem): _
    |> idw(v: WIRE[@as(usize, @intCast(ST[7].v + ST[5].v))].v): cw
    |> xormk(cw): ch32
    |> u2i(v: ch32): chv
    // fh = (fh*131 + ch) % mod
    |> idv(v: @rem(ST[9].v * 131 + chv, 1000000007)): nfh
    |> std/grid:stored { ST[9].v: nfh, ST[5].v: ST[5].v + 1 }
    |> paychk(): q -> q

pub tor ifmk2 { rem: i64 } -> i64
ifmk2 = if(rem == 1)
| then
    |> std/grid:stored { ST[6].v: ST[12].v }
    |> ret0(): _ -> 0
| else
    |> if(rem == 2)
        | then
            |> std/grid:stored { ST[6].v: ST[13].v }
            |> ret0(): _ -> 0
        | else
            |> if(rem == 3)
                | then
                    |> std/grid:stored { ST[6].v: ST[14].v }
                    |> ret0(): _ -> 0
                | else
                    |> std/grid:stored { ST[6].v: ST[11].v }
                    |> ret0(): _ -> 0

// ---- round driver: 180 rounds of encode+parse ----
pub tor round { r: i64 } -> i64
round = if(r >= 180)
| then -> 0
| else
    |> std/grid:stored { ST[2].v: 0, ST[3].v: r }
    |> encf(idx: 0): _
    |> std/grid:stored { ST[8].v: ST[2].v, ST[7].v: 0 }
    |> parses(p: 0): _
    |> round(r: r + 1): q -> q

std/grid:stored { ST[0].v: 987654321 }
|> genf(i: 0): _
|> round(r: 0): _
|> std/io:print.ln("{{ ST[15].v:d }}")
|> std/io:print.ln("{{ ST[16].v:d }}")

import std/io
import std/grid

std/grid:new(SRC, size: 65600) { v: 0[i64] }
std/grid:new(OUT, size: 200000) { v: 0[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// ST: 0=rng 1=pos/n 2=total_out 3=ck 4=i 5=olen 6=in_ws 7=h 8=cp 9=adv 10=b0 11=tmp 12=rnd 13=j 14=cp2 15=flag
std/grid:stored { ST[0].v: 246801357 }

pub tor idvi { v: i64 } -> i64
idvi -> v

pub tor lcg { d: i64 } -> i64
lcg = idvi(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r
    |> std/grid:stored { ST[0].v: r }
    |> ret0(): _ -> 0

pub tor rndv { d: i64 } -> i64
rndv = lcg(d): _
    |> idvi(v: ST[0].v): r -> r

// ---- enc_cp: encode cp into SRC at pos ST[1], advance ----
pub tor encp { cp: i64 } -> i64
encp = idvi(v: ST[1].v): p
    |> ife1(cp, p): _
    |> ret0(): _ -> 0

pub tor ife1 { cp: i64, p: i64 } -> i64
ife1 = if(cp < 128)
| then
    |> std/grid:stored { SRC[@as(usize, @intCast(p))].v: cp, ST[1].v: p + 1 }
    |> ret0(): _ -> 0
| else
    |> ife2(cp, p): _
    |> ret0(): _ -> 0

pub tor ife2 { cp: i64, p: i64 } -> i64
ife2 = if(cp < 2048)
| then
    |> std/grid:stored { SRC[@as(usize, @intCast(p))].v: 192 | (cp >> 6), SRC[@as(usize, @intCast(p + 1))].v: 128 | (cp & 63), ST[1].v: p + 2 }
    |> ret0(): _ -> 0
| else
    |> ife3(cp, p): _
    |> ret0(): _ -> 0

pub tor ife3 { cp: i64, p: i64 } -> i64
ife3 = if(cp < 65536)
| then
    |> std/grid:stored { SRC[@as(usize, @intCast(p))].v: 224 | (cp >> 12), SRC[@as(usize, @intCast(p + 1))].v: 128 | ((cp >> 6) & 63), SRC[@as(usize, @intCast(p + 2))].v: 128 | (cp & 63), ST[1].v: p + 3 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { SRC[@as(usize, @intCast(p))].v: 240 | (cp >> 18), SRC[@as(usize, @intCast(p + 1))].v: 128 | ((cp >> 12) & 63), SRC[@as(usize, @intCast(p + 2))].v: 128 | ((cp >> 6) & 63), SRC[@as(usize, @intCast(p + 3))].v: 128 | (cp & 63), ST[1].v: p + 4 }
    |> ret0(): _ -> 0

// pushb{byte}: raw byte push
pub tor pushb { byte: i64 } -> i64
pushb = idvi(v: ST[1].v): p
    |> std/grid:stored { SRC[@as(usize, @intCast(p))].v: byte, ST[1].v: p + 1 }
    |> ret0(): _ -> 0

// ---- generator: while ST[1] < 65520 ----
pub tor gen { d: i64 } -> i64
gen = if(ST[1].v >= 65520)
| then -> 0
| else
    |> lcg(d): _
    |> idvi(v: @rem(ST[0].v, 100)): r
    |> idvi(v: ST[1].v): _
    |> dispatch(r): _
    |> gen(d): r2 -> r2

pub tor dispatch { r: i64 } -> i64
dispatch = if(r < 38)
| then
    |> gen-alnum(d: 0): _
    |> ret0(): _ -> 0
| else
    |> d2(r): _
    |> ret0(): _ -> 0

pub tor d2 { r: i64 } -> i64
d2 = if(r < 52)
| then
    |> gen-ws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> d3(r): _
    |> ret0(): _ -> 0

pub tor d3 { r: i64 } -> i64
d3 = if(r < 64)
| then
    |> gen-latin(d: 0): _
    |> ret0(): _ -> 0
| else
    |> d4(r): _
    |> ret0(): _ -> 0

pub tor d4 { r: i64 } -> i64
d4 = if(r < 78)
| then
    |> gen-punct(d: 0): _
    |> ret0(): _ -> 0
| else
    |> d5(r): _
    |> ret0(): _ -> 0

pub tor d5 { r: i64 } -> i64
d5 = if(r < 90)
| then
    |> gen-cjk(d: 0): _
    |> ret0(): _ -> 0
| else
    |> d6(r): _
    |> ret0(): _ -> 0

pub tor d6 { r: i64 } -> i64
d6 = if(r < 97)
| then
    |> gen-hi(d: 0): _
    |> ret0(): _ -> 0
| else
    |> gen-inv(d: 0): _
    |> ret0(): _ -> 0

pub tor gen-alnum { d: i64 } -> i64
gen-alnum = lcg(d): _
    |> idvi(v: @rem(ST[0].v, 62)): k
    |> ifa1(k): cp
    |> encp(cp): _
    |> ret0(): _ -> 0

pub tor ifa1 { k: i64 } -> i64
ifa1 = if(k < 26)
| then -> 65 + k
| else
    |> ifa2(k): r -> r

pub tor ifa2 { k: i64 } -> i64
ifa2 = if(k < 52)
| then -> 97 + (k - 26)
| else -> 48 + (k - 52)

pub tor gen-ws { d: i64 } -> i64
gen-ws = lcg(d): _
    |> idvi(v: @rem(ST[0].v, 6)): w
    |> ifw1(w): cp
    |> encp(cp): _
    |> ret0(): _ -> 0

pub tor ifw1 { w: i64 } -> i64
ifw1 = if(w == 0)
| then -> 32
| else
    |> ifw2(w): r -> r

pub tor ifw2 { w: i64 } -> i64
ifw2 = if(w == 1)
| then -> 9
| else
    |> ifw3(w): r -> r

pub tor ifw3 { w: i64 } -> i64
ifw3 = if(w == 2)
| then -> 10
| else
    |> ifw4(w): r -> r

pub tor ifw4 { w: i64 } -> i64
ifw4 = if(w == 3)
| then -> 13
| else
    |> ifw5(w): r -> r

pub tor ifw5 { w: i64 } -> i64
ifw5 = if(w == 4)
| then -> 160
| else -> 12288

pub tor gen-latin { d: i64 } -> i64
gen-latin = lcg(d): _
    |> idvi(v: @rem(ST[0].v, 3)): g
    |> ifl1(g): _
    |> ret0(): _ -> 0

pub tor ifl1 { g: i64 } -> i64
ifl1 = if(g == 0)
| then
    |> lcg(d: 0): _
    |> idvi(v: 192 + @rem(ST[0].v, 62)): cp
    |> encp(cp): _
    |> ret0(): _ -> 0
| else
    |> ifl2(g): _
    |> ret0(): _ -> 0

pub tor ifl2 { g: i64 } -> i64
ifl2 = if(g == 1)
| then
    |> lcg(d: 0): _
    |> idvi(v: 913 + @rem(ST[0].v, 40)): cp
    |> encp(cp): _
    |> ret0(): _ -> 0
| else
    |> lcg(d: 0): _
    |> idvi(v: 1040 + @rem(ST[0].v, 64)): cp
    |> encp(cp): _
    |> ret0(): _ -> 0

pub tor gen-punct { d: i64 } -> i64
gen-punct = lcg(d): _
    |> idvi(v: ST[0].v & 3): z
    |> idvi(v: ST[0].v): _
    |> ifp1(z): _
    |> ret0(): _ -> 0

pub tor ifp1 { z: i64 } -> i64
ifp1 = if(z == 0)
| then
    |> lcg(d: 0): _
    |> idvi(v: ST[0].v & 3): qi
    |> ifq1(qi): cp
    |> encp(cp): _
    |> ret0(): _ -> 0
| else
    |> lcg(d: 0): _
    |> idvi(v: 65281 + @rem(ST[0].v, 94)): cp
    |> encp(cp): _
    |> ret0(): _ -> 0

pub tor ifq1 { qi: i64 } -> i64
ifq1 = if(qi == 0)
| then -> 8216
| else
    |> ifq2(qi): r -> r

pub tor ifq2 { qi: i64 } -> i64
ifq2 = if(qi == 1)
| then -> 8217
| else
    |> ifq3(qi): r -> r

pub tor ifq3 { qi: i64 } -> i64
ifq3 = if(qi == 2)
| then -> 8220
| else -> 8221

pub tor gen-cjk { d: i64 } -> i64
gen-cjk = lcg(d): _
    |> idvi(v: 19968 + @rem(ST[0].v, 512)): cp
    |> encp(cp): _
    |> ret0(): _ -> 0

pub tor gen-hi { d: i64 } -> i64
gen-hi = lcg(d): _
    |> idvi(v: 128512 + @rem(ST[0].v, 64)): cp
    |> encp(cp): _
    |> ret0(): _ -> 0

pub tor gen-inv { d: i64 } -> i64
gen-inv = lcg(d): _
    |> idvi(v: @rem(ST[0].v, 4)): inv
    |> ifv1(inv): _
    |> ret0(): _ -> 0

pub tor ifv1 { inv: i64 } -> i64
ifv1 = if(inv == 0)
| then
    |> lcg(d: 0): _
    |> idvi(v: 128 + @rem(ST[0].v, 64)): b
    |> pushb(byte: b): _
    |> ret0(): _ -> 0
| else
    |> ifv2(inv): _
    |> ret0(): _ -> 0

pub tor ifv2 { inv: i64 } -> i64
ifv2 = if(inv == 1)
| then
    |> pushb(byte: 192): _
    |> pushb(byte: 175): _
    |> ret0(): _ -> 0
| else
    |> ifv3(inv): _
    |> ret0(): _ -> 0

pub tor ifv3 { inv: i64 } -> i64
ifv3 = if(inv == 2)
| then
    |> pushb(byte: 237): _
    |> pushb(byte: 160): _
    |> pushb(byte: 128): _
    |> ret0(): _ -> 0
| else
    |> pushb(byte: 244): _
    |> pushb(byte: 144): _
    |> pushb(byte: 128): _
    |> pushb(byte: 128): _
    |> ret0(): _ -> 0

// ---- decode+normalize+emit per char ----
// step{i}: decode SRC[i] -> ST[8]=cp ST[9]=adv ; i+=adv; normalize; emit
pub tor step { i: i64, n: i64 } -> i64
step = if(i >= n)
| then -> 0
| else
    |> dec(i, n): _
    |> norm(d: 0): _
    |> step(i: i + ST[9].v, n): r -> r

pub tor dec { i: i64, n: i64 } -> i64
dec = idvi(v: SRC[@as(usize, @intCast(i))].v): b0
    |> std/grid:stored { ST[10].v: b0, ST[9].v: 1, ST[8].v: 65533 }
    |> ifd1(i, n, b0): _
    |> ret0(): _ -> 0

pub tor ifd1 { i: i64, n: i64, b0: i64 } -> i64
ifd1 = if(b0 < 128)
| then
    |> std/grid:stored { ST[8].v: b0 }
    |> ret0(): _ -> 0
| else
    |> ifd2(i, n, b0): _
    |> ret0(): _ -> 0

pub tor ifd2 { i: i64, n: i64, b0: i64 } -> i64
ifd2 = if(b0 >= 194)
| then
    |> ifd2b(i, n, b0): _
    |> ret0(): _ -> 0
| else
    |> ifd3(i, n, b0): _
    |> ret0(): _ -> 0

pub tor ifd2b { i: i64, n: i64, b0: i64 } -> i64
ifd2b = if(b0 <= 223)
| then
    |> ifd21(i, n, b0): _
    |> ret0(): _ -> 0
| else
    |> ifd22(i, n, b0): _
    |> ret0(): _ -> 0

pub tor ifd21 { i: i64, n: i64, b0: i64 } -> i64
ifd21 = if(i + 1 < n)
| then
    |> idvi(v: SRC[@as(usize, @intCast(i + 1))].v & 192): m
    |> ifd21b(i, n, b0, m): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd21b { i: i64, n: i64, b0: i64, m: i64 } -> i64
ifd21b = if(m == 128)
| then
    |> idvi(v: ((b0 & 31) * 64) | (SRC[@as(usize, @intCast(i + 1))].v & 63)): cp
    |> std/grid:stored { ST[8].v: cp, ST[9].v: 2 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd22 { i: i64, n: i64, b0: i64 } -> i64
ifd22 = if(b0 <= 239)
| then
    |> ifd221(i, n, b0): _
    |> ret0(): _ -> 0
| else
    |> ifd222(i, n, b0): _
    |> ret0(): _ -> 0

pub tor ifd221 { i: i64, n: i64, b0: i64 } -> i64
ifd221 = if(i + 2 < n)
| then
    |> idvi(v: SRC[@as(usize, @intCast(i + 1))].v & 192): m1
    |> idvi(v: SRC[@as(usize, @intCast(i + 2))].v & 192): m2
    |> ifd221b(i, n, b0, m1, m2): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd221b { i: i64, n: i64, b0: i64, m1: i64, m2: i64 } -> i64
ifd221b = if(m1 == 128)
| then
    |> ifd221c(i, n, b0, m2): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd221c { i: i64, n: i64, b0: i64, m2: i64 } -> i64
ifd221c = if(m2 == 128)
| then
    |> idvi(v: ((b0 & 15) * 4096) | ((SRC[@as(usize, @intCast(i + 1))].v & 63) * 64) | (SRC[@as(usize, @intCast(i + 2))].v & 63)): c
    |> ifd221d(i, n, c): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd221d { i: i64, n: i64, c: i64 } -> i64
ifd221d = if(c >= 2048)
| then
    |> ifd221e(i, n, c): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd221e { i: i64, n: i64, c: i64 } -> i64
ifd221e = if(c < 55296)
| then
    |> std/grid:stored { ST[8].v: c, ST[9].v: 3 }
    |> ret0(): _ -> 0
| else
    |> ifd221f(i, n, c): _
    |> ret0(): _ -> 0

pub tor ifd221f { i: i64, n: i64, c: i64 } -> i64
ifd221f = if(c > 57343)
| then
    |> std/grid:stored { ST[8].v: c, ST[9].v: 3 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd222 { i: i64, n: i64, b0: i64 } -> i64
ifd222 = if(b0 <= 244)
| then
    |> ifd223(i, n, b0): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd223 { i: i64, n: i64, b0: i64 } -> i64
ifd223 = if(i + 3 < n)
| then
    |> idvi(v: SRC[@as(usize, @intCast(i + 1))].v & 192): m1
    |> idvi(v: SRC[@as(usize, @intCast(i + 2))].v & 192): m2
    |> idvi(v: SRC[@as(usize, @intCast(i + 3))].v & 192): m3
    |> ifd223b(i, n, b0, m1, m2, m3): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd223b { i: i64, n: i64, b0: i64, m1: i64, m2: i64, m3: i64 } -> i64
ifd223b = if(m1 == 128)
| then
    |> ifd223c(i, n, b0, m2, m3): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd223c { i: i64, n: i64, b0: i64, m2: i64, m3: i64 } -> i64
ifd223c = if(m2 == 128)
| then
    |> ifd223d(i, n, b0, m3): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd223d { i: i64, n: i64, b0: i64, m3: i64 } -> i64
ifd223d = if(m3 == 128)
| then
    |> idvi(v: ((b0 & 7) * 262144) | ((SRC[@as(usize, @intCast(i + 1))].v & 63) * 4096) | ((SRC[@as(usize, @intCast(i + 2))].v & 63) * 64) | (SRC[@as(usize, @intCast(i + 3))].v & 63)): c
    |> ifd223e(i, n, c): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd223e { i: i64, n: i64, c: i64 } -> i64
ifd223e = if(c >= 65536)
| then
    |> ifd223f(i, n, c): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd223f { i: i64, n: i64, c: i64 } -> i64
ifd223f = if(c <= 1114111)
| then
    |> std/grid:stored { ST[8].v: c, ST[9].v: 4 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd3 { i: i64, n: i64, b0: i64 } -> i64
ifd3 = if(b0 >= 224)
| then
    |> ifd31(i, n, b0): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifd31 { i: i64, n: i64, b0: i64 } -> i64
ifd31 = if(b0 <= 239)
| then
    |> ifd221(i, n, b0): _
    |> ret0(): _ -> 0
| else
    |> ifd223(i, n, b0): _
    |> ret0(): _ -> 0

// ---- normalize: ST[8]=cp -> map -> emit via emitc ----
pub tor norm { d: i64 } -> i64
norm = idvi(v: ST[8].v): cp
    |> ifn1(cp): _
    |> ret0(): _ -> 0

pub tor ifn1 { cp: i64 } -> i64
ifn1 = if(cp == 32)
| then
    |> ifws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> ifn1b(cp): _
    |> ret0(): _ -> 0

pub tor ifn1b { cp: i64 } -> i64
ifn1b = if(cp == 9)
| then
    |> ifws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> ifn1c(cp): _
    |> ret0(): _ -> 0

pub tor ifn1c { cp: i64 } -> i64
ifn1c = if(cp == 10)
| then
    |> ifws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> ifn1d(cp): _
    |> ret0(): _ -> 0

pub tor ifn1d { cp: i64 } -> i64
ifn1d = if(cp == 13)
| then
    |> ifws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> ifn1e(cp): _
    |> ret0(): _ -> 0

pub tor ifn1e { cp: i64 } -> i64
ifn1e = if(cp == 160)
| then
    |> ifws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> ifn1f(cp): _
    |> ret0(): _ -> 0

pub tor ifn1f { cp: i64 } -> i64
ifn1f = if(cp == 12288)
| then
    |> ifws(d: 0): _
    |> ret0(): _ -> 0
| else
    |> ifnw(cp): _
    |> ret0(): _ -> 0

pub tor ifws { d: i64 } -> i64
ifws = if(ST[6].v == 0)
| then
    |> idvi(v: ST[5].v): p
    |> std/grid:stored { OUT[@as(usize, @intCast(p))].v: 32, ST[5].v: p + 1, ST[6].v: 1 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor ifnw { cp: i64 } -> i64
ifnw = std/grid:stored { ST[6].v: 0, ST[8].v: cp }
    |> ifm1(cp): _
    |> ret0(): _ -> 0

// mapping: cp -> mapped
pub tor ifm1 { cp: i64 } -> i64
ifm1 = if(cp >= 65281)
| then
    |> ifm1b(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm2(cp): _
    |> ret0(): _ -> 0

pub tor ifm1b { cp: i64 } -> i64
ifm1b = if(cp <= 65374)
| then
    |> idvi(v: cp - 65248): m
    |> std/grid:stored { ST[8].v: m }
    |> ifm2(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm2(cp): _
    |> ret0(): _ -> 0

pub tor ifm2 { cp: i64 } -> i64
ifm2 = if(cp >= 65)
| then
    |> ifm2b(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm3(cp): _
    |> ret0(): _ -> 0

pub tor ifm2b { cp: i64 } -> i64
ifm2b = if(cp <= 90)
| then
    |> idvi(v: cp + 32): m
    |> std/grid:stored { ST[8].v: m }
    |> emitc(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm3(cp): _
    |> ret0(): _ -> 0

pub tor ifm3 { cp: i64 } -> i64
ifm3 = if(cp >= 192)
| then
    |> ifm3b(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm4(cp): _
    |> ret0(): _ -> 0

pub tor ifm3b { cp: i64 } -> i64
ifm3b = if(cp <= 214)
| then
    |> idvi(v: cp + 32): m
    |> std/grid:stored { ST[8].v: m }
    |> emitc(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm3c(cp): _
    |> ret0(): _ -> 0

pub tor ifm3c { cp: i64 } -> i64
ifm3c = if(cp >= 216)
| then
    |> ifm3d(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm4(cp): _
    |> ret0(): _ -> 0

pub tor ifm3d { cp: i64 } -> i64
ifm3d = if(cp <= 222)
| then
    |> idvi(v: cp + 32): m
    |> std/grid:stored { ST[8].v: m }
    |> emitc(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm4(cp): _
    |> ret0(): _ -> 0

pub tor ifm4 { cp: i64 } -> i64
ifm4 = if(cp >= 913)
| then
    |> ifm4b(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm5(cp): _
    |> ret0(): _ -> 0

pub tor ifm4b { cp: i64 } -> i64
ifm4b = if(cp <= 929)
| then
    |> idvi(v: cp + 32): m
    |> std/grid:stored { ST[8].v: m }
    |> emitc(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm4c(cp): _
    |> ret0(): _ -> 0

pub tor ifm4c { cp: i64 } -> i64
ifm4c = if(cp >= 931)
| then
    |> ifm4d(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm5(cp): _
    |> ret0(): _ -> 0

pub tor ifm4d { cp: i64 } -> i64
ifm4d = if(cp <= 939)
| then
    |> idvi(v: cp + 32): m
    |> std/grid:stored { ST[8].v: m }
    |> emitc(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm5(cp): _
    |> ret0(): _ -> 0

pub tor ifm5 { cp: i64 } -> i64
ifm5 = if(cp >= 1040)
| then
    |> ifm5b(cp): _
    |> ret0(): _ -> 0
| else
    |> ifm6(cp): _
    |> ret0(): _ -> 0

pub tor ifm5b { cp: i64 } -> i64
ifm5b = if(cp <= 1071)
| then
    |> idvi(v: cp + 32): m
    |> std/grid:stored { ST[8].v: m }
    |> emitc(cp: m): _
    |> ret0(): _ -> 0
| else
    |> ifm6(cp): _
    |> ret0(): _ -> 0

pub tor ifm6 { cp: i64 } -> i64
ifm6 = if(cp == 8216)
| then
    |> emitc(cp: 39): _
    |> ret0(): _ -> 0
| else
    |> ifm7(cp): _
    |> ret0(): _ -> 0

pub tor ifm7 { cp: i64 } -> i64
ifm7 = if(cp == 8217)
| then
    |> emitc(cp: 39): _
    |> ret0(): _ -> 0
| else
    |> ifm8(cp): _
    |> ret0(): _ -> 0

pub tor ifm8 { cp: i64 } -> i64
ifm8 = if(cp == 8220)
| then
    |> emitc(cp: 34): _
    |> ret0(): _ -> 0
| else
    |> ifm9(cp): _
    |> ret0(): _ -> 0

pub tor ifm9 { cp: i64 } -> i64
ifm9 = if(cp == 8221)
| then
    |> emitc(cp: 34): _
    |> ret0(): _ -> 0
| else
    |> emitc(cp): _
    |> ret0(): _ -> 0

// emitc{cp}: encode cp into OUT at ST[5], advance olen
pub tor emitc { cp: i64 } -> i64
emitc = idvi(v: ST[5].v): p
    |> efe1(cp, p): _
    |> ret0(): _ -> 0

pub tor efe1 { cp: i64, p: i64 } -> i64
efe1 = if(cp < 128)
| then
    |> std/grid:stored { OUT[@as(usize, @intCast(p))].v: cp, ST[5].v: p + 1 }
    |> ret0(): _ -> 0
| else
    |> efe2(cp, p): _
    |> ret0(): _ -> 0

pub tor efe2 { cp: i64, p: i64 } -> i64
efe2 = if(cp < 2048)
| then
    |> std/grid:stored { OUT[@as(usize, @intCast(p))].v: 192 | (cp >> 6), OUT[@as(usize, @intCast(p + 1))].v: 128 | (cp & 63), ST[5].v: p + 2 }
    |> ret0(): _ -> 0
| else
    |> efe3(cp, p): _
    |> ret0(): _ -> 0

pub tor efe3 { cp: i64, p: i64 } -> i64
efe3 = if(cp < 65536)
| then
    |> std/grid:stored { OUT[@as(usize, @intCast(p))].v: 224 | (cp >> 12), OUT[@as(usize, @intCast(p + 1))].v: 128 | ((cp >> 6) & 63), OUT[@as(usize, @intCast(p + 2))].v: 128 | (cp & 63), ST[5].v: p + 3 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { OUT[@as(usize, @intCast(p))].v: 240 | (cp >> 18), OUT[@as(usize, @intCast(p + 1))].v: 128 | ((cp >> 12) & 63), OUT[@as(usize, @intCast(p + 2))].v: 128 | ((cp >> 6) & 63), OUT[@as(usize, @intCast(p + 3))].v: 128 | (cp & 63), ST[5].v: p + 4 }
    |> ret0(): _ -> 0

// ---- per-round: reset i/olen/in_ws/h, run step over n, hash, accumulate ----
pub tor hashj { j: i64, olen: i64 } -> i64
hashj = if(j >= olen)
| then -> 0
| else
    |> idvi(v: @rem(ST[7].v * 131 + OUT[@as(usize, @intCast(j))].v, 1000000007)): nh
    |> std/grid:stored { ST[7].v: nh }
    |> hashj(j: j + 1, olen): r -> r

pub tor roundend { olen: i64 } -> i64
roundend = idvi(v: ST[2].v + olen): nt
    |> std/grid:stored { ST[2].v: nt }
    |> idvi(v: @rem(ST[3].v * 31 + ST[7].v, 1000000007)): nc
    |> std/grid:stored { ST[3].v: nc }
    |> ret0(): _ -> 0

pub tor one-round { d: i64 } -> i64
one-round = std/grid:stored { ST[4].v: 0, ST[5].v: 0, ST[6].v: 1, ST[7].v: 0 }
    |> idvi(v: ST[1].v): n
    |> step(i: 0, n): _
    |> idvi(v: ST[5].v): olen
    |> std/grid:stored { ST[7].v: olen }
    |> hashj(j: 0, olen): _
    |> roundend(olen): _
    |> ret0(): _ -> 0

pub tor rounds { r: i64 } -> i64
rounds = if(r >= 40)
| then -> 0
| else
    |> one-round(d: 0): _
    |> rounds(r: r + 1): rr -> rr

// ---- main ----
gen(d: 0): _
|> idvi(v: ST[1].v): _
|> rounds(r: 0): _
|> std/io:print.ln("{{ ST[2].v:d }}")
|> std/io:print.ln("{{ ST[3].v:d }}")

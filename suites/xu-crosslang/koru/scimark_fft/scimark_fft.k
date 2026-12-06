import std/io
import std/grid

std/grid:new(ORIG, size: 2048) { v: 0.0[f64] }
std/grid:new(DATA, size: 2048) { v: 0.0[f64] }
std/grid:new(RND, size: 17) { v: 0[i64] }
std/grid:new(ST, size: 24) { v: 0[i64] }
std/grid:new(F64, size: 8) { v: 0.0[f64] }
std/grid:new(ACC, size: 1) { v: 0.0[f64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idf { v: f64 } -> f64
idf -> v

// ST: 0=idx_i 1=idx_j 2=fill-i 3=rep 4=bit 5=dual 6=b 7=a 8=j-var(bitrev) 9=i-var(bitrev) 10=k(bitrev) 11=dir-sign
// F64: 0=w_real 1=w_imag 2=theta 3=s 4=t 5=s2 6=tmp 7=norm-work
// RNG same as scimark_lu: ST[12]=j0 ST[13]=j1 ; nd -> F64[3] then nd3

pub tor rinit { il: i64 } -> i64
rinit = if(il >= 17)
| then -> 0
| else
    |> idv(v: ST[12].v * 9069): js
    |> idv(v: @divTrunc(js, 65536) + ST[13].v * 9069): j1n
    |> idv(v: @rem(j1n, 32768)): j1m
    |> idv(v: @rem(js, 65536)): j0n
    |> std/grid:stored { RND[@as(usize, @intCast(il))].v: j0n + 65536 * j1m, ST[12].v: j0n, ST[13].v: j1m }
    |> rinit(il: il + 1): q -> q

pub tor nd {} -> f64
nd = idv(v: RND[@as(usize, @intCast(ST[0].v))].v - RND[@as(usize, @intCast(ST[1].v))].v): k
    |> ifnd1(k): _
    |> nd3(): r -> r

pub tor ifnd1 { k: i64 } -> i64
ifnd1 = if(k < 0)
| then
    |> idv(v: k + 2147483647): kn
    |> std/grid:stored { RND[@as(usize, @intCast(ST[1].v))].v: kn, F64[3].v: @as(f64, @floatFromInt(kn)) }
    |> ifnd2(): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { RND[@as(usize, @intCast(ST[1].v))].v: k, F64[3].v: @as(f64, @floatFromInt(k)) }
    |> ifnd2(): _
    |> ret0(): _ -> 0

pub tor ifnd2 {} -> i64
ifnd2 = idv(v: ST[0].v): ii
    |> ifnd2a(ii): _
    |> idv(v: ST[1].v): jj
    |> ifnd2b(jj): _
    |> ret0(): _ -> 0

pub tor ifnd2a { ii: i64 } -> i64
ifnd2a = if(ii == 0)
| then
    |> std/grid:stored { ST[0].v: 16 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[0].v: ii - 1 }
    |> ret0(): _ -> 0

pub tor ifnd2b { jj: i64 } -> i64
ifnd2b = if(jj == 0)
| then
    |> std/grid:stored { ST[1].v: 16 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[1].v: jj - 1 }
    |> ret0(): _ -> 0

pub tor nd3 {} -> f64
nd3 = idf(v: F64[3].v / 2147483647.0): r -> r

// fill orig[0..2047] + data zeros
pub tor fill { i: i64 } -> i64
fill = if(i >= 2048)
| then -> 0
| else
    |> nd(): x
    |> std/grid:stored { ORIG[@as(usize, @intCast(i))].v: x, DATA[@as(usize, @intCast(i))].v: 0.0 }
    |> fill(i: i + 1): q -> q

// ---- bitreverse on DATA (complex pairs at 2*i) ----
pub tor br { i: i64 } -> i64
br = if(i >= 1023)
| then -> 0
| else
    // j in ST[8]; if i<j swap pairs
    |> idv(v: ST[8].v): j
    |> ifbr1(i, j): _
    // k = 512; while k<=j {j-=k;k=@divTrunc(k,2)}; j+=k
    |> std/grid:stored { ST[10].v: 512 }
    |> brk(): _
    // i+=1 -> ST[9]
    |> std/grid:stored { ST[9].v: ST[9].v + 1 }
    |> br(i: ST[9].v): q -> q

pub tor ifbr1 { i: i64, j: i64 } -> i64
ifbr1 = if(i < j)
| then
    // swap DATA[2i]<->DATA[2j], DATA[2i+1]<->DATA[2j+1]
    |> idf(v: DATA[@as(usize, @intCast(2 * i))].v): x1
    |> idf(v: DATA[@as(usize, @intCast(2 * j))].v): x2
    |> idf(v: DATA[@as(usize, @intCast(2 * i + 1))].v): x3
    |> idf(v: DATA[@as(usize, @intCast(2 * j + 1))].v): x4
    |> std/grid:stored { DATA[@as(usize, @intCast(2 * i))].v: x2, DATA[@as(usize, @intCast(2 * j))].v: x1, DATA[@as(usize, @intCast(2 * i + 1))].v: x4, DATA[@as(usize, @intCast(2 * j + 1))].v: x3 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor brk {} -> i64
brk = if(ST[10].v <= ST[8].v)
| then
    |> std/grid:stored { ST[8].v: ST[8].v - ST[10].v, ST[10].v: @divTrunc(ST[10].v, 2) }
    |> brk(): _
    |> ret0(): _ -> 0
| else
    // j += k (k now halved past)
    |> std/grid:stored { ST[8].v: ST[8].v + ST[10].v }
    |> ret0(): _ -> 0

// ---- fft_transform: bitreverse then 10 stages ----
pub tor xform {} -> i64
xform = std/grid:stored { ST[9].v: 0, ST[8].v: 0, ST[10].v: 0 }
    |> br(i: 0): _
    |> std/grid:stored { ST[4].v: 0, ST[5].v: 1 }
    |> stage(): _
    |> ret0(): _ -> 0

pub tor stage {} -> i64
stage = if(ST[4].v >= 10)
| then -> 0
| else
    // w_real=1 w_imag=0; theta=2*dir*pi/(2*dual); s=sin(theta); t=sin(theta/2); s2=2*t*t
    |> std/grid:stored { F64[0].v: 1.0, F64[1].v: 0.0 }
    |> idf(v: @as(f64, @floatFromInt(ST[11].v))): ddir
    |> idf(v: @as(f64, @floatFromInt(ST[5].v))): ddual
    |> idf(v: 2.0 * ddir * 3.141592653589793 / (2.0 * ddual)): theta
    |> std/grid:stored { F64[2].v: theta, F64[3].v: @sin(theta), F64[4].v: @sin(theta * 0.5) }
    |> idf(v: 2.0 * F64[4].v * F64[4].v): s2
    |> std/grid:stored { F64[5].v: s2 }
    // b=0; while b<1024 step handled inside bfly1 (b += 2*dual)
    |> std/grid:stored { ST[6].v: 0 }
    |> bfly1(): _
    // a=1; while a<dual: twiddle + inner butterflies
    |> std/grid:stored { ST[7].v: 1 }
    |> twid(): _
    // dual*=2; bit++
    |> std/grid:stored { ST[5].v: ST[5].v * 2, ST[4].v: ST[4].v + 1 }
    |> stage(): q -> q

// first butterfly pass: b=0; while b<1024: pairs (b, b+dual); b+=2*dual
pub tor bfly1 {} -> i64
bfly1 = if(ST[6].v >= 1024)
| then -> 0
| else
    // i=2*b, j=2*(b+dual)
    |> idv(v: 2 * ST[6].v): bi
    |> idv(v: 2 * (ST[6].v + ST[5].v)): bj
    |> bflyx(bi, bj): _
    |> std/grid:stored { ST[6].v: ST[6].v + ST[5].v * 2 }
    |> bfly1(): q -> q

// shared butterfly on real indices bi,bj (re at even, im at odd)
pub tor bflyx { bi: i64, bj: i64 } -> i64
bflyx = idf(v: DATA[@as(usize, @intCast(bj))].v): wdr
    |> idf(v: DATA[@as(usize, @intCast(bj + 1))].v): wdi
    |> idf(v: DATA[@as(usize, @intCast(bi))].v): ir
    |> idf(v: DATA[@as(usize, @intCast(bi + 1))].v): ii
    // data[j]=data[i]-wd ; data[i]+=wd
    |> std/grid:stored { DATA[@as(usize, @intCast(bj))].v: ir - wdr, DATA[@as(usize, @intCast(bj + 1))].v: ii - wdi, DATA[@as(usize, @intCast(bi))].v: ir + wdr, DATA[@as(usize, @intCast(bi + 1))].v: ii + wdi }
    |> ret0(): _ -> 0

// twiddle loop: a=1; while a<dual: update w, inner butterflies i=2(b+a) j=2(b+a+dual); a++
pub tor twid {} -> i64
twid = if(ST[7].v >= ST[5].v)
| then -> 0
| else
    // tmp_real = w_real - s*w_imag - s2*w_real ; tmp_imag = w_imag + s*w_real - s2*w_imag
    |> idf(v: F64[0].v - F64[3].v * F64[1].v - F64[5].v * F64[0].v): tr
    |> idf(v: F64[1].v + F64[3].v * F64[0].v - F64[5].v * F64[1].v): ti
    |> std/grid:stored { F64[0].v: tr, F64[1].v: ti }
    // inner b loop: b=0; while b<1024 step 2*dual, pairs offset by a
    |> std/grid:stored { ST[6].v: 0 }
    |> bfly2(): _
    |> std/grid:stored { ST[7].v: ST[7].v + 1 }
    |> twid(): q -> q

// bfly2 — twiddle-weighted butterflies: wd = w*z1
pub tor bfly2 {} -> i64
bfly2 = if(ST[6].v >= 1024)
| then -> 0
| else
    // i=2*(b+a), j=2*(b+a+dual)
    |> idv(v: 2 * (ST[6].v + ST[7].v)): bi
    |> idv(v: 2 * (ST[6].v + ST[7].v + ST[5].v)): bj
    // z1 = data[j],data[j+1]; wd = w*z1 (complex mul)
    |> idf(v: DATA[@as(usize, @intCast(bj))].v): z1r
    |> idf(v: DATA[@as(usize, @intCast(bj + 1))].v): z1i
    |> idf(v: F64[0].v * z1r - F64[1].v * z1i): wdr
    |> idf(v: F64[0].v * z1i + F64[1].v * z1r): wdi
    |> idf(v: DATA[@as(usize, @intCast(bi))].v): ir
    |> idf(v: DATA[@as(usize, @intCast(bi + 1))].v): ii
    |> std/grid:stored { DATA[@as(usize, @intCast(bj))].v: ir - wdr, DATA[@as(usize, @intCast(bj + 1))].v: ii - wdi, DATA[@as(usize, @intCast(bi))].v: ir + wdr, DATA[@as(usize, @intCast(bi + 1))].v: ii + wdi }
    |> std/grid:stored { ST[6].v: ST[6].v + ST[5].v * 2 }
    |> bfly2(): q -> q

// ---- rep driver: 200 reps fwd+inv+scale ----
pub tor rep { r: i64 } -> i64
rep = if(r >= 200)
| then -> 0
| else
    // copy ORIG->DATA
    |> cpi(i: 0): _
    // fwd: dir=-1
    |> std/grid:stored { ST[11].v: -1 }
    |> xform(): _
    // acc += |d0|+|d1|+|d[2*((r*7)%512)]|
    |> acc3(r): _
    // inv: dir=+1
    |> std/grid:stored { ST[11].v: 1 }
    |> xform(): _
    // scale data *= 1/1024 ; acc += |d[2*((r*13)%512)]|
    |> std/grid:stored { F64[7].v: 1.0 / 1024.0 }
    |> scpi(i: 0): _
    |> acc1(r): _
    |> rep(r: r + 1): q -> q

pub tor cpi { i: i64 } -> i64
cpi = if(i >= 2048)
| then -> 0
| else
    |> idf(v: ORIG[@as(usize, @intCast(i))].v): x
    |> std/grid:stored { DATA[@as(usize, @intCast(i))].v: x }
    |> cpi(i: i + 1): q -> q

pub tor scpi { i: i64 } -> i64
scpi = if(i >= 2048)
| then -> 0
| else
    |> idf(v: DATA[@as(usize, @intCast(i))].v * F64[7].v): x
    |> std/grid:stored { DATA[@as(usize, @intCast(i))].v: x }
    |> scpi(i: i + 1): q -> q

pub tor acc3 { r: i64 } -> i64
acc3 = idf(v: @abs(DATA[0].v) + @abs(DATA[1].v) + @abs(DATA[@as(usize, @intCast(2 * @rem(r * 7, 512)))].v)): a
    |> idf(v: ACC[0].v + a): na
    |> std/grid:stored { ACC[0].v: na }
    |> ret0(): _ -> 0

pub tor acc1 { r: i64 } -> i64
acc1 = idf(v: @abs(DATA[@as(usize, @intCast(2 * @rem(r * 13, 512)))].v)): a
    |> idf(v: ACC[0].v + a): na
    |> std/grid:stored { ACC[0].v: na }
    |> ret0(): _ -> 0

std/grid:stored { ST[0].v: 4, ST[1].v: 16, ST[12].v: 35473, ST[13].v: 1 }
|> rinit(il: 0): _
|> fill(i: 0): _
|> rep(r: 0): _
|> idf(v: @floor(ACC[0].v * 10.0 + 0.5)): fa
|> idv(v: @as(i64, @intFromFloat(fa))): out
|> std/io:print.ln("{{ out:d }}")

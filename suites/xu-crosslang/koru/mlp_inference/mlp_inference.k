import std/io
import std/grid

std/grid:new(W1, size: 8192) { v: 0.0[f64] }
std/grid:new(B1, size: 128) { v: 0.0[f64] }
std/grid:new(W2, size: 8192) { v: 0.0[f64] }
std/grid:new(B2, size: 64) { v: 0.0[f64] }
std/grid:new(W3, size: 1024) { v: 0.0[f64] }
std/grid:new(B3, size: 16) { v: 0.0[f64] }
std/grid:new(X, size: 64) { v: 0.0[f64] }
std/grid:new(H1, size: 128) { v: 0.0[f64] }
std/grid:new(H2, size: 64) { v: 0.0[f64] }
std/grid:new(ACC, size: 16) { v: 0[i64] }
std/grid:new(F64, size: 8) { v: 0.0[f64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v
pub tor idf { v: f64 } -> f64
idf -> v

// ACC: 0=rng 1=k 2=j 3=smp 4=i 5=base 6=bestc 7=cls_sum
// F64: 0=s 1=bestv 2=logit_acc 3=tmp

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- weight/bias fills ----
pub tor gw1 { i: i64 } -> i64
gw1 = if(i >= 8192)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 255) - 127)) / 1024.0): w
    |> std/grid:stored { W1[@as(usize, @intCast(i))].v: w }
    |> gw1(i: i + 1): q -> q

pub tor gb1 { i: i64 } -> i64
gb1 = if(i >= 128)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 63) - 31)) / 256.0): b
    |> std/grid:stored { B1[@as(usize, @intCast(i))].v: b }
    |> gb1(i: i + 1): q -> q

pub tor gw2 { i: i64 } -> i64
gw2 = if(i >= 8192)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 255) - 127)) / 1024.0): w
    |> std/grid:stored { W2[@as(usize, @intCast(i))].v: w }
    |> gw2(i: i + 1): q -> q

pub tor gb2 { i: i64 } -> i64
gb2 = if(i >= 64)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 63) - 31)) / 256.0): b
    |> std/grid:stored { B2[@as(usize, @intCast(i))].v: b }
    |> gb2(i: i + 1): q -> q

pub tor gw3 { i: i64 } -> i64
gw3 = if(i >= 1024)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 255) - 127)) / 1024.0): w
    |> std/grid:stored { W3[@as(usize, @intCast(i))].v: w }
    |> gw3(i: i + 1): q -> q

pub tor gb3 { i: i64 } -> i64
gb3 = if(i >= 16)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 63) - 31)) / 256.0): b
    |> std/grid:stored { B3[@as(usize, @intCast(i))].v: b }
    |> gb3(i: i + 1): q -> q

// ---- sample driver ----
pub tor smp { s: i64 } -> i64
smp = if(s >= 2000)
| then -> 0
| else
    |> std/grid:stored { ACC[3].v: s }
    |> genx(i: 0): _
    |> l1(j: 0): _
    |> l2(j: 0): _
    |> std/grid:stored { F64[1].v: -1000000000000000000.0, ACC[6].v: 0 }
    |> l3(j: 0): _
    |> clsacc(): _
    |> smp(s: s + 1): q -> q

pub tor genx { i: i64 } -> i64
genx = if(i >= 64)
| then -> 0
| else
    |> lcg(): rr
    |> idf(v: @as(f64, @floatFromInt(@rem(rr, 255) - 127)) / 128.0): xv
    |> std/grid:stored { X[@as(usize, @intCast(i))].v: xv }
    |> genx(i: i + 1): q -> q

// ---- layer 1: j<128, s=B1[j]+sum_i X[i]*W1[j*64+i], relu -> H1 ----
pub tor l1 { j: i64 } -> i64
l1 = if(j >= 128)
| then -> 0
| else
    |> std/grid:stored { F64[0].v: B1[@as(usize, @intCast(j))].v, ACC[4].v: 0, ACC[5].v: j * 64 }
    |> isum1(i: 0): _ -> 0

pub tor isum1 { i: i64 } -> i64
isum1 = if(i >= 64)
| then
    |> relu1(j: ACC[4].v * 0 + @divTrunc(ACC[5].v, 64)): _ -> 0
| else
    |> idf(v: F64[0].v + X[@as(usize, @intCast(i))].v * W1[@as(usize, @intCast(ACC[5].v + i))].v): ns
    |> std/grid:stored { F64[0].v: ns, ACC[4].v: i + 1 }
    |> isum1(i: i + 1): q -> q

pub tor relu1 { j: i64 } -> i64
relu1 = if(F64[0].v > 0.0)
| then
    |> std/grid:stored { H1[@as(usize, @intCast(j))].v: F64[0].v }
    |> l1(j: j + 1): q -> q
| else
    |> std/grid:stored { H1[@as(usize, @intCast(j))].v: 0.0 }
    |> l1(j: j + 1): q -> q

// ---- layer 2: j<64, s=B2[j]+sum_i H1[i]*W2[j*128+i], relu -> H2 ----
pub tor l2 { j: i64 } -> i64
l2 = if(j >= 64)
| then -> 0
| else
    |> std/grid:stored { F64[0].v: B2[@as(usize, @intCast(j))].v, ACC[4].v: 0, ACC[5].v: j * 128 }
    |> isum2(i: 0): _ -> 0

pub tor isum2 { i: i64 } -> i64
isum2 = if(i >= 128)
| then
    |> relu2(j: @divTrunc(ACC[5].v, 128)): _ -> 0
| else
    |> idf(v: F64[0].v + H1[@as(usize, @intCast(i))].v * W2[@as(usize, @intCast(ACC[5].v + i))].v): ns
    |> std/grid:stored { F64[0].v: ns, ACC[4].v: i + 1 }
    |> isum2(i: i + 1): q -> q

pub tor relu2 { j: i64 } -> i64
relu2 = if(F64[0].v > 0.0)
| then
    |> std/grid:stored { H2[@as(usize, @intCast(j))].v: F64[0].v }
    |> l2(j: j + 1): q -> q
| else
    |> std/grid:stored { H2[@as(usize, @intCast(j))].v: 0.0 }
    |> l2(j: j + 1): q -> q

// ---- layer 3: j<16 argmax over B3[j]+sum_i H2[i]*W3[j*64+i] ----
pub tor l3 { j: i64 } -> i64
l3 = if(j >= 16)
| then -> 0
| else
    |> std/grid:stored { F64[0].v: B3[@as(usize, @intCast(j))].v, ACC[4].v: 0, ACC[5].v: j * 64 }
    |> isum3(i: 0): _ -> 0

pub tor isum3 { i: i64 } -> i64
isum3 = if(i >= 64)
| then
    |> argmax(j: @divTrunc(ACC[5].v, 64)): _ -> 0
| else
    |> idf(v: F64[0].v + H2[@as(usize, @intCast(i))].v * W3[@as(usize, @intCast(ACC[5].v + i))].v): ns
    |> std/grid:stored { F64[0].v: ns, ACC[4].v: i + 1 }
    |> isum3(i: i + 1): q -> q

pub tor argmax { j: i64 } -> i64
argmax = if(F64[0].v > F64[1].v)
| then
    |> std/grid:stored { F64[1].v: F64[0].v, ACC[6].v: j }
    |> l3(j: j + 1): q -> q
| else
    |> l3(j: j + 1): q -> q

pub tor clsacc {} -> i64
clsacc = idv(v: ACC[7].v + ACC[6].v): nc
    |> std/grid:stored { ACC[7].v: nc, F64[2].v: F64[2].v + if(F64[1].v < 0.0) 0.0 - F64[1].v else F64[1].v }
    |> ret0(): _ -> 0

std/grid:stored { ACC[0].v: 73737373 }
|> gw1(i: 0): _
|> gb1(i: 0): _
|> gw2(i: 0): _
|> gb2(i: 0): _
|> gw3(i: 0): _
|> gb3(i: 0): _
|> smp(s: 0): _
|> std/io:print.ln("{{ ACC[7].v:d }}")
|> idv(v: @as(i64, @intFromFloat(@floor(F64[2].v * 10.0 + 0.5)))): out
|> std/io:print.ln("{{ out:d }}")

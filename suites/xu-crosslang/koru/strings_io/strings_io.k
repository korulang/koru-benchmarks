import std/io
import std/grid

std/grid:new(SEED, size: 49) { b: 0[u8] }
std/grid:new(S, size: 18816) { b: 0[u8] }
std/grid:new(R, size: 4) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// seed literal
std/grid:stored { SEED[0].b: 97,SEED[1].b: 108,SEED[2].b: 112,SEED[3].b: 104,SEED[4].b: 97,SEED[5].b: 44,SEED[6].b: 98,SEED[7].b: 101,SEED[8].b: 116,SEED[9].b: 97,SEED[10].b: 44,SEED[11].b: 103,SEED[12].b: 97,SEED[13].b: 109,SEED[14].b: 109,SEED[15].b: 97,SEED[16].b: 44,SEED[17].b: 100,SEED[18].b: 101,SEED[19].b: 108,SEED[20].b: 116,SEED[21].b: 97,SEED[22].b: 59,SEED[23].b: 111,SEED[24].b: 109,SEED[25].b: 101,SEED[26].b: 103,SEED[27].b: 97,SEED[28].b: 44,SEED[29].b: 112,SEED[30].b: 104,SEED[31].b: 105,SEED[32].b: 44,SEED[33].b: 99,SEED[34].b: 104,SEED[35].b: 105,SEED[36].b: 59,SEED[37].b: 108,SEED[38].b: 97,SEED[39].b: 109,SEED[40].b: 98,SEED[41].b: 100,SEED[42].b: 97,SEED[43].b: 44,SEED[44].b: 109,SEED[45].b: 117,SEED[46].b: 44,SEED[47].b: 110,SEED[48].b: 117 }

pub tor fill { i: i64 } -> i64
fill = if(i >= 18816)
| then -> 0
| else
    |> std/grid:stored { S[@as(usize, @intCast(i))].b: SEED[@as(usize, @intCast(@rem(i, 49)))].b }
    |> fill(i: i + 1): r -> r

pub tor amap { i: i64 } -> i64
amap = if(i >= 18816)
| then -> 0
| else
    |> ifa(i): r -> r

pub tor ifa { i: i64 } -> i64
ifa = if(S[@as(usize, @intCast(i))].b == 97)
| then
    |> std/grid:stored { S[@as(usize, @intCast(i))].b: 65 }
    |> amap(i: i + 1): r -> r
| else
    |> amap(i: i + 1): r -> r

pub tor cnt { i: i64 } -> i64
cnt = if(i >= 18816)
| then -> 0
| else
    |> ifc(i): r -> r

pub tor ifc { i: i64 } -> i64
ifc = if(S[@as(usize, @intCast(i))].b == 59)
| then
    |> std/grid:stored { R[0].v: R[0].v + 1 }
    |> cnt(i: i + 1): r -> r
| else
    |> cnt(i: i + 1): r -> r

pub tor pfx { i: i64 } -> i64
pfx = if(i >= 18816)
| then -> 0
| else
    |> ifp(i): r -> r

pub tor ifp { i: i64 } -> i64
ifp = if(S[@as(usize, @intCast(i))].b == 65)
| then
    |> ifp2(i): r -> r
| else
    |> pfx(i: i + 1): r -> r

pub tor ifp2 { i: i64 } -> i64
ifp2 = if(i == 0)
| then
    |> std/grid:stored { R[1].v: R[1].v + 1 }
    |> pfx(i: i + 1): r -> r
| else
    |> ifp3(i): r -> r

pub tor ifp3 { i: i64 } -> i64
ifp3 = if(S[@as(usize, @intCast(i - 1))].b == 59)
| then
    |> std/grid:stored { R[1].v: R[1].v + 1 }
    |> pfx(i: i + 1): r -> r
| else
    |> pfx(i: i + 1): r -> r

pub tor ca { i: i64 } -> i64
ca = if(i >= 18816)
| then -> 0
| else
    |> ifca(i): r -> r

pub tor ifca { i: i64 } -> i64
ifca = if(S[@as(usize, @intCast(i))].b == 97)
| then
    |> std/grid:stored { R[2].v: R[2].v + 1 }
    |> ca(i: i + 1): r -> r
| else
    |> ca(i: i + 1): r -> r

// per-iter: len(s)=18816 + parts=R0+1 + sumlen=18816-R0 + prefixA=R1 + counta=R2 + line=18816 + got=256 + rem=18560
// = 18816+ (R0+1) + (18816-R0) + R1 + R2 + 18816 + 256 + 18560
// = 75265 + R1 + R2   (R0 cancels)
// total = 2500 * (75265 + R1 + R2)
fill(i: 0): _
|> amap(i: 0): _
|> cnt(i: 0): _
|> pfx(i: 0): _
|> ca(i: 0): _
|> idvi(v: 75265 + R[1].v + R[2].v): pp
|> idvi(v: pp * 2500): tot
|> std/grid:stored { R[3].v: tot }
|> std/io:print.ln("{{ R[3].v:d }}")

pub tor idvi { v: i64 } -> i64
idvi -> v

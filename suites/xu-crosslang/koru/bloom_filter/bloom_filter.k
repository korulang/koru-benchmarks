import std/io
import std/grid

std/grid:new(BITS, size: 16384) { v: 0[i64] }
std/grid:new(P2, size: 64) { v: 0[i64] }
std/grid:new(ST, size: 12) { v: 0[i64] }

std/grid:stored { P2[0].v: 1, P2[1].v: 2, P2[2].v: 4, P2[3].v: 8, P2[4].v: 16, P2[5].v: 32, P2[6].v: 64, P2[7].v: 128, P2[8].v: 256, P2[9].v: 512, P2[10].v: 1024, P2[11].v: 2048, P2[12].v: 4096, P2[13].v: 8192, P2[14].v: 16384, P2[15].v: 32768, P2[16].v: 65536, P2[17].v: 131072, P2[18].v: 262144, P2[19].v: 524288, P2[20].v: 1048576, P2[21].v: 2097152, P2[22].v: 4194304, P2[23].v: 8388608, P2[24].v: 16777216, P2[25].v: 33554432, P2[26].v: 67108864, P2[27].v: 134217728, P2[28].v: 268435456, P2[29].v: 536870912, P2[30].v: 1073741824, P2[31].v: 2147483648, P2[32].v: 4294967296, P2[33].v: 8589934592, P2[34].v: 17179869184, P2[35].v: 34359738368, P2[36].v: 68719476736, P2[37].v: 137438953472, P2[38].v: 274877906944, P2[39].v: 549755813888, P2[40].v: 1099511627776, P2[41].v: 2199023255552, P2[42].v: 4398046511104, P2[43].v: 8796093022208, P2[44].v: 17592186044416, P2[45].v: 35184372088832, P2[46].v: 70368744177664, P2[47].v: 140737488355328, P2[48].v: 281474976710656, P2[49].v: 562949953421312, P2[50].v: 1125899906842624, P2[51].v: 2251799813685248, P2[52].v: 4503599627370496, P2[53].v: 9007199254740992, P2[54].v: 18014398509481984, P2[55].v: 36028797018963968, P2[56].v: 72057594037927936, P2[57].v: 144115188075855872, P2[58].v: 288230376151711744, P2[59].v: 576460752303423488, P2[60].v: 1152921504606846976, P2[61].v: 2305843009213693952, P2[62].v: 4611686018427387904, P2[63].v: -9223372036854775808 }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=seed 1=i 2=h1 3=h2 4=bit 5=w 6=b 7=phase 8=checksum 9=tmp 10=tmp2 11=hit
// probe{i,val,h1,h2,phase}: bit=(h1+i*h2)&1048575; w=bit>>6; b=bit&63
pub tor probe { i: i64, val: i64, h1: i64, h2: i64, phase: i64 } -> i64
probe = if(i >= 4)
| then -> 0
| else
    |> idv(v: (h1 + i * h2) & 1048575): bit
    |> idv(v: bit >> 6): w
    |> idv(v: bit & 63): b
    |> std/grid:stored { ST[9].v: w, ST[10].v: b }
    |> ifpb(phase): _
    |> probe(i: i + 1, val, h1, h2, phase): r -> r

pub tor ifpb { phase: i64 } -> i64
ifpb = if(phase == 0)
| then
    // add: bits[w] |= 1<<b
    |> idv(v: BITS[@as(usize, @intCast(ST[9].v))].v | P2[@as(usize, @intCast(ST[10].v))].v): nv
    |> std/grid:stored { BITS[@as(usize, @intCast(ST[9].v))].v: nv }
    |> ret0(): _ -> 0
| else
    // contains: test bit; if clear -> miss (ST[11]=0 stop)
    |> idv(v: BITS[@as(usize, @intCast(ST[9].v))].v & P2[@as(usize, @intCast(ST[10].v))].v): t
    |> ifpt(t): _
    |> ret0(): _ -> 0

pub tor ifpt { t: i64 } -> i64
ifpt = if(t == 0)
| then
    |> std/grid:stored { ST[11].v: 0 }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// addv{val}: compute h1,h2 then 4 probes phase0
pub tor addv { val: i64 } -> i64
addv = idv(v: (val * 1103515245 + 12345) & 2147483647): h1
    |> idv(v: (val * 1664525 + 1013904223) & 2147483647): h2
    |> probe(i: 0, val, h1, h2, phase: 0): _
    |> ret0(): _ -> 0

// contains{val}: ST[11]=1 preset; probes phase1; return ST[11]
pub tor contv { val: i64 } -> i64
contv = std/grid:stored { ST[11].v: 1 }
    |> idv(v: (val * 1103515245 + 12345) & 2147483647): h1
    |> idv(v: (val * 1664525 + 1013904223) & 2147483647): h2
    |> probe(i: 0, val, h1, h2, phase: 1): _
    |> idv(v: ST[11].v): r -> r

// drivers
pub tor insloop { i: i64 } -> i64
insloop = if(i >= 200000)
| then -> 0
| else
    |> idv(v: @rem(ST[0].v * 1664525 + 1013904223, 2147483647)): ns
    |> std/grid:stored { ST[0].v: ns }
    |> addv(val: ns): _
    |> insloop(i: i + 1): r -> r

pub tor qryloop { i: i64 } -> i64
qryloop = if(i >= 2000000)
| then -> 0
| else
    |> idv(v: @rem(ST[0].v * 1664525 + 1013904223, 2147483647)): ns
    |> std/grid:stored { ST[0].v: ns }
    |> contv(val: ns): hit
    |> ifqh(hit, ns): _
    |> qryloop(i: i + 1): r -> r

pub tor ifqh { hit: i64, ns: i64 } -> i64
ifqh = if(hit == 1)
| then
    |> idv(v: @rem(ST[8].v * 31 + ns, 1000000007)): nc
    |> std/grid:stored { ST[8].v: nc }
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

std/grid:stored { ST[0].v: 123456789 }
|> insloop(i: 0): _
|> qryloop(i: 0): _
|> std/io:print.ln("{{ ST[8].v:d }}")

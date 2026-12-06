import std/io
import std/grid

std/grid:new(CRCT, size: 256) { v: 0[i64] }
std/grid:new(BUF, size: 180000) { v: 0[i64] }
std/grid:new(KVKEY, size: 8192) { v: -1[i64] }
std/grid:new(KVVAL, size: 8192) { v: 0[i64] }
std/grid:new(ACC, size: 48) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=lsn 2=replayed 3=ck 4=seg 5=blen 6=rec 7=pos 8=seg_rep 9=early 10=i 11=b 12=c 13=j 14=key 15=vlen 16=seed 17=op 18=slot 19=first_tomb 20=dst 21=cur 22=vh 23=p 24=v 25=calc 26=stored 27=k2 28=end 29=start 30=length 31=tmp 32=cls 33=ftop
// G:   0=idx 1=c2 2=i2 3=end2 4=slot2 5=first2 6=k2 7=v2 8=dst2 9=cur2

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- crc table build ----
pub tor crct { i: i64 } -> i64
crct = if(i >= 256)
| then -> 0
| else
    |> std/grid:stored { G[1].v: i, G[12].v: i, G[11].v: 0 }
    |> crctb(): _ -> 0

pub tor crctb {} -> i64
crctb = if(G[11].v >= 8)
| then
    |> std/grid:stored { CRCT[@as(usize, @intCast(G[1].v))].v: G[12].v }
    |> crct(i: G[1].v + 1): q -> q
| else
    |> crcstep(): _ -> 0

pub tor crcstep {} -> i64
crcstep = if(@rem(G[12].v, 2) != 0)
| then
    |> idv(v: 3988292384 ^ @divTrunc(G[12].v, 2)): nc
    |> std/grid:stored { G[12].v: nc, G[11].v: G[11].v + 1 }
    |> crctb(): q -> q
| else
    |> idv(v: @divTrunc(G[12].v, 2)): nc
    |> std/grid:stored { G[12].v: nc, G[11].v: G[11].v + 1 }
    |> crctb(): q -> q

// ---- crc32_slice(start,len) -> produce i64 ----
pub tor crc32 { start: i64, length: i64 } -> i64
crc32 = std/grid:stored { G[2].v: start, G[3].v: start + length, G[1].v: 4294967295 }
    |> crci(): q -> q

pub tor crci {} -> i64
crci = if(G[2].v >= G[3].v)
| then
    |> idv(v: G[1].v ^ 4294967295): r -> r
| else
    |> idv(v: @rem(G[1].v ^ BUF[@as(usize, @intCast(G[2].v))].v, 256)): ix
    |> idv(v: CRCT[@as(usize, @intCast(ix))].v ^ @divTrunc(G[1].v, 256)): nc
    |> std/grid:stored { G[1].v: nc, G[2].v: G[2].v + 1 }
    |> crci(): q -> q

// ---- kv_put(k,v): slot=((k*2654435761)>>16)&8191 ----
pub tor kvput { k: i64, v: i64 } -> i64
kvput = idv(v: @rem(@divTrunc(k * 2654435761, 65536), 8192)): sl
    |> std/grid:stored { G[4].v: sl, G[5].v: -1, G[6].v: k, G[7].v: v }
    |> kvp(): _ -> 0

pub tor kvp {} -> i64
kvp = idv(v: KVKEY[@as(usize, @intCast(G[4].v))].v): cur
    |> std/grid:stored { G[9].v: cur }
    |> kvpc(): _ -> 0

pub tor kvpc {} -> i64
kvpc = if(G[9].v == G[6].v)
| then
    |> std/grid:stored { KVVAL[@as(usize, @intCast(G[4].v))].v: G[7].v }
    |> ret0(): _ -> 0
| else
    |> kvp1(): _ -> 0

pub tor kvp1 {} -> i64
kvp1 = if(G[9].v == -1)
| then
    |> kvpins(): _ -> 0
| else
    |> kvp2(): _ -> 0

pub tor kvpins {} -> i64
kvpins = if(G[5].v != -1)
| then
    |> std/grid:stored { G[8].v: G[5].v }
    |> kvpw(): _ -> 0
| else
    |> std/grid:stored { G[8].v: G[4].v }
    |> kvpw(): _ -> 0

pub tor kvpw {} -> i64
kvpw = std/grid:stored { KVKEY[@as(usize, @intCast(G[8].v))].v: G[6].v, KVVAL[@as(usize, @intCast(G[8].v))].v: G[7].v }
    |> ret0(): _ -> 0

pub tor kvp2 {} -> i64
kvp2 = if(G[9].v == -2)
| then
    |> kvp3(): _ -> 0
| else
    |> kvnext(): _ -> 0

pub tor kvp3 {} -> i64
kvp3 = if(G[5].v == -1)
| then
    |> std/grid:stored { G[5].v: G[4].v }
    |> kvnext(): _ -> 0
| else
    |> kvnext(): _ -> 0

pub tor kvnext {} -> i64
kvnext = std/grid:stored { G[4].v: @rem(G[4].v + 1, 8192) }
    |> kvp(): q -> q

// ---- kv_del(k) ----
pub tor kvdel { k: i64 } -> i64
kvdel = idv(v: @rem(@divTrunc(k * 2654435761, 65536), 8192)): sl
    |> std/grid:stored { G[4].v: sl, G[6].v: k }
    |> kvd(): _ -> 0

pub tor kvd {} -> i64
kvd = idv(v: KVKEY[@as(usize, @intCast(G[4].v))].v): cur
    |> std/grid:stored { G[9].v: cur }
    |> kvdc(): _ -> 0

pub tor kvdc {} -> i64
kvdc = if(G[9].v == -1)
| then
    |> ret0(): _ -> 0
| else
    |> kvd1(): _ -> 0

pub tor kvd1 {} -> i64
kvd1 = if(G[9].v == G[6].v)
| then
    |> std/grid:stored { KVKEY[@as(usize, @intCast(G[4].v))].v: -2, KVVAL[@as(usize, @intCast(G[4].v))].v: 0 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { G[4].v: @rem(G[4].v + 1, 8192) }
    |> kvd(): q -> q

// ---- kv_get(k) -> produce i64 ----
pub tor kvget { k: i64 } -> i64
kvget = idv(v: @rem(@divTrunc(k * 2654435761, 65536), 8192)): sl
    |> std/grid:stored { G[4].v: sl, G[6].v: k }
    |> kvg(): q -> q

pub tor kvg {} -> i64
kvg = idv(v: KVKEY[@as(usize, @intCast(G[4].v))].v): cur
    |> std/grid:stored { G[9].v: cur }
    |> kvgc(): q -> q

pub tor kvgc {} -> i64
kvgc = if(G[9].v == -1)
| then
    |> idv(v: -1): r -> r
| else
    |> kvg1(): q -> q

pub tor kvg1 {} -> i64
kvg1 = if(G[9].v == G[6].v)
| then
    |> idv(v: KVVAL[@as(usize, @intCast(G[4].v))].v): r -> r
| else
    |> std/grid:stored { G[4].v: @rem(G[4].v + 1, 8192) }
    |> kvg(): q -> q

// ---- record write phase ----
pub tor recegen { rec: i64 } -> i64
recegen = if(rec >= 3000)
| then -> 0
| else
    |> lcg(): r1
    |> std/grid:stored { ACC[17].v: if(@rem(r1, 6) == 0) 2 else 1 }
    |> lcg(): r2
    |> std/grid:stored { ACC[14].v: @rem(r2, 4096) }
    |> ifvlen(rec): _ -> 0

pub tor ifvlen { rec: i64 } -> i64
ifvlen = if(ACC[17].v == 1)
| then
    |> lcg(): r3
    |> std/grid:stored { ACC[15].v: 8 + @rem(r3, 32) }
    |> wseed(rec): _ -> 0
| else
    |> std/grid:stored { ACC[15].v: 0 }
    |> wseed(rec): _ -> 0

pub tor wseed { rec: i64 } -> i64
wseed = lcg(): r4
    |> std/grid:stored { ACC[16].v: @rem(@divTrunc(r4, 16), 256), ACC[29].v: ACC[5].v, ACC[13].v: 0 }
    |> whdr(rec): _ -> 0

pub tor whdr { rec: i64 } -> i64
whdr = std/grid:stored {
    BUF[@as(usize, @intCast(ACC[5].v))].v: 87,
    BUF[@as(usize, @intCast(ACC[5].v + 1))].v: 76,
    BUF[@as(usize, @intCast(ACC[5].v + 2))].v: ACC[17].v,
    BUF[@as(usize, @intCast(ACC[5].v + 3))].v: @rem(ACC[1].v ^ ACC[14].v, 256),
    BUF[@as(usize, @intCast(ACC[5].v + 4))].v: @rem(ACC[1].v, 256),
    BUF[@as(usize, @intCast(ACC[5].v + 5))].v: @rem(@divTrunc(ACC[1].v, 256), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 6))].v: @rem(@divTrunc(ACC[1].v, 65536), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 7))].v: @rem(@divTrunc(ACC[1].v, 16777216), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 8))].v: @rem(ACC[14].v, 256),
    BUF[@as(usize, @intCast(ACC[5].v + 9))].v: @rem(@divTrunc(ACC[14].v, 256), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 10))].v: @rem(@divTrunc(ACC[14].v, 65536), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 11))].v: @rem(@divTrunc(ACC[14].v, 16777216), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 12))].v: @rem(ACC[15].v, 256),
    BUF[@as(usize, @intCast(ACC[5].v + 13))].v: @rem(@divTrunc(ACC[15].v, 256), 256),
    ACC[5].v: ACC[5].v + 14 }
    |> wpay(rec): _ -> 0

pub tor wpay { rec: i64 } -> i64
wpay = if(ACC[13].v >= ACC[15].v)
| then
    |> wcrc(rec): _ -> 0
| else
    |> idv(v: @rem(ACC[16].v + ACC[13].v * 13 + ACC[1].v, 256)): bv
    |> std/grid:stored { BUF[@as(usize, @intCast(ACC[5].v))].v: bv, ACC[5].v: ACC[5].v + 1, ACC[13].v: ACC[13].v + 1 }
    |> wpay(rec): q -> q

pub tor wcrc { rec: i64 } -> i64
wcrc = crc32(start: ACC[29].v, length: 14 + ACC[15].v): cv
    |> std/grid:stored { ACC[25].v: cv }
    |> wcrcb(rec): _ -> 0

pub tor wcrcb { rec: i64 } -> i64
wcrcb = std/grid:stored {
    BUF[@as(usize, @intCast(ACC[5].v))].v: @rem(ACC[25].v, 256),
    BUF[@as(usize, @intCast(ACC[5].v + 1))].v: @rem(@divTrunc(ACC[25].v, 256), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 2))].v: @rem(@divTrunc(ACC[25].v, 65536), 256),
    BUF[@as(usize, @intCast(ACC[5].v + 3))].v: @rem(@divTrunc(ACC[25].v, 16777216), 256),
    ACC[5].v: ACC[5].v + 4, ACC[1].v: ACC[1].v + 1, ACC[6].v: rec + 1 }
    |> recegen(rec: ACC[6].v): q -> q

// ---- replay parse ----
pub tor replay { pos: i64 } -> i64
replay = if(pos >= ACC[5].v)
| then -> 0
| else
    |> std/grid:stored { ACC[7].v: pos }
    |> rp1(): _ -> 0

pub tor rp1 {} -> i64
rp1 = if(ACC[7].v + 18 > ACC[5].v)
| then
    |> rpearly(): _ -> 0
| else
    |> rpmagic(): _ -> 0

pub tor rpmagic {} -> i64
rpmagic = if(BUF[@as(usize, @intCast(ACC[7].v))].v != 87)
| then
    |> rpearly(): _ -> 0
| else
    |> rpmagic2(): _ -> 0

pub tor rpmagic2 {} -> i64
rpmagic2 = if(BUF[@as(usize, @intCast(ACC[7].v + 1))].v != 76)
| then
    |> rpearly(): _ -> 0
| else
    |> rpop(): _ -> 0

pub tor rpop {} -> i64
rpop = std/grid:stored { ACC[17].v: BUF[@as(usize, @intCast(ACC[7].v + 2))].v }
    |> rpop1(): _ -> 0

pub tor rpop1 {} -> i64
rpop1 = if(ACC[17].v != 1)
| then
    |> rpop2(): _ -> 0
| else
    |> rpok(): _ -> 0

pub tor rpop2 {} -> i64
rpop2 = if(ACC[17].v != 2)
| then
    |> rpearly(): _ -> 0
| else
    |> rpok(): _ -> 0

pub tor rpok {} -> i64
rpok = std/grid:stored { ACC[15].v: BUF[@as(usize, @intCast(ACC[7].v + 12))].v | (BUF[@as(usize, @intCast(ACC[7].v + 13))].v << 8) }
    |> rp3(): _ -> 0

pub tor rp3 {} -> i64
rp3 = if(ACC[7].v + 18 + ACC[15].v > ACC[5].v)
| then
    |> rpearly(): _ -> 0
| else
    |> rpstored(): _ -> 0

pub tor rpstored {} -> i64
rpstored = std/grid:stored { ACC[26].v: BUF[@as(usize, @intCast(ACC[7].v + 14 + ACC[15].v))].v | (BUF[@as(usize, @intCast(ACC[7].v + 15 + ACC[15].v))].v << 8) | (BUF[@as(usize, @intCast(ACC[7].v + 16 + ACC[15].v))].v << 16) | (BUF[@as(usize, @intCast(ACC[7].v + 17 + ACC[15].v))].v << 24) }
    |> rpcrc(): _ -> 0

pub tor rpcrc {} -> i64
rpcrc = crc32(start: ACC[7].v, length: 14 + ACC[15].v): cv
    |> std/grid:stored { ACC[25].v: cv }
    |> rpcrc2(): _ -> 0

pub tor rpcrc2 {} -> i64
rpcrc2 = if(ACC[25].v != ACC[26].v)
| then
    |> rpearly(): _ -> 0
| else
    |> rpkey(): _ -> 0

pub tor rpkey {} -> i64
rpkey = std/grid:stored { ACC[14].v: BUF[@as(usize, @intCast(ACC[7].v + 8))].v | (BUF[@as(usize, @intCast(ACC[7].v + 9))].v << 8) | (BUF[@as(usize, @intCast(ACC[7].v + 10))].v << 16) | (BUF[@as(usize, @intCast(ACC[7].v + 11))].v << 24) }
    |> rpap(): _ -> 0

// op==1 -> vh hash -> kv_put ; op==2 -> kv_del
pub tor rpap {} -> i64
rpap = if(ACC[17].v == 1)
| then
    |> std/grid:stored { ACC[22].v: 0, ACC[13].v: 0 }
    |> vhash(): _ -> 0
| else
    |> kvdel(k: ACC[14].v): _
    |> rppos(): _ -> 0

pub tor vhash {} -> i64
vhash = if(ACC[13].v >= ACC[15].v)
| then
    |> kvput(k: ACC[14].v, v: ACC[22].v): _
    |> rppos(): _ -> 0
| else
    |> idv(v: @rem(ACC[22].v * 131 + BUF[@as(usize, @intCast(ACC[7].v + 14 + ACC[13].v))].v, 1000000007)): nh
    |> std/grid:stored { ACC[22].v: nh, ACC[13].v: ACC[13].v + 1 }
    |> vhash(): q -> q

pub tor rppos {} -> i64
rppos = std/grid:stored { ACC[8].v: ACC[8].v + 1, ACC[7].v: ACC[7].v + 18 + ACC[15].v }
    |> replay(pos: ACC[7].v): q -> q

pub tor rpearly {} -> i64
rpearly = std/grid:stored { ACC[9].v: 1 }
    |> ret0(): _ -> 0

// ---- segment driver ----
pub tor segloop { seg: i64 } -> i64
segloop = if(seg >= 40)
| then -> 0
| else
    |> std/grid:stored { ACC[4].v: seg, ACC[5].v: 0, ACC[6].v: 0 }
    |> recegen(rec: 0): _
    |> segcorrupt(seg): _ -> 0

pub tor segcorrupt { seg: i64 } -> i64
segcorrupt = if(@rem(seg, 4) == 3)
| then
    |> std/grid:stored { ACC[5].v: ACC[5].v - 7 }
    |> segrep(seg): _ -> 0
| else
    |> segcorrupt2(seg): _ -> 0

pub tor segcorrupt2 { seg: i64 } -> i64
segcorrupt2 = if(@rem(seg, 5) == 4)
| then
    |> std/grid:stored { BUF[@as(usize, @intCast(ACC[5].v - 2))].v: BUF[@as(usize, @intCast(ACC[5].v - 2))].v ^ 1 }
    |> segrep(seg): _ -> 0
| else
    |> segrep(seg): _ -> 0

pub tor segrep { seg: i64 } -> i64
segrep = std/grid:stored { ACC[8].v: 0, ACC[9].v: 0 }
    |> replay(pos: 0): _
    |> idv(v: ACC[2].v + ACC[8].v): nr2
    |> idv(v: @rem(ACC[3].v * 37 + seg * 1009 + ACC[8].v * 17 + ACC[9].v, 1000000007)): nck
    |> std/grid:stored { ACC[2].v: nr2, ACC[3].v: nck, ACC[9].v: 0 }
    |> segloop(seg: seg + 1): q -> q

// ---- final kv fold ----
pub tor kfold { k: i64 } -> i64
kfold = if(k >= 4096)
| then -> 0
| else
    |> kvget(k): gv
    |> ifgv(k, gv): _ -> 0

pub tor ifgv { k: i64, gv: i64 } -> i64
ifgv = if(gv >= 0)
| then
    |> idv(v: @rem(ACC[3].v * 31 + k * 97 + gv, 1000000007)): nck
    |> std/grid:stored { ACC[3].v: nck }
    |> kfold(k: k + 1): q -> q
| else
    |> kfold(k: k + 1): q -> q

std/grid:stored { ACC[0].v: 999888777, ACC[1].v: 1 }
|> crct(i: 0): _
|> segloop(seg: 0): _
|> kfold(k: 0): _
|> std/io:print.ln("{{ ACC[2].v:d }}")
|> std/io:print.ln("{{ ACC[3].v:d }}")

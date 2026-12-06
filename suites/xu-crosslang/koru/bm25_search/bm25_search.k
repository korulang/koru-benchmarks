import std/io
import std/grid

std/grid:new(DOCLEN, size: 6000) { v: 0[i64] }
std/grid:new(DLNORM, size: 6000) { v: 0[i64] }
std/grid:new(SCORES, size: 6000) { v: 0[i64] }
std/grid:new(STAMP, size: 6000) { v: 0[i64] }
std/grid:new(TOUCH, size: 6000) { v: 0[i64] }
std/grid:new(TOPD, size: 10) { v: 0[i64] }
std/grid:new(TOPS, size: 10) { v: 0[i64] }
std/grid:new(QT, size: 5) { v: 0[i64] }
std/grid:new(LUT, size: 16) { v: 0[i64] }
std/grid:new(DF, size: 2049) { v: 0[i64] }
std/grid:new(POSTOFF, size: 2049) { v: 0[i64] }
std/grid:new(CUR, size: 2048) { v: 0[i64] }
std/grid:new(IDF, size: 2048) { v: 0[i64] }
std/grid:new(TMP, size: 64) { v: 0[i64] }
std/grid:new(POSTDOC, size: 340000) { v: 0[i64] }
std/grid:new(POSTTF, size: 340000) { v: 0[i64] }
std/grid:new(RAWD, size: 340000) { v: 0[i64] }
std/grid:new(RAWT, size: 340000) { v: 0[i64] }
std/grid:new(RAWF, size: 340000) { v: 0[i64] }
std/grid:new(ACC, size: 48) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=rng 1=d 2=j 3=dl 4=term 5=cnt 6=p 7=key 8=rawn 9=total_len 10=total_p 11=t 12=i 13=avgdl 14=q 15=qn 16=t_cnt 17=termq 18=p 19=pend 20=doc_i 21=tf 22=sc 23=it 24=k_found 25=pos 26=r 27=tmp 28=b 29=frac 30=x 31=lv 32=n2
// G:   0=t2 1=p2 2=key2 3=cnt2 4=j2 5=dl2 6=d2 7=term2 8=idx 9=off 10=pend2 11=doc2 12=tf2 13=sc2 14=it2 15=stamp2

pub tor lcg {} -> i64
lcg = idv(v: @rem(ACC[0].v * 1103515245 + 12345, 2147483648)): nr
    |> std/grid:stored { ACC[0].v: nr }
    |> idv(v: nr): r -> r

// ---- ilog2_x1000(x) -> produce i64 ----
pub tor ilog2 { x: i64 } -> i64
ilog2 = std/grid:stored { G[0].v: x, G[1].v: 1, ACC[28].v: 0, ACC[30].v: x }
    |> ilog2b(): q -> q

pub tor ilog2b {} -> i64
ilog2b = if(G[0].v >= 2)
| then
    |> idv(v: @divTrunc(G[0].v, 2)): nt
    |> std/grid:stored { G[0].v: nt, G[1].v: G[1].v * 2, ACC[28].v: ACC[28].v + 1 }
    |> ilog2b(): q -> q
| else
    |> ilog2f(): q -> q

pub tor ilog2f {} -> i64
ilog2f = idv(v: @divTrunc((ACC[30].v - G[1].v) * 16, G[1].v)): fr
    |> idv(v: ACC[28].v * 1000 + LUT[@as(usize, @intCast(fr))].v): r -> r

// ---- LUT init + doc generation ----
std/grid:stored { LUT[0].v: 0, LUT[1].v: 87, LUT[2].v: 170, LUT[3].v: 248, LUT[4].v: 322, LUT[5].v: 392, LUT[6].v: 459, LUT[7].v: 524, LUT[8].v: 585, LUT[9].v: 644, LUT[10].v: 700, LUT[11].v: 755, LUT[12].v: 807, LUT[13].v: 858, LUT[14].v: 907, LUT[15].v: 954 }

// per-doc: dl, term gen, insertion sort, run-length -> raw arrays
pub tor docgen { d: i64 } -> i64
docgen = if(d >= 6000)
| then -> 0
| else
    |> std/grid:stored { ACC[1].v: d }
    |> lcg(): r1
    |> std/grid:stored { ACC[3].v: 24 + @rem(r1, 32), DOCLEN[@as(usize, @intCast(d))].v: 24 + @rem(r1, 32), ACC[9].v: ACC[9].v + 24 + @rem(r1, 32) }
    |> termgen(j: 0): _ -> 0

pub tor termgen { j: i64 } -> i64
termgen = if(j >= ACC[3].v)
| then
    |> isort(j: 1): _ -> 0
| else
    |> lcg(): rt
    |> ifhot(rt, j): _ -> 0

pub tor ifhot { rt: i64, j: i64 } -> i64
ifhot = if(@rem(rt, 3) == 0)
| then
    |> lcg(): r2
    |> std/grid:stored { ACC[4].v: @rem(r2, 64), TMP[@as(usize, @intCast(j))].v: @rem(r2, 64) }
    |> termgen(j: j + 1): q -> q
| else
    |> lcg(): r3
    |> std/grid:stored { ACC[4].v: 64 + @rem(r3, 1984), TMP[@as(usize, @intCast(j))].v: 64 + @rem(r3, 1984) }
    |> termgen(j: j + 1): q -> q

// insertion sort tmp[0..dl)
pub tor isort { j: i64 } -> i64
isort = if(j >= ACC[3].v)
| then
    |> runlen(j: 0): _ -> 0
| else
    |> std/grid:stored { ACC[7].v: TMP[@as(usize, @intCast(j))].v, ACC[6].v: j - 1, ACC[2].v: j }
    |> ishp(): _ -> 0

pub tor ishp {} -> i64
ishp = if(ACC[6].v < 0)
| then
    |> istdone(j: ACC[2].v + 1): _ -> 0
| else
    |> ishp2(): _ -> 0

pub tor ishp2 {} -> i64
ishp2 = if(TMP[@as(usize, @intCast(ACC[6].v))].v > ACC[7].v)
| then
    |> std/grid:stored { TMP[@as(usize, @intCast(ACC[6].v + 1))].v: TMP[@as(usize, @intCast(ACC[6].v))].v, ACC[6].v: ACC[6].v - 1 }
    |> ishp(): q -> q
| else
    |> istdone(j: ACC[2].v + 1): _ -> 0

// insert key at p+1: G? use ACC6 already decremented to insertion pos
pub tor istdone { j: i64 } -> i64
istdone = std/grid:stored { TMP[@as(usize, @intCast(ACC[6].v + 1))].v: ACC[7].v }
    |> isort(j): q -> q

// run-length encode sorted tmp -> df/raw
pub tor runlen { j: i64 } -> i64
runlen = if(j >= ACC[3].v)
| then
    |> docgen(d: ACC[1].v + 1): q -> q
| else
    |> std/grid:stored { ACC[4].v: TMP[@as(usize, @intCast(j))].v, ACC[5].v: 1 }
    |> runcnt(j): _ -> 0

pub tor runcnt { j: i64 } -> i64
runcnt = if(j + ACC[5].v < ACC[3].v)
| then
    |> ifrunc(j): _ -> 0
| else
    |> runput(j): _ -> 0

pub tor ifrunc { j: i64 } -> i64
ifrunc = if(TMP[@as(usize, @intCast(j + ACC[5].v))].v == ACC[4].v)
| then
    |> std/grid:stored { ACC[5].v: ACC[5].v + 1 }
    |> runcnt(j): q -> q
| else
    |> runput(j): _ -> 0

pub tor runput { j: i64 } -> i64
runput = std/grid:stored {
    DF[@as(usize, @intCast(ACC[4].v))].v: DF[@as(usize, @intCast(ACC[4].v))].v + 1,
    RAWD[@as(usize, @intCast(ACC[8].v))].v: ACC[1].v,
    RAWT[@as(usize, @intCast(ACC[8].v))].v: ACC[4].v,
    RAWF[@as(usize, @intCast(ACC[8].v))].v: ACC[5].v,
    ACC[8].v: ACC[8].v + 1 }
    |> runlen(j: j + ACC[5].v): q -> q

// ---- postings build ----
pub tor postbuild { t: i64 } -> i64
postbuild = if(t >= 2048)
| then
    |> fillpost(i: 0): _ -> 0
| else
    |> std/grid:stored { POSTOFF[@as(usize, @intCast(t + 1))].v: POSTOFF[@as(usize, @intCast(t))].v + DF[@as(usize, @intCast(t))].v, CUR[@as(usize, @intCast(t))].v: POSTOFF[@as(usize, @intCast(t))].v }
    |> postbuild(t: t + 1): q -> q

pub tor fillpost { i: i64 } -> i64
fillpost = if(i >= ACC[8].v)
| then -> 0
| else
    |> std/grid:stored { G[8].v: RAWT[@as(usize, @intCast(i))].v, G[9].v: CUR[@as(usize, @intCast(RAWT[@as(usize, @intCast(i))].v))].v }
    |> fillp2(i): _ -> 0

pub tor fillp2 { i: i64 } -> i64
fillp2 = std/grid:stored {
    POSTDOC[@as(usize, @intCast(G[9].v))].v: RAWD[@as(usize, @intCast(i))].v,
    POSTTF[@as(usize, @intCast(G[9].v))].v: RAWF[@as(usize, @intCast(i))].v,
    CUR[@as(usize, @intCast(G[8].v))].v: G[9].v + 1 }
    |> fillpost(i: i + 1): q -> q

// ---- idf ----
pub tor idfbuild { t: i64 } -> i64
idfbuild = if(t >= 2048)
| then -> 0
| else
    |> ifidf(t): _ -> 0

pub tor ifidf { t: i64 } -> i64
ifidf = if(DF[@as(usize, @intCast(t))].v > 0)
| then
    |> idv(v: @divTrunc(((6000 - DF[@as(usize, @intCast(t))].v) * 2 + 1) * 1024, DF[@as(usize, @intCast(t))].v * 2 + 1) + 1024): rx
    |> ilog2(x: rx): lv
    |> std/grid:stored { IDF[@as(usize, @intCast(t))].v: lv - 10000 }
    |> idfbuild(t: t + 1): q -> q
| else
    |> idfbuild(t: t + 1): q -> q

// ---- dl_norm + avgdl ----
pub tor dlnorm { d: i64 } -> i64
dlnorm = if(d >= 6000)
| then -> 0
| else
    |> std/grid:stored { DLNORM[@as(usize, @intCast(d))].v: 250 + @divTrunc(750 * DOCLEN[@as(usize, @intCast(d))].v * 100, ACC[13].v) }
    |> dlnorm(d: d + 1): q -> q

// ---- query loop ----
pub tor qloop { q: i64 } -> i64
qloop = if(q > 2000)
| then -> 0
| else
    |> std/grid:stored { ACC[14].v: q }
    |> lcg(): rq1
    |> std/grid:stored { ACC[15].v: 3 + @rem(rq1, 3) }
    |> lcg(): rq2
    |> std/grid:stored { QT[0].v: @rem(rq2, 64) }
    |> qfill(j: 1): _ -> 0

pub tor qfill { j: i64 } -> i64
qfill = if(j >= ACC[15].v)
| then
    |> qscan(ti: 0): _ -> 0
| else
    |> lcg(): rq3
    |> std/grid:stored { QT[@as(usize, @intCast(j))].v: 64 + @rem(rq3, 1984) }
    |> qfill(j: j + 1): q -> q

pub tor qscan { ti: i64 } -> i64
qscan = std/grid:stored { ACC[27].v: ti }
    |> qscan2(): _ -> 0

pub tor qscan2 {} -> i64
qscan2 = if(ACC[27].v >= ACC[15].v)
| then
    |> qtop(i: 0): _ -> 0
| else
    |> std/grid:stored { ACC[17].v: QT[@as(usize, @intCast(ACC[27].v))].v }
    |> qterm(ti: ACC[27].v): _ -> 0

pub tor qterm { ti: i64 } -> i64
qterm = if(IDF[@as(usize, @intCast(ACC[17].v))].v > 0)
| then
    |> std/grid:stored { ACC[23].v: IDF[@as(usize, @intCast(ACC[17].v))].v, ACC[18].v: POSTOFF[@as(usize, @intCast(ACC[17].v))].v, ACC[19].v: POSTOFF[@as(usize, @intCast(ACC[17].v + 1))].v }
    |> qpost(): _ -> 0
| else
    |> qscan(ti: ti + 1): q -> q

pub tor qpost {} -> i64
qpost = if(ACC[18].v >= ACC[19].v)
| then
    |> qscan(ti: ACC[27].v + 1): _ -> 0
| else
    |> qpostep(): _ -> 0

pub tor qpostep {} -> i64
qpostep = idv(v: POSTDOC[@as(usize, @intCast(ACC[18].v))].v): di
    |> idv(v: POSTTF[@as(usize, @intCast(ACC[18].v))].v): tf
    |> idv(v: @divTrunc(ACC[23].v * tf * 2200, tf * 1000 + @divTrunc(12 * DLNORM[@as(usize, @intCast(di))].v, 10))): sc
    |> std/grid:stored { ACC[20].v: di, ACC[21].v: tf, ACC[22].v: sc, ACC[18].v: ACC[18].v + 1 }
    |> qscore(ti: ACC[27].v): _ -> 0

pub tor qscore { ti: i64 } -> i64
qscore = if(STAMP[@as(usize, @intCast(ACC[20].v))].v != ACC[14].v)
| then
    |> std/grid:stored { STAMP[@as(usize, @intCast(ACC[20].v))].v: ACC[14].v, SCORES[@as(usize, @intCast(ACC[20].v))].v: ACC[22].v, TOUCH[@as(usize, @intCast(ACC[16].v))].v: ACC[20].v, ACC[16].v: ACC[16].v + 1 }
    |> qpost(): _ -> 0
| else
    |> std/grid:stored { SCORES[@as(usize, @intCast(ACC[20].v))].v: SCORES[@as(usize, @intCast(ACC[20].v))].v + ACC[22].v }
    |> qpost(): _ -> 0

// ---- top-10 insertion over touched[0..t_cnt) ----
pub tor qtop { i: i64 } -> i64
qtop = if(i >= ACC[16].v)
| then
    |> qckfold(r: 0): _ -> 0
| else
    |> std/grid:stored { ACC[20].v: TOUCH[@as(usize, @intCast(i))].v, ACC[22].v: SCORES[@as(usize, @intCast(TOUCH[@as(usize, @intCast(i))].v))].v }
    |> qtop2(i): _ -> 0

pub tor qtop2 { i: i64 } -> i64
qtop2 = if(ACC[24].v < 10)
| then
    |> qtopins3(i): _ -> 0
| else
    |> qtopcmp(i): _ -> 0

pub tor qtopcmp { i: i64 } -> i64
qtopcmp = if(ACC[22].v > TOPS[9].v)
| then
    |> qtopins3(i): _ -> 0
| else
    |> ifqseq(i): _ -> 0

pub tor ifqseq { i: i64 } -> i64
ifqseq = if(ACC[22].v == TOPS[9].v)
| then
    |> ifqseq2(i): _ -> 0
| else
    |> qtop(i: i + 1): q -> q

pub tor ifqseq2 { i: i64 } -> i64
ifqseq2 = if(ACC[20].v < TOPD[9].v)
| then
    |> qtopins3(i): _ -> 0
| else
    |> qtop(i: i + 1): q -> q

pub tor qtopins3 { i: i64 } -> i64
qtopins3 = if(ACC[24].v < 10)
| then
    |> std/grid:stored { ACC[25].v: ACC[24].v, ACC[24].v: ACC[24].v + 1 }
    |> qshift(i): _ -> 0
| else
    |> std/grid:stored { ACC[25].v: 9 }
    |> qshift(i): _ -> 0

pub tor qshift { i: i64 } -> i64
qshift = if(ACC[25].v > 0)
| then
    |> qsh2(i): _ -> 0
| else
    |> qplace(i): _ -> 0

pub tor qsh2 { i: i64 } -> i64
qsh2 = if(ACC[22].v > TOPS[@as(usize, @intCast(ACC[25].v - 1))].v)
| then
    |> std/grid:stored { TOPS[@as(usize, @intCast(ACC[25].v))].v: TOPS[@as(usize, @intCast(ACC[25].v - 1))].v, TOPD[@as(usize, @intCast(ACC[25].v))].v: TOPD[@as(usize, @intCast(ACC[25].v - 1))].v, ACC[25].v: ACC[25].v - 1 }
    |> qshift(i): q -> q
| else
    |> qsh3(i): _ -> 0

pub tor qsh3 { i: i64 } -> i64
qsh3 = if(ACC[22].v == TOPS[@as(usize, @intCast(ACC[25].v - 1))].v)
| then
    |> ifqsh4(i): _ -> 0
| else
    |> qplace(i): _ -> 0

pub tor ifqsh4 { i: i64 } -> i64
ifqsh4 = if(ACC[20].v < TOPD[@as(usize, @intCast(ACC[25].v - 1))].v)
| then
    |> std/grid:stored { TOPS[@as(usize, @intCast(ACC[25].v))].v: TOPS[@as(usize, @intCast(ACC[25].v - 1))].v, TOPD[@as(usize, @intCast(ACC[25].v))].v: TOPD[@as(usize, @intCast(ACC[25].v - 1))].v, ACC[25].v: ACC[25].v - 1 }
    |> qshift(i): q -> q
| else
    |> qplace(i): _ -> 0

pub tor qplace { i: i64 } -> i64
qplace = std/grid:stored { TOPS[@as(usize, @intCast(ACC[25].v))].v: ACC[22].v, TOPD[@as(usize, @intCast(ACC[25].v))].v: ACC[20].v, ACC[24].v: if(ACC[24].v > 10) 10 else ACC[24].v }
    |> qtop(i: i + 1): q -> q

// ---- ck fold over top[0..k_found) ----
pub tor qckfold { r: i64 } -> i64
qckfold = if(r >= ACC[24].v)
| then
    |> std/grid:stored { ACC[26].v: ACC[26].v + ACC[24].v }
    |> qnext(): _ -> 0
| else
    |> idv(v: @rem(ACC[3].v * 31 + TOPD[@as(usize, @intCast(r))].v * 10007 + TOPS[@as(usize, @intCast(r))].v, 1000000007)): nck
    |> std/grid:stored { ACC[3].v: nck }
    |> qckfold(r: r + 1): q -> q

pub tor qnext {} -> i64
qnext = std/grid:stored { ACC[16].v: 0, ACC[24].v: 0 }
    |> qloop(q: ACC[14].v + 1): q -> q

// ---- main ----
std/grid:stored { ACC[0].v: 777654321, ACC[3].v: 0, ACC[8].v: 0, ACC[9].v: 0, ACC[26].v: 0 }
|> docgen(d: 0): _
|> postbuild(t: 0): _
|> std/grid:stored { ACC[10].v: POSTOFF[2048].v }
|> idv(v: @divTrunc(ACC[9].v * 100, 6000)): av
|> std/grid:stored { ACC[13].v: av }
|> idfbuild(t: 0): _
|> dlnorm(d: 0): _
|> std/grid:stored { ACC[14].v: 0, ACC[16].v: 0, ACC[24].v: 0, ACC[3].v: 0 }
|> qloop(q: 1): _
|> std/io:print.ln("{{ ACC[26].v:d }}")
|> std/io:print.ln("{{ ACC[3].v:d }}")

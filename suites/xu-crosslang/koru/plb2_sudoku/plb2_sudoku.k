import std/io
import std/grid

std/grid:new(RTBL, size: 2916) { v: 0[i64] }
std/grid:new(CTBL, size: 2916) { v: 0[i64] }
std/grid:new(NR, size: 324) { v: 0[i64] }
std/grid:new(SR, size: 729) { v: 0[i64] }
std/grid:new(SC, size: 324) { v: 0[i64] }
std/grid:new(CR, size: 81) { v: 0[i64] }
std/grid:new(CC, size: 81) { v: 0[i64] }
std/grid:new(OUT, size: 81) { v: 0[i64] }
std/grid:new(PUZ, size: 810) { v: 0[i64] }
std/grid:new(ACC, size: 64) { v: 0[i64] }
std/grid:new(G, size: 24) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ACC: 0=depth 1=dir 2=limit 3=c 4=m 5=min_c 6=c2 7=j 8=k 9=rr 10=cc2 11=r 12=v 13=ret 14=min_sc 15=min_c2 16=i 17=ch 18=a 19=round 20=p_idx 21=total 22=pow31 23=chk 24=base 25=scv 26=nr2 27=row 28=col 29=k2 30=rr2 31=cc3 32=r2 33=c0 34=c1 35=c2 36=c3 37=base2 38=j2 39=depth2 40=hints 41=c3i 42=pos2
// G:   0..15 scratch

// ---- aux build: row/col/k loops fill CTBL/RTBL ----
pub tor auxrow { row: i64 } -> i64
auxrow = if(row >= 9)
| then -> 0
| else
    |> auxcol(row, col: 0): _ -> 0

pub tor auxcol { row: i64, col: i64 } -> i64
auxcol = if(col >= 9)
| then
    |> auxrow(row: row + 1): q -> q
| else
    |> std/grid:stored { ACC[27].v: row, ACC[28].v: col }
    |> auxk(k: 0): _ -> 0

pub tor auxk { k: i64 } -> i64
auxk = if(k >= 9)
| then
    |> auxcol(row: ACC[27].v, col: ACC[28].v + 1): q -> q
| else
    |> auxfill(k): _ -> 0

pub tor auxfill { k: i64 } -> i64
auxfill = idv(v: (ACC[27].v * 9 + ACC[28].v) * 9 + k): r
    |> std/grid:stored { ACC[11].v: r, ACC[32].v: ACC[27].v * 9 + ACC[28].v, ACC[33].v: 81 + ACC[27].v * 9 + k, ACC[34].v: 162 + ACC[28].v * 9 + k, ACC[35].v: 243 + @divTrunc(ACC[27].v, 3) * 27 + @divTrunc(ACC[28].v, 3) * 9 + k }
    |> auxw(k): _ -> 0

pub tor auxw { k: i64 } -> i64
auxw = std/grid:stored {
    CTBL[@as(usize, @intCast(ACC[11].v * 4))].v: ACC[32].v,
    CTBL[@as(usize, @intCast(ACC[11].v * 4 + 1))].v: ACC[33].v,
    CTBL[@as(usize, @intCast(ACC[11].v * 4 + 2))].v: ACC[34].v,
    CTBL[@as(usize, @intCast(ACC[11].v * 4 + 3))].v: ACC[35].v }
    |> auxwr(k): _ -> 0

pub tor auxwr { k: i64 } -> i64
auxwr = std/grid:stored {
    RTBL[@as(usize, @intCast(ACC[32].v * 9 + NR[@as(usize, @intCast(ACC[32].v))].v))].v: ACC[11].v,
    NR[@as(usize, @intCast(ACC[32].v))].v: NR[@as(usize, @intCast(ACC[32].v))].v + 1,
    RTBL[@as(usize, @intCast(ACC[33].v * 9 + NR[@as(usize, @intCast(ACC[33].v))].v))].v: ACC[11].v,
    NR[@as(usize, @intCast(ACC[33].v))].v: NR[@as(usize, @intCast(ACC[33].v))].v + 1,
    RTBL[@as(usize, @intCast(ACC[34].v * 9 + NR[@as(usize, @intCast(ACC[34].v))].v))].v: ACC[11].v,
    NR[@as(usize, @intCast(ACC[34].v))].v: NR[@as(usize, @intCast(ACC[34].v))].v + 1,
    RTBL[@as(usize, @intCast(ACC[35].v * 9 + NR[@as(usize, @intCast(ACC[35].v))].v))].v: ACC[11].v,
    NR[@as(usize, @intCast(ACC[35].v))].v: NR[@as(usize, @intCast(ACC[35].v))].v + 1 }
    |> auxk(k: k + 1): q -> q

// ---- sd_update(r,v) -> produce (min_sc<<16)|min_c ----
pub tor sdup { r: i64, v: i64 } -> i64
sdup = std/grid:stored { ACC[11].v: r, ACC[12].v: v, ACC[14].v: 10, ACC[15].v: 0, ACC[6].v: 0 }
    |> sdu1(): q -> q

// pass1: sc[c] += v*128 for 4 constraints
pub tor sdu1 {} -> i64
sdu1 = if(ACC[6].v >= 4)
| then
    |> sdu2(): q -> q
| else
    |> std/grid:stored { ACC[3].v: CTBL[@as(usize, @intCast(ACC[11].v * 4 + ACC[6].v))].v }
    |> sdu1b(): _ -> 0

pub tor sdu1b {} -> i64
sdu1b = std/grid:stored { SC[@as(usize, @intCast(ACC[3].v))].v: SC[@as(usize, @intCast(ACC[3].v))].v + ACC[12].v * 128, ACC[6].v: ACC[6].v + 1 }
    |> sdu1(): q -> q

// pass2: per constraint c, j-loop over 9 rows
pub tor sdu2 {} -> i64
sdu2 = std/grid:stored { ACC[6].v: 0 }
    |> sdu3(): q -> q

pub tor sdu3 {} -> i64
sdu3 = if(ACC[6].v >= 4)
| then
    |> sdufin(): q -> q
| else
    |> std/grid:stored { ACC[3].v: CTBL[@as(usize, @intCast(ACC[11].v * 4 + ACC[6].v))].v, ACC[7].v: 0 }
    |> sdu4(): q -> q

pub tor sdu4 {} -> i64
sdu4 = if(ACC[7].v >= 9)
| then
    |> std/grid:stored { ACC[6].v: ACC[6].v + 1 }
    |> sdu3(): q -> q
| else
    |> std/grid:stored { ACC[9].v: RTBL[@as(usize, @intCast(ACC[3].v * 9 + ACC[7].v))].v }
    |> sdu4b(): _ -> 0

pub tor sdu4b {} -> i64
sdu4b = std/grid:stored { SR[@as(usize, @intCast(ACC[9].v))].v: SR[@as(usize, @intCast(ACC[9].v))].v + ACC[12].v }
    |> sdu5(): _ -> 0

pub tor sdu5 {} -> i64
sdu5 = if(ACC[12].v > 0)
| then
    |> sdu6(): _ -> 0
| else
    |> sdu7(): _ -> 0

// v>0: if sr[rr]==1 -> decrement its 4 constraints' sc, track min
pub tor sdu6 {} -> i64
sdu6 = if(SR[@as(usize, @intCast(ACC[9].v))].v == 1)
| then
    |> std/grid:stored { ACC[8].v: 0 }
    |> sdu6a(): _ -> 0
| else
    |> std/grid:stored { ACC[7].v: ACC[7].v + 1 }
    |> sdu4(): q -> q

pub tor sdu6a {} -> i64
sdu6a = if(ACC[8].v >= 4)
| then
    |> std/grid:stored { ACC[7].v: ACC[7].v + 1 }
    |> sdu4(): q -> q
| else
    |> std/grid:stored { ACC[10].v: CTBL[@as(usize, @intCast(ACC[9].v * 4 + ACC[8].v))].v }
    |> sdu6c(): _ -> 0

pub tor sdu6c {} -> i64
sdu6c = std/grid:stored { SC[@as(usize, @intCast(ACC[10].v))].v: SC[@as(usize, @intCast(ACC[10].v))].v - 1 }
    |> sdu6b(): _ -> 0

pub tor sdu6b {} -> i64
sdu6b = if(SC[@as(usize, @intCast(ACC[10].v))].v < ACC[14].v)
| then
    |> std/grid:stored { ACC[14].v: SC[@as(usize, @intCast(ACC[10].v))].v, ACC[15].v: ACC[10].v, ACC[8].v: ACC[8].v + 1 }
    |> sdu6a(): q -> q
| else
    |> std/grid:stored { ACC[8].v: ACC[8].v + 1 }
    |> sdu6a(): q -> q

// v<0: if sr[rr]==0 -> restore its 4 constraints' sc
pub tor sdu7 {} -> i64
sdu7 = if(SR[@as(usize, @intCast(ACC[9].v))].v == 0)
| then
    |> std/grid:stored { ACC[8].v: 0 }
    |> sdu7a(): _ -> 0
| else
    |> std/grid:stored { ACC[7].v: ACC[7].v + 1 }
    |> sdu4(): q -> q

pub tor sdu7a {} -> i64
sdu7a = if(ACC[8].v >= 4)
| then
    |> std/grid:stored { ACC[7].v: ACC[7].v + 1 }
    |> sdu4(): q -> q
| else
    |> std/grid:stored { ACC[10].v: CTBL[@as(usize, @intCast(ACC[9].v * 4 + ACC[8].v))].v }
    |> sdu7c(): _ -> 0

pub tor sdu7c {} -> i64
sdu7c = std/grid:stored { SC[@as(usize, @intCast(ACC[10].v))].v: SC[@as(usize, @intCast(ACC[10].v))].v + 1, ACC[8].v: ACC[8].v + 1 }
    |> sdu7a(): q -> q

pub tor sdufin {} -> i64
sdufin = idv(v: ACC[14].v * 65536 + ACC[15].v): r -> r

// ---- puzzle char tables: 10 puzzles x 81 = 810 cells ----
// puzzle strings embedded as char codes
std/grid:stored { PUZ[0].v: 56, PUZ[1].v: 46, PUZ[2].v: 46, PUZ[3].v: 46, PUZ[4].v: 46, PUZ[5].v: 46, PUZ[6].v: 46, PUZ[7].v: 46, PUZ[8].v: 46, PUZ[9].v: 46, PUZ[10].v: 46, PUZ[11].v: 51, PUZ[12].v: 54, PUZ[13].v: 46, PUZ[14].v: 46, PUZ[15].v: 46, PUZ[16].v: 46, PUZ[17].v: 46, PUZ[18].v: 46, PUZ[19].v: 55, PUZ[20].v: 46, PUZ[21].v: 46, PUZ[22].v: 57, PUZ[23].v: 46, PUZ[24].v: 50, PUZ[25].v: 46, PUZ[26].v: 46, PUZ[27].v: 46, PUZ[28].v: 53, PUZ[29].v: 46, PUZ[30].v: 46, PUZ[31].v: 46, PUZ[32].v: 55, PUZ[33].v: 46, PUZ[34].v: 46, PUZ[35].v: 46, PUZ[36].v: 46, PUZ[37].v: 46, PUZ[38].v: 46, PUZ[39].v: 46, PUZ[40].v: 52, PUZ[41].v: 53, PUZ[42].v: 55, PUZ[43].v: 46, PUZ[44].v: 46, PUZ[45].v: 46, PUZ[46].v: 46, PUZ[47].v: 46, PUZ[48].v: 49, PUZ[49].v: 46, PUZ[50].v: 46, PUZ[51].v: 46, PUZ[52].v: 51, PUZ[53].v: 46, PUZ[54].v: 46, PUZ[55].v: 46, PUZ[56].v: 49, PUZ[57].v: 46, PUZ[58].v: 46, PUZ[59].v: 46, PUZ[60].v: 46, PUZ[61].v: 54, PUZ[62].v: 56, PUZ[63].v: 46, PUZ[64].v: 46, PUZ[65].v: 56, PUZ[66].v: 53, PUZ[67].v: 46, PUZ[68].v: 46, PUZ[69].v: 46, PUZ[70].v: 49, PUZ[71].v: 46, PUZ[72].v: 46, PUZ[73].v: 57, PUZ[74].v: 46, PUZ[75].v: 46, PUZ[76].v: 46, PUZ[77].v: 46, PUZ[78].v: 52, PUZ[79].v: 46, PUZ[80].v: 46, PUZ[81].v: 46, PUZ[82].v: 46, PUZ[83].v: 51, PUZ[84].v: 46, PUZ[85].v: 50, PUZ[86].v: 46, PUZ[87].v: 54, PUZ[88].v: 46, PUZ[89].v: 46, PUZ[90].v: 57, PUZ[91].v: 46, PUZ[92].v: 46, PUZ[93].v: 51, PUZ[94].v: 46, PUZ[95].v: 53, PUZ[96].v: 46, PUZ[97].v: 46, PUZ[98].v: 49, PUZ[99].v: 46, PUZ[100].v: 46, PUZ[101].v: 49, PUZ[102].v: 56, PUZ[103].v: 46, PUZ[104].v: 54, PUZ[105].v: 52, PUZ[106].v: 46, PUZ[107].v: 46, PUZ[108].v: 46, PUZ[109].v: 46, PUZ[110].v: 56, PUZ[111].v: 49, PUZ[112].v: 46, PUZ[113].v: 50, PUZ[114].v: 57, PUZ[115].v: 46, PUZ[116].v: 46, PUZ[117].v: 55, PUZ[118].v: 46, PUZ[119].v: 46, PUZ[120].v: 46, PUZ[121].v: 46, PUZ[122].v: 46, PUZ[123].v: 46, PUZ[124].v: 46, PUZ[125].v: 56, PUZ[126].v: 46, PUZ[127].v: 46, PUZ[128].v: 54, PUZ[129].v: 55, PUZ[130].v: 46, PUZ[131].v: 56, PUZ[132].v: 50, PUZ[133].v: 46, PUZ[134].v: 46, PUZ[135].v: 46, PUZ[136].v: 46, PUZ[137].v: 50, PUZ[138].v: 54, PUZ[139].v: 46, PUZ[140].v: 57, PUZ[141].v: 53, PUZ[142].v: 46, PUZ[143].v: 46, PUZ[144].v: 56, PUZ[145].v: 46, PUZ[146].v: 46, PUZ[147].v: 50, PUZ[148].v: 46, PUZ[149].v: 51, PUZ[150].v: 46, PUZ[151].v: 46, PUZ[152].v: 57, PUZ[153].v: 46, PUZ[154].v: 46, PUZ[155].v: 53, PUZ[156].v: 46, PUZ[157].v: 49, PUZ[158].v: 46, PUZ[159].v: 51, PUZ[160].v: 46, PUZ[161].v: 46, PUZ[162].v: 52, PUZ[163].v: 46, PUZ[164].v: 46, PUZ[165].v: 46, PUZ[166].v: 46, PUZ[167].v: 46, PUZ[168].v: 56, PUZ[169].v: 46, PUZ[170].v: 53, PUZ[171].v: 46, PUZ[172].v: 51, PUZ[173].v: 46, PUZ[174].v: 46, PUZ[175].v: 46, PUZ[176].v: 46, PUZ[177].v: 46, PUZ[178].v: 46, PUZ[179].v: 46, PUZ[180].v: 46, PUZ[181].v: 46, PUZ[182].v: 46, PUZ[183].v: 55, PUZ[184].v: 46, PUZ[185].v: 46, PUZ[186].v: 46, PUZ[187].v: 46, PUZ[188].v: 46, PUZ[189].v: 46, PUZ[190].v: 50, PUZ[191].v: 46, PUZ[192].v: 46, PUZ[193].v: 46, PUZ[194].v: 46, PUZ[195].v: 46, PUZ[196].v: 54, PUZ[197].v: 46, PUZ[198].v: 46, PUZ[199].v: 46, PUZ[200].v: 46, PUZ[201].v: 46, PUZ[202].v: 56, PUZ[203].v: 46, PUZ[204].v: 52, PUZ[205].v: 46, PUZ[206].v: 46, PUZ[207].v: 46, PUZ[208].v: 46, PUZ[209].v: 46, PUZ[210].v: 46, PUZ[211].v: 49, PUZ[212].v: 46, PUZ[213].v: 46, PUZ[214].v: 46, PUZ[215].v: 46, PUZ[216].v: 46, PUZ[217].v: 46, PUZ[218].v: 46, PUZ[219].v: 54, PUZ[220].v: 46, PUZ[221].v: 51, PUZ[222].v: 46, PUZ[223].v: 55, PUZ[224].v: 46, PUZ[225].v: 53, PUZ[226].v: 46, PUZ[227].v: 46, PUZ[228].v: 50, PUZ[229].v: 46, PUZ[230].v: 46, PUZ[231].v: 46, PUZ[232].v: 46, PUZ[233].v: 46, PUZ[234].v: 49, PUZ[235].v: 46, PUZ[236].v: 52, PUZ[237].v: 46, PUZ[238].v: 46, PUZ[239].v: 46, PUZ[240].v: 46, PUZ[241].v: 46, PUZ[242].v: 46, PUZ[243].v: 53, PUZ[244].v: 50, PUZ[245].v: 46, PUZ[246].v: 46, PUZ[247].v: 46, PUZ[248].v: 54, PUZ[249].v: 46, PUZ[250].v: 46, PUZ[251].v: 46, PUZ[252].v: 46, PUZ[253].v: 46, PUZ[254].v: 46, PUZ[255].v: 46, PUZ[256].v: 46, PUZ[257].v: 46, PUZ[258].v: 55, PUZ[259].v: 46, PUZ[260].v: 49, PUZ[261].v: 51, PUZ[262].v: 46, PUZ[263].v: 46, PUZ[264].v: 46, PUZ[265].v: 46, PUZ[266].v: 46, PUZ[267].v: 46, PUZ[268].v: 46, PUZ[269].v: 46, PUZ[270].v: 46, PUZ[271].v: 46, PUZ[272].v: 46, PUZ[273].v: 52, PUZ[274].v: 46, PUZ[275].v: 46, PUZ[276].v: 56, PUZ[277].v: 46, PUZ[278].v: 46, PUZ[279].v: 54, PUZ[280].v: 46, PUZ[281].v: 46, PUZ[282].v: 46, PUZ[283].v: 46, PUZ[284].v: 46, PUZ[285].v: 46, PUZ[286].v: 53, PUZ[287].v: 46, PUZ[288].v: 46, PUZ[289].v: 46, PUZ[290].v: 46, PUZ[291].v: 46, PUZ[292].v: 46, PUZ[293].v: 46, PUZ[294].v: 46, PUZ[295].v: 46, PUZ[296].v: 46, PUZ[297].v: 46, PUZ[298].v: 52, PUZ[299].v: 49, PUZ[300].v: 56, PUZ[301].v: 46, PUZ[302].v: 46, PUZ[303].v: 46, PUZ[304].v: 46, PUZ[305].v: 46, PUZ[306].v: 46, PUZ[307].v: 46, PUZ[308].v: 46, PUZ[309].v: 46, PUZ[310].v: 51, PUZ[311].v: 46, PUZ[312].v: 46, PUZ[313].v: 50, PUZ[314].v: 46, PUZ[315].v: 46, PUZ[316].v: 46, PUZ[317].v: 56, PUZ[318].v: 55, PUZ[319].v: 46, PUZ[320].v: 46, PUZ[321].v: 46, PUZ[322].v: 46, PUZ[323].v: 46, PUZ[324].v: 54, PUZ[325].v: 46, PUZ[326].v: 46, PUZ[327].v: 46, PUZ[328].v: 46, PUZ[329].v: 46, PUZ[330].v: 56, PUZ[331].v: 46, PUZ[332].v: 51, PUZ[333].v: 46, PUZ[334].v: 52, PUZ[335].v: 46, PUZ[336].v: 55, PUZ[337].v: 46, PUZ[338].v: 46, PUZ[339].v: 46, PUZ[340].v: 46, PUZ[341].v: 46, PUZ[342].v: 46, PUZ[343].v: 46, PUZ[344].v: 46, PUZ[345].v: 46, PUZ[346].v: 46, PUZ[347].v: 46, PUZ[348].v: 46, PUZ[349].v: 46, PUZ[350].v: 46, PUZ[351].v: 46, PUZ[352].v: 46, PUZ[353].v: 46, PUZ[354].v: 53, PUZ[355].v: 46, PUZ[356].v: 52, PUZ[357].v: 46, PUZ[358].v: 55, PUZ[359].v: 46, PUZ[360].v: 51, PUZ[361].v: 46, PUZ[362].v: 46, PUZ[363].v: 50, PUZ[364].v: 46, PUZ[365].v: 46, PUZ[366].v: 46, PUZ[367].v: 46, PUZ[368].v: 46, PUZ[369].v: 49, PUZ[370].v: 46, PUZ[371].v: 54, PUZ[372].v: 46, PUZ[373].v: 46, PUZ[374].v: 46, PUZ[375].v: 46, PUZ[376].v: 46, PUZ[377].v: 46, PUZ[378].v: 46, PUZ[379].v: 50, PUZ[380].v: 46, PUZ[381].v: 46, PUZ[382].v: 46, PUZ[383].v: 46, PUZ[384].v: 46, PUZ[385].v: 53, PUZ[386].v: 46, PUZ[387].v: 46, PUZ[388].v: 46, PUZ[389].v: 46, PUZ[390].v: 46, PUZ[391].v: 56, PUZ[392].v: 46, PUZ[393].v: 54, PUZ[394].v: 46, PUZ[395].v: 46, PUZ[396].v: 46, PUZ[397].v: 46, PUZ[398].v: 46, PUZ[399].v: 46, PUZ[400].v: 49, PUZ[401].v: 46, PUZ[402].v: 46, PUZ[403].v: 46, PUZ[404].v: 46, PUZ[405].v: 52, PUZ[406].v: 56, PUZ[407].v: 46, PUZ[408].v: 51, PUZ[409].v: 46, PUZ[410].v: 46, PUZ[411].v: 46, PUZ[412].v: 46, PUZ[413].v: 46, PUZ[414].v: 46, PUZ[415].v: 46, PUZ[416].v: 46, PUZ[417].v: 46, PUZ[418].v: 46, PUZ[419].v: 46, PUZ[420].v: 46, PUZ[421].v: 55, PUZ[422].v: 49, PUZ[423].v: 46, PUZ[424].v: 50, PUZ[425].v: 46, PUZ[426].v: 46, PUZ[427].v: 46, PUZ[428].v: 46, PUZ[429].v: 46, PUZ[430].v: 46, PUZ[431].v: 46, PUZ[432].v: 55, PUZ[433].v: 46, PUZ[434].v: 53, PUZ[435].v: 46, PUZ[436].v: 46, PUZ[437].v: 46, PUZ[438].v: 46, PUZ[439].v: 54, PUZ[440].v: 46, PUZ[441].v: 46, PUZ[442].v: 46, PUZ[443].v: 46, PUZ[444].v: 50, PUZ[445].v: 46, PUZ[446].v: 46, PUZ[447].v: 56, PUZ[448].v: 46, PUZ[449].v: 46, PUZ[450].v: 46, PUZ[451].v: 46, PUZ[452].v: 46, PUZ[453].v: 46, PUZ[454].v: 46, PUZ[455].v: 46, PUZ[456].v: 46, PUZ[457].v: 46, PUZ[458].v: 46, PUZ[459].v: 46, PUZ[460].v: 46, PUZ[461].v: 49, PUZ[462].v: 46, PUZ[463].v: 55, PUZ[464].v: 54, PUZ[465].v: 46, PUZ[466].v: 46, PUZ[467].v: 46, PUZ[468].v: 51, PUZ[469].v: 46, PUZ[470].v: 46, PUZ[471].v: 46, PUZ[472].v: 46, PUZ[473].v: 46, PUZ[474].v: 52, PUZ[475].v: 46, PUZ[476].v: 46, PUZ[477].v: 46, PUZ[478].v: 46, PUZ[479].v: 46, PUZ[480].v: 46, PUZ[481].v: 53, PUZ[482].v: 46, PUZ[483].v: 46, PUZ[484].v: 46, PUZ[485].v: 46, PUZ[486].v: 46, PUZ[487].v: 46, PUZ[488].v: 46, PUZ[489].v: 46, PUZ[490].v: 49, PUZ[491].v: 52, PUZ[492].v: 46, PUZ[493].v: 46, PUZ[494].v: 46, PUZ[495].v: 46, PUZ[496].v: 51, PUZ[497].v: 46, PUZ[498].v: 46, PUZ[499].v: 46, PUZ[500].v: 46, PUZ[501].v: 50, PUZ[502].v: 46, PUZ[503].v: 46, PUZ[504].v: 46, PUZ[505].v: 55, PUZ[506].v: 46, PUZ[507].v: 46, PUZ[508].v: 46, PUZ[509].v: 46, PUZ[510].v: 46, PUZ[511].v: 46, PUZ[512].v: 46, PUZ[513].v: 46, PUZ[514].v: 46, PUZ[515].v: 46, PUZ[516].v: 57, PUZ[517].v: 46, PUZ[518].v: 46, PUZ[519].v: 46, PUZ[520].v: 51, PUZ[521].v: 46, PUZ[522].v: 54, PUZ[523].v: 46, PUZ[524].v: 49, PUZ[525].v: 46, PUZ[526].v: 46, PUZ[527].v: 46, PUZ[528].v: 46, PUZ[529].v: 46, PUZ[530].v: 46, PUZ[531].v: 46, PUZ[532].v: 46, PUZ[533].v: 46, PUZ[534].v: 46, PUZ[535].v: 46, PUZ[536].v: 46, PUZ[537].v: 46, PUZ[538].v: 56, PUZ[539].v: 46, PUZ[540].v: 50, PUZ[541].v: 46, PUZ[542].v: 46, PUZ[543].v: 46, PUZ[544].v: 46, PUZ[545].v: 46, PUZ[546].v: 49, PUZ[547].v: 46, PUZ[548].v: 52, PUZ[549].v: 46, PUZ[550].v: 46, PUZ[551].v: 46, PUZ[552].v: 46, PUZ[553].v: 53, PUZ[554].v: 46, PUZ[555].v: 54, PUZ[556].v: 46, PUZ[557].v: 46, PUZ[558].v: 46, PUZ[559].v: 46, PUZ[560].v: 46, PUZ[561].v: 55, PUZ[562].v: 46, PUZ[563].v: 56, PUZ[564].v: 46, PUZ[565].v: 46, PUZ[566].v: 46, PUZ[567].v: 46, PUZ[568].v: 46, PUZ[569].v: 46, PUZ[570].v: 46, PUZ[571].v: 46, PUZ[572].v: 46, PUZ[573].v: 53, PUZ[574].v: 50, PUZ[575].v: 46, PUZ[576].v: 46, PUZ[577].v: 56, PUZ[578].v: 46, PUZ[579].v: 52, PUZ[580].v: 46, PUZ[581].v: 46, PUZ[582].v: 46, PUZ[583].v: 46, PUZ[584].v: 46, PUZ[585].v: 46, PUZ[586].v: 51, PUZ[587].v: 46, PUZ[588].v: 46, PUZ[589].v: 46, PUZ[590].v: 57, PUZ[591].v: 46, PUZ[592].v: 46, PUZ[593].v: 46, PUZ[594].v: 53, PUZ[595].v: 46, PUZ[596].v: 49, PUZ[597].v: 46, PUZ[598].v: 46, PUZ[599].v: 46, PUZ[600].v: 54, PUZ[601].v: 46, PUZ[602].v: 46, PUZ[603].v: 50, PUZ[604].v: 46, PUZ[605].v: 46, PUZ[606].v: 55, PUZ[607].v: 46, PUZ[608].v: 46, PUZ[609].v: 46, PUZ[610].v: 46, PUZ[611].v: 46, PUZ[612].v: 46, PUZ[613].v: 46, PUZ[614].v: 46, PUZ[615].v: 51, PUZ[616].v: 46, PUZ[617].v: 46, PUZ[618].v: 46, PUZ[619].v: 46, PUZ[620].v: 46, PUZ[621].v: 54, PUZ[622].v: 46, PUZ[623].v: 46, PUZ[624].v: 46, PUZ[625].v: 49, PUZ[626].v: 46, PUZ[627].v: 46, PUZ[628].v: 46, PUZ[629].v: 46, PUZ[630].v: 46, PUZ[631].v: 46, PUZ[632].v: 46, PUZ[633].v: 46, PUZ[634].v: 46, PUZ[635].v: 46, PUZ[636].v: 55, PUZ[637].v: 46, PUZ[638].v: 52, PUZ[639].v: 46, PUZ[640].v: 46, PUZ[641].v: 46, PUZ[642].v: 46, PUZ[643].v: 46, PUZ[644].v: 46, PUZ[645].v: 46, PUZ[646].v: 51, PUZ[647].v: 46, PUZ[648].v: 54, PUZ[649].v: 46, PUZ[650].v: 50, PUZ[651].v: 46, PUZ[652].v: 53, PUZ[653].v: 46, PUZ[654].v: 46, PUZ[655].v: 46, PUZ[656].v: 46, PUZ[657].v: 46, PUZ[658].v: 46, PUZ[659].v: 46, PUZ[660].v: 46, PUZ[661].v: 46, PUZ[662].v: 51, PUZ[663].v: 46, PUZ[664].v: 52, PUZ[665].v: 46, PUZ[666].v: 46, PUZ[667].v: 46, PUZ[668].v: 46, PUZ[669].v: 46, PUZ[670].v: 46, PUZ[671].v: 46, PUZ[672].v: 46, PUZ[673].v: 46, PUZ[674].v: 46, PUZ[675].v: 52, PUZ[676].v: 51, PUZ[677].v: 46, PUZ[678].v: 46, PUZ[679].v: 46, PUZ[680].v: 56, PUZ[681].v: 46, PUZ[682].v: 46, PUZ[683].v: 46, PUZ[684].v: 46, PUZ[685].v: 49, PUZ[686].v: 46, PUZ[687].v: 46, PUZ[688].v: 46, PUZ[689].v: 46, PUZ[690].v: 50, PUZ[691].v: 46, PUZ[692].v: 46, PUZ[693].v: 46, PUZ[694].v: 46, PUZ[695].v: 46, PUZ[696].v: 46, PUZ[697].v: 46, PUZ[698].v: 46, PUZ[699].v: 55, PUZ[700].v: 46, PUZ[701].v: 46, PUZ[702].v: 53, PUZ[703].v: 46, PUZ[704].v: 46, PUZ[705].v: 50, PUZ[706].v: 55, PUZ[707].v: 46, PUZ[708].v: 46, PUZ[709].v: 46, PUZ[710].v: 46, PUZ[711].v: 46, PUZ[712].v: 46, PUZ[713].v: 46, PUZ[714].v: 46, PUZ[715].v: 46, PUZ[716].v: 46, PUZ[717].v: 46, PUZ[718].v: 56, PUZ[719].v: 49, PUZ[720].v: 46, PUZ[721].v: 46, PUZ[722].v: 46, PUZ[723].v: 54, PUZ[724].v: 46, PUZ[725].v: 46, PUZ[726].v: 46, PUZ[727].v: 46, PUZ[728].v: 46, PUZ[729].v: 49, PUZ[730].v: 46, PUZ[731].v: 46, PUZ[732].v: 46, PUZ[733].v: 46, PUZ[734].v: 55, PUZ[735].v: 46, PUZ[736].v: 57, PUZ[737].v: 46, PUZ[738].v: 46, PUZ[739].v: 51, PUZ[740].v: 46, PUZ[741].v: 46, PUZ[742].v: 50, PUZ[743].v: 46, PUZ[744].v: 46, PUZ[745].v: 46, PUZ[746].v: 56, PUZ[747].v: 46, PUZ[748].v: 46, PUZ[749].v: 57, PUZ[750].v: 54, PUZ[751].v: 46, PUZ[752].v: 46, PUZ[753].v: 53, PUZ[754].v: 46, PUZ[755].v: 46, PUZ[756].v: 46, PUZ[757].v: 46, PUZ[758].v: 53, PUZ[759].v: 51, PUZ[760].v: 46, PUZ[761].v: 46, PUZ[762].v: 57, PUZ[763].v: 46, PUZ[764].v: 46, PUZ[765].v: 46, PUZ[766].v: 49, PUZ[767].v: 46, PUZ[768].v: 46, PUZ[769].v: 56, PUZ[770].v: 46, PUZ[771].v: 46, PUZ[772].v: 46, PUZ[773].v: 50, PUZ[774].v: 54, PUZ[775].v: 46, PUZ[776].v: 46, PUZ[777].v: 46, PUZ[778].v: 46, PUZ[779].v: 52, PUZ[780].v: 46, PUZ[781].v: 46, PUZ[782].v: 46, PUZ[783].v: 51, PUZ[784].v: 46, PUZ[785].v: 46, PUZ[786].v: 46, PUZ[787].v: 46, PUZ[788].v: 46, PUZ[789].v: 46, PUZ[790].v: 49, PUZ[791].v: 46, PUZ[792].v: 46, PUZ[793].v: 52, PUZ[794].v: 46, PUZ[795].v: 46, PUZ[796].v: 46, PUZ[797].v: 46, PUZ[798].v: 46, PUZ[799].v: 46, PUZ[800].v: 55, PUZ[801].v: 46, PUZ[802].v: 46, PUZ[803].v: 55, PUZ[804].v: 46, PUZ[805].v: 46, PUZ[806].v: 46, PUZ[807].v: 51, PUZ[808].v: 46, PUZ[809].v: 46 }


// ---- per-solve init: reset SR/SC/CR/CC/OUT + place hints ----
pub tor pinit { pi: i64 } -> i64
pinit = std/grid:stored { ACC[16].v: 0, ACC[40].v: 0 }
    |> pinit1(i: 0): _ -> 0

pub tor pinit1 { i: i64 } -> i64
pinit1 = if(i >= 729)
| then
    |> pinit2(i: 0): _ -> 0
| else
    |> std/grid:stored { SR[@as(usize, @intCast(i))].v: 0, ACC[16].v: i + 1 }
    |> pinit1(i: i + 1): q -> q

pub tor pinit2 { i: i64 } -> i64
pinit2 = if(i >= 324)
| then
    |> pinit3(i: 0): _ -> 0
| else
    |> std/grid:stored { SC[@as(usize, @intCast(i))].v: 9 }
    |> pinit2(i: i + 1): q -> q

pub tor pinit3 { i: i64 } -> i64
pinit3 = if(i >= 81)
| then
    |> hints(i: 0): _ -> 0
| else
    |> std/grid:stored { CR[@as(usize, @intCast(i))].v: -1, CC[@as(usize, @intCast(i))].v: -1, OUT[@as(usize, @intCast(i))].v: 0 }
    |> pinit3(i: i + 1): q -> q

pub tor hints { i: i64 } -> i64
hints = if(i >= 81)
| then
    |> solveinit(): _ -> 0
| else
    |> hint1(i): _ -> 0

pub tor hint1 { i: i64 } -> i64
hint1 = idv(v: PUZ[@as(usize, @intCast(ACC[20].v * 81 + i))].v): ch
    |> ifhint(i, ch): _ -> 0

pub tor ifhint { i: i64, ch: i64 } -> i64
ifhint = if(ch >= 49)
| then
    |> ifhint2(i, ch): _ -> 0
| else
    |> hints(i: i + 1): q -> q

pub tor ifhint2 { i: i64, ch: i64 } -> i64
ifhint2 = if(ch <= 57)
| then
    |> std/grid:stored { ACC[11].v: i * 9 + ch - 49, ACC[18].v: ch - 49, OUT[@as(usize, @intCast(i))].v: ch - 48, ACC[40].v: ACC[40].v + 1 }
    |> sdup(r: ACC[11].v, v: 1): ret
    |> std/grid:stored { ACC[13].v: ret }
    |> hints(i: i + 1): _ -> 0
| else
    |> hints(i: i + 1): q -> q

// ---- solve state machine ----
pub tor solveinit {} -> i64
solveinit = std/grid:stored { ACC[0].v: 0, ACC[1].v: 1, ACC[2].v: 81 - ACC[40].v, ACC[23].v: 0 }
    |> slt(): _ -> 0

pub tor slt {} -> i64
slt = if(ACC[0].v >= 0)
| then
    |> slt2(): _ -> 0
| else
    |> sdone(): _ -> 0

pub tor slt2 {} -> i64
slt2 = if(ACC[0].v < ACC[2].v)
| then
    |> sloop(): _ -> 0
| else
    |> sdone(): _ -> 0

pub tor sloop {} -> i64
sloop = if(ACC[1].v == 1)
| then
    |> spick(): _ -> 0
| else
    |> scont(): _ -> 0

// dir==1: pick min-sc constraint
pub tor spick {} -> i64
spick = std/grid:stored { ACC[4].v: 10, ACC[5].v: 0, ACC[3].v: 0 }
    |> spick1(c: 0): _ -> 0

pub tor spick1 { c: i64 } -> i64
spick1 = if(c >= 324)
| then
    |> spickdone(): _ -> 0
| else
    |> spick2(c): _ -> 0

pub tor spick2 { c: i64 } -> i64
spick2 = if(SC[@as(usize, @intCast(c))].v < ACC[4].v)
| then
    |> std/grid:stored { ACC[4].v: SC[@as(usize, @intCast(c))].v, ACC[5].v: c }
    |> ifbrk(c): _ -> 0
| else
    |> spick1(c: c + 1): q -> q

pub tor ifbrk { c: i64 } -> i64
ifbrk = if(ACC[4].v < 2)
| then
    |> spickdone(): _ -> 0
| else
    |> spick1(c: c + 1): q -> q

pub tor spickdone {} -> i64
spickdone = if(ACC[4].v == 0)
| then
    |> sbacktrack(): _ -> 0
| else
    |> ifm10(): _ -> 0

pub tor ifm10 {} -> i64
ifm10 = if(ACC[4].v == 10)
| then
    |> m10scan(c: 0): _ -> 0
| else
    |> sdescend(): _ -> 0

pub tor m10scan { c: i64 } -> i64
m10scan = if(c >= 324)
| then
    |> sdone(): _ -> 0
| else
    |> m10s2(c): _ -> 0

pub tor m10s2 { c: i64 } -> i64
m10s2 = if(SC[@as(usize, @intCast(c))].v < 128)
| then
    |> sbacktrack(): _ -> 0
| else
    |> m10scan(c: c + 1): q -> q

pub tor sbacktrack {} -> i64
sbacktrack = std/grid:stored { CR[@as(usize, @intCast(ACC[0].v))].v: -1, ACC[0].v: ACC[0].v - 1, ACC[1].v: -1 }
    |> slt(): _ -> 0

pub tor sdescend {} -> i64
sdescend = std/grid:stored { CC[@as(usize, @intCast(ACC[0].v))].v: ACC[5].v, CR[@as(usize, @intCast(ACC[0].v))].v: -1 }
    |> scont(): _ -> 0

// common tail: c=cc[depth]; undo if dir==-1&&cr>=0; scan j; place or backtrack
pub tor scont {} -> i64
scont = idv(v: CC[@as(usize, @intCast(ACC[0].v))].v): c
    |> std/grid:stored { G[0].v: c }
    |> sundo(): _ -> 0

pub tor sundo {} -> i64
sundo = if(ACC[1].v == -1)
| then
    |> sundo2(): _ -> 0
| else
    |> sscan(j: CR[@as(usize, @intCast(ACC[0].v))].v + 1): _ -> 0

pub tor sundo2 {} -> i64
sundo2 = if(CR[@as(usize, @intCast(ACC[0].v))].v >= 0)
| then
    |> std/grid:stored { ACC[11].v: RTBL[@as(usize, @intCast(G[0].v * 9 + CR[@as(usize, @intCast(ACC[0].v))].v))].v }
    |> sdup(r: ACC[11].v, v: -1): ret
    |> std/grid:stored { ACC[13].v: ret }
    |> sscan(j: CR[@as(usize, @intCast(ACC[0].v))].v + 1): _ -> 0
| else
    |> sscan(j: CR[@as(usize, @intCast(ACC[0].v))].v + 1): _ -> 0

pub tor sscan { j: i64 } -> i64
sscan = if(j >= 9)
| then
    |> sfail(): _ -> 0
| else
    |> sscan2(j): _ -> 0

pub tor sscan2 { j: i64 } -> i64
sscan2 = if(SR[@as(usize, @intCast(RTBL[@as(usize, @intCast(G[0].v * 9 + j))].v))].v == 0)
| then
    |> splace(j): _ -> 0
| else
    |> sscan(j: j + 1): q -> q

pub tor splace { j: i64 } -> i64
splace = std/grid:stored { CR[@as(usize, @intCast(ACC[0].v))].v: j, ACC[11].v: RTBL[@as(usize, @intCast(G[0].v * 9 + j))].v }
    |> sdup(r: ACC[11].v, v: 1): _
    |> std/grid:stored { G[1].v: ACC[14].v * 65536 + ACC[15].v }
    |> ifplace(ret: G[1].v, j): _ -> 0

pub tor ifplace { ret: i64, j: i64 } -> i64
ifplace = if(@divTrunc(ret, 65536) == 0)
| then
    |> sdup(r: ACC[11].v, v: -1): ret2
    |> std/grid:stored { ACC[13].v: ret2, ACC[1].v: 0 }
    |> scont(): _ -> 0
| else
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1, ACC[1].v: 1 }
    |> slt(): _ -> 0

pub tor sfail {} -> i64
sfail = std/grid:stored { CR[@as(usize, @intCast(ACC[0].v))].v: -1, ACC[0].v: ACC[0].v - 1, ACC[1].v: -1 }
    |> slt(): _ -> 0

// ---- output + checksum ----
pub tor sdone {} -> i64
sdone = std/grid:stored { ACC[16].v: 0, ACC[23].v: 0 }
    |> sout(j: 0): _ -> 0

pub tor sout { j: i64 } -> i64
sout = if(j >= ACC[0].v)
| then
    |> schk(i: 0): _ -> 0
| else
    |> std/grid:stored { ACC[11].v: RTBL[@as(usize, @intCast(CC[@as(usize, @intCast(j))].v * 9 + CR[@as(usize, @intCast(j))].v))].v, OUT[@as(usize, @intCast(@divTrunc(ACC[11].v, 9)))].v: @rem(ACC[11].v, 9) + 1 }
    |> sout(j: j + 1): q -> q

pub tor schk { i: i64 } -> i64
schk = if(i >= 81)
| then
    |> sret(): _ -> 0
| else
    |> std/grid:stored { ACC[23].v: @rem(ACC[23].v * 31 + OUT[@as(usize, @intCast(i))].v, 1000000007) }
    |> schk(i: i + 1): q -> q

pub tor sret {} -> i64
sret = idv(v: ACC[23].v): r -> r

// ---- pow31 = 31^81 mod ----
pub tor powloop { k: i64 } -> i64
powloop = if(k >= 81)
| then -> 0
| else
    |> std/grid:stored { ACC[22].v: @rem(ACC[22].v * 31, 1000000007) }
    |> powloop(k: k + 1): q -> q

// ---- driver: 20 rounds x 10 puzzles ----
pub tor driver { round: i64 } -> i64
driver = if(round >= 20)
| then
    |> std/io:print.ln("{{ ACC[21].v:d }}")
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACC[19].v: round, ACC[20].v: 0 }
    |> ploop(): _ -> 0

pub tor ploop {} -> i64
ploop = if(ACC[20].v >= 10)
| then
    |> driver(round: ACC[19].v + 1): q -> q
| else
    |> pinit(pi: ACC[20].v): _
    |> std/grid:stored { ACC[21].v: @rem(@rem(ACC[21].v * ACC[22].v, 1000000007) + ACC[23].v, 1000000007), ACC[20].v: ACC[20].v + 1 }
    |> ploop(): q -> q

// entry: build aux tables, pow31, run driver
auxrow(row: 0): _
|> std/grid:stored { ACC[21].v: 0, ACC[22].v: 1, ACC[23].v: 0 }
|> powloop(k: 0): _
|> driver(round: 0): _

import std/io
import std/grid
import std/store

std/grid:new(seedg, size: 49) { v: 0[i64] }
std/store:new(st) { tot: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

std/grid:stored { seedg[0].v: 97 }
std/grid:stored { seedg[1].v: 108 }
std/grid:stored { seedg[2].v: 112 }
std/grid:stored { seedg[3].v: 104 }
std/grid:stored { seedg[4].v: 97 }
std/grid:stored { seedg[5].v: 44 }
std/grid:stored { seedg[6].v: 98 }
std/grid:stored { seedg[7].v: 101 }
std/grid:stored { seedg[8].v: 116 }
std/grid:stored { seedg[9].v: 97 }
std/grid:stored { seedg[10].v: 44 }
std/grid:stored { seedg[11].v: 103 }
std/grid:stored { seedg[12].v: 97 }
std/grid:stored { seedg[13].v: 109 }
std/grid:stored { seedg[14].v: 109 }
std/grid:stored { seedg[15].v: 97 }
std/grid:stored { seedg[16].v: 44 }
std/grid:stored { seedg[17].v: 100 }
std/grid:stored { seedg[18].v: 101 }
std/grid:stored { seedg[19].v: 108 }
std/grid:stored { seedg[20].v: 116 }
std/grid:stored { seedg[21].v: 97 }
std/grid:stored { seedg[22].v: 59 }
std/grid:stored { seedg[23].v: 111 }
std/grid:stored { seedg[24].v: 109 }
std/grid:stored { seedg[25].v: 101 }
std/grid:stored { seedg[26].v: 103 }
std/grid:stored { seedg[27].v: 97 }
std/grid:stored { seedg[28].v: 44 }
std/grid:stored { seedg[29].v: 112 }
std/grid:stored { seedg[30].v: 104 }
std/grid:stored { seedg[31].v: 105 }
std/grid:stored { seedg[32].v: 44 }
std/grid:stored { seedg[33].v: 99 }
std/grid:stored { seedg[34].v: 104 }
std/grid:stored { seedg[35].v: 105 }
std/grid:stored { seedg[36].v: 59 }
std/grid:stored { seedg[37].v: 108 }
std/grid:stored { seedg[38].v: 97 }
std/grid:stored { seedg[39].v: 109 }
std/grid:stored { seedg[40].v: 98 }
std/grid:stored { seedg[41].v: 100 }
std/grid:stored { seedg[42].v: 97 }
std/grid:stored { seedg[43].v: 44 }
std/grid:stored { seedg[44].v: 109 }
std/grid:stored { seedg[45].v: 117 }
std/grid:stored { seedg[46].v: 44 }
std/grid:stored { seedg[47].v: 110 }
std/grid:stored { seedg[48].v: 117 }

for(0..25000)
! each i
    |> idv(v: @as(i64, @intCast(i))): ii
    // out.len = 49*(384+(i&1)); out[100] = seed[100%49]
    |> idv(v: 49 * (384 + @rem(ii, 2))): olen
    |> std/store:stored { st.tot: st.tot + olen + seedg[@as(usize, @intCast(@rem(100, 49)))].v }
| done
std/io:print.ln("{{ st.tot:d }}")

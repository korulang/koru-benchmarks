import std/io
import std/grid
import std/store

std/grid:new(baseg, size: 71) { v: 0[i64] }
std/grid:new(pay, size: 568) { v: 0[i64] }
std/grid:new(enc, size: 1136) { v: 0[i64] }
std/grid:new(dec, size: 568) { v: 0[i64] }
std/store:new(st) { tot: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

std/grid:stored { baseg[0].v: 84 }
std/grid:stored { baseg[1].v: 104 }
std/grid:stored { baseg[2].v: 101 }
std/grid:stored { baseg[3].v: 32 }
std/grid:stored { baseg[4].v: 113 }
std/grid:stored { baseg[5].v: 117 }
std/grid:stored { baseg[6].v: 105 }
std/grid:stored { baseg[7].v: 99 }
std/grid:stored { baseg[8].v: 107 }
std/grid:stored { baseg[9].v: 32 }
std/grid:stored { baseg[10].v: 98 }
std/grid:stored { baseg[11].v: 114 }
std/grid:stored { baseg[12].v: 111 }
std/grid:stored { baseg[13].v: 119 }
std/grid:stored { baseg[14].v: 110 }
std/grid:stored { baseg[15].v: 32 }
std/grid:stored { baseg[16].v: 102 }
std/grid:stored { baseg[17].v: 111 }
std/grid:stored { baseg[18].v: 120 }
std/grid:stored { baseg[19].v: 32 }
std/grid:stored { baseg[20].v: 106 }
std/grid:stored { baseg[21].v: 117 }
std/grid:stored { baseg[22].v: 109 }
std/grid:stored { baseg[23].v: 112 }
std/grid:stored { baseg[24].v: 115 }
std/grid:stored { baseg[25].v: 32 }
std/grid:stored { baseg[26].v: 111 }
std/grid:stored { baseg[27].v: 118 }
std/grid:stored { baseg[28].v: 101 }
std/grid:stored { baseg[29].v: 114 }
std/grid:stored { baseg[30].v: 32 }
std/grid:stored { baseg[31].v: 116 }
std/grid:stored { baseg[32].v: 104 }
std/grid:stored { baseg[33].v: 101 }
std/grid:stored { baseg[34].v: 32 }
std/grid:stored { baseg[35].v: 108 }
std/grid:stored { baseg[36].v: 97 }
std/grid:stored { baseg[37].v: 122 }
std/grid:stored { baseg[38].v: 121 }
std/grid:stored { baseg[39].v: 32 }
std/grid:stored { baseg[40].v: 100 }
std/grid:stored { baseg[41].v: 111 }
std/grid:stored { baseg[42].v: 103 }
std/grid:stored { baseg[43].v: 32 }
std/grid:stored { baseg[44].v: 48 }
std/grid:stored { baseg[45].v: 49 }
std/grid:stored { baseg[46].v: 50 }
std/grid:stored { baseg[47].v: 51 }
std/grid:stored { baseg[48].v: 52 }
std/grid:stored { baseg[49].v: 53 }
std/grid:stored { baseg[50].v: 54 }
std/grid:stored { baseg[51].v: 55 }
std/grid:stored { baseg[52].v: 56 }
std/grid:stored { baseg[53].v: 57 }
std/grid:stored { baseg[54].v: 32 }
std/grid:stored { baseg[55].v: 65 }
std/grid:stored { baseg[56].v: 66 }
std/grid:stored { baseg[57].v: 67 }
std/grid:stored { baseg[58].v: 68 }
std/grid:stored { baseg[59].v: 69 }
std/grid:stored { baseg[60].v: 70 }
std/grid:stored { baseg[61].v: 71 }
std/grid:stored { baseg[62].v: 72 }
std/grid:stored { baseg[63].v: 73 }
std/grid:stored { baseg[64].v: 74 }
std/grid:stored { baseg[65].v: 75 }
std/grid:stored { baseg[66].v: 76 }
std/grid:stored { baseg[67].v: 77 }
std/grid:stored { baseg[68].v: 78 }
std/grid:stored { baseg[69].v: 79 }
std/grid:stored { baseg[70].v: 80 }

// payfill — pay[i] = base[i%71]
pub tor payfill {} -> i64
payfill = for(0..568)
! each i
    |> idv(v: @as(i64, @intCast(i))): ii
    |> std/grid:stored { pay[@as(usize, @intCast(ii))].v: baseg[@as(usize, @intCast(@rem(ii, 71)))].v }
| done
    |> ret0(): _ -> 0

// hexenc — enc[2i]=hi nibble char, enc[2i+1]=lo
pub tor hexenc {} -> i64
hexenc = for(0..568)
! each i
    |> idv(v: @as(i64, @intCast(i))): ii
    |> idv(v: pay[@as(usize, @intCast(ii))].v): b
    |> idv(v: @divTrunc(b, 16)): hi
    |> idv(v: @rem(b, 16)): lo
    |> std/grid:stored { enc[@as(usize, @intCast(ii * 2))].v: hi + 48 + 39 * @as(i64, @intFromBool(hi >= 10)), enc[@as(usize, @intCast(ii * 2 + 1))].v: lo + 48 + 39 * @as(i64, @intFromBool(lo >= 10)) }
| done
    |> ret0(): _ -> 0


// hexdec — dec[i] from enc[2i],enc[2i+1]
pub tor hexdec {} -> i64
hexdec = for(0..568)
! each i
    |> idv(v: @as(i64, @intCast(i))): ii
    |> idv(v: enc[@as(usize, @intCast(ii * 2))].v): c1
    |> idv(v: enc[@as(usize, @intCast(ii * 2 + 1))].v): c2
    |> hexval1(c: c1): h1
    |> hexval1(c: c2): h2
    |> std/grid:stored { dec[@as(usize, @intCast(ii))].v: h1 * 16 + h2 }
| done
    |> ret0(): _ -> 0

// hexval1 — hex char -> value (enc output is always valid lowercase)
pub tor hexval1 { c: i64 } -> i64
hexval1 = if(c >= 97)
| then -> c - 87
| else -> c - 48

// iter — encode+decode once, accumulate lengths (+first/last on i==0)
pub tor iter { i: i64 } -> i64
iter = hexenc(): _
    |> hexdec(): _
    |> idv(v: st.tot + 1136 + 568): nt
    |> if(i == 0)
        | then
            |> idv(v: nt + dec[0].v + dec[@as(usize, @intCast(567))].v): nt2
            |> std/store:stored { st.tot: nt2 }
            |> ret0(): _ -> 0
        | else
            |> std/store:stored { st.tot: nt }
            |> ret0(): _ -> 0

payfill(): _
|> for(0..25000)
    ! each i
        |> iter(i: @as(i64, @intCast(i))): _
    | done
    |> std/io:print.ln("{{ st.tot:d }}")

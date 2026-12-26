import std/io
import std/grid
import std/store

std/grid:new(baseg, size: 71) { v: 0[u8] }
std/grid:new(pay, size: 568) { v: 0[u8] }
std/grid:new(enc, size: 1136) { v: 0[u8] }
std/grid:new(dec, size: 568) { v: 0[u8] }
std/store:new(st) { tot: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

std/grid:stored { baseg[0].v: @as(u8, 84) }
std/grid:stored { baseg[1].v: @as(u8, 104) }
std/grid:stored { baseg[2].v: @as(u8, 101) }
std/grid:stored { baseg[3].v: @as(u8, 32) }
std/grid:stored { baseg[4].v: @as(u8, 113) }
std/grid:stored { baseg[5].v: @as(u8, 117) }
std/grid:stored { baseg[6].v: @as(u8, 105) }
std/grid:stored { baseg[7].v: @as(u8, 99) }
std/grid:stored { baseg[8].v: @as(u8, 107) }
std/grid:stored { baseg[9].v: @as(u8, 32) }
std/grid:stored { baseg[10].v: @as(u8, 98) }
std/grid:stored { baseg[11].v: @as(u8, 114) }
std/grid:stored { baseg[12].v: @as(u8, 111) }
std/grid:stored { baseg[13].v: @as(u8, 119) }
std/grid:stored { baseg[14].v: @as(u8, 110) }
std/grid:stored { baseg[15].v: @as(u8, 32) }
std/grid:stored { baseg[16].v: @as(u8, 102) }
std/grid:stored { baseg[17].v: @as(u8, 111) }
std/grid:stored { baseg[18].v: @as(u8, 120) }
std/grid:stored { baseg[19].v: @as(u8, 32) }
std/grid:stored { baseg[20].v: @as(u8, 106) }
std/grid:stored { baseg[21].v: @as(u8, 117) }
std/grid:stored { baseg[22].v: @as(u8, 109) }
std/grid:stored { baseg[23].v: @as(u8, 112) }
std/grid:stored { baseg[24].v: @as(u8, 115) }
std/grid:stored { baseg[25].v: @as(u8, 32) }
std/grid:stored { baseg[26].v: @as(u8, 111) }
std/grid:stored { baseg[27].v: @as(u8, 118) }
std/grid:stored { baseg[28].v: @as(u8, 101) }
std/grid:stored { baseg[29].v: @as(u8, 114) }
std/grid:stored { baseg[30].v: @as(u8, 32) }
std/grid:stored { baseg[31].v: @as(u8, 116) }
std/grid:stored { baseg[32].v: @as(u8, 104) }
std/grid:stored { baseg[33].v: @as(u8, 101) }
std/grid:stored { baseg[34].v: @as(u8, 32) }
std/grid:stored { baseg[35].v: @as(u8, 108) }
std/grid:stored { baseg[36].v: @as(u8, 97) }
std/grid:stored { baseg[37].v: @as(u8, 122) }
std/grid:stored { baseg[38].v: @as(u8, 121) }
std/grid:stored { baseg[39].v: @as(u8, 32) }
std/grid:stored { baseg[40].v: @as(u8, 100) }
std/grid:stored { baseg[41].v: @as(u8, 111) }
std/grid:stored { baseg[42].v: @as(u8, 103) }
std/grid:stored { baseg[43].v: @as(u8, 32) }
std/grid:stored { baseg[44].v: @as(u8, 48) }
std/grid:stored { baseg[45].v: @as(u8, 49) }
std/grid:stored { baseg[46].v: @as(u8, 50) }
std/grid:stored { baseg[47].v: @as(u8, 51) }
std/grid:stored { baseg[48].v: @as(u8, 52) }
std/grid:stored { baseg[49].v: @as(u8, 53) }
std/grid:stored { baseg[50].v: @as(u8, 54) }
std/grid:stored { baseg[51].v: @as(u8, 55) }
std/grid:stored { baseg[52].v: @as(u8, 56) }
std/grid:stored { baseg[53].v: @as(u8, 57) }
std/grid:stored { baseg[54].v: @as(u8, 32) }
std/grid:stored { baseg[55].v: @as(u8, 65) }
std/grid:stored { baseg[56].v: @as(u8, 66) }
std/grid:stored { baseg[57].v: @as(u8, 67) }
std/grid:stored { baseg[58].v: @as(u8, 68) }
std/grid:stored { baseg[59].v: @as(u8, 69) }
std/grid:stored { baseg[60].v: @as(u8, 70) }
std/grid:stored { baseg[61].v: @as(u8, 71) }
std/grid:stored { baseg[62].v: @as(u8, 72) }
std/grid:stored { baseg[63].v: @as(u8, 73) }
std/grid:stored { baseg[64].v: @as(u8, 74) }
std/grid:stored { baseg[65].v: @as(u8, 75) }
std/grid:stored { baseg[66].v: @as(u8, 76) }
std/grid:stored { baseg[67].v: @as(u8, 77) }
std/grid:stored { baseg[68].v: @as(u8, 78) }
std/grid:stored { baseg[69].v: @as(u8, 79) }
std/grid:stored { baseg[70].v: @as(u8, 80) }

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
    |> std/grid:stored { enc[@as(usize, @intCast(ii * 2))].v: @as(u8, @intCast(hi + 48 + 39 * @as(i64, @intFromBool(hi >= 10)))), enc[@as(usize, @intCast(ii * 2 + 1))].v: @as(u8, @intCast(lo + 48 + 39 * @as(i64, @intFromBool(lo >= 10)))) }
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
    |> std/grid:stored { dec[@as(usize, @intCast(ii))].v: @as(u8, @intCast(h1 * 16 + h2)) }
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

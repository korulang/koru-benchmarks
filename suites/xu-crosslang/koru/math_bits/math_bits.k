import std/io
import std/grid
import std/store

std/grid:new(xtab, size: 65536) { v: 0[i64] }
std/grid:new(gx, size: 1) { v: 0[u64] }
std/grid:new(gs, size: 1) { v: 0[u64] }
std/grid:new(pow2, size: 65) { v: 0[u64] }
std/grid:new(rev8, size: 256) { v: 0[i64] }
std/store:new(st) { i: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

pub tor idv { v: i64 } -> i64
idv -> v

pub tor idvu { v: u64 } -> u64
idvu -> v

// xor8 — bit-by-bit xor (table fill only)
pub tor xor8 { a: i64, b: i64, r: i64, bit: i64 } -> i64
xor8 = if(a <= 0 and b <= 0)
| then -> r
| else
    |> idv(v: @rem(a, 2)): abit
    |> idv(v: @rem(b, 2)): bbit
    |> idv(v: @rem(abit + bbit, 2)): f
    |> idv(v: r + bit * f): nr
    |> xor8(a: @divTrunc(a, 2), b: @divTrunc(b, 2), r: nr, bit: bit * 2): q -> q

// xtfill — xtab[idx] = xor8(idx/256, idx%256)
pub tor xtfill { idx: i64 } -> i64
xtfill = if(idx >= 65536)
| then -> 0
| else
    |> xor8(a: @divTrunc(idx, 256), b: @rem(idx, 256), r: 0, bit: 1): xr
    |> std/grid:stored { xtab[@as(usize, @intCast(idx))].v: xr }
    |> xtfill(idx: idx + 1): q -> q

// xb — byte at divisor d=256^k of u64 v
pub tor xb { v: u64, d: u64 } -> u64
xb -> @as(u64, @intCast(@rem(@divTrunc(v, d), 256)))

// xw — xtab lookup for byte pair (xbyte*256 + wbyte) -> u64
pub tor xw { xb_: u64, wb: u64 } -> u64
xw = idv(v: xtab[@as(usize, @intCast(@as(i64, @intCast(xb_ * 256 + wb))))].v): t
    |> idvu(v: @as(u64, @intCast(t))): r -> r

// xor64 — v ^ w as u64 via byte table (flat: 16 extracts, 8 lookups)
pub tor xor64 { v: u64, w: u64 } -> u64
xor64 = xb(v, d: 1): xv0
    |> xb(v, d: 256): xv1
    |> xb(v, d: 65536): xv2
    |> xb(v, d: 16777216): xv3
    |> xb(v, d: 4294967296): xv4
    |> xb(v, d: 1099511627776): xv5
    |> xb(v, d: 281474976710656): xv6
    |> xb(v, d: 72057594037927936): xv7
    |> xb(v: w, d: 1): wv0
    |> xb(v: w, d: 256): wv1
    |> xb(v: w, d: 65536): wv2
    |> xb(v: w, d: 16777216): wv3
    |> xb(v: w, d: 4294967296): wv4
    |> xb(v: w, d: 1099511627776): wv5
    |> xb(v: w, d: 281474976710656): wv6
    |> xb(v: w, d: 72057594037927936): wv7
    |> xw(xb_: xv0, wb: wv0): t0
    |> xw(xb_: xv1, wb: wv1): t1
    |> xw(xb_: xv2, wb: wv2): t2
    |> xw(xb_: xv3, wb: wv3): t3
    |> xw(xb_: xv4, wb: wv4): t4
    |> xw(xb_: xv5, wb: wv5): t5
    |> xw(xb_: xv6, wb: wv6): t6
    |> xw(xb_: xv7, wb: wv7): t7
    |> idvu(v: t0 + t1 * 256 + t2 * 65536 + t3 * 16777216 + t4 * 4294967296 + t5 * 1099511627776 + t6 * 281474976710656 + t7 * 72057594037927936): r -> r

// p2fill — pow2[k] = 2^k
pub tor p2fill { k: i64 } -> i64
p2fill = if(k > 64)
| then -> 0
| else
    |> idvu(v: pow2[@as(usize, @intCast(k - 1))].v * 2): p
    |> std/grid:stored { pow2[@as(usize, @intCast(k))].v: p }
    |> p2fill(k: k + 1): q -> q

// rotr — rotate_right(v, r): r==0 -> v; else (v>>r)|(v<<(64-r))
pub tor rotr { v: u64, r: i64 } -> u64
rotr = if(r == 0)
| then -> v
| else
    |> idvu(v: pow2[@as(usize, @intCast(r))].v): pr
    |> idvu(v: pow2[@as(usize, @intCast(64 - r))].v): pl
    |> idvu(v: @divTrunc(v, pr)): hi
    |> idvu(v: @rem(v, pr)): lo
    |> idvu(v: hi + lo * pl): res -> res

// rotl13 — (v<<13 mod 2^64) + (v>>51); disjoint fields so + == |
pub tor rotl13 { v: u64 } -> u64
rotl13 = idvu(v: pow2[@as(usize, @intCast(51))].v): p51
    |> idvu(v: @divTrunc(v, p51)): hi
    |> idvu(v: @rem(v, p51) * 8192): lo
    |> idvu(v: lo + hi): r -> r

// blen1 — binary search MSB
pub tor blen1 { v: u64, acc: i64, bit: i64 } -> i64
blen1 = if(bit <= 0)
| then -> acc + 1
| else
    |> idvu(v: pow2[@as(usize, @intCast(acc + bit))].v): pb
    |> if(v >= pb)
        | then
            |> blen1(v, acc: acc + bit, bit: @divTrunc(bit, 2)): q -> q
        | else
            |> blen1(v, acc, bit: @divTrunc(bit, 2)): q -> q

// blen — bits.len(x)
pub tor blen { v: u64 } -> i64
blen = if(v == 0)
| then -> 0
| else
    |> blen1(v, acc: 0, bit: 32): r -> r

// ctz1 — binary search trailing zeros
pub tor ctz1 { v: u64, acc: i64, bit: i64 } -> i64
ctz1 = if(bit <= 0)
| then -> acc
| else
    |> idvu(v: pow2[@as(usize, @intCast(acc + bit))].v): pb
    |> idvu(v: @rem(v, pb)): remv
    |> if(remv == 0)
        | then
            |> ctz1(v, acc: acc + bit, bit: @divTrunc(bit, 2)): q -> q
        | else
            |> ctz1(v, acc, bit: @divTrunc(bit, 2)): q -> q

// ctz — bits.trailing_zeros (64 if v==0)
pub tor ctz { v: u64 } -> i64
ctz = if(v == 0)
| then -> 64
| else
    |> ctz1(v, acc: 0, bit: 32): r -> r

// bswap64 — reverse byte order
pub tor bswap64 { v: u64 } -> u64
bswap64 = xb(v, d: 72057594037927936): b7
    |> xb(v, d: 281474976710656): b6
    |> xb(v, d: 1099511627776): b5
    |> xb(v, d: 4294967296): b4
    |> xb(v, d: 16777216): b3
    |> xb(v, d: 65536): b2
    |> xb(v, d: 256): b1
    |> xb(v, d: 1): b0
    |> idvu(v: b7 + b6 * 256 + b5 * 65536 + b4 * 16777216 + b3 * 4294967296 + b2 * 1099511627776 + b1 * 281474976710656 + b0 * 72057594037927936): r -> r

// bitrev64 — reverse all 64 bits: rev8 of each byte, order reversed
pub tor bitrev64 { v: u64 } -> u64
bitrev64 = xb(v, d: 72057594037927936): b7
    |> xb(v, d: 281474976710656): b6
    |> xb(v, d: 1099511627776): b5
    |> xb(v, d: 4294967296): b4
    |> xb(v, d: 16777216): b3
    |> xb(v, d: 65536): b2
    |> xb(v, d: 256): b1
    |> xb(v, d: 1): b0
    |> rv8(b: b7): r7
    |> rv8(b: b6): r6
    |> rv8(b: b5): r5
    |> rv8(b: b4): r4
    |> rv8(b: b3): r3
    |> rv8(b: b2): r2
    |> rv8(b: b1): r1
    |> rv8(b: b0): r0
    |> idvu(v: r7 + r6 * 256 + r5 * 65536 + r4 * 16777216 + r3 * 4294967296 + r2 * 1099511627776 + r1 * 281474976710656 + r0 * 72057594037927936): r -> r

// rv8 — bit-reverse one byte via rev8tab
pub tor rv8 { b: u64 } -> u64
rv8 = idvu(v: @as(u64, @intCast(rev8[@as(usize, @intCast(b))].v))): r -> r

// mstep — one math_bits iteration
pub tor mstep {} -> i64
mstep = idvu(v: gx[0].v): x
    |> idvu(v: @as(u64, @intCast(st.i))): iu
    |> xor64(v: x, w: iu): xv
    |> rotl13(v: xv): xr
    // sum += len + lz + tz + popcount  (sum kept in gs as u64; adds are small)
    |> blen(v: xr): ln
    |> idv(v: 64 - ln): lz
    |> ctz(v: xr): tz
    |> idv(v: @as(i64, @intCast(@popCount(xr)))): pc
    |> idvu(v: gs[0].v + @as(u64, @intCast(ln + lz + tz + pc))): ns1
    |> std/grid:stored { gs[0].v: ns1 }
    // x = bswap(xr); sum ^= bitrev(x)
    |> bswap64(v: xr): bx
    |> std/grid:stored { gx[0].v: bx }
    |> bitrev64(v: bx): br
    |> xor64(v: gs[0].v, w: br): ns2
    |> std/grid:stored { gs[0].v: ns2 }
    |> ret0(): _ -> 0
std/grid:stored { rev8[0].v: 0 }
std/grid:stored { rev8[1].v: 128 }
std/grid:stored { rev8[2].v: 64 }
std/grid:stored { rev8[3].v: 192 }
std/grid:stored { rev8[4].v: 32 }
std/grid:stored { rev8[5].v: 160 }
std/grid:stored { rev8[6].v: 96 }
std/grid:stored { rev8[7].v: 224 }
std/grid:stored { rev8[8].v: 16 }
std/grid:stored { rev8[9].v: 144 }
std/grid:stored { rev8[10].v: 80 }
std/grid:stored { rev8[11].v: 208 }
std/grid:stored { rev8[12].v: 48 }
std/grid:stored { rev8[13].v: 176 }
std/grid:stored { rev8[14].v: 112 }
std/grid:stored { rev8[15].v: 240 }
std/grid:stored { rev8[16].v: 8 }
std/grid:stored { rev8[17].v: 136 }
std/grid:stored { rev8[18].v: 72 }
std/grid:stored { rev8[19].v: 200 }
std/grid:stored { rev8[20].v: 40 }
std/grid:stored { rev8[21].v: 168 }
std/grid:stored { rev8[22].v: 104 }
std/grid:stored { rev8[23].v: 232 }
std/grid:stored { rev8[24].v: 24 }
std/grid:stored { rev8[25].v: 152 }
std/grid:stored { rev8[26].v: 88 }
std/grid:stored { rev8[27].v: 216 }
std/grid:stored { rev8[28].v: 56 }
std/grid:stored { rev8[29].v: 184 }
std/grid:stored { rev8[30].v: 120 }
std/grid:stored { rev8[31].v: 248 }
std/grid:stored { rev8[32].v: 4 }
std/grid:stored { rev8[33].v: 132 }
std/grid:stored { rev8[34].v: 68 }
std/grid:stored { rev8[35].v: 196 }
std/grid:stored { rev8[36].v: 36 }
std/grid:stored { rev8[37].v: 164 }
std/grid:stored { rev8[38].v: 100 }
std/grid:stored { rev8[39].v: 228 }
std/grid:stored { rev8[40].v: 20 }
std/grid:stored { rev8[41].v: 148 }
std/grid:stored { rev8[42].v: 84 }
std/grid:stored { rev8[43].v: 212 }
std/grid:stored { rev8[44].v: 52 }
std/grid:stored { rev8[45].v: 180 }
std/grid:stored { rev8[46].v: 116 }
std/grid:stored { rev8[47].v: 244 }
std/grid:stored { rev8[48].v: 12 }
std/grid:stored { rev8[49].v: 140 }
std/grid:stored { rev8[50].v: 76 }
std/grid:stored { rev8[51].v: 204 }
std/grid:stored { rev8[52].v: 44 }
std/grid:stored { rev8[53].v: 172 }
std/grid:stored { rev8[54].v: 108 }
std/grid:stored { rev8[55].v: 236 }
std/grid:stored { rev8[56].v: 28 }
std/grid:stored { rev8[57].v: 156 }
std/grid:stored { rev8[58].v: 92 }
std/grid:stored { rev8[59].v: 220 }
std/grid:stored { rev8[60].v: 60 }
std/grid:stored { rev8[61].v: 188 }
std/grid:stored { rev8[62].v: 124 }
std/grid:stored { rev8[63].v: 252 }
std/grid:stored { rev8[64].v: 2 }
std/grid:stored { rev8[65].v: 130 }
std/grid:stored { rev8[66].v: 66 }
std/grid:stored { rev8[67].v: 194 }
std/grid:stored { rev8[68].v: 34 }
std/grid:stored { rev8[69].v: 162 }
std/grid:stored { rev8[70].v: 98 }
std/grid:stored { rev8[71].v: 226 }
std/grid:stored { rev8[72].v: 18 }
std/grid:stored { rev8[73].v: 146 }
std/grid:stored { rev8[74].v: 82 }
std/grid:stored { rev8[75].v: 210 }
std/grid:stored { rev8[76].v: 50 }
std/grid:stored { rev8[77].v: 178 }
std/grid:stored { rev8[78].v: 114 }
std/grid:stored { rev8[79].v: 242 }
std/grid:stored { rev8[80].v: 10 }
std/grid:stored { rev8[81].v: 138 }
std/grid:stored { rev8[82].v: 74 }
std/grid:stored { rev8[83].v: 202 }
std/grid:stored { rev8[84].v: 42 }
std/grid:stored { rev8[85].v: 170 }
std/grid:stored { rev8[86].v: 106 }
std/grid:stored { rev8[87].v: 234 }
std/grid:stored { rev8[88].v: 26 }
std/grid:stored { rev8[89].v: 154 }
std/grid:stored { rev8[90].v: 90 }
std/grid:stored { rev8[91].v: 218 }
std/grid:stored { rev8[92].v: 58 }
std/grid:stored { rev8[93].v: 186 }
std/grid:stored { rev8[94].v: 122 }
std/grid:stored { rev8[95].v: 250 }
std/grid:stored { rev8[96].v: 6 }
std/grid:stored { rev8[97].v: 134 }
std/grid:stored { rev8[98].v: 70 }
std/grid:stored { rev8[99].v: 198 }
std/grid:stored { rev8[100].v: 38 }
std/grid:stored { rev8[101].v: 166 }
std/grid:stored { rev8[102].v: 102 }
std/grid:stored { rev8[103].v: 230 }
std/grid:stored { rev8[104].v: 22 }
std/grid:stored { rev8[105].v: 150 }
std/grid:stored { rev8[106].v: 86 }
std/grid:stored { rev8[107].v: 214 }
std/grid:stored { rev8[108].v: 54 }
std/grid:stored { rev8[109].v: 182 }
std/grid:stored { rev8[110].v: 118 }
std/grid:stored { rev8[111].v: 246 }
std/grid:stored { rev8[112].v: 14 }
std/grid:stored { rev8[113].v: 142 }
std/grid:stored { rev8[114].v: 78 }
std/grid:stored { rev8[115].v: 206 }
std/grid:stored { rev8[116].v: 46 }
std/grid:stored { rev8[117].v: 174 }
std/grid:stored { rev8[118].v: 110 }
std/grid:stored { rev8[119].v: 238 }
std/grid:stored { rev8[120].v: 30 }
std/grid:stored { rev8[121].v: 158 }
std/grid:stored { rev8[122].v: 94 }
std/grid:stored { rev8[123].v: 222 }
std/grid:stored { rev8[124].v: 62 }
std/grid:stored { rev8[125].v: 190 }
std/grid:stored { rev8[126].v: 126 }
std/grid:stored { rev8[127].v: 254 }
std/grid:stored { rev8[128].v: 1 }
std/grid:stored { rev8[129].v: 129 }
std/grid:stored { rev8[130].v: 65 }
std/grid:stored { rev8[131].v: 193 }
std/grid:stored { rev8[132].v: 33 }
std/grid:stored { rev8[133].v: 161 }
std/grid:stored { rev8[134].v: 97 }
std/grid:stored { rev8[135].v: 225 }
std/grid:stored { rev8[136].v: 17 }
std/grid:stored { rev8[137].v: 145 }
std/grid:stored { rev8[138].v: 81 }
std/grid:stored { rev8[139].v: 209 }
std/grid:stored { rev8[140].v: 49 }
std/grid:stored { rev8[141].v: 177 }
std/grid:stored { rev8[142].v: 113 }
std/grid:stored { rev8[143].v: 241 }
std/grid:stored { rev8[144].v: 9 }
std/grid:stored { rev8[145].v: 137 }
std/grid:stored { rev8[146].v: 73 }
std/grid:stored { rev8[147].v: 201 }
std/grid:stored { rev8[148].v: 41 }
std/grid:stored { rev8[149].v: 169 }
std/grid:stored { rev8[150].v: 105 }
std/grid:stored { rev8[151].v: 233 }
std/grid:stored { rev8[152].v: 25 }
std/grid:stored { rev8[153].v: 153 }
std/grid:stored { rev8[154].v: 89 }
std/grid:stored { rev8[155].v: 217 }
std/grid:stored { rev8[156].v: 57 }
std/grid:stored { rev8[157].v: 185 }
std/grid:stored { rev8[158].v: 121 }
std/grid:stored { rev8[159].v: 249 }
std/grid:stored { rev8[160].v: 5 }
std/grid:stored { rev8[161].v: 133 }
std/grid:stored { rev8[162].v: 69 }
std/grid:stored { rev8[163].v: 197 }
std/grid:stored { rev8[164].v: 37 }
std/grid:stored { rev8[165].v: 165 }
std/grid:stored { rev8[166].v: 101 }
std/grid:stored { rev8[167].v: 229 }
std/grid:stored { rev8[168].v: 21 }
std/grid:stored { rev8[169].v: 149 }
std/grid:stored { rev8[170].v: 85 }
std/grid:stored { rev8[171].v: 213 }
std/grid:stored { rev8[172].v: 53 }
std/grid:stored { rev8[173].v: 181 }
std/grid:stored { rev8[174].v: 117 }
std/grid:stored { rev8[175].v: 245 }
std/grid:stored { rev8[176].v: 13 }
std/grid:stored { rev8[177].v: 141 }
std/grid:stored { rev8[178].v: 77 }
std/grid:stored { rev8[179].v: 205 }
std/grid:stored { rev8[180].v: 45 }
std/grid:stored { rev8[181].v: 173 }
std/grid:stored { rev8[182].v: 109 }
std/grid:stored { rev8[183].v: 237 }
std/grid:stored { rev8[184].v: 29 }
std/grid:stored { rev8[185].v: 157 }
std/grid:stored { rev8[186].v: 93 }
std/grid:stored { rev8[187].v: 221 }
std/grid:stored { rev8[188].v: 61 }
std/grid:stored { rev8[189].v: 189 }
std/grid:stored { rev8[190].v: 125 }
std/grid:stored { rev8[191].v: 253 }
std/grid:stored { rev8[192].v: 3 }
std/grid:stored { rev8[193].v: 131 }
std/grid:stored { rev8[194].v: 67 }
std/grid:stored { rev8[195].v: 195 }
std/grid:stored { rev8[196].v: 35 }
std/grid:stored { rev8[197].v: 163 }
std/grid:stored { rev8[198].v: 99 }
std/grid:stored { rev8[199].v: 227 }
std/grid:stored { rev8[200].v: 19 }
std/grid:stored { rev8[201].v: 147 }
std/grid:stored { rev8[202].v: 83 }
std/grid:stored { rev8[203].v: 211 }
std/grid:stored { rev8[204].v: 51 }
std/grid:stored { rev8[205].v: 179 }
std/grid:stored { rev8[206].v: 115 }
std/grid:stored { rev8[207].v: 243 }
std/grid:stored { rev8[208].v: 11 }
std/grid:stored { rev8[209].v: 139 }
std/grid:stored { rev8[210].v: 75 }
std/grid:stored { rev8[211].v: 203 }
std/grid:stored { rev8[212].v: 43 }
std/grid:stored { rev8[213].v: 171 }
std/grid:stored { rev8[214].v: 107 }
std/grid:stored { rev8[215].v: 235 }
std/grid:stored { rev8[216].v: 27 }
std/grid:stored { rev8[217].v: 155 }
std/grid:stored { rev8[218].v: 91 }
std/grid:stored { rev8[219].v: 219 }
std/grid:stored { rev8[220].v: 59 }
std/grid:stored { rev8[221].v: 187 }
std/grid:stored { rev8[222].v: 123 }
std/grid:stored { rev8[223].v: 251 }
std/grid:stored { rev8[224].v: 7 }
std/grid:stored { rev8[225].v: 135 }
std/grid:stored { rev8[226].v: 71 }
std/grid:stored { rev8[227].v: 199 }
std/grid:stored { rev8[228].v: 39 }
std/grid:stored { rev8[229].v: 167 }
std/grid:stored { rev8[230].v: 103 }
std/grid:stored { rev8[231].v: 231 }
std/grid:stored { rev8[232].v: 23 }
std/grid:stored { rev8[233].v: 151 }
std/grid:stored { rev8[234].v: 87 }
std/grid:stored { rev8[235].v: 215 }
std/grid:stored { rev8[236].v: 55 }
std/grid:stored { rev8[237].v: 183 }
std/grid:stored { rev8[238].v: 119 }
std/grid:stored { rev8[239].v: 247 }
std/grid:stored { rev8[240].v: 15 }
std/grid:stored { rev8[241].v: 143 }
std/grid:stored { rev8[242].v: 79 }
std/grid:stored { rev8[243].v: 207 }
std/grid:stored { rev8[244].v: 47 }
std/grid:stored { rev8[245].v: 175 }
std/grid:stored { rev8[246].v: 111 }
std/grid:stored { rev8[247].v: 239 }
std/grid:stored { rev8[248].v: 31 }
std/grid:stored { rev8[249].v: 159 }
std/grid:stored { rev8[250].v: 95 }
std/grid:stored { rev8[251].v: 223 }
std/grid:stored { rev8[252].v: 63 }
std/grid:stored { rev8[253].v: 191 }
std/grid:stored { rev8[254].v: 127 }
std/grid:stored { rev8[255].v: 255 }
// main
std/grid:stored { gx[0].v: @as(u64, 1311768467463790320) }
|> std/grid:stored { pow2[0].v: 1 }
|> p2fill(k: 1): _
|> xtfill(idx: 0): _
|> for(0..5000000)
    ! each ii
        |> idv(v: @as(i64, @intCast(ii))): ti
        |> std/store:stored { st.i: ti }
        |> mstep(): _
    | done
    |> idv(v: @as(i64, @intCast(gs[0].v))): ss
    |> std/io:print.ln("{{ ss:d }}")

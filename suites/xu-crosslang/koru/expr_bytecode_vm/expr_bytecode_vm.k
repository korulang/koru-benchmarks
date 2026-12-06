import std/io
import std/grid

// expr_bytecode_vm — lex+parse+VM over 16 fixed expressions, 160*16*100 runs
// grids: TK/TV tokens, CD/IM code, ST stack[32], EXPR bytes + EXOFF offsets
// ACC: 0 pos 1 ntok 2 ncode 3 i 4 n 5 v 6 b 7 exptr 8 sp 9 ip 10 steps
//      11 op 12 x 13 y 14 z 15 rng 16 ei 17 run_i 18 rnd 19 tmp 20 tmp2
//      21 a 22 bb 23 eioff 24 j 25 cv 26 cn
// G: 0 total_insts 1 ck 2 rng
std/grid:new(TK, size: 512) { v: 0[i64] }
std/grid:new(TV, size: 512) { v: 0[i64] }
std/grid:new(CD, size: 1024) { v: 0[i64] }
std/grid:new(IM, size: 1024) { v: 0[i64] }
std/grid:new(ST, size: 32) { v: 0[i64] }
std/grid:new(EXPR, size: 4096) { v: 0[i64] }
std/grid:new(EXOFF, size: 17) { v: 0[i64] }
std/grid:new(ACC, size: 64) { v: 0[i64] }
std/grid:new(G, size: 8) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ---- lexer: one expression at ACC7=base, ACC4=len -> TK/TV, ntok in ACC1, pos=0 ----
pub tor lex {} -> i64
lex = std/grid:stored { ACC[1].v: 0, ACC[0].v: 0, ACC[3].v: 0 }
    |> lex1(): _ -> 0

pub tor lex1 {} -> i64
lex1 = if(ACC[3].v >= ACC[4].v)
| then
    // sentinel token 0
    |> std/grid:stored { TK[@as(usize, @intCast(ACC[1].v))].v: 0, TV[@as(usize, @intCast(ACC[1].v))].v: 0, ACC[1].v: ACC[1].v + 1, ACC[0].v: 0 }
    |> ret0(): _ -> 0
| else
    |> lexb(): _ -> 0

pub tor lexb {} -> i64
lexb = std/grid:stored { ACC[6].v: EXPR[@as(usize, @intCast(ACC[7].v + ACC[3].v))].v }
    |> lexb1(): _ -> 0

// dispatch on byte value
pub tor lexb1 {} -> i64
lexb1 = if(ACC[6].v == 32)
| then
    |> std/grid:stored { ACC[3].v: ACC[3].v + 1 }
    |> lex1(): _ -> 0
| else
    |> elseif2(b: ACC[6].v): _ -> 0

// helper for digit check via second tor (else-if unsupported)
pub tor elseif2 { b: i64 } -> i64
elseif2 = if(b >= 48)
| then
    |> elseif3(b): _ -> 0
| else
    |> lexsym(): _ -> 0

pub tor elseif3 { b: i64 } -> i64
elseif3 = if(b <= 57)
| then
    // number: v=0; while digit: v=(v*10+d)&mask30
    |> std/grid:stored { ACC[5].v: 0 }
    |> num1(): _ -> 0
| else
    |> lexsym(): _ -> 0

pub tor num1 {} -> i64
num1 = if(ACC[3].v >= ACC[4].v)
| then
    // push token 1 with val ACC5
    |> pushnum(): _ -> 0
| else
    |> num2(): _ -> 0

pub tor num2 {} -> i64
num2 = std/grid:stored { ACC[19].v: EXPR[@as(usize, @intCast(ACC[7].v + ACC[3].v))].v }
    |> num3(): _ -> 0

pub tor num3 {} -> i64
num3 = if(ACC[19].v < 48)
| then
    |> pushnum(): _ -> 0
| else
    |> num3b(): _ -> 0

pub tor num3b {} -> i64
num3b = if(ACC[19].v > 57)
| then
    |> pushnum(): _ -> 0
| else
    |> std/grid:stored { ACC[5].v: @rem(ACC[5].v * 10 + (ACC[19].v - 48), 1073741824), ACC[3].v: ACC[3].v + 1 }
    |> num1(): _ -> 0

pub tor pushnum {} -> i64
pushnum = std/grid:stored { TK[@as(usize, @intCast(ACC[1].v))].v: 1, TV[@as(usize, @intCast(ACC[1].v))].v: ACC[5].v, ACC[1].v: ACC[1].v + 1 }
    |> lex1(): _ -> 0

// symbol dispatch: x=120->2 y=121->3 z=122->4 +=43->5 -=45->6 *=42->7 /=47->8
// %=37->9 &=38->10 |=124->11 ^=94->12 ~=126->13 (==40->14 else->15
pub tor lexsym {} -> i64
lexsym = if(ACC[6].v == 120)
| then
    |> pushsym(t: 2): _ -> 0
| else
    |> lexsym2(): _ -> 0

pub tor lexsym2 {} -> i64
lexsym2 = if(ACC[6].v == 121)
| then
    |> pushsym(t: 3): _ -> 0
| else
    |> lexsym3(): _ -> 0

pub tor lexsym3 {} -> i64
lexsym3 = if(ACC[6].v == 122)
| then
    |> pushsym(t: 4): _ -> 0
| else
    |> lexsym4(): _ -> 0

pub tor lexsym4 {} -> i64
lexsym4 = if(ACC[6].v == 43)
| then
    |> pushsym(t: 5): _ -> 0
| else
    |> lexsym5(): _ -> 0

pub tor lexsym5 {} -> i64
lexsym5 = if(ACC[6].v == 45)
| then
    |> pushsym(t: 6): _ -> 0
| else
    |> lexsym6(): _ -> 0

pub tor lexsym6 {} -> i64
lexsym6 = if(ACC[6].v == 42)
| then
    |> pushsym(t: 7): _ -> 0
| else
    |> lexsym7(): _ -> 0

pub tor lexsym7 {} -> i64
lexsym7 = if(ACC[6].v == 47)
| then
    |> pushsym(t: 8): _ -> 0
| else
    |> lexsym8(): _ -> 0

pub tor lexsym8 {} -> i64
lexsym8 = if(ACC[6].v == 37)
| then
    |> pushsym(t: 9): _ -> 0
| else
    |> lexsym9(): _ -> 0

pub tor lexsym9 {} -> i64
lexsym9 = if(ACC[6].v == 38)
| then
    |> pushsym(t: 10): _ -> 0
| else
    |> lexsym10(): _ -> 0

pub tor lexsym10 {} -> i64
lexsym10 = if(ACC[6].v == 124)
| then
    |> pushsym(t: 11): _ -> 0
| else
    |> lexsym11(): _ -> 0

pub tor lexsym11 {} -> i64
lexsym11 = if(ACC[6].v == 94)
| then
    |> pushsym(t: 12): _ -> 0
| else
    |> lexsym12(): _ -> 0

pub tor lexsym12 {} -> i64
lexsym12 = if(ACC[6].v == 126)
| then
    |> pushsym(t: 13): _ -> 0
| else
    |> lexsym13(): _ -> 0

pub tor lexsym13 {} -> i64
lexsym13 = if(ACC[6].v == 40)
| then
    |> pushsym(t: 14): _ -> 0
| else
    |> pushsym(t: 15): _ -> 0

pub tor pushsym { t: i64 } -> i64
pushsym = std/grid:stored { TK[@as(usize, @intCast(ACC[1].v))].v: t, TV[@as(usize, @intCast(ACC[1].v))].v: 0, ACC[1].v: ACC[1].v + 1, ACC[3].v: ACC[3].v + 1 }
    |> lex1(): _ -> 0

// ---- emit(op,imm): CD/IM append; uses ACC19=op ACC20=imm ----
pub tor emit {} -> i64
emit = std/grid:stored { CD[@as(usize, @intCast(ACC[2].v))].v: ACC[19].v, IM[@as(usize, @intCast(ACC[2].v))].v: ACC[20].v, ACC[2].v: ACC[2].v + 1 }
    |> ret0(): _ -> 0

// ---- parser ----
pub tor por {} -> i64
por = por0(): _ -> 0

pub tor por0 {} -> i64
por0 = porx(): _ -> 0

pub tor porx {} -> i64
porx = pxor(): _ -> 0
    |> por1(): _ -> 0

pub tor pxor {} -> i64
pxor = pand(): _ -> 0
    |> pxor1(): _ -> 0

pub tor pxor1 {} -> i64
pxor1 = if(TK[@as(usize, @intCast(ACC[0].v))].v == 12)
| then
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> pxor2(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor pxor2 {} -> i64
pxor2 = pand(): _ -> 0
    |> std/grid:stored { ACC[19].v: 12, ACC[20].v: 0 }
    |> emit(): _
    |> pxor1(): _ -> 0

pub tor por1 {} -> i64
por1 = if(TK[@as(usize, @intCast(ACC[0].v))].v == 11)
| then
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> porx2(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor porx2 {} -> i64
porx2 = pxor(): _ -> 0
    |> std/grid:stored { ACC[19].v: 11, ACC[20].v: 0 }
    |> emit(): _
    |> por1(): _ -> 0

pub tor pand {} -> i64
pand = padd(): _ -> 0
    |> pand1(): _ -> 0

pub tor pand1 {} -> i64
pand1 = if(TK[@as(usize, @intCast(ACC[0].v))].v == 10)
| then
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> pand2(): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor pand2 {} -> i64
pand2 = padd(): _ -> 0
    |> std/grid:stored { ACC[19].v: 10, ACC[20].v: 0 }
    |> emit(): _
    |> pand1(): _ -> 0

pub tor padd {} -> i64
padd = pmul(): _ -> 0
    |> padd1(): _ -> 0

pub tor padd1 {} -> i64
padd1 = if(TK[@as(usize, @intCast(ACC[0].v))].v == 5)
| then
    |> padd2(op: 5): _ -> 0
| else
    |> padd1b(): _ -> 0

pub tor padd1b {} -> i64
padd1b = if(TK[@as(usize, @intCast(ACC[0].v))].v == 6)
| then
    |> padd2(op: 6): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor padd2 { op: i64 } -> i64
padd2 = std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> pmul(): _
    |> std/grid:stored { ACC[19].v: op, ACC[20].v: 0 }
    |> emit(): _
    |> padd1(): _ -> 0

pub tor pmul {} -> i64
pmul = pun(): _ -> 0
    |> pmul1(): _ -> 0

pub tor pmul1 {} -> i64
pmul1 = if(TK[@as(usize, @intCast(ACC[0].v))].v == 7)
| then
    |> pmul2(op: 7): _ -> 0
| else
    |> pmul1b(): _ -> 0

pub tor pmul1b {} -> i64
pmul1b = if(TK[@as(usize, @intCast(ACC[0].v))].v == 8)
| then
    |> pmul2(op: 8): _ -> 0
| else
    |> pmul1c(): _ -> 0

pub tor pmul1c {} -> i64
pmul1c = if(TK[@as(usize, @intCast(ACC[0].v))].v == 9)
| then
    |> pmul2(op: 9): _ -> 0
| else
    |> ret0(): _ -> 0

pub tor pmul2 { op: i64 } -> i64
pmul2 = std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> pun(): _
    |> std/grid:stored { ACC[19].v: op, ACC[20].v: 0 }
    |> emit(): _
    |> pmul1(): _ -> 0

pub tor pun {} -> i64
pun = if(TK[@as(usize, @intCast(ACC[0].v))].v == 6)
| then
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> pun2(): _ -> 0
| else
    |> punb(): _ -> 0

pub tor punb {} -> i64
punb = if(TK[@as(usize, @intCast(ACC[0].v))].v == 13)
| then
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> pun3(): _ -> 0
| else
    |> pprim(): _ -> 0

pub tor pun2 {} -> i64
pun2 = pun(): _ -> 0
    |> std/grid:stored { ACC[19].v: 13, ACC[20].v: 0 }
    |> emit(): _
    |> ret0(): _ -> 0

pub tor pun3 {} -> i64
pun3 = pun(): _ -> 0
    |> std/grid:stored { ACC[19].v: 14, ACC[20].v: 0 }
    |> emit(): _
    |> ret0(): _ -> 0

pub tor pprim {} -> i64
pprim = if(TK[@as(usize, @intCast(ACC[0].v))].v == 1)
| then
    |> std/grid:stored { ACC[19].v: 1, ACC[20].v: TV[@as(usize, @intCast(ACC[0].v))].v, ACC[0].v: ACC[0].v + 1 }
    |> emit(): _ -> 0
| else
    |> pprimb(): _ -> 0

pub tor pprimb {} -> i64
pprimb = if(TK[@as(usize, @intCast(ACC[0].v))].v == 2)
| then
    |> pprimv(op: 2): _ -> 0
| else
    |> pprimc(): _ -> 0

pub tor pprimc {} -> i64
pprimc = if(TK[@as(usize, @intCast(ACC[0].v))].v == 3)
| then
    |> pprimv(op: 3): _ -> 0
| else
    |> pprimd(): _ -> 0

pub tor pprimd {} -> i64
pprimd = if(TK[@as(usize, @intCast(ACC[0].v))].v == 4)
| then
    |> pprimv(op: 4): _ -> 0
| else
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> por(): _
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> ret0(): _ -> 0

pub tor pprimv { op: i64 } -> i64
pprimv = std/grid:stored { ACC[19].v: op, ACC[20].v: 0, ACC[0].v: ACC[0].v + 1 }
    |> emit(): _ -> 0

// ---- VM ----
// run one program: CD/IM compiled, x/y/z in ACC12/13/14; result st[sp-1]
pub tor vm {} -> i64
vm = std/grid:stored { ACC[8].v: 0, ACC[9].v: 0, ACC[10].v: 0 }
    |> vm1(): _ -> 0

pub tor vm1 {} -> i64
vm1 = if(ACC[9].v >= ACC[2].v)
| then -> 0
| else
    |> std/grid:stored { ACC[11].v: CD[@as(usize, @intCast(ACC[9].v))].v }
    |> vm2(): _ -> 0

pub tor vm2 {} -> i64
vm2 = if(ACC[11].v == 0)
| then -> 0
| else
    |> std/grid:stored { ACC[10].v: ACC[10].v + 1 }
    |> vmop(): _ -> 0

pub tor vmop {} -> i64
vmop = if(ACC[11].v == 1)
| then
    // push imm
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v))].v: IM[@as(usize, @intCast(ACC[9].v))].v, ACC[8].v: ACC[8].v + 1, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop2(): _ -> 0

pub tor vmop2 {} -> i64
vmop2 = if(ACC[11].v == 2)
| then
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v))].v: ACC[12].v, ACC[8].v: ACC[8].v + 1, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop3(): _ -> 0

pub tor vmop3 {} -> i64
vmop3 = if(ACC[11].v == 3)
| then
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v))].v: ACC[13].v, ACC[8].v: ACC[8].v + 1, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop4(): _ -> 0

pub tor vmop4 {} -> i64
vmop4 = if(ACC[11].v == 4)
| then
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v))].v: ACC[14].v, ACC[8].v: ACC[8].v + 1, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop5(): _ -> 0

// binary ops 5..12: sp-=1; st[sp-1] = f(st[sp-1],st[sp]); ip+=1
pub tor vmop5 {} -> i64
vmop5 = if(ACC[11].v == 5)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: @rem(ACC[21].v + ACC[22].v, 1073741824), ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop6(): _ -> 0

pub tor vmop6 {} -> i64
vmop6 = if(ACC[11].v == 6)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: @rem(ACC[21].v - ACC[22].v + 1073741824, 1073741824), ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop7(): _ -> 0

pub tor vmop7 {} -> i64
vmop7 = if(ACC[11].v == 7)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: @rem(ST[@as(usize, @intCast(ACC[8].v - 1))].v, 32768), ACC[22].v: @rem(ST[@as(usize, @intCast(ACC[8].v))].v, 32768) }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: @rem(ACC[21].v * ACC[22].v, 1073741824), ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop8(): _ -> 0

pub tor vmop8 {} -> i64
vmop8 = if(ACC[11].v == 8)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v + 1 }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: @divTrunc(ACC[21].v, ACC[22].v), ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop9(): _ -> 0

pub tor vmop9 {} -> i64
vmop9 = if(ACC[11].v == 9)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v + 1 }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: @rem(ACC[21].v, ACC[22].v), ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop10(): _ -> 0

pub tor vmop10 {} -> i64
vmop10 = if(ACC[11].v == 10)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: ACC[21].v & ACC[22].v, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop11(): _ -> 0

pub tor vmop11 {} -> i64
vmop11 = if(ACC[11].v == 11)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: ACC[21].v | ACC[22].v, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop12(): _ -> 0

pub tor vmop12 {} -> i64
vmop12 = if(ACC[11].v == 12)
| then
    |> std/grid:stored { ACC[8].v: ACC[8].v - 1 }
    |> std/grid:stored { ACC[21].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v, ACC[22].v: ST[@as(usize, @intCast(ACC[8].v))].v }
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: ACC[21].v ^ ACC[22].v, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop13(): _ -> 0

// unary ops 13 (~x -> ^mask30), 14 (~x&mask -> ^mask30 same)
pub tor vmop13 {} -> i64
vmop13 = if(ACC[11].v == 13)
| then
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: @rem(1073741824 - ST[@as(usize, @intCast(ACC[8].v - 1))].v, 1073741824), ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    |> vmop14(): _ -> 0

pub tor vmop14 {} -> i64
vmop14 = if(ACC[11].v == 14)
| then
    |> std/grid:stored { ST[@as(usize, @intCast(ACC[8].v - 1))].v: ST[@as(usize, @intCast(ACC[8].v - 1))].v ^ 1073741823, ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0
| else
    // unknown op: ip+=1 continue
    |> std/grid:stored { ACC[9].v: ACC[9].v + 1 }
    |> vm1(): _ -> 0

// ---- driver ----
// for each rnd<160, ei<16: set expr ptr/len, lex, parse, push op0, run_i<100
pub tor rndlp {} -> i64
rndlp = if(ACC[18].v >= 160)
| then -> 0
| else
    |> std/grid:stored { ACC[16].v: 0 }
    |> eilp(): _ -> 0

pub tor eilp {} -> i64
eilp = if(ACC[16].v >= 16)
| then
    |> std/grid:stored { ACC[18].v: ACC[18].v + 1 }
    |> rndlp(): _ -> 0
| else
    // expr ptr = EXOFF[ei], len = EXOFF[ei+1]-EXOFF[ei]
    |> std/grid:stored { ACC[23].v: EXOFF[@as(usize, @intCast(ACC[16].v))].v }
    |> eilp1(): _ -> 0

pub tor eilp1 {} -> i64
eilp1 = std/grid:stored { ACC[7].v: ACC[23].v, ACC[4].v: EXOFF[@as(usize, @intCast(ACC[16].v + 1))].v - ACC[23].v, ACC[2].v: 0, ACC[0].v: 0 }
    |> lex(): _
    |> por(): _
    // push op 0 sentinel
    |> std/grid:stored { CD[@as(usize, @intCast(ACC[2].v))].v: 0, IM[@as(usize, @intCast(ACC[2].v))].v: 0, ACC[2].v: ACC[2].v + 1 }
    |> std/grid:stored { ACC[17].v: 0 }
    |> runlp(): _ -> 0

pub tor runlp {} -> i64
runlp = if(ACC[17].v >= 100)
| then
    |> std/grid:stored { ACC[16].v: ACC[16].v + 1 }
    |> eilp(): _ -> 0
| else
    // rng x3 -> x,y,z
    |> std/grid:stored { G[2].v: @rem(G[2].v * 1103515245 + 12345, 2147483648) }
    |> std/grid:stored { ACC[12].v: @rem(G[2].v, 65536) }
    |> std/grid:stored { G[2].v: @rem(G[2].v * 1103515245 + 12345, 2147483648) }
    |> std/grid:stored { ACC[13].v: @rem(G[2].v, 65536) }
    |> std/grid:stored { G[2].v: @rem(G[2].v * 1103515245 + 12345, 2147483648) }
    |> std/grid:stored { ACC[14].v: @rem(G[2].v, 65536) }
    |> vm(): _
    // total_insts += steps; ck = (ck*31 + st[sp-1]) % 1000000007
    |> std/grid:stored { G[0].v: G[0].v + ACC[10].v }
    |> std/grid:stored { G[1].v: @rem(G[1].v * 31 + ST[@as(usize, @intCast(ACC[8].v - 1))].v, 1000000007) }
    |> std/grid:stored { ACC[17].v: ACC[17].v + 1 }
    |> runlp(): _ -> 0

pub tor fin {} -> i64
fin = std/io:print.ln("{{ G[0].v:d }}")
    |> std/io:print.ln("{{ G[1].v:d }}")
    |> ret0(): _ -> 0

// ---- EXPR bytes: 16 expressions concatenated; EXOFF[17] offsets ----
// exprs (Xu literals):
// 0: ((x + y) * (z + 7) - (x ^ y)) / ((z & 15) + 1) + (x % 97)
// 1: (~x & 65535) + ((y * 13 + z) ^ (x + y + z)) - (y / 3)
// 2: ((x * 3 + y * 5 + z * 7) ^ (x * 11 - y)) + ((z | 255) & (x + 1023))
// 3: -(x - y) + (z * (x & 255) + (y % 31)) ^ (~z & 4095)
// 4: (((x + 17) * (y + 29)) % 65521) + ((z ^ (x + y)) / ((x & 7) + 1))
// 5: ((x | y) & (y | z) & (z | x)) + ((x ^ y ^ z) * 19) - (z % 17)
// 6: (x + (y + (z + (x * 3 + (y * 5 - z))))) & 1048575
// 7: ((x / 5 + y / 7 + z / 11) * (x % 13 + y % 17 + 1)) ^ (x + z)
// 8: ((~x & 1023) * (~y & 1023) + (~z & 1023)) % 1000003
// 9: (((x ^ 12345) + (y ^ 6789)) * 7) / ((z % 23) + 2) + (y & 511)
// 10: (x * (y & 63) - y * (z & 63) + z * (x & 63)) ^ ((x + y) | z)
// 11: ((x + y + z) * (x + y + z)) / (x % 29 + y % 31 + 3) + (~(x & y) & 8191)
// 12: (((x & 4095) + 1) * ((y & 4095) + 3) + ((z & 4095) + 5)) ^ (x * 17)
// 13: ((x - (y - (z - x))) + (y * 9 - z * 5)) % 99991 + (x & z)
// 14: ((x | 85) ^ (y | 170) ^ (z | 51)) + ((x + y) * 23) / ((y & 31) + 1)
// 15: ((((x + 3) * 5 - y) ^ (z + 11)) + ((y + 7) * (z & 127))) % 524287

pub tor exprfill {} -> i64
exprfill = idv(v: 0): _ -> 0
    |> std/grid:stored { EXPR[0].v: 40, EXPR[1].v: 40, EXPR[2].v: 120, EXPR[3].v: 32, EXPR[4].v: 43, EXPR[5].v: 32, EXPR[6].v: 121, EXPR[7].v: 41 }
    |> std/grid:stored { EXPR[8].v: 32, EXPR[9].v: 42, EXPR[10].v: 32, EXPR[11].v: 40, EXPR[12].v: 122, EXPR[13].v: 32, EXPR[14].v: 43, EXPR[15].v: 32 }
    |> std/grid:stored { EXPR[16].v: 55, EXPR[17].v: 41, EXPR[18].v: 32, EXPR[19].v: 45, EXPR[20].v: 32, EXPR[21].v: 40, EXPR[22].v: 120, EXPR[23].v: 32 }
    |> std/grid:stored { EXPR[24].v: 94, EXPR[25].v: 32, EXPR[26].v: 121, EXPR[27].v: 41, EXPR[28].v: 41, EXPR[29].v: 32, EXPR[30].v: 47, EXPR[31].v: 32 }
    |> std/grid:stored { EXPR[32].v: 40, EXPR[33].v: 40, EXPR[34].v: 122, EXPR[35].v: 32, EXPR[36].v: 38, EXPR[37].v: 32, EXPR[38].v: 49, EXPR[39].v: 53 }
    |> std/grid:stored { EXPR[40].v: 41, EXPR[41].v: 32, EXPR[42].v: 43, EXPR[43].v: 32, EXPR[44].v: 49, EXPR[45].v: 41, EXPR[46].v: 32, EXPR[47].v: 43 }
    |> std/grid:stored { EXPR[48].v: 32, EXPR[49].v: 40, EXPR[50].v: 120, EXPR[51].v: 32, EXPR[52].v: 37, EXPR[53].v: 32, EXPR[54].v: 57, EXPR[55].v: 55 }
    |> std/grid:stored { EXPR[56].v: 41, EXPR[57].v: 40, EXPR[58].v: 126, EXPR[59].v: 120, EXPR[60].v: 32, EXPR[61].v: 38, EXPR[62].v: 32, EXPR[63].v: 54 }
    |> std/grid:stored { EXPR[64].v: 53, EXPR[65].v: 53, EXPR[66].v: 51, EXPR[67].v: 53, EXPR[68].v: 41, EXPR[69].v: 32, EXPR[70].v: 43, EXPR[71].v: 32 }
    |> std/grid:stored { EXPR[72].v: 40, EXPR[73].v: 40, EXPR[74].v: 121, EXPR[75].v: 32, EXPR[76].v: 42, EXPR[77].v: 32, EXPR[78].v: 49, EXPR[79].v: 51 }
    |> std/grid:stored { EXPR[80].v: 32, EXPR[81].v: 43, EXPR[82].v: 32, EXPR[83].v: 122, EXPR[84].v: 41, EXPR[85].v: 32, EXPR[86].v: 94, EXPR[87].v: 32 }
    |> std/grid:stored { EXPR[88].v: 40, EXPR[89].v: 120, EXPR[90].v: 32, EXPR[91].v: 43, EXPR[92].v: 32, EXPR[93].v: 121, EXPR[94].v: 32, EXPR[95].v: 43 }
    |> std/grid:stored { EXPR[96].v: 32, EXPR[97].v: 122, EXPR[98].v: 41, EXPR[99].v: 41, EXPR[100].v: 32, EXPR[101].v: 45, EXPR[102].v: 32, EXPR[103].v: 40 }
    |> std/grid:stored { EXPR[104].v: 121, EXPR[105].v: 32, EXPR[106].v: 47, EXPR[107].v: 32, EXPR[108].v: 51, EXPR[109].v: 41, EXPR[110].v: 40, EXPR[111].v: 40 }
    |> std/grid:stored { EXPR[112].v: 120, EXPR[113].v: 32, EXPR[114].v: 42, EXPR[115].v: 32, EXPR[116].v: 51, EXPR[117].v: 32, EXPR[118].v: 43, EXPR[119].v: 32 }
    |> std/grid:stored { EXPR[120].v: 121, EXPR[121].v: 32, EXPR[122].v: 42, EXPR[123].v: 32, EXPR[124].v: 53, EXPR[125].v: 32, EXPR[126].v: 43, EXPR[127].v: 32 }
    |> std/grid:stored { EXPR[128].v: 122, EXPR[129].v: 32, EXPR[130].v: 42, EXPR[131].v: 32, EXPR[132].v: 55, EXPR[133].v: 41, EXPR[134].v: 32, EXPR[135].v: 94 }
    |> std/grid:stored { EXPR[136].v: 32, EXPR[137].v: 40, EXPR[138].v: 120, EXPR[139].v: 32, EXPR[140].v: 42, EXPR[141].v: 32, EXPR[142].v: 49, EXPR[143].v: 49 }
    |> std/grid:stored { EXPR[144].v: 32, EXPR[145].v: 45, EXPR[146].v: 32, EXPR[147].v: 121, EXPR[148].v: 41, EXPR[149].v: 41, EXPR[150].v: 32, EXPR[151].v: 43 }
    |> std/grid:stored { EXPR[152].v: 32, EXPR[153].v: 40, EXPR[154].v: 40, EXPR[155].v: 122, EXPR[156].v: 32, EXPR[157].v: 124, EXPR[158].v: 32, EXPR[159].v: 50 }
    |> std/grid:stored { EXPR[160].v: 53, EXPR[161].v: 53, EXPR[162].v: 41, EXPR[163].v: 32, EXPR[164].v: 38, EXPR[165].v: 32, EXPR[166].v: 40, EXPR[167].v: 120 }
    |> std/grid:stored { EXPR[168].v: 32, EXPR[169].v: 43, EXPR[170].v: 32, EXPR[171].v: 49, EXPR[172].v: 48, EXPR[173].v: 50, EXPR[174].v: 51, EXPR[175].v: 41 }
    |> std/grid:stored { EXPR[176].v: 41, EXPR[177].v: 45, EXPR[178].v: 40, EXPR[179].v: 120, EXPR[180].v: 32, EXPR[181].v: 45, EXPR[182].v: 32, EXPR[183].v: 121 }
    |> std/grid:stored { EXPR[184].v: 41, EXPR[185].v: 32, EXPR[186].v: 43, EXPR[187].v: 32, EXPR[188].v: 40, EXPR[189].v: 122, EXPR[190].v: 32, EXPR[191].v: 42 }
    |> std/grid:stored { EXPR[192].v: 32, EXPR[193].v: 40, EXPR[194].v: 120, EXPR[195].v: 32, EXPR[196].v: 38, EXPR[197].v: 32, EXPR[198].v: 50, EXPR[199].v: 53 }
    |> std/grid:stored { EXPR[200].v: 53, EXPR[201].v: 41, EXPR[202].v: 32, EXPR[203].v: 43, EXPR[204].v: 32, EXPR[205].v: 40, EXPR[206].v: 121, EXPR[207].v: 32 }
    |> std/grid:stored { EXPR[208].v: 37, EXPR[209].v: 32, EXPR[210].v: 51, EXPR[211].v: 49, EXPR[212].v: 41, EXPR[213].v: 41, EXPR[214].v: 32, EXPR[215].v: 94 }
    |> std/grid:stored { EXPR[216].v: 32, EXPR[217].v: 40, EXPR[218].v: 126, EXPR[219].v: 122, EXPR[220].v: 32, EXPR[221].v: 38, EXPR[222].v: 32, EXPR[223].v: 52 }
    |> std/grid:stored { EXPR[224].v: 48, EXPR[225].v: 57, EXPR[226].v: 53, EXPR[227].v: 41, EXPR[228].v: 40, EXPR[229].v: 40, EXPR[230].v: 40, EXPR[231].v: 120 }
    |> std/grid:stored { EXPR[232].v: 32, EXPR[233].v: 43, EXPR[234].v: 32, EXPR[235].v: 49, EXPR[236].v: 55, EXPR[237].v: 41, EXPR[238].v: 32, EXPR[239].v: 42 }
    |> std/grid:stored { EXPR[240].v: 32, EXPR[241].v: 40, EXPR[242].v: 121, EXPR[243].v: 32, EXPR[244].v: 43, EXPR[245].v: 32, EXPR[246].v: 50, EXPR[247].v: 57 }
    |> std/grid:stored { EXPR[248].v: 41, EXPR[249].v: 41, EXPR[250].v: 32, EXPR[251].v: 37, EXPR[252].v: 32, EXPR[253].v: 54, EXPR[254].v: 53, EXPR[255].v: 53 }
    |> std/grid:stored { EXPR[256].v: 50, EXPR[257].v: 49, EXPR[258].v: 41, EXPR[259].v: 32, EXPR[260].v: 43, EXPR[261].v: 32, EXPR[262].v: 40, EXPR[263].v: 40 }
    |> std/grid:stored { EXPR[264].v: 122, EXPR[265].v: 32, EXPR[266].v: 94, EXPR[267].v: 32, EXPR[268].v: 40, EXPR[269].v: 120, EXPR[270].v: 32, EXPR[271].v: 43 }
    |> std/grid:stored { EXPR[272].v: 32, EXPR[273].v: 121, EXPR[274].v: 41, EXPR[275].v: 41, EXPR[276].v: 32, EXPR[277].v: 47, EXPR[278].v: 32, EXPR[279].v: 40 }
    |> std/grid:stored { EXPR[280].v: 40, EXPR[281].v: 120, EXPR[282].v: 32, EXPR[283].v: 38, EXPR[284].v: 32, EXPR[285].v: 55, EXPR[286].v: 41, EXPR[287].v: 32 }
    |> std/grid:stored { EXPR[288].v: 43, EXPR[289].v: 32, EXPR[290].v: 49, EXPR[291].v: 41, EXPR[292].v: 41, EXPR[293].v: 40, EXPR[294].v: 40, EXPR[295].v: 120 }
    |> std/grid:stored { EXPR[296].v: 32, EXPR[297].v: 124, EXPR[298].v: 32, EXPR[299].v: 121, EXPR[300].v: 41, EXPR[301].v: 32, EXPR[302].v: 38, EXPR[303].v: 32 }
    |> std/grid:stored { EXPR[304].v: 40, EXPR[305].v: 121, EXPR[306].v: 32, EXPR[307].v: 124, EXPR[308].v: 32, EXPR[309].v: 122, EXPR[310].v: 41, EXPR[311].v: 32 }
    |> std/grid:stored { EXPR[312].v: 38, EXPR[313].v: 32, EXPR[314].v: 40, EXPR[315].v: 122, EXPR[316].v: 32, EXPR[317].v: 124, EXPR[318].v: 32, EXPR[319].v: 120 }
    |> std/grid:stored { EXPR[320].v: 41, EXPR[321].v: 41, EXPR[322].v: 32, EXPR[323].v: 43, EXPR[324].v: 32, EXPR[325].v: 40, EXPR[326].v: 40, EXPR[327].v: 120 }
    |> std/grid:stored { EXPR[328].v: 32, EXPR[329].v: 94, EXPR[330].v: 32, EXPR[331].v: 121, EXPR[332].v: 32, EXPR[333].v: 94, EXPR[334].v: 32, EXPR[335].v: 122 }
    |> std/grid:stored { EXPR[336].v: 41, EXPR[337].v: 32, EXPR[338].v: 42, EXPR[339].v: 32, EXPR[340].v: 49, EXPR[341].v: 57, EXPR[342].v: 41, EXPR[343].v: 32 }
    |> std/grid:stored { EXPR[344].v: 45, EXPR[345].v: 32, EXPR[346].v: 40, EXPR[347].v: 122, EXPR[348].v: 32, EXPR[349].v: 37, EXPR[350].v: 32, EXPR[351].v: 49 }
    |> std/grid:stored { EXPR[352].v: 55, EXPR[353].v: 41, EXPR[354].v: 40, EXPR[355].v: 120, EXPR[356].v: 32, EXPR[357].v: 43, EXPR[358].v: 32, EXPR[359].v: 40 }
    |> std/grid:stored { EXPR[360].v: 121, EXPR[361].v: 32, EXPR[362].v: 43, EXPR[363].v: 32, EXPR[364].v: 40, EXPR[365].v: 122, EXPR[366].v: 32, EXPR[367].v: 43 }
    |> std/grid:stored { EXPR[368].v: 32, EXPR[369].v: 40, EXPR[370].v: 120, EXPR[371].v: 32, EXPR[372].v: 42, EXPR[373].v: 32, EXPR[374].v: 51, EXPR[375].v: 32 }
    |> std/grid:stored { EXPR[376].v: 43, EXPR[377].v: 32, EXPR[378].v: 40, EXPR[379].v: 121, EXPR[380].v: 32, EXPR[381].v: 42, EXPR[382].v: 32, EXPR[383].v: 53 }
    |> std/grid:stored { EXPR[384].v: 32, EXPR[385].v: 45, EXPR[386].v: 32, EXPR[387].v: 122, EXPR[388].v: 41, EXPR[389].v: 41, EXPR[390].v: 41, EXPR[391].v: 41 }
    |> std/grid:stored { EXPR[392].v: 41, EXPR[393].v: 32, EXPR[394].v: 38, EXPR[395].v: 32, EXPR[396].v: 49, EXPR[397].v: 48, EXPR[398].v: 52, EXPR[399].v: 56 }
    |> std/grid:stored { EXPR[400].v: 53, EXPR[401].v: 55, EXPR[402].v: 53, EXPR[403].v: 40, EXPR[404].v: 40, EXPR[405].v: 120, EXPR[406].v: 32, EXPR[407].v: 47 }
    |> std/grid:stored { EXPR[408].v: 32, EXPR[409].v: 53, EXPR[410].v: 32, EXPR[411].v: 43, EXPR[412].v: 32, EXPR[413].v: 121, EXPR[414].v: 32, EXPR[415].v: 47 }
    |> std/grid:stored { EXPR[416].v: 32, EXPR[417].v: 55, EXPR[418].v: 32, EXPR[419].v: 43, EXPR[420].v: 32, EXPR[421].v: 122, EXPR[422].v: 32, EXPR[423].v: 47 }
    |> std/grid:stored { EXPR[424].v: 32, EXPR[425].v: 49, EXPR[426].v: 49, EXPR[427].v: 41, EXPR[428].v: 32, EXPR[429].v: 42, EXPR[430].v: 32, EXPR[431].v: 40 }
    |> std/grid:stored { EXPR[432].v: 120, EXPR[433].v: 32, EXPR[434].v: 37, EXPR[435].v: 32, EXPR[436].v: 49, EXPR[437].v: 51, EXPR[438].v: 32, EXPR[439].v: 43 }
    |> std/grid:stored { EXPR[440].v: 32, EXPR[441].v: 121, EXPR[442].v: 32, EXPR[443].v: 37, EXPR[444].v: 32, EXPR[445].v: 49, EXPR[446].v: 55, EXPR[447].v: 32 }
    |> std/grid:stored { EXPR[448].v: 43, EXPR[449].v: 32, EXPR[450].v: 49, EXPR[451].v: 41, EXPR[452].v: 41, EXPR[453].v: 32, EXPR[454].v: 94, EXPR[455].v: 32 }
    |> std/grid:stored { EXPR[456].v: 40, EXPR[457].v: 120, EXPR[458].v: 32, EXPR[459].v: 43, EXPR[460].v: 32, EXPR[461].v: 122, EXPR[462].v: 41, EXPR[463].v: 40 }
    |> std/grid:stored { EXPR[464].v: 40, EXPR[465].v: 126, EXPR[466].v: 120, EXPR[467].v: 32, EXPR[468].v: 38, EXPR[469].v: 32, EXPR[470].v: 49, EXPR[471].v: 48 }
    |> std/grid:stored { EXPR[472].v: 50, EXPR[473].v: 51, EXPR[474].v: 41, EXPR[475].v: 32, EXPR[476].v: 42, EXPR[477].v: 32, EXPR[478].v: 40, EXPR[479].v: 126 }
    |> std/grid:stored { EXPR[480].v: 121, EXPR[481].v: 32, EXPR[482].v: 38, EXPR[483].v: 32, EXPR[484].v: 49, EXPR[485].v: 48, EXPR[486].v: 50, EXPR[487].v: 51 }
    |> std/grid:stored { EXPR[488].v: 41, EXPR[489].v: 32, EXPR[490].v: 43, EXPR[491].v: 32, EXPR[492].v: 40, EXPR[493].v: 126, EXPR[494].v: 122, EXPR[495].v: 32 }
    |> std/grid:stored { EXPR[496].v: 38, EXPR[497].v: 32, EXPR[498].v: 49, EXPR[499].v: 48, EXPR[500].v: 50, EXPR[501].v: 51, EXPR[502].v: 41, EXPR[503].v: 41 }
    |> std/grid:stored { EXPR[504].v: 32, EXPR[505].v: 37, EXPR[506].v: 32, EXPR[507].v: 49, EXPR[508].v: 48, EXPR[509].v: 48, EXPR[510].v: 48, EXPR[511].v: 48 }
    |> std/grid:stored { EXPR[512].v: 48, EXPR[513].v: 51, EXPR[514].v: 40, EXPR[515].v: 40, EXPR[516].v: 40, EXPR[517].v: 120, EXPR[518].v: 32, EXPR[519].v: 94 }
    |> std/grid:stored { EXPR[520].v: 32, EXPR[521].v: 49, EXPR[522].v: 50, EXPR[523].v: 51, EXPR[524].v: 52, EXPR[525].v: 53, EXPR[526].v: 41, EXPR[527].v: 32 }
    |> std/grid:stored { EXPR[528].v: 43, EXPR[529].v: 32, EXPR[530].v: 40, EXPR[531].v: 121, EXPR[532].v: 32, EXPR[533].v: 94, EXPR[534].v: 32, EXPR[535].v: 54 }
    |> std/grid:stored { EXPR[536].v: 55, EXPR[537].v: 56, EXPR[538].v: 57, EXPR[539].v: 41, EXPR[540].v: 41, EXPR[541].v: 32, EXPR[542].v: 42, EXPR[543].v: 32 }
    |> std/grid:stored { EXPR[544].v: 55, EXPR[545].v: 41, EXPR[546].v: 32, EXPR[547].v: 47, EXPR[548].v: 32, EXPR[549].v: 40, EXPR[550].v: 40, EXPR[551].v: 122 }
    |> std/grid:stored { EXPR[552].v: 32, EXPR[553].v: 37, EXPR[554].v: 32, EXPR[555].v: 50, EXPR[556].v: 51, EXPR[557].v: 41, EXPR[558].v: 32, EXPR[559].v: 43 }
    |> std/grid:stored { EXPR[560].v: 32, EXPR[561].v: 50, EXPR[562].v: 41, EXPR[563].v: 32, EXPR[564].v: 43, EXPR[565].v: 32, EXPR[566].v: 40, EXPR[567].v: 121 }
    |> std/grid:stored { EXPR[568].v: 32, EXPR[569].v: 38, EXPR[570].v: 32, EXPR[571].v: 53, EXPR[572].v: 49, EXPR[573].v: 49, EXPR[574].v: 41, EXPR[575].v: 40 }
    |> std/grid:stored { EXPR[576].v: 120, EXPR[577].v: 32, EXPR[578].v: 42, EXPR[579].v: 32, EXPR[580].v: 40, EXPR[581].v: 121, EXPR[582].v: 32, EXPR[583].v: 38 }
    |> std/grid:stored { EXPR[584].v: 32, EXPR[585].v: 54, EXPR[586].v: 51, EXPR[587].v: 41, EXPR[588].v: 32, EXPR[589].v: 45, EXPR[590].v: 32, EXPR[591].v: 121 }
    |> std/grid:stored { EXPR[592].v: 32, EXPR[593].v: 42, EXPR[594].v: 32, EXPR[595].v: 40, EXPR[596].v: 122, EXPR[597].v: 32, EXPR[598].v: 38, EXPR[599].v: 32 }
    |> std/grid:stored { EXPR[600].v: 54, EXPR[601].v: 51, EXPR[602].v: 41, EXPR[603].v: 32, EXPR[604].v: 43, EXPR[605].v: 32, EXPR[606].v: 122, EXPR[607].v: 32 }
    |> std/grid:stored { EXPR[608].v: 42, EXPR[609].v: 32, EXPR[610].v: 40, EXPR[611].v: 120, EXPR[612].v: 32, EXPR[613].v: 38, EXPR[614].v: 32, EXPR[615].v: 54 }
    |> std/grid:stored { EXPR[616].v: 51, EXPR[617].v: 41, EXPR[618].v: 41, EXPR[619].v: 32, EXPR[620].v: 94, EXPR[621].v: 32, EXPR[622].v: 40, EXPR[623].v: 40 }
    |> std/grid:stored { EXPR[624].v: 120, EXPR[625].v: 32, EXPR[626].v: 43, EXPR[627].v: 32, EXPR[628].v: 121, EXPR[629].v: 41, EXPR[630].v: 32, EXPR[631].v: 124 }
    |> std/grid:stored { EXPR[632].v: 32, EXPR[633].v: 122, EXPR[634].v: 41, EXPR[635].v: 40, EXPR[636].v: 40, EXPR[637].v: 120, EXPR[638].v: 32, EXPR[639].v: 43 }
    |> std/grid:stored { EXPR[640].v: 32, EXPR[641].v: 121, EXPR[642].v: 32, EXPR[643].v: 43, EXPR[644].v: 32, EXPR[645].v: 122, EXPR[646].v: 41, EXPR[647].v: 32 }
    |> std/grid:stored { EXPR[648].v: 42, EXPR[649].v: 32, EXPR[650].v: 40, EXPR[651].v: 120, EXPR[652].v: 32, EXPR[653].v: 43, EXPR[654].v: 32, EXPR[655].v: 121 }
    |> std/grid:stored { EXPR[656].v: 32, EXPR[657].v: 43, EXPR[658].v: 32, EXPR[659].v: 122, EXPR[660].v: 41, EXPR[661].v: 41, EXPR[662].v: 32, EXPR[663].v: 47 }
    |> std/grid:stored { EXPR[664].v: 32, EXPR[665].v: 40, EXPR[666].v: 120, EXPR[667].v: 32, EXPR[668].v: 37, EXPR[669].v: 32, EXPR[670].v: 50, EXPR[671].v: 57 }
    |> std/grid:stored { EXPR[672].v: 32, EXPR[673].v: 43, EXPR[674].v: 32, EXPR[675].v: 121, EXPR[676].v: 32, EXPR[677].v: 37, EXPR[678].v: 32, EXPR[679].v: 51 }
    |> std/grid:stored { EXPR[680].v: 49, EXPR[681].v: 32, EXPR[682].v: 43, EXPR[683].v: 32, EXPR[684].v: 51, EXPR[685].v: 41, EXPR[686].v: 32, EXPR[687].v: 43 }
    |> std/grid:stored { EXPR[688].v: 32, EXPR[689].v: 40, EXPR[690].v: 126, EXPR[691].v: 40, EXPR[692].v: 120, EXPR[693].v: 32, EXPR[694].v: 38, EXPR[695].v: 32 }
    |> std/grid:stored { EXPR[696].v: 121, EXPR[697].v: 41, EXPR[698].v: 32, EXPR[699].v: 38, EXPR[700].v: 32, EXPR[701].v: 56, EXPR[702].v: 49, EXPR[703].v: 57 }
    |> std/grid:stored { EXPR[704].v: 49, EXPR[705].v: 41, EXPR[706].v: 40, EXPR[707].v: 40, EXPR[708].v: 40, EXPR[709].v: 120, EXPR[710].v: 32, EXPR[711].v: 38 }
    |> std/grid:stored { EXPR[712].v: 32, EXPR[713].v: 52, EXPR[714].v: 48, EXPR[715].v: 57, EXPR[716].v: 53, EXPR[717].v: 41, EXPR[718].v: 32, EXPR[719].v: 43 }
    |> std/grid:stored { EXPR[720].v: 32, EXPR[721].v: 49, EXPR[722].v: 41, EXPR[723].v: 32, EXPR[724].v: 42, EXPR[725].v: 32, EXPR[726].v: 40, EXPR[727].v: 40 }
    |> std/grid:stored { EXPR[728].v: 121, EXPR[729].v: 32, EXPR[730].v: 38, EXPR[731].v: 32, EXPR[732].v: 52, EXPR[733].v: 48, EXPR[734].v: 57, EXPR[735].v: 53 }
    |> std/grid:stored { EXPR[736].v: 41, EXPR[737].v: 32, EXPR[738].v: 43, EXPR[739].v: 32, EXPR[740].v: 51, EXPR[741].v: 41, EXPR[742].v: 32, EXPR[743].v: 43 }
    |> std/grid:stored { EXPR[744].v: 32, EXPR[745].v: 40, EXPR[746].v: 40, EXPR[747].v: 122, EXPR[748].v: 32, EXPR[749].v: 38, EXPR[750].v: 32, EXPR[751].v: 52 }
    |> std/grid:stored { EXPR[752].v: 48, EXPR[753].v: 57, EXPR[754].v: 53, EXPR[755].v: 41, EXPR[756].v: 32, EXPR[757].v: 43, EXPR[758].v: 32, EXPR[759].v: 53 }
    |> std/grid:stored { EXPR[760].v: 41, EXPR[761].v: 41, EXPR[762].v: 32, EXPR[763].v: 94, EXPR[764].v: 32, EXPR[765].v: 40, EXPR[766].v: 120, EXPR[767].v: 32 }
    |> std/grid:stored { EXPR[768].v: 42, EXPR[769].v: 32, EXPR[770].v: 49, EXPR[771].v: 55, EXPR[772].v: 41, EXPR[773].v: 40, EXPR[774].v: 40, EXPR[775].v: 120 }
    |> std/grid:stored { EXPR[776].v: 32, EXPR[777].v: 45, EXPR[778].v: 32, EXPR[779].v: 40, EXPR[780].v: 121, EXPR[781].v: 32, EXPR[782].v: 45, EXPR[783].v: 32 }
    |> std/grid:stored { EXPR[784].v: 40, EXPR[785].v: 122, EXPR[786].v: 32, EXPR[787].v: 45, EXPR[788].v: 32, EXPR[789].v: 120, EXPR[790].v: 41, EXPR[791].v: 41 }
    |> std/grid:stored { EXPR[792].v: 41, EXPR[793].v: 32, EXPR[794].v: 43, EXPR[795].v: 32, EXPR[796].v: 40, EXPR[797].v: 121, EXPR[798].v: 32, EXPR[799].v: 42 }
    |> std/grid:stored { EXPR[800].v: 32, EXPR[801].v: 57, EXPR[802].v: 32, EXPR[803].v: 45, EXPR[804].v: 32, EXPR[805].v: 122, EXPR[806].v: 32, EXPR[807].v: 42 }
    |> std/grid:stored { EXPR[808].v: 32, EXPR[809].v: 53, EXPR[810].v: 41, EXPR[811].v: 41, EXPR[812].v: 32, EXPR[813].v: 37, EXPR[814].v: 32, EXPR[815].v: 57 }
    |> std/grid:stored { EXPR[816].v: 57, EXPR[817].v: 57, EXPR[818].v: 57, EXPR[819].v: 49, EXPR[820].v: 32, EXPR[821].v: 43, EXPR[822].v: 32, EXPR[823].v: 40 }
    |> std/grid:stored { EXPR[824].v: 120, EXPR[825].v: 32, EXPR[826].v: 38, EXPR[827].v: 32, EXPR[828].v: 122, EXPR[829].v: 41, EXPR[830].v: 40, EXPR[831].v: 40 }
    |> std/grid:stored { EXPR[832].v: 120, EXPR[833].v: 32, EXPR[834].v: 124, EXPR[835].v: 32, EXPR[836].v: 56, EXPR[837].v: 53, EXPR[838].v: 41, EXPR[839].v: 32 }
    |> std/grid:stored { EXPR[840].v: 94, EXPR[841].v: 32, EXPR[842].v: 40, EXPR[843].v: 121, EXPR[844].v: 32, EXPR[845].v: 124, EXPR[846].v: 32, EXPR[847].v: 49 }
    |> std/grid:stored { EXPR[848].v: 55, EXPR[849].v: 48, EXPR[850].v: 41, EXPR[851].v: 32, EXPR[852].v: 94, EXPR[853].v: 32, EXPR[854].v: 40, EXPR[855].v: 122 }
    |> std/grid:stored { EXPR[856].v: 32, EXPR[857].v: 124, EXPR[858].v: 32, EXPR[859].v: 53, EXPR[860].v: 49, EXPR[861].v: 41, EXPR[862].v: 41, EXPR[863].v: 32 }
    |> std/grid:stored { EXPR[864].v: 43, EXPR[865].v: 32, EXPR[866].v: 40, EXPR[867].v: 40, EXPR[868].v: 120, EXPR[869].v: 32, EXPR[870].v: 43, EXPR[871].v: 32 }
    |> std/grid:stored { EXPR[872].v: 121, EXPR[873].v: 41, EXPR[874].v: 32, EXPR[875].v: 42, EXPR[876].v: 32, EXPR[877].v: 50, EXPR[878].v: 51, EXPR[879].v: 41 }
    |> std/grid:stored { EXPR[880].v: 32, EXPR[881].v: 47, EXPR[882].v: 32, EXPR[883].v: 40, EXPR[884].v: 40, EXPR[885].v: 121, EXPR[886].v: 32, EXPR[887].v: 38 }
    |> std/grid:stored { EXPR[888].v: 32, EXPR[889].v: 51, EXPR[890].v: 49, EXPR[891].v: 41, EXPR[892].v: 32, EXPR[893].v: 43, EXPR[894].v: 32, EXPR[895].v: 49 }
    |> std/grid:stored { EXPR[896].v: 41, EXPR[897].v: 40, EXPR[898].v: 40, EXPR[899].v: 40, EXPR[900].v: 40, EXPR[901].v: 120, EXPR[902].v: 32, EXPR[903].v: 43 }
    |> std/grid:stored { EXPR[904].v: 32, EXPR[905].v: 51, EXPR[906].v: 41, EXPR[907].v: 32, EXPR[908].v: 42, EXPR[909].v: 32, EXPR[910].v: 53, EXPR[911].v: 32 }
    |> std/grid:stored { EXPR[912].v: 45, EXPR[913].v: 32, EXPR[914].v: 121, EXPR[915].v: 41, EXPR[916].v: 32, EXPR[917].v: 94, EXPR[918].v: 32, EXPR[919].v: 40 }
    |> std/grid:stored { EXPR[920].v: 122, EXPR[921].v: 32, EXPR[922].v: 43, EXPR[923].v: 32, EXPR[924].v: 49, EXPR[925].v: 49, EXPR[926].v: 41, EXPR[927].v: 41 }
    |> std/grid:stored { EXPR[928].v: 32, EXPR[929].v: 43, EXPR[930].v: 32, EXPR[931].v: 40, EXPR[932].v: 40, EXPR[933].v: 121, EXPR[934].v: 32, EXPR[935].v: 43 }
    |> std/grid:stored { EXPR[936].v: 32, EXPR[937].v: 55, EXPR[938].v: 41, EXPR[939].v: 32, EXPR[940].v: 42, EXPR[941].v: 32, EXPR[942].v: 40, EXPR[943].v: 122 }
    |> std/grid:stored { EXPR[944].v: 32, EXPR[945].v: 38, EXPR[946].v: 32, EXPR[947].v: 49, EXPR[948].v: 50, EXPR[949].v: 55, EXPR[950].v: 41, EXPR[951].v: 41 }
    |> std/grid:stored { EXPR[952].v: 41, EXPR[953].v: 32, EXPR[954].v: 37, EXPR[955].v: 32, EXPR[956].v: 53, EXPR[957].v: 50, EXPR[958].v: 52, EXPR[959].v: 50 }
    |> std/grid:stored { EXPR[960].v: 56, EXPR[961].v: 55, EXPR[962].v: 41 }
    |> std/grid:stored { EXOFF[0].v: 0, EXOFF[1].v: 57, EXOFF[2].v: 110, EXOFF[3].v: 177, EXOFF[4].v: 228, EXOFF[5].v: 293, EXOFF[6].v: 354, EXOFF[7].v: 403 }
    |> std/grid:stored { EXOFF[8].v: 463, EXOFF[9].v: 514, EXOFF[10].v: 575, EXOFF[11].v: 635, EXOFF[12].v: 706, EXOFF[13].v: 773, EXOFF[14].v: 830, EXOFF[15].v: 897 }
    |> std/grid:stored { EXOFF[16].v: 963 }
    |> ret0(): _ -> 0

// entry: init EXPR/EXOFF via generated literals below, G[2]=112233445
std/grid:stored { G[0].v: 0, G[1].v: 0, G[2].v: 112233445 }
|> exprfill(): _
|> rndlp(): _
|> fin(): _

import std/io
import std/grid

// awfy_richards — Richards scheduler benchmark (50 rounds)
// pkts: PKL link[8] PKI id[8] PKK kind[8] PKM datum[8] PKD data[32]
// tasks: TLK link[6] TPR pri TIN inp TPD pend TWT waiting THL holding TV1 TV2
// ACC: 0 pkt_n 1 task_list 2 queue_count 3 hold_count 4 cur 5 cur_id
//      10 msg/p 11 c 12 cid 13 i 14 walk 15 wp 16 cnt 17 dp 18 dest 19 idx
//      20 tot_q 21 tot_h 22 r 23 base 24 fp 25 tmp 26 result
std/grid:new(PKL, size: 8) { v: 0[i64] }
std/grid:new(PKI, size: 8) { v: 0[i64] }
std/grid:new(PKK, size: 8) { v: 0[i64] }
std/grid:new(PKM, size: 8) { v: 0[i64] }
std/grid:new(PKD, size: 32) { v: 0[i64] }
std/grid:new(TLK, size: 6) { v: 0[i64] }
std/grid:new(TPR, size: 6) { v: 0[i64] }
std/grid:new(TIN, size: 6) { v: 0[i64] }
std/grid:new(TPD, size: 6) { v: 0[i64] }
std/grid:new(TWT, size: 6) { v: 0[i64] }
std/grid:new(THL, size: 6) { v: 0[i64] }
std/grid:new(TV1, size: 6) { v: 0[i64] }
std/grid:new(TV2, size: 6) { v: 0[i64] }
std/grid:new(ACC, size: 64) { v: 0[i64] }
std/grid:new(G, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ---- append_pkt(pkt, head) -> result in ACC26 ----
// PKL[pkt]=-1; head==-1 -> result=pkt; else walk to tail, link, result=head
pub tor apnd { pkt: i64, head: i64 } -> i64
apnd = std/grid:stored { PKL[@as(usize, @intCast(pkt))].v: -1, ACC[14].v: head }
    |> apnd1(pkt, head): _ -> 0

pub tor apnd1 { pkt: i64, head: i64 } -> i64
apnd1 = if(ACC[14].v == -1)
| then
    |> std/grid:stored { ACC[26].v: pkt }
    |> ret0(): _ -> 0
| else
    |> apnd2(pkt, head): _ -> 0

pub tor apnd2 { pkt: i64, head: i64 } -> i64
apnd2 = if(PKL[@as(usize, @intCast(ACC[14].v))].v == -1)
| then
    |> std/grid:stored { PKL[@as(usize, @intCast(ACC[14].v))].v: pkt, ACC[26].v: head }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACC[14].v: PKL[@as(usize, @intCast(ACC[14].v))].v }
    |> apnd2(pkt, head): q -> q

// ---- create_pkt(link, ident, kind) -> idx in ACC26 ----
pub tor cpkt { link: i64, ident: i64, kind: i64 } -> i64
cpkt = std/grid:stored { ACC[19].v: ACC[0].v }
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> std/grid:stored { PKL[@as(usize, @intCast(ACC[19].v))].v: link, PKI[@as(usize, @intCast(ACC[19].v))].v: ident, PKK[@as(usize, @intCast(ACC[19].v))].v: kind, PKM[@as(usize, @intCast(ACC[19].v))].v: 0 }
    |> std/grid:stored { PKD[@as(usize, @intCast(ACC[19].v * 4))].v: 0, PKD[@as(usize, @intCast(ACC[19].v * 4 + 1))].v: 0, PKD[@as(usize, @intCast(ACC[19].v * 4 + 2))].v: 0, PKD[@as(usize, @intCast(ACC[19].v * 4 + 3))].v: 0 }
    |> std/grid:stored { ACC[26].v: ACC[19].v }
    |> ret0(): _ -> 0

// ---- add_task inline helper: tid/pri/inp/pp/wf/hf/v1/v2 via ACC cells ----
// ACC[30]=tid ACC[31]=pri ACC[32]=inp ACC[33]=pp ACC[34]=wf ACC[35]=hf ACC[36]=v1 ACC[37]=v2
pub tor atask {} -> i64
atask = std/grid:stored { TLK[@as(usize, @intCast(ACC[30].v))].v: ACC[1].v }
    |> std/grid:stored { TPR[@as(usize, @intCast(ACC[30].v))].v: ACC[31].v, TIN[@as(usize, @intCast(ACC[30].v))].v: ACC[32].v, TPD[@as(usize, @intCast(ACC[30].v))].v: ACC[33].v, TWT[@as(usize, @intCast(ACC[30].v))].v: ACC[34].v, THL[@as(usize, @intCast(ACC[30].v))].v: ACC[35].v, TV1[@as(usize, @intCast(ACC[30].v))].v: ACC[36].v, TV2[@as(usize, @intCast(ACC[30].v))].v: ACC[37].v }
    |> std/grid:stored { ACC[1].v: ACC[30].v }
    |> ret0(): _ -> 0

// ---- queue_pkt(p in ACC10) -> next cur in ACC26 ----
pub tor qpkt {} -> i64
qpkt = std/grid:stored { ACC[18].v: PKI[@as(usize, @intCast(ACC[10].v))].v }
    |> qpkt1(): _ -> 0

pub tor qpkt1 {} -> i64
qpkt1 = if(ACC[18].v < 0)
| then
    |> std/grid:stored { ACC[26].v: -1 }
    |> ret0(): _ -> 0
| else
    |> qpkt0b(): _ -> 0

pub tor qpkt0b {} -> i64
qpkt0b = if(ACC[18].v >= 6)
| then
    |> std/grid:stored { ACC[26].v: -1 }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACC[2].v: ACC[2].v + 1 }
    |> qpkt2(): _ -> 0

pub tor qpkt2 {} -> i64
qpkt2 = std/grid:stored { PKL[@as(usize, @intCast(ACC[10].v))].v: -1 }
    |> std/grid:stored { PKI[@as(usize, @intCast(ACC[10].v))].v: ACC[5].v }
    |> qpkt3(): _ -> 0

pub tor qpkt3 {} -> i64
qpkt3 = if(TIN[@as(usize, @intCast(ACC[18].v))].v == -1)
| then
    |> std/grid:stored { TIN[@as(usize, @intCast(ACC[18].v))].v: ACC[10].v, TPD[@as(usize, @intCast(ACC[18].v))].v: 1 }
    |> qpkt4(): _ -> 0
| else
    |> std/grid:stored { ACC[14].v: TIN[@as(usize, @intCast(ACC[18].v))].v }
    |> apnd(pkt: ACC[10].v, head: ACC[14].v): _
    |> qpkt5(): _ -> 0

pub tor qpkt4 {} -> i64
qpkt4 = if(TPR[@as(usize, @intCast(ACC[18].v))].v > TPR[@as(usize, @intCast(ACC[4].v))].v)
| then
    |> std/grid:stored { ACC[26].v: ACC[18].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACC[26].v: ACC[4].v }
    |> ret0(): _ -> 0

pub tor qpkt5 {} -> i64
qpkt5 = std/grid:stored { TIN[@as(usize, @intCast(ACC[18].v))].v: ACC[26].v, ACC[26].v: ACC[4].v }
    |> ret0(): _ -> 0

// ---- scheduler: one full run; uses ACC cells, result accumulators in G ----
pub tor runonce {} -> i64
runonce = std/grid:stored { ACC[0].v: 0, ACC[1].v: -1, ACC[2].v: 0, ACC[3].v: 0, ACC[5].v: -1 }
    // task 0
    |> std/grid:stored { ACC[30].v: 0, ACC[31].v: 0, ACC[32].v: -1, ACC[33].v: 0, ACC[34].v: 0, ACC[35].v: 0, ACC[36].v: 1, ACC[37].v: 10000 }
    |> atask(): _
    // task1: two pkts ident1 kind1
    |> cpkt(link: -1, ident: 1, kind: 1): _
    |> std/grid:stored { ACC[24].v: ACC[26].v }
    |> cpkt(link: ACC[24].v, ident: 1, kind: 1): _
    |> std/grid:stored { ACC[32].v: ACC[26].v, ACC[30].v: 1, ACC[31].v: 1000, ACC[33].v: 1, ACC[34].v: 1, ACC[35].v: 0, ACC[36].v: 2, ACC[37].v: 0 }
    |> atask(): _
    // task2: three pkts ident4 kind0
    |> cpkt(link: -1, ident: 4, kind: 0): _
    |> std/grid:stored { ACC[24].v: ACC[26].v }
    |> cpkt(link: ACC[24].v, ident: 4, kind: 0): _
    |> std/grid:stored { ACC[24].v: ACC[26].v }
    |> cpkt(link: ACC[24].v, ident: 4, kind: 0): _
    |> std/grid:stored { ACC[32].v: ACC[26].v, ACC[30].v: 2, ACC[31].v: 2000, ACC[33].v: 1, ACC[34].v: 1, ACC[35].v: 0, ACC[36].v: -1, ACC[37].v: -1 }
    |> atask(): _
    // task3: three pkts ident5 kind0
    |> cpkt(link: -1, ident: 5, kind: 0): _
    |> std/grid:stored { ACC[24].v: ACC[26].v }
    |> cpkt(link: ACC[24].v, ident: 5, kind: 0): _
    |> std/grid:stored { ACC[24].v: ACC[26].v }
    |> cpkt(link: ACC[24].v, ident: 5, kind: 0): _
    |> std/grid:stored { ACC[32].v: ACC[26].v, ACC[30].v: 3, ACC[31].v: 3000, ACC[33].v: 1, ACC[34].v: 1, ACC[35].v: 0, ACC[36].v: -1, ACC[37].v: -1 }
    |> atask(): _
    // task4
    |> std/grid:stored { ACC[30].v: 4, ACC[31].v: 4000, ACC[32].v: -1, ACC[33].v: 0, ACC[34].v: 1, ACC[35].v: 0, ACC[36].v: -1, ACC[37].v: 0 }
    |> atask(): _
    // task5
    |> std/grid:stored { ACC[30].v: 5, ACC[31].v: 5000, ACC[32].v: -1, ACC[33].v: 0, ACC[34].v: 1, ACC[35].v: 0, ACC[36].v: -1, ACC[37].v: 0 }
    |> atask(): _
    // cur = task_list
    |> std/grid:stored { ACC[4].v: ACC[1].v }
    |> sched(): _ -> 0

// main scheduler loop: while ACC4 != -1
pub tor sched {} -> i64
sched = if(ACC[4].v == -1)
| then -> 0
| else
    |> std/grid:stored { ACC[11].v: ACC[4].v }
    |> sched1(): _ -> 0

pub tor sched1 {} -> i64
sched1 = if(THL[@as(usize, @intCast(ACC[11].v))].v != 0)
| then
    |> std/grid:stored { ACC[4].v: TLK[@as(usize, @intCast(ACC[11].v))].v }
    |> sched(): _ -> 0
| else
    |> sched1b(): _ -> 0

pub tor sched1b {} -> i64
sched1b = if(TPD[@as(usize, @intCast(ACC[11].v))].v == 0)
| then
    |> sched1c(): _ -> 0
| else
    |> sched2(): _ -> 0

pub tor sched1c {} -> i64
sched1c = if(TWT[@as(usize, @intCast(ACC[11].v))].v != 0)
| then
    |> std/grid:stored { ACC[4].v: TLK[@as(usize, @intCast(ACC[11].v))].v }
    |> sched(): _ -> 0
| else
    |> sched2(): _ -> 0

// not skipped: cur_id=c, maybe receive msg
pub tor sched2 {} -> i64
sched2 = std/grid:stored { ACC[5].v: ACC[11].v, ACC[10].v: -1 }
    |> sched3(): _ -> 0

pub tor sched3 {} -> i64
sched3 = if(THL[@as(usize, @intCast(ACC[11].v))].v == 0)
| then
    |> sched3a(): _ -> 0
| else
    |> sched5(): _ -> 0

pub tor sched3a {} -> i64
sched3a = if(TWT[@as(usize, @intCast(ACC[11].v))].v != 0)
| then
    |> sched3b(): _ -> 0
| else
    |> sched5(): _ -> 0

pub tor sched3b {} -> i64
sched3b = if(TPD[@as(usize, @intCast(ACC[11].v))].v != 0)
| then
    // receive: msg=t_inp[c]; t_inp[c]=pkt_link[msg]; pend update; wait=0 hold=0
    |> std/grid:stored { ACC[10].v: TIN[@as(usize, @intCast(ACC[11].v))].v }
    |> sched4(): _ -> 0
| else
    |> sched5(): _ -> 0

pub tor sched4 {} -> i64
sched4 = std/grid:stored { TIN[@as(usize, @intCast(ACC[11].v))].v: PKL[@as(usize, @intCast(ACC[10].v))].v }
    |> sched4b(): _ -> 0

pub tor sched4b {} -> i64
sched4b = if(TIN[@as(usize, @intCast(ACC[11].v))].v == -1)
| then
    |> std/grid:stored { TPD[@as(usize, @intCast(ACC[11].v))].v: 0, TWT[@as(usize, @intCast(ACC[11].v))].v: 0, THL[@as(usize, @intCast(ACC[11].v))].v: 0 }
    |> sched5(): _ -> 0
| else
    |> std/grid:stored { TPD[@as(usize, @intCast(ACC[11].v))].v: 1, TWT[@as(usize, @intCast(ACC[11].v))].v: 0, THL[@as(usize, @intCast(ACC[11].v))].v: 0 }
    |> sched5(): _ -> 0

// dispatch on cid = ACC5
pub tor sched5 {} -> i64
sched5 = if(ACC[5].v == 0)
| then
    |> task0(): _ -> 0
| else
    |> sched5b(): _ -> 0

pub tor sched5b {} -> i64
sched5b = if(ACC[5].v == 1)
| then
    |> task1(): _ -> 0
| else
    |> sched5c(): _ -> 0

pub tor sched5c {} -> i64
sched5c = if(ACC[5].v == 2)
| then
    |> task23(): _ -> 0
| else
    |> sched5d(): _ -> 0

pub tor sched5d {} -> i64
sched5d = if(ACC[5].v == 3)
| then
    |> task23(): _ -> 0
| else
    |> task45(): _ -> 0

// cid==0: v2--; 0->hold+advance; even v1->halve, release 4, maybe cur=4; odd->xor, release5, maybe cur=5
pub tor task0 {} -> i64
task0 = std/grid:stored { TV2[@as(usize, @intCast(ACC[11].v))].v: TV2[@as(usize, @intCast(ACC[11].v))].v - 1 }
    |> task0a(): _ -> 0

pub tor task0a {} -> i64
task0a = if(TV2[@as(usize, @intCast(ACC[11].v))].v == 0)
| then
    |> std/grid:stored { ACC[3].v: ACC[3].v + 1, THL[@as(usize, @intCast(ACC[11].v))].v: 1, ACC[4].v: TLK[@as(usize, @intCast(ACC[11].v))].v }
    |> sched(): _ -> 0
| else
    |> task0d(): _ -> 0

pub tor task0d {} -> i64
task0d = if(@rem(TV1[@as(usize, @intCast(ACC[11].v))].v, 2) == 0)
| then
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: @divTrunc(TV1[@as(usize, @intCast(ACC[11].v))].v, 2), THL[4].v: 0 }
    |> task0b(): _ -> 0
| else
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: @divTrunc(TV1[@as(usize, @intCast(ACC[11].v))].v, 2) ^ 53256, THL[5].v: 0 }
    |> task0c(): _ -> 0

pub tor task0b {} -> i64
task0b = if(TPR[4].v > TPR[@as(usize, @intCast(ACC[11].v))].v)
| then
    |> std/grid:stored { ACC[4].v: 4 }
    |> sched(): _ -> 0
| else
    |> sched(): _ -> 0

pub tor task0c {} -> i64
task0c = if(TPR[5].v > TPR[@as(usize, @intCast(ACC[11].v))].v)
| then
    |> std/grid:stored { ACC[4].v: 5 }
    |> sched(): _ -> 0
| else
    |> sched(): _ -> 0

// cid==1: msg==-1 -> waiting=1; else toggle v1 2<->3, pkt_id=v1, datum=0, fill 4 data bytes, queue
pub tor task1 {} -> i64
task1 = if(ACC[10].v == -1)
| then
    |> std/grid:stored { TWT[@as(usize, @intCast(ACC[11].v))].v: 1 }
    |> sched(): _ -> 0
| else
    |> task1a(): _ -> 0

pub tor task1a {} -> i64
task1a = if(TV1[@as(usize, @intCast(ACC[11].v))].v == 2)
| then
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: 3 }
    |> task1b(): _ -> 0
| else
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: 2 }
    |> task1b(): _ -> 0

pub tor task1b {} -> i64
task1b = std/grid:stored { PKI[@as(usize, @intCast(ACC[10].v))].v: TV1[@as(usize, @intCast(ACC[11].v))].v, PKM[@as(usize, @intCast(ACC[10].v))].v: 0, ACC[23].v: ACC[10].v * 4, ACC[13].v: 0 }
    |> task1c(): _ -> 0

// 4 iterations: v2++; wrap>26->1; pkt_data[base+i]=64+v2
pub tor task1c {} -> i64
task1c = if(ACC[13].v >= 4)
| then
    |> std/grid:stored { ACC[10].v: ACC[10].v }
    |> qpkt(): _
    |> std/grid:stored { ACC[4].v: ACC[26].v }
    |> sched(): _ -> 0
| else
    |> task1d(): _ -> 0

pub tor task1d {} -> i64
task1d = std/grid:stored { TV2[@as(usize, @intCast(ACC[11].v))].v: TV2[@as(usize, @intCast(ACC[11].v))].v + 1 }
    |> task1e(): _ -> 0

pub tor task1e {} -> i64
task1e = if(TV2[@as(usize, @intCast(ACC[11].v))].v > 26)
| then
    |> std/grid:stored { TV2[@as(usize, @intCast(ACC[11].v))].v: 1 }
    |> task1f(): _ -> 0
| else
    |> task1f(): _ -> 0

pub tor task1f {} -> i64
task1f = std/grid:stored { PKD[@as(usize, @intCast(ACC[23].v + ACC[13].v))].v: 64 + TV2[@as(usize, @intCast(ACC[11].v))].v, ACC[13].v: ACC[13].v + 1 }
    |> task1c(): _ -> 0

// cid 2/3
pub tor task23 {} -> i64
task23 = if(ACC[10].v != -1)
| then
    |> task23a(): _ -> 0
| else
    |> task23b(): _ -> 0

pub tor task23a {} -> i64
task23a = if(PKK[@as(usize, @intCast(ACC[10].v))].v == 1)
| then
    |> std/grid:stored { ACC[14].v: TV1[@as(usize, @intCast(ACC[11].v))].v }
    |> apnd(pkt: ACC[10].v, head: ACC[14].v): _
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: ACC[26].v }
    |> task23b(): _ -> 0
| else
    |> std/grid:stored { ACC[14].v: TV2[@as(usize, @intCast(ACC[11].v))].v }
    |> apnd(pkt: ACC[10].v, head: ACC[14].v): _
    |> std/grid:stored { TV2[@as(usize, @intCast(ACC[11].v))].v: ACC[26].v }
    |> task23b(): _ -> 0

pub tor task23b {} -> i64
task23b = std/grid:stored { ACC[15].v: TV1[@as(usize, @intCast(ACC[11].v))].v }
    |> task23c(): _ -> 0

pub tor task23c {} -> i64
task23c = if(ACC[15].v == -1)
| then
    |> std/grid:stored { TWT[@as(usize, @intCast(ACC[11].v))].v: 1 }
    |> sched(): _ -> 0
| else
    |> task23d(): _ -> 0

pub tor task23d {} -> i64
task23d = std/grid:stored { ACC[16].v: PKM[@as(usize, @intCast(ACC[15].v))].v }
    |> task23e(): _ -> 0

pub tor task23e {} -> i64
task23e = if(ACC[16].v >= 4)
| then
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: PKL[@as(usize, @intCast(ACC[15].v))].v }
    |> std/grid:stored { ACC[10].v: ACC[15].v }
    |> qpkt(): _
    |> std/grid:stored { ACC[4].v: ACC[26].v }
    |> sched(): _ -> 0
| else
    |> task23f(): _ -> 0

pub tor task23f {} -> i64
task23f = std/grid:stored { ACC[17].v: TV2[@as(usize, @intCast(ACC[11].v))].v }
    |> task23g(): _ -> 0

pub tor task23g {} -> i64
task23g = if(ACC[17].v == -1)
| then
    |> std/grid:stored { TWT[@as(usize, @intCast(ACC[11].v))].v: 1 }
    |> sched(): _ -> 0
| else
    |> task23h(): _ -> 0

pub tor task23h {} -> i64
task23h = std/grid:stored { TV2[@as(usize, @intCast(ACC[11].v))].v: PKL[@as(usize, @intCast(ACC[17].v))].v }
    |> std/grid:stored { PKM[@as(usize, @intCast(ACC[17].v))].v: PKD[@as(usize, @intCast(ACC[15].v * 4 + ACC[16].v))].v }
    |> std/grid:stored { PKM[@as(usize, @intCast(ACC[15].v))].v: ACC[16].v + 1 }
    |> std/grid:stored { ACC[10].v: ACC[17].v }
    |> qpkt(): _
    |> std/grid:stored { ACC[4].v: ACC[26].v }
    |> sched(): _ -> 0

// cid 4/5
pub tor task45 {} -> i64
task45 = if(ACC[10].v == -1)
| then
    |> task45a(): _ -> 0
| else
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: ACC[10].v, ACC[3].v: ACC[3].v + 1, THL[@as(usize, @intCast(ACC[11].v))].v: 1, ACC[4].v: TLK[@as(usize, @intCast(ACC[11].v))].v }
    |> sched(): _ -> 0

pub tor task45a {} -> i64
task45a = if(TV1[@as(usize, @intCast(ACC[11].v))].v == -1)
| then
    |> std/grid:stored { TWT[@as(usize, @intCast(ACC[11].v))].v: 1 }
    |> sched(): _ -> 0
| else
    |> std/grid:stored { ACC[24].v: TV1[@as(usize, @intCast(ACC[11].v))].v }
    |> std/grid:stored { TV1[@as(usize, @intCast(ACC[11].v))].v: -1 }
    |> std/grid:stored { ACC[10].v: ACC[24].v }
    |> qpkt(): _
    |> std/grid:stored { ACC[4].v: ACC[26].v }
    |> sched(): _ -> 0

// ---- main: 50 rounds ----
pub tor rounds {} -> i64
rounds = if(ACC[22].v >= 50)
| then -> 0
| else
    |> runonce(): _
    |> std/grid:stored { ACC[20].v: ACC[20].v + ACC[2].v, ACC[21].v: ACC[21].v + ACC[3].v, ACC[22].v: ACC[22].v + 1 }
    |> rounds(): _ -> 0

pub tor fin {} -> i64
fin = std/io:print.ln("{{ ACC[20].v:d }}")
    |> std/io:print.ln("{{ ACC[21].v:d }}")
    |> ret0(): _ -> 0

// entry
std/grid:stored { ACC[20].v: 0, ACC[21].v: 0, ACC[22].v: 0 }
|> rounds(): _
|> fin(): _

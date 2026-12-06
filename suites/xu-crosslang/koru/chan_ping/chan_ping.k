import std/io
import std/grid

// chan_ping — serial simulation of buffered-chan ping: worker produces
// 0..499999 into cap-64 channel, consumer sums. Koru has no threads/chans;
// this preserves the bounded-FIFO dataflow honestly (benchable=false —
// concurrency is the measured quantity in Xu and is not expressed here).
// RBUF[64] ring; ACC: 0 head 1 tail 2 count 3 i 4 s 5 tmp
std/grid:new(RBUF, size: 64) { v: 0[i64] }
std/grid:new(ACC, size: 16) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// produce one value v=ACC3 into ring; if full, consumer drains one first
pub tor produce {} -> i64
produce = if(ACC[2].v >= 64)
| then
    // drain one: s += RBUF[head]; head=(head+1)%64; count--
    |> std/grid:stored { ACC[4].v: ACC[4].v + RBUF[@as(usize, @intCast(ACC[0].v))].v }
    |> std/grid:stored { ACC[0].v: @rem(ACC[0].v + 1, 64), ACC[2].v: ACC[2].v - 1 }
    |> produce1(): _ -> 0
| else
    |> produce1(): _ -> 0

pub tor produce1 {} -> i64
produce1 = std/grid:stored { RBUF[@as(usize, @intCast(ACC[1].v))].v: ACC[3].v, ACC[1].v: @rem(ACC[1].v + 1, 64), ACC[2].v: ACC[2].v + 1, ACC[3].v: ACC[3].v + 1 }
    |> ifmore(): _ -> 0

pub tor ifmore {} -> i64
ifmore = if(ACC[3].v >= 500000)
| then -> 0
| else
    |> produce(): _ -> 0

// drain remaining
pub tor drain {} -> i64
drain = if(ACC[2].v == 0)
| then -> 0
| else
    |> std/grid:stored { ACC[4].v: ACC[4].v + RBUF[@as(usize, @intCast(ACC[0].v))].v }
    |> std/grid:stored { ACC[0].v: @rem(ACC[0].v + 1, 64), ACC[2].v: ACC[2].v - 1 }
    |> drain(): _ -> 0

pub tor fin {} -> i64
fin = std/io:print.ln("{{ ACC[4].v:d }}")
    |> ret0(): _ -> 0

std/grid:stored { ACC[3].v: 0, ACC[4].v: 0 }
|> produce(): _
|> drain(): _
|> fin(): _

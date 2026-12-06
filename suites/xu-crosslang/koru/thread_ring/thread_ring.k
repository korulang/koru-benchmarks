import std/io
import std/grid

// thread_ring — serial sim: 503-node ring, packet v=100000 hops node to
// node decrementing; node receiving v==0 reports its id. Concurrency not
// expressed (benchable=false). ACC: 0 cur node id 1..503, 1 v, 2 winner
std/grid:new(ACC, size: 8) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0

// hop loop: cur receives v; v==0 -> winner=cur done; else v--, cur=next
pub tor hop {} -> i64
hop = if(ACC[1].v == 0)
| then
    |> std/grid:stored { ACC[2].v: ACC[0].v }
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ACC[1].v: ACC[1].v - 1 }
    |> hop2(): _ -> 0

pub tor hop2 {} -> i64
hop2 = if(ACC[0].v >= 503)
| then
    |> std/grid:stored { ACC[0].v: 1 }
    |> hop(): _ -> 0
| else
    |> std/grid:stored { ACC[0].v: ACC[0].v + 1 }
    |> hop(): _ -> 0

pub tor fin {} -> i64
fin = std/io:print.ln("{{ ACC[2].v:d }}")
    |> ret0(): _ -> 0

// node1 receives initial 100000; nodes are 1..503
std/grid:stored { ACC[0].v: 1, ACC[1].v: 100000 }
|> hop(): _
|> fin(): _

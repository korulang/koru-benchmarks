// hbench 10_dijkstra, benchmarks/10_dijkstra/bench.c (see ../../LICENSE).
import std/io
import std/grid

std/grid:new(edges, size: 1200000) { dest: 0[u32], weight: 0[u32] }
std/grid:new(nodes, size: 200000) { dist: 0[u64] }
// After popping the source, each queued item comes from a distinct
// successful edge relaxation. At most six per settled node can be queued.
// Every settled shortest path is simple, so even one further relaxation
// costs at most 200000 * 997. Move both fields in a single word and
// compare only the upper half to preserve the original tie ordering.
std/grid:new(heap, size: 1200000) { entry: 0[u64] }
std/grid:slice(queue) { heap.entry }
std/grid:new(st, size: 1) { seed: 1311768467463790320[u64], len: 0[usize], sum: 0[u64], longest: 0[u64] }

pub tor word { v: u64 } -> u64
word -> v

pub tor mix { x: u64 } -> u64
mix = word(v: x +% 11400714819323198485): z
    |> word(v: (z ^ (z >> 30)) *% 13787848793156543929): a
    |> word(v: (a ^ (a >> 27)) *% 10723151780598845931): b -> b ^ (b >> 31)

pub tor position { v: usize } -> usize
position -> v

pub tor draw { modulus: u64 } -> u32
draw = mix(x: st[0].seed): value
    |> std/grid:stored { st[0].seed: st[0].seed +% 11400714819323198485 } -> @as(u32, @intCast(@rem(value, modulus)))

// A ring edge followed by five random edges, eleven draws per node.
for(0..200000)
! each u |> draw(modulus: 997): w
    |> std/grid:stored { edges[u * 6].dest: @as(u32, @intCast(@rem(u + 1, 200000))), edges[u * 6].weight: w + 1 }
    |> for(1..6)
        ! each k |> draw(modulus: 200000): v
            |> draw(modulus: 997): weight
            |> std/grid:stored { edges[u * 6 + k].dest: v, edges[u * 6 + k].weight: weight + 1 }

pub tor rise { i: usize, d: u64 } -> usize
rise = if(i > 0 and (queue[(i - 1) >> 1] >> 32) > d)
| then |> position(v: (i - 1) >> 1): p
    |> std/grid:stored { queue[i]: queue[p] }
    |> rise(i: p, d): r -> r
| else -> i

pub tor push { node: u32, d: u64 } -> usize
push = rise(i: st[0].len, d): pos
    |> std/grid:stored { queue[pos]: (d << 32) | node }
    |> std/grid:stored { st[0].len: st[0].len + 1 } -> pos

// Load each child once. A missing right child aliases the left value,
// so the strict comparison still selects the left index on a tie.
pub tor sink { i: usize, n: usize, d: u64 } -> usize
sink = if(i < (n >> 1))
| then |> position(v: i * 2 + 1): l
    |> word(v: queue[l]): a
    |> word(v: if (l + 1 < n) queue[l + 1] else a): b
    |> word(v: if ((b >> 32) < (a >> 32)) b else a): best
    |> if(d <= (best >> 32))
        | then -> i
        | else |> std/grid:stored { queue[i]: best }
            |> position(v: if ((b >> 32) < (a >> 32)) l + 1 else l): c
            |> sink(i: c, n, d): r -> r
| else -> i

pub tor pop { n: usize } -> usize
pop = std/grid:stored { st[0].len: n }
    |> if(n > 0)
        | then |> sink(i: 0, n, d: (queue[n] >> 32)): pos
            |> std/grid:stored { queue[pos]: queue[n] } -> pos
        | else -> n

pub tor relax { v: u32, d: u64 } -> usize
relax = if(d < nodes[v].dist)
| then |> std/grid:stored { nodes[v].dist: d }
    |> push(node: v, d): r -> r
| else -> 0

pub tor visit { i: usize, end: usize, d: u64 } -> usize
visit = if(i < end)
| then |> relax(v: edges[i].dest, d: d + edges[i].weight): _
    |> visit(i: i + 1, end, d): r -> r
| else -> i

pub tor expand { node: u32, d: u64 } -> usize
expand = pop(n: st[0].len - 1): _
    |> if(d > nodes[node].dist)
        | then -> 0
        | else |> position(v: @as(usize, node) * 6): base
            |> visit(i: base, end: base + 6, d): r -> r

pub tor drain { len: usize } -> usize
drain = if(len > 0)
| then |> expand(node: @as(u32, @truncate(queue[0])), d: (queue[0] >> 32)): _
    |> drain(len: st[0].len): r -> r
| else -> len

pub tor reset { i: usize } -> usize
reset = if(i < 200000)
| then |> std/grid:stored { nodes[i].dist: 4611686018427387903 }
    |> reset(i: i + 1): r -> r
| else -> i

for(0..3)
! each src |> reset(i: 0): _
    |> std/grid:stored { nodes[src].dist: 0 }
    |> push(node: @as(u32, @intCast(src)), d: 0): _
    |> drain(len: st[0].len): _
    |> for(0..200000)
        ! each i |> word(v: nodes[i].dist): distance
            |> std/grid:stored { st[0].sum: st[0].sum + distance, st[0].longest: @max(st[0].longest, distance) }

word(v: st[0].sum): sum
    |> word(v: st[0].longest): longest
    |> std/io:print.ln("RESULT={{ sum:d }} {{ longest:d }}")

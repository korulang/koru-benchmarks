// hbench 07_hashmap, benchmarks/07_hashmap/bench.c (see ../../LICENSE).
import std/io
import std/grid

// Alternate two grid regions on resize. Each holds up to 2^22 slots
// (the first power of two above 2 million / 0.7). Only cap slots are live.
// States are empty (0), occupied (1), and deleted (2).
std/grid:new(slots, size: 8388608) { key: 0[u64], val: 0[u64], state: 0[u8] }
std/grid:new(m, size: 1) { base: 0[i64], cap: 16[i64], count: 0[i64], used: 0[i64], found: 0[i64], sum: 0[u64] }

pub tor word { v: u64 } -> u64
word -> v

pub tor mix { x: u64 } -> u64
mix = word(v: x +% 11400714819323198485): z
    |> word(v: (z ^ (z >> 30)) *% 13787848793156543929): a
    |> word(v: (a ^ (a >> 27)) *% 10723151780598845931): b -> b ^ (b >> 31)

pub tor indexval { v: i64 } -> i64
indexval -> v

pub tor home { key: u64 } -> i64
home = mix(x: key): hash -> m[0].base + @as(i64, @intCast(hash & @as(u64, @intCast(m[0].cap - 1))))

pub tor advance { i: i64 } -> i64
advance -> m[0].base + ((i + 1) & (m[0].cap - 1))

// Continue through tombstones even when inserting, since a matching
// key later in the cluster must be updated in place.
pub tor probe { key: u64, val: u64, i: i64, tomb: i64 } -> i64
probe = if(slots[i].state == 0)
| then |> indexval(v: if (tomb >= 0) tomb else i): target
    |> indexval(v: if (tomb < 0) 1 else 0): fresh
    |> std/grid:stored { m[0].count: m[0].count + 1, m[0].used: m[0].used + fresh }
    |> std/grid:stored { slots[target].key: key, slots[target].val: val, slots[target].state: 1 } -> target
| else |> if(slots[i].state == 1 and slots[i].key == key)
    | then |> std/grid:stored { slots[i].val: val } -> i
    | else |> indexval(v: if (slots[i].state == 2 and tomb < 0) i else tomb): first
        |> advance(i): next
        |> probe(key, val, i: next, tomb: first): r -> r

pub tor insert { key: u64, val: u64 } -> i64
insert = home(key): start
    |> probe(key, val, i: start, tomb: -1): r -> r

// Reads and deletes can skip tombstones without remembering the first
// reusable slot. Only insertion needs to return that slot on a miss.
pub tor seek { key: u64, i: i64 } -> i64
seek = if(slots[i].state == 0 or (slots[i].state == 1 and slots[i].key == key))
| then -> i
| else |> advance(i): next
    |> seek(key, i: next): r -> r

pub tor lookup { key: u64 } -> i64
lookup = home(key): start
    |> seek(key, i: start): r -> r

pub tor clear { i: i64, end: i64 } -> i64
clear = if(i < end)
| then |> std/grid:stored { slots[i].state: 0 }
    |> clear(i: i + 1, end): r -> r
| else -> i

pub tor move { i: i64 } -> i64
move = if(slots[i].state == 1)
| then |> insert(key: slots[i].key, val: slots[i].val): r -> r
| else -> i

pub tor rehash { i: i64, end: i64 } -> i64
rehash = if(i < end)
| then |> move(i): _
    |> rehash(i: i + 1, end): r -> r
| else -> i

pub tor reserve { base: i64, cap: i64 } -> i64
reserve = if((m[0].used + 1) * 10 >= cap * 7)
| then |> indexval(v: if (m[0].count * 2 < cap) cap else cap * 2): size
    |> std/grid:stored { m[0].base: 4194304 - base, m[0].cap: size, m[0].count: 0, m[0].used: 0 }
    |> clear(i: m[0].base, end: m[0].base + size): _
    |> rehash(i: base, end: base + cap): r -> r
| else -> cap

pub tor put { i: u64 } -> i64
put = mix(x: i + 1): key
    |> reserve(base: m[0].base, cap: m[0].cap): _
    |> insert(key, val: i * 3 + 7): r -> r

for(0..1500000)
! each i |> put(i: @as(u64, @intCast(i))): _

for(0..500000)
! each i |> mix(x: @as(u64, @intCast(i)) + 1): key
    |> lookup(key): pos
    |> if(slots[pos].state == 1)
        | then |> std/grid:stored { slots[pos].state: 2 }
            |> std/grid:stored { m[0].count: m[0].count - 1 }

for(1500000..2000000)
! each i |> put(i: @as(u64, @intCast(i))): _

for(0..2000000)
! each i |> mix(x: @as(u64, @intCast(i)) + 1): key
    |> lookup(key): pos
    |> if(slots[pos].state == 1)
        | then |> std/grid:stored { m[0].found: m[0].found + 1, m[0].sum: m[0].sum + slots[pos].val }

indexval(v: m[0].count): count
    |> indexval(v: m[0].found): found
    |> word(v: m[0].sum): sum
    |> std/io:print.ln("RESULT={{ count:d }}:{{ found:d }}:{{ sum:d }}")

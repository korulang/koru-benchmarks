// Reuse a flat grid for 1,200 builds. The tree stores two i32 child indices
// per node, unlike the two native pointers in the C arena.
import std/io
import std/grid

std/grid:new(arena, size: 16383) { left: -1[i32], right: -1[i32] }

pub tor build { depth: i64, h: i64 } -> i64

build = if(depth > 0)
| then |> std/grid:stored { arena[@as(usize, @intCast(h))].left: @as(i32, @intCast(h + 1)),
          arena[@as(usize, @intCast(h))].right: @as(i32, @intCast(h + (@as(i64, 1) << @as(u6, @intCast(depth))))) }: _
    |> build(depth: depth - 1, h: h + 1): _
    |> build(depth: depth - 1, h: h + (@as(i64, 1) << @as(u6, @intCast(depth)))): _ -> h
| else |> std/grid:stored { arena[@as(usize, @intCast(h))].left: -1,
          arena[@as(usize, @intCast(h))].right: -1 }: _ -> h

pub tor check { h: i64 } -> i64

check = if(arena[@as(usize, @intCast(h))].left >= 0)
| then |> check(h: @as(i64, arena[@as(usize, @intCast(h))].left)): l
    |> check(h: @as(i64, arena[@as(usize, @intCast(h))].right)): r -> 1 + l + r
| else -> 1

capture { acc: 0[i64] }
! as g |> for(0..1200)
    ! each _ |> build(depth: 13, h: 0): _ |> check(h: 0): c |> captured { acc: g.acc + c }
| captured res |> std/io:print.ln("{{ res.acc:d }}")

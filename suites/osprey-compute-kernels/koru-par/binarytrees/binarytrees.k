// The recursive driver builds and disposes a fresh tree on every iteration.
// Each child moves into its parent. Disposing the root frees all 16,383 nodes.
import std/io
import std/tree

std/tree:node(Node) { left: ?Node, right: ?Node }

pub tor make { d: i64 } -> *Node<owned!>
make = if(d > 0)
    | then |> make(d: d - 1): l |> make(d: d - 1): r |> std/tree:mint(Node) { left: l, right: r }: n -> n
    | else |> std/tree:mint(Node) { left: null, right: null }: n -> n

pub tor check { t: ?*Node<*> } -> i64
check = if(t != null)
    | then |> check(t: t.?.left): l |> check(t: t.?.right): r -> 1 + l + r
    | else -> 0

pub tor chunk { i: i64, end: i64, acc: i64 } -> i64
chunk = if(i >= end)
    | then -> acc
    | else
        |> make(d: 13): t
        |> check(t): c
        |> std/tree:dispose(t): _
        |> chunk(i: i + 1, end, acc: acc + c): r -> r

// Each worker owns its trees and accumulates only the local checksum.
capture { acc: 0[i64] }
! as a |> [parallel]for(0..1200)
    ! each i |> chunk(i: @as(i64, @intCast(i)), end: @as(i64, @intCast(i)) + 1, acc: 0): c
        |> captured { acc: a.acc + c }
| captured r |> std/io:print.ln("{{ r.acc:d }}")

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

pub tor drive { i: i64, acc: i64 } -> i64

drive = if(i >= 1200)
    | then -> acc
    | else
        |> make(d: 13): t
        |> check(t): c
        |> std/tree:dispose(t): _
        |> drive(i: i + 1, acc: acc + c): r -> r

drive(i: 0, acc: 0): r |> std/io:print.ln("{{ r:d }}")

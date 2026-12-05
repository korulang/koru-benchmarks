import std/io

pub tor fib { n: i64 } -> i64
fib = if(n < 2)
| then -> n
| else
    |> fib(n: n - 1): a
    |> fib(n: n - 2): b
    |> addv(a, b): r -> r

pub tor addv { a: i64, b: i64 } -> i64
addv -> a + b

fib(n: 34): r
|> std/io:print.ln("{{ r:d }}")

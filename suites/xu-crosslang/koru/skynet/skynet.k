import std/io

pub tor sky { num: i64, size: i64, div: i64 } -> i64
sky = if(size == 1)
| then -> num
| else
    |> idvi(v: @divTrunc(size, div)): sub
    |> sumch(num, size, div, sub, i: 0): r -> r

pub tor sumch { num: i64, size: i64, div: i64, sub: i64, i: i64 } -> i64
sumch = if(i >= div)
| then -> 0
| else
    |> sky(num: num + i * sub, size: sub, div): c
    |> sumch(num, size, div, sub, i: i + 1): r
    |> idvi(v: c + r): rr -> rr

pub tor idvi { v: i64 } -> i64
idvi -> v

sky(num: 0, size: 1000, div: 10): a
|> sky(num: 0, size: 1000, div: 10): b
|> idvi(v: a + b): t
|> std/io:print.ln("{{ t:d }}")

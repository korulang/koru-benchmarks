// Temporal Mini, no-crash order. The fixture supplies the approval.
// Only charge is retried. The caller owns the reservation throughout.
import std/io
import std/supervisor

tor reserve { id: i64 } -> i64<held!>
reserve -> id

tor charge { r: i64<held>, attempt: i64, fail_first: i64 }
| charged i64
| transient i64

charge = std/io:print.ln("charge {{ r:d }} attempt {{ attempt:d }}")
|> if(attempt <= fail_first)
| then => transient attempt
| else => charged attempt

tor payment { r: i64<held>, fail_first: i64 }
| charged i64
| transient i64

payment = charge(r, attempt: 1, fail_first)
| charged n => charged n
| transient n |> std/supervisor:supervised
    | retry t when t < 4 |> charge(r, attempt: n + 1, fail_first)
    | exhausted => transient n

tor settle { r: i64<!held>, attempt: i64, approval: string }
settle = std/io:print.ln("stl-chg-rsv-{{ r:d }}-a{{ attempt:d }}-{{ approval:s }}")

tor release { r: i64<!held>, attempts: i64 }
release = std/io:print.ln("release {{ r:d }} after {{ attempts:d }}")

tor order { id: i64, fail_first: i64, approval: string }
order = reserve(id): hold |> std/io:print.ln("reserve {{ hold:d }}") |> payment(r: hold, fail_first)
| charged n |> settle(r: hold, attempt: n, approval)
| transient n |> release(r: hold, attempts: n)

order(id: 42, fail_first: 2, approval: "yes")
order(id: 43, fail_first: 5, approval: "yes")

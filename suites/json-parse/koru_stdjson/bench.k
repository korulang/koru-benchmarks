// schema-extract lane — std/json:parse contender. Two modes, argv-driven:
//   bench_stdjson partial <doc>   — doc.json: bind {meta{name,version}} only;
//                                    `items` rides the validating skipper
//                                    (undeclared keys: full validation, no bind)
//   bench_stdjson full <doc>      — uniform.json: every field typed and bound
// Same work posture as serde derive into structs: validate the whole document,
// bind declared fields, tolerate undeclared. sink = integer-only checksum of
// bound fields (python-computable — the suite's free-correctness oracle).
// malformed => "INVALID" line, matching the specialized contenders' gate.

import std/benchmarking
import std/fs
import std/args
import std/io
import std/json

capture { sink: 0[i64] }
! as acc |> std/args:rest(): argv |> if(argv.len >= 2)
    | then |> std/fs:read-lines(path: argv[1])
        ! line l |> std/benchmarking:run(seconds: 3)
            ! pass |> if(argv[0] == "full")
                | then |> std/json:parse(input: l)
                    | malformed { message, offset } |> std/io:print.ln("INVALID {{ offset:d }}: {{ message:s }}")
                    | ok { items: []{id: i64, name: string, email: string, score: f64, active: bool, tags: []string, meta: {k: i64, note: string}}, meta: {title: string, version: i64} } |> for(items)
                        ! each it |> captured { sink: acc.sink + it.id + @as(i64, @intCast(it.name.len)) + @as(i64, @intCast(it.email.len)) + @as(i64, @intCast(it.tags.len)) + it.meta.k + @as(i64, @intCast(it.meta.note.len)) }
                        | done |> captured { sink: acc.sink + @as(i64, @intCast(title.len)) + version }
                | else |> std/json:parse(input: l)
                    | malformed { message, offset } |> std/io:print.ln("INVALID {{ offset:d }}: {{ message:s }}")
                    | ok { meta: {name: string, version: i64} } |> captured { sink: acc.sink + @as(i64, @intCast(name.len)) + version }
            | done r |> std/io:print.ln("passes={{ r.passes:d }} seconds={{ r.seconds:f }} sink={{ acc.sink:d }}")
        | done count |> std/io:print.ln("lines={{ count:d }}")
        | failed e |> std/io:print.ln("READ-FAILED {{ e:s }}")
    | else |> std/io:print.ln("usage: bench_stdjson <partial|full> <doc.json>")

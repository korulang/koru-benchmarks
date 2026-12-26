// Temporal Mini seq3. The reference stores eight frames for each workflow.
// Run through bench.py. stdout is the WAL, stderr carries the summary.
import std/args
import std/compress
import std/fmt
import std/fs
import std/grid
import std/io
import std/panic
import std/proto
import std/store
import std/string

// One batch holds up to 1,000 workflows. At most 8 * (48 + 6 + 10)
// bytes per workflow for ids up to 10,000. The file header is separate.
std/grid:new(batch_bytes, size: 524288) { octet: 0[u8] }
std/grid:slice(wal) { batch_bytes.octet }

std/proto:u64(Count)
std/proto:u64(Digest)
std/store:new(stats) { used: Count, seq: Count, events: Count, bytes: Count, commits: Count }
std/store:new(hash) { rolling: Digest, output: Digest }

// BFWAL001 on little-endian hosts. Flags and virtual time are zero.
// The CRC covers the 44-byte header, key and payload.
tor frame { id: u64<*>, kind: u8, aux: u64, key: string<*>, payload: string<*@scoped> }
frame = std/fmt:ln("BWL1\x00{{ kind:c }}{{ @as([2]u8, @bitCast(@as(u16, @intCast(key.len)))):s }}{{ @as([8]u8, @bitCast(id)):s }}{{ @as([8]u8, @bitCast(stats.seq + 1)):s }}\x00\x00\x00\x00\x00\x00\x00\x00{{ @as([8]u8, @bitCast(aux)):s }}{{ @as([4]u8, @bitCast(@as(u32, @intCast(payload.len)))):s }}{{ key:s }}{{ payload:s }}"): body
    |> append-frame(start: stats.used, data: body.text)

// Copy the scoped bytes into the batch before passing a slice to CRC32.
tor append-frame { start: usize, data: string<*@scoped> }
append-frame = for(0..data.len)
! each i |> std/grid:stored { wal[start + i]: data[i] }
| done |> std/compress:crc32(data: wal[start..start + data.len]): crc
    |> std/fmt:ln("{{ @as([4]u8, @bitCast(@as(u32, @intCast(crc)))):s }}"): trailer
    |> for(0..4)
        ! each j |> std/grid:stored { wal[start + data.len + j]: trailer.text[j] }
        | done |> std/store:stored { stats.used: start + data.len + 4, stats.events: stats.events + 1, stats.seq: stats.seq + 1 }
            |> std/store:stored { hash.rolling: (hash.rolling ^ crc) *% 1099511628211 }

// The workflow stays live until it produces a result. Each scheduled
// step issues its key, which its completion must consume.
tor begin { id: u64 } -> u64<running!>
begin = std/store:stored { stats.seq: 0 }
    |> frame(id, kind: 1, aux: id, key: "seq3", payload: ""): _ -> id

tor schedule { wf: u64<running>, key: string } -> string<scheduled!>
schedule = frame(id: wf, kind: 2, aux: 1, key, payload: ""): _ -> key

tor complete { wf: u64<running>, key: string<!scheduled>, payload: string<*@scoped> }
complete = frame(id: wf, kind: 3, aux: 1, key, payload)

tor succeed { wf: u64<!running>, result: string<*@scoped> }
succeed = frame(id: wf, kind: 9, aux: 0, key: "seq3", payload: result)
    |> for(0..result.len)
        ! each i |> std/store:stored { hash.output: (hash.output ^ result[i]) *% 1099511628211 }

tor seq3 { id: u64 }
seq3 = begin(id): wf
    |> schedule(wf, key: "step_1"): first
    |> std/fmt:ln("ok-1-{{ id:d }}"): a
    |> complete(wf, key: first, payload: a.text)
    |> schedule(wf, key: "step_2"): second
    |> std/fmt:ln("ok-2-{{ id + a.text.len:d }}"): b
    |> complete(wf, key: second, payload: b.text)
    |> schedule(wf, key: "step_3"): third
    |> std/fmt:ln("ok-3-{{ id + b.text.len:d }}"): c
    |> complete(wf, key: third, payload: c.text)
    |> succeed(wf, result: c.text)

// Count the batch only after the requested I/O succeeds.
tor committed {}
committed = std/store:stored { stats.bytes: stats.bytes + stats.used, stats.commits: stats.commits + 1 }
    |> std/store:stored { stats.used: 0 }

tor commit { w: *std/io:BufferedOutput<buffered>, mode: string }
commit = if(mode == "in-mem")
| then |> committed()
| else |> std/io:write(w, text: wal[0..stats.used]) |> std/io:flush(w)
    | failed e |> std/panic:die(msg: e)
    | done |> if(mode == "fsync")
        | then |> std/fs:sync(path: "seq3.wal")
            | synced |> committed()
            | failed e |> std/panic:die(msg: e)
        | else |> committed()

tor run { w: *std/io:BufferedOutput<buffered>, mode: string, count: usize, batch: usize }
run = for(0..count)
! each i |> seq3(id: i + 1) |> if(@mod(i + 1, batch) == 0 or i + 1 == count)
    | then |> commit(w, mode)

// Both reference hashes start at the FNV offset basis. The checksum
// mixes the output hash with the low 32 bits of the rolling frame hash.
tor bench { mode: string, count: usize, batch: usize }
bench = std/store:stored { stats.used: 0, stats.events: 0, stats.bytes: 8, stats.commits: 0 }
    |> std/store:stored { hash.rolling: 14695981039346656037, hash.output: 14695981039346656037 }
    |> if(mode == "in-mem" or mode == "buffered" or mode == "fsync")
| then |> [size(512k)]std/io:buffered()
    | opened w |> header(w, mode) |> run(w, mode, count, batch) |> std/io:finish(w)
        | failed e |> std/panic:die(msg: e)
        | done |> report(mode, count, batch, checksum: (hash.output ^ (hash.rolling & 4294967295)) *% 1099511628211)
    | failed e |> std/panic:die(msg: e)
| else |> std/panic:die(msg: "invalid mode")

tor header { w: *std/io:BufferedOutput<buffered>, mode: string }
header = if(mode != "in-mem")
| then |> std/io:write(w, text: "BFWAL001") |> std/io:flush(w)
    | failed e |> std/panic:die(msg: e)
    | done |> _

tor report { mode: string, count: usize, batch: usize, checksum: u64 }
report = std/io:eprint.ln("mode={{ mode:s }} steps=3 workflows={{ count:d }} batch={{ batch:d }} replay=0 events={{ stats.events:d }} wal_bytes={{ stats.bytes:d }} commits={{ stats.commits:d }} checksum={{ checksum:d }}")

std/args:rest(): args |> if(args.len == 3)
| then |> std/string:parse-int(s: args[1])
    | ok n when n > 0 and n <= 10000 |> std/string:parse-int(s: args[2])
        | ok b when b > 0 and b <= 1000 |> bench(mode: args[0], count: @as(usize, @intCast(n)), batch: @as(usize, @intCast(b)))
        | ok _ |> std/panic:die(msg: "batch must be 1..1000")
        | err e |> std/panic:die(msg: e)
    | ok _ |> std/panic:die(msg: "workflows must be 1..10000")
    | err e |> std/panic:die(msg: e)
| else |> std/panic:die(msg: "use bench.py to run seq3")

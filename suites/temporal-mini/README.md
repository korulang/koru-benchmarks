# Temporal Mini

## Three steps and a write-ahead log

Run `python3 suites/temporal-mini/bench.py --rounds 10` from the root of
koru-benchmarks. Use `--rounds 0` to check correctness alone. This requires
Python 3.11+, Go, Blood and a built Koru on a 64-bit little-endian Unix host.
The runner uses sibling checkouts of koru and blood-benchmarks. Override
their defaults with absolute paths in `KORUC`, `KORU_STDLIB`,
`BLOOD_BENCHMARKS` and `BLOOD`. It builds and writes logs in a temporary
directory.

[The upstream workloads](https://github.com/anomalyco/blood-benchmarks/blob/a093f1b164ce82a11b5e2d418816631dace3a19e/benches/temporal-mini/bench.toml)
`seq3-fsync-10k-b250` and `seq3-fsync-10k-b1000` run 10,000 workflows each.
The runner adds two controls at the same size so that the work stays fixed.

| Mode | Work per batch | Batches |
| --- | --- | --- |
| in-mem | Build the binary frames, CRCs and result hash, then reuse the buffer | 40 or 10 |
| buffered | Also write the batch to the file and flush the user-space buffer | 40 or 10 |
| fsync | Also request a file sync before counting the commit | 40 or 10 |

The header is a separate eight-byte write. Each workflow starts, schedules
and completes three steps, then finishes with the third result. Each step
after the first depends on the previous result length. The Koru flow writes
the events directly. Blood and Go also maintain a separate event history.
This comparison covers sequential execution and WAL generation. It leaves
replay, recovery and power-loss testing outside its scope.

The runner checks summaries against Go, compares every file byte for byte
and asks both upstream readers to verify Koru's synchronized log. A 251-workflow
case checks that one last workflow gets its own commit. The full cases both
produce 80,000 events, 4,635,674 bytes and checksum `16462073416123139251`.

Koru's buffered writer owns stdout. The runner opens `seq3.wal` once and
redirects stdout there. Each `std/fs:sync` opens and closes another handle
by path. Blood and Go sync the writer itself. On macOS Koru uses `fsync`
while Blood and Go request `F_FULLFSYNC`. These are different durability
requests. The wall clock includes process launch and opening the file.
CPU times cover the child process. Checks run outside the timer.

### Check the step obligation

In a scratch copy of `seq3.k`, remove just the call to
`complete(wf, key: second, payload: b.text)`. The workflow can still
compute the next result, but the compiler should report KORU030 on
`second`. Scheduling issues a key and completing the step consumes it.
The byte comparison separately checks the order and content of events.

## Supervised payment

Run `bash run.sh saga_charge` from the root of koru-benchmarks. The runner
compares every output line with [the expected trace](koru/saga_charge/expected.txt).

[The order](koru/saga_charge/saga_charge.k) owns one reservation. Payment
borrows it. Only a transient charge failure enters supervision. Four retries
allow five attempts including the first. Settlement and release each consume
the reservation.

### Reference and scope

Blood [wf_saga_30d](https://github.com/anomalyco/blood-benchmarks/blob/a093f1b164ce82a11b5e2d418816631dace3a19e/benches/temporal-mini/blood/main.blood#L59-L86)
and [its no-crash test](https://github.com/anomalyco/blood-benchmarks/blob/a093f1b164ce82a11b5e2d418816631dace3a19e/benches/temporal-mini/blood/main.blood#L516-L536)
supply order 42. It fails twice, charges on attempt three and settles once
with approval `yes`. The trace checks the business result before Blood's
timestamp and random suffix. Order 43 is a Koru control. Five failures
must release the reservation without settling it.

This exercise supplies approval directly and retries immediately. It leaves
virtual backoff, the 30-day timer, signal delivery, random draws, event
history and recovery outside the comparison. No timing comparison applies.

### Two checks to try in a scratch copy

- Replace the release arm with `| transient n |> std/io:print.ln("gave up {{ n:d }}")`.
  Building should report KORU030 on the outstanding `hold`.
- Shorten the retry call to `charge(attempt: n + 1)`. With Koru main
  `8c348ca11` and local changes, the nearest compatible binding `n`
  fills the omitted `fail_first` input. Both orders settle on attempt two.
  Naming the unchanged arguments in the retry call preserves the failure
  schedule. The trace catches the difference even when custody is balanced.

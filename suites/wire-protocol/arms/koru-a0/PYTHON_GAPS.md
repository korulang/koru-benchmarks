# Koru A0 Python responsibility inventory

The independent oracle stays in Python. It is the judge, not part of the Koru
arm. This inventory concerns `koru_a0.py`, whose temporary role is larger than
a harness should be.

Legend:

- **oracle/harness**: legitimate benchmark-control responsibility; Python is fine.
- **client-core**: protocol-client functionality that should migrate to Koru.
- **encoding-core**: wire representation or payload canonicalization that
  should migrate to Koru or disappear when the wire grows the capability.
- **boundary**: process/CLI boundary work; some thin harness glue remains
  legitimate even after migration.

| Current Python responsibility | Class | Desired owner | Why it matters |
| --- | --- | --- | --- |
| Load `oracle/scenarios.json` | client-core | Koru CLI renderer | A Koru client should consume the same machine-readable scenario contract directly. |
| Select the requested scenario | client-core | Koru CLI renderer | Scenario choice drives wire construction, not oracle judgment. |
| Resolve `$step.value.field` references | client-core | Koru wire compiler | This is precisely the client-side composition Koru wire is meant to express. |
| Render operation names and argument lists | client-core | Koru wire compiler | Python currently authors the actual protocol program. |
| Encode arrays as JSON text inside wire strings | encoding-core | wire/runtime eventually; Koru compiler meanwhile | This is a current wire capability boundary and must remain visible, not become hidden Python machinery. |
| Lay out continuation indentation | client-core | Koru wire compiler | Continuation ownership is protocol semantics; Python must not be the authority. |
| Invoke the gate subprocess | boundary | thin harness | Process orchestration can remain harness glue, though direct CLI composition may reduce it. |
| Parse the `A0-CALLS` frame | boundary | thin harness/Koru CLI | Simple extraction is harness glue, but structured trace consumption should become Koru-capable. |
| Parse each `call_step` JSONL row | encoding-core | Koru trace emitter/client | The bridge already knows the structured facts; Python should not be the canonical semantic decoder. |
| Decode JSON-text `labels`/`comments` | encoding-core | Koru server/schema layer | This belongs in the protocol surface or typed schema boundary. |
| Coerce numeric strings such as `number` | encoding-core | Koru bridge/dispatcher | The bridge currently reports evaluated values as text; typed preservation is a real gap. |
| Wrap scalar `get-comment-count` as `{count: n}` | encoding-core | Koru surface/schema layer | Koru branch identity payloads are scalar while the logical API returns an object; adaptation should be explicit protocol schema code. |
| Construct A0 step records | client-core | Koru trace emitter | The execution surface should emit the trace it can prove. |
| Compute structural counters | harness/oracle | Python validator or shared spec code | Derived counters are part of the judge; keeping them Python is acceptable if they only check, not implement. |
| Emit final A0 JSONL | boundary/harness | either, initially harness | Output framing is less important than semantic authorship. |
| Validate traces against the oracle | oracle/harness | Python | This must stay independent of the Koru implementation. |

## Migration order

1. ✅ Move scenario loading and wire rendering for `dependent-issue-creation`
   into a Koru CLI renderer. Python passes the scenario-file path and scenario
   name; it no longer authors protocol text. `render_wire.kz` owns this slice.
2. Keep unsupported scenario shapes as loud renderer failures. Do not grow a
   hidden Python fallback. The first renderer also uses host Zig `std.json`
   inside its proc; treating that as the final answer would under-dogfood
   Koru's own JSON DOM, so schema/DOM use remains an open gap.
3. Next attack typed trace emission/canonicalization. That requires deciding
   how composite and scalar branch payloads are represented in the Koru wire
   contract.
4. Only after those are Koru-owned should the remaining Python be described as
   a thin harness rather than the real client.

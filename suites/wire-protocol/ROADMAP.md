# wire-protocol roadmap — the spine, so tangents stay useful

## North star

Koru as a Web4 wire substrate: agents delegate bounded programs to services
instead of micromanage document endpoints. The program travels to the data;
the data does not needlessly travel to the program.

This is not a claim that REST/GraphQL/JSON cannot express the same things.
It is a claim about what each shape makes cheap, safe, teachable, and
durable.

## Non-negotiables

- Correctness gate before timing. No performance number without a gate that
  can say no.
- Structural metrics before runtime metrics. Round trips, orchestration,
  server-surface growth, repeated reads, and outcome-dependent composition
  come before throughput.
- A0 before HTTP. Direct semantic execution must work without Orisha or
  ASP.NET being the hidden variable.
- Idiomatic conventional arms. REST and GraphQL are steelmanned in their
  real ecosystems, initially ASP.NET Core + Hot Chocolate.
- Koru arm is not arbitrary code execution. It is bounded composition over
  a declared vocabulary with budgets, custody, receipts, and refusal clarity.

## Current state — done

- Suite skeleton: `suites/wire-protocol/`.
- Independent GitHub-shaped oracle.
- 8 executable scenarios / 18 steps.
- Mutation gate: 3 deliberate semantic mutations caught.
- Data-gravity axis added to the spec.
- A0 JSONL trace contract documented in `A0.md`.
- Logical-reference adapter emits 8 valid traces.
- A0 oracle replay validator is green.
- A0 mutation gate: 5 deliberate trace corruptions caught.
- Adapter process checker exists: `oracle/a0_check_adapter.py`.
- First real Koru A0 trace: `dependent-issue-creation` validates green.
- Koru dependent mutation chain fits in one bridge turn / one logical protocol message.
- Current composite-input encoding is explicit JSON text inside a wire string; bare array literals are refused by today's wire scanner.
- A0 assertion-state execution now exists: verification reads are explicit trace steps replayed after workload steps.
- Koru scenario loading and wire rendering for the dependent slice moved out of Python into `render_wire.kz`; Python no longer authors protocol text.
- Koru A0 now validates three real interpreter scenarios: dependent creation, close/open outcome continuation, and close/already-closed outcome continuation.
- Close scenarios now emit sibling outcome arms; bridge evidence shows both arms armed and the correct one selected.
- The renderer now has explicit wire-shape modes: covered canonical benchmark wire, optimistic single-path wire, and inline one-line wire with loud refusal for deep chains.
- A0 traces now carry development telemetry: deterministic wire-token count, dispatch count, interpreter budget units, and process wall time.
- Koru A0 now validates all eight initial oracle scenarios through the real interpreter path.
- Independent fan-out now renders as three sibling wire items in one turn; bridge receipts show distinct item indices, and no artificial finish dispatch is needed.

## Roadmap

### 1. Oracle hardening

Add selective-reduction scenarios: large resident issue/comment corpus,
small filtered result, branch-dependent continuation over the reduction.
Track server rows/bytes scanned, client bytes transmitted, reduction ratio,
and server CPU traded for data movement.

Add budget/cost expectations as scenario metadata, even before enforcement:
work, wall-clock ceiling, IO bytes, egress bytes, held-resource class.

### 2. Koru semantic arm

First slice landed: `dependent-issue-creation` executes through a real
compiled Koru bridge gate and validates against the oracle, including explicit
final-state verification reads. Scenario loading and wire rendering for this
slice are now Koru-owned (`render_wire.kz`), while Python remains the
independent oracle plus a thinning harness. The initial eight-scenario
semantic board is covered. Independent operations now render as independent
wire items rather than sequential continuations. Next hardening is
composite/typed payload canonicalization, which still needs a real protocol
owner.

```text
run_scenario(name) -> trace + final state + structural counters
```

Counters include messages, dependent operations, outcome-dependent
continuations, repeated reads, server-side scans, client-visible bytes,
and failure/refusal events.

Expected output is not speed; it is precise semantic divergence.

Likely first bugs: branch payload preservation, handle lifetime, residue,
custody cleanup, malformed input refusals, continuation ordering.

### 3. REST/Hot Chocolate reference arms

Implement the same scenario semantics in ASP.NET Core:

- primitive REST;
- workflow-endpoint REST where useful;
- Hot Chocolate GraphQL over the same domain state.

These arms provide the conventional steelman. Their first output is also
structural, not throughput.

### 4. Orisha transport arm

Mount the Koru wire arm on Orisha only after A0 behavior is understood.
Orisha must not be the bottleneck that hides interpreter defects. When it
enters, it becomes part of the real server comparison.

### 5. Decode microbench

Benchmark wire decode/admission separately from protocol behavior. Compare
same-lane parser work only. This is a supporting lane, never the headline.

### 6. Performance board

After the gate is green, measure A0/A1/A2:

- A0 direct executor cost;
- A1 loopback server cost;
- A2 latency under controlled RTT.

Report workload, gate version, machine, runtime, and arm exactly. No bare
“faster” claims.

### 7. Budgeted surface design

Extend the current `std/runtime:register` shape rather than inventing a
parallel registry. Preserve scalar cost as the simple spelling; add a
JSON-like metadata block for richer verbs. First fields:

```text
work
wall_ms
io_bytes
egress_bytes
held_resources
occupancy_ms
```

Dynamic time-based rates are a later extension. The registry declares cost
shape and ceilings; the session receives allowance; the interpreter meters
consumption.

## Tangent capture

Good ideas that must not swallow the roadmap:

- multi-dimensional budgets;
- time/occupancy pricing;
- manifests that expose cost and capability to agents;
- mined correct-workflow exemplars through guides;
- Web4 agent-native acceptance criteria;
- eventual JSON-carried program DSL as a steelman control.

Each tangent returns to the spine at the point where it changes the oracle,
the adapter contract, or the measured claim.

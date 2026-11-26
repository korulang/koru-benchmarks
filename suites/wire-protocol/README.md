# wire-protocol — composition and continuity across REST, GraphQL, and Koru wire

A differential protocol benchmark. The question is not whether REST, GraphQL,
JSON, or Koru can theoretically express a workflow — all of them can. The
question is what each protocol makes cheap, natural, enforceable, and durable
when a logical session contains dependent reads, outcome-dependent mutations,
and persistent server-side working state.

This suite is deliberately **not** the tau2/airline agent harness. Airline is an
agentic policy benchmark; this suite isolates protocol shape using a small,
deterministic subset of the familiar GitHub resource graph: users,
repositories, issues, comments, and labels.

## Claims under test

1. **Composition:** dependent calls and branch-dependent continuations can be
   expressed without N client-orchestrated round trips or bespoke endpoints.
2. **Continuity:** a trusted session can retain verified working state across
   calls instead of rereading files, reissuing queries, and rehydrating object
   graphs on every operation.
3. **Enforcement:** handles, state transitions, malformed programs, and stale
   capabilities are refused by the protocol surface rather than trusted to
   client convention.
4. **Authoring cost:** the winning shape must remain writable — bytes, tokens,
   operations, and client bookkeeping are part of the result.

Raw parse speed is a small lane in this suite, not the headline. Koru wire is
not claimed to be “more possible than JSON”; JSON can carry a program DSL too.
The measured question is how much machinery each shape needs to make bounded
composition real.

## Data gravity — the program travels to the data

The deepest claim is inversion of custody: **the program should travel to the
data instead of the data traveling to the program.** In that sense the wire
is spiritually Hadoop-like — computation moves toward resident data rather
than dragging the dataset across the network — but the resemblance is
conceptual, not literal. This is not batch MapReduce, cluster scheduling, or
big-data plumbing. It is interactive, bounded, capability-checked composition
in a general-purpose language.

That framing adds a required measurement axis: **data gravity**. For each
workflow the board must record not only round trips and orchestration, but:

- rows/bytes scanned server-side;
- rows/bytes transmitted to the client;
- reduction ratio — data touched versus data returned;
- object graphs rehydrated or revalidated per logical session;
- server CPU traded away to save client/network movement.

The last row keeps the claim honest: moving the program does not make work
free. For small payloads or loopback transport, server-side execution may not
pay. The benchmark must show where the inversion wins, where it does not, and
what property — latency, bandwidth, continuity, authorization, or endpoint
surface — is actually being bought.

Future workload rows must therefore include selective reduction and
aggregation shapes: large resident issue/comment corpora, small filtered
results, and branch-dependent continuation over the reduced result.

## Arms

The conventional arms are intentionally idiomatic rather than reimplemented in
Koru. Otherwise the benchmark measures our ability to imitate other protocols,
not the protocols people actually use.

- `arms/rest-dotnet` — ASP.NET Core REST over the shared scenario semantics.
  Include both primitive endpoints and workflow endpoints; their contrast is
  part of the measurement.
- `arms/graphql-dotnet` — Hot Chocolate over the same domain implementation.
  Hot Chocolate is a serious spec-compliant .NET GraphQL server and lets the
  REST/GraphQL comparison share language, runtime, data, and business logic.
- `arms/koru-orisha` — Orisha hosting the Koru wire bridge. Orisha is not used
  for every arm; it is the serious host for the Koru arm.

A JSON-carried program DSL may be added later as a steelman control. It is not
required for the first board.

## Measurement altitudes

The benchmark has three altitudes so the web server never becomes the hidden
variable.

### A0 — direct semantic execution, no web server

Arm adapters are driven directly against their protocol executors where
possible. This measures the semantics of the interaction: branches, state,
continuation behavior, redundant reads, and executor-side CPU. For Koru this
means the interpreter/bridge directly, with no Orisha request path. For .NET
it means direct service/executor invocation beneath the HTTP transport.

A0 answers: **does the protocol semantics work, and what orchestration does it
require?** It is the first and most important board.

### A1 — loopback HTTP

The same workflows run through real servers on loopback. This measures the
actual transport implementations without pretending localhost network cost is
meaningful geography. Orisha versus ASP.NET performance belongs here, clearly
labeled as a server+protocol measurement rather than a pure protocol result.

### A2 — controlled network latency

The same workflows run with injected round-trip latency (0/1/10/50ms or the
harness's closest equivalent). This turns chatty orchestration into a visible
floor cost. A2 is where composition claims become latency claims.

## Correctness gate before timing

No number ships until the oracle can say no. The oracle is independent of all
three arms and lives in `oracle/`:

- `model.py` — the deterministic reference state machine;
- `scenarios.json` — language-neutral workflow scenarios;
- `run.py` — executes the scenarios against the reference and verifies branch
  outcomes, dependency annotations, and final state.

Every arm must satisfy the same scenario contract, including negative space:
missing resources, forbidden mutations, stale or fabricated handles, invalid
transitions, and wrong continuations. A deliberately broken arm must fail the
gate before any timing result is meaningful.

## Structural metrics — the first board

These metrics are meaningful even when arms use different runtimes:

- round trips required per logical workflow;
- whether a dependent mutation chain fits in one protocol message;
- whether continuation can depend on a prior outcome branch;
- number of primitive reads/queries repeated per logical session;
- endpoints/schema/resolvers added as workflow variety grows;
- whether workflow N+1 requires a server deploy;
- client-side orchestration and bookkeeping;
- bespoke session/cache/resource lifecycle machinery;
- payload bytes and protocol message count.

## Performance metrics — after the gate is green

Once correctness discriminates:

- parse/admit/dispatch cost in `decode/`;
- end-to-end latency at controlled RTTs;
- server CPU per completed logical workflow;
- client CPU per completed logical workflow;
- throughput under concurrency;
- allocator/memory behavior where meaningful.

Performance claims must name altitude, workload, gate version, machine, and
runtime. “Koru is faster” is never a valid bare sentence; “Koru wire required
one round trip instead of five on workflow W under gate G” is the shape of a
claim.

## Scenario classes

The initial scenario corpus is small on purpose. It is there to discriminate
protocol shape, not to imitate GitHub wholesale.

- independent fan-out — GraphQL should do well;
- nested read traversal — GraphQL should do well;
- dependent mutation chain — later input depends on earlier output;
- outcome-dependent mutation continuation — continuation depends on a branch
  such as `closed`, `already-closed`, `missing`, or `forbidden`;
- negative transitions — the gate's ability to reject wrong behavior;
- session continuity — repeated composition against an already verified
  working set.

## Layout

```text
oracle/                 reference model + executable scenario gate
arms/rest-dotnet/       ASP.NET Core REST arm (to be implemented)
arms/graphql-dotnet/    Hot Chocolate arm (to be implemented)
arms/koru-orisha/       Orisha + Koru wire arm (to be implemented)
decode/                 raw wire/JSON parse-admission microbench (to be implemented)
bench.json              machine-readable board definition
```

## Current status

The executable oracle and its mutation gate are present and green locally: 8
scenarios / 18 steps pass, and 3 deliberate semantic mutations are caught.
The protocol arms and the timing harness are not implemented yet; there are no
performance results in this suite.

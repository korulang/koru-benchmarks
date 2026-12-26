# PIPELINE — the benchmark machine

How work flows through the benchmarking endeavor. This is the designed
pipeline Lars asked for: claims and losses enter, get triaged, staged by
resource lane, commissioned to workers nudge by nudge, and every receipt
closes back into the ledgers. Built to run all Christmas — the constraint
is throughput, not ideas.

## The stations

```
INGRESS ──▶ TRIAGE ──▶ STAGE ──▶ COMMISSION ──▶ EXECUTE ──▶ RECEIPT ──▶ LEDGER
   ▲                                                                          │
   └────────────────────────── next nudge picks top unchecked per lane ───────┘
```

1. **INGRESS** — four doors, all cheap:
   - External claims → `EXTERNAL.md` intake row (URL + one-line claim).
   - Measured behinds → `BEHIND.md` rows (created by any bench run *or*
     worker discovery — a worker finding a loss reports it on its receipt
     and the driver triages it into `BEHIND.md` the same turn).
   - Infrastructure/decision work (stream rehearsals, rig runs, rulings)
     → `WORK-QUEUE.md` directly — it skips EXTERNAL because it was never
     an external claim.
   Nothing executes straight from ingress.

2. **TRIAGE** — one agent-pass, no builds:
   - Claims get a funnel verdict (`EXTERNAL.md`: COVERED / RAISE / WATCH /
     DISMISS-with-evidence).
   - Behind rows are RAISE by definition — a measured loss *is* a work
     item; triage only ranks it and assigns a disposition (active item,
     deferred-with-reason, or near-parity fold-in). Every `BEHIND.md` row
     must carry a disposition — no orphan losses.

3. **STAGE** — verdict + lane + position in `WORK-QUEUE.md`. Section order
   is the staging: A integrity → B behind-closures → C gated publishable
   run → D new surface → E external raises. External raises never outrank
   measured behinds.

4. **COMMISSION** — the driver picks the top unchecked item *per free
   lane*, writes a bounded contract (scope, pick-up point, return
   receipt), spawns via `herdr-worker`/`hc`, and marks the item
   `claimed:<worker>` so a checked box never has to guess whether it's
   waiting or running. Lane priority orders items *within* a lane; hard
   prerequisites (e.g. Q1→C1, A1a→C1, D1-scoping→D1) block across lanes.
   One item per lane at a time.

5. **EXECUTE** — worker in scratch/worktree per repo rules (never edit
   `koru/src` or `koru_std` while a suite is live; `pgrep -fl
   "run_regression|zig build"` first).

6. **RECEIPT** — sealed artifact carrying its **comparison key**: run
   id, kernel/workload, variant column, comparator column, measurement
   tier, oracle status. A number without its comparison key cannot close
   a `BEHIND.md` row — this is the rule the first triage added after
   finding stream ratios computed against the wrong cells. Exploratory-
   tier receipts are honest but labeled — they guide work, they don't
   publish.

7. **LEDGER** — same turn as the receipt: `BEHIND.md` rows opened/closed
   *only against a receipt carrying the full comparison key* (a `cmap`
   result cannot prove parity against artifact-labeled `c`; a profile can
   finish attribution while the loss stays open), `EXTERNAL.md` verdicts
   revised if evidence changed, `WORK-QUEUE.md` status flipped with
   receipt path noted. The loop closes here.

## The lanes — why the queue is not one line

The scarce resources are *toolchains and machines*, not ideas. Items are
staged so parallel workers never collide:

| lane | resource | items | collision rule |
|---|---|---|---|
| **K** | local koruc + `~/src/koru` | B1–B4, D1, E2 | one koru-src editor at a time; bench runs are fine in parallel but numbers stay exploratory-tier; suite-live check before any src/ touch |
| **B** | anomalyco/blood toolchain | E1 (bjq-38) | fully independent of K — can run while K is saturated |
| **R** | hetzner rig, docker image, Orisha stream | A1–A3, C1 | rig spend is metered; stream work is localhost until a show is scheduled |
| **L** | Lars | Q1 (koru push ruling) | human-gated; everything in C waits on it |

A well-driven Christmas looks like: Lane K grinds behind-closures, Lane B
answers the kjq claim, Lane R hardens the harness and preps the rig,
Lane L gets one clean decision request — not five.

## Driver

One driver owns stations 4–7: pick top-per-lane, commission, audit
receipts, keep ledgers honest. The Dec 24 benchmarking mandate sits with
the arbiter seat; this session holds the pipeline artifacts and can drive
until told otherwise. Driver never self-assigns WATCH items — they wait
for their trigger or a Lars ruling.

**Worker tiers (Lars ruling, 2026-12-26, refined same day):** frontier
quota is *plentiful but burn-rate-limited* — churned on routine work it
lasts ~2 days; paced it lasts the ~7-day Christmas runway. Astra
(`gpt-6.3-astra`, the codex default) is the reserve tier: its comparative
advantages are **visual work** (spectator surfaces, graphics, layout —
things that need eyes) and genuinely hard problem-solving. Routine
benchmark labor — ports, attribution, harness plumbing — is not visual
and goes to the standard tier. Astra spend gets named in the contract so
it's a decision, not an accident; `herdr-worker --model/--profile` exists
because bare `codex` silently inherits the astra default.

**Worker-death protocol (learned 2026-12-26, t1jm→t1jq):** SWE-2-Flash
sessions can end silently mid-arc — no receipt, no commit, proof engine
never on disk. Consequences: (a) briefs should demand *commit-early*
discipline for multi-hour arcs, not just single-commit-at-end; (b) a
successor inherits ONLY the committed tree — predecessor-incomplete is
indistinguishable from foreign-active, so no hunk salvage; (c) the
evidence chain being durable (attribution docs, specs) means a restart
costs time, not knowledge. Watch the pattern fleet-wide.

## What "done" looks like this Christmas

- Every BEHIND.md row either closed with a receipt or still open with an
  owner — no orphan losses.
- Every EXTERNAL.md RAISE either receipted or explicitly descoped by Lars.
- One quiet-rig board run (C1) once Q1 lands — the publishable snapshot.
- One streamed show rehearsal (A2) proving the full field end-to-end.
- The funnel keeps ingesting: new claims cost one triage pass, not a
  meeting.

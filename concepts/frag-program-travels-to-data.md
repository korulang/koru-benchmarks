---
type: belief
id: frag-program-travels-to-data
provenance: wire-protocol benchmark design conversation with Lars, 2026-11-26
ts: 2026-11-26
tags: [koru, wire-protocol, web4, agents, data-gravity, budgets]
---

# The program travels to the data — bounded delegation is the Web4 wire thesis

The deepest Koru-over-the-wire claim is not serialization speed and not
logical expressibility. REST, GraphQL, JSON, and Koru can all be made to
express the same workflows eventually. The claim is custody inversion:
**the program should travel to the data instead of the data traveling to
the program.**

The Hadoop resemblance is real but limited. Hadoop moved batch computation
toward resident data because bandwidth was scarce. Koru moves bounded,
interactive control flow toward the data boundary because round trips,
rehydration, endpoint proliferation, repeated validation, and lost session
context are scarce. It is not MapReduce and not arbitrary remote code
execution. It is closer to safe, composable, capability-checked stored
computation expressed in a general-purpose language.

The Web4 version of the belief is stronger: if agents become the primary
operators of web services, the endpoint stops being the natural unit of
composition. **The bounded program becomes the unit of delegation.** An
agent should be able to delegate a workflow — verify, branch on outcome,
hold, confirm, release, report — rather than micromanage a sequence of
document-oriented requests. Humans may still use websites; the claim does
not require their disappearance. It requires only that agents become
important operators of high-value web workflows.

The enabling constraints are the point:

- the vocabulary is closed-shaped, so behavior can be enumerated, mined,
  taught, and receipted;
- outcome branches are machine-legible, so continuation can depend on
  state rather than merely on returned values;
- resources can remain held across a session under explicit custody;
- interpretation is budgeted, so remote composition need not mean
  unbounded compute;
- cost, occupancy, memory, IO, and held-resource accounting belong in the
  same registry seam that declares accessible methods.

This belief would be wrong if evidence showed that bounded remote
composition does not reduce real workflow cost once server-side execution
is honestly counted; if safety cannot be preserved without turning the
surface into arbitrary remote code execution; or if conventional
REST/GraphQL plus ordinary session machinery matches the same behavior
with less total complexity. The benchmark exists to test those edges.

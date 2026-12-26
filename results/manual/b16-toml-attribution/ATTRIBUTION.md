# B16 — toml_config_parse attribution (2026-12-26, driver-run, pre-rewrite triage)

Fresh build at a89cdd3f8 lineage. 565 lines, 57 tori, doc grid 40K
i64. Question: port-rewrite candidate or ABI residue?

## Finding: byte-scans already compile to tight iterative loops

Hot region = `psstep_event.__koru_handler_impl` (~2.7K instrs total).
Largest loop -1096B: comment-skip (`#`→`\n`) and array-skip
(`[`→`]` + rolling hash via madd/smulh magic-div) — direct indexed
`ldr [x19, x0, lsl #3]` byte loads, inlined bounds via cmp on dn.
Same deforestation story as digitsum: tor-recursion is GONE from the
hot path; LLVM made loops.

## Residual = parser-state protocol, not loop shape

- `st.*` fields are STORE CELLS: `str x0,[x4,#0x298]` (st.pos) per
  advance, `ldr x8,[x26,#0x280]` (st.dn) reloaded per scan iter —
  parser state round-trips memory where C keeps locals in registers.
- Per-token handler dispatch: parseval→parseone→skipws→pushb chains
  = multiple event hops per token; doc is only 40KB so per-BYTE cost
  (~570ns) is dominated by per-TOKEN protocol, not scanning.
- No counted-for rewrite target: descent is genuinely data-dependent
  (token type decides next state) — same class as csv's kept
  hashn/pval/probe/keyeq, but here it's ~ALL of the hot path.

## Disposition

NOT a port-rewrite candidate — expected yield <10% (only skipws/
skipline byte-loops convertible, already loop-shaped in asm).
Belongs to the ABI-residue column with levenshtein: the prize is
store-cell scalar promotion / state-cell register allocation —
an extension of t1jm's grid-access arc to the std/store protocol.
Queued as evidence for that arc's scope, not a B-item rewrite.

# B18 — osprey binarytrees attribution (2026-12-26, driver-run)

Fresh suite run: koru 491.7 / c 372.3 = **0.76 real loss** (the 0.08
board row was load-133 + expert-tier artifact labels). Port already
uses c_allocator + tail-recursive tori — the sophisticated version.

## Per-call census (~59M recursive calls total: 16K nodes x 3 fns x 1200 trees)

| | koru make | clang make |
|---|---:|---:|
| instrs/call (d>0) | ~30 | ~20 |
| alloc result path | stack slot: `add x0,sp,#8; bl; ldr x0,[sp,#8]` | register x0 direct |
| optional-ptr tag math | ~8 instrs runtime (`mov#3; strb; and; lsl; cmp; csel`) | none — plain ptr |
| right-spine TCO | none (event handlers block it) | check/freetree right recursion → loop (`cbnz` back-edge) |

## Decomposition

1. **Optional-pointer ABI**: `?*Node` carries a runtime tag — the
   `3/lsl/csel` block computes it per allocation though the tag is
   comptime-known. ~8 instrs x 20M allocs.
2. **Allocator out-param**: Zig allocator vtable returns via
   out-pointer → store+reload per alloc vs C malloc's x0 return.
3. **No right-spine TCO**: C's check/freetree convert right recursion
   to iteration; koru's event-handler calls can't tail-fuse across
   the mutual make/check/free boundary.

## Disposition

Third ABI-residue mechanism, distinct from t1jm's grid bounds-checks
and toml's store-cells: **optional-type tag arithmetic + allocator
call ABI**. The port is already optimal-shape; this is pure emitted-
code protocol. Feeds the same compiler-arc family — candidate slice:
comptime-fold optional tags, allocator fast-path returning in regs.

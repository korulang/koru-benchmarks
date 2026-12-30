"""Verify the amount of work in an untimed copy of the generated program."""
import pathlib
import re
import subprocess
import sys
import tempfile

lane, source = sys.argv[1:]
code = pathlib.Path(source).read_text()


def insert_once(anchor, statement):
    global code
    if code.count(anchor) != 1:
        sys.exit(f"{lane}: cannot identify unique {anchor!r} in emitted program")
    code = code.replace(anchor, statement + "\n" + anchor)


# Count the two node operations, or the root build and traversal for a grid.
# Atomics are necessary for the parallel port. The timed binary is untouched.
if lane == "koru-arena":
    anchors = ("_ = main_module.build_event.handler(&.{ .depth = 13, .h = 0 });",
               "const c = main_module.check_event.handler(&.{ .h = 0 });")
    expected = 1200
elif lane == "koru-hoist":
    anchors = ("const n = koru_allocator().create(Node)", "koru_allocator().destroy(n);")
    expected = 16383
else:
    # The allocator is chosen inside std/tree. Count the actual node release
    # in either compiler version and reject missing or ambiguous sites.
    releases = re.findall(r"\bkoru_(?:cached_)?allocator\(\)\.destroy\(__koru_n\);", code)
    if len(releases) != 1:
        sys.exit(f"{lane}: expected one node release site, found {len(releases)}")
    anchors = ("const __koru_n = __koru_a.create(Node)", releases[0])
    expected = 19659600
    if lane == "koru-par" and ".spawnWg(" not in code:
        sys.exit("koru-par: missing worker dispatch")

for name, anchor in zip(("build_count", "release_count"), anchors):
    insert_once(anchor, f"_ = {name}.fetchAdd(1, .monotonic);")
    code += f'\nvar {name} = @import("std").atomic.Value(usize).init(0);\n'
insert_once("main_module.koru_end_flow();",
            f'if (build_count.load(.monotonic) != {expected} or release_count.load(.monotonic) != {expected}) @panic("wrong binarytrees work count");')

with tempfile.TemporaryDirectory() as tmp:
    probe = pathlib.Path(tmp) / "probe.zig"
    binary = probe.with_suffix("")
    probe.write_text(code)
    subprocess.run(["zig", "build-exe", "-OReleaseFast", "-lc", str(probe),
                    f"-femit-bin={binary}"], check=True)
    if subprocess.check_output([binary]).strip() != b"19659600":
        sys.exit(f"{lane}: wrong instrumented checksum")
print(f"{lane}: verified {expected} builds and checks" if lane == "koru-arena"
      else f"{lane}: verified {expected} node allocations and frees", file=sys.stderr)

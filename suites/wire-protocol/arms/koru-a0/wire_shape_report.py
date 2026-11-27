#!/usr/bin/env python3
"""Development telemetry for wire-shape cost.

The Koru renderer remains the sole author of wire text. This harness only asks
it for each supported shape and reports compactness/renderability. Execution
correctness is proven separately through the A0 oracle validator.
"""

import json
import subprocess
from pathlib import Path

ARM = Path(__file__).resolve().parent
ORACLE = ARM.parents[1] / "oracle"
SCENARIOS = [s["name"] for s in json.loads((ORACLE / "scenarios.json").read_text())]
SHAPES = ["covered", "optimistic", "inline"]

for scenario in SCENARIOS:
    for shape in SHAPES:
        proc = subprocess.run(
            [str(ARM / "render_wire_bin"), str(ORACLE / "scenarios.json"), scenario, shape],
            cwd=ARM,
            text=True,
            capture_output=True,
        )
        source = proc.stdout.rstrip("\n")
        renderable = bool(source) and not source.startswith(("RENDER-ERROR", "usage:"))
        row = {
            "scenario": scenario,
            "wire_shape": shape,
            "renderable": renderable,
            "bytes": len(source.encode()) if renderable else None,
            "lines": len(source.splitlines()) if renderable else None,
        }
        if not renderable:
            row["error"] = source.splitlines()[0] if source else "renderer failed"
        print(json.dumps(row, sort_keys=True, separators=(",", ":")))

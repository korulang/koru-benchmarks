#!/usr/bin/env python3
"""Emit the logical-reference A0 trace for one scenario or all scenarios."""

from __future__ import annotations

import json
import sys
from pathlib import Path

from a0 import reference_trace


ROOT = Path(__file__).resolve().parent


def main() -> int:
    scenarios = json.loads((ROOT / "scenarios.json").read_text())
    selected = sys.argv[1] if len(sys.argv) > 1 else None
    for scenario in scenarios:
        if selected and scenario["name"] != selected:
            continue
        for record in reference_trace(scenario):
            print(json.dumps(record, sort_keys=True, separators=(",", ":")))
    return 0


if __name__ == "__main__":
    sys.exit(main())

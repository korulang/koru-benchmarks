#!/usr/bin/env python3
"""Run an A0 adapter command and validate its JSONL trace.

The process contract is deliberately small: the adapter command writes trace
JSONL to stdout and exits zero. Anything else is a loud failure. The oracle
then replays the logical operations and validates the trace structure.
"""

from __future__ import annotations

import subprocess
import sys
import tempfile
from pathlib import Path

from a0_validate import main as validate_main


def main() -> int:
    args = sys.argv[1:]
    if args and args[0] == "--":
        args = args[1:]
    if not args:
        print("usage: a0_check_adapter.py -- <adapter-command> [args...]", file=sys.stderr)
        return 2
    proc = subprocess.run(args, text=True, capture_output=True)
    if proc.returncode != 0:
        print(f"adapter exited {proc.returncode}", file=sys.stderr)
        if proc.stderr:
            print(proc.stderr, file=sys.stderr, end="")
        return proc.returncode or 1
    if proc.stderr:
        print(proc.stderr, file=sys.stderr, end="")
    with tempfile.NamedTemporaryFile("w", suffix=".jsonl", delete=False) as handle:
        handle.write(proc.stdout)
        trace_path = handle.name
    old_argv = sys.argv
    try:
        sys.argv = ["a0_validate.py", trace_path]
        return validate_main()
    finally:
        sys.argv = old_argv
        Path(trace_path).unlink(missing_ok=True)


if __name__ == "__main__":
    sys.exit(main())

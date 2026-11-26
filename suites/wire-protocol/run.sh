#!/usr/bin/env bash
# Correctness gate for the wire-protocol suite. This is deliberately not a
# timing harness: the oracle, mutation gate, and A0 trace contract must be
# green before any protocol arm is measured.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
export PYTHONDONTWRITEBYTECODE=1
python3 "$ROOT/oracle/run.py"
python3 "$ROOT/oracle/mutation_test.py"
python3 "$ROOT/oracle/a0_check_adapter.py" -- python3 "$ROOT/oracle/a0_reference.py"
python3 "$ROOT/oracle/a0_mutation_test.py"

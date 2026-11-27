#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
./build.sh >/dev/null
scenarios=(
  repository-overview-read
  issue-thread-read
  independent-repository-fanout
  dependent-issue-creation
  outcome-close-open-path
  outcome-close-already-closed-path
  negative-forbidden-close
  negative-missing-issue
)
validate_one() {
  local shape="$1"
  local scenario="$2"
  local trace
  trace="$(mktemp)"
  KORU_A0_WIRE_SHAPE="$shape" PYTHONDONTWRITEBYTECODE=1 ./koru_a0.py "$scenario" >"$trace"
  PYTHONDONTWRITEBYTECODE=1 python3 ../../oracle/a0_validate.py "$trace"
  rm -f "$trace"
}
for shape in covered optimistic; do
  echo "WIRE SHAPE $shape"
  for scenario in "${scenarios[@]}"; do
    validate_one "$shape" "$scenario"
  done
done
echo "WIRE SHAPE inline"
validate_one inline negative-missing-issue

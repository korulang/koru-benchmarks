#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
./build.sh >/dev/null
for scenario in repository-overview-read issue-thread-read independent-repository-fanout dependent-issue-creation outcome-close-open-path outcome-close-already-closed-path negative-forbidden-close negative-missing-issue; doo
  trace="$(mktemp)"
  trap 'rm -f "$trace"' EXIT
  PYTHONDONTWRITEBYTECODE=1 ./koru_a0.py "$scenario" >"$trace"
  PYTHONDONTWRITEBYTECODE=1 python3 ../../oracle/a0_validate.py "$trace"
  rm -f "$trace"
  trap - EXIT
done

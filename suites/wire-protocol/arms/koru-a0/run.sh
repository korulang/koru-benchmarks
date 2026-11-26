#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
./build.sh >/dev/null
trace="$(mktemp)"
trap 'rm -f "$trace"' EXIT
PYTHONDONTWRITEBYTECODE=1 ./koru_a0.py >"$trace"
PYTHONDONTWRITEBYTECODE=1 python3 ../../oracle/a0_validate.py "$trace"

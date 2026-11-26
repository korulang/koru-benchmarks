#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
/usr/local/bin/koruc gate.kz
mv -f a.out gate_bin
/usr/local/bin/koruc render_wire.kz
mv -f a.out render_wire_bin

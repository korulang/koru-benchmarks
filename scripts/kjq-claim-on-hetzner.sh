#!/usr/bin/env bash
# kjq-claim-on-hetzner.sh — reproduce the kjq "7x vs jq" claim at THEIR terms
# on a fresh, QUIET Hetzner CCX box (WORK-QUEUE E1).
# ============================================================================
# Runs kovalang-org/kova's bench/build_vs_run harness — the same one behind
# kjq's published table — for the `jq` suite only: 38 filters, five
# implementations (jq, jaq, gojq, bjq, kjq), untimed correctness gates then
# three timed repeats. Their terms: pinned sources.json commits, their
# Containerfile environment, their scoring (wrong answer = slowest).
#
#   ~/.config/hetzner/token        # API token (Read & Write)
#   ./scripts/kjq-claim-on-hetzner.sh
#
# Options (env vars):
#   SIZE       server type — MUST be ccx* dedicated  (default: ccx23 = 4 vCPU)
#   LOCATION   fsn1|nbg1|hel1|ash|hil|sin            (default: fsn1)
#   KEEP=1     do NOT destroy the server after       (default: destroy)
#   NAME       server name                           (default: kjq-claim-<epoch>)
#   TTL        self-destruct backstop                 (default: 8h — builds are long)
#   SSH_KEY    local private key                     (default: ~/.ssh/koru_bench)
#
# COST: ccx23 ≈ €0.025/hr; expect 1–3h of toolchain builds → ~€0.05–0.08 total.
# The harness pins every source by commit (sources.json) — the receipt is
# reproducible. Results land in results/external/kjq-38-<stamp>/.

set -euo pipefail

TOKEN_FILE="${HETZNER_TOKEN_FILE:-$HOME/.config/hetzner/token}"
[ -f "$TOKEN_FILE" ] || { echo "Hetzner API token not found at $TOKEN_FILE" >&2; exit 2; }
TOKEN="$(tr -d '[:space:]' < "$TOKEN_FILE")"
API="https://api.hetzner.cloud/v1"
auth() { curl -sf -H "Authorization: Bearer $TOKEN" "$@"; }

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SIZE="${SIZE:-ccx23}"
LOCATION="${LOCATION:-fsn1}"
NAME="${NAME:-kjq-claim-$(date +%s)}"
TTL="${TTL:-8h}"

case "$SIZE" in ccx*) : ;; *)
  echo "SIZE=$SIZE is not a dedicated-vCPU class (expected ccx*)." >&2; exit 2 ;;
esac

SSH_KEY="${SSH_KEY:-$HOME/.ssh/koru_bench}"
[ -f "$SSH_KEY" ] || { echo "Local private key not found at $SSH_KEY." >&2; exit 2; }
# Per-run known_hosts: Hetzner recycles IPs across destroyed servers, and a
# stale host key fails StrictHostKeyChecking even with accept-new (burned
# 2026-12-26 — three "SSH never came up" aborts on a healthy box).
KNOWN_HOSTS="$(mktemp "${TMPDIR:-/tmp}/kjq-known-hosts.XXXXXX")"
SSH="ssh -i $SSH_KEY -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=$KNOWN_HOSTS"
SCP="scp -i $SSH_KEY -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=$KNOWN_HOSTS"
SSH_KEY_NAME="${HETZNER_SSH_KEY_NAME:-koru-bench}"
# Resolve the key NAME to its numeric ID — the create call once returned
# ssh_keys:[] for a name lookup (server 182972662, 2026-12-26), leaving a
# running box nobody could reach. IDs are unambiguous.
SSH_KEY_ID="$(auth "$API/ssh_keys" | python3 -c 'import json,sys
want = sys.argv[1]
for k in json.load(sys.stdin)["ssh_keys"]:
    if k["name"] == want:
        print(k["id"]); break' "$SSH_KEY_NAME")"
[ -n "$SSH_KEY_ID" ] || { echo "SSH key '$SSH_KEY_NAME' not found on the Hetzner account" >&2; exit 2; }

USERDATA="$(mktemp "${TMPDIR:-/tmp}/kjq-userdata.XXXXXX")"
cat > "$USERDATA" <<EOF
#cloud-config
write_files:
  - path: /usr/local/bin/kjq-self-destruct
    permissions: "0700"
    content: |
      #!/bin/sh
      ID="\$(curl -sf --retry 5 http://169.254.169.254/hetzner/v1/metadata | awk '/instance-id/ {print \$2}')" || exit 1
      for i in 1 2 3 4 5; do
        curl -sf -X DELETE -H "Authorization: Bearer $TOKEN" \\
          "$API/servers/\$ID" && exit 0
        sleep 10
      done
      exit 1
  - path: /etc/systemd/system/kjq-self-destruct.service
    content: |
      [Unit]
      Description=Destroy this kjq-claim server - billing backstop
      [Service]
      Type=oneshot
      ExecStart=/usr/local/bin/kjq-self-destruct
  - path: /etc/systemd/system/kjq-self-destruct.timer
    content: |
      [Unit]
      Description=Destroy this server $TTL after boot
      [Timer]
      OnBootSec=$TTL
      Unit=kjq-self-destruct.service
      [Install]
      WantedBy=timers.target
runcmd:
  - systemctl daemon-reload
  - systemctl enable --now kjq-self-destruct.timer
EOF

echo "▶ creating $SIZE server '$NAME' in $LOCATION (self-destruct at boot+$TTL) …"
UD_JSON="$(python3 -c 'import json,sys; print(json.dumps(open(sys.argv[1]).read()))' "$USERDATA")"
ID="$(curl -sf -X POST -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" \
      -d "{\"name\":\"$NAME\",\"server_type\":\"$SIZE\",\"image\":\"docker-ce\",\"location\":\"$LOCATION\",\"ssh_keys\":[$SSH_KEY_ID],\"user_data\":$UD_JSON,\"start_after_create\":true}" \
      "$API/servers" | python3 -c 'import json,sys; print(json.load(sys.stdin)["server"]["id"])')" || {
  echo "create failed for $SIZE in $LOCATION" >&2; rm -f "$USERDATA"; exit 1; }
rm -f "$USERDATA"
trap '[ "${KEEP:-0}" = 1 ] || { echo "▶ destroying server $ID"; auth -X DELETE "$API/servers/$ID" >/dev/null || true; }' EXIT

echo "▶ server $ID — waiting for IP + SSH …"
ok=0; IP=""
for i in $(seq 1 120); do
  if [ -z "$IP" ]; then
    IP="$(auth "$API/servers/$ID" | python3 -c 'import json,sys; print(json.load(sys.stdin)["server"]["public_net"]["ipv4"]["ip"])' 2>/dev/null || true)"
    [ -z "$IP" ] && { sleep 5; continue; }
    echo "▶ server $ID at $IP"
  fi
  if $SSH -o ConnectTimeout=8 -o BatchMode=yes "root@$IP" true 2>/dev/null; then ok=1; break; fi
  sleep 5
done
[ "$ok" = 1 ] || { echo "SSH never came up on $IP after ~5min — aborting (server will be destroyed)." >&2; exit 1; }

echo "▶ verifying the self-destruct timer is armed"
$SSH -o BatchMode=yes "root@$IP" 'timeout 240 cloud-init status --wait >/dev/null 2>&1 || true'
next="$($SSH -o BatchMode=yes "root@$IP" 'systemctl list-timers kjq-self-destruct.timer --no-legend 2>/dev/null' | awk '{print $1, $2}')"
if [ -n "$next" ]; then
  echo "▶ armed — fires $next"
else
  echo "!! NO SELF-DESTRUCT TIMER — server has no billing backstop" >&2
  [ "${KEEP:-0}" = 1 ] || { echo "!! aborting (server will be destroyed)" >&2; exit 1; }
fi

echo "▶ cloning kova + building their Containerfile + running the jq suite (long: toolchain builds) …"
$SSH "root@$IP" bash -s <<'EOF'
set -euo pipefail
cloud-init status --wait || true
# Clone at the v0.2.0 tag — kjq's kova-version pin (its kova-version file
# says 0.2.0). HEAD's `c fn` ABI rejects kjq's `export fn` — version
# drift, not a kjq defect (error[export-place], measured 2026-12-26).
git clone --depth 1 --branch v0.2.0 https://github.com/kovalang-org/kova /root/kova
cd /root/kova
# v0.2.0's sources.json pins kjq@1987b0ec — gc'd from upstream (history
# rewrite; "not our ref" measured 2026-12-26). kjq@78e87e7 is its current
# HEAD and declares kova-version 0.2.0 — the consistent surviving pair.
python3 - <<'PY'
import json
p = 'bench/build_vs_run/sources.json'
d = json.load(open(p))
d['kjq'][1] = '78e87e75ca5d8719a857439f37249139fc09e627'
json.dump(d, open(p, 'w'), indent=2)
PY
# kova_at.py keys installs by commit and refuses a dirty HEAD — commit
# the repin so the tree is clean; the compiler build is unaffected
# (sources.json is bench data, outside the compiler's build closure).
git -c user.email=bench@local -c user.name=bench commit -qam \
  "bench: repin kjq to 78e87e7 — v0.2.0 pin 1987b0ec gc'd upstream"
docker build -t kova-bvr -f bench/build_vs_run/Containerfile bench/build_vs_run
# kova_at.py's release-seed gate digests /usr/bin/{clang,ar,wasm-ld}
# (tools/gate/native_assets.py) — their Containerfile ships clang but not
# lld, which is where wasm-ld lives (kova docs/platforms.md: "packages
# clang and lld"). One derived layer adds it; their file stays untouched.
printf 'FROM kova-bvr\nRUN dnf -y install --setopt=install_weak_deps=False lld && dnf clean all\n' \
  | docker build -q -t kova-bvr-lld -f - bench/build_vs_run >/dev/null
mkdir -p bench/out
# Their documented run, jq suite only — untimed gates then 3 timed repeats.
# kova_at.py builds the pinned kova toolchain inside this same container
# (/var/tmp/kova-base), exactly like their README's podman invocation.
# v0.2.0 is kjq's kova-version pin — HEAD's `c fn` C-ABI rejects the
# pinned kjq's `export fn` (error[export-place], measured 2026-12-26).
# v0.2.0's kova_at.py has no --release-exact (added later) — plain REF
# already means release mode at that tag.
docker run --rm -v /root/kova:/kova -w /kova kova-bvr-lld \
  sh -c 'python3 bench/build_vs_run/run.py bench/out/kjq-claim --kova "$(tools/kova_at.py HEAD)/bin/kova" --only jq'
EOF

STAMP="$(date +%Y-%m-%d)_hetzner_${LOCATION}_${SIZE}_kjq-claim"
mkdir -p "$ROOT/results/external"
$SSH -i "$SSH_KEY" -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile="$KNOWN_HOSTS" "root@$IP" \
  'cd /root/kova/bench/out/kjq-claim && tar czf - .' | tar xzf - -C "$ROOT/results/external" --one-top-level="kjq-38-$STAMP" \
  || { mkdir -p "$ROOT/results/external/kjq-38-$STAMP"; \
       $SCP -r "root@$IP:/root/kova/bench/out/kjq-claim/." "$ROOT/results/external/kjq-38-$STAMP/"; }
echo "✓ results → results/external/kjq-38-$STAMP/  (x86_64 quiet-rig receipt — E1)"

#!/usr/bin/env bash
# Perf harness — times each Koru kernel that has a port, against the faithful
# reference implementations, under the SAME protocol Osprey's own harness uses:
#   * CPU: hyperfine -N --warmup 3 --min-runs 10 (statistical mean ± stddev)
#   * release flags: koruc build / cc -O2 / rustc -C opt-level=3 -C overflow-checks=off / ghc -O2
# Koru is compiled THROUGH koruc — this is the benchmark axis (run.sh is the
# correctness gate). Discipline: numbers are MEASURED on THIS machine only; a
# missing toolchain is reported ABSENT, never faked; a binary whose output does
# not match the oracle is EXCLUDED from timing (a wrong answer is not a result).
# No "beats/matches X" claim leaves this board unless re-verified under the
# target's exact rules on the same machine.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
KORUC="${KORUC:-$ROOT/../koru/zig-out/bin/koruc}"
SUITE="$ROOT/suites/osprey-compute-kernels"
WARMUP="${KORU_BENCH_WARMUP:-3}"
MINRUNS="${KORU_BENCH_MINRUNS:-10}"
FILTER="$*"   # space-separated kernel-name substrings; empty = full board

command -v hyperfine >/dev/null 2>&1 || { echo "hyperfine not installed — required for timing." >&2; exit 2; }
[ -x "$KORUC" ] || { echo "koruc not found at $KORUC (build: cd ../koru && zig build)." >&2; exit 2; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
STDIN0="$TMP/mode0"; printf '0\n' > "$STDIN0"   # Osprey feeds a constant seed line; harmless for self-contained kernels
ROWS="$TMP/rows.tsv"; : > "$ROWS"               # kernel<TAB>lang<TAB>status<TAB>mean_ms<TAB>stddev_ms — feeds results/latest.json

have() { command -v "$1" >/dev/null 2>&1; }
# A real GCC, not Apple's clang answering to the name "gcc" — the column is
# labeled gcc, so on a machine where `gcc` is clang the honest answer is ABSENT.
gcc_ok() { have gcc && ! gcc --version 2>/dev/null | grep -qi clang; }
clang_ok() { have clang && clang --version 2>/dev/null | grep -qi clang; }
# Prefer an explicit OSPREY, then a sibling checkout (same convention as koruc),
# then PATH. Homebrew's bottle currently ships a binary that cannot link the
# C runtime outside the formula's layout — sibling `make build` is the honest path.
if [ -z "${OSPREY:-}" ]; then
  if [ -x "$ROOT/../osprey/target/release/osprey" ]; then
    OSPREY="$ROOT/../osprey/target/release/osprey"
  else
    OSPREY="$(command -v osprey || true)"
  fi
fi
# Mojo builds through the pixi env in the sibling modular checkout (same
# convention as ../koru for koruc); MOJO_MANIFEST overrides the manifest path.
PIXI="$(command -v pixi || echo "$HOME/.pixi/bin/pixi")"
MOJO_MANIFEST="${MOJO_MANIFEST:-$ROOT/../modular/Mojo/pixi.toml}"
mojo_ok() { [ -x "$PIXI" ] && [ -f "$MOJO_MANIFEST" ]; }
# Bend 2 installs a self-updating launcher under ~/.bend (its documented
# installer); BEND env overrides. BEND_NO_TELEMETRY silences its per-run ping.
if [ -z "${BEND:-}" ]; then
  if [ -x "$HOME/.bend/bin/bend" ]; then
    BEND="$HOME/.bend/bin/bend"
  else
    BEND="$(command -v bend || true)"
  fi
fi
bend_ok() { [ -n "$BEND" ] && [ -x "$BEND" ]; }
bend_version() {
  bend_ok || { echo ABSENT; return; }
  local out rc clean version
  out="$(BEND_NO_TELEMETRY=1 "$BEND" version 2>/dev/null)"; rc=$?
  if [ "$rc" -ne 0 ]; then
    out="$(BEND_NO_TELEMETRY=1 "$BEND" --version 2>/dev/null)"; rc=$?
  fi
  [ "$rc" -eq 0 ] || { echo "bend (version probe failed)"; return; }
  clean="$(printf '%s\n' "$out" | tr -d '\033' | sed 's/\[[0-9;]*m//g')"
  version="$(printf '%s\n' "$clean" | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)"
  if [ -n "$version" ]; then
    echo "bend $version"
  else
    echo "bend (version unparsed: $(printf '%s\n' "$clean" | head -1))"
  fi
}

echo "Machine: $(uname -sm) · koruc: $KORUC"
printf 'Toolchains: koru=present  c=%s  cgcc3=%s  cclang=%s  cmap=%s  carena=%s  rust=%s  haskell=%s  ocaml=%s  osprey=%s  c3=%s  odin=%s  blood=%s  mojo=%s  bend=%s\n\n' \
  "$(have cc && echo present || echo ABSENT)" "$(gcc_ok && echo present || echo ABSENT)" \
  "$(clang_ok && echo present || echo ABSENT)" "$(have cc && echo present || echo ABSENT)" "$(have cc && echo present || echo ABSENT)" \
  "$(have rustc && echo present || echo ABSENT)" "$(have ghc && echo present || echo ABSENT)" \
  "$(have ocamlopt && echo present || echo ABSENT)" "$([ -n "$OSPREY" ] && [ -x "$OSPREY" ] && echo present || echo ABSENT)" \
  "$(command -v c3c >/dev/null 2>&1 || [ -x "$HOME/src/c3/c3c" ] && echo present || echo ABSENT)" \
  "$(command -v odin >/dev/null 2>&1 || [ -x "$HOME/src/odin/odin" ] && echo present || echo ABSENT)" \
  "$(command -v blood >/dev/null 2>&1 || [ -x "$HOME/.blood/bin/blood" ] && echo present || echo ABSENT)" \
  "$(mojo_ok && echo present || echo ABSENT)" "$(bend_ok && echo present || echo ABSENT)"

# Machine context — captured once at run start (A1a). Printed so even
# filtered runs, which never reach the JSON persist below, carry throttle
# and load context in their log. Folded into latest.json for full runs.
machine_context() {
  case "$(uname -s)" in
    Darwin)
      MC_CPU="$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo unknown)"
      MC_LOAD="$(sysctl -n vm.loadavg 2>/dev/null | tr -d '{}' | awk '{print $1, $2, $3}')"
      MC_NCPU="$(sysctl -n hw.ncpu 2>/dev/null || echo '?')"
      MC_FREQ="$(pmset -g therm 2>/dev/null | awk -F= '/CPU_Speed_Limit/{gsub(/[ \t]/,"",$2); print $2}')"
      MC_FREQ="${MC_FREQ:-unavailable}" ;;
    Linux)
      MC_CPU="$(grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2- | sed 's/^ //')"
      MC_LOAD="$(cut -d' ' -f1-3 /proc/loadavg 2>/dev/null)"
      MC_NCPU="$(nproc 2>/dev/null || echo '?')"
      _cur="$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq 2>/dev/null)"
      _max="$(cat /sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq 2>/dev/null)"
      if [ -n "$_cur" ] && [ -n "$_max" ]; then MC_FREQ="$(( _cur / 1000 ))/$(( _max / 1000 ))MHz"; else MC_FREQ="unavailable"; fi ;;
    *)
      MC_CPU="$(uname -s)"; MC_LOAD="unavailable"; MC_NCPU="?"; MC_FREQ="unavailable" ;;
  esac
}
machine_context
echo "Context: cpu=\"$MC_CPU\" loadavg=[$MC_LOAD] ncpu=$MC_NCPU cpu_freq_limit=${MC_FREQ}"

mono_now() { python3 -c 'import time; print(time.monotonic())'; }

# build_lang <lang> <name> <out>  -> 0 on success (binary at <out>), 1 otherwise
build_lang() {
  local lang="$1" name="$2" out="$3"
  local cdir="$SUITE/reference/cases/$name"
  case "$lang" in
    koru|koru-aos|koru-soa|koru-fold|koru-par|koru-arena|koru-hoist|koru-expert)
      local kdir="$SUITE/$lang/$name" ksrc="" w="$TMP/kv_${lang}_$name"
      [ -f "$kdir/$name.kz" ] && ksrc="$name.kz"
      [ -f "$kdir/$name.k" ] && ksrc="$name.k"
      [ -n "$ksrc" ] || return 1
      mkdir -p "$w" && cp "$kdir/$ksrc" "$w/" || return 1
      ( cd "$w" && "$KORUC" build --release=fast "$ksrc" >/dev/null 2>&1 ) &&
        [ -x "$w/a.out" ] && mv -f "$w/a.out" "$out" ;;
    c)       have cc     && [ -f "$cdir/$name.c" ]  && cc -O2 -o "$out" "$cdir/$name.c" 2>/dev/null ;;
    # Max-opt columns matching koruc ReleaseFast / rustc opt-level=3 —
    # all at baseline ISA (no -march=native) to match what the rest emit.
    cgcc3)   gcc_ok      && [ -f "$cdir/$name.c" ]  && gcc -O3 -o "$out" "$cdir/$name.c" 2>/dev/null ;;
    cclang)  clang_ok    && [ -f "$cdir/$name.c" ]  && clang -O3 -o "$out" "$cdir/$name.c" 2>/dev/null ;;
    cmap)     [ -f "$cdir/$name.map.c" ] && cc -O2 -o "$out" "$cdir/$name.map.c" 2>/dev/null ;;
    carena)   [ -f "$cdir/${name}_arena.c" ] && cc -O2 -o "$out" "$cdir/${name}_arena.c" 2>/dev/null ;;
    rust)    have rustc  && [ -f "$cdir/$name.rs" ] && rustc -C opt-level=3 -C overflow-checks=off -o "$out" "$cdir/$name.rs" 2>/dev/null ;;
    haskell) have ghc    && [ -f "$cdir/$name.hs" ] && ghc -O2 -outputdir "$TMP/hs_$name" -o "$out" "$cdir/$name.hs" >/dev/null 2>&1 ;;
    # ocaml/osprey build commands mirror the vendored reference/osprey_run.sh
    # exactly (their own harness's flags), compiled from a copy because both
    # litter artifacts beside the source.
    c3)      C3C=$(command -v c3c || echo "$HOME/src/c3/c3c")
             [ -f "$cdir/$name.c3" ] && ( cd "$TMP" && "$C3C" compile "$cdir/$name.c3" -O5 -o "$out" >/dev/null 2>&1 ) ;;
    odin)    ODIN=$(command -v odin || echo "$HOME/src/odin/odin")
             [ -f "$cdir/$name.odin" ] && ( "$ODIN" build "$cdir/$name.odin" -file -o:speed -out:"$out" >/dev/null 2>&1 ) ;;
    mojo)    mojo_ok && [ -f "$cdir/$name.mojo" ] && \
             ( "$PIXI" run --manifest-path "$MOJO_MANIFEST" mojo build "$cdir/$name.mojo" -o "$out" >/dev/null 2>&1 ) ;;
    ocaml)
      have ocamlopt && [ -f "$cdir/$name.ml" ] || return 1
      local mw="$TMP/ml_$name"; rm -rf "$mw"; mkdir -p "$mw"; cp "$cdir/$name.ml" "$mw/"
      ( cd "$mw" && ocamlopt -O3 -unsafe -o "$out" "$name.ml" >/dev/null 2>&1 ) ;;
    osprey)
      [ -n "$OSPREY" ] && [ -x "$OSPREY" ] && [ -f "$cdir/$name.osp" ] || return 1
      local ow="$TMP/osp_$name"; rm -rf "$ow"; mkdir -p "$ow"; cp "$cdir/$name.osp" "$ow/"
      ( cd "$ow" && "$OSPREY" "$name.osp" --compile >/dev/null 2>&1 ) && [ -x "$ow/$name" ] && mv -f "$ow/$name" "$out" ;;
    bend)
      bend_ok && [ -f "$SUITE/bend/$name/$name.bend" ] || return 1
      local bw="$TMP/b_$name"; rm -rf "$bw"; mkdir -p "$bw"; cp "$SUITE/bend/$name/$name.bend" "$bw/"
      ( cd "$bw" && BEND_NO_TELEMETRY=1 "$BEND" "$name.bend" -o "$name" >/dev/null 2>&1 ) && [ -x "$bw/$name" ] && mv -f "$bw/$name" "$out" ;;
    bend-par)
      bend_ok && [ -f "$SUITE/bend-par/$name/$name.bend" ] || return 1
      local bw="$TMP/bp_$name"; rm -rf "$bw"; mkdir -p "$bw"; cp "$SUITE/bend-par/$name/$name.bend" "$bw/"
      ( cd "$bw" && BEND_NO_TELEMETRY=1 "$BEND" "$name.bend" -o "$name" >/dev/null 2>&1 ) && [ -x "$bw/$name" ] && mv -f "$bw/$name" "$out" ;;
    bend-idiomatic)
      bend_ok && [ -f "$SUITE/bend-idiomatic/$name/$name.bend" ] || return 1
      local bw="$TMP/bi_$name"; rm -rf "$bw"; mkdir -p "$bw"; cp "$SUITE/bend-idiomatic/$name/$name.bend" "$bw/"
      ( cd "$bw" && BEND_NO_TELEMETRY=1 "$BEND" "$name.bend" -o "$name" >/dev/null 2>&1 ) && [ -x "$bw/$name" ] && mv -f "$bw/$name" "$out" ;;
    blood)
      local BLOOD_BIN="$(command -v blood 2>/dev/null || echo "$HOME/.blood/bin/blood")"
      [ -x "$BLOOD_BIN" ] && [ -f "$cdir/$name.blood" ] || return 1
      local bw="$TMP/blood_$name"; rm -rf "$bw"; mkdir -p "$bw"
      cp "$cdir/$name.blood" "$bw/main.blood"
      # Blood namespaces can't contain '-', so the entry symbol is the
      # kernel name with hyphens folded to underscores (primes-sieve ->
      # primes_sieve.main). The package name keeps the kernel spelling.
      local ben="${name//-/_}"
      printf 'Package { name: "%s", src: ".", entry: "%s.main" }\n' "$name" "$ben" > "$bw/package.blood"
      ( cd "$bw" && "$BLOOD_BIN" build --release "$ben.main" -o "$out" >/dev/null 2>&1 ) ;;
    cexpert) have cc && [ -f "$cdir/$name.expert.c" ] && cc -O3 -o "$out" "$cdir/$name.expert.c" 2>/dev/null ;;
    *) return 1 ;;
  esac
}

LANGS=(koru koru-ideal koru-aos koru-soa koru-fold koru-par koru-arena koru-hoist koru-expert c cgcc3 cclang cmap carena cexpert rust haskell ocaml osprey c3 odin blood mojo bend bend-par bend-idiomatic)
# Compiled-contender field — only these are built and timed; blowout
# languages are never invoked. Everything else in LANGS still gets a column
# but reports NOT-RUN, distinguishable from ABSENT (an in-field toolchain
# that is missing). KORU_BENCH_FIELD="a b c" overrides the field.
FIELD=( ${KORU_BENCH_FIELD:-koru koru-ideal koru-aos koru-soa koru-fold koru-par koru-arena koru-hoist koru-expert c cmap carena cexpert cgcc3 cclang rust osprey odin blood bend bend-idiomatic} )
in_field() { local f; for f in "${FIELD[@]}"; do [ "$f" = "$1" ] && return 0; done; return 1; }

# The output 17984 alone cannot distinguish the three primes workloads.
# Alternate tiers are exact, filtered runs, so they cannot replace latest.json.
primes_class=serial-trial-division
case "${KORU_BENCH_PRIMES:-serial}" in
  serial) ;;
  parallel) primes_class=parallel-trial-division ;;
  sieve) primes_class=single-pass-sieve ;;
  *) echo 'KORU_BENCH_PRIMES must be serial, parallel or sieve' >&2; exit 2 ;;
esac
if [[ "$primes_class" != serial-trial-division && "$FILTER" != primes ]]; then
  echo 'Run alternate primes tiers with ./bench.sh primes' >&2
  exit 2
fi
primes_policy="$(python3 - "$SUITE/comparator-labels.json" "$primes_class" <<'PY'
import json, sys
rules = json.load(open(sys.argv[1]))["rules"]
tier, = [r for r in rules if "primes" in r["kernels"] and r["class"] == sys.argv[2]]
if not tier["langs"]:
    raise SystemExit("empty primes tier")
ideal, = [r for r in rules if "primes" in r["kernels"] and "koru-ideal" in r["langs"]]
print(ideal["source_port"])
print(" ".join(tier["langs"]))
PY
)" || exit 2
ideal_source=${primes_policy%%$'\n'*}
primes_ports=${primes_policy#*$'\n'}

# ── Build-mode provenance ──────────────────────────────────────────────────
# Every timed binary carries the mode the harness itself passed at compile
# time (BM_MODE) plus HOW that mode is proven (BM_EV). Self-reported flags
# are metadata; binary evidence is the gate.
#
#   * zig-produced binaries (koru*): POSITIVE BINARY INSPECTION. koruc hides
#     a Debug default behind its flags (koru_std/compiler.materialize-build
#     .kz — "The OUTPUT binary defaults to Debug"), so the command line is
#     not proof the binary is what the flag claims. Safety-checked zig
#     builds (Debug, ReleaseSafe) embed compiler panic strings — "index out
#     of bounds", "integer overflow", "reached unreachable code";
#     ReleaseFast/ReleaseSmall compile them out. zig_mode_verify() greps
#     the binary; a koru binary that cannot prove its mode is UNVERIFIED,
#     loudly excluded, never timed. Measured 2026-11-25 on fib.a.out:
#     Debug=4 hits, ReleaseSafe=3, ReleaseFast=0.
#     (Cannot split Debug from ReleaseSafe mechanically — both keep safety
#     checks; the harness only claims ReleaseFast for koru anyway.)
#   * everything else: single-hop compile-command provenance — the harness
#     invoked the compiler directly this run; there is no hidden default
#     layer between flag and binary. The exact command is stamped per row.
declare -A BM_MODE=(
  [koru]="ReleaseFast" [koru-aos]="ReleaseFast" [koru-soa]="ReleaseFast"
  [koru-arena]="ReleaseFast" [koru-hoist]="ReleaseFast" [koru-expert]="ReleaseFast"
  [koru-fold]="ReleaseFast" [koru-par]="ReleaseFast"
  [c]="O2" [cgcc3]="O3" [cclang]="O3" [cmap]="O2" [carena]="O2"
  [rust]="opt-level=3" [haskell]="O2" [ocaml]="O3-unsafe"
  [osprey]="release" [c3]="O5" [odin]="o:speed" [blood]="release" [mojo]="O3-default"
  [bend]="native-via-clang" [bend-par]="native-via-clang" [bend-idiomatic]="native-via-clang" [cexpert]="O3"
)
declare -A BM_CMD=(
  [koru]="koruc build --release=fast" [koru-aos]="koruc build --release=fast"
  [koru-soa]="koruc build --release=fast" [koru-fold]="koruc build --release=fast"
  [koru-arena]="koruc build --release=fast" [koru-hoist]="koruc build --release=fast" [koru-expert]="koruc build --release=fast"
  [koru-par]="koruc build --release=fast"
  [c]="cc -O2" [cgcc3]="gcc -O3" [cclang]="clang -O3"
  [cmap]="cc -O2" [carena]="cc -O2"
  [rust]="rustc -C opt-level=3 -C overflow-checks=off"
  [haskell]="ghc -O2" [ocaml]="ocamlopt -O3 -unsafe" [osprey]="osprey --compile"
  [c3]="c3c compile -O5" [odin]="odin build -o:speed" [blood]="blood build --release" [mojo]="mojo build"
  [bend]="bend build (native via clang/BendRT)" [bend-par]="bend build (native via clang/BendRT)"
  [bend-idiomatic]="bend build (native via clang/BendRT)" [cexpert]="cc -O3"
)

# Count compiler safety-check panic strings embedded in a zig binary.
# Always exits 0; an unreadable/missing file still prints 0, so callers
# must check readability themselves before trusting a zero.
zig_safety_hits() {
  grep -aoE 'index out of bounds|integer overflow|reached unreachable code' "$1" 2>/dev/null | wc -l | tr -d ' '
}

# zig_mode_verify <binary> <claimed-mode> -> 0 proven, 1 unverified/mismatch.
# Evidence is the binary itself, never the flag that produced it.
zig_mode_verify() {
  local bin="$1" want="$2" hits
  [ -f "$bin" ] && [ -r "$bin" ] || return 1
  command -v grep >/dev/null 2>&1 || return 1
  hits="$(zig_safety_hits "$bin")"
  case "$want" in
    Debug|ReleaseSafe)        [ -n "$hits" ] && [ "$hits" -gt 0 ] 2>/dev/null ;;
    ReleaseFast|ReleaseSmall) [ "$hits" = "0" ] ;;
    *) return 1 ;;
  esac
}

printf '%-12s' kernel
for lang in "${LANGS[@]}"; do printf ' %10s' "${lang/koru-ideal/Koru Ideal}"; done
printf '\n'
printf '%-12s' '------'
for lang in "${LANGS[@]}"; do printf ' %10s' '------'; done
printf '\n'

# The board is driven by reference/cases (the complete 22-kernel list), not by
# the koru/ ports — a kernel Koru can't express yet must still show its row so
# the other columns report what the gap costs.
for casedir in "$SUITE"/reference/cases/*/; do
  name="$(basename "$casedir")"
  [ -f "$casedir/expected.txt" ] || continue
  # FILTER is a space-separated set of substrings — a kernel runs when its
  # name contains ANY of them (./bench.sh "tak pascal powmod").
  if [ -n "$FILTER" ]; then
    keep=0
    for f in $FILTER; do [[ "$name" == *"$f"* ]] && { keep=1; break; }; done
    [ "$keep" = 0 ] && continue
  fi
  if [[ "$name" == primes ]]; then
    echo "primes tier: $primes_class"
    if [[ "$primes_class" == serial-trial-division ]] && in_field koru-ideal; then
      echo "Koru Ideal: $ideal_source/primes/primes.k (std/field:mark-multiples sieve, outside the trial-division ranking)"
    fi
  elif [[ "$primes_class" != serial-trial-division ]]; then
    continue
  fi
  oracle="$(sed 's/[[:space:]]*$//' "$casedir/expected.txt")"

  declare -A ms=()
  for lang in "${LANGS[@]}"; do
    # Ideal is a named implementation chosen before timing, never a minimum.
    port=$lang
    if [[ "$lang" == koru-ideal ]]; then
      if [[ "$name" != primes || "$primes_class" != serial-trial-division ]]; then
        ms[$lang]="N/A"
        printf '%s\t%s\tnot-run\t\t\tn/a\tno-ideal-entry\n' "$name" "$lang" >> "$ROWS"
        continue
      fi
      port=$ideal_source
    elif [[ "$name" == primes && " $primes_ports " != *" $lang "* ]]; then
      ms[$lang]="EXCLUDED"
      printf '%s\t%s\tnot-run\t\t\tn/a\toutside-%s\n' "$name" "$lang" "$primes_class" >> "$ROWS"
      continue
    fi
    if ! in_field "$lang"; then
      ms[$lang]="NOT-RUN"
      printf '%s\t%s\tnot-run\t\t\tn/a\tnot-built\n' "$name" "$lang" >> "$ROWS"
      continue
    fi
    bin="$TMP/$name.$lang"
    bm="${BM_MODE[$port]:-UNVERIFIED}"; bev="compile-command"; bcmd="${BM_CMD[$port]:-}"
    if build_lang "$port" "$name" "$bin"; then
      # Build-mode gate: zig binaries must PROVE their mode from the binary
      # itself. Failure is loud and the binary is never oracle-checked or
      # timed — an unproven mode is not a slower number, it is no number.
      if [[ "$lang" == koru* ]]; then
        if zig_mode_verify "$bin" "$bm"; then
          bev="binary-inspection:safety-strings=$(zig_safety_hits "$bin")"
        else
          printf '  UNVERIFIED-MODE %-12s %-9s claimed=%s cmd=%s — excluded from timing\n' \
            "$name" "$lang" "$bm" "$bcmd" >&2
          ms[$lang]="UNVER"
          printf '%s\t%s\tunverified\t\t\tUNVERIFIED\tbinary-inspection-failed\n' "$name" "$lang" >> "$ROWS"
          continue
        fi
      fi
      # All four tree ports have the same checksum even if 1199 builds
      # disappear. Check a separate instrumented copy before timing.
      if [[ "$name" == binarytrees && "$lang" == koru* ]]; then
        if ! python3 "$SUITE/check-binarytrees.py" "$lang" "$TMP/kv_${lang}_$name/output_emitted.zig"; then
          ms[$lang]="WORK-FAIL"
          printf '%s\t%s\twork-failed\t\t\t%s\t%s\n' "$name" "$lang" "$bm" "$bev" >> "$ROWS"
          continue
        fi
      fi
      actual="$("$bin" <"$STDIN0" 2>/dev/null | tr -d '[:space:]')"
      if [ "$actual" = "$oracle" ]; then
        clk0="$(mono_now)"
        if hyperfine -N --input "$STDIN0" --warmup "$WARMUP" --min-runs "$MINRUNS" \
             --export-json "$TMP/hf.json" "$bin" >/dev/null 2>&1; then
          clk1="$(mono_now)"
          # Clock sanity (A1a): the monotonic clock must not step backward
          # across the timed window — a stepped clock silently corrupts every
          # sample hyperfine took. A faulted cell is flagged clock-fault and
          # excluded from timing, never averaged. BENCH_FAKE_CLOCK_STEP=1 is
          # the test hook that proves this reject path fires.
          clock_fault=0
          awk -v a="$clk0" -v b="$clk1" 'BEGIN{exit !(b>=a)}' || clock_fault=1
          [ "${BENCH_FAKE_CLOCK_STEP:-0}" = "1" ] && clock_fault=1
          if [ "$clock_fault" = 1 ]; then
            ms[$lang]="CLOCK"
            printf '%s\t%s\tclock-fault\t\t\t%s\t%s\n' "$name" "$lang" "$bm" "$bev" >> "$ROWS"
            continue
          fi
          mean_ms=""; std_ms=""
          # hyperfine 1.x puts mean/stddev at results[0] top level; 2.x nests
          # them under summary.time_wall_clock. Accept either schema.
          read -r mean_ms std_ms < <(python3 -c 'import json,sys; r=json.load(open(sys.argv[1]))["results"][0]; s=r.get("summary",{}).get("time_wall_clock",r); print("%.2f %.2f" % (s["mean"]*1000, s["stddev"]*1000))' "$TMP/hf.json" 2>/dev/null) || true
          if [ -n "${mean_ms:-}" ]; then
            ms[$lang]="$(printf '%.1f' "$mean_ms")"
            printf '%s\t%s\tmeasured\t%s\t%s\t%s\t%s\n' "$name" "$lang" "$mean_ms" "$std_ms" "$bm" "$bev" >> "$ROWS"
          else
            ms[$lang]="hf-err"; printf '%s\t%s\therror\t\t\t%s\t%s\n' "$name" "$lang" "$bm" "$bev" >> "$ROWS"
          fi
        else
          ms[$lang]="hf-err"; printf '%s\t%s\therror\t\t\t%s\t%s\n' "$name" "$lang" "$bm" "$bev" >> "$ROWS"
        fi
      else
        ms[$lang]="WRONG"   # built but wrong answer — excluded from timing
        printf '%s\t%s\twrong\t\t\t%s\t%s\n' "$name" "$lang" "$bm" "$bev" >> "$ROWS"
      fi
    else
      ms[$lang]="—"          # toolchain/source absent or build failed
      printf '%s\t%s\tabsent\t\t\tn/a\tbuild-failed-or-absent\n' "$name" "$lang" >> "$ROWS"
    fi
  done
  printf '%-12s' "$name"
  for lang in "${LANGS[@]}"; do printf ' %10s' "${ms[$lang]:-—}"; done
  printf '\n'
  unset ms
done

echo
echo "Values are mean wall-clock milliseconds (hyperfine -N, warmup $WARMUP, min-runs $MINRUNS) on this machine."
echo "'EXCLUDED' = outside the selected primes tier. Use KORU_BENCH_PRIMES=parallel or sieve with ./bench.sh primes for separate runs."
echo "'—' = toolchain/source absent or build failed · 'WORK-FAIL' = tree work check failed · 'WRONG' = built but failed the oracle (excluded) · 'UNVER' = build mode not proven by binary inspection (excluded, never timed) · 'NOT-RUN' = outside the compiled-contender field (KORU_BENCH_FIELD)."

# Persist the board as a provenance-carrying artifact (results/latest.json).
# Only a FULL run writes it — a filtered run is a partial board and must never
# masquerade as the whole one.
if [ -z "$FILTER" ]; then
  cpu=""; loadavg=""; ncpu=""
  case "$(uname -s)" in
    Darwin)
      cpu="$(sysctl -n machdep.cpu.brand_string 2>/dev/null || true)"
      loadavg="$(sysctl -n vm.loadavg 2>/dev/null | tr -d '{}' | awk '{print $1, $2, $3}')"
      ncpu="$(sysctl -n hw.ncpu 2>/dev/null || true)" ;;
    Linux)
      cpu="$(grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2- | sed 's/^ //' || true)"
      loadavg="$(cut -d' ' -f1-3 /proc/loadavg 2>/dev/null || true)"
      ncpu="$(nproc 2>/dev/null || true)" ;;
  esac
  koru_repo="$(cd "$(dirname "$KORUC")/../.." 2>/dev/null && pwd)"
  koru_commit="$(git -C "$koru_repo" rev-parse --short HEAD 2>/dev/null || echo unknown)"
  koru_dirty="$(git -C "$koru_repo" status --porcelain 2>/dev/null | grep -q . && echo true || echo false)"
  mkdir -p "$ROOT/results/runs"
  # Every full run is archived immutably under results/runs/ — latest.json is
  # the pointer to the newest run, never the only copy. board_class separates
  # publishable quiet-rig boards (bench-on-hetzner.sh exports BOARD_CLASS)
  # from dev-loop workstation runs so the two can never be mistaken.
  ARCHIVE_FILE="$ROOT/results/runs/$(date -u +%Y%m%dT%H%M%SZ)_$(hostname -s)_$(uname -m)_${koru_commit}.json"
  ROWS_FILE="$ROWS" OUT_FILE="$ROOT/results/latest.json" ARCHIVE_FILE="$ARCHIVE_FILE" \
  BOARD_CLASS="${BOARD_CLASS:-local-workstation}" \
  GENERATED_AT="$(date -u +%Y-%m-%dT%H:%M:%SZ)" OS="$(uname -s)" ARCH="$(uname -m)" CPU="$cpu" \
  LOADAVG="$loadavg" NCPU="$ncpu" LOADAVG_START="$MC_LOAD" CPU_FREQ_LIMIT="$MC_FREQ" \
  KORU_COMMIT="$koru_commit" KORU_DIRTY="$koru_dirty" WARMUP="$WARMUP" MINRUNS="$MINRUNS" \
  CC_VERSION="$(cc --version 2>/dev/null | head -1 || echo ABSENT)" \
  GCC_VERSION="$(gcc_ok && gcc --version 2>/dev/null | head -1 || echo ABSENT)" \
  CLANG_VERSION="$(clang_ok && clang --version 2>/dev/null | head -1 || echo ABSENT)" \
  RUSTC_VERSION="$(rustc --version 2>/dev/null || echo ABSENT)" \
  GHC_VERSION="$(ghc --numeric-version 2>/dev/null | sed 's/^/ghc /' || echo ABSENT)" \
  OCAML_VERSION="$(ocamlopt -version 2>/dev/null | sed 's/^/ocamlopt /' || echo ABSENT)" \
  OSPREY_VERSION="$([ -n "$OSPREY" ] && [ -x "$OSPREY" ] && ("$OSPREY" --version 2>/dev/null | head -1 || echo "osprey (version unknown)") || echo ABSENT)" \
  C3C_VERSION="$( (command -v c3c >/dev/null 2>&1 && c3c --version || "$HOME/src/c3/c3c" --version) 2>/dev/null | head -1 || echo ABSENT)" \
  ODIN_VERSION="$( (command -v odin >/dev/null 2>&1 && odin version || "$HOME/src/odin/odin" version) 2>/dev/null | head -1 || echo ABSENT)" \
  BLOOD_VERSION="$( (command -v blood >/dev/null 2>&1 && blood --version || "$HOME/.blood/bin/blood" --version) 2>/dev/null | head -1 || echo ABSENT)" \
  MOJO_VERSION="$(mojo_ok && ("$PIXI" run --manifest-path "$MOJO_MANIFEST" mojo --version 2>/dev/null | head -1 || echo "mojo (version unknown)") || echo ABSENT)" \
  BEND_VERSION="$(bend_version)" \
  LABELS_FILE="$SUITE/comparator-labels.json" \
  python3 - <<'PYEOF'
import hashlib, json, os

rules = json.load(open(os.environ["LABELS_FILE"]))["rules"]
labels = {(k, l): rule for rule in rules for k in rule["kernels"] for l in rule["langs"]}
rows = {}
langs_seen = []
for line in open(os.environ["ROWS_FILE"]):
    parts = line.rstrip("\n").split("\t")
    kernel, lang, status, mean, std, bmode, bev = (parts + [""] * 7)[:7]
    cell = {"status": status}
    if bmode and bmode != "n/a":
        cell["build_mode"] = bmode
    if bev:
        cell["build_evidence"] = bev
    if status == "measured":
        cell["mean_ms"] = float(mean)
        cell["stddev_ms"] = float(std)
    # Comparator honesty labels live on the cells they qualify. A corner-cut
    # reference is still measured, but it is a memory/workload-protocol artifact,
    # not a like-for-like language comparator. The table lives in the suite's
    # comparator-labels.json — bench.sh and scripts/apply-comparator-labels.py
    # both read it, so a label can never drift between emitter and backfill.
    rule = labels.get((kernel, lang))
    if rule:
        cell["comparator_class"] = rule["class"]
        cell["comparator_note"] = rule["note"]
        if "source_port" in rule:
            cell["source_port"] = rule["source_port"]
    if lang == "koru-ideal":
        cell["display_name"] = "Koru Ideal"
        cell["ranking_eligible"] = False
    rows.setdefault(kernel, {})[lang] = cell
    if lang not in langs_seen:
        langs_seen.append(lang)

if os.environ.get("BOARD_CLASS") == "quiet-rig":
    discipline = "MEASURED on the dedicated-vCPU benchmark rig named above under BOARD_CLASS=quiet-rig, with no intentional co-run workload; machine.load_avg is the 1/5/15-min load at persist time and includes the benchmark/build workload itself. Read every number as a same-machine, same-protocol measurement under the recorded toolchains. Wrong-answer binaries are excluded from timing. Absent toolchains are reported absent, never estimated. No cross-language claim leaves this board unless re-verified under the target's exact rules."
else:
    discipline = "MEASURED on the shared developer workstation named above, under live load (see machine.load_avg — the 1/5/15-min load average at run time) — NOT a quiesced benchmark rig. Read every number as a same-machine, same-protocol ballpark, not a precise cross-language ranking: run-to-run jitter on a loaded box routinely exceeds the gaps between the compiled languages. Wrong-answer binaries are excluded from timing. Absent toolchains are reported absent, never estimated. No cross-language claim leaves this board unless re-verified under the target's exact rules."

out = {
    "suite": "osprey-compute-kernels",
    "board_class": os.environ.get("BOARD_CLASS", "local-workstation"),
    "generated_at": os.environ["GENERATED_AT"],
    "machine": {
        "os": os.environ["OS"], "arch": os.environ["ARCH"], "cpu": os.environ["CPU"],
        "load_avg": os.environ.get("LOADAVG", "").strip(),   # 1/5/15-min load at persist time
        "load_avg_start": os.environ.get("LOADAVG_START", "").strip(),  # at run start (A1a)
        "cpu_freq_limit": os.environ.get("CPU_FREQ_LIMIT", "").strip(), # throttle signal or 'unavailable'
        "clock_check": "monotonic bracket around every hyperfine window; backward step => status=clock-fault, excluded from timing",
        "ncpu": int(os.environ["NCPU"]) if os.environ.get("NCPU", "").strip().isdigit() else None,
        # "Same machine" has to be answerable from the artifact alone: a stable
        # id over the hardware tuple, never the hostname (which rotates on the
        # provisioner) and never a human label. Two boards with the same id may
        # still not be comparable (load, kernel, firmware), but two boards with
        # different ids are provably NOT the same machine.
        "id": hashlib.sha256(
            "|".join([os.environ["OS"], os.environ["ARCH"], os.environ["CPU"],
                      os.environ.get("NCPU", "").strip()]).encode()
        ).hexdigest()[:12],
    },
    "koru": {"commit": os.environ["KORU_COMMIT"], "dirty": os.environ["KORU_DIRTY"] == "true"},
    "protocol": {
        "tool": "hyperfine -N",
        "primes": "serial-trial-division",
        "warmup": int(os.environ["WARMUP"]),
        "min_runs": int(os.environ["MINRUNS"]),
        "build_mode_policy": "every timed binary carries build_mode (the mode the harness passed at compile time) + build_evidence. zig/koru binaries are proven by binary inspection — safety-check panic strings must be absent for ReleaseFast/Small, present for Debug/ReleaseSafe; a binary that cannot prove its mode is status=unverified, excluded from all numbers, and logged UNVERIFIED-MODE. other toolchains carry single-hop compile-command provenance (the harness invoked the compiler directly this run; no hidden default layer).",
        "flags": {
            "koru": "koruc build (ReleaseFast)",
            "koru-arena": "koruc build (ReleaseFast) — reusable grid with child indices",
            "koru-hoist": "koruc build (ReleaseFast) — invariant prefix, one tree",
            "koru-ideal": "koruc build (ReleaseFast) — separately reported idiomatic alternative",
            "koru-expert": "koruc build (ReleaseFast) — primes uses one odds-only std/field:mark-multiples sieve below 200000",
            "koru-aos": "koruc build (ReleaseFast) — array-of-structs layout variant",
            "koru-soa": "koruc build (ReleaseFast) — struct-of-arrays layout variant",
            "koru-fold": "koruc build (ReleaseFast) — flat fold/identity port",
            "koru-par": "koruc build (ReleaseFast) — [parallel]-annotated port (fold split / fork-join)",
            "c": "cc -O2",
            "cgcc3": "gcc -O3 (real GCC only — ABSENT when gcc is clang)",
            "cclang": "clang -O3",
            "rust": "rustc -C opt-level=3 -C overflow-checks=off",
            "haskell": "ghc -O2",
            "ocaml": "ocamlopt -O3 -unsafe",
            "osprey": "osprey --compile (release)",
            "cmap": "cc -O2 (hand-rolled string map — like-for-like wordfreq comparator)",
            "carena": "cc -O2 (allocate-once arena — like-for-like binarytrees comparator)",
            "c3": "c3c compile -O5",
            "odin": "odin build -o:speed",
            "blood": "blood build --release",
            "mojo": "mojo build (default -O3)",
            "bend": "bend build → native via clang (BendRT)",
            "bend-par": "bend build → native via clang — parallel-fork variant",
            "bend-idiomatic": "bend build → native via clang — idiomatic rewritten variant",
            "cexpert": "cc -O3 — non-vendored expert comparator",
        },
    },
    "toolchains": {
        "c": os.environ["CC_VERSION"],
        "cgcc3": os.environ["GCC_VERSION"],
        "cclang": os.environ["CLANG_VERSION"],
        "rust": os.environ["RUSTC_VERSION"],
        "haskell": os.environ["GHC_VERSION"],
        "ocaml": os.environ["OCAML_VERSION"],
        "osprey": os.environ["OSPREY_VERSION"],
        "cmap": os.environ["CC_VERSION"],
        "carena": os.environ["CC_VERSION"],
        "c3": os.environ["C3C_VERSION"],
        "odin": os.environ["ODIN_VERSION"],
        "blood": os.environ["BLOOD_VERSION"],
        "mojo": os.environ["MOJO_VERSION"],
        "bend": os.environ["BEND_VERSION"],
        "bend-idiomatic": os.environ["BEND_VERSION"],
        "cexpert": "cc",
        "bend-par": os.environ["BEND_VERSION"],
    },
    "discipline": discipline,
    "langs": langs_seen,
    "kernels": rows,
}
# The pointer must name the immutable file it was copied from, so a board on
# the website can always be traced to the run that produced it — and a
# pointer with no archive is visible as such rather than assumed.
archive = os.environ.get("ARCHIVE_FILE")
if archive:
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(os.environ["OUT_FILE"])))
    out["source_run"] = os.path.relpath(archive, repo_root)
else:
    out["source_run"] = None
payload = json.dumps(out, indent=2) + "\n"
with open(os.environ["OUT_FILE"], "w") as f:
    f.write(payload)
if archive:
    os.makedirs(os.path.dirname(archive), exist_ok=True)
    with open(archive, "w") as f:
        f.write(payload)
print(f"\nBoard persisted: {os.environ['OUT_FILE']}")
if archive:
    print(f"Board archived:  {archive}")
PYEOF
fi

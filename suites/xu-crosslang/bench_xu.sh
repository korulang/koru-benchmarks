#!/usr/bin/env bash
# xu-crosslang perf board — Koru vs the XU suite's own C/Rust references.
#
# Same discipline as ../bench.sh (osprey suite):
#   * correctness gate first — a binary whose stdout != expected.txt is
#     WRONG and never timed (a wrong answer is not a result);
#   * koru binaries must PROVE ReleaseFast by binary inspection (safety
#     panic strings absent) before they are timed;
#   * hyperfine -N --warmup 3 --min-runs 10, whole-program wall time;
#   * peers: clang -O3 and rustc -C opt-level=3 -C overflow-checks=off,
#     built from reference/<bench>.{c,rs} — the suite's own ports.
#
# Usage: ./bench_xu.sh [name-filter]
set -uo pipefail

SUITE="$(cd "$(dirname "$0")" && pwd)"
KORUC="${KORUC:-$SUITE/../../../koru/zig-out/bin/koruc}"
WARMUP="${KORU_BENCH_WARMUP:-3}"
MINRUNS="${KORU_BENCH_MINRUNS:-10}"
FILTER="${1:-}"

command -v hyperfine >/dev/null 2>&1 || { echo "hyperfine not installed." >&2; exit 2; }
[ -x "$KORUC" ] || { echo "koruc not found at $KORUC" >&2; exit 2; }
have() { command -v "$1" >/dev/null 2>&1; }
clang_ok() { have clang && clang --version 2>/dev/null | grep -qi clang; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
STDIN0="$TMP/mode0"; printf '0\n' > "$STDIN0"
ROWS="$TMP/rows.tsv"; : > "$ROWS"

declare -A ms=()

zig_safety_hits() { grep -aoE 'index out of bounds|integer overflow|reached unreachable code' "$1" 2>/dev/null | wc -l | tr -d ' '; }
zig_mode_verify() {
  local bin="$1" hits
  [ -f "$bin" ] && [ -r "$bin" ] || return 1
  hits="$(zig_safety_hits "$bin")"
  [ "$hits" = "0" ]
}

bench_timeout() {  # <bench> -> compile cap seconds (per-bench override, else env/default)
  local b="$1" t="${KORU_BENCH_BUILD_TIMEOUT:-300}"
  if [ -n "${KORU_BENCH_TIMEOUT_FILE:-}" ] && [ -f "$KORU_BENCH_TIMEOUT_FILE" ]; then
    t="$(awk -F '\t' -v b="$b" '$1==b {print $2; exit}' "$KORU_BENCH_TIMEOUT_FILE")"
    t="${t:-300}"
  fi
  echo "$t"
}

build_koru() {  # <bench> <out> <compile-timeout-s>
  local bench="$1" out="$2" cto="${3:-300}" kdir="$SUITE/koru/$1" ksrc="" w args="" rc attempt
  for ext in k kz; do [ -f "$kdir/$bench.$ext" ] && ksrc="$bench.$ext"; done
  [ -n "$ksrc" ] || return 1
  if [ -n "${KORU_BENCH_ARGS_FILE:-}" ] && [ -f "$KORU_BENCH_ARGS_FILE" ]; then
    args="$(awk -F '\t' -v b="$bench" '$1==b {print $2; exit}' "$KORU_BENCH_ARGS_FILE")"
  fi
  w="$TMP/k_$bench"; rm -rf "$w"; mkdir -p "$w"; cp "$kdir/$ksrc" "$w/"
  for attempt in 1 2; do
    ( cd "$w" && timeout "$cto" "$KORUC" build --release=fast $args "$ksrc" >/dev/null 2>&1 )
    rc=$?
    [ "$rc" -eq 124 ] && return 2
    [ "$rc" -eq 0 ] && [ -x "$w/a.out" ] && { mv -f "$w/a.out" "$out"; return 0; }
  done
  return 1
}
build_c()     { clang_ok && [ -f "$SUITE/reference/$1.c" ]   && clang -O3 -o "$2" "$SUITE/reference/$1.c" 2>/dev/null; }
build_rust()  { have rustc && [ -f "$SUITE/reference/$1.rs" ] && rustc -C opt-level=3 -C overflow-checks=off -o "$2" "$SUITE/reference/$1.rs" 2>/dev/null; }

time_oracle() {  # <lang> <bench> <bin> <oracle>
  local lang="$1" bench="$2" bin="$3" oracle="$4" actual mean_ms std_ms rc
  actual="$(timeout "${KORU_BENCH_ORACLE_TIMEOUT:-120}" "$bin" <"$STDIN0" 2>/dev/null | tr -d '[:space:]')" && rc=0 || rc=$?
  if [ "$rc" -eq 124 ]; then ms[$lang]="TIMEOUT"; printf '%s\t%s\ttimeout\t\t\toracle-run>%ss\n' "$bench" "$lang" "${KORU_BENCH_ORACLE_TIMEOUT:-120}" >> "$ROWS"; return; fi
  if [ "$actual" != "$oracle" ]; then ms[$lang]="WRONG"; printf '%s\t%s\twrong\t\t\t%s\n' "$bench" "$lang" "$oracle" >> "$ROWS"; return; fi
  if timeout "${KORU_BENCH_HF_TIMEOUT:-600}" hyperfine -N --input "$STDIN0" --warmup "$WARMUP" --min-runs "$MINRUNS" \
       --export-json "$TMP/hf_$lang.json" "$bin" >/dev/null 2>&1; then
    read -r mean_ms std_ms < <(python3 -c 'import json,sys; s=json.load(open(sys.argv[1]))["results"][0]["summary"]["time_wall_clock"]; print("%.2f %.2f" % (s["mean"]*1000, s["stddev"]*1000))' "$TMP/hf_$lang.json" 2>/dev/null) || true
    if [ -n "${mean_ms:-}" ]; then
      ms[$lang]="$(printf '%.1f' "$mean_ms")"
      printf '%s\t%s\tmeasured\t%s\t%s\n' "$bench" "$lang" "$mean_ms" "$std_ms" >> "$ROWS"
    else ms[$lang]="hf-err"; printf '%s\t%s\thf-err\t\t\tno-summary\n' "$bench" "$lang" >> "$ROWS"; fi
  else
    rc=$?
    if [ "$rc" -eq 124 ]; then ms[$lang]="TIMEOUT"; printf '%s\t%s\ttimeout\t\t\thyperfine>%ss\n' "$bench" "$lang" "${KORU_BENCH_HF_TIMEOUT:-600}" >> "$ROWS";
    else ms[$lang]="hf-err"; printf '%s\t%s\thf-err\t\t\thyperfine-failed\n' "$bench" "$lang" >> "$ROWS"; fi
  fi
}

echo "Machine: $(uname -sm) · koruc: $KORUC"
echo "Toolchains: koru=present  clang=$(clang_ok && echo present || echo ABSENT)  rust=$(have rustc && echo present || echo ABSENT)"
echo
printf '%-22s %10s %10s %10s\n' bench koru clang rust
printf '%-22s %10s %10s %10s\n' '----------------------' '----------' '----------' '----------'

for kdir in "$SUITE"/koru/*/; do
  bench="$(basename "$kdir")"
  [ -n "$FILTER" ] && [[ "$bench" != *"$FILTER"* ]] && continue
  if [ -n "${KORU_BENCH_SKIP_FILE:-}" ] && [ -f "$KORU_BENCH_SKIP_FILE" ] && grep -qxF "$bench" "$KORU_BENCH_SKIP_FILE"; then
    printf '%-22s %10s\n' "$bench" "(benchable=false)"
    continue
  fi
  exp="$kdir/expected.txt"
  [ -f "$exp" ] || { printf '%-22s %10s\n' "$bench" "(no oracle)"; continue; }
  oracle="$(sed 's/[[:space:]]*$//' "$exp" | tr -d '[:space:]')"

  bin="$TMP/$bench.koru"
  cto="$(bench_timeout "$bench")"
  if build_koru "$bench" "$bin" "$cto"; then
    if zig_mode_verify "$bin"; then time_oracle koru "$bench" "$bin" "$oracle";
    else ms[koru]="UNVER"; printf '%s\t%s\tunverified\t\t\tbinary-inspection-failed\n' "$bench" koru >> "$ROWS"; fi
  else
    brc=$?
    if [ "$brc" -eq 2 ]; then ms[koru]="TIMEOUT"; printf '%s\t%s\ttimeout\t\t\tcompile>%ss\n' "$bench" koru "$cto" >> "$ROWS";
    else ms[koru]="—"; printf '%s\t%s\tabsent\t\t\tbuild-failed-or-absent\n' "$bench" koru >> "$ROWS"; fi
  fi

  for lang in c rust; do
    case $lang in
      c)    build_c "$bench" "$TMP/$bench.c" ;;
      rust) build_rust "$bench" "$TMP/$bench.rust" ;;
    esac
    b="$TMP/$bench.$lang"
    if [ -x "$b" ]; then time_oracle "$lang" "$bench" "$b" "$oracle";
    else ms[$lang]="—"; printf '%s\t%s\tabsent\t\t\tno-source-or-toolchain\n' "$bench" "$lang" >> "$ROWS"; fi
  done

  printf '%-22s %10s %10s %10s\n' "$bench" "${ms[koru]:-—}" "${ms[c]:-—}" "${ms[rust]:-—}"
  for k in koru c rust; do unset "ms[$k]"; done
done

echo
echo "ms = mean wall-clock ms (hyperfine -N, warmup $WARMUP, min-runs $MINRUNS)."
echo "WRONG = built but failed oracle (excluded) · UNVER = ReleaseFast not proven · TIMEOUT = killed by cap · — = absent/build-failed."
if [ -n "${KORU_BENCH_ROWS_OUT:-}" ]; then cp "$ROWS" "$KORU_BENCH_ROWS_OUT"; fi
echo "Rows: $ROWS"

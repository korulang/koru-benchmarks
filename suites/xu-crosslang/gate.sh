#!/usr/bin/env bash
# xu-crosslang measurement gate — pin koru, run the board, flag deltas.
#
#   ./gate.sh [name-filter]
#
# Verdicts: GREEN (clean) · REVIEW (deltas/geomean/measurement gaps) ·
# AUDIT (unmarked >4x ratios) · BLOCK (missing/WRONG/UNVER/>300s compile).
# Exit 0 unless BLOCK or infrastructure failure. Judgment stays human.
set -uo pipefail

SUITE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$SUITE/../.." && pwd)"
KORU_REPO="${KORU_REPO:-$(cd "$REPO/.." && pwd)/koru}"
KORU_COMMIT="${KORU_COMMIT:-HEAD}"
BUILD_TIMEOUT="${KORU_BENCH_BUILD_TIMEOUT:-300}"
COMPILER_TIMEOUT="${KORU_COMPILER_BUILD_TIMEOUT:-600}"
FILTER="${1:-${KORU_BENCH_FILTER:-}}"
OUT="$REPO/results/gate"
BOARDS="$OUT/boards"
BASELINE="$OUT/baseline.tsv"
mkdir -p "$BOARDS"

TS="$(date -u +%Y%m%dT%H%M%SZ)"
SHORT="$(git -C "$KORU_REPO" rev-parse --short "$KORU_COMMIT" 2>/dev/null || echo unknown)"
BOARD="$BOARDS/board-$TS-$SHORT"
WT="${TMPDIR:-/tmp}/koru-gate-$TS-$SHORT"
ARGS="$BOARD.args.tsv"
SKIP="$BOARD.skip"
TMO="$BOARD.timeouts"
LOG="$BOARD.log"
TSV="$BOARD.tsv"
ROWS="$BOARD.rows.tsv"
REPORT="$BOARD.report"
VERDICT="$BOARD.verdict"

cleanup() { git -C "$KORU_REPO" worktree remove --force "$WT" >/dev/null 2>&1 || true; }
trap cleanup EXIT

# 1. Pin the compiler and build it in a detached worktree.
git -C "$KORU_REPO" worktree add --detach "$WT" "$KORU_COMMIT" >/dev/null || { echo "gate: cannot worktree $KORU_COMMIT" >&2; exit 2; }
( cd "$WT" && timeout "$COMPILER_TIMEOUT" zig build ) >"$BOARD.build.log" 2>&1 || { echo "gate: koru build failed/timeout at $KORU_COMMIT (see $BOARD.build.log)" >&2; exit 2; }
KORUC="$WT/zig-out/bin/koruc"
[ -x "$KORUC" ] || { echo "gate: koruc missing at $KORUC" >&2; exit 2; }

# 2. Per-bench koru build args (e.g. aes192_decrypt mem budget) from cases.json.
python3 - "$SUITE/cases.json" "$ARGS" "$SKIP" "$TMO" <<'PY'
import json,sys
D=json.load(open(sys.argv[1])); out=open(sys.argv[2],'w'); skip=open(sys.argv[3],'w'); tmo=open(sys.argv[4],'w')
for k,v in D.items():
    if k=='_meta' or not isinstance(v,dict) or v.get('status')!='wired': continue
    a=v.get('koru_args')
    if a: out.write(f"{k}\t{a}\n")
    if v.get('benchable') is False: skip.write(k+'\n')
    t=v.get('koru_build_timeout')
    if t: tmo.write(f"{k}\t{t}\n")
out.close(); skip.close(); tmo.close()
PY

# 3. Run the board. bench_xu preserves rows.tsv via KORU_BENCH_ROWS_OUT.
if [ -n "$FILTER" ]; then
  KORUC="$KORUC" KORU_BENCH_ROWS_OUT="$ROWS" KORU_BENCH_ARGS_FILE="$ARGS" KORU_BENCH_SKIP_FILE="$SKIP" KORU_BENCH_TIMEOUT_FILE="$TMO" KORU_BENCH_BUILD_TIMEOUT="$BUILD_TIMEOUT" \
    bash "$SUITE/bench_xu.sh" "$FILTER" >"$LOG" 2>&1
else
  KORUC="$KORUC" KORU_BENCH_ROWS_OUT="$ROWS" KORU_BENCH_ARGS_FILE="$ARGS" KORU_BENCH_SKIP_FILE="$SKIP" KORU_BENCH_TIMEOUT_FILE="$TMO" KORU_BENCH_BUILD_TIMEOUT="$BUILD_TIMEOUT" \
    bash "$SUITE/bench_xu.sh" >"$LOG" 2>&1
fi

# 4. Parse + threshold. Python writes TSV/report/verdict; bash owns baseline.
CASES_JSON="$SUITE/cases.json" BOARD_LOG="$LOG" ROWS_TSV="$ROWS" BOARD_TSV="$TSV" \
BASELINE_TSV="$BASELINE" REPORT_FILE="$REPORT" VERDICT_FILE="$VERDICT" GATE_FILTER="$FILTER" python3 - <<'PY'
import json,os,re,math,sys
cases=json.load(open(os.environ['CASES_JSON']))
wired={k:v for k,v in cases.items() if k!='_meta' and isinstance(v,dict) and v.get('status')=='wired'}
filt=os.environ.get('GATE_FILTER','')
if filt: wired={k:v for k,v in wired.items() if filt in k}
benchable={k for k,v in wired.items() if v.get('benchable') is not False}
marked={k for k,v in wired.items() if v.get('audit') or v.get('collapse_audit')}

# rows.tsv: bench lang status mean std reason (variable tail)
status={}
try:
    for line in open(os.environ['ROWS_TSV']):
        p=line.rstrip('\n').split('\t')
        if len(p)>=3: status[(p[0],p[1])]=(p[2], p[5] if len(p)>5 else '')
except FileNotFoundError: pass

# board.log table: bench koru clang rust
raw={}
for line in open(os.environ['BOARD_LOG'],errors='replace'):
    t=line.split()
    if len(t)>=4 and t[0] in wired: raw[t[0]]=t[1:4]

def num(x):
    try: return float(x)
    except Exception: return None

base={}
if os.path.exists(os.environ['BASELINE_TSV']):
    for line in open(os.environ['BASELINE_TSV']):
        p=line.rstrip('\n').split('\t')
        if len(p)>=5 and p[0] in wired: base[p[0]]={'koru':num(p[1]),'ratio':num(p[4])}

rows=[]; blocks=[]; reviews=[]; audits=[]
for b in sorted(wired):
    v=wired[b]; bench=v.get('benchable') is not False
    toks=raw.get(b,['—','—','—'])
    koru,clang,rust=(toks+['—','—','—'])[:3]
    km,cm,rm=num(koru),num(clang),num(rust)
    peers=[x for x in (cm,rm) if x is not None]
    ratio=(km/min(peers)) if km is not None and peers else None
    st,reason=status.get((b,'koru'),('', ''))
    flags=[]
    if not bench:
        rows.append((b,koru,clang,rust,'',0,1,'benchable=false'))
        continue
    if b not in raw: flags.append('BLOCK:missing-row')
    if st=='wrong' or koru=='WRONG': flags.append('BLOCK:oracle-mismatch')
    elif st=='unverified' or koru=='UNVER': flags.append('BLOCK:unverified-releasefast')
    elif st=='absent' or koru=='—': flags.append('BLOCK:missing-or-build-failed')
    elif st=='timeout' and reason.startswith('compile>'): flags.append('BLOCK:compile>300s')
    elif st in ('timeout','hf-err') or koru in ('TIMEOUT','hf-err'): flags.append('REVIEW:koru-unmeasured')
    for lang,tok,s in (('clang',clang,status.get((b,'c'),('',''))),('rust',rust,status.get((b,'rust'),('','')))):
        if tok in ('WRONG','UNVER'): flags.append(f'REVIEW:{lang}-{tok.lower()}')
    # delta vs baseline on koru ms
    if km is not None and b in base and base[b]['koru']:
        d=(km-base[b]['koru'])/base[b]['koru']
        if abs(d)>0.25: flags.append(f'REVIEW:delta-{d*100:+.0f}%')
    # ratio audit flag
    if ratio is not None and b not in marked and (ratio>4 or ratio<0.25):
        flags.append('AUDIT-FLAG:unmarked-ratio')
    for f in flags:
        (blocks if f.startswith('BLOCK') else reviews if f.startswith('REVIEW') else audits).append((b,f))
    rows.append((b,koru,clang,rust,'' if ratio is None else f'{ratio:.3f}',1,1 if b in marked else 0,','.join(flags)))

# benchable geomean of koru/min(peer) vs baseline
cur={b:float(r[4]) for r in rows if r[5] and r[4]}
old={b:v['ratio'] for b,v in base.items() if v['ratio'] and b in cur}
common=[b for b in cur if b in old]
if common:
    g=lambda xs: math.exp(sum(math.log(x) for x in xs)/len(xs))
    gc,gb=g([cur[b] for b in common]),g([old[b] for b in common])
    if gb and gc/gb>1.03: reviews.append(('(geomean)',f'REVIEW:geomean-ratio +{(gc/gb-1)*100:.1f}%'))

verdict='BLOCK' if blocks else ('REVIEW' if reviews else ('AUDIT' if audits else 'GREEN'))
with open(os.environ['BOARD_TSV'],'w') as f:
    f.write('bench\tkoru\tclang\trust\tratio\tbenchable\tmarked\tflags\n')
    for r in rows: f.write('\t'.join(map(str,r))+'\n')
with open(os.environ['VERDICT_FILE'],'w') as f: f.write(verdict+'\n')
with open(os.environ['REPORT_FILE'],'w') as f:
    f.write(f'verdict={verdict} benches={len(rows)} benchable={len(benchable)} blocks={len(blocks)} reviews={len(reviews)} audits={len(audits)}\n')
    for sec,items in (('BLOCK',blocks),('REVIEW',reviews),('AUDIT-FLAG',audits)):
        for b,fl in items: f.write(f'{sec}\t{b}\t{fl}\n')
print(open(os.environ['REPORT_FILE']).read(),end='')
PY

verdict="$(cat "$VERDICT" 2>/dev/null || echo BLOCK)"
echo "gate: verdict=$verdict board=$TSV report=$REPORT log=$LOG"
if [ "$verdict" = "BLOCK" ]; then exit 1; fi
if [ -z "$FILTER" ]; then cp "$TSV" "$BASELINE"; echo "gate: baseline updated -> $BASELINE"; fi

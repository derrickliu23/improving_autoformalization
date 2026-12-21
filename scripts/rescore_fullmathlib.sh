#!/bin/zsh
# Rescore saved runs with BEq+ and GTED under `import Mathlib` (see src/autoformal/eval/rescore_fullmathlib.py).
# No model calls. Writes only new files: <run>/eval_fullmathlib.jsonl and results/analysis_eval80_fullmathlib/.
#   scripts/rescore_fullmathlib.sh                      the two Sonnet 4.6 runs (default)
#   scripts/rescore_fullmathlib.sh eval80_qwen_refine   any runs, by directory name under results/
# Resumable: rerun to continue. Keep the machine awake: caffeinate -i -s scripts/rescore_fullmathlib.sh
cd "$(dirname "$0")/.."
PY=.venv/bin/python
LOGS=results/logs; mkdir -p $LOGS
if (( $# )); then RUNS=("$@"); else RUNS=(eval80_sonnet46_zeroshot eval80_sonnet46_refine); fi

[[ -f results/analysis_eval80_fullmathlib/reference_check.json ]] || \
  $PY -m autoformal.eval.rescore_fullmathlib check-refs > $LOGS/rescore_check_refs.log 2>&1 || exit 1

for r in $RUNS; do
  $PY -m autoformal.eval.rescore_fullmathlib score results/$r > $LOGS/rescore_$r.log 2>&1 &
done
wait
$PY -m autoformal.eval.rescore_fullmathlib compare ${RUNS/#/results/}

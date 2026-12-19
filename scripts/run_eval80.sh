#!/bin/zsh
# The 80-problem evaluation: three models x {zero-shot without docs, refinement with docs}, then BEq+/GTED and the analysis.
#   scripts/run_eval80.sh gen       model calls (six runs in parallel; resumable: rerun to continue)
#   scripts/run_eval80.sh score     BEq+ and GTED on every run (two chains in parallel; resumable)
#   scripts/run_eval80.sh analyze   tables and plots into results/analysis_eval80
#   scripts/run_eval80.sh all       gen, score, analyze (default)
# Logs go to results/logs/. Run from anywhere. Keep the machine awake: caffeinate -i -s scripts/run_eval80.sh all
cd "$(dirname "$0")/.."
SET=configs/indimathbench_eval80_answerfree.json
Q=qwen.qwen3-235b-a22b-2507-v1:0     # non-thinking Instruct-2507
D=deepseek.v3.2                      # thinking: --reasoning-effort high
G=zai.glm-5                          # thinking: --reasoning-effort high (GLM 5.4 is not enabled for this account)
LOGS=results/logs; mkdir -p $LOGS
PY=.venv/bin/python

gen() {
  run() { name=$1; shift; $PY -m autoformal.run --region us-east-2 --problem-set $SET --run-dir results/$name "$@" > $LOGS/$name.log 2>&1 & }
  run eval80_qwen_zeroshot     --model $Q --max-rounds 0
  run eval80_qwen_refine       --model $Q --max-rounds 6 --context-dir docs/context
  run eval80_deepseek_zeroshot --model $D --max-rounds 0 --reasoning-effort high --max-tokens 32000
  run eval80_deepseek_refine   --model $D --max-rounds 6 --context-dir docs/context --reasoning-effort high --max-tokens 32000
  run eval80_glm_zeroshot      --model $G --max-rounds 0 --reasoning-effort high --max-tokens 32000
  run eval80_glm_refine        --model $G --max-rounds 6 --context-dir docs/context --reasoning-effort high --max-tokens 32000
  wait
}

score() {
  chain() { for n in "$@"; do $PY -m autoformal.eval.run_eval results/eval80_$n > $LOGS/score_$n.log 2>&1; done }
  chain deepseek_refine qwen_zeroshot glm_zeroshot &
  chain glm_refine qwen_refine deepseek_zeroshot &
  wait
}

analyze() { $PY -m autoformal.eval.analyze --out results/analysis_eval80 > $LOGS/analyze.log 2>&1; }

case "${1:-all}" in
  gen) gen ;; score) score ;; analyze) analyze ;;
  all) gen; score; analyze ;;
  *) echo "usage: $0 [gen|score|analyze|all]"; exit 1 ;;
esac

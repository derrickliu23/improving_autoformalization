#!/bin/zsh
# The 80-problem evaluation for Claude Sonnet 4.6 (Amazon Bedrock by default), in the same two settings as
# run_eval80.sh (zero-shot without docs; refinement with docs), then BEq+/GTED and an analysis that puts it
# next to the Qwen/DeepSeek/GLM-5 runs.
#   scripts/run_eval80_claude.sh gen       model calls (both runs in parallel; resumable: rerun to continue)
#   scripts/run_eval80_claude.sh score     BEq+ and GTED on both runs (resumable)
#   scripts/run_eval80_claude.sh analyze   tables and plots into results/analysis_eval80_claude
#   scripts/run_eval80_claude.sh all       gen, score, analyze (default)
# Auth: AWS_BEARER_TOKEN_BEDROCK (or normal AWS credentials); region from AWS_REGION, default us-east-1.
# To use the Anthropic API instead: SONNET_MODEL=claude-sonnet-4-6 and ANTHROPIC_API_KEY. Logs go to results/logs/.
# Thinking: like DeepSeek V3.2 and GLM-5 in run_eval80.sh, Sonnet runs with thinking at effort high and 32000 max tokens.
cd "$(dirname "$0")/.."
SET=configs/indimathbench_eval80.json
S=${SONNET_MODEL:-us.anthropic.claude-sonnet-4-6}
REGION=${AWS_REGION:-us-east-1}
LOGS=results/logs; mkdir -p $LOGS
PY=.venv/bin/python

gen() {
  run() { name=$1; shift; $PY -m autoformal.run --region $REGION --problem-set $SET --run-dir results/$name "$@" > $LOGS/$name.log 2>&1 & }
  run eval80_sonnet46_zeroshot --model $S --max-rounds 0 --reasoning-effort high --max-tokens 32000
  run eval80_sonnet46_refine   --model $S --max-rounds 6 --context-dir docs/context --reasoning-effort high --max-tokens 32000
  wait
}

score() {
  $PY -m autoformal.eval.run_eval results/eval80_sonnet46_zeroshot > $LOGS/score_sonnet46_zeroshot.log 2>&1 &
  $PY -m autoformal.eval.run_eval results/eval80_sonnet46_refine   > $LOGS/score_sonnet46_refine.log 2>&1 &
  wait
}

analyze() {
  $PY -m autoformal.eval.analyze --out results/analysis_eval80_claude \
    --run "Qwen zero-shot=eval80_qwen_zeroshot" --run "Qwen refine=eval80_qwen_refine" \
    --run "DeepSeek zero-shot=eval80_deepseek_zeroshot" --run "DeepSeek refine=eval80_deepseek_refine" \
    --run "GLM-5 zero-shot=eval80_glm_zeroshot" --run "GLM-5 refine=eval80_glm_refine" \
    --run "Sonnet 4.6 zero-shot=eval80_sonnet46_zeroshot" --run "Sonnet 4.6 refine=eval80_sonnet46_refine" \
    > $LOGS/analyze_claude.log 2>&1
}

case "${1:-all}" in
  gen) gen ;; score) score ;; analyze) analyze ;;
  all) gen; score; analyze ;;
  *) echo "usage: $0 [gen|score|analyze|all]"; exit 1 ;;
esac

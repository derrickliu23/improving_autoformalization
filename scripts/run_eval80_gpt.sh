#!/bin/zsh
# The 80-problem evaluation for an OpenAI GPT-5.6 model on Amazon Bedrock (Luna by default), in the same two settings as
# run_eval80.sh (zero-shot without docs; refinement with docs), then BEq+/GTED and an analysis that puts it
# next to the Qwen/DeepSeek/GLM-5/Sonnet 4.6 runs. Another model: GPT=terra (or sol) scripts/run_eval80_gpt.sh ...
#   scripts/run_eval80_gpt.sh gen       model calls (both runs in parallel; resumable: rerun to continue)
#   scripts/run_eval80_gpt.sh score     BEq+ and GTED on both runs (resumable)
#   scripts/run_eval80_gpt.sh analyze   tables and plots into results/analysis_eval80_all
#   scripts/run_eval80_gpt.sh all       gen, score, analyze (default)
# Auth: AWS_BEARER_TOKEN_BEDROCK (or normal AWS credentials); region from AWS_REGION, default us-east-1.
# Model id: us.openai.gpt-5.6-$GPT (override the whole id with GPT_MODEL); runs go to results/eval80_gpt56$GPT_*.
# Thinking: --reasoning-effort high and 32000 max tokens, as for DeepSeek V3.2, GLM-5 and Sonnet 4.6.
# Cost cap: each run stops before its next problem once its estimate passes its budget (zero-shot $10 +
# refine $20 = $30), at PRICE_IN/PRICE_OUT USD per million tokens (defaults: Luna 0.22 / 1.32, Terra 2.20 / 13.20,
# from third-party listings; check the Bedrock pricing page). A problem in progress finishes, so a run can go slightly over.
cd "$(dirname "$0")/.."
SET=configs/indimathbench_eval80.json
GPT=${GPT:-luna}
M=${GPT_MODEL:-us.openai.gpt-5.6-$GPT}
TAG=gpt56$GPT
LABEL="GPT-5.6 ${(C)GPT}"
REGION=${AWS_REGION:-us-east-1}
case $GPT in luna) DIN=0.22 DOUT=1.32 ;; terra) DIN=2.20 DOUT=13.20 ;; *) DIN= DOUT= ;; esac
PRICE=(${PRICE_IN:-$DIN} ${PRICE_OUT:-$DOUT})
if [[ ${#PRICE} -ne 2 ]]; then echo "set PRICE_IN and PRICE_OUT for $GPT"; exit 1; fi
LOGS=results/logs; mkdir -p $LOGS
PY=.venv/bin/python

gen() {
  run() { name=$1; shift; $PY -m autoformal.run --region $REGION --problem-set $SET --run-dir results/$name --price $PRICE "$@" > $LOGS/$name.log 2>&1 & }
  run eval80_${TAG}_zeroshot --model $M --max-rounds 0 --reasoning-effort high --max-tokens 32000 --budget-usd 10
  run eval80_${TAG}_refine   --model $M --max-rounds 6 --context-dir docs/context --reasoning-effort high --max-tokens 32000 --budget-usd 20
  wait
}

score() {
  $PY -m autoformal.eval.run_eval results/eval80_${TAG}_zeroshot > $LOGS/score_${TAG}_zeroshot.log 2>&1 &
  $PY -m autoformal.eval.run_eval results/eval80_${TAG}_refine   > $LOGS/score_${TAG}_refine.log 2>&1 &
  wait
}

analyze() {
  $PY -m autoformal.eval.analyze --out results/analysis_eval80_all \
    --run "Qwen zero-shot=eval80_qwen_zeroshot" --run "Qwen refine=eval80_qwen_refine" \
    --run "DeepSeek zero-shot=eval80_deepseek_zeroshot" --run "DeepSeek refine=eval80_deepseek_refine" \
    --run "GLM-5 zero-shot=eval80_glm_zeroshot" --run "GLM-5 refine=eval80_glm_refine" \
    --run "Sonnet 4.6 zero-shot=eval80_sonnet46_zeroshot" --run "Sonnet 4.6 refine=eval80_sonnet46_refine" \
    --run "$LABEL zero-shot=eval80_${TAG}_zeroshot" --run "$LABEL refine=eval80_${TAG}_refine" \
    > $LOGS/analyze_all.log 2>&1
}

case "${1:-all}" in
  gen) gen ;; score) score ;; analyze) analyze ;;
  all) gen; score; analyze ;;
  *) echo "usage: $0 [gen|score|analyze|all]"; exit 1 ;;
esac

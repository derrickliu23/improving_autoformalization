#!/bin/zsh
cd /Users/steventan/autoformalization/improving_autoformalization
PY=.venv/bin/python
$PY -m autoformal.run --region us-east-2 --problem-set configs/indimathbench_eval80_answerfree.json --run-dir results/eval80_glm_refine --model zai.glm-5 --max-rounds 6 --context-dir docs/context --reasoning-effort high --max-tokens 32000 >> results/logs/eval80_glm_refine.log 2>&1 \
 && $PY -m autoformal.eval.run_eval results/eval80_glm_refine >> results/logs/score_glm_refine.log 2>&1 \
 && $PY -m autoformal.eval.analyze --out results/analysis_eval80 > results/logs/analyze.log 2>&1

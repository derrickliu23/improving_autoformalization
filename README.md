# Prompting Strategies for Lean Autoformalization

**Derrick Liu, Steven Tan** · FA2026 Machine Programming, final project

## Overview

LLMs can write Lean proofs well, but they still struggle with **autoformalization**: translating
an informal math problem into a faithful Lean theorem statement. A statement can compile and
still say something different from the original problem.

This project measures how prompting strategies affect two things:

1. **Compilation rate**: does the generated Lean statement type-check?
2. **Faithfulness**: does it mean the same thing as a human-verified reference formalization?

We reproduce the compiler-feedback setup of IndiMathBench (Biyani et al., 2025), whose evaluation
code was not released, and compare zero-shot generation with refinement (Mathlib documentation plus
up to six rounds of compiler feedback) for four models: Qwen3-235B, DeepSeek-V3.2, GLM-5 and
Claude Sonnet 4.6, on an 80-problem, category-balanced subset of IndiMathBench (`eval80`).

The write-up is [`report/main.pdf`](report/main.pdf) (source `report/main.tex`). In short:

| Run (eval80) | Compile (of 80) | BEq+ (of 80) |
|---|---|---|
| Qwen3-235B, zero-shot / refine | 20 / 79 | 7 / 14 |
| DeepSeek-V3.2, zero-shot / refine | 45 / 78 | 16 / 18 |
| GLM-5, zero-shot / refine | 43 / 80 | 16 / 16 |
| Sonnet 4.6, zero-shot / refine | 70 / 80 | 21 / 18 |

Refinement makes almost everything compile but does not reliably raise BEq+; geometry and
combinatorics stay almost unsolved; and several reference formalizations are vacuous or false
(proved in Lean, `report/lean/`). These BEq+ numbers use `import Mathlib` for the equivalence check;
see [Reproducing the report](#reproducing-the-report).

### Benchmarks

| Benchmark (loader name) | Problems | Contents |
|---|---|---|
| miniF2F-v2 (`minif2f_v2c`, `minif2f_v2s`) | 244 valid + 244 test | Competition math with corrected informal/formal pairs. `c` keeps the competition wording (e.g. multiple choice); `s` states the answer. Ospanov et al., 2025 |
| IndiMathBench (`indimathbench`) | 308 test (of 312) | Indian olympiad (INMO/RMO) problems, human-verified. 4 entries with zero or two theorems are excluded. Biyani et al., 2025 |
| ProofNet# (`proofnet_sharp`) | 185 valid + 186 test | Undergraduate math; corrected Lean 4 ProofNet that BEq+ was validated on. Poiroux et al., 2025 |

### Prompting strategies

Both are the FORMALIZE procedure in `autoformal.prompting.indimath`, selected by `run.py` flags:

| Strategy | Flags | Description |
|---|---|---|
| Zero-shot | `--max-rounds 0` | Informal problem plus instructions only; one attempt |
| Refine | `--max-rounds 6 --context-dir docs/context` | Adds the category's Mathlib documentation, then repairs the statement with Lean's error messages, up to 6 rounds |

Few-shot and retrieval prompting were in the proposal but were not implemented.

### Metrics

| Metric | Measures |
|---|---|
| Compilation rate | Fraction of generated statements that type-check against Mathlib |
| BEq+ (Poiroux et al., 2025) | Whether the generated and reference statements can each be proved from the other, using a fixed set of Lean tactics. Runs on CPU, unlike the original BEq, which needs a 20B prover model |
| GTED (Generalized Tree Edit Distance) | Structural similarity between the generated and reference statements |

The main hypothesis: compiler feedback raises compilation rate but mostly fixes syntax, not
mathematical mistranslations. The results support it (see above).

## Setup

Requires Python 3.10+ and `git`. BEq+ also needs Lean's version manager `elan`
(`lake` must be on your `PATH` or in `~/.elan/bin`). If you don't have it, run
`.venv/bin/install-lean` once after the install step below. `pip install` does not install
Lean itself: the first BEq+ run downloads the Lean toolchain and builds Mathlib
(several GB, many minutes) into a cache inside the venv.

```bash
python3 -m venv .venv
.venv/bin/pip install -e '.[dev]'
.venv/bin/python -m autoformal.benchmarks download   # into data/, pinned revisions
.venv/bin/python -m autoformal.benchmarks stats      # problem counts per benchmark
.venv/bin/python -m autoformal.benchmarks show minif2f_v2c mathd_algebra_478
.venv/bin/pytest
```

In Python:

```python
from autoformal.benchmarks import load_benchmark
problems = load_benchmark("proofnet_sharp", split="valid")
p = problems[0]
p.informal          # natural-language statement (model input)
p.formal_statement  # reference formalization, proof removed
p.lean_source()     # header + statement + ":= by sorry", ready to compile
```

Every benchmark loads into the same `Problem` record. `header` is the setup a model
is given (imports, `open`, `set_option`). `formal_statement` is everything the model
must produce, which sometimes includes helper `def`s or answer placeholders
(`abbrev ..._solution := sorry`) before the main theorem; those problems carry the
`aux_defs` flag.

## Running the harness

`autoformal.prompting.formalize` implements the FORMALIZE procedure from IndiMathBench (Algorithm 1,
prompts from Appendix C.3): generate a Lean statement, compile it, and feed the errors back for up
to six refinements. LLM calls go through Amazon Bedrock (Converse API), or the Anthropic API for model ids that start with
`claude-` (`--provider auto|bedrock|anthropic`).

```bash
export AWS_BEARER_TOKEN_BEDROCK=...   # a Bedrock API key; or use normal AWS credentials
export AWS_REGION=us-east-1
.venv/bin/python -m autoformal.run --benchmark indimathbench --model <bedrock model id> \
    --limit 5 --out results/indimath_test.jsonl
```

`--price IN OUT` (dollars per million input/output tokens) with `--budget-usd N` stops a run before the
next problem once its estimated cost reaches `N`. On Bedrock, Claude models with `--reasoning-effort` get
adaptive thinking at that effort; other models get `reasoning_effort`.

Every run gets its own directory, `results/<benchmark>_<model>_<timestamp>/`:

```
config.json      settings and environment (git commit, package versions)
run.log          human-readable log
results.jsonl    one line per finished problem: final code, its header/statement split (the shape BEq+
                 and GTED take), compiled?, refinements used, token counts
summary.json     compile rate, mean refinements, total tokens and model time so far
problems/<id>/   attempt_<k>.json (prompt, raw reply, extracted code, compiler errors, tokens, timings)
                 and attempt_<k>.lean for every attempt, plus result.json
```

`configs/probe_indimathbench.json` lists three IndiMathBench problems (short, medium, long) for quick
end-to-end checks; use it with `--problem-set configs/probe_indimathbench.json` (or pick problems with
`--problem-ids`). `configs/indimathbench_compiling_references.json` is the 307 problems whose
reference formalization compiles in `lean-4.22` (the other 5 are listed under `excluded` with
their first error); use it for full runs and for BEq+/GTED, which need a compiling reference.

`configs/indimathbench_eval80.json` is the evaluation set: 80 problems, 20 per category, avoiding
the problems used to write the Mathlib documentation and, as far as possible, problems that ask for an answer
(find/determine/is it possible, by keyword), because the reference formalization has to contain an answer the
model cannot know. Set Theory has only 11 such problems, so 9 answer-seeking ones fill it; they carry
`"with_solution": true`, and `run.py` then puts the problem's first informal solution in the prompt (as the paper
does for "solve"-type problems). Rebuild it with `python -m autoformal.benchmarks.subset --answer-free
--fill-with-solutions --out ...`. Report the 9 with-solution problems separately from the other 71.

`--reasoning-effort high` (or `none`) is sent to models that take it: DeepSeek V3.2 thinks only with `high`. A
thinking model needs a larger `--max-tokens` (we use 32000; the default 8192 can be used up by the reasoning alone).

`scripts/run_eval80.sh` runs the evaluation for Qwen3-235B, DeepSeek V3.2 and GLM-5 (each zero-shot without docs and
with refinement and `docs/context`, then BEq+/GTED with `autoformal.eval.run_eval`, then `autoformal.eval.analyze`).
`scripts/run_eval80_claude.sh gen|score` does the same for Claude Sonnet 4.6 (`us.anthropic.claude-sonnet-4-6` on Bedrock;
override with `SONNET_MODEL`). Both resume where they stopped if you run them again. Z.ai's GLM 5.4 is not enabled on the
Bedrock account used here; `zai.glm-5` is. For the report's numbers and figures, follow
[Reproducing the report](#reproducing-the-report) instead of their `analyze` step.

To try a reference or a model's output yourself in the evaluation's Lean 4.22 + Mathlib build, run
`scripts/lean.sh path/to/file.lean`; `scripts/lean.sh --project` prints the Lake project folder to open in VS Code
(files outside that folder are compiled by the editor's default Lean, not this one).

To browse the references, `python -m autoformal.benchmarks.export indimathbench --out data/indimathbench_references`
writes one `<problem id>.lean` per problem (all 312), each starting with a comment holding the id,
category and natural-language statement, then the reference file as loaded (the original, except `inmo_2011_4`, whose `def ... : Prop`
statement the loader turns into a theorem).

**Multi-theorem problems.** Three IndiMathBench references (`inmo_2006_6`, `inmo_2007_2`, `inmo_2012_6`)
have two theorems. The loader keeps them (flag `multi_theorem`). `beq_plus_problem` and
`GTEDScorer.problem_similarity` split the reference and the model's file into theorems, pair them
**by position** (so the model must write them in the same order), copy each file's non-theorem parts
(helper defs, `variable` lines) into the header of every theorem, and require all pairs to be
equivalent (BEq+) or average them (GTED). A different number of theorems counts as a failure (BEq+)
or no score (GTED). This is a heuristic, not a Lean parser (`split_theorems`).

`--model` takes several ids (`--model <id1> <id2> ...`): they run one after another, each in its own run
directory under the run directory (`<run-dir>/<model id>`), sharing one Lean process. Some models are only
reachable through an inference profile id (e.g. `us.openai.gpt-6.1-terra`; `aws bedrock list-inference-profiles`),
and an account may not have access to every model it lists.

To resume an interrupted run, pass `--run-dir` with its directory; finished problems are skipped, and
a different model or settings are refused. `--max-rounds 0` turns feedback off; `--context-dir` adds
per-category Mathlib documentation (the paper's step 1): `--context-dir docs/context` uses the four documents
generated for this repo (how they were made: `docs/context/README.md` and `context_generation/`). The compile
check cannot catch every bad name: in a plain Lean file an unknown lowercase identifier is auto-bound
as a variable and compiles.

## Reproducing the report

The eight eval80 runs (generated statements, per-attempt logs and scores) are committed under
`results/eval80_<model>_<zeroshot|refine>/`, so everything below runs without model calls.

**Use full Mathlib for BEq+.** `autoformal.eval.run_eval` checks BEq+ under each reference's own header, and 59
of the 80 references import only a few Mathlib modules (e.g. `import Mathlib.Data.Int.Basic`), while the
models are told to write `import Mathlib` and are compiled that way. With the smaller library BEq+ misses
equivalences as simple as `¬∃` vs `∀¬`. The report therefore rescores every run with `import Mathlib`
in place of the reference's imports (keeping its `open`/`set_option` lines; the 2 references that do not
compile that way keep their header). This changes only failures into successes (12 across the 8 runs).
`run_eval` itself has not been changed, so its output, `eval.jsonl`, keeps the original scores.

| File in each run directory | Scored by | Imports for BEq+ |
|---|---|---|
| `eval.jsonl` | `autoformal.eval.run_eval` | the reference's own (original) |
| `eval_fullmathlib.jsonl` | `autoformal.eval.rescore_fullmathlib score` | `import Mathlib` (used in the report) |

GTED is the same in both (within 0.003): its extractor always uses full Mathlib.

```bash
# 1. Rescore with full Mathlib (resumable; about 1 hour per pair of runs, no tokens)
scripts/rescore_fullmathlib.sh eval80_qwen_zeroshot eval80_qwen_refine   # any runs; no args = the two Sonnet runs
#    old vs new per run and per problem -> results/analysis_eval80/rescoring/{summary,per_problem}.csv
PYTHONPATH=src .venv/bin/python -m autoformal.eval.rescore_fullmathlib compare results/eval80_*_{zeroshot,refine}

# 2. Tables and figures for the report (analyze.py on the full-Mathlib scores) -> results/analysis_eval80/
PYTHONPATH=src .venv/bin/python -m autoformal.eval.analyze_fullmathlib

# 3. GTED on matched problems (zero-shot vs refine on problems both compile) -> results/analysis_gted_matched/
PYTHONPATH=src .venv/bin/python -m autoformal.eval.gted_matched

# 4. Optional: BEq+ before vs after the import fix, all models -> results/analysis_eval80/rescoring/
PYTHONPATH=src .venv/bin/python -m autoformal.eval.plot_fullmathlib_all
```

Plain `python -m autoformal.eval.analyze` (and `scripts/run_eval80.sh analyze`) also writes to
`results/analysis_eval80/`, but from `eval.jsonl`, so it replaces the report's tables with the
original-import ones; pass `--out` to put them elsewhere.

The report's figures are copies in `report/figures/`. To build the PDF, compile `report/main.tex` with
pdfLaTeX + BibTeX (e.g. `latexmk -pdf main.tex` in `report/`, or upload the folder to Overleaf).

## Testing

```bash
.venv/bin/pytest                          # fast tests; no Lean needed
AUTOFORMAL_LEAN_TESTS=1 .venv/bin/pytest tests/test_beq.py tests/test_gted.py   # run real Lean
```

- Benchmark tests that read real data are skipped until you run
  `python -m autoformal.benchmarks download`.
- The Lean tests are skipped unless `AUTOFORMAL_LEAN_TESTS=1`. The first run downloads
  Lean and builds Mathlib through LeanInteract (several GB and many minutes), and each
  BEq+ check can then take seconds to minutes.
- To see what BEq+ says about two statements, and which proof strategy worked or why it
  was skipped: `.venv/bin/python -m autoformal.eval.run_beq "theorem a ..." "theorem b ..."`
  (also `--file-a/--file-b`, `--header`, `--metric beql`). Exits 0 if proved equivalent.
- GTED: `.venv/bin/python -m autoformal.eval.run_gted "theorem ref ..." "theorem pred ..."`
  prints the tree-edit-distance similarity. In Python: `autoformal.eval.gted.gted_similarity(...)`,
  or `GTEDScorer` to score many pairs without restarting Lean. GTED reuses the Lean project BEq+
  builds, and the code under `eval/gted/` is vendored from the GTED repository (Apache-2.0).
  It does not check that statements compile (a broken statement still gets a low score), so
  filter on compilation first. Renaming variables and hypotheses is free by default (the paper's
  alpha-conversion; `alpha_rename=False` or `--no-alpha-rename` turns it off). GTED's released code
  has this disabled, and its `mark_freecost_nodes` has a bug that stops it from working even when
  enabled; ours fixes that. It is still a heuristic: `x + y` vs `y + x` scores as different.
- Lean environments are named in `autoformal/lean/environments.py`. `lean-4.22` (the default for everything) is the
  IndiMathBench paper's setup (appendix C): Lean 4.22, Mathlib commit `f858fcc3...` (whose own
  toolchain is `v4.22.0-rc3`). `lean-4.8` is Lean `v4.8.0`, which the BEq+ authors validated on; most
  IndiMathBench references do not compile there (Mathlib is too old). Pick one with `--lean-env`.
  Nothing needs installing by hand: the first use of an environment downloads the toolchain, clones
  Mathlib at the pinned commit and fetches its prebuilt cache (about 5 minutes and 8 GB for
  `lean-4.22`), cached inside the venv. Later runs start in seconds.

## Repository layout

```
final_project/
├── src/autoformal/
│   ├── benchmarks/           # Problem record, loaders, pinned downloads, CLI
│   ├── prompting/            # IndiMathBench FORMALIZE: zero-shot and refinement (docs + compiler feedback)
│   ├── models/               # ChatModel interface; Amazon Bedrock, Anthropic API and mock backends
│   ├── lean/                 # LeanValidator (compile a file, return errors), Lean environments
│   ├── context/              # checks that the Lean blocks in the context documents compile
│   ├── eval/                 # BEq+ (beq.py), GTED (gted/), run_eval, full-Mathlib rescoring,
│   │                         #   analyze / analyze_fullmathlib, gted_matched, plots
│   └── run.py                # run the harness over a benchmark
├── configs/                  # problem sets (eval80, probe, compiling references)
├── docs/context/             # per-category Mathlib documentation given to the refinement runs
├── scripts/                  # run_eval80*.sh, rescore_fullmathlib.sh, lean.sh
├── report/                   # main.tex, figures/, lean/ (Lean proofs of reference defects), main.pdf
├── tests/
├── data/                     # downloaded benchmarks (gitignored)
└── results/                  # eval80 runs and analysis (committed); other runs
```

## Division of work

- **Derrick:** evaluation (`eval/`, `lean/`): compilation rate, BEq+, GTED, and other metrics.
- **Steven:** agent harness (`benchmarks/`, `prompting/`, `models/`, `run.py`): prompting
  strategies over the benchmark datasets.
- **Both:** final report, figures, and ongoing code changes.

## Status

Done: the eval80 runs for four models, BEq+/GTED scoring (rescored with full Mathlib), the analysis and
the report. Not done: few-shot and retrieval prompting, miniF2F-v2 and ProofNet# runs (the loaders exist),
and the full 312-problem IndiMathBench set.

## References

Full citations are in `report/references.bib`.

- Ospanov et al. (2025): miniF2F-v2
- Biyani et al. (2025): IndiMathBench
- Poiroux et al. (2025): *Reliable Evaluation and Benchmarks for Statement Autoformalization* (EMNLP). BEq+ and ProofNet#
- Liu et al. (2025): GTED

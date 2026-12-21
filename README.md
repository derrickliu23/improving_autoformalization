# Prompting Strategies for Lean Autoformalization

**Derrick Liu, Steven Tan** · FA2026 Machine Programming, final project

## Overview

LLMs can write Lean proofs well, but they still struggle with **autoformalization**: translating
an informal math problem into a faithful Lean theorem statement. A statement can compile and
still say something different from the original problem.

This project measures how prompting strategies affect two things:

1. **Compilation rate**: does the generated Lean statement type-check?
2. **Faithfulness**: does it mean the same thing as a human-verified reference formalization?

We reproduce the structure of the compiler-feedback ablation in IndiMathBench (Biyani et al., 2025),
which reported only compilation rate, and extend it with faithfulness metrics.

### Benchmarks

| Benchmark (loader name) | Problems | Contents |
|---|---|---|
| miniF2F-v2 (`minif2f_v2c`, `minif2f_v2s`) | 244 valid + 244 test | Competition math with corrected informal/formal pairs. `c` keeps the competition wording (e.g. multiple choice); `s` states the answer. Ospanov et al., 2025 |
| IndiMathBench (`indimathbench`) | 308 test (of 312) | Indian olympiad (INMO/RMO) problems, human-verified. 4 entries with zero or two theorems are excluded. Biyani et al., 2025 |
| ProofNet# (`proofnet_sharp`) | 185 valid + 186 test | Undergraduate math; corrected Lean 4 ProofNet that BEq+ was validated on. Poiroux et al., 2025 |

### Prompting strategies

| Strategy | Description |
|---|---|
| `zero_shot` | Informal problem plus instructions only |
| `few_shot` | Adds fixed, hand-picked informal/formal example pairs |
| `retrieval` | Adds example pairs retrieved by similarity to the target problem (the target itself is excluded) |
| `compiler_feedback` | Iteratively repairs the statement using Lean error messages, up to *k* rounds |

### Metrics

| Metric | Measures |
|---|---|
| Compilation rate | Fraction of generated statements that type-check against Mathlib |
| BEq+ (Poiroux et al., 2025) | Whether the generated and reference statements can each be proved from the other, using a fixed set of Lean tactics. Runs on CPU, unlike the original BEq, which needs a 20B prover model |
| GTED (Generalized Tree Edit Distance) | Structural similarity between the generated and reference statements |

The main hypothesis: compiler feedback raises compilation rate but mostly fixes syntax, not
mathematical mistranslations. Few-shot and retrieval prompting may do more for faithfulness.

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
to six refinements. LLM calls go through Amazon Bedrock (Converse API).

```bash
export AWS_BEARER_TOKEN_BEDROCK=...   # a Bedrock API key; or use normal AWS credentials
export AWS_REGION=us-east-1
.venv/bin/python -m autoformal.run --benchmark indimathbench --model <bedrock model id> \
    --limit 5 --out results/indimath_test.jsonl
```

Every run gets its own directory, `results/<benchmark>_<model>_<timestamp>/` (gitignored):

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

`scripts/run_eval80.sh` runs the whole evaluation (Qwen3-235B, DeepSeek V3.2 and GLM-5, each zero-shot without docs and
with refinement and `docs/context`, then BEq+/GTED, then `python -m autoformal.eval.analyze` for tables and plots in
`results/analysis_eval80/`). It resumes where it stopped if you run it again. Z.ai's GLM 5.4 is not enabled on the
Bedrock account used here; `zai.glm-5` is.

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
│   ├── benchmarks/           # done: Problem record, loaders, pinned downloads, CLI
│   ├── prompting/            # IndiMathBench FORMALIZE (compiler feedback) done; planned: few-shot, retrieval
│   ├── models/               # done: ChatModel interface, Amazon Bedrock backend, mock backend
│   ├── lean/                 # done: LeanValidator (compile a file, return errors)
│   ├── eval/                 # BEq+/BEqL (beq.py), GTED (gted/), CLIs run_beq/run_gted; planned: compilation rate
│   └── run.py                # done: run the harness over a benchmark, write JSONL
├── configs/                  # problem sets (probe_indimathbench.json); planned: one config per experiment
├── tests/
├── data/                     # downloaded benchmarks (gitignored)
└── results/                  # run outputs (gitignored)
```

## Division of work

- **Derrick:** evaluation (`eval/`, `lean/`): compilation rate, BEq+, GTED, and other metrics.
- **Steven:** agent harness (`benchmarks/`, `prompting/`, `models/`, `run.py`): prompting
  strategies over the benchmark datasets.
- **Both:** final report, figures, and ongoing code changes.

## Status

Benchmark loading is done. Prompting, models, Lean checking and evaluation are next.

## References

Full citations are in the proposal's `references.bib`.

- Ospanov et al. (2025): miniF2F-v2
- Biyani et al. (2025): IndiMathBench
- Poiroux et al. (2025): *Reliable Evaluation and Benchmarks for Statement Autoformalization* (EMNLP). BEq+ and ProofNet#

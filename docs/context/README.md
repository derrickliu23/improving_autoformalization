# Mathlib documentation for the refinement loop

One file per category, used with `python -m autoformal.run ... --context-dir docs/context`
(`<category>.md`: `algebra`, `geometry`, `number_theory`, `set_theory_combinatorics`; the one problem
labelled "Analysis" gets `algebra.md`).

How they were made (IndiMathBench Step 1; setup and exact prompts in `context_generation/`):

- Written on 2026-12-18 by four fresh Claude Code subagents, one per category, each exploring a read-only copy of
  the Mathlib source at commit `f858fcc3` (the commit `lean-4.22` compiles with). The subagents ran on
  `claude-sonnet-5-5`; each transcript also shows one call to `claude-opus-5-5` that I could not identify. The
  paper used Claude Sonnet 4.
- Prompt: the paper's C.2.1/C.2.2 prompts with the edits listed in `context_generation/README.md`, including a
  bullet telling the agent not to formalize the sampled problems in its worked examples.
- Sample: 25% of each category, seed 0 (`context_generation/sample.json`, 78 problems). Only their natural-language
  statements were shown to the agent. These problems are also evaluated, as in the paper.
- Checked with `python -m autoformal.context.check`: every `Mathlib.*` module named exists, and every Lean block
  compiles in `lean-4.22`. Geometry (3 blocks) and Set Theory (2 blocks) failed the first check and were corrected by
  their agents. Compiling shows the examples are valid Lean, not that the documents help a model.
- A first Algebra document made with the paper's unmodified prompt formalized sampled problems in its examples; it is
  kept in `context_generation/archive/algebra_paperprompt/` and is not used.

## Revision of the Geometry document (2026-12-19)

`geometry.md` was revised after the first evaluation: the original taught the concrete plane
`EuclideanSpace ℝ (Fin 2)`, and models followed it (39 of 40 outputs), while the benchmark's references use a generic
`variable {V P ...}` space. The new version makes the generic setup the default (details and the check results in
`context_generation/geometry/REVISION.md`; the first version is `context_generation/geometry/old_geometry.md`).
The results of the first evaluation are kept under `results/v1_*` (not in git).

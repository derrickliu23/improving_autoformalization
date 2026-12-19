# Revision of geometry.md (2026-12-19)

The first Geometry document (kept as `old_geometry.md`) taught the concrete plane
`abbrev Pt := EuclideanSpace ℝ (Fin 2)` (it mentions `Fin 2` 16 times and the generic form twice). In the evaluation
39 of 40 Geometry outputs used that plane, while the benchmark's references state geometry in a generic Euclidean affine
space declared with
`variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]`,
so BEq+ (which needs equivalence both ways) and GTED could not match them.

A Claude Code subagent (same model as the first pass) was asked to revise the document so that the generic setup is
the default: the standard header uses the `variable` block and points `A B C : P`; the plane (`Fact (finrank ℝ V = 2)`,
`Module.Oriented`) is added to a single theorem only when the problem needs it, never by replacing `P`; the
coordinate material is kept in a short "only if the problem is given in coordinates" section; worked examples stay the
agent's own (not the sample problems). Length stays within 15% (8789 words against 8278). Checked with
`python -m autoformal.context.check`: 36 modules, all exist; 10 Lean blocks, all compile.

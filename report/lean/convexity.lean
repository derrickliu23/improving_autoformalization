import Mathlib

-- The convexity hypothesis of inmo_2000_4 / inmo_2004_1, with the points in a vector space.
example {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (p q r s : V)
    (h_convex : ¬ Collinear ℝ {p, q, r} ∧ ¬ Collinear ℝ {q, r, s} ∧
      interior (affineSegment ℝ p r) ∩ interior (affineSegment ℝ q s) ≠ ∅) : False := by
  obtain ⟨h1, -, h3⟩ := h_convex
  apply h3
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hx, -⟩
  rw [affineSegment_eq_segment, ← convexHull_pair] at hx
  have htop := affineSpan_eq_top_of_nonempty_interior (s := {p, r}) ⟨x, hx⟩
  have hq : q ∈ affineSpan ℝ {p, r} := by rw [htop]; trivial
  have := collinear_insert_of_mem_affineSpan_pair hq
  apply h1
  simpa [Set.insert_comm] using this

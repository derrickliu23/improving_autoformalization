import Mathlib

open Real Nat

theorem inmo_2023_5 := by
  let n : ℕ := arbitrary
  let points : Fin n → ℝ × ℝ := arbitrary
  let dist (i j : Fin n) : ℝ := sqrt ((points i).1 - (points j).1) ^ 2 + ((points i).2 - (points j).2) ^ 2
  let f (i j : Fin n) (h : i ≠ j) : ℤ := floor (log2 (dist i j))
  have finiteValues : Set.Finite {k : ℤ | ∃ i j : Fin n, i ≠ j ∧ f i j h = k} := by sorry
  have cardBound : Set.card {k : ℤ | ∃ i j : Fin n, i ≠ j ∧ f i j h = k} < 2 * n := by sorry
  sorry

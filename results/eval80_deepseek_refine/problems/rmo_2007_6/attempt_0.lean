import Mathlib
open Real

theorem rmo_2007_6 : (5 : ℝ) < Real.sqrt 5 + (5 : ℝ) ^ ((1 : ℝ) / 3) + (5 : ℝ) ^ ((1 : ℝ) / 4) ∧
    (8 : ℝ) > Real.sqrt 8 + (8 : ℝ) ^ ((1 : ℝ) / 3) + (8 : ℝ) ^ ((1 : ℝ) / 4) ∧
    ∀ (n : ℤ) (hn : n ≥ 9), (n : ℝ) > Real.sqrt (n : ℝ) + (n : ℝ) ^ ((1 : ℝ) / 3) + (n : ℝ) ^ ((1 : ℝ) / 4) := by
  sorry

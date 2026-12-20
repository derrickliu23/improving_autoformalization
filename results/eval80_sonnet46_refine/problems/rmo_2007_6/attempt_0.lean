import Mathlib

open Real

theorem rmo_2007_6 :
    (5 : ℝ) < Real.sqrt 5 + (5 : ℝ) ^ ((1 : ℝ) / 3) + (5 : ℝ) ^ ((1 : ℝ) / 4) ∧
    (8 : ℝ) > Real.sqrt 8 + (8 : ℝ) ^ ((1 : ℝ) / 3) + (8 : ℝ) ^ ((1 : ℝ) / 4) ∧
    ∀ n : ℕ, 9 ≤ n →
      (n : ℝ) > Real.sqrt n + (n : ℝ) ^ ((1 : ℝ) / 3) + (n : ℝ) ^ ((1 : ℝ) / 4) := by
  sorry

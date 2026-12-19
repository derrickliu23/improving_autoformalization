import Mathlib

theorem rmo_2015_3_2 (a b : ℝ) :
    (∃ (n1 n2 n3 : ℤ), (n1 : ℝ) = (1 - a + b)^2 ∧ (n2 : ℝ) = b^2 ∧ (n3 : ℝ) = (1 + a + b)^2) ∧
    2 * b^2 = (1 - a + b)^2 + (1 + a + b)^2 →
    ∃ (a' : ℤ) (b' : ℤ), (a' : ℝ) = a ∧ (b' : ℝ) = b := by
  sorry

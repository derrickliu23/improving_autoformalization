import Mathlib

theorem rmo_2015_3_2 (a b : ℝ)
    (hP_neg1 : ∃ n : ℤ, (1 - a + b) ^ 2 = (n : ℝ))
    (hP0 : ∃ n : ℤ, b ^ 2 = (n : ℝ))
    (hP1 : ∃ n : ℤ, (1 + a + b) ^ 2 = (n : ℝ))
    (hap : 2 * b ^ 2 = (1 - a + b) ^ 2 + (1 + a + b) ^ 2) :
    (∃ n : ℤ, (n : ℝ) = a) ∧ (∃ n : ℤ, (n : ℝ) = b) := by sorry

import Mathlib

theorem rmo_2015_3_2 (a b : ℝ)
    (h_int1 : ∃ n : ℤ, (1 - a + b) ^ 2 = ↑n)
    (h_int2 : ∃ n : ℤ, b ^ 2 = ↑n)
    (h_int3 : ∃ n : ℤ, (1 + a + b) ^ 2 = ↑n)
    (h_ap : 2 * b ^ 2 = (1 - a + b) ^ 2 + (1 + a + b) ^ 2) :
    (∃ m : ℤ, a = ↑m) ∧ (∃ n : ℤ, b = ↑n) := by
  sorry

import Mathlib

open Real

theorem inmo_2000_3 (a b c x : ℝ) (habc : a * b * c ≠ 0)
    (h1 : (x * b + (1 - x) * c) / a = (x * c + (1 - x) * a) / b)
    (h2 : (x * c + (1 - x) * a) / b = (x * a + (1 - x) * b) / c) :
    a + b + c = 0 ∨ a = b ∧ b = c := by
  sorry

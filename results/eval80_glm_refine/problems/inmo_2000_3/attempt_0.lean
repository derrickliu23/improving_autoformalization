import Mathlib

theorem inmo_2000_3 (a b c x : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (h : (x * b + (1 - x) * c) / a = (x * c + (1 - x) * a) / b ∧
         (x * c + (1 - x) * a) / b = (x * a + (1 - x) * b) / c) :
    a + b + c = 0 ∨ (a = b ∧ b = c) := by
  sorry

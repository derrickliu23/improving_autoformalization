import Mathlib

theorem inmo_2000_5 (a b c : ℝ) (ha : 1 ≥ a) (hab : a ≥ b) (hbc : b ≥ c) (hc : c ≥ 0)
    (z : ℂ) (hroot : z ^ 3 + (a : ℂ) * z ^ 2 + (b : ℂ) * z + (c : ℂ) = 0) :
    Complex.abs z ≤ 1 := by sorry

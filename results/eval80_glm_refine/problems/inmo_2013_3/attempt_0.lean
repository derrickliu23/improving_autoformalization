import Mathlib

theorem inmo_2013_3 (a b c d : ℤ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c) :
    ¬ ∃ x : ℤ, x ^ 4 - a * x ^ 3 - b * x ^ 2 - c * x - d = 0 := by
  sorry

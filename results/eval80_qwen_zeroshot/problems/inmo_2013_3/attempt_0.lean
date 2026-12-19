import Mathlib

theorem inmo_2013_3 : ∀ (a b c d : ℕ) (ha : a ≥ b) (hb : b ≥ c) (hc : c ≥ d) (hd : d > 0),
    ∀ x : ℤ, x ^ 4 - ↑a * x ^ 3 - ↑b * x ^ 2 - ↑c * x - ↑d ≠ 0 := by sorry

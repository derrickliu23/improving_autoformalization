import Mathlib

open Real

theorem rmo_2005_7 (a b c : ℝ) (ha : a > 0) (hb : b > 0) (hc : c > 0) (h : a + b + c = 1) :
    min (a^3 + a^2 * b * c) (min (b^3 + a * b^2 * c) (c^3 + a * b * c^2)) ≤ 1/16 := by
  sorry

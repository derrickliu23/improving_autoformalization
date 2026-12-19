import Mathlib

open Polynomial

theorem inmo_2000_5 (a b c : ℝ) (ha : a ≤ 1) (hab : b ≤ a) (hbc : c ≤ b) (hc : 0 ≤ c)
    (L : ℂ) (hL : aeval L (X ^ 3 + C a * X ^ 2 + C b * X + C c) = 0) :
    ‖L‖ ≤ 1 := by
  sorry

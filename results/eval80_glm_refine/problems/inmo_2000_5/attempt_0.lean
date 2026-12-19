import Mathlib

open Polynomial

theorem inmo_2000_5 (a b c : ℝ) (ha : a ≤ 1) (hab : b ≤ a) (hbc : c ≤ b) (hc : 0 ≤ c)
    (λ : ℂ) (hλ : aeval λ (X ^ 3 + C a * X ^ 2 + C b * X + C c) = 0) :
    ‖λ‖ ≤ 1 := by
  sorry

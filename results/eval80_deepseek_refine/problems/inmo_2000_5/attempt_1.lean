import Mathlib
open Polynomial

theorem inmo_2000_5 (a b c : ℝ) (ha1 : a ≤ 1) (hba : b ≤ a) (hcb : c ≤ b) (hc : 0 ≤ c) (z : ℂ)
    (hroot : aeval z (X ^ 3 + C a * X ^ 2 + C b * X + C c) = 0) : ‖z‖ ≤ 1 := by
  sorry

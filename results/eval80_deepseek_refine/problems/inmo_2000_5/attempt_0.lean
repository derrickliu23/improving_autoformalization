import Mathlib
open Polynomial
open Complex

theorem inmo_2000_5 (a b c : ℝ) (ha1 : a ≤ 1) (hba : b ≤ a) (hcb : c ≤ b) (hc : 0 ≤ c) (λ : ℂ)
    (hroot : aeval λ (X ^ 3 + C a * X ^ 2 + C b * X + C c) = 0) : ‖λ‖ ≤ 1 := by
  sorry

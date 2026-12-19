import Mathlib

open Polynomial

theorem inmo_2000_5 (a b c : ℝ) (h₀ : 1 ≥ a) (h₁ : a ≥ b) (h₂ : b ≥ c) (h₃ : c ≥ 0)
    (λ : ℂ) (hλ : aeval λ (X^3 + C a * X^2 + C b * X + C c : ℝ[X]) = 0) :
    ‖λ‖ ≤ 1 := by
  sorry

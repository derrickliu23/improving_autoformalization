import Mathlib

open Polynomial

theorem inmo_2000_5 (a b c : ℝ) (h₀ : 1 ≥ a) (h₁ : a ≥ b) (h₂ : b ≥ c) (h₃ : c ≥ 0)
    (z : ℂ) (hz : aeval z (X^3 + C a * X^2 + C b * X + C c : ℝ[X]) = 0) :
    ‖z‖ ≤ 1 := by
  sorry

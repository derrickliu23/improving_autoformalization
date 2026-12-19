import Mathlib

theorem inmo_2000_5 (a b c : ℝ) (h : a ≤ 1 ∧ b ≤ a ∧ c ≤ b ∧ 0 ≤ c) :
    ∀ (λ : ℂ), λ ^ 3 + (a : ℂ) * λ ^ 2 + (b : ℂ) * λ + (c : ℂ) = 0 → Complex.abs λ ≤ 1 := by
  sorry

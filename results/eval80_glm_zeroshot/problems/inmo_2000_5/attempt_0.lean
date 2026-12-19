import Mathlib

theorem inmo_2000_5 (a b c : ℝ) (λ : ℂ)
    (h1 : 1 ≥ a) (h2 : a ≥ b) (h3 : b ≥ c) (h4 : c ≥ 0)
    (hroot : λ^3 + (a : ℂ) * λ^2 + (b : ℂ) * λ + (c : ℂ) = 0) :
    Complex.abs λ ≤ 1 := by sorry

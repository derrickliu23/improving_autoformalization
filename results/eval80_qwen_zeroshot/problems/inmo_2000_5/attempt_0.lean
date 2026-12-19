import Mathlib
import Mathlib.Data.Complex.Basic

open Real Complex

theorem inmo_2000_5 : ∀ (a b c : ℝ) (λ : ℂ),
    (1 ≥ a ∧ a ≥ b ∧ b ≥ c ∧ c ≥ 0) →
    (λ ^ 3 + a * λ ^ 2 + b * λ + c = 0) →
    abs λ ≤ 1 := by sorry

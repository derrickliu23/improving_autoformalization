import Mathlib

open scoped Nat Finset

theorem inmo_2012_2 (p₁ p₂ p₃ p₄ q₁ q₂ q₃ q₄ : ℕ)
    (hp : p₁ < p₂ ∧ p₂ < p₃ ∧ p₃ < p₄ ∧ p₁.Prime ∧ p₂.Prime ∧ p₃.Prime ∧ p₄.Prime)
    (hq : q₁ < q₂ ∧ q₂ < q₃ ∧ q₃ < q₄ ∧ q₁.Prime ∧ q₂.Prime ∧ q₃.Prime ∧ q₄.Prime)
    (hp4 : p₄ - p₁ = 8) (hq4 : q₄ - q₁ = 8)
    (hp1gt5 : 5 < p₁) (hq1gt5 : 5 < q₁) :
    30 ∣ p₁ - q₁ := by
  sorry

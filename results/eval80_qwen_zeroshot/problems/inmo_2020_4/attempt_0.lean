import Mathlib

theorem inmo_2020_4 : ∀ (n : ℕ) (h₂ : 3 ≤ n) (a : Fin n → ℝ) (h₁ : ∀ i, 1 < a i) (h₂' : Monotone a) (h₃ : ∑ i, a i = 2 * n),
    (∑ k : Fin (n - 1), ∏ i : Fin (k + 1), a i) ≤ ∏ i : Fin n, a i := by sorry

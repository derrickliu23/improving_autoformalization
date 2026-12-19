import Mathlib

open scoped Nat

theorem inmo_2008_3 (A : Set ℝ) (h4 : 4 ≤ Nat.card A)
    (hqr : ∀ (a b c : ℝ), a ∈ A → b ∈ A → c ∈ A → a ≠ b → a ≠ c → b ≠ c → (a ^ 2 + b * c) ∈ ℚ) :
    ∃ M : ℕ, 0 < M ∧ ∀ a ∈ A, (a * Real.sqrt M) ∈ ℚ := by sorry

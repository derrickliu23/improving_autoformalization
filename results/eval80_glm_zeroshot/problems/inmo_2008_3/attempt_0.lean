import Mathlib

theorem inmo_2008_3 (A : Set ℝ) (hA : 4 ≤ A.ncard)
    (h_prop : ∀ ⦃a b c : ℝ⦄, a ∈ A → b ∈ A → c ∈ A → a ≠ b → a ≠ c → b ≠ c → (a^2 + b * c) ∈ ℚ) :
    ∃ (M : ℕ), 0 < M ∧ ∀ a ∈ A, (a * Real.sqrt M) ∈ ℚ := by sorry

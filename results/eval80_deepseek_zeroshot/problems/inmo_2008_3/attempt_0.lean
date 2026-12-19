import Mathlib

open Set

theorem inmo_2008_3 (A : Set ℝ) (hA : ∃ (s : Finset ℝ), s.card = 4 ∧ s ⊆ A)
    (h : ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, a ≠ b → a ≠ c → b ≠ c → ∃ q : ℚ, (q : ℝ) = a ^ 2 + b * c) :
    ∃ (M : ℕ) (hM : M > 0), ∀ a ∈ A, ∃ q : ℚ, (q : ℝ) = a * Real.sqrt (M : ℝ) := by
  sorry

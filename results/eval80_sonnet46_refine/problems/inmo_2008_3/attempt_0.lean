import Mathlib

theorem inmo_2008_3 (A : Set ℝ)
    (hcard : ∃ a b c d : ℝ, a ∈ A ∧ b ∈ A ∧ c ∈ A ∧ d ∈ A ∧
      a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d)
    (hrational : ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, a ≠ b → a ≠ c → b ≠ c →
      ∃ q : ℚ, a ^ 2 + b * c = (q : ℝ)) :
    ∃ M : ℕ, 0 < M ∧ ∀ a ∈ A, ∃ q : ℚ, a * Real.sqrt M = (q : ℝ) := by
  sorry

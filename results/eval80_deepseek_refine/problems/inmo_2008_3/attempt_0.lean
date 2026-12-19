import Mathlib

theorem inmo_2008_3 (A : Set ℝ) (hA : ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, ∃ d ∈ A,
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d)
    (h : ∀ (a : ℝ) (ha : a ∈ A) (b : ℝ) (hb : b ∈ A) (c : ℝ) (hc : c ∈ A),
      a ≠ b → a ≠ c → b ≠ c → ∃ (q : ℚ), (q : ℝ) = a ^ 2 + b * c) :
    ∃ (M : ℕ) (hM : M > 0), ∀ a ∈ A, ∃ (q : ℚ), (q : ℝ) = a * √(M : ℝ) := by
  sorry

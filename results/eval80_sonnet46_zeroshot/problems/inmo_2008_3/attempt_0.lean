import Mathlib

theorem inmo_2008_3 (A : Set ℝ) (hA : 4 ≤ A.ncard)
    (hprop : ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A,
      a ≠ b → a ≠ c → b ≠ c → ∃ q : ℚ, (q : ℝ) = a ^ 2 + b * c) :
    ∃ M : ℕ, 0 < M ∧ ∀ a ∈ A, ∃ q : ℚ, (q : ℝ) = a * Real.sqrt M := by sorry

import Mathlib

open Set Real

theorem inmo_2008_3 : 
  ∀ (A : Set ℝ),
    Set.Finite A →
    Set.Nonempty A →
    (A.card ≥ 4) →
    (∀ a b c ∈ A, a ≠ b → a ≠ c → b ≠ c → (a^2 + b * c) ∈ ℚ) →
    ∃ M : ℕ, 0 < M ∧ ∀ a ∈ A, ∃ q ∈ ℚ, a * Real.sqrt (↑M) = q :=
  by sorry

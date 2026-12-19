import Mathlib

def RatSet := Set.range (Rat.cast : ℚ → ℝ)

theorem inmo_2008_3 (A : Set ℝ)
    (h4 : ∃ w x y z : ℝ, w ∈ A ∧ x ∈ A ∧ y ∈ A ∧ z ∈ A ∧ w ≠ x ∧ w ≠ y ∧ w ≠ z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z)
    (hqr : ∀ a b c : ℝ, a ∈ A → b ∈ A → c ∈ A → a ≠ b → a ≠ c → b ≠ c → a ^ 2 + b * c ∈ RatSet) :
    ∃ M : ℕ, 0 < M ∧ ∀ a ∈ A, a * Real.sqrt M ∈ RatSet := by sorry

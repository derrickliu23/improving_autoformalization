import Mathlib

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) (n : ℕ) :
    let disc : ℝ := (m : ℝ) ^ 2 + 4
    let α : ℝ := (-(m : ℝ) + Real.sqrt disc) / 2
    let β : ℝ := (-(m : ℝ) - Real.sqrt disc) / 2
    let λ (k : ℕ) : ℝ := α ^ k + β ^ k
    (∃ z : ℤ, λ n = z) ∧ Int.gcd ⌊λ n⌋ ⌊λ (n + 1)⌋ = 1 := by
  sorry

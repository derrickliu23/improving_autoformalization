import Mathlib

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) (n : ℕ) :
    let disc : ℝ := (m : ℝ) ^ 2 + 4
    let α : ℝ := (-(m : ℝ) + Real.sqrt disc) / 2
    let β : ℝ := (-(m : ℝ) - Real.sqrt disc) / 2
    let lambda (k : ℕ) : ℝ := α ^ k + β ^ k
    (∃ z : ℤ, lambda n = z) ∧ Int.gcd ⌊lambda n⌋ ⌊lambda (n + 1)⌋ = 1 := by
  sorry

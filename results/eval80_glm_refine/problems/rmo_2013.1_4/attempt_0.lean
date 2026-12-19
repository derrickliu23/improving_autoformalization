import Mathlib

/-- The number of 10-tuples (a₁, a₂, ..., a₁₀) of integers such that |a₁| ≤ 1 and
a₁² + a₂² + ... + a₁₀² - a₁a₂ - a₂a₃ - ... - a₉a₁₀ - a₁₀a₁ = 2 is 3780. -/
theorem rmo_2013_1_4 :
    Set.ncard {a : ZMod 10 → ℤ | |a 0| ≤ 1 ∧
      ∑ i : ZMod 10, a i ^ 2 - a i * a (i + 1) = 2} = 3780 := by
  sorry

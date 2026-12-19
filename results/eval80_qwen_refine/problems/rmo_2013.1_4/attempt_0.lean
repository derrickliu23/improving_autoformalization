import Mathlib

open Finset

/-- Number of 10-tuples of integers (a₁, ..., a₁₀) satisfying |a₁| ≤ 1 and the quadratic equation
  a₁² + ... + a₁₀² - a₁a₂ - ... - a₁₀a₁ = 2. The answer is 3 * 45 * 28 = 3780. -/
theorem rmo_2013_1_4 :
    Set.ncard {a : Fin 10 → ℤ //
      Int.abs (a 0) ≤ 1 ∧
      ∑ i : Fin 10, (a i)^2 - ∑ i : Fin 10, a i * a (i + 1) = 2} = 3780 := by
  sorry

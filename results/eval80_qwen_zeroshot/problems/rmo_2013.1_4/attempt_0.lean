import Mathlib

theorem rmo_2013_1_4 :=
  let S := {(a : Fin 10 → ℤ) // |a 0| ≤ 1 ∧ (∑ i : Fin 10, a i ^ 2) - (∑ i : Fin 10, a i * a (i + 1)) = 2}
  Fintype.card S = 3 * (10.choose 2) * (8.choose 2) := by sorry

import Mathlib

open Finset

/-- The number of eight-digit numbers whose digits sum to 4 is 120.
An eight-digit number has first digit `a₁ ≥ 1` and digits `a₁, ..., a₈ ∈ ℕ`
such that `∑ i, a i = 4`. We formalize the set of such digit sequences
as functions `a : Fin 8 → ℕ` where `a 0 ≥ 1` (since `Fin 8` is 0-indexed)
and `∑ i, a i = 4`. The count of such functions is 120. -/
theorem rmo_2013_3_1 : #{a ∈ (univ : Finset (Fin 8 → ℕ)) | a 0 ≥ 1 ∧ ∑ i, a i = 4} = 120 := by sorry

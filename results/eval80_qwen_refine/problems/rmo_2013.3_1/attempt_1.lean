import Mathlib

open Finset

/-- The number of eight-digit numbers whose digits sum to 4 is 120.
An eight-digit number corresponds to a function `a : Fin 8 → ℕ` where `a 0 ≥ 1`
and all digits are between 0 and 4 (due to sum constraint). We consider the finset of
all such digit functions with `a i ∈ [0, 4]` for all `i`, `a 0 ≥ 1`, and `∑ i, a i = 4`.
The cardinality of this finset is 120. -/
theorem rmo_2013_3_1 :
    #{a ∈ pi univ (fun _ => Icc 0 4) | a 0 ≥ 1 ∧ ∑ i, a i = 4} = 120 := by sorry

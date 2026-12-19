import Mathlib

open Finset Fintype

/-- The number of eight-digit numbers whose digits sum to 4 is 120.
An eight-digit number corresponds to a function `a : Fin 8 → ℕ` where the first digit `a 0 ≥ 1`
and the sum of digits `∑ i, a i = 4`. We restrict to digits in `{0, 1, 2, 3, 4}` since larger digits are impossible.
Using `piFinset`, we form the finset of all such bounded functions and filter those satisfying the conditions.
The cardinality of this subset is 120. -/
theorem rmo_2013_3_1 :
    #{a ∈ piFinset (fun _ : Fin 8 => Icc 0 4) | a 0 ≥ 1 ∧ ∑ i : Fin 8, a i = 4} = 120 := by sorry

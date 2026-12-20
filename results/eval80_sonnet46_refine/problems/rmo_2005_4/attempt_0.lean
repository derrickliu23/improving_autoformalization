import Mathlib

open Finset

open Classical in
theorem rmo_2005_4 :
    #{n ∈ Finset.Icc 10000 99999 |
      15 ∣ n ∧ List.IsInfix [5, 1] (Nat.digits 10 n)} = 479 := by
  sorry

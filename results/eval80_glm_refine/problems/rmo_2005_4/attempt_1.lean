import Mathlib

open Finset

theorem rmo_2005_4 :
    #{n ∈ Icc 10000 99999 |
      (∃ (L R : List ℕ), (Nat.digits 10 n).reverse = L ++ [1, 5] ++ R) ∧ 15 ∣ n} = 479 := by
  sorry

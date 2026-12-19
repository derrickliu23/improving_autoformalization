import Mathlib

open Finset

theorem rmo_2005_4 :
    Set.ncard {n : ℕ | n ∈ Set.Icc 10000 99999 ∧
      (∃ L R, (Nat.digits 10 n).reverse = L ++ [1, 5] ++ R) ∧ 15 ∣ n} = 479 := by
  sorry

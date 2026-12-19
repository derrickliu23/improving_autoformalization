import Mathlib

open Finset

theorem rmo_2005_4 :
    #{n ∈ Icc 10000 99999 | ([1, 5] : List ℕ).isInfixOf ((Nat.digits 10 n).reverse) ∧ 15 ∣ n} = 479 := by
  sorry

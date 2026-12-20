import Mathlib

open Finset

theorem rmo_2015_5_2 :
    #{n ∈ Icc 100 999 | 5 ∈ Nat.digits 10 n ∧ (Nat.digits 10 n).count 3 ≤ 1} = 249 := by
  sorry

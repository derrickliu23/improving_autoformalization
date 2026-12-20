import Mathlib

open Finset

theorem rmo_2013_3_1 : #{n ∈ (Finset.Icc 10000000 99999999 : Finset ℕ) | (Nat.digits 10 n).sum = 4} = 120 := by
  sorry

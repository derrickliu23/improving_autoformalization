import Mathlib

open Finset

theorem rmo_2013_1_4 : Set.ncard {a : ZMod 10 → ℤ | |a 0| ≤ 1 ∧ 
    (∑ i : ZMod 10, (a i)^2) - (∑ i : ZMod 10, a i * a (i+1)) = 2} = 3780 := by
  sorry

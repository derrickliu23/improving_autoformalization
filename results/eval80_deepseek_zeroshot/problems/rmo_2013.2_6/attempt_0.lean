import Mathlib
open Finset
open BigOperators

def T (n : ℕ) : ℕ :=
  let S : Finset ℕ := Icc 1 n in
  (S.powerset.filter fun A => 2 * (∑ x in A, x) = ∑ x in S, x).card

theorem rmo_2013_2_6 : T 100 > T 99 := by
  sorry

import Mathlib

open Finset

def T (n : ℕ) : ℕ :=
  let s : Finset ℕ := Finset.Icc 1 n
  let total := ∑ x in s, x
  (s.powerset.filter (fun A => 2 * (∑ x in A, x) = total)).card

theorem rmo_2013_2_6 : T 100 > T 99 := by
  sorry

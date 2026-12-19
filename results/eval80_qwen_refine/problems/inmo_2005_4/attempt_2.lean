import Mathlib

open Finset List

/-- A 6-digit number with digits in non-increasing order from left to right. -/
def nonIncreasingDigits (n : ℕ) : Prop :=
  let d := (Nat.digits 10 n).reverse;
  d.length = 6 ∧ d.isSorted (· ≥ ·)

theorem inmo_2005_4 : 
  let seq := ((Finset.Icc 100000 999999).filter nonIncreasingDigits).sort (· ≤ ·);
  seq.get? 2004 = some 864110 := by
  open Classical in
  sorry

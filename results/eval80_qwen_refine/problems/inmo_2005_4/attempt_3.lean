import Mathlib

open Finset List

/-- A 6-digit number with digits in non-increasing order (left to right). -/
def nonIncreasingDigits (n : ℕ) : Prop :=
  let d := (Nat.digits 10 n).reverse;
  d.length = 6 ∧ List.Sorted (· ≥ ·) d

theorem inmo_2005_4 :=
  let seq := (Icc 100000 999999).filter nonIncreasingDigits |>.sort (· ≤ ·);
  open Classical in
  List.get? seq 2004 = some 864110 := by sorry

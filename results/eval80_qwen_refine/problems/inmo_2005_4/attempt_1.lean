import Mathlib

open Finset List

/-- A 6-digit number has digits in non-increasing order (from left to right). -/
def nonIncreasingDigits (n : ℕ) : Prop :=
  let d := (Nat.digits 10 n).reverse;
  d.length = 6 ∧ d.pairwise (· ≥ ·)

theorem inmo_2005_4 : DecidablePred nonIncreasingDigits := by
  unfold nonIncreasingDigits
  infer_instance

theorem inmo_2005_4_problem : 
  ((Finset.Icc 100000 999999).filter nonIncreasingDigits).sort (· ≤ ·).get? 2004 = some 864110 := by sorry

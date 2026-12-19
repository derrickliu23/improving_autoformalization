import Mathlib

open Finset

/-- A 6-digit number has digits in non-increasing order. -/
def nonIncreasingDigits (n : ℕ) : Prop :=
  let d := Nat.digits 10 n;
  d.length = 6 ∧ (d.reverse : List ℕ).IsNonincreasing

/-- The set of all 6-digit numbers with non-increasing digits, sorted in increasing order. -/
def inmo_2005_4_sequence : List ℕ :=
  ((Icc 100000 999999).filter nonIncreasingDigits).sort (· ≤ ·)

theorem inmo_2005_4 : inmo_2005_4_sequence.get? 2004 = some 864110 := by sorry

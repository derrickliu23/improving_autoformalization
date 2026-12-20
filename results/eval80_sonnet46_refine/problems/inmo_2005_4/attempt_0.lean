import Mathlib

open Finset

def sixDigitNonIncreasing : Finset ℕ :=
  (Icc 100000 999999).filter (fun n => (Nat.digits 10 n).Sorted (· ≤ ·))

theorem inmo_2005_4 :
    (sixDigitNonIncreasing.sort (· ≤ ·)).get? 2004 = some 864110 := by sorry

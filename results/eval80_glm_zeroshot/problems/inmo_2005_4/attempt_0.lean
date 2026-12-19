import Mathlib
open List Finset Nat

/-- Determines if the digits of a 6-digit number are in non-increasing order.
    We check that the LSB-first digits are non-decreasing. -/
def isNonIncreasingDigits (n : ℕ) : Prop :=
  Sorted (· ≤ ·) (Nat.digits 10 n)

theorem inmo_2005_4 :
    let validNumbers := (Finset.Ico 100000 1000000).filter isNonIncreasingDigits
    let sortedList := validNumbers.toList.mergeSort (fun a b => decide (a ≤ b))
    sortedList.getD 2004 0 = 864110 :=
  by sorry

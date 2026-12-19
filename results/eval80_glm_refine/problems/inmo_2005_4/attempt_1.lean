import Mathlib

open Finset

/-- Digits of a natural number from most significant to least significant. -/
def digitsMSF (n : ℕ) : List ℕ := (Nat.digits 10 n).reverse

/-- A number has non-increasing digits iff each digit from left to right
    is at least as large as the next digit. -/
def nonincreasingDigits (n : ℕ) : Prop :=
  (digitsMSF n).Sorted (· ≥ ·)

open Classical in
/-- The 2005-th number (1-indexed) in the sequence of all 6-digit numbers
    with non-increasing digits, sorted in increasing order, is 864110. -/
theorem inmo_2005_4 :
    let S : Finset ℕ := (Icc 100000 999999).filter nonincreasingDigits
    (Finset.sort (· ≤ ·) S).get ⟨2004, by sorry⟩ = 864110 := by
  sorry

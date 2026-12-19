import Mathlib

open Finset

/-- Digits of a natural number from most significant to least significant (most significant first). -/
def digitsMSF (n : ℕ) : List ℕ := (Nat.digits 10 n).reverse

/-- A natural number has non-increasing digits: each digit is at least as large as the digit to its right. -/
def nonincreasingDigits (n : ℕ) : Prop :=
  (digitsMSF n).Sorted (· ≥ ·)

/-- The 2005-th term (1-indexed) in the sequence of all 6-digit numbers with non-increasing digits,
    arranged in increasing order, is 864110. -/
theorem inmo_2005_4 :
    let S : Finset ℕ := (Icc 100000 999999).filter nonincreasingDigits
    (Finset.sort (· ≤ ·) S).get ⟨2004, by sorry⟩ = 864110 := by
  sorry

import Mathlib

open Finset

/-- The sum of all 3-digit natural numbers which contain at least one odd digit and at least one even digit.
We define the set X of all 3-digit numbers (from 100 to 999), O as those with all digits odd, and E as those with all digits even.
The desired set is X \ (O ∪ E). The sum over this set is equal to the sum over X minus the sums over O and E. -/
theorem rmo_2009_4 :
    (∑ x ∈ Icc 100 999, x) -
      (∑ y ∈ {n ∈ Icc 100 999 | ∀ d ∈ Nat.digits 10 n, Odd d}, y) -
      (∑ z ∈ {n ∈ Icc 100 999 | ∀ d ∈ Nat.digits 10 n, Even d}, z) =
    370775 := by
  sorry

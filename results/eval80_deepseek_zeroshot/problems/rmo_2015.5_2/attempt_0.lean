import Mathlib
open Nat

def threeDigitNumbers : Finset ℕ := Finset.Icc 100 999

theorem rmo_2015_5_2 : (threeDigitNumbers.filter fun n => 5 ∈ digits 10 n ∧ (digits 10 n).count 3 ≤ 1).card = 249 := by
  sorry

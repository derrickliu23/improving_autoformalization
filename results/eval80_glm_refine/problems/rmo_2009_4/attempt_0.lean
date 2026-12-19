import Mathlib

open Finset

def hasOddDigit (n : ℕ) : Prop := ∃ d ∈ Nat.digits 10 n, d % 2 = 1
def hasEvenDigit (n : ℕ) : Prop := ∃ d ∈ Nat.digits 10 n, d % 2 = 0

open Classical in
theorem rmo_2009_4 :
    ∑ n ∈ (Icc 100 999 : Finset ℕ).filter (fun n => hasOddDigit n ∧ hasEvenDigit n), n = 370775 := by
  sorry

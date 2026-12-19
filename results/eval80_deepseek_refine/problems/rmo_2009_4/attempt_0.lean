import Mathlib
open Finset

noncomputable section

def threeDigitNumbers : Finset ℕ := Finset.Icc 100 999
def oddDigits : Finset ℕ := {1, 3, 5, 7, 9}
def evenDigits : Finset ℕ := {0, 2, 4, 6, 8}

def O : Finset ℕ := threeDigitNumbers.filter (fun n => ∀ d ∈ Nat.digits 10 n, d ∈ oddDigits)
def E : Finset ℕ := threeDigitNumbers.filter (fun n => ∀ d ∈ Nat.digits 10 n, d ∈ evenDigits)
def S : Finset ℕ := threeDigitNumbers \ (O ∪ E)

theorem rmo_2009_4 : ∑ n in S, n = 370775 := by sorry

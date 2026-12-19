import Mathlib

def threeDigitNumbers : Set Nat := { n | 100 ≤ n ∧ n ≤ 999 }

def hasOnlyOddDigits (n : Nat) : Bool :=
  let d1 := n % 10;
  let d2 := (n / 10) % 10;
  let d3 := n / 100;
  (d1 % 2 = 1) ∧ (d2 % 2 = 1) ∧ (d3 % 2 = 1) ∧ d3 ≠ 0

def hasOnlyEvenDigits (n : Nat) : Bool :=
  let d1 := n % 10;
  let d2 := (n / 10) % 10;
  let d3 := n / 100;
  (d1 % 2 = 0) ∧ (d2 % 2 = 0) ∧ (d3 % 2 = 0) ∧ d3 ≠ 0

def sumOfSet (S : Set Nat) : Nat := (S ∩ threeDigitNumbers).toList.sum

theorem rmo_2009_4 : sumOfSet fun n => True - sumOfSet hasOnlyOddDigits - sumOfSet hasOnlyEvenDigits = 370775 := by sorry

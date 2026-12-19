import Mathlib

def containsBlock15 (n : Nat) : Bool :=
  let s := toString n
  String.contains s "15"

def isFiveDigit (n : Nat) : Bool :=
  10000 ≤ n ∧ n ≤ 99999

def divisibleBy15 (n : Nat) : Bool :=
  n % 15 = 0

def isSolution (n : Nat) : Bool :=
  isFiveDigit n ∧ containsBlock15 n ∧ divisibleBy15 n

theorem rmo_2005_4 : Nat.card {n : Nat | isSolution n} = 479 := by sorry

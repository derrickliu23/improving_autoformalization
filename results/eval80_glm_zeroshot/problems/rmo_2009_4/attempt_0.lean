import Mathlib

def satisfiesCondition (n : ℕ) : Prop :=
  (Odd (n.digit 10 0) ∨ Odd (n.digit 10 1) ∨ Odd (n.digit 10 2)) ∧
  (Even (n.digit 10 0) ∨ Even (n.digit 10 1) ∨ Even (n.digit 10 2))

theorem rmo_2009_4 :
  ∑ n ∈ (Finset.Icc 100 999).filter satisfiesCondition, n = 370775 := by sorry

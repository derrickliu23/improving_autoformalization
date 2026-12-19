import Mathlib
open Finset BigOperators

def problemSet : Set (Fin 10 → ℤ) :=
  { a | |a 0| ≤ 1 ∧ ((∑ i : Fin 10, (a i)^2) - ∑ i : Fin 10, a i * a (i + 1)) = 2 }

theorem rmo_2013_1_4 : Set.ncard problemSet = 3780 := by sorry

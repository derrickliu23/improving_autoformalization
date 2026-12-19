import Mathlib
open BigOperators

namespace Problem

def succ10 : Fin 10 → Fin 10
  | 0 => 1
  | 1 => 2
  | 2 => 3
  | 3 => 4
  | 4 => 5
  | 5 => 6
  | 6 => 7
  | 7 => 8
  | 8 => 9
  | 9 => 0

theorem rmo_2013_1_4 : Fintype.card {a : Fin 10 → ℤ // |a 0| ≤ 1 ∧ (∑ i : Fin 10, a i ^ 2) - (∑ i : Fin 10, a i * a (succ10 i)) = 2} = 3780 := by
  sorry

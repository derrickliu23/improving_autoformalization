import Mathlib

theorem rmo_2013_1_4 :
  Set.ncard {a : Fin 10 → ℤ |
    |a 0| ≤ 1 ∧
    (∑ i : Fin 10, (a i) ^ 2) -
    (∑ i : Fin 10, a i * a ⟨(i.val + 1) % 10, Nat.mod_lt _ (by norm_num)⟩) = 2} = 3780 := by sorry

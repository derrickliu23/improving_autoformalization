import Mathlib

open Finset

theorem rmo_2011_2 :
    ∀ (a : Fin 2011 → Fin 2011),
      Function.Bijective a →
      ∃ j k : Fin 2011, j < k ∧ Int.natAbs (↑(a j).val - ↑j.val) = Int.natAbs (↑(a k).val - ↑k.val) := by
  sorry

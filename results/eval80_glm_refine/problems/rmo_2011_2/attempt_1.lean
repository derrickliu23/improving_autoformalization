import Mathlib

open Finset

theorem rmo_2011_2 (σ : Equiv.Perm (Fin 2011)) :
    ∃ j k : Fin 2011, j < k ∧ ((σ j : ℤ) - j).natAbs = ((σ k : ℤ) - k).natAbs := by
  sorry

import Mathlib

open Finset

theorem rmo_2011_2 (σ : Equiv.Perm (Fin 2011)) :
    ∃ j k : Fin 2011, j < k ∧ Int.abs ((σ j : ℤ) - j) = Int.abs ((σ k : ℤ) - k) := by
  sorry

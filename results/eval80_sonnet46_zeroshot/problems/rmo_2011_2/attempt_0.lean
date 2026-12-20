import Mathlib

theorem rmo_2011_2 (σ : Equiv.Perm (Fin 2011)) :
    ∃ j k : Fin 2011, j < k ∧ |(σ j : ℤ) - (j : ℤ)| = |(σ k : ℤ) - (k : ℤ)| := by sorry

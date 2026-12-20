import Mathlib

theorem rmo_2011_2 (σ : Equiv.Perm (Fin 2011)) :
    ∃ j k : Fin 2011, j < k ∧
      |((σ j).val : ℤ) - (j.val : ℤ)| = |((σ k).val : ℤ) - (k.val : ℤ)| := by
  sorry

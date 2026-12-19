import Mathlib

theorem rmo_2011_2 : ∀ (σ : Equiv.Perm (Fin 2011)), ∃ (j k : Fin 2011), (j : ℕ) < (k : ℕ) ∧ Nat.dist ((σ j : ℕ)) (j : ℕ) = Nat.dist ((σ k : ℕ)) (k : ℕ) := by
  sorry

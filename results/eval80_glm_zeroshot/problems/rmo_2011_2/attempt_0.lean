import Mathlib

theorem rmo_2011_2 :
  ∀ f : Fin 2011 → Fin 2011, Bijective f →
    ∃ j k : Fin 2011, j < k ∧ |((f j : ℤ) - j)| = |((f k : ℤ) - k)| := by sorry

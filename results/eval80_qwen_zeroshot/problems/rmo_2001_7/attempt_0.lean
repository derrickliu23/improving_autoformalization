import Mathlib

theorem rmo_2001_7 :=
  (∃ k : ℤ, (∏ i : Fin 200, 2 * (i.1 + 1)) - (∏ i : Fin 200, 2 * (i.1) + 1) = 401 * k) := by sorry

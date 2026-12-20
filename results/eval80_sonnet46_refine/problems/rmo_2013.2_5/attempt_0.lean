import Mathlib

theorem rmo_2013_2_5 (n : ℕ) (hn : n ≥ 3) (a : Fin n → ℝ)
    (ha_pos : ∀ i, 0 < a i)
    (hpolygon : ∀ i : Fin n, a i < (∑ j : Fin n, a j) - a i) :
    ∑ i : Fin n, (a i / ((∑ j : Fin n, a j) - a i)) < 2 := by
  sorry

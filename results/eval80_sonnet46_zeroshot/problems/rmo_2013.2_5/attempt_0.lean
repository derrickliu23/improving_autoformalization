import Mathlib

theorem rmo_2013_2_5 (n : ℕ) (hn : n ≥ 3) (a : Fin n → ℝ)
    (ha_pos : ∀ i, 0 < a i)
    (ha_poly : ∀ i, a i < ∑ j, a j - a i) :
    ∑ i, a i / (∑ j, a j - a i) < 2 := by sorry

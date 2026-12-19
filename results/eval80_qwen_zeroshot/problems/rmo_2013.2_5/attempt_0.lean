import Mathlib

theorem rmo_2013_2_5 : ∀ (n : ℕ) (h : n ≥ 3) (a : Fin n → ℝ) (ha : ∀ i, 0 < a i)
    (p : ℝ) (hp : p = ∑ i, a i),
    ∑ i, (a i) / (p - a i) < 2 := by sorry

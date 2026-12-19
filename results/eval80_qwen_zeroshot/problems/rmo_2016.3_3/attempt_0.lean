import Mathlib

theorem rmo_2016_3_3 : ∀ {a b c d e f : ℕ} (h_pos : 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < e ∧ 0 < f)
    (h_frac : a / b < c / d ∧ c / d < e / f) (h_eq : a * f - b * e = -1), d ≥ b + f := by sorry

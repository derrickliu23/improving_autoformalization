import Mathlib

theorem rmo_2015_2_2 : ∀ (a b s t : ℝ) (hst : s ≠ t)
    (P : ℝ → ℝ) (hP : ∀ x, P x = x^2 + a*x + b)
    (hPs : P s = t) (hPt : P t = s),
    (b - s*t)^2 + a*(b - s*t) + b - s*t = 0 := by sorry

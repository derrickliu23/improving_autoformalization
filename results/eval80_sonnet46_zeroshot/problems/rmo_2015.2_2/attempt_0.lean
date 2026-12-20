import Mathlib

theorem rmo_2015_2_2 (a b s t : ℝ) (hst : s ≠ t)
    (hs : s ^ 2 + a * s + b = t) (ht : t ^ 2 + a * t + b = s) :
    (b - s * t) ^ 2 + a * (b - s * t) + (b - s * t) = 0 := by sorry

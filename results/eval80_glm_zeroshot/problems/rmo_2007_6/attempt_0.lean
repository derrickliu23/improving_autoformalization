import Mathlib

open Real

theorem rmo_2007_6 :
    (5 : ℝ) < sqrt 5 + (5 : ℝ) ^ (1 / 3) + (5 : ℝ) ^ (1 / 4) ∧
    (8 : ℝ) > sqrt 8 + (8 : ℝ) ^ (1 / 3) + (8 : ℝ) ^ (1 / 4) ∧
    ∀ n : ℕ, n ≥ 9 → (n : ℝ) > sqrt n + (n : ℝ) ^ (1 / 3) + (n : ℝ) ^ (1 / 4) :=
by sorry

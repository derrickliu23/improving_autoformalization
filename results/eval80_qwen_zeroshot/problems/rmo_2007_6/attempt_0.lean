import Mathlib

open Real

theorem rmo_2007_6 : 
  5 < real.sqrt 5 + 5 ^ (1/3 : ℝ) + 5 ^ (1/4 : ℝ) ∧
  8 > real.sqrt 8 + 8 ^ (1/3 : ℝ) + 8 ^ (1/4 : ℝ) ∧
  ∀ n : ℕ, 9 ≤ n → (n : ℝ) > real.sqrt n + (n : ℝ) ^ (1/3 : ℝ) + (n : ℝ) ^ (1/4 : ℝ) :=
by sorry

import Mathlib

open Real

theorem rmo_2005_7 : ∀ a b c : ℝ, 0 < a → 0 < b → 0 < c → a + b + c = 1 → 
  let λ := min (min (a^3 + a^2 * b * c) (b^3 + a * b^2 * c)) (c^3 + a * b * c^2) →
  Discriminant (1 : ℝ) (1 : ℝ) (4 * λ) ≥ 0 := by sorry

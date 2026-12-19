import Mathlib

theorem inmo_2019_6 (f : ℝ → ℝ → ℝ)
    (hpos : ∀ (x y : ℝ), x ≠ 0 → y ≠ 0 → 0 < f x y)
    (h1 : ∀ (x y z : ℝ), x ≠ 0 → y ≠ 0 → z ≠ 0 → f (x * y) z = f x z * f y z)
    (h2 : ∀ (x y z : ℝ), x ≠ 0 → y ≠ 0 → z ≠ 0 → f x (y * z) = f x y * f x z)
    (h3 : ∀ (x : ℝ), x ≠ 0 → x ≠ 1 → f x (1 - x) = 1) :
    (∀ (x : ℝ), x ≠ 0 → f x x = 1 ∧ f x (-x) = 1) ∧
    (∀ (x y : ℝ), x ≠ 0 → y ≠ 0 → f x y * f y x = 1) := by
  sorry

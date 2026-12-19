import Mathlib

def P (a b : ℝ) (x : ℝ) : ℝ := x^2 + a * x + b

theorem rmo_2015_3_2 (a b : ℝ) :
    let y1 := (P a b (-1))^2
    let y2 := (P a b 0)^2
    let y3 := (P a b 1)^2
    y1 ∈ ℤ ∧ y2 ∈ ℤ ∧ y3 ∈ ℤ ∧ 2 * y2 = y1 + y3 → a ∈ ℤ ∧ b ∈ ℤ := by
  sorry

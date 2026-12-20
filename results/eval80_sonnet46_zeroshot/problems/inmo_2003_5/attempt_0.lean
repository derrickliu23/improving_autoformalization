import Mathlib

open Real

theorem inmo_2003_5 (a b c : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hab : a + b > c) (hbc : b + c > a) (hca : c + a > b) :
    let s := (a + b + c) / 2
    let a₁ := a + b / 2
    let b₁ := b + c / 2
    let c₁ := c + a / 2
    let s₁ := (a₁ + b₁ + c₁) / 2
    Real.sqrt (s₁ * (s₁ - a₁) * (s₁ - b₁) * (s₁ - c₁)) ≥
      9 / 4 * Real.sqrt (s * (s - a) * (s - b) * (s - c)) := by sorry

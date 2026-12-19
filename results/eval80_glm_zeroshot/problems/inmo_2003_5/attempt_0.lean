import Mathlib

def triangleArea (a b c : ℝ) : ℝ :=
  let s := (a + b + c) / 2
  Real.sqrt (s * (s - a) * (s - b) * (s - c))

theorem inmo_2003_5 (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hab : a + b > c) (hbc : b + c > a) (hca : c + a > b) :
    triangleArea (a + b / 2) (b + c / 2) (c + a / 2) ≥ (9 / 4 : ℝ) * triangleArea a b c := by
  sorry

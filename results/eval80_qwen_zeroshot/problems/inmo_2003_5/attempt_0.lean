import Mathlib

open Real

-- Helper to compute area of triangle using Heron's formula
def triangleArea (x y z : ℝ) : ℝ :=
  let s := (x + y + z) / 2
  sqrt (s * (s - x) * (s - y) * (s - z))

theorem inmo_2003_5 :
  ∀ a b c : ℝ,
    a > 0 → b > 0 → c > 0 →
    -- Triangle inequalities for original triangle ABC
    a + b > c → a + c > b → b + c > a →
    -- Triangle inequalities for A1B1C1
    (a + b/2) + (b + c/2) > c + a/2 →
    (b + c/2) + (c + a/2) > a + b/2 →
    (c + a/2) + (a + b/2) > b + c/2 →
    -- Area inequality
    triangleArea (a + b/2) (b + c/2) (c + a/2) ≥ (9/4) * triangleArea a b c :=
by sorry

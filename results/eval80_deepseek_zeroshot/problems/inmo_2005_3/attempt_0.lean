import Mathlib

open Complex

theorem inmo_2005_3 (p q r : ℝ) (hp : p > 0) (hq : q > 0) (hr : r > 0) (hne : ¬ (p = q ∧ q = r))
    (α : ℂ) (h : (p * α ^ 2 + q * α + r = 0 ∧ q * α ^ 2 + 2 * r * α + p = 0) ∨
                (p * α ^ 2 + q * α + r = 0 ∧ r * α ^ 2 + 2 * p * α + q = 0) ∨
                (q * α ^ 2 + 2 * r * α + p = 0 ∧ r * α ^ 2 + 2 * p * α + q = 0)) :
    α.im = 0 ∧ α.re < 0 ∧
    ( (p * α ^ 2 + q * α + r = 0 ∧ q * α ^ 2 + 2 * r * α + p = 0) → 4 * (p ^ 2 - r * q) < 0 ) ∧
    ( (p * α ^ 2 + q * α + r = 0 ∧ r * α ^ 2 + 2 * p * α + q = 0) → 4 * (r ^ 2 - p * q) < 0 ) ∧
    ( (q * α ^ 2 + 2 * r * α + p = 0 ∧ r * α ^ 2 + 2 * p * α + q = 0) → q ^ 2 - 4 * p * r < 0 ) := by
  sorry

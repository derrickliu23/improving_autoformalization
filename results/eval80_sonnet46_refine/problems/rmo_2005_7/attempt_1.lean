import Mathlib

open Real

theorem rmo_2005_7 (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hsum : a + b + c = 1) :
    let lam := min (a ^ 3 + a ^ 2 * b * c) (min (b ^ 3 + a * b ^ 2 * c) (c ^ 3 + a * b * c ^ 2))
    discrim 1 1 (4 * lam) ≥ 0 := by
  sorry

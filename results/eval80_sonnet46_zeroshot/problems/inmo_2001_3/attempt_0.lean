import Mathlib

open Real

theorem inmo_2001_3 (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (habc : a * b * c = 1) :
    a ^ (b + c) * b ^ (c + a) * c ^ (a + b) / (a ^ b * c ^ a * b ^ c) ≤ 1 := by sorry

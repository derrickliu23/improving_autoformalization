import Mathlib

open Finset Real Polynomial
open scoped Nat

theorem rmo_2016_1_2 (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : a / (1 + a) + b / (1 + b) + c / (1 + c) = 1) :
    a * b * c ≤ 1 / 8 := by sorry

import Mathlib

open Finset Real Polynomial
open scoped Nat

theorem rmo_2014_2_2 (x y z : ℝ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    (y ^ 2 + z ^ 2) / x + (z ^ 2 + x ^ 2) / y + (x ^ 2 + y ^ 2) / z ≥ 2 * (x + y + z) := by
  sorry

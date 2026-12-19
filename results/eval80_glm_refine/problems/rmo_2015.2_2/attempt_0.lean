import Mathlib

open Polynomial

theorem rmo_2015_2_2 (a b s t : ℝ) (hne : s ≠ t) 
    (hs : (X^2 + C a * X + C b : ℝ[X]).eval s = t) 
    (ht : (X^2 + C a * X + C b : ℝ[X]).eval t = s) :
    (X^2 + C a * X + C (b - s * t) : ℝ[X]).IsRoot (b - s * t) := by
  sorry

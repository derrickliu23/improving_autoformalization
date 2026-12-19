import Mathlib

open Polynomial

theorem rmo_2015_2_2 (a b s t : ℝ) (hs : s ≠ t) (h1 : eval s (X^2 + C a * X + C b : ℝ[X]) = t) (h2 : eval t (X^2 + C a * X + C b : ℝ[X]) = s) : (X^2 + C a * X + C (b - s * t) : ℝ[X]).IsRoot (b - s * t) := by sorry

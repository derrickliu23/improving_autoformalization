import Mathlib

theorem inmo_2008_6 : ∀ (P : ℤ[X]), ∃ (Q R : ℤ[X]), (P * Q).map (algebraMap ℤ ℤ[X]) = (P * Q).eval₂ (algebraMap ℤ ℤ[X]) (X^2) ∧ (P * R).map (algebraMap ℤ ℤ[X]) = (P * R).eval₂ (algebraMap ℤ ℤ[X]) (X^3) := by sorry

import Mathlib

open Polynomial

theorem inmo_2008_6 (P : ℤ[X]) :
    (∃ Q : ℤ[X], ∃ S : ℤ[X], P * Q = S.comp (X ^ 2)) ∧
    (∃ R : ℤ[X], ∃ T : ℤ[X], P * R = T.comp (X ^ 3)) := by
  sorry

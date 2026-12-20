import Mathlib

open Polynomial

theorem inmo_2008_6 (P : Polynomial ℤ) :
    ∃ Q R : Polynomial ℤ,
      (∃ S : Polynomial ℤ, P * Q = S.comp (X ^ 2)) ∧
      (∃ T : Polynomial ℤ, P * R = T.comp (X ^ 3)) := by sorry

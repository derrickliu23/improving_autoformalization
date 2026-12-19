import Mathlib
open Polynomial

theorem inmo_2008_6 (P : Polynomial ℤ) :
    (∃ (Q : Polynomial ℤ) (S : Polynomial ℤ), P * Q = S.comp (X ^ 2)) ∧
    (∃ (R : Polynomial ℤ) (T : Polynomial ℤ), P * R = T.comp (X ^ 3)) := by
  sorry

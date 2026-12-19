import Mathlib
open Polynomial

theorem inmo_2008_6 (P : ℤ[X]) : ∃ (Q R : ℤ[X]),
    (∃ (S : ℤ[X]), P * Q = S.comp (X ^ 2)) ∧ (∃ (T : ℤ[X]), P * R = T.comp (X ^ 3)) := by
  sorry

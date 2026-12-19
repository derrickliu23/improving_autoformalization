import Mathlib

open Polynomial

theorem inmo_2008_6 (P : ℤ[X]) :
    ∃ Q R : ℤ[X],
      (∃ f : ℤ[X], P * Q = f.comp (X ^ 2)) ∧
      (∃ g : ℤ[X], P * R = g.comp (X ^ 3)) :=
  by sorry

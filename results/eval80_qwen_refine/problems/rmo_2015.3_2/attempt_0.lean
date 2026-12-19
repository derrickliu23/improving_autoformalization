import Mathlib

open Polynomial

theorem rmo_2015_3_2 (a b : ℝ) (P : ℝ[X] := X ^ 2 + C a * X + C b) :
    (∃ d : ℤ, (P.eval (-1)) ^ 2 ∈ Set.range (↑) ∧ (P.eval 0) ^ 2 ∈ Set.range (↑) ∧ (P.eval 1) ^ 2 ∈ Set.range (↑) ∧
      (P.eval 0) ^ 2 - (P.eval (-1)) ^ 2 = d ∧ (P.eval 1) ^ 2 - (P.eval 0) ^ 2 = d) →
    a ∈ Set.range (↑) ∧ b ∈ Set.range (↑) :=
  by sorry

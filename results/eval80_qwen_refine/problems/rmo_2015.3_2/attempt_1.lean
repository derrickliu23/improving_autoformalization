import Mathlib

open Polynomial

theorem rmo_2015_3_2 (a b : ℝ) (P : ℝ[X] := X ^ 2 + C a * X + C b) :
    (∃ d : ℤ,
      (P.eval (-1)) ^ 2 ∈ Set.range (Int.cast : ℤ → ℝ) ∧
      (P.eval 0) ^ 2 ∈ Set.range (Int.cast : ℤ → ℝ) ∧
      (P.eval 1) ^ 2 ∈ Set.range (Int.cast : ℤ → ℝ) ∧
      (P.eval 0) ^ 2 - (P.eval (-1)) ^ 2 = (d : ℝ) ∧
      (P.eval 1) ^ 2 - (P.eval 0) ^ 2 = (d : ℝ)) →
    a ∈ Set.range (Int.cast : ℤ → ℝ) ∧ b ∈ Set.range (Int.cast : ℤ → ℝ) :=
  by sorry

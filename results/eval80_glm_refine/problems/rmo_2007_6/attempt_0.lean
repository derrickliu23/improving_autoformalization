import Mathlib

open Finset Real Polynomial
open scoped Nat

theorem rmo_2007_6 :
    (5 : ℝ) < √5 + (5 : ℝ) ^ ((1 : ℝ) / 3) + (5 : ℝ) ^ ((1 : ℝ) / 4) ∧
    (8 : ℝ) > √8 + (8 : ℝ) ^ ((1 : ℝ) / 3) + (8 : ℝ) ^ ((1 : ℝ) / 4) ∧
    ∀ n : ℕ, 9 ≤ n → (n : ℝ) > √n + (n : ℝ) ^ ((1 : ℝ) / 3) + (n : ℝ) ^ ((1 : ℝ) / 4) :=
  by sorry

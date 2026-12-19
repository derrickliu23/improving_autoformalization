import Mathlib

open Finset
open BigOperators

theorem rmo_2013_2_5 (n : ℕ) (hn : n ≥ 3) (a : Fin n → ℝ) (hpos : ∀ i, 0 < a i) (hpoly : ∀ i, 2 * a i < ∑ j, a j) :
    ∑ i, a i / ((∑ j, a j) - a i) < 2 := by
  sorry

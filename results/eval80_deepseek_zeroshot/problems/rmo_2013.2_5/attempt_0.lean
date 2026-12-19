import Mathlib

open Finset
open BigOperators

theorem rmo_2013_2_5 (n : ℕ) (hn : n ≥ 3) (a : Fin n → ℝ) (hpos : ∀ i, a i > 0) :
    let p := ∑ i : Fin n, a i in (∀ i, a i < p - a i) → ∑ i : Fin n, a i / (p - a i) < 2 := by
  sorry

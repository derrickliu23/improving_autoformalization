import Mathlib

open Finset

theorem rmo_2003_4 : #(((range 101 : Finset ℕ) ×ˢ range 101 ×ˢ range 101).filter
    fun ((x, y), z) => x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100) = 30787 := by
  sorry
